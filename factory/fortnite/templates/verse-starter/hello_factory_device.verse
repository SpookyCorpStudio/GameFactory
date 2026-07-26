using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }
using { /UnrealEngine.com/Temporary/Diagnostics }

# Device Verse de DÉPART de l'usine.
# Remplace-le par la logique de ta map. À coller dans un projet UEFN,
# puis "Build Verse Code". @editable expose des champs/références dans l'éditeur.
#
# ⚠️ Avant de te fier à ce code : valide chaque API contre les fichiers
#    verse.digest de TON projet UEFN (les API Verse évoluent).
hello_factory_device := class(creative_device):

    # Délai (en secondes) avant le 2e message. Réglable dans l'éditeur UEFN.
    @editable
    MessageDelaySeconds : float = 2.0

    # Appelé au démarrage de l'expérience.
    OnBegin<override>()<suspends>:void=
        Print("Map d'usine — remplace ce device par ta logique.")
        Sleep(MessageDelaySeconds)
        Print("Astuce : valide toujours ton Verse contre verse.digest.")
