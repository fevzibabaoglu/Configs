menu(type="taskbar" vis=key.shift() or key.lbutton() pos=0 title=app.name image=\uE249)
{
	item(title="Manager" image=\uE0F3 admin cmd='"@app.exe"')
	item(title="Directory" image=\uE0E8 cmd='"@app.dir"')
	item(title='v@app.ver' vis=label)
}

menu(where=@(this.count == 0) type='taskbar' image=icon.settings expanded=true)
{
	item(title=title.task_manager sep=both image=icon.task_manager cmd='taskmgr.exe')
	item(title=title.taskbar_Settings image=inherit cmd='ms-settings:taskbar')
	item(title=title.settings image=icon.settings(auto, image.color1) cmd='ms-settings:')
	item(vis=key.shift() title=title.exit_explorer sep=both cmd=command.restart_explorer)
}
