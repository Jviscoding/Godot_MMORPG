extends Node

signal photon_connected
signal photon_disconnected
signal connection_failed(error)

signal room_joined
signal room_left

signal player_joined(player_id, user_id)
signal player_left(player_id, is_inactive)

const PHOTON_APP_ID = "bfc48cca-e024-4fed-95d9-26bc5ef41830"
const APP_VERSION = "1.0"
const REGION = "asia"

func _ready():
	Fusion.connected_to_photon.connect(_on_connected)
	Fusion.disconnected_from_photon.connect(_on_disconnected)
	Fusion.connection_failed.connect(_on_connection_failed)
	Fusion.connection_status_changed.connect(_on_connection_status_changed)
	
	  # Room callbacks
	Fusion.room_joined.connect(_on_room_joined)
	Fusion.room_left.connect(_on_room_left)

	# Player callbacks
	Fusion.player_joined.connect(_on_player_joined)
	Fusion.player_left.connect(_on_player_left)

	connect_to_photon.call_deferred()


func connect_to_photon():
	var user_id = "player_%d" % randi()

	# Configure Photon at runtime.
	Fusion.set_app_id(PHOTON_APP_ID)

	# Configure the application version.
	ProjectSettings.set_setting(
		"fusion/connection/app_version",
		APP_VERSION
	)

	print("Connecting to Photon...")

	# Connect using our selected region.
	Fusion.connect_to_photon(user_id, REGION)


func _on_connected():
	print("Successfully connected to Photon!")
	
	Fusion.create_room("HILLOW");
	photon_connected.emit()


func _on_connection_failed(error):
	print("Photon connection failed: ", error)
	connection_failed.emit()
	
	

# CONNECTION CALLBACKS



func _on_disconnected():
	print("Disconnected from Photon.")
	photon_disconnected.emit()




func _on_connection_status_changed(status):
	print("Photon connection status: ", status)


# ROOM CALLBACKS

func _on_room_joined():
	print("Successfully entered room!")
	print("Local Player ID: ", Fusion.get_local_player_id())
	print("Is Master Client: ", Fusion.is_master_client())
	room_joined.emit()


func _on_room_left():
	print("Left the room.")
	room_left.emit()


# PLAYER CALLBACKS

func _on_player_joined(player_id, user_id):
	print("Player joined: ", player_id, " User: ", user_id)
	player_joined.emit(player_id, user_id)


func _on_player_left(player_id, is_inactive):
	print("Player left: ", player_id, " Inactive: ", is_inactive)
	player_left.emit(player_id, is_inactive)
