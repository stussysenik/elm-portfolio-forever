module Pages.Process exposing (view)

import Data.Content as Content
import Html exposing (..)
import Html.Attributes as Attr


view : Html msg
view =
    div [ Attr.class "page-process" ]
        [ pageHeader "process" 0
        , div [ Attr.class "process-steps" ]
            (List.map processStep Content.processSteps)
        ]


pageHeader : String -> Int -> Html msg
pageHeader title count =
    div [ Attr.class "page-header" ]
        [ h1 [] [ text title ]
        ]


processStep : Content.ProcessStep -> Html msg
processStep step =
    div [ Attr.class "process-step" ]
        [ pre [ Attr.class "process-ascii" ] [ text step.ascii ]
        , div [ Attr.class "process-content" ]
            [ span [ Attr.class "process-number" ] [ text step.number ]
            , h3 [] [ text step.title ]
            , p [] [ text step.description ]
            ]
        ]
