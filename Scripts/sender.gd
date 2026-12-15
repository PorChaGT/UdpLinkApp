extends Node
var udp = PacketPeerUDP.new()
var target_ip ="192.168.1.50"
var target_port = 4210
var connected = false
var send_time = 0.0
@export var send_interval = 0.033 # Intervalo de envío en segundos
@onready var timer: Timer = $Timer
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var error = udp.connect_to_host(target_ip, target_port)
	if error != OK:
		print("whoops! couldn't connect", error)
		connected = false
	else:
		print("Conectado a ", target_ip, ":", target_port)
		connected = true
		send_udp_inputs(str(Global.send))
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not connected:
		return
	send_time += delta
	if send_time >= send_interval:
		send_time = 0.0
		send_udp_inputs(Global.send)
	pass
	
func send_udp_inputs(mensaje: String) -> void:
	var packet_data = mensaje.to_utf8_buffer()
	
	# enviar el paquete
	var error = udp.put_packet(packet_data)
	if error != OK:
		print("error while sending udp packet")
