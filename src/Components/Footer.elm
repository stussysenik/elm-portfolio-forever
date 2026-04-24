module Components.Footer exposing (Config, view)

import Html exposing (..)
import Html.Attributes as Attr
import Html.Events as Events
import Theme exposing (Font(..), Theme(..))


type alias Config msg =
    { currentPath : String
    , pragueTime : String
    , profileAvailable : Bool
    , onThemeChange : msg
    , onFontChange : msg
    , theme : Theme
    , font : Font
    , navParadigm : Bool
    }


view : Config msg -> Html msg
view config =
    let
        sidebarClass =
            if config.navParadigm then
                "terminal--sidebar"
            else
                ""
    in
    footer [ Attr.class ("terminal " ++ sidebarClass) ]
        [ div [ Attr.class "terminal-left" ]
            [ span [ Attr.class "terminal-edition" ] [ text ("Made with love in Bed-Stuy by STÜSSY SENIK · " ++ String.fromInt 2026) ]
            , span [ Attr.class "terminal-sep" ] [ text "·" ]
            , span [ Attr.class "terminal-path" ] [ text config.currentPath ]
            ]
        , div [ Attr.class "terminal-right" ]
            [ if config.profileAvailable then
                span [ Attr.class "terminal-status" ]
                    [ span [ Attr.class "status-indicator" ] []
                    , text "available"
                    ]
              else
                text ""
            , span [ Attr.class "terminal-sep" ] [ text "·" ]
            , div [ Attr.class "terminal-controls" ]
                [ button
                    [ Attr.class "control-btn"
                    , Events.onClick config.onThemeChange
                    , Attr.title "Cycle theme (T)"
                    ]
                    [ text (themeLabel config.theme) ]
                , button
                    [ Attr.class "control-btn"
                    , Events.onClick config.onFontChange
                    , Attr.title "Cycle font (F)"
                    ]
                    [ text (fontLabel config.font) ]
                ]
            ]
        ]


themeLabel : Theme -> String
themeLabel theme =
    case theme of
        Minimal -> "MINIMAL"
        BW -> "B&W"
        Studio -> "STUDIO"
        Terminal -> "TERMINAL"
        Darkroom -> "DARKROOM"
        Carbon -> "CARBON"


fontLabel : Font -> String
fontLabel font =
    case font of
        Inter -> "INTER"
        Crimson -> "CRIMSON"
        JetBrains -> "JETBRAINS"
        Fira -> "FIRA"
        SpaceGrotesk -> "SPACE"
        Rubik -> "RUBIK"
        IBMPlex -> "IBM PLEX"
        Times -> "TIMES"
        Helvetica -> "HELVETICA"
