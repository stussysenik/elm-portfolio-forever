module Pages.Academia exposing (view)

import Html exposing (..)
import Html.Attributes as Attr


view : Html msg
view =
    div [ Attr.class "page-academia" ]
        [ pageHeader "re:mix" 0
        , section [ Attr.class "academia-section" ]
            [ p [ Attr.class "academia-intro" ] [ text "Research, experiments, and remixes at the intersection of technology and culture." ]
            , div [ Attr.class "academia-grid" ]
                [ academiaItem "PH-213" "Electricity, Current and Magnetism visualization" "/works"
                , academiaItem "Wavelength Radio" "Experimental audio platform" "/works"
                , academiaItem "Creative Block" "Generative art intervention" "/works"
                ]
            ]
        ]


pageHeader : String -> Int -> Html msg
pageHeader title count =
    div [ Attr.class "page-header" ]
        [ h1 [] [ text title ]
        ]


academiaItem : String -> String -> String -> Html msg
academiaItem title description url =
    a [ Attr.href url, Attr.class "academia-item" ]
        [ h3 [] [ text title ]
        , p [] [ text description ]
        ]
