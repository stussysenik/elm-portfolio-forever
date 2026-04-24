module Components.NavHybrid exposing (Config, view)

import Html exposing (..)
import Html.Attributes as Attr
import Html.Events as Events


type alias Config msg =
    { navItems : List { href : String, label : String, archived : Bool }
    , socialLinks : List { label : String, url : String }
    , profileName : String
    , currentPath : String
    , accordionOpen : Bool
    , navGroupOpen : Bool
    , connectionsGroupOpen : Bool
    , onToggleAccordion : msg
    , onToggleNavGroup : msg
    , onToggleConnectionsGroup : msg
    }


view : Config msg -> Html msg
view config =
    header [ Attr.class "hybrid-header" ]
        [ div [ Attr.class "hybrid-inner" ]
            [ a [ Attr.href "/", Attr.class "hybrid-name" ] [ text config.profileName ]
            , div [ Attr.class "hybrid-right" ]
                [ span [ Attr.class "hybrid-current" ] [ text (getCurrentLabel config) ]
                , button
                    [ Attr.class "hybrid-toggle"
                    , Attr.classList [ ( "open", config.accordionOpen ) ]
                    , Events.onClick config.onToggleAccordion
                    , Attr.attribute "aria-label" "Toggle navigation"
                    ]
                    [ span [ Attr.class "bar" ] []
                    , span [ Attr.class "bar" ] []
                    , span [ Attr.class "bar" ] []
                    ]
                ]
            ]
        , div
            [ Attr.class "hybrid-accordion"
            , Attr.classList [ ( "open", config.accordionOpen ) ]
            ]
            [ div [ Attr.class "hybrid-accordion-inner" ]
                [ div [ Attr.class "hybrid-group", Attr.classList [ ( "open", config.navGroupOpen ) ] ]
                    [ button
                        [ Attr.class "hybrid-group-header"
                        , Events.onClick config.onToggleNavGroup
                        ]
                        [ span
                            [ Attr.class "arrow"
                            , Attr.style "transform" (if config.navGroupOpen then "rotate(90deg)" else "none")
                            ]
                            [ text "▸" ]
                        , text " navigation"
                        ]
                    , if config.navGroupOpen then
                        div [ Attr.class "hybrid-group-links" ]
                            (List.map (navLink config) config.navItems)
                      else
                        text ""
                    ]
                , if List.length config.socialLinks > 0 then
                    div [ Attr.class "hybrid-group", Attr.classList [ ( "open", config.connectionsGroupOpen ) ] ]
                        [ button
                            [ Attr.class "hybrid-group-header"
                            , Events.onClick config.onToggleConnectionsGroup
                            ]
                            [ span
                                [ Attr.class "arrow"
                                , Attr.style "transform" (if config.connectionsGroupOpen then "rotate(90deg)" else "none")
                                ]
                                [ text "▸" ]
                            , text " connections"
                            ]
                        , if config.connectionsGroupOpen then
                            div [ Attr.class "hybrid-group-links" ]
                                (List.map socialLink config.socialLinks)
                          else
                            text ""
                        ]
                  else
                    text ""
                ]
            ]
        ]


getCurrentLabel : Config msg -> String
getCurrentLabel config =
    config.navItems
        |> List.filter (\item -> config.currentPath == item.href || (item.href /= "/" && String.startsWith item.href config.currentPath))
        |> List.head
        |> Maybe.map .label
        |> Maybe.withDefault ""


navLink : Config msg -> { href : String, label : String, archived : Bool } -> Html msg
navLink config item =
    a
        [ Attr.href item.href
        , Attr.class "hybrid-link"
        , Attr.classList
            [ ( "active", config.currentPath == item.href || (item.href /= "/" && String.startsWith item.href config.currentPath) )
            , ( "archived", item.archived )
            ]
        , Events.onClick config.onToggleAccordion
        ]
        [ text item.label ]


socialLink : { label : String, url : String } -> Html msg
socialLink link =
    a
        [ Attr.href link.url
        , Attr.target "_blank"
        , Attr.rel "noopener"
        , Attr.class "hybrid-link external"
        , Attr.attribute "data-brand" link.label
        ]
        [ text link.label ]
