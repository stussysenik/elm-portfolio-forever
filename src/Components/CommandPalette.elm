module Components.CommandPalette exposing (Config, Msg(..), view)

import Html exposing (..)
import Html.Attributes as Attr
import Html.Events as Events
import Json.Decode as Decode
import Route exposing (Route)


type Msg
    = SelectRoute Route
    | Close


type alias Config msg =
    { routes : List ( String, Route )
    , onSelect : Route -> msg
    , onClose : msg
    }


view : Config msg -> Html msg
view config =
    div [ Attr.class "command-palette-overlay", Events.onClick config.onClose ]
        [ div [ Attr.class "command-palette", Events.stopPropagationOn "click" (Decode.succeed ( config.onClose, True )) ]
            [ div [ Attr.class "command-palette-header" ]
                [ text "Command Palette"
                , kbd [ Attr.class "command-palette-kbd" ] [ text "ESC" ]
                ]
            , div [ Attr.class "command-palette-list" ]
                (List.map (paletteItem config) config.routes)
            , div [ Attr.class "command-palette-hint" ]
                [ text "Type a command or use vim-style navigation" ]
            ]
        ]


paletteItem : Config msg -> ( String, Route ) -> Html msg
paletteItem config ( shortcut, route ) =
    button
        [ Attr.class "command-palette-item"
        , Events.onClick (config.onSelect route)
        ]
        [ span [ Attr.class "command-palette-shortcut" ] [ text shortcut ]
        , span [ Attr.class "command-palette-label" ] [ text (Route.toString route) ]
        ]
