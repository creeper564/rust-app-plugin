
fn on_load() {
    register_command(
        "mdp",
        "Conseils pour les mots de passe",
        "cmd_password"
    );

    log_info("Password Generator chargé !");
}

fn cmd_password(args) {
    "🔐 SÉCURITÉ DES MOTS DE PASSE\n\n" +
    "Utilise un gestionnaire de mots de passe reconnu.\n" +
    "Privilégie des mots de passe uniques et longs.\n" +
    "Ne partage jamais tes mots de passe dans le chat.\n\n" +
    "La génération cryptographique nécessite une API native supplémentaire."
}
