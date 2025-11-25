extends RefCounted
class_name PlayerData

const STATUS_ALIVE := 0
const STATUS_FOLDED := 1
const STATUS_LOST := 2

var id: int = 0               # 座位号或序号
var is_human: bool = true     # true=玩家, false=电脑
var name: String = ""         # 昵称/显示名称

var hand: Array = []          # 手牌数组（后面你可以改成自定义牌型类）
var chips: int = 1000         # 当前筹码
var status: int = STATUS_ALIVE
var current_bet: int = 0      # 本轮已下注
var total_bet: int = 0        # 本局总下注（可选）

func reset_for_new_round() -> void:
    hand.clear()
    status = STATUS_ALIVE
    current_bet = 0
    total_bet = 0

func fold() -> void:
    status = STATUS_FOLDED

func bet(amount: int) -> void:
    if amount <= 0:
        return
    amount = min(amount, chips)
    chips -= amount
    current_bet += amount
    total_bet += amount

func lose_all() -> void:
    chips = 0
    status = STATUS_LOST


