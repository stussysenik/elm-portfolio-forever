module Pages.Blog exposing (view)

import Html exposing (..)
import Html.Attributes as Attr


view : Html msg
view =
    div [ Attr.class "page-blog" ]
        [ pageHeader "blog" 0
        , section [ Attr.class "blog-section" ]
            [ p [ Attr.class "blog-intro" ] [ text "Short notes on design, engineering, and creative technology." ]
            , div [ Attr.class "blog-empty" ]
                [ text "Coming soon — building a new writing practice." ]
            ]
        ]


pageHeader : String -> Int -> Html msg
pageHeader title count =
    div [ Attr.class "page-header" ]
        [ h1 [] [ text title ]
        ]
