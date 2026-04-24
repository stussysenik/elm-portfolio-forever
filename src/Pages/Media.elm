module Pages.Media exposing (view)

import Data.Content as Content
import Html exposing (..)
import Html.Attributes as Attr


view : Html msg
view =
    div [ Attr.class "page-media" ]
        [ pageHeader "media" 0
        , section [ Attr.class "media-section" ]
            [ p [ Attr.class "media-intro" ] [ text "A collection of moving images, sound, and interactive experiments." ]
            , div [ Attr.class "media-grid" ]
                (List.map galleryItem Content.galleryItems)
            ]
        ]


pageHeader : String -> Int -> Html msg
pageHeader title count =
    div [ Attr.class "page-header" ]
        [ h1 [] [ text title ]
        ]


galleryItem : Content.GalleryItem -> Html msg
galleryItem item =
    div [ Attr.class "media-item" ]
        [ div [ Attr.class "media-thumbnail" ]
            [ text item.title ]
        , div [ Attr.class "media-info" ]
            [ h3 [] [ text item.title ]
            , span [ Attr.class "media-year" ] [ text (String.fromInt item.year) ]
            , div [ Attr.class "media-categories" ]
                (List.map (\cat -> span [ Attr.class ("badge badge--" ++ cat) ] [ text cat ]) item.category)
            ]
        ]
