extends RefCounted

const SUITS := ["♠", "♥", "♦", "♣"]
const RANKS := ["2", "3", "4", "5", "6", "7", "8", "9", "10", "J", "Q", "K", "A"]
const N_DECKS := 6
const MAX_JOKERS := 4

const HI_LO := {
	"2": 1,
	"3": 1,
	"4": 1,
	"5": 1,
	"6": 1,
	"7": 0,
	"8": 0,
	"9": 0,
	"10": -1,
	"J": -1,
	"Q": -1,
	"K": -1,
	"A": -1,
}

const BLINDS := [
	[1, 1, "Small Blind", 150, 3, false, ""],
	[1, 2, "Big Blind", 280, 4, false, ""],
	[1, 3, "The Shark", 450, 5, true, "shark"],
	[2, 1, "Small Blind", 450, 4, false, ""],
	[2, 2, "Big Blind", 700, 5, false, ""],
	[2, 3, "The Mirror", 1000, 6, true, "mirror"],
	[3, 1, "Small Blind", 800, 5, false, ""],
	[3, 2, "Big Blind", 1150, 6, false, ""],
	[3, 3, "The Flood", 1600, 8, true, "flood"],
]

const BOSS_DEF := {
	"shark": {
		"name": "The Shark",
		"desc": "All pushes count as losses. No such thing as a tie.",
	},
	"mirror": {
		"name": "The Mirror",
		"desc": "Dealer plays with both cards face up. You can see everything.",
	},
	"flood": {
		"name": "The Flood",
		"desc": "Each hand costs an extra 20 chips as a house ante before cards are dealt.",
	},
}

const ALL_JOKERS := [
	{
		"id": "accountant",
		"emoji": "🧮",
		"name": "The Accountant",
		"desc": "Win at True Count >= 3: +55 chips",
		"cost": 3,
	},
	{
		"id": "deadmans",
		"emoji": "💀",
		"name": "Dead Man's Hand",
		"desc": "Natural blackjack: +120 bonus chips",
		"cost": 4,
	},
	{
		"id": "highroller",
		"emoji": "🎲",
		"name": "High Roller",
		"desc": "Win streak bonus: +18 chips per win in streak",
		"cost": 3,
	},
	{
		"id": "daredevil",
		"emoji": "🎯",
		"name": "The Daredevil",
		"desc": "Double down wins pay 3x instead of 2x",
		"cost": 4,
	},
	{
		"id": "perfectionist",
		"emoji": "✨",
		"name": "Perfectionist",
		"desc": "Win with exactly 21 (not natural): +90 chips",
		"cost": 4,
	},
	{
		"id": "deckdiver",
		"emoji": "🤿",
		"name": "Deck Diver",
		"desc": "Each win: +(True Count x 18) bonus chips",
		"cost": 5,
	},
	{
		"id": "coward",
		"emoji": "🐔",
		"name": "The Coward",
		"desc": "Stand on <= 15 and win: +45 chips",
		"cost": 3,
	},
	{
		"id": "midas",
		"emoji": "💛",
		"name": "Midas Touch",
		"desc": "Win with a face card in hand: +35 chips",
		"cost": 3,
	},
]

const RESULT_MAP := {
	"bj": {
		"class": "bj",
		"title": "BLACKJACK!",
		"subtitle": "Natural 21. The house is shaking.",
	},
	"win": {
		"class": "win",
		"title": "WIN",
		"subtitle": "Dealer takes the L.",
	},
	"bust": {
		"class": "lose",
		"title": "BUST",
		"subtitle": "Over 21. Chips gone.",
	},
	"lose": {
		"class": "lose",
		"title": "LOSE",
		"subtitle": "Dealer wins this one.",
	},
	"push": {
		"class": "push",
		"title": "PUSH",
		"subtitle": "Tie. Bet returned.",
	},
}
