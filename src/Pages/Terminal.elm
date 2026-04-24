module Pages.Terminal exposing (view)

import Html exposing (..)
import Html.Attributes as Attr


view : Html msg
view =
    div [ Attr.class "page-terminal" ]
        [ div [ Attr.class "terminal-window" ]
            [ div [ Attr.class "terminal-header" ]
                [ span [ Attr.class "terminal-dot terminal-dot--red" ] []
                , span [ Attr.class "terminal-dot terminal-dot--yellow" ] []
                , span [ Attr.class "terminal-dot terminal-dot--green" ] []
                , span [ Attr.class "terminal-title" ] [ text "stussysenik@portfolio ~ " ]
                ]
            , div [ Attr.class "terminal-body" ]
                [ terminalLine "$ whoami" "stussysenik"
                , terminalLine "$ cat role.txt" "Design Engineer · Creative Producer"
                , terminalLine "$ ls skills/" "design/ technology/ art/ film/"
                , terminalLine "$ ls tools/" "unreal-engine/ blender/ figma/ three-js/"
                , terminalLine "$ cat location.txt" "NYC / PRAGUE"
                , terminalLine "$ uptime" "8+ years of creative technology"
                , terminalInput
                ]
            ]
        ]


terminalLine : String -> String -> Html msg
terminalLine command output =
    div [ Attr.class "terminal-line" ]
        [ span [ Attr.class "terminal-prompt" ] [ text command ]
        , span [ Attr.class "terminal-output" ] [ text output ]
        ]


terminalInput : Html msg
terminalInput =
    div [ Attr.class "terminal-line terminal-line--input" ]
        [ span [ Attr.class "terminal-prompt" ] [ text "$" ]
        , span [ Attr.class "terminal-cursor" ] [ text "_" ]
        ]
