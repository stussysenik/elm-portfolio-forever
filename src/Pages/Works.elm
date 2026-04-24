module Pages.Works exposing (view)

import Data.Content as Content
import Html exposing (..)
import Html.Attributes as Attr


view : Html msg
view =
    div [ Attr.class "page-works" ]
        [ pageHeader "works" (List.length Content.sortedWorks)
        , ul [ Attr.class "entry-list" ]
            (List.map worksEntry Content.sortedWorks)
        ]


pageHeader : String -> Int -> Html msg
pageHeader title count =
    div [ Attr.class "page-header" ]
        [ h1 [] [ text title ]
        , span [ Attr.class "page-count" ] [ text ("(" ++ String.fromInt count ++ ")") ]
        ]


worksEntry : Content.Entry -> Html msg
worksEntry entry =
    let
        highlightAttr =
            case entry.featured of
                Just f ->
                    case Content.getHighlight entry of
                        Just h -> Attr.attribute "data-highlight" h
                        Nothing -> Attr.class ""

                Nothing ->
                    Attr.class ""
    in
    li [ Attr.class "entry", highlightAttr ]
        [ span [ Attr.class "entry-date" ] [ text (formatDate entry) ]
        , span [ Attr.class "entry-title" ] [ text entry.title ]
        , div [ Attr.class "entry-meta" ]
            [ case entry.category of
                Just cat -> span [ Attr.class ("badge badge--" ++ categoryClass cat) ] [ text cat ]
                Nothing -> text ""
            , div [ Attr.class "entry-links" ]
                (List.map (\link -> a [ Attr.href link.url, Attr.target "_blank", Attr.rel "noopener" ] [ text link.label ]) entry.links)
            ]
        ]


categoryClass : String -> String
categoryClass cat =
    case cat of
        "design" -> "design"
        "technology" -> "technology"
        "art" -> "art"
        "film" -> "film"
        "science" -> "technology"
        "tool" -> "technology"
        "AR/XR" -> "technology"
        "music DJ" -> "art"
        "personal software" -> "technology"
        _ -> "design"


formatDate : Content.Entry -> String
formatDate entry =
    case entry.month of
        Just month ->
            String.fromInt entry.year ++ "." ++ String.padLeft 2 '0' (String.fromInt month)

        Nothing ->
            String.fromInt entry.year
