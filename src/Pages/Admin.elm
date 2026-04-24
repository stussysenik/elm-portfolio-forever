module Pages.Admin exposing (Model, Msg(..), generateExportText, init, update, view)

import Data.Content as Content exposing (Entry, GalleryItem, ProcessStep, Profile, Skill, SocialLink, Tool)
import Html exposing (..)
import Html.Attributes as Attr
import Html.Events as Events
import Json.Encode as Encode
import Theme exposing (Font(..), Matrix(..), Theme(..))


-- MODEL


type Tab
    = DashboardTab
    | ProfileTab
    | WorksTab
    | TalksTab
    | SkillsTab
    | MediaTab
    | DesignTab
    | ExportTab


type alias Model =
    { activeTab : Tab
    , profileForm : ProfileForm
    , siteConfigForm : SiteConfigForm
    , socialLinksForm : String
    , worksText : String
    , talksText : String
    , skillsText : String
    , toolsText : String
    , galleryText : String
    , processText : String
    , exportFormat : ExportFormat
    , copied : Bool
    }


type ExportFormat
    = ElmModule
    | JsonExport


type alias ProfileForm =
    { name : String
    , shortBio : String
    , longBio : String
    , location : String
    , available : Bool
    , email : String
    , edition : String
    , createdDate : String
    }


type alias SiteConfigForm =
    { title : String
    , tagline : String
    }


init : Model
init =
    { activeTab = DashboardTab
    , profileForm =
        { name = Content.profile.name
        , shortBio = Content.profile.shortBio
        , longBio = Content.profile.longBio
        , location = Content.profile.location
        , available = Content.profile.available
        , email = Maybe.withDefault "" Content.profile.email
        , edition = Content.profile.edition
        , createdDate = Content.profile.createdDate
        }
    , siteConfigForm =
        { title = Content.siteConfig.title
        , tagline = Content.siteConfig.tagline
        }
    , socialLinksForm = socialLinksToText Content.socialLinks
    , worksText = entriesToText Content.sortedWorks
    , talksText = entriesToText Content.sortedTalks
    , skillsText = skillsToText Content.skills
    , toolsText = toolsToText Content.tools
    , galleryText = galleryToText Content.galleryItems
    , processText = processToText Content.processSteps
    , exportFormat = ElmModule
    , copied = False
    }


-- MSG


type Msg
    = SwitchTab Tab
    | UpdateProfileName String
    | UpdateProfileShortBio String
    | UpdateProfileLongBio String
    | UpdateProfileLocation String
    | UpdateProfileAvailable Bool
    | UpdateProfileEmail String
    | UpdateProfileEdition String
    | UpdateProfileCreatedDate String
    | UpdateSiteTitle String
    | UpdateSiteTagline String
    | UpdateSocialLinks String
    | UpdateWorksText String
    | UpdateTalksText String
    | UpdateSkillsText String
    | UpdateToolsText String
    | UpdateGalleryText String
    | UpdateProcessText String
    | SetExportFormat ExportFormat
    | CopyExport
    | ClearCopied


-- UPDATE


update : Msg -> Model -> ( Model, Cmd Msg )
update msg model =
    case msg of
        SwitchTab tab ->
            ( { model | activeTab = tab, copied = False }, Cmd.none )

        UpdateProfileName val ->
            let pf = model.profileForm in
            ( { model | profileForm = { pf | name = val } }, Cmd.none )

        UpdateProfileShortBio val ->
            let pf = model.profileForm in
            ( { model | profileForm = { pf | shortBio = val } }, Cmd.none )

        UpdateProfileLongBio val ->
            let pf = model.profileForm in
            ( { model | profileForm = { pf | longBio = val } }, Cmd.none )

        UpdateProfileLocation val ->
            let pf = model.profileForm in
            ( { model | profileForm = { pf | location = val } }, Cmd.none )

        UpdateProfileAvailable val ->
            let pf = model.profileForm in
            ( { model | profileForm = { pf | available = val } }, Cmd.none )

        UpdateProfileEmail val ->
            let pf = model.profileForm in
            ( { model | profileForm = { pf | email = val } }, Cmd.none )

        UpdateProfileEdition val ->
            let pf = model.profileForm in
            ( { model | profileForm = { pf | edition = val } }, Cmd.none )

        UpdateProfileCreatedDate val ->
            let pf = model.profileForm in
            ( { model | profileForm = { pf | createdDate = val } }, Cmd.none )

        UpdateSiteTitle val ->
            let sc = model.siteConfigForm in
            ( { model | siteConfigForm = { sc | title = val } }, Cmd.none )

        UpdateSiteTagline val ->
            let sc = model.siteConfigForm in
            ( { model | siteConfigForm = { sc | tagline = val } }, Cmd.none )

        UpdateSocialLinks val ->
            ( { model | socialLinksForm = val }, Cmd.none )

        UpdateWorksText val ->
            ( { model | worksText = val }, Cmd.none )

        UpdateTalksText val ->
            ( { model | talksText = val }, Cmd.none )

        UpdateSkillsText val ->
            ( { model | skillsText = val }, Cmd.none )

        UpdateToolsText val ->
            ( { model | toolsText = val }, Cmd.none )

        UpdateGalleryText val ->
            ( { model | galleryText = val }, Cmd.none )

        UpdateProcessText val ->
            ( { model | processText = val }, Cmd.none )

        SetExportFormat fmt ->
            ( { model | exportFormat = fmt, copied = False }, Cmd.none )

        CopyExport ->
            ( { model | copied = True }, Cmd.none )

        ClearCopied ->
            ( { model | copied = False }, Cmd.none )


-- VIEW


view : Model -> Html Msg
view model =
    div [ Attr.class "page-admin" ]
        [ div [ Attr.class "admin-header" ]
            [ h1 [ Attr.class "admin-title" ] [ text "Admin" ]
            , p [ Attr.class "admin-subtitle" ] [ text "Edit content, information architecture & design tokens" ]
            ]
        , div [ Attr.class "admin-tabs" ]
            (List.map (tabButton model.activeTab)
                [ (DashboardTab, "Dashboard")
                , (ProfileTab, "Profile")
                , (WorksTab, "Works")
                , (TalksTab, "Talks")
                , (SkillsTab, "Skills & Tools")
                , (MediaTab, "Media")
                , (DesignTab, "Design System")
                , (ExportTab, "Export")
                ]
            )
        , div [ Attr.class "admin-content" ]
            [ case model.activeTab of
                DashboardTab -> viewDashboard model
                ProfileTab -> viewProfile model
                WorksTab -> viewWorks model
                TalksTab -> viewTalks model
                SkillsTab -> viewSkills model
                MediaTab -> viewMedia model
                DesignTab -> viewDesignSystem
                ExportTab -> viewExport model
            ]
        ]


tabButton : Tab -> ( Tab, String ) -> Html Msg
tabButton active ( tab, label ) =
    button
        [ Attr.classList [ ( "admin-tab", True ), ( "admin-tab--active", active == tab ) ]
        , Events.onClick (SwitchTab tab)
        ]
        [ text label ]


-- DASHBOARD


viewDashboard : Model -> Html Msg
viewDashboard model =
    div [ Attr.class "admin-dashboard" ]
        [ div [ Attr.class "admin-stats-grid" ]
            [ statCard "Works" (String.fromInt (List.length Content.sortedWorks))
            , statCard "Talks" (String.fromInt (List.length Content.sortedTalks))
            , statCard "Interviews" (String.fromInt (List.length Content.sortedInterviews))
            , statCard "Skills" (String.fromInt (List.length Content.skills))
            , statCard "Tools" (String.fromInt (List.length Content.tools))
            , statCard "Gallery" (String.fromInt (List.length Content.galleryItems))
            , statCard "Social Links" (String.fromInt (List.length Content.socialLinks))
            , statCard "Process Steps" (String.fromInt (List.length Content.processSteps))
            ]
        , div [ Attr.class "admin-quick-actions" ]
            [ h3 [] [ text "Quick Actions" ]
            , div [ Attr.class "admin-actions-grid" ]
                [ quickAction "Edit Profile" (SwitchTab ProfileTab)
                , quickAction "Edit Works" (SwitchTab WorksTab)
                , quickAction "Edit Design Tokens" (SwitchTab DesignTab)
                , quickAction "Export Changes" (SwitchTab ExportTab)
                ]
            ]
        , div [ Attr.class "admin-ia-overview" ]
            [ h3 [] [ text "Information Architecture" ]
            , div [ Attr.class "admin-ia-tree" ]
                [ iaNode "/" "Home" [ "Hero", "Works preview", "Talks preview", "CV preview" ]
                , iaNode "/works" "Works" [ "11 project entries", "Category badges", "Highlight colors" ]
                , iaNode "/talks" "Talks" [ "Talks list", "Interviews list" ]
                , iaNode "/cv" "CV" [ "Profile bio", "Skills with proficiency bars", "Tools grid" ]
                , iaNode "/process" "Process" [ "4 methodology steps", "ASCII art" ]
                , iaNode "/media" "Media" [ "6 gallery items", "Thumbnails", "Categories" ]
                , iaNode "/academia" "Academia" [ "Research remix links" ]
                , iaNode "/terminal" "Terminal" [ "Fake CLI interface" ]
                , iaNode "/likes" "Likes" [ "Curated bookmarks" ]
                , iaNode "/blog" "Blog" [ "Coming soon" ]
                , iaNode "/gifts" "Gifts" [ "Creative exchange promise" ]
                , iaNode "/admin" "Admin" [ "Content editor", "Design system", "Export" ]
                ]
            ]
        ]


statCard : String -> String -> Html Msg
statCard label value =
    div [ Attr.class "admin-stat-card" ]
        [ span [ Attr.class "admin-stat-value" ] [ text value ]
        , span [ Attr.class "admin-stat-label" ] [ text label ]
        ]


quickAction : String -> Msg -> Html Msg
quickAction label msg =
    button [ Attr.class "admin-quick-action", Events.onClick msg ] [ text label ]


iaNode : String -> String -> List String -> Html Msg
iaNode path title children =
    div [ Attr.class "admin-ia-node" ]
        [ div [ Attr.class "admin-ia-header" ]
            [ span [ Attr.class "admin-ia-path" ] [ text path ]
            , span [ Attr.class "admin-ia-title" ] [ text title ]
            ]
        , ul [ Attr.class "admin-ia-children" ]
            (List.map (\c -> li [] [ text c ]) children)
        ]


-- PROFILE


viewProfile : Model -> Html Msg
viewProfile model =
    div [ Attr.class "admin-section" ]
        [ h2 [] [ text "Profile & Identity" ]
        , div [ Attr.class "admin-form-grid" ]
            [ formField "Name" model.profileForm.name UpdateProfileName
            , formField "Location" model.profileForm.location UpdateProfileLocation
            , formField "Email" model.profileForm.email UpdateProfileEmail
            , formField "Edition" model.profileForm.edition UpdateProfileEdition
            , formField "Created Date" model.profileForm.createdDate UpdateProfileCreatedDate
            ]
        , formField "Site Title" model.siteConfigForm.title UpdateSiteTitle
        , formField "Site Tagline" model.siteConfigForm.tagline UpdateSiteTagline
        , div [ Attr.class "admin-form-row" ]
            [ label [ Attr.class "admin-label" ] [ text "Available for work" ]
            , input
                [ Attr.type_ "checkbox"
                , Attr.checked model.profileForm.available
                , Events.onCheck UpdateProfileAvailable
                ]
                []
            ]
        , textareaField "Short Bio" model.profileForm.shortBio UpdateProfileShortBio
        , textareaField "Long Bio" model.profileForm.longBio UpdateProfileLongBio
        , h3 [] [ text "Social Links" ]
        , p [ Attr.class "admin-hint" ] [ text "Format: label | url (one per line)" ]
        , textarea
            [ Attr.class "admin-textarea admin-textarea--mono"
            , Attr.rows 12
            , Attr.value model.socialLinksForm
            , Events.onInput UpdateSocialLinks
            ]
            []
        ]


formField : String -> String -> (String -> Msg) -> Html Msg
formField labelText val toMsg =
    div [ Attr.class "admin-form-row" ]
        [ label [ Attr.class "admin-label" ] [ text labelText ]
        , input
            [ Attr.class "admin-input"
            , Attr.type_ "text"
            , Attr.value val
            , Events.onInput toMsg
            ]
            []
        ]


textareaField : String -> String -> (String -> Msg) -> Html Msg
textareaField labelText val toMsg =
    div [ Attr.class "admin-form-row" ]
        [ label [ Attr.class "admin-label" ] [ text labelText ]
        , textarea
            [ Attr.class "admin-textarea"
            , Attr.rows 5
            , Attr.value val
            , Events.onInput toMsg
            ]
            []
        ]


-- WORKS


viewWorks : Model -> Html Msg
viewWorks model =
    div [ Attr.class "admin-section" ]
        [ h2 [] [ text "Works (Projects)" ]
        , p [ Attr.class "admin-hint" ] [ text "Format: year | month | title | category | featured-color | tools (comma) | link-label | link-url" ]
        , p [ Attr.class "admin-hint" ] [ text "One entry per line. Use 'none' for empty optional fields." ]
        , textarea
            [ Attr.class "admin-textarea admin-textarea--mono"
            , Attr.rows 20
            , Attr.value model.worksText
            , Events.onInput UpdateWorksText
            ]
            []
        , div [ Attr.class "admin-preview" ]
            [ h3 [] [ text "Preview" ]
            , ul [ Attr.class "admin-entry-list" ]
                (List.map viewEntryPreview Content.sortedWorks)
            ]
        ]


viewEntryPreview : Entry -> Html Msg
viewEntryPreview entry =
    li [ Attr.class "admin-entry-item" ]
        [ span [ Attr.class "admin-entry-date" ] [ text (String.fromInt entry.year) ]
        , span [ Attr.class "admin-entry-title" ] [ text entry.title ]
        , span [ Attr.class "admin-entry-meta" ]
            [ text (Maybe.withDefault "—" entry.category)
            , text " · "
            , text (String.join ", " entry.tools)
            ]
        ]


-- TALKS


viewTalks : Model -> Html Msg
viewTalks model =
    div [ Attr.class "admin-section" ]
        [ h2 [] [ text "Talks & Interviews" ]
        , h3 [] [ text "Talks" ]
        , p [ Attr.class "admin-hint" ] [ text "Format: year | month | title | link-label | link-url" ]
        , textarea
            [ Attr.class "admin-textarea admin-textarea--mono"
            , Attr.rows 10
            , Attr.value model.talksText
            , Events.onInput UpdateTalksText
            ]
            []
        , h3 [] [ text "Current Entries" ]
        , ul [ Attr.class "admin-entry-list" ]
            (List.map viewEntryPreview Content.sortedTalks)
        , h3 [] [ text "Interviews" ]
        , ul [ Attr.class "admin-entry-list" ]
            (List.map viewEntryPreview Content.sortedInterviews)
        ]


-- SKILLS & TOOLS


viewSkills : Model -> Html Msg
viewSkills model =
    div [ Attr.class "admin-section" ]
        [ h2 [] [ text "Skills" ]
        , p [ Attr.class "admin-hint" ] [ text "Format: name | category | proficiency (0.0–1.0) | years" ]
        , textarea
            [ Attr.class "admin-textarea admin-textarea--mono"
            , Attr.rows 16
            , Attr.value model.skillsText
            , Events.onInput UpdateSkillsText
            ]
            []
        , h3 [] [ text "Preview" ]
        , div [ Attr.class "admin-skills-grid" ]
            (List.map viewSkillPreview Content.skills)
        , h2 [] [ text "Tools" ]
        , p [ Attr.class "admin-hint" ] [ text "Format: name | category | expertise | url" ]
        , textarea
            [ Attr.class "admin-textarea admin-textarea--mono"
            , Attr.rows 16
            , Attr.value model.toolsText
            , Events.onInput UpdateToolsText
            ]
            []
        , h3 [] [ text "Preview" ]
        , div [ Attr.class "admin-tools-grid" ]
            (List.map viewToolPreview Content.tools)
        ]


viewSkillPreview : Skill -> Html Msg
viewSkillPreview skill =
    div [ Attr.class "admin-skill-item" ]
        [ span [ Attr.class "admin-skill-name" ] [ text skill.name ]
        , div [ Attr.class "admin-proficiency-bar" ]
            [ div
                [ Attr.class "admin-proficiency-fill"
                , Attr.style "width" (String.fromFloat (skill.proficiency * 100) ++ "%")
                ]
                []
            ]
        , span [ Attr.class "admin-skill-meta" ]
            [ text skill.category
            , text " · "
            , text (String.fromFloat skill.proficiency)
            ]
        ]


viewToolPreview : Tool -> Html Msg
viewToolPreview tool =
    div [ Attr.class "admin-tool-item" ]
        [ span [ Attr.class "admin-tool-name" ] [ text tool.name ]
        , span [ Attr.class "admin-tool-expertise" ] [ text tool.expertise ]
        , span [ Attr.class "admin-tool-category" ] [ text tool.category ]
        ]


-- MEDIA


viewMedia : Model -> Html Msg
viewMedia model =
    div [ Attr.class "admin-section" ]
        [ h2 [] [ text "Gallery / Media" ]
        , p [ Attr.class "admin-hint" ] [ text "Format: id | title | thumbnail | year | categories (comma) | featured (true/false) | tools (comma)" ]
        , textarea
            [ Attr.class "admin-textarea admin-textarea--mono"
            , Attr.rows 12
            , Attr.value model.galleryText
            , Events.onInput UpdateGalleryText
            ]
            []
        , h3 [] [ text "Process Steps" ]
        , p [ Attr.class "admin-hint" ] [ text "Format: number | title | description | ascii-art" ]
        , textarea
            [ Attr.class "admin-textarea admin-textarea--mono"
            , Attr.rows 16
            , Attr.value model.processText
            , Events.onInput UpdateProcessText
            ]
            []
        , h3 [] [ text "Current Gallery" ]
        , div [ Attr.class "admin-gallery-grid" ]
            (List.map viewGalleryPreview Content.galleryItems)
        ]


viewGalleryPreview : GalleryItem -> Html Msg
viewGalleryPreview item =
    div [ Attr.class "admin-gallery-item" ]
        [ div [ Attr.class "admin-gallery-thumb" ]
            [ text (String.left 1 item.title) ]
        , span [ Attr.class "admin-gallery-title" ] [ text item.title ]
        , span [ Attr.class "admin-gallery-meta" ]
            [ text (String.fromInt item.year)
            , text " · "
            , text (String.join ", " item.category)
            ]
        ]


-- DESIGN SYSTEM


viewDesignSystem : Html Msg
viewDesignSystem =
    div [ Attr.class "admin-section" ]
        [ h2 [] [ text "Design System" ]
        , div [ Attr.class "admin-design-grid" ]
            [ designPanel "Themes" viewThemeTokens
            , designPanel "Typography" viewTypographyTokens
            , designPanel "Spacing" viewSpacingTokens
            , designPanel "Colors" viewColorTokens
            , designPanel "Highlights" viewHighlightTokens
            , designPanel "Fonts" viewFontTokens
            ]
        ]


designPanel : String -> Html Msg -> Html Msg
designPanel title content =
    div [ Attr.class "admin-design-panel" ]
        [ h3 [ Attr.class "admin-design-panel-title" ] [ text title ]
        , content
        ]


viewThemeTokens : Html Msg
viewThemeTokens =
    div [ Attr.class "admin-token-list" ]
        [ themeRow "Minimal" "minimal" "#FAFAF9" "#111111" "#1A1A1A"
        , themeRow "B&W" "bw" "#F7F5F0" "#1A1A1A" "#1A1A1A"
        , themeRow "Studio" "studio" "#FAFAFA" "#111111" "#333333"
        , themeRow "Terminal" "terminal" "#0D1117" "#E6EDF3" "#00D9FF"
        , themeRow "Darkroom" "darkroom" "#141414" "#E8E8E8" "#00D9FF"
        , themeRow "Carbon" "carbon" "#ffffff" "#161616" "#0f62fe"
        ]


themeRow : String -> String -> String -> String -> String -> Html Msg
themeRow name attr bg textColor accent =
    div [ Attr.class "admin-theme-row" ]
        [ div [ Attr.class "admin-theme-swatch" ]
            [ div [ Attr.class "admin-swatch-bg", Attr.style "background" bg ] []
            , div [ Attr.class "admin-swatch-text", Attr.style "background" textColor ] []
            , div [ Attr.class "admin-swatch-accent", Attr.style "background" accent ] []
            ]
        , span [ Attr.class "admin-theme-name" ] [ text name ]
        , code [ Attr.class "admin-code" ] [ text ("data-theme=\"" ++ attr ++ "\"") ]
        ]


viewTypographyTokens : Html Msg
viewTypographyTokens =
    div [ Attr.class "admin-token-list" ]
        [ tokenRow "--step--2" "Small captions" "clamp(0.64rem, 0.61rem + 0.15vw, 0.8rem)"
        , tokenRow "--step--1" "Base mono labels" "clamp(0.8rem, 0.75rem + 0.25vw, 1rem)"
        , tokenRow "--step-0" "Body text" "clamp(1rem, 0.95rem + 0.25vw, 1.25rem)"
        , tokenRow "--step-1" "H5 / lead" "clamp(1.25rem, 1.15rem + 0.5vw, 1.563rem)"
        , tokenRow "--step-2" "H4" "clamp(1.563rem, 1.4rem + 0.82vw, 2rem)"
        , tokenRow "--step-3" "H3" "clamp(1.953rem, 1.7rem + 1.27vw, 2.5rem)"
        , tokenRow "--step-4" "H2" "clamp(2.441rem, 2.05rem + 1.96vw, 3.2rem)"
        , tokenRow "--step-5" "H1" "clamp(3.052rem, 2.5rem + 2.76vw, 4rem)"
        , tokenRow "--step-6" "Display" "clamp(3.815rem, 3rem + 4.07vw, 5rem)"
        , tokenRow "--step-7" "Hero" "clamp(4.768rem, 3.6rem + 5.84vw, 6.5rem)"
        , div [ Attr.class "admin-typo-demo" ]
            [ p [ Attr.style "font-size" "var(--step-7)" ] [ text "Hero" ]
            , p [ Attr.style "font-size" "var(--step-5)" ] [ text "Heading 1" ]
            , p [ Attr.style "font-size" "var(--step-3)" ] [ text "Heading 3" ]
            , p [ Attr.style "font-size" "var(--step-0)" ] [ text "Body text" ]
            ]
        ]


viewSpacingTokens : Html Msg
viewSpacingTokens =
    div [ Attr.class "admin-token-list" ]
        [ tokenRow "--space-3xs" "" "clamp(0.25rem, 0.23rem + 0.1vw, 0.35rem)"
        , tokenRow "--space-2xs" "" "clamp(0.5rem, 0.45rem + 0.25vw, 0.75rem)"
        , tokenRow "--space-xs" "" "clamp(0.75rem, 0.68rem + 0.35vw, 1rem)"
        , tokenRow "--space-sm" "" "clamp(1rem, 0.9rem + 0.5vw, 1.5rem)"
        , tokenRow "--space-md" "" "clamp(1.5rem, 1.35rem + 0.75vw, 2.25rem)"
        , tokenRow "--space-lg" "" "clamp(2rem, 1.8rem + 1vw, 3rem)"
        , tokenRow "--space-xl" "" "clamp(3rem, 2.7rem + 1.5vw, 4.5rem)"
        , tokenRow "--space-2xl" "" "clamp(4rem, 3.6rem + 2vw, 6rem)"
        , tokenRow "--space-3xl" "" "clamp(6rem, 5.4rem + 3vw, 9rem)"
        , div [ Attr.class "admin-spacing-demo" ]
            (List.map spacingDemoBox [ "3xs", "2xs", "xs", "sm", "md", "lg", "xl", "2xl", "3xl" ])
        ]


spacingDemoBox : String -> Html Msg
spacingDemoBox size =
    div [ Attr.class "admin-spacing-box" ]
        [ div [ Attr.class "admin-spacing-inner", Attr.style "padding" ("var(--space-" ++ size ++ ")") ] []
        , span [] [ text size ]
        ]


viewColorTokens : Html Msg
viewColorTokens =
    div [ Attr.class "admin-token-list" ]
        [ tokenRow "--color-bg" "Background" "var(--color-bg)"
        , tokenRow "--color-bg-alt" "Alt background" "var(--color-bg-alt)"
        , tokenRow "--color-surface" "Surface" "var(--color-surface)"
        , tokenRow "--color-text" "Primary text" "var(--color-text)"
        , tokenRow "--color-text-secondary" "Secondary text" "var(--color-text-secondary)"
        , tokenRow "--color-text-muted" "Muted text" "var(--color-text-muted)"
        , tokenRow "--color-text-subtle" "Subtle text" "var(--color-text-subtle)"
        , tokenRow "--color-accent" "Accent" "var(--color-accent)"
        , tokenRow "--color-accent-hover" "Accent hover" "var(--color-accent-hover)"
        , tokenRow "--color-accent-subtle" "Accent subtle" "var(--color-accent-subtle)"
        , tokenRow "--border-color" "Border" "var(--border-color)"
        , tokenRow "--border-color-strong" "Strong border" "var(--border-color-strong)"
        ]


viewHighlightTokens : Html Msg
viewHighlightTokens =
    div [ Attr.class "admin-token-list" ]
        [ tokenRow "--color-hl-1" "Yellow" "#FEF08A"
        , tokenRow "--color-hl-2" "Green" "#86EFAC"
        , tokenRow "--color-hl-3" "Electric Green" "#44D62C"
        , tokenRow "--color-hl-4" "Orange" "#FB923C"
        , tokenRow "--color-hl-5" "Ocean" "#A5F3FC"
        , tokenRow "--color-hl-6" "Gold" "#FDE047"
        , tokenRow "--color-hl-7" "Pink" "#F9A8D4"
        , tokenRow "--color-hl-8" "Cloud" "#E7E5E4"
        , tokenRow "--color-hl-9" "Red" "#7F1D1D"
        , div [ Attr.class "admin-hl-demo" ]
            (List.indexedMap (\i _ ->
                div [ Attr.class "admin-hl-swatch", Attr.style "background" ("var(--color-hl-" ++ String.fromInt (i + 1) ++ ")") ] []
            ) (List.repeat 9 ()))
        ]


viewFontTokens : Html Msg
viewFontTokens =
    div [ Attr.class "admin-token-list" ]
        [ fontRow "Inter" "inter" "sans-serif"
        , fontRow "Crimson Pro" "crimson" "serif"
        , fontRow "JetBrains Mono" "jetbrains" "monospace"
        , fontRow "Fira Code" "fira" "monospace"
        , fontRow "Space Grotesk" "space" "sans-serif"
        , fontRow "Rubik" "rubik" "sans-serif"
        , fontRow "IBM Plex Mono" "ibm-plex" "monospace"
        , fontRow "Times New Roman" "times" "serif"
        , fontRow "Helvetica Neue" "helvetica" "sans-serif"
        ]


fontRow : String -> String -> String -> Html Msg
fontRow name attr family =
    div [ Attr.class "admin-font-row" ]
        [ span [ Attr.class "admin-font-sample", Attr.style "font-family" family ] [ text "Aa" ]
        , span [ Attr.class "admin-font-name" ] [ text name ]
        , code [ Attr.class "admin-code" ] [ text ("data-font=\"" ++ attr ++ "\"") ]
        ]


tokenRow : String -> String -> String -> Html Msg
tokenRow name desc value =
    div [ Attr.class "admin-token-row" ]
        [ code [ Attr.class "admin-token-name" ] [ text name ]
        , span [ Attr.class "admin-token-desc" ] [ text desc ]
        , code [ Attr.class "admin-token-value" ] [ text value ]
        ]


-- EXPORT


viewExport : Model -> Html Msg
viewExport model =
    let
        content =
            case model.exportFormat of
                ElmModule ->
                    generateElmModule model

                JsonExport ->
                    generateJsonExport model
    in
    div [ Attr.class "admin-section" ]
        [ h2 [] [ text "Export" ]
        , div [ Attr.class "admin-export-controls" ]
            [ button
                [ Attr.classList [ ( "admin-export-btn", True ), ( "admin-export-btn--active", model.exportFormat == ElmModule ) ]
                , Events.onClick (SetExportFormat ElmModule)
                ]
                [ text "Elm Module" ]
            , button
                [ Attr.classList [ ( "admin-export-btn", True ), ( "admin-export-btn--active", model.exportFormat == JsonExport ) ]
                , Events.onClick (SetExportFormat JsonExport)
                ]
                [ text "JSON" ]
            , button [ Attr.class "admin-copy-btn", Events.onClick CopyExport ]
                [ text (if model.copied then "Copied!" else "Copy to clipboard") ]
            ]
        , pre [ Attr.class "admin-export-code" ]
            [ code [] [ text content ]
            ]
        ]


generateElmModule : Model -> String
generateElmModule model =
    "module Data.Content exposing (..)\n\n"
    ++ "-- This module was generated by the admin exporter\n"
    ++ "-- Paste this into src/Data/Content.elm to apply changes\n\n"
    ++ "profile : Profile\n"
    ++ "profile =\n"
    ++ "    { name = \"" ++ escapeString model.profileForm.name ++ "\"\n"
    ++ "    , taglines =\n"
    ++ "        [ { lang = \"de\", text = \"" ++ escapeString model.siteConfigForm.tagline ++ "\" }\n"
    ++ "        ]\n"
    ++ "    , shortBio = \"" ++ escapeString model.profileForm.shortBio ++ "\"\n"
    ++ "    , longBio = \"" ++ escapeString model.profileForm.longBio ++ "\"\n"
    ++ "    , location = \"" ++ escapeString model.profileForm.location ++ "\"\n"
    ++ "    , available = " ++ (if model.profileForm.available then "True" else "False") ++ "\n"
    ++ "    , email = " ++ (if String.isEmpty model.profileForm.email then "Nothing" else "Just \"" ++ escapeString model.profileForm.email ++ "\"") ++ "\n"
    ++ "    , edition = \"" ++ escapeString model.profileForm.edition ++ "\"\n"
    ++ "    , createdDate = \"" ++ escapeString model.profileForm.createdDate ++ "\"\n"
    ++ "    }\n\n\n"
    ++ "siteConfig : SiteConfig\n"
    ++ "siteConfig =\n"
    ++ "    { name = profile.name\n"
    ++ "    , title = \"" ++ escapeString model.siteConfigForm.title ++ "\"\n"
    ++ "    , tagline = \"" ++ escapeString model.siteConfigForm.tagline ++ "\"\n"
    ++ "    }\n"


generateJsonExport : Model -> String
generateJsonExport model =
    Encode.encode 2
        (Encode.object
            [ ( "profile", Encode.object
                [ ( "name", Encode.string model.profileForm.name )
                , ( "shortBio", Encode.string model.profileForm.shortBio )
                , ( "longBio", Encode.string model.profileForm.longBio )
                , ( "location", Encode.string model.profileForm.location )
                , ( "available", Encode.bool model.profileForm.available )
                , ( "email", Encode.string model.profileForm.email )
                , ( "edition", Encode.string model.profileForm.edition )
                , ( "createdDate", Encode.string model.profileForm.createdDate )
                ]
              )
            , ( "siteConfig", Encode.object
                [ ( "title", Encode.string model.siteConfigForm.title )
                , ( "tagline", Encode.string model.siteConfigForm.tagline )
                ]
              )
            ]
        )


generateExportText : Model -> String
generateExportText model =
    case model.exportFormat of
        ElmModule ->
            generateElmModule model

        JsonExport ->
            generateJsonExport model


-- HELPERS: Content to text


socialLinksToText : List SocialLink -> String
socialLinksToText links =
    links
        |> List.map (\l -> l.label ++ " | " ++ l.url)
        |> String.join "\n"


entriesToText : List Entry -> String
entriesToText entries =
    entries
        |> List.map (\e ->
            String.fromInt e.year
            ++ " | "
            ++ Maybe.withDefault "none" (Maybe.map String.fromInt e.month)
            ++ " | "
            ++ e.title
            ++ " | "
            ++ Maybe.withDefault "none" e.category
            ++ " | "
            ++ Maybe.withDefault "none" e.featured
            ++ " | "
            ++ String.join ", " e.tools
            ++ " | "
            ++ (case e.links of
                    [] -> "none | none"
                    l :: _ -> l.label ++ " | " ++ l.url
               )
           )
        |> String.join "\n"


skillsToText : List Skill -> String
skillsToText skillsList =
    skillsList
        |> List.map (\s ->
            s.name
            ++ " | "
            ++ s.category
            ++ " | "
            ++ String.fromFloat s.proficiency
            ++ " | "
            ++ Maybe.withDefault "none" (Maybe.map String.fromInt s.yearsUsed)
           )
        |> String.join "\n"


toolsToText : List Tool -> String
toolsToText toolsList =
    toolsList
        |> List.map (\t ->
            t.name
            ++ " | "
            ++ t.category
            ++ " | "
            ++ t.expertise
            ++ " | "
            ++ Maybe.withDefault "none" t.url
           )
        |> String.join "\n"


galleryToText : List GalleryItem -> String
galleryToText items =
    items
        |> List.map (\g ->
            g.id
            ++ " | "
            ++ g.title
            ++ " | "
            ++ g.thumbnail
            ++ " | "
            ++ String.fromInt g.year
            ++ " | "
            ++ String.join ", " g.category
            ++ " | "
            ++ (if g.featured then "true" else "false")
            ++ " | "
            ++ String.join ", " g.tools
           )
        |> String.join "\n"


processToText : List ProcessStep -> String
processToText steps =
    steps
        |> List.map (\p ->
            p.number
            ++ " | "
            ++ p.title
            ++ " | "
            ++ p.description
            ++ " | "
            ++ String.replace "\n" "\\n" p.ascii
           )
        |> String.join "\n"


escapeString : String -> String
escapeString str =
    str
        |> String.replace "\\" "\\\\"
        |> String.replace "\"" "\\\""
