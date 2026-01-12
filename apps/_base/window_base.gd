class_name WindowBase extends Panel

# --- SINAIS ---
signal close_requested(window: WindowBase)
signal focus_requested(window: WindowBase)
signal minimize_requested(window: WindowBase)
signal maximize_requested(window: WindowBase)

# --- REFERÊNCIAS ---
@onready var title_label: Label = $TitleBar/TitleLabel
@onready var icon_texture: TextureRect = $TitleBar/Icon
@onready var close_btn: Button = $TitleBar/ButtonContainer/CloseButton
@onready var min_btn: Button = $TitleBar/ButtonContainer/MinimizeButton
@onready var max_btn: Button = $TitleBar/ButtonContainer/MaximizeButton
@onready var resize_handle: Control = $ResizeHandle

# Dados do App atual
var app_data: AppDefinition

func _ready() -> void:
	# 1. Conectar os botões aos sinais
	close_btn.pressed.connect(func(): close_requested.emit(self))
	min_btn.pressed.connect(func(): minimize_requested.emit(self))
	max_btn.pressed.connect(func(): maximize_requested.emit(self))
	
	# 2. Detectar clique na própria janela para focar
	gui_input.connect(_on_gui_input)
	#resize_handle.mouse_default_cursor_shape = Control.CURSOR_FDIAGSIZE

# --- CONFIGURAÇÃO ---
func setup(data: AppDefinition) -> void:
	app_data = data
	title_label.text = data.display_name
	if data.icon:
		icon_texture.texture = data.icon

# --- INTERAÇÃO BÁSICA ---s
func _on_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		focus_requested.emit(self)
