extends Node2D

const Layout := preload("res://scripts/station_layout.gd")
const MAILBOX_FRAMES := [
	preload("res://art/preview/mailbox_mail.png"),
	preload("res://art/preview/mailbox_transit.png"),
	preload("res://art/preview/mailbox_postcard.png"),
	preload("res://art/preview/mailbox_done.png"),
]


func update_station(state: int, train_x: int) -> void:
	$Train.position.x = train_x
	$Train.visible = train_x < Layout.CANVAS.x
	$Mailbox.texture = MAILBOX_FRAMES[state]
	$Loaf.visible = state == Layout.State.POST_DELIVERY_M2
	$Pill.visible = Layout.shows_pill(state)
	$Pill/Text.text = "Read Postcard" if state == Layout.State.ARRIVED_READY else "Open Mail"
