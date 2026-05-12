settings
{
	priority = 1
	showdelay = 100

	exclude.where = !process.is_explorer
	modify.remove.duplicate = 1
	tip.enabled = true
}

menu(mode="multiple" title=title.more_options image=icon.more_options)
{
}

import 'imports/theme.nss'
import 'imports/images.nss'

import 'imports/taskbar.nss'
import 'imports/context-menu.nss'
