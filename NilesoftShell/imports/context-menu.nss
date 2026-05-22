// Remove Win11 Default
remove(
	mode=mode.multiple
	where=this.id(
		id.share,
		id.restore_previous_versions,
		id.cast_to_device,
		id.give_access_to,
		id.include_in_library,
		id.pin_current_folder_to_quick_access,
		id.pin_to_quick_access,
		id.pin_to_start,
		id.pin_to_taskbar,
		id.customize_this_folder,
		id.map_network_drive,
		id.disconnect_network_drive,
		id.eject,
		id.copy_as_path,
		id.create_shortcut,
		id.open_in_new_process
	)
)
remove(
	find="Scan with Microsoft Defender|Add to Favorites"
)

// Remove Custom
remove(
	find="Open with Visual Studio|Run with PowerShell|Open Linux shell here|Open PowerShell window here|Browse path with PeaZip|Open Git GUI here|Open Git Bash here|Play with VLC media player|Add to VLC media player's Playlist|AMD Software: Adrenalin Edition"
)
remove(
	find="Extract here (smart new folder)|Open as archive|Browse path with PeaZip|Encrypt (7Z)|Convert|CRC, hash and file tools"
	in="PeaZip"
)


modify(
	mode=mode.multiple
	where=this.id(
		id.open_in_new_tab,
		id.open_in_new_window,
		id.set_as_desktop_background,
		id.rotate_left,
		id.rotate_right,
		id.format,
		id.print
	)
	pos=1
	menu=title.more_options
)

menu(type='file|dir|drive|namespace|back' title=title.copy_path image=icon.copy_path)
{
	item(where=sel.count > 1 title='Copy (@sel.count) items selected' cmd=command.copy(sel(false, "\n")))
	item(mode="single" title=@sel.path tip=sel.path cmd=command.copy(sel.path))
	item(mode="single" type='file' separator="before" find='.lnk' title='open file location')
	separator
	item(mode="single" where=@sel.parent.len>3 title=sel.parent cmd=@command.copy(sel.parent))
	separator
	item(mode="single" type='file|dir|back.dir' title=sel.file.name cmd=command.copy(sel.file.name))
	item(mode="single" type='file' where=sel.file.len != sel.file.title.len title=@sel.file.title cmd=command.copy(sel.file.title))
	item(mode="single" type='file' where=sel.file.ext.len>0 title=sel.file.ext cmd=command.copy(sel.file.ext))
}


// Other
modify(
	type="recyclebin"
	where=window.is_desktop and this.id==id.empty_recycle_bin
	pos=1
	sep
)
