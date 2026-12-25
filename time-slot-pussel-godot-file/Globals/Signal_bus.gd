extends Node
#handles global signals for comunication between unconected nodes

@warning_ignore_start("unused_signal")

signal save_requested(slot: int)
signal load_requested(slot: int)

signal resume_requested
signal restart_requested
signal main_menu_requested
signal level_requested

signal interactable_seen 
signal interactable_unseen
