
fn on_load() {
    register_command(
        "app-update",
        "Informations sur les mises à jour",
        "cmd_update"
    );

    log_info("App Updater chargé !");
}

fn cmd_update(args) {
    "⬆️ APP UPDATER\n\n" +
    "Version installée : " + app_version() +
    "\n\nPour mettre à jour tes plugins :\n" +
    "1. Ouvre AppDock.\n" +
    "2. Va dans Plugins.\n" +
    "3. Ouvre Mises à jour.\n\n" +
    "La mise à jour de l'application nécessite un mécanisme natif."
}
