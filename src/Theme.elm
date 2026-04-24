module Theme exposing (Font(..), Matrix(..), Theme(..), fontToString, matrixToString, stringToFont, stringToMatrix, stringToTheme, themeToString)


type Theme
    = Minimal
    | BW
    | Studio
    | Terminal
    | Darkroom
    | Carbon


type Font
    = Inter
    | Crimson
    | JetBrains
    | Fira
    | SpaceGrotesk
    | Rubik
    | IBMPlex
    | Times
    | Helvetica


type Matrix
    = Default
    | Minimalist
    | Brutalist
    | NightVision


themeToString : Theme -> String
themeToString theme =
    case theme of
        Minimal ->
            "minimal"

        BW ->
            "bw"

        Studio ->
            "studio"

        Terminal ->
            "terminal"

        Darkroom ->
            "darkroom"

        Carbon ->
            "carbon"


stringToTheme : String -> Theme
stringToTheme str =
    case str of
        "bw" ->
            BW

        "studio" ->
            Studio

        "terminal" ->
            Terminal

        "darkroom" ->
            Darkroom

        "carbon" ->
            Carbon

        _ ->
            Minimal


fontToString : Font -> String
fontToString font =
    case font of
        Inter ->
            "inter"

        Crimson ->
            "crimson"

        JetBrains ->
            "jetbrains"

        Fira ->
            "fira"

        SpaceGrotesk ->
            "space"

        Rubik ->
            "rubik"

        IBMPlex ->
            "ibm-plex"

        Times ->
            "times"

        Helvetica ->
            "helvetica"


stringToFont : String -> Font
stringToFont str =
    case str of
        "crimson" ->
            Crimson

        "jetbrains" ->
            JetBrains

        "fira" ->
            Fira

        "space" ->
            SpaceGrotesk

        "rubik" ->
            Rubik

        "ibm-plex" ->
            IBMPlex

        "times" ->
            Times

        "helvetica" ->
            Helvetica

        _ ->
            Inter


matrixToString : Matrix -> String
matrixToString matrix =
    case matrix of
        Default ->
            "default"

        Minimalist ->
            "minimalist"

        Brutalist ->
            "brutalist"

        NightVision ->
            "night-vision"


stringToMatrix : String -> Matrix
stringToMatrix str =
    case str of
        "minimalist" ->
            Minimalist

        "brutalist" ->
            Brutalist

        "night-vision" ->
            NightVision

        _ ->
            Default
