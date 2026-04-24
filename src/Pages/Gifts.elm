module Pages.Gifts exposing (view)

import Html exposing (..)
import Html.Attributes as Attr


view : Html msg
view =
    div [ Attr.class "page-gifts" ]
        [ pageHeader "gifts" 0
        , section [ Attr.class "gifts-section" ]
            [ h2 [] [ text "The Promise" ]
            , p [] [ text "A creative exchange — if we collaborate, I promise to give you something of value." ]
            , div [ Attr.class "gifts-list" ]
                [ giftItem "Time" "Deep focus, uninterrupted hours on what matters."
                , giftItem "Code" "Clean, documented, future-proof implementations."
                , giftItem "Vision" "A perspective that challenges assumptions."
                , giftItem "Craft" "Pixel-perfect execution, no shortcuts."
                ]
            ]
        ]


pageHeader : String -> Int -> Html msg
pageHeader title count =
    div [ Attr.class "page-header" ]
        [ h1 [] [ text title ]
        ]


giftItem : String -> String -> Html msg
giftItem title description =
    div [ Attr.class "gift-item" ]
        [ h3 [] [ text title ]
        , p [] [ text description ]
        ]
