module Pages.Talks exposing (view)

import Data.Content as Content
import Html exposing (..)
import Html.Attributes as Attr


view : Html msg
view =
    div [ Attr.class "page-talks" ]
        [ pageHeader "talks" (List.length Content.sortedTalks)
        , ul [ Attr.class "entry-list" ]
            (List.map talksEntry Content.sortedTalks)
        , if List.length Content.sortedInterviews > 0 then
            div [ Attr.class "page-section" ]
                [ h2 [ Attr.class "section-title" ] [ text "interviews" ]
                , ul [ Attr.class "entry-list" ]
                    (List.map talksEntry Content.sortedInterviews)
                ]
          else
            text ""
        ]


pageHeader : String -> Int -> Html msg
pageHeader title count =
    div [ Attr.class "page-header" ]
        [ h1 [] [ text title ]
        , span [ Attr.class "page-count" ] [ text ("(" ++ String.fromInt count ++ ")") ]
        ]


talksEntry : Content.Entry -> Html msg
talksEntry entry =
    li [ Attr.class "entry" ]
        [ span [ Attr.class "entry-date" ] [ text (formatDate entry) ]
        , span [ Attr.class "entry-title" ] [ text entry.title ]
        , div [ Attr.class "entry-links" ]
            (List.map (\link -> a [ Attr.href link.url, Attr.target "_blank", Attr.rel "noopener" ] [ text link.label ]) entry.links)
        ]


formatDate : Content.Entry -> String
formatDate entry =
    case entry.month of
        Just month ->
            String.fromInt entry.year ++ "." ++ String.padLeft 2 '0' (String.fromInt month)

        Nothing ->
            String.fromInt entry.year
