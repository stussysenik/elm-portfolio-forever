module Pages.NotFound exposing (view)

import Html exposing (..)
import Html.Attributes as Attr


view : Html msg
view =
    div [ Attr.class "page-not-found" ]
        [ h1 [] [ text "404" ]
        , p [] [ text "This page does not exist." ]
        , a [ Attr.href "/", Attr.class "not-found-link" ] [ text "← Back to home" ]
        ]
