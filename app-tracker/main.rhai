
fn on_load() {
    register_command(
        "dernier-app",
        "Afficher la dernière application lancée",
        "last_app"
    );

    log_info("App Tracker chargé !");
}

fn on_app_launched(app) {
    storage_set("last_app", app.name);

    log_info("Application lancée : " + app.name);
}

fn last_app(args) {
    let name = storage_get("last_app");

    if name == () || name == "" {
        return "Aucune application lancée pour le moment.";
    }

    "🚀 Dernière application lancée : " + name
}
