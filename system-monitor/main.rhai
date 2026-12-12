
fn on_load() {
    register_command("systeme", "Informations système", "cmd_system");
    log_info("System Monitor chargé !");
}

fn cmd_system(args) {
    "🖥️ INFORMATIONS SYSTÈME" +
    "\nSystème : " + os_name() +
    "\nVersion AppDock : " + app_version() +
    "\nAPI plugins : " + api_version() +
    "\n\nCPU, RAM et disque ne sont pas encore accessibles via l'API plugins."
}
