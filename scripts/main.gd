extends Control

const GameData = preload("res://scripts/game_data.gd")
const GameState = preload("res://scripts/game_state.gd")

const GOLD := Color("d2b35d")
const GOLD_BRIGHT := Color("efd67a")
const FELT_ALT := Color("12301b")
const FELT_PANEL := Color("102816")
const BORDER := Color("305b38")
const CREAM := Color("f4eddc")
const RED := Color("d35b4f")
const TEXT := Color("e6efdf")
const DIM := Color("7da486")
const SUCCESS := Color("60c16c")

@onready var header_logo: Label = $"RootMargin/RootVBox/Header/LogoLabel"
@onready var ante_label: Label = $"RootMargin/RootVBox/Header/BlindBox/AnteLabel"
@onready var blind_label: Label = $"RootMargin/RootVBox/Header/BlindBox/BlindNameLabel"
@onready var lives_label: Label = $"RootMargin/RootVBox/Header/LivesLabel"
@onready var boss_banner: PanelContainer = $"RootMargin/RootVBox/BossBanner"
@onready var boss_banner_title: Label = $"RootMargin/RootVBox/BossBanner/BossBannerBody/BossBannerTitle"
@onready var boss_banner_desc: Label = $"RootMargin/RootVBox/BossBanner/BossBannerBody/BossBannerDesc"
@onready var progress_bar: ProgressBar = $"RootMargin/RootVBox/ProgressBox/ProgressBar"
@onready var progress_caption: Label = $"RootMargin/RootVBox/ProgressBox/ProgressCaption"
@onready var progress_label: Label = $"RootMargin/RootVBox/ProgressBox/ProgressLabel"
@onready var table_panel: PanelContainer = $"RootMargin/RootVBox/TablePanel"
@onready var dealer_label: Label = $"RootMargin/RootVBox/TablePanel/TableBody/DealerSection/DealerLabel"
@onready var dealer_cards: HFlowContainer = $"RootMargin/RootVBox/TablePanel/TableBody/DealerSection/DealerCards"
@onready var dealer_value_label: Label = $"RootMargin/RootVBox/TablePanel/TableBody/DealerSection/DealerValueLabel"
@onready var count_panel: PanelContainer = $"RootMargin/RootVBox/TablePanel/TableBody/CountPanel"
@onready var running_count_title: Label = $"RootMargin/RootVBox/TablePanel/TableBody/CountPanel/CountRow/RunningCountBox/RunningCountLabel"
@onready var running_count_label: Label = $"RootMargin/RootVBox/TablePanel/TableBody/CountPanel/CountRow/RunningCountBox/RunningCountValue"
@onready var true_count_title: Label = $"RootMargin/RootVBox/TablePanel/TableBody/CountPanel/CountRow/TrueCountBox/TrueCountLabel"
@onready var true_count_label: Label = $"RootMargin/RootVBox/TablePanel/TableBody/CountPanel/CountRow/TrueCountBox/TrueCountValue"
@onready var decks_left_title: Label = $"RootMargin/RootVBox/TablePanel/TableBody/CountPanel/CountRow/DecksLeftBox/DecksLeftLabel"
@onready var decks_left_label: Label = $"RootMargin/RootVBox/TablePanel/TableBody/CountPanel/CountRow/DecksLeftBox/DecksLeftValue"
@onready var player_label: Label = $"RootMargin/RootVBox/TablePanel/TableBody/PlayerSection/PlayerLabel"
@onready var player_cards: HFlowContainer = $"RootMargin/RootVBox/TablePanel/TableBody/PlayerSection/PlayerCards"
@onready var player_value_label: Label = $"RootMargin/RootVBox/TablePanel/TableBody/PlayerSection/PlayerValueLabel"
@onready var bet_buttons: Dictionary = {
	10: $"RootMargin/RootVBox/ActionBox/BetRow/Bet10Button",
	25: $"RootMargin/RootVBox/ActionBox/BetRow/Bet25Button",
	50: $"RootMargin/RootVBox/ActionBox/BetRow/Bet50Button",
	100: $"RootMargin/RootVBox/ActionBox/BetRow/Bet100Button",
}
@onready var bet_row: HBoxContainer = $"RootMargin/RootVBox/ActionBox/BetRow"
@onready var deal_button: Button = $"RootMargin/RootVBox/ActionBox/ActionRow/DealButton"
@onready var hit_button: Button = $"RootMargin/RootVBox/ActionBox/ActionRow/HitButton"
@onready var stand_button: Button = $"RootMargin/RootVBox/ActionBox/ActionRow/StandButton"
@onready var double_button: Button = $"RootMargin/RootVBox/ActionBox/ActionRow/DoubleButton"
@onready var bankroll_panel: PanelContainer = $"RootMargin/RootVBox/ActionBox/BankrollPanel"
@onready var bankroll_value: Label = $"RootMargin/RootVBox/ActionBox/BankrollPanel/BankrollBody/BankrollValue"
@onready var bankroll_caption: Label = $"RootMargin/RootVBox/ActionBox/BankrollPanel/BankrollBody/BankrollCaption"
@onready var bet_value: Label = $"RootMargin/RootVBox/ActionBox/BankrollPanel/BankrollBody/BankrollMetaRow/CurrentBetValue"
@onready var gold_value: Label = $"RootMargin/RootVBox/ActionBox/BankrollPanel/BankrollBody/BankrollMetaRow/GoldValue"
@onready var jokers_caption: Label = $"RootMargin/RootVBox/JokersBox/JokersCaption"
@onready var joker_slots: HFlowContainer = $"RootMargin/RootVBox/JokersBox/JokerSlots"
@onready var overlay: ColorRect = $"Overlay"
@onready var result_modal: PanelContainer = $"Overlay/ModalCenter/ModalStack/ResultModal"
@onready var result_title: Label = $"Overlay/ModalCenter/ModalStack/ResultModal/ResultBody/ResultTitle"
@onready var result_subtitle: Label = $"Overlay/ModalCenter/ModalStack/ResultModal/ResultBody/ResultSubtitle"
@onready var result_bonus_list: VBoxContainer = $"Overlay/ModalCenter/ModalStack/ResultModal/ResultBody/ResultBonusList"
@onready var result_profit: Label = $"Overlay/ModalCenter/ModalStack/ResultModal/ResultBody/ResultProfit"
@onready var result_continue_button: Button = $"Overlay/ModalCenter/ModalStack/ResultModal/ResultBody/ResultContinueButton"
@onready var shop_modal: PanelContainer = $"Overlay/ModalCenter/ModalStack/ShopModal"
@onready var shop_gold_value: Label = $"Overlay/ModalCenter/ModalStack/ShopModal/ShopBody/ShopGoldValue"
@onready var shop_offers: HFlowContainer = $"Overlay/ModalCenter/ModalStack/ShopModal/ShopBody/ShopOffers"
@onready var shop_owned_label: Label = $"Overlay/ModalCenter/ModalStack/ShopModal/ShopBody/ShopOwnedLabel"
@onready var owned_jokers: HFlowContainer = $"Overlay/ModalCenter/ModalStack/ShopModal/ShopBody/OwnedJokers"
@onready var shop_next_button: Button = $"Overlay/ModalCenter/ModalStack/ShopModal/ShopBody/ShopNextButton"
@onready var boss_modal: PanelContainer = $"Overlay/ModalCenter/ModalStack/BossModal"
@onready var boss_caption: Label = $"Overlay/ModalCenter/ModalStack/BossModal/BossBody/BossCaption"
@onready var boss_name: Label = $"Overlay/ModalCenter/ModalStack/BossModal/BossBody/BossName"
@onready var boss_desc: Label = $"Overlay/ModalCenter/ModalStack/BossModal/BossBody/BossDesc"
@onready var boss_target: Label = $"Overlay/ModalCenter/ModalStack/BossModal/BossBody/BossTarget"
@onready var boss_accept_button: Button = $"Overlay/ModalCenter/ModalStack/BossModal/BossBody/BossAcceptButton"
@onready var game_over_modal: PanelContainer = $"Overlay/ModalCenter/ModalStack/GameOverModal"
@onready var game_over_subtitle: Label = $"Overlay/ModalCenter/ModalStack/GameOverModal/GameOverBody/GameOverSubtitle"
@onready var game_over_blind: Label = $"Overlay/ModalCenter/ModalStack/GameOverModal/GameOverBody/GameOverBlind"
@onready var game_over_button: Button = $"Overlay/ModalCenter/ModalStack/GameOverModal/GameOverBody/GameOverButton"
@onready var victory_modal: PanelContainer = $"Overlay/ModalCenter/ModalStack/VictoryModal"
@onready var victory_subtitle: Label = $"Overlay/ModalCenter/ModalStack/VictoryModal/VictoryBody/VictorySubtitle"
@onready var victory_button: Button = $"Overlay/ModalCenter/ModalStack/VictoryModal/VictoryBody/VictoryButton"
@onready var toast_panel: PanelContainer = $"ToastPanel"
@onready var toast_label: Label = $"ToastPanel/ToastLabel"

var game: RefCounted = GameState.new()
var current_result: Dictionary = {}
var input_locked: bool = false
var toast_queue: Array[String] = []
var toast_showing: bool = false


func _ready() -> void:
	_apply_theme()
	_bind_actions()
	_refresh_all()
	_show_betting_controls()
	_hide_all_modals()


func _bind_actions() -> void:
	for amount in bet_buttons.keys():
		bet_buttons[amount].pressed.connect(_on_bet_pressed.bind(amount))

	deal_button.pressed.connect(_on_deal_pressed)
	hit_button.pressed.connect(_on_hit_pressed)
	stand_button.pressed.connect(_on_stand_pressed)
	double_button.pressed.connect(_on_double_pressed)
	result_continue_button.pressed.connect(_on_result_continue_pressed)
	shop_next_button.pressed.connect(_on_shop_next_pressed)
	boss_accept_button.pressed.connect(_on_boss_accept_pressed)
	game_over_button.pressed.connect(_on_restart_pressed)
	victory_button.pressed.connect(_on_restart_pressed)


func _apply_theme() -> void:
	header_logo.text = "ROGUE 21"

	_style_panel(table_panel, FELT_PANEL, BORDER, 24)
	_style_panel(count_panel, Color("0d2213"), BORDER, 18)
	_style_panel(bankroll_panel, FELT_PANEL, BORDER, 16)
	_style_panel(boss_banner, Color("221313"), RED, 16)
	_style_panel(result_modal, FELT_PANEL, BORDER, 18)
	_style_panel(shop_modal, FELT_PANEL, BORDER, 18)
	_style_panel(boss_modal, FELT_PANEL, RED, 18)
	_style_panel(game_over_modal, FELT_PANEL, RED, 18)
	_style_panel(victory_modal, FELT_PANEL, BORDER, 18)
	_style_panel(toast_panel, FELT_PANEL, GOLD, 14)

	_style_button(deal_button, GOLD, GOLD_BRIGHT, Color("241a05"))
	_style_button(result_continue_button, GOLD, GOLD_BRIGHT, Color("241a05"))
	_style_button(shop_next_button, GOLD, GOLD_BRIGHT, Color("241a05"))
	_style_button(victory_button, GOLD, GOLD_BRIGHT, Color("241a05"))
	_style_button(hit_button, FELT_ALT, BORDER, TEXT)
	_style_button(stand_button, FELT_ALT, BORDER, TEXT)
	_style_button(double_button, FELT_ALT, BORDER, TEXT)
	_style_button(boss_accept_button, RED, Color("e7857b"), Color.WHITE)
	_style_button(game_over_button, GOLD, GOLD_BRIGHT, Color("241a05"))

	for amount in bet_buttons.keys():
		_style_button(bet_buttons[amount], FELT_ALT, BORDER, GOLD)
		bet_buttons[amount].custom_minimum_size = Vector2(88, 40)

	var labels: Array = [
		ante_label, blind_label, lives_label, boss_banner_title, boss_banner_desc,
		progress_label, dealer_value_label, player_value_label, bankroll_value,
		bet_value, gold_value, shop_gold_value, boss_name, boss_desc, boss_target,
		game_over_blind, result_title, result_subtitle, result_profit, toast_label,
	]
	for label in labels:
		label.add_theme_color_override("font_color", TEXT)

	boss_banner_title.add_theme_color_override("font_color", RED)
	boss_banner_desc.add_theme_color_override("font_color", Color("d7aaa4"))
	bankroll_value.add_theme_color_override("font_color", GOLD_BRIGHT)
	bet_value.add_theme_color_override("font_color", GOLD_BRIGHT)
	gold_value.add_theme_color_override("font_color", GOLD_BRIGHT)
	shop_gold_value.add_theme_color_override("font_color", GOLD_BRIGHT)
	result_profit.add_theme_color_override("font_color", GOLD_BRIGHT)
	boss_target.add_theme_color_override("font_color", GOLD_BRIGHT)
	dealer_label.add_theme_color_override("font_color", DIM)
	player_label.add_theme_color_override("font_color", DIM)
	running_count_title.add_theme_color_override("font_color", DIM)
	true_count_title.add_theme_color_override("font_color", DIM)
	decks_left_title.add_theme_color_override("font_color", DIM)
	progress_caption.add_theme_color_override("font_color", DIM)
	bankroll_caption.add_theme_color_override("font_color", DIM)
	jokers_caption.add_theme_color_override("font_color", DIM)
	shop_owned_label.add_theme_color_override("font_color", DIM)
	boss_caption.add_theme_color_override("font_color", RED)
	victory_subtitle.add_theme_color_override("font_color", DIM)
	game_over_subtitle.add_theme_color_override("font_color", DIM)

	overlay.color = Color(0, 0, 0, 0.72)
	progress_bar.add_theme_stylebox_override("fill", _make_stylebox(GOLD, GOLD_BRIGHT, 8))
	progress_bar.add_theme_stylebox_override("background", _make_stylebox(Color("06110a"), BORDER, 8))
	progress_bar.show_percentage = false
	toast_panel.visible = false
	overlay.visible = false
	boss_banner.visible = false


func _style_panel(panel: PanelContainer, bg: Color, border: Color, radius: int) -> void:
	panel.add_theme_stylebox_override("panel", _make_stylebox(bg, border, radius))


func _style_button(button: Button, bg: Color, border: Color, text: Color) -> void:
	var normal = _make_stylebox(bg, border, 10)
	var hover = _make_stylebox(bg.lerp(Color.WHITE, 0.08), border.lerp(Color.WHITE, 0.12), 10)
	var disabled = _make_stylebox(bg.darkened(0.2), border.darkened(0.2), 10)
	button.add_theme_stylebox_override("normal", normal)
	button.add_theme_stylebox_override("hover", hover)
	button.add_theme_stylebox_override("pressed", hover)
	button.add_theme_stylebox_override("disabled", disabled)
	button.add_theme_color_override("font_color", text)
	button.add_theme_color_override("font_disabled_color", text.darkened(0.4))


func _make_stylebox(bg: Color, border: Color, radius: int) -> StyleBoxFlat:
	var style = StyleBoxFlat.new()
	style.bg_color = bg
	style.border_color = border
	style.set_border_width_all(2)
	style.set_corner_radius_all(radius)
	style.content_margin_left = 12
	style.content_margin_top = 10
	style.content_margin_right = 12
	style.content_margin_bottom = 10
	return style


func _on_bet_pressed(amount: int) -> void:
	if input_locked:
		return
	game.selected_bet(amount)
	_refresh_all()


func _on_deal_pressed() -> void:
	if input_locked:
		return
	if not game.start_hand():
		_refresh_all()
		_flush_toasts()
		return

	_refresh_all()
	_show_play_controls()
	_flush_toasts()

	if game.is_blackjack(game.player_hand):
		_disable_play_controls()
		input_locked = true
		await get_tree().create_timer(0.45).timeout
		input_locked = false
		_resolve_current_hand()


func _on_hit_pressed() -> void:
	if input_locked:
		return
	var outcome: Dictionary = game.player_hit()
	if not outcome.get("success", false):
		return
	_refresh_all()
	_flush_toasts()

	if outcome["bust"]:
		_disable_play_controls()
		input_locked = true
		await get_tree().create_timer(0.35).timeout
		input_locked = false
		_resolve_current_hand()
	elif outcome["auto_stand"]:
		_disable_play_controls()
		game.player_stand()
		await _run_dealer_turn()
	elif game.player_hand.size() > 2:
		double_button.disabled = true


func _on_stand_pressed() -> void:
	if input_locked:
		return
	if not game.player_stand():
		return
	await _run_dealer_turn()


func _on_double_pressed() -> void:
	if input_locked:
		return
	var outcome: Dictionary = game.player_double()
	if not outcome.get("success", false):
		_refresh_all()
		_flush_toasts()
		return

	_refresh_all()
	_disable_play_controls()
	_flush_toasts()
	input_locked = true
	await get_tree().create_timer(0.35).timeout
	input_locked = false

	if outcome["bust"]:
		_resolve_current_hand()
	else:
		await _run_dealer_turn()


func _run_dealer_turn() -> void:
	input_locked = true
	_disable_play_controls()
	game.reveal_dealer_if_needed()
	_refresh_all()
	_flush_toasts()
	await get_tree().create_timer(0.35).timeout

	while game.dealer_should_draw():
		game.dealer_draw_step()
		_refresh_all()
		_flush_toasts()
		await get_tree().create_timer(0.4).timeout

	input_locked = false
	_resolve_current_hand()


func _resolve_current_hand() -> void:
	current_result = game.resolve_hand()
	_refresh_all()
	_show_result_modal(current_result)
	_flush_toasts()


func _on_result_continue_pressed() -> void:
	var next_state: Dictionary = game.continue_after_result()
	_refresh_all()
	_flush_toasts()
	match String(next_state["state"]):
		"shop":
			_show_shop_modal()
		"gameover":
			_show_game_over_modal()
		"victory":
			_show_victory_modal()
		_:
			_hide_all_modals()
			_show_betting_controls()


func _on_shop_next_pressed() -> void:
	var next_state: Dictionary = game.close_shop()
	_refresh_all()
	match String(next_state["state"]):
		"boss_intro":
			_show_boss_modal()
		_:
			_hide_all_modals()
			_show_betting_controls()


func _on_boss_accept_pressed() -> void:
	game.accept_boss_intro()
	_hide_all_modals()
	_refresh_all()
	_show_betting_controls()


func _on_restart_pressed() -> void:
	game.reset_game()
	current_result.clear()
	input_locked = false
	_hide_all_modals()
	_refresh_all()
	_show_betting_controls()


func _refresh_all() -> void:
	_update_header()
	_update_progress()
	_update_counts()
	_update_bankroll()
	_update_bet_buttons()
	_render_hand(dealer_cards, dealer_value_label, game.dealer_hand, not game.revealed)
	_render_hand(player_cards, player_value_label, game.player_hand, false)
	_render_joker_slots()


func _update_header() -> void:
	var blind: Array = game.current_blind()
	ante_label.text = "ANTE %s" % blind[0]
	blind_label.text = String(blind[2])
	lives_label.text = "♥".repeat(game.lives) + "♡".repeat(3 - game.lives)
	if game.active_rule != "":
		var boss: Dictionary = GameData.BOSS_DEF[game.active_rule]
		boss_banner.visible = true
		boss_banner_title.text = "BOSS: %s" % String(boss["name"])
		boss_banner_desc.text = String(boss["desc"])
	else:
		boss_banner.visible = false


func _update_progress() -> void:
	progress_bar.max_value = game.blind_target()
	progress_bar.value = game.progress
	progress_label.text = "%s / %s chips earned" % [game.progress, game.blind_target()]


func _update_counts() -> void:
	_set_count_label(running_count_label, game.running_count, false)
	_set_count_label(true_count_label, game.true_count(), true)
	decks_left_label.text = "%.1f" % game.decks_left()
	decks_left_label.add_theme_color_override("font_color", TEXT)


func _set_count_label(label: Label, value: Variant, is_float: bool) -> void:
	var numeric: float = float(value)
	label.text = ("%+.1f" % numeric) if is_float else ("%+d" % int(numeric))
	if numeric > 0.0:
		label.add_theme_color_override("font_color", SUCCESS)
	elif numeric < 0.0:
		label.add_theme_color_override("font_color", RED)
	else:
		label.add_theme_color_override("font_color", DIM)


func _update_bankroll() -> void:
	bankroll_value.text = "%s chips" % game.bankroll
	bet_value.text = str(game.bet)
	gold_value.text = str(game.gold)


func _update_bet_buttons() -> void:
	for amount in bet_buttons.keys():
		var button: Button = bet_buttons[amount]
		button.text = str(amount)
		var active: bool = amount == game.bet
		_style_button(
			button,
			GOLD if active else FELT_ALT,
			GOLD_BRIGHT if active else BORDER,
			Color("241a05") if active else GOLD,
		)


func _render_hand(container: HFlowContainer, value_label: Label, hand: Array, hide_first: bool) -> void:
	for child in container.get_children():
		child.queue_free()
	if hand.is_empty():
		value_label.text = ""
		value_label.add_theme_color_override("font_color", TEXT)
		return

	for index in hand.size():
		var card: Dictionary = hand[index]
		container.add_child(_make_card(card, hide_first and index == 0))

	if hide_first:
		var visible_cards: Array = hand.slice(1)
		value_label.text = "?" if visible_cards.is_empty() else "%s + ?" % game.hand_total(visible_cards)
		value_label.add_theme_color_override("font_color", TEXT)
		return

	var total_value: int = game.hand_total(hand)
	value_label.text = str(total_value)
	if game.is_bust(hand):
		value_label.add_theme_color_override("font_color", RED)
	elif game.is_blackjack(hand):
		value_label.add_theme_color_override("font_color", GOLD_BRIGHT)
	else:
		value_label.add_theme_color_override("font_color", TEXT)


func _make_card(card: Dictionary, hidden: bool) -> PanelContainer:
	var panel = PanelContainer.new()
	panel.custom_minimum_size = Vector2(78, 104)
	panel.add_theme_stylebox_override(
		"panel",
		_make_stylebox(FELT_ALT if hidden else CREAM, BORDER if hidden else Color("d4c2a8"), 10)
	)
	var label = Label.new()
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	label.size_flags_vertical = Control.SIZE_EXPAND_FILL
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.text = "?\n?" if hidden else "%s\n%s" % [card["rank"], card["suit"]]
	label.add_theme_font_size_override("font_size", 22 if hidden else 24)
	label.add_theme_color_override(
		"font_color",
		TEXT if hidden else (RED if ["♥", "♦"].has(String(card["suit"])) else Color("141414"))
	)
	panel.add_child(label)
	return panel


func _render_joker_slots() -> void:
	for child in joker_slots.get_children():
		child.queue_free()
	for index in GameData.MAX_JOKERS:
		if index < game.jokers.size():
			joker_slots.add_child(_make_joker_card(game.jokers[index], false))
		else:
			joker_slots.add_child(_make_joker_card({"name": "Empty Slot", "desc": "Buy a joker in the shop."}, true))


func _make_joker_card(joker: Dictionary, empty: bool) -> PanelContainer:
	var panel = PanelContainer.new()
	panel.custom_minimum_size = Vector2(180, 120)
	_style_panel(panel, FELT_ALT if empty else Color("142f1b"), BORDER if empty else GOLD, 12)
	var body = VBoxContainer.new()
	body.alignment = BoxContainer.ALIGNMENT_CENTER
	panel.add_child(body)

	var title = Label.new()
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 18)
	title.add_theme_color_override("font_color", DIM if empty else GOLD_BRIGHT)
	title.text = String(joker.get("emoji", "○")) if not empty else "○"
	body.add_child(title)

	var name = Label.new()
	name.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	name.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	name.add_theme_color_override("font_color", TEXT)
	name.text = String(joker["name"])
	body.add_child(name)

	var desc = Label.new()
	desc.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	desc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	desc.add_theme_color_override("font_color", DIM)
	desc.text = String(joker["desc"])
	body.add_child(desc)
	return panel


func _show_result_modal(summary: Dictionary) -> void:
	var meta: Dictionary = GameData.RESULT_MAP.get(summary["result"], GameData.RESULT_MAP["win"])
	result_title.text = String(meta["title"])
	result_subtitle.text = String(meta["subtitle"])
	match String(meta["class"]):
		"bj":
			result_title.add_theme_color_override("font_color", GOLD_BRIGHT)
		"win":
			result_title.add_theme_color_override("font_color", SUCCESS)
		"push":
			result_title.add_theme_color_override("font_color", GOLD)
		_:
			result_title.add_theme_color_override("font_color", RED)

	for child in result_bonus_list.get_children():
		child.queue_free()
	for bonus in summary["bonuses"]:
		var label = Label.new()
		label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		label.add_theme_color_override("font_color", GOLD_BRIGHT)
		label.text = "• %s" % bonus["message"]
		result_bonus_list.add_child(label)
	if summary["bonuses"].is_empty():
		var empty = Label.new()
		empty.add_theme_color_override("font_color", DIM)
		empty.text = "No joker bonuses this hand."
		result_bonus_list.add_child(empty)

	var result_key: String = String(summary["result"])
	if result_key == "push":
		result_profit.text = "Bet returned: %s chips" % game.bet
	elif result_key == "bust" or result_key == "lose":
		result_profit.text = "Lost %s chips" % game.bet
	else:
		result_profit.text = "+%s chips profit" % summary["profit"]

	_open_modal(result_modal)


func _show_shop_modal() -> void:
	shop_gold_value.text = "Gold: %s" % game.gold
	for child in shop_offers.get_children():
		child.queue_free()
	for child in owned_jokers.get_children():
		child.queue_free()

	for joker in game.shop_jokers:
		var card = PanelContainer.new()
		card.custom_minimum_size = Vector2(220, 180)
		_style_panel(card, FELT_ALT, BORDER, 14)
		var body = VBoxContainer.new()
		body.alignment = BoxContainer.ALIGNMENT_CENTER
		card.add_child(body)

		var title = Label.new()
		title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		title.add_theme_font_size_override("font_size", 22)
		title.add_theme_color_override("font_color", GOLD_BRIGHT)
		title.text = "%s  %s" % [joker["emoji"], joker["name"]]
		body.add_child(title)

		var desc = Label.new()
		desc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		desc.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		desc.add_theme_color_override("font_color", TEXT)
		desc.text = String(joker["desc"])
		body.add_child(desc)

		var buy_button = Button.new()
		var sold: bool = bool(joker.get("_sold", false))
		buy_button.text = "Sold" if sold else "Buy for %s gold" % joker["cost"]
		_style_button(buy_button, GOLD if not sold else FELT_PANEL, GOLD_BRIGHT if not sold else BORDER, Color("241a05") if not sold else DIM)
		buy_button.disabled = sold or game.gold < int(joker["cost"])
		buy_button.pressed.connect(_on_buy_joker_pressed.bind(String(joker["id"])))
		body.add_child(buy_button)
		shop_offers.add_child(card)

	if game.jokers.is_empty():
		var empty = Label.new()
		empty.add_theme_color_override("font_color", DIM)
		empty.text = "No jokers equipped."
		owned_jokers.add_child(empty)
	else:
		for joker in game.jokers:
			var owned_card = PanelContainer.new()
			owned_card.custom_minimum_size = Vector2(180, 140)
			_style_panel(owned_card, Color("142f1b"), GOLD, 12)
			var body = VBoxContainer.new()
			body.alignment = BoxContainer.ALIGNMENT_CENTER
			owned_card.add_child(body)

			var title = Label.new()
			title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			title.add_theme_color_override("font_color", GOLD_BRIGHT)
			title.text = "%s  %s" % [joker["emoji"], joker["name"]]
			body.add_child(title)

			var sell_button = Button.new()
			sell_button.text = "Sell for 1 gold"
			_style_button(sell_button, RED, Color("eb8a80"), Color.WHITE)
			sell_button.pressed.connect(_on_sell_joker_pressed.bind(String(joker["id"])))
			body.add_child(sell_button)
			owned_jokers.add_child(owned_card)

	_open_modal(shop_modal)


func _on_buy_joker_pressed(joker_id: String) -> void:
	game.buy_joker(joker_id)
	_refresh_all()
	_show_shop_modal()
	_flush_toasts()


func _on_sell_joker_pressed(joker_id: String) -> void:
	game.sell_joker(joker_id)
	_refresh_all()
	_show_shop_modal()
	_flush_toasts()


func _show_boss_modal() -> void:
	var boss: Dictionary = GameData.BOSS_DEF[game.active_rule]
	boss_name.text = String(boss["name"])
	boss_desc.text = String(boss["desc"])
	boss_target.text = "Target: %s chips earned" % game.blind_target()
	_open_modal(boss_modal)


func _show_game_over_modal() -> void:
	var blind: Array = game.current_blind()
	game_over_blind.text = "Reached Ante %s, Blind %s" % [blind[0], blind[1]]
	_open_modal(game_over_modal)


func _show_victory_modal() -> void:
	_open_modal(victory_modal)


func _open_modal(active_modal: PanelContainer) -> void:
	overlay.visible = true
	for modal in [result_modal, shop_modal, boss_modal, game_over_modal, victory_modal]:
		modal.visible = modal == active_modal


func _hide_all_modals() -> void:
	overlay.visible = false
	for modal in [result_modal, shop_modal, boss_modal, game_over_modal, victory_modal]:
		modal.visible = false


func _show_betting_controls() -> void:
	bet_row.visible = true
	deal_button.visible = true
	deal_button.disabled = false
	hit_button.visible = false
	stand_button.visible = false
	double_button.visible = false


func _show_play_controls() -> void:
	bet_row.visible = false
	deal_button.visible = false
	hit_button.visible = true
	stand_button.visible = true
	double_button.visible = true
	hit_button.disabled = false
	stand_button.disabled = false
	double_button.disabled = game.bankroll < game.bet


func _disable_play_controls() -> void:
	hit_button.disabled = true
	stand_button.disabled = true
	double_button.disabled = true


func _flush_toasts() -> void:
	for message in game.pop_toasts():
		toast_queue.append(message)
	_process_toast_queue()


func _process_toast_queue() -> void:
	if toast_showing or toast_queue.is_empty():
		return

	toast_showing = true
	var message: String = toast_queue.pop_front()
	toast_label.text = message
	toast_panel.visible = true
	toast_panel.modulate = Color(1, 1, 1, 0)

	var tween = create_tween()
	tween.tween_property(toast_panel, "modulate", Color.WHITE, 0.15)
	tween.tween_interval(1.3)
	tween.tween_property(toast_panel, "modulate", Color(1, 1, 1, 0), 0.25)
	tween.finished.connect(func() -> void:
		toast_panel.visible = false
		toast_showing = false
		_process_toast_queue()
	)
