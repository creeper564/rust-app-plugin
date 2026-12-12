
fn on_load() {
    register_command(
        "commandes",
        "Afficher les commandes disponibles",
        "show_commands"
    );

    register_panel(
        "command-explorer",
        "⌨️ Commandes",
        "commands_panel"
    );

    log_info("Command Explorer chargé !");
}

fn show_commands(args) {
    "⌨️ COMMANDES APPDOCK\n\n\
/aide - Afficher l'aide\n\
/plugins - État des plugins\n\
/commandes - Afficher cette liste\n\n\
Commandes personnalisées :\n\
Utilise /aide pour consulter les commandes disponibles."
}

fn commands_panel() {
    [
        #{
            type: "heading",
            text: "⌨️ Command Explorer"
        },
        #{
            type: "label",
            text: "Commandes intégrées"
        },
        #{
            type: "label",
            text: "/aide - Aide générale"
        },
        #{
            type: "label",
            text: "/plugins - Liste des plugins"
        },
        #{
            type: "label",
            text: "/commandes - Liste des commandes"
        },
        #{
            type: "separator"
        },
        #{
            type: "label",
            text: "Pour découvrir les commandes des plugins, consulte leurs documentations."
        }
    ]
}
