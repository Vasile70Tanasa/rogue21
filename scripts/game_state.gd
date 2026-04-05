extends RefCounted

const GameData = preload("res://scripts/game_data.gd")

var rng: RandomNumberGenerator = RandomNumberGenerator.new()

var phase: String = "betting"
var blind_index: int = 0
var lives: int = 3
var bankroll: int = 200
var gold: int = 3
var bet: int = 25
var progress: int = 0

var deck: Array = []
var player_hand: Array = []
var dealer_hand: Array = []
var revealed: bool = false

var running_count: int = 0
var dealt: int = 0

var jokers: Array = []
var shop_jokers: Array = []

var streak: int = 0
var did_double: bool = false
var active_rule: String = ""

var pending_toasts: Array[String] = []


func _init() -> void:
	rng.randomize()
	reset_game()


func reset_game() -> void:
	phase = "betting"
	blind_index = 0
	lives = 3
	bankroll = 200
	gold = 3
	bet = 25
	progress = 0
	deck = build_deck()
	player_hand = []
	dealer_hand = []
	revealed = false
	running_count = 0
	dealt = 0
	jokers = []
	shop_jokers = []
	streak = 0
	did_double = false
	active_rule = ""
	pending_toasts.clear()


func build_deck() -> Array:
	var built: Array = []
	for _deck_index in GameData.N_DECKS:
		for suit in GameData.SUITS:
			for rank in GameData.RANKS:
				built.append({
					"suit": suit,
					"rank": rank,
				})
	return shuffled_copy(built)


func shuffled_copy(source: Array) -> Array:
	var copy: Array = source.duplicate(true)
	for index in range(copy.size() - 1, 0, -1):
		var swap_index: int = rng.randi_range(0, index)
		var temp = copy[index]
		copy[index] = copy[swap_index]
		copy[swap_index] = temp
	return copy


func queue_toast(message: String) -> void:
	pending_toasts.append(message)


func pop_toasts() -> Array[String]:
	var messages: Array[String] = pending_toasts.duplicate()
	pending_toasts.clear()
	return messages


func draw_card() -> Dictionary:
	if deck.size() < 52:
		deck = build_deck()
		running_count = 0
		dealt = 0
		queue_toast("Shoe reshuffled")
	dealt += 1
	return deck.pop_back()


func count_card(card: Dictionary) -> void:
	running_count += int(GameData.HI_LO.get(card.get("rank", ""), 0))


func true_count() -> float:
	var decks_remaining: float = float(deck.size()) / 52.0
	if decks_remaining < 0.5:
		return float(running_count)
	return round((float(running_count) / decks_remaining) * 10.0) / 10.0


func decks_left() -> float:
	return round((float(deck.size()) / 52.0) * 10.0) / 10.0


func card_value(rank: String) -> int:
	if rank == "A":
		return 11
	if ["10", "J", "Q", "K"].has(rank):
		return 10
	return int(rank)


func hand_total(hand: Array) -> int:
	var total_value: int = 0
	var aces: int = 0
	for card in hand:
		total_value += card_value(card["rank"])
		if card["rank"] == "A":
			aces += 1
	while total_value > 21 and aces > 0:
		total_value -= 10
		aces -= 1
	return total_value


func is_bust(hand: Array) -> bool:
	return hand_total(hand) > 21


func is_blackjack(hand: Array) -> bool:
	return hand.size() == 2 and hand_total(hand) == 21


func has_face_card(hand: Array) -> bool:
	for card in hand:
		if ["J", "Q", "K"].has(card["rank"]):
			return true
	return false


func is_soft_17(hand: Array) -> bool:
	if hand_total(hand) != 17:
		return false
	var hard_total: int = 0
	var aces: int = 0
	for card in hand:
		hard_total += card_value(card["rank"])
		if card["rank"] == "A":
			aces += 1
	return aces > 0 and hard_total > 21


func current_blind() -> Array:
	return GameData.BLINDS[blind_index]


func blind_target() -> int:
	return int(current_blind()[3])


func blind_gold_reward() -> int:
	return int(current_blind()[4])


func is_boss_blind() -> bool:
	return bool(current_blind()[5])


func boss_key() -> String:
	return String(current_blind()[6])


func selected_bet(amount: int) -> void:
	if phase == "betting":
		bet = amount


func start_hand() -> bool:
	if phase != "betting":
		return false

	var extra_cost: int = 20 if active_rule == "flood" else 0
	if bankroll < bet + extra_cost:
		queue_toast("Not enough chips!")
		return false

	bankroll -= bet + extra_cost
	if extra_cost > 0:
		queue_toast("-20 chips (house ante)")

	phase = "player"
	player_hand.clear()
	dealer_hand.clear()
	revealed = false
	did_double = false

	var p1: Dictionary = draw_card()
	count_card(p1)
	player_hand.append(p1)

	var d1: Dictionary = draw_card()
	if active_rule == "mirror":
		count_card(d1)
		revealed = true
	dealer_hand.append(d1)

	var p2: Dictionary = draw_card()
	count_card(p2)
	player_hand.append(p2)

	var d2: Dictionary = draw_card()
	count_card(d2)
	dealer_hand.append(d2)

	return true


func player_hit() -> Dictionary:
	if phase != "player":
		return {"success": false}

	var card: Dictionary = draw_card()
	count_card(card)
	player_hand.append(card)

	return {
		"success": true,
		"bust": is_bust(player_hand),
		"auto_stand": hand_total(player_hand) == 21,
	}


func player_stand() -> bool:
	if phase != "player":
		return false
	phase = "dealer"
	return true


func player_double() -> Dictionary:
	if phase != "player" or player_hand.size() != 2:
		return {"success": false}
	if bankroll < bet:
		queue_toast("Not enough chips to double!")
		return {"success": false}

	bankroll -= bet
	bet *= 2
	did_double = true

	var card: Dictionary = draw_card()
	count_card(card)
	player_hand.append(card)

	if is_bust(player_hand):
		phase = "result"
		return {
			"success": true,
			"bust": true,
		}

	phase = "dealer"
	return {
		"success": true,
		"bust": false,
	}


func reveal_dealer_if_needed() -> void:
	if not revealed and not dealer_hand.is_empty():
		revealed = true
		count_card(dealer_hand[0])


func dealer_should_draw() -> bool:
	var dealer_total: int = hand_total(dealer_hand)
	return dealer_total < 17 or (dealer_total == 17 and is_soft_17(dealer_hand))


func dealer_draw_step() -> void:
	var card: Dictionary = draw_card()
	count_card(card)
	dealer_hand.append(card)


func calc_joker_bonuses(result: String, player_total: int) -> Array:
	var bonuses: Array = []
	if result != "win" and result != "bj":
		return bonuses

	for joker in jokers:
		var bonus_amount: int = 0
		var message: String = ""
		match String(joker["id"]):
			"accountant":
				if true_count() >= 3.0:
					bonus_amount = 55
					message = "The Accountant: +55 chips"
			"deadmans":
				if result == "bj":
					bonus_amount = 120
					message = "Dead Man's Hand: +120 chips"
			"highroller":
				if streak > 1:
					bonus_amount = 18 * (streak - 1)
					message = "High Roller: %s streak x18 = +%s chips" % [streak - 1, bonus_amount]
			"daredevil":
				if did_double:
					bonus_amount = bet
					message = "The Daredevil: +%s chips" % bonus_amount
			"perfectionist":
				if player_total == 21 and result == "win":
					bonus_amount = 90
					message = "Perfectionist: +90 chips"
			"deckdiver":
				bonus_amount = maxi(0, int(floor(true_count() * 18.0)))
				if bonus_amount > 0:
					message = "Deck Diver: +%s chips" % bonus_amount
			"coward":
				if player_total <= 15:
					bonus_amount = 45
					message = "The Coward: +45 chips"
			"midas":
				if has_face_card(player_hand):
					bonus_amount = 35
					message = "Midas Touch: +35 chips"
		if bonus_amount > 0:
			bonuses.append({
				"id": joker["id"],
				"amount": bonus_amount,
				"message": message,
			})

	return bonuses


func resolve_hand() -> Dictionary:
	phase = "result"
	revealed = true

	var player_total: int = hand_total(player_hand)
	var dealer_total: int = hand_total(dealer_hand)
	var player_bj: bool = is_blackjack(player_hand)
	var dealer_bj: bool = is_blackjack(dealer_hand)
	var player_bust: bool = is_bust(player_hand)
	var dealer_bust: bool = is_bust(dealer_hand)

	var result: String = ""
	var gross: int = 0

	if player_bust:
		result = "bust"
		gross = 0
		streak = 0
	elif player_bj and not dealer_bj:
		result = "bj"
		gross = int(floor(float(bet) * 2.5))
		streak += 1
	elif dealer_bust or player_total > dealer_total:
		result = "win"
		gross = bet * 2
		streak += 1
	elif player_total == dealer_total:
		if active_rule == "shark":
			result = "lose"
			gross = 0
			streak = 0
		else:
			result = "push"
			gross = bet
	else:
		result = "lose"
		gross = 0
		streak = 0

	var bonuses: Array = calc_joker_bonuses(result, player_total)
	var bonus_total: int = 0
	for bonus in bonuses:
		bonus_total += int(bonus["amount"])

	gross += bonus_total
	bankroll += gross

	var profit: int = gross - bet
	if result == "win" or result == "bj":
		progress += maxi(0, profit)

	return {
		"result": result,
		"gross": gross,
		"profit": profit,
		"player_total": player_total,
		"dealer_total": dealer_total,
		"bonuses": bonuses,
	}


func continue_after_result() -> Dictionary:
	if progress >= blind_target():
		gold += blind_gold_reward()
		if blind_index >= GameData.BLINDS.size() - 1:
			return {"state": "victory"}
		blind_index += 1
		progress = 0
		open_shop()
		return {"state": "shop"}

	if bankroll <= 0:
		lives -= 1
		if lives <= 0:
			return {"state": "gameover"}
		bankroll = 120
		phase = "betting"
		queue_toast("Lost a life! Bankroll reset to 120")
		return {"state": "betting"}

	phase = "betting"
	return {"state": "betting"}


func open_shop() -> void:
	var owned: Dictionary = {}
	for joker in jokers:
		owned[String(joker["id"])] = true

	var available: Array = []
	for joker in GameData.ALL_JOKERS:
		if not owned.has(String(joker["id"])):
			available.append(joker.duplicate(true))

	shop_jokers = shuffled_copy(available).slice(0, 3)
	phase = "shop"


func buy_joker(joker_id: String) -> bool:
	if jokers.size() >= GameData.MAX_JOKERS:
		queue_toast("Joker slots full! Sell one first.")
		return false

	for joker in shop_jokers:
		if String(joker["id"]) != joker_id:
			continue
		if joker.get("_sold", false):
			return false
		if gold < int(joker["cost"]):
			queue_toast("Not enough gold!")
			return false
		gold -= int(joker["cost"])
		joker["_sold"] = true
		jokers.append(joker.duplicate(true))
		return true

	return false


func sell_joker(joker_id: String) -> bool:
	for index in jokers.size():
		if String(jokers[index]["id"]) == joker_id:
			jokers.remove_at(index)
			gold += 1
			return true
	return false


func close_shop() -> Dictionary:
	phase = "betting"
	if is_boss_blind():
		active_rule = boss_key()
		return {"state": "boss_intro"}
	active_rule = ""
	return {"state": "betting"}


func accept_boss_intro() -> void:
	phase = "betting"
