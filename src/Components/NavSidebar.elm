module Components.NavSidebar exposing (Config, view)

import Html exposing (..)
import Html.Attributes as Attr


type alias Config msg =
    { navItems : List { href : String, label : String, archived : Bool }
    , socialLinks : List { label : String, url : String }
    , profileName : String
    , currentPath : String
    , profileAvailable : Bool
    , onNavigate : msg
    }


view : Config msg -> Html msg
view config =
    aside [ Attr.class "sidebar-nav" ]
        [ div [ Attr.class "sidebar-header" ]
            [ a [ Attr.href "/", Attr.class "sidebar-name" ] [ text config.profileName ]
            , if config.profileAvailable then
                div [ Attr.class "sidebar-status" ]
                    [ span [ Attr.class "status-indicator" ] []
                    , text "available"
                    ]
              else
                text ""
            ]
        , nav [ Attr.class "sidebar-links" ]
            (List.map (navLink config) config.navItems)
        , if List.length config.socialLinks > 0 then
            div [ Attr.class "sidebar-social" ]
                [ div [ Attr.class "sidebar-section-label" ] [ text "connections" ]
                , div [ Attr.class "sidebar-social-links" ]
                    (List.map socialLink config.socialLinks)
                ]
          else
            text ""
        ]


navLink : Config msg -> { href : String, label : String, archived : Bool } -> Html msg
navLink config item =
    a
        [ Attr.href item.href
        , Attr.class "sidebar-link"
        , Attr.classList
            [ ( "active", config.currentPath == item.href || (item.href /= "/" && String.startsWith item.href config.currentPath) )
            , ( "archived", item.archived )
            ]
        ]
        [ text item.label ]


socialLink : { label : String, url : String } -> Html msg
socialLink link =
    a
        [ Attr.href link.url
        , Attr.target "_blank"
        , Attr.rel "noopener"
        , Attr.class "sidebar-link external"
        ]
        [ text link.label ]
