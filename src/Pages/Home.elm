module Pages.Home exposing (view)

import Data.Content as Content
import Html exposing (..)
import Html.Attributes as Attr


view : Html msg
view =
    div [ Attr.class "page-home" ]
        [ heroSection
        , sectionPreview "works" "/works" (List.take 5 Content.sortedWorks)
        , sectionPreview "talks" "/talks" (List.take 3 Content.sortedTalks)
        , sectionPreview "cv" "/cv" []
        ]


heroSection : Html msg
heroSection =
    section [ Attr.class "hero" ]
        [ div [ Attr.class "hero-content" ]
            [ h1 [ Attr.class "hero-name" ] [ text Content.profile.name ]
            , p [ Attr.class "hero-tagline" ] [ text Content.siteConfig.tagline ]
            , p [ Attr.class "hero-bio" ] [ text Content.profile.shortBio ]
            , div [ Attr.class "hero-meta" ]
                [ span [ Attr.class "hero-location" ] [ text Content.profile.location ]
                , span [ Attr.class "hero-edition" ] [ text ("Edition " ++ Content.profile.edition) ]
                ]
            ]
        ]


sectionPreview : String -> String -> List Content.Entry -> Html msg
sectionPreview title route entries =
    section [ Attr.class "section-preview" ]
        [ div [ Attr.class "section-header" ]
            [ a [ Attr.href route, Attr.class "section-title" ] [ text title ]
            , span [ Attr.class "section-count" ] [ text (String.fromInt (List.length entries)) ]
            ]
        , if List.isEmpty entries then
            text ""
          else
            ul [ Attr.class "entry-list" ]
                (List.map entryItem entries)
        ]


entryItem : Content.Entry -> Html msg
entryItem entry =
    li [ Attr.class "entry" ]
        [ span [ Attr.class "entry-date" ] [ text (formatDate entry) ]
        , span [ Attr.class "entry-title" ] [ text entry.title ]
        , div [ Attr.class "entry-links" ]
            (List.map (\link -> a [ Attr.href link.url ] [ text link.label ]) entry.links)
        ]


formatDate : Content.Entry -> String
formatDate entry =
    case entry.month of
        Just month ->
            String.fromInt entry.year ++ "." ++ String.padLeft 2 '0' (String.fromInt month)

        Nothing ->
            String.fromInt entry.year
