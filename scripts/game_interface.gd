extends Control

@export var mic_bar: ProgressBar
@export var mic_bus_name := "MicRecord"

# Tuning
@export var smooth_speed := 12.0        # higher = snappier
@export var noise_gate_db := -55.0      # ignore quieter than this
@export var min_db := -50.0             # bottom of bar range
@export var max_db := -5.0              # top of bar range

var _target := 0.0

func _process(delta: float) -> void:
	var idx := AudioServer.get_bus_index(mic_bus_name)
	if idx == -1:
		return

	# Read the mic bus output loudness in dB (peak-ish)
	var db := AudioServer.get_bus_peak_volume_left_db(idx, 0)
	db = max(db, AudioServer.get_bus_peak_volume_right_db(idx, 0))

	# Noise gate
	if db < noise_gate_db:
		_target = 0.0
	else:
		# Map dB range to 0..1
		_target = clamp((db - min_db) / (max_db - min_db), 0.0, 1.0)

	# Smooth the bar
	mic_bar.value = lerp(mic_bar.value, _target, 1.0 - exp(-smooth_speed * delta))
