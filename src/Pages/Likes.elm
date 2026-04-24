module Pages.Likes exposing (view)

import Html exposing (..)
import Html.Attributes as Attr


view : Html msg
view =
    div [ Attr.class "page-likes" ]
        [ pageHeader "likes" 0
        , section [ Attr.class "likes-section" ]
            [ p [ Attr.class "likes-intro" ] [ text "A curated collection of bookmarks, references, and things that inspire." ]
            , ul [ Attr.class "likes-list" ]
                [ likeItem "Designing Interfaces" "Jenifer Tidwell" "https://www.amazon.com/Designing-Interfaces-Patterns-Effective-Interaction/dp/1449379702"
                , likeItem "The Nature of Code" "Daniel Shiffman" "https://natureofcode.com/"
                , likeItem "Generative Design" "Hartmut Bohnacker" "https://www.generative-design.com/"
                , likeItem "Refactoring UI" "Adam Wathan & Steve Schoger" "https://www.refactoringui.com/"
                , likeItem "The Elements of Typographic Style" "Robert Bringhurst" "https://www.amazon.com/Elements-Typographic-Style-Robert-Bringhurst/dp/0881792128"
                ]
            ]
        ]


pageHeader : String -> Int -> Html msg
pageHeader title count =
    div [ Attr.class "page-header" ]
        [ h1 [] [ text title ]
        ]


likeItem : String -> String -> String -> Html msg
likeItem title author url =
    li [ Attr.class "like-item" ]
        [ a [ Attr.href url, Attr.target "_blank", Attr.rel "noopener", Attr.class "like-title" ] [ text title ]
        , span [ Attr.class "like-author" ] [ text ("by " ++ author) ]
        ]
