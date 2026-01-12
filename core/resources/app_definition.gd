class_name AppDefinition extends Resource

# Essas são as informações que todo App no sistema PRECISA ter
@export_group("Identity")
@export var id: String = "app_id" # Ex: "notepad"
@export var display_name: String = "New App" # O nome que aparece na tela

@export_group("Visual")
@export var icon: Texture2D # O ícone para a área de trabalho/barra

@export_group("System")
@export var window_scene: PackedScene # A cena .tscn da janela que vai abrir
@export var allow_multiple: bool = false # Posso abrir várias janelas desse app?
