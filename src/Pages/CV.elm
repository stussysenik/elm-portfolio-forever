module Pages.CV exposing (view)

import Data.Content as Content
import Html exposing (..)
import Html.Attributes as Attr


view : Html msg
view =
    div [ Attr.class "page-cv" ]
        [ pageHeader "cv" 0
        , profileSection
        , skillsSection
        , toolsSection
        ]


pageHeader : String -> Int -> Html msg
pageHeader title count =
    div [ Attr.class "page-header" ]
        [ h1 [] [ text title ]
        ]


profileSection : Html msg
profileSection =
    section [ Attr.class "cv-section" ]
        [ h2 [] [ text "profile" ]
        , p [ Attr.class "cv-bio" ] [ text Content.profile.longBio ]
        , div [ Attr.class "cv-meta" ]
            [ div [ Attr.class "cv-meta-item" ]
                [ span [ Attr.class "cv-meta-label" ] [ text "location" ]
                , span [ Attr.class "cv-meta-value" ] [ text Content.profile.location ]
                ]
            , div [ Attr.class "cv-meta-item" ]
                [ span [ Attr.class "cv-meta-label" ] [ text "email" ]
                , case Content.profile.email of
                    Just email -> a [ Attr.href ("mailto:" ++ email) ] [ text email ]
                    Nothing -> text ""
                ]
            , div [ Attr.class "cv-meta-item" ]
                [ span [ Attr.class "cv-meta-label" ] [ text "edition" ]
                , span [ Attr.class "cv-meta-value" ] [ text Content.profile.edition ]
                ]
            , div [ Attr.class "cv-meta-item" ]
                [ span [ Attr.class "cv-meta-label" ] [ text "since" ]
                , span [ Attr.class "cv-meta-value" ] [ text Content.profile.createdDate ]
                ]
            ]
        ]


skillsSection : Html msg
skillsSection =
    let
        categories = [ "design", "technology", "art" ]
    in
    section [ Attr.class "cv-section" ]
        [ h2 [] [ text "skills" ]
        , div [ Attr.class "skills-grid" ]
            (List.map skillsCategory categories)
        ]


skillsCategory : String -> Html msg
skillsCategory category =
    let
        categorySkills =
            Content.skills |> List.filter (\s -> s.category == category)
    in
    div [ Attr.class "skills-category" ]
        [ h3 [ Attr.class "skills-category-title" ] [ text category ]
        , ul [ Attr.class "skills-list" ]
            (List.map skillItem categorySkills)
        ]


skillItem : Content.Skill -> Html msg
skillItem skill =
    li [ Attr.class "skill-item" ]
        [ span [ Attr.class "skill-name" ] [ text skill.name ]
        , div [ Attr.class "skill-bar" ]
            [ div
                [ Attr.class "skill-bar-fill"
                , Attr.style "width" (String.fromFloat (skill.proficiency * 100) ++ "%")
                ]
                []
            ]
        , case skill.yearsUsed of
            Just years -> span [ Attr.class "skill-years" ] [ text (String.fromInt years ++ "y") ]
            Nothing -> text ""
        ]


toolsSection : Html msg
toolsSection =
    let
        categories = [ "software", "language", "framework", "hardware" ]
    in
    section [ Attr.class "cv-section" ]
        [ h2 [] [ text "tools" ]
        , div [ Attr.class "tools-grid" ]
            (List.map toolsCategory categories)
        ]


toolsCategory : String -> Html msg
toolsCategory category =
    let
        categoryTools =
            Content.tools |> List.filter (\t -> t.category == category)
    in
    div [ Attr.class "tools-category" ]
        [ h3 [ Attr.class "tools-category-title" ] [ text category ]
        , ul [ Attr.class "tools-list" ]
            (List.map toolItem categoryTools)
        ]


toolItem : Content.Tool -> Html msg
toolItem tool =
    li [ Attr.class "tool-item" ]
        [ case tool.url of
            Just url -> a [ Attr.href url, Attr.target "_blank", Attr.rel "noopener" ] [ text tool.name ]
            Nothing -> span [] [ text tool.name ]
        , span [ Attr.class ("tool-expertise tool-expertise--" ++ tool.expertise) ] [ text tool.expertise ]
        ]
