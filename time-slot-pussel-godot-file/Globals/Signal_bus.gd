extends Node
#handles global signals for comunication between unconected nodes

@warning_ignore_start("unused_signal")

signal save_requested(slot: int)
signal load_requested(slot: int)

signal interactable_seen 
signal interactable_unseen
