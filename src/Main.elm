port module Main exposing (main)

import Browser
import Browser.Dom as Dom
import Browser.Events
import Browser.Navigation as Nav
import Data.Content as Content
import Html exposing (..)
import Html.Attributes as Attr
import Html.Events as Events
import Json.Decode as Decode
import Route exposing (Route(..))
import Task
import Theme exposing (Font(..), Matrix(..), Theme)
import Time
import Url exposing (Url)

import Components.Footer as Footer
import Components.NavHybrid as NavHybrid
import Components.NavSidebar as NavSidebar
import Components.CommandPalette as CommandPalette

import Pages.Home as Home
import Pages.Works as Works
import Pages.Talks as Talks
import Pages.CV as CV
import Pages.Likes as Likes
import Pages.Blog as Blog
import Pages.Gifts as Gifts
import Pages.Process as ProcessPage
import Pages.Terminal as Terminal
import Pages.Media as Media
import Pages.Academia as Academia
import Pages.Admin as Admin
import Pages.NotFound as NotFound


-- MAIN


main : Program Decode.Value Model Msg
main =
    Browser.application
        { init = init
        , update = update
        , subscriptions = subscriptions
        , view = view
        , onUrlRequest = LinkClicked
        , onUrlChange = UrlChanged
        }


-- MODEL


type NavParadigm
    = Hybrid
    | Sidebar
    | Drawer


type alias Model =
    { key : Nav.Key
    , route : Route
    , theme : Theme
    , font : Font
    , matrix : Matrix
    , navParadigm : NavParadigm
    , commandPaletteOpen : Bool
    , readerMode : Bool
    , wipBannerDismissed : Bool
    , pragueTime : String
    , accordionOpen : Bool
    , navGroupOpen : Bool
    , connectionsGroupOpen : Bool
    , currentPage : Route
    , adminModel : Admin.Model
    }


type alias Flags =
    { savedTheme : Maybe String
    , savedFont : Maybe String
    , savedMatrix : Maybe String
    }


parseFlags : Decode.Value -> Flags
parseFlags value =
    let
        theme = Decode.decodeValue (Decode.field "theme" Decode.string) value |> Result.toMaybe
        font = Decode.decodeValue (Decode.field "font" Decode.string) value |> Result.toMaybe
        matrix = Decode.decodeValue (Decode.field "matrix" Decode.string) value |> Result.toMaybe
    in
    { savedTheme = theme
    , savedFont = font
    , savedMatrix = matrix
    }


init : Decode.Value -> Url -> Nav.Key -> ( Model, Cmd Msg )
init flagsValue url key =
    let
        flags = parseFlags flagsValue
        route = Route.fromUrl url
    in
    ( { key = key
      , route = route
      , theme = flags.savedTheme |> Maybe.map Theme.stringToTheme |> Maybe.withDefault Theme.Minimal
      , font = flags.savedFont |> Maybe.map Theme.stringToFont |> Maybe.withDefault Inter
      , matrix = flags.savedMatrix |> Maybe.map Theme.stringToMatrix |> Maybe.withDefault Default
      , navParadigm = Hybrid
      , commandPaletteOpen = False
      , readerMode = False
      , wipBannerDismissed = False
      , pragueTime = ""
      , accordionOpen = False
      , navGroupOpen = True
      , connectionsGroupOpen = True
      , currentPage = route
      , adminModel = Admin.init
      }
    , Cmd.batch
        [ Task.perform (always InitComplete) (Task.succeed ())
        , Task.perform Tick Time.now
        ]
    )


-- UPDATE


type Msg
    = LinkClicked Browser.UrlRequest
    | UrlChanged Url
    | InitComplete
    | Tick Time.Posix
    | ThemeChanged Theme
    | FontChanged Font
    | MatrixChanged Matrix
    | ToggleCommandPalette
    | CloseCommandPalette
    | CommandPaletteMsg CommandPalette.Msg
    | ToggleReaderMode
    | ToggleAccordion
    | ToggleNavGroup
    | ToggleConnectionsGroup
    | ScrollToTop
    | NoOp
    | AdminMsg Admin.Msg


update : Msg -> Model -> ( Model, Cmd Msg )
update msg model =
    case msg of
        LinkClicked urlRequest ->
            case urlRequest of
                Browser.Internal url ->
                    ( model
                    , Nav.pushUrl model.key (Url.toString url)
                    )

                Browser.External href ->
                    ( model
                    , Nav.load href
                    )

        UrlChanged url ->
            let
                newRoute = Route.fromUrl url
            in
            ( { model | route = newRoute, currentPage = newRoute, accordionOpen = False }
            , Task.perform (always ScrollToTop) (Task.succeed ())
            )

        InitComplete ->
            ( model, Cmd.none )

        Tick time ->
            let
                pragueTime =
                    String.join " · "
                        [ String.toUpper (formatWeekday time)
                        , String.toUpper (formatMonth time)
                        , String.fromInt (Time.toDay Time.utc time)
                        , formatTime time ++ " PRAGUE"
                        ]
            in
            ( { model | pragueTime = pragueTime }, Cmd.none )

        ThemeChanged theme ->
            ( { model | theme = theme }
            , saveToStorage "theme" (Theme.themeToString theme)
            )

        FontChanged font ->
            ( { model | font = font }
            , saveToStorage "font" (Theme.fontToString font)
            )

        MatrixChanged matrix ->
            ( { model | matrix = matrix }
            , saveToStorage "matrix" (Theme.matrixToString matrix)
            )

        ToggleCommandPalette ->
            ( { model | commandPaletteOpen = not model.commandPaletteOpen }, Cmd.none )

        CloseCommandPalette ->
            ( { model | commandPaletteOpen = False }, Cmd.none )

        CommandPaletteMsg paletteMsg ->
            case paletteMsg of
                CommandPalette.SelectRoute route ->
                    ( { model | commandPaletteOpen = False }
                    , Nav.pushUrl model.key (Route.toString route)
                    )

                CommandPalette.Close ->
                    ( { model | commandPaletteOpen = False }, Cmd.none )

        ToggleReaderMode ->
            ( { model | readerMode = not model.readerMode }, Cmd.none )

        ToggleAccordion ->
            ( { model | accordionOpen = not model.accordionOpen }, Cmd.none )

        ToggleNavGroup ->
            ( { model | navGroupOpen = not model.navGroupOpen }, Cmd.none )

        ToggleConnectionsGroup ->
            ( { model | connectionsGroupOpen = not model.connectionsGroupOpen }, Cmd.none )

        ScrollToTop ->
            ( model, Task.perform (always NoOp) (Dom.setViewport 0 0) )

        AdminMsg adminMsg ->
            let
                ( newAdminModel, adminCmd ) = Admin.update adminMsg model.adminModel
                copyCmd =
                    case adminMsg of
                        Admin.CopyExport ->
                            copyToClipboard (Admin.generateExportText newAdminModel)
                        _ ->
                            Cmd.none
            in
            ( { model | adminModel = newAdminModel }
            , Cmd.batch [ Cmd.map AdminMsg adminCmd, copyCmd ]
            )

        NoOp ->
            ( model, Cmd.none )


saveToStorage : String -> String -> Cmd msg
saveToStorage key value =
    -- Port call would go here; for now we rely on JS to persist
    Cmd.none


-- TIME FORMATTING


formatWeekday : Time.Posix -> String
formatWeekday time =
    case Time.toWeekday Time.utc time of
        Time.Mon -> "Mon"
        Time.Tue -> "Tue"
        Time.Wed -> "Wed"
        Time.Thu -> "Thu"
        Time.Fri -> "Fri"
        Time.Sat -> "Sat"
        Time.Sun -> "Sun"


formatMonth : Time.Posix -> String
formatMonth time =
    case Time.toMonth Time.utc time of
        Time.Jan -> "Jan"
        Time.Feb -> "Feb"
        Time.Mar -> "Mar"
        Time.Apr -> "Apr"
        Time.May -> "May"
        Time.Jun -> "Jun"
        Time.Jul -> "Jul"
        Time.Aug -> "Aug"
        Time.Sep -> "Sep"
        Time.Oct -> "Oct"
        Time.Nov -> "Nov"
        Time.Dec -> "Dec"


formatTime : Time.Posix -> String
formatTime time =
    let
        hour = Time.toHour Time.utc time |> String.fromInt |> String.padLeft 2 '0'
        minute = Time.toMinute Time.utc time |> String.fromInt |> String.padLeft 2 '0'
        second = Time.toSecond Time.utc time |> String.fromInt |> String.padLeft 2 '0'
    in
    hour ++ ":" ++ minute ++ ":" ++ second


-- SUBSCRIPTIONS


subscriptions : Model -> Sub Msg
subscriptions model =
    Sub.batch
        [ Time.every 1000 Tick
        , Browser.Events.onKeyDown (keyDecoder model)
        ]


keyDecoder : Model -> Decode.Decoder Msg
keyDecoder model =
    Decode.map4 (\ctrl meta alt key -> { ctrl = ctrl, meta = meta, alt = alt, key = key })
        (Decode.field "ctrlKey" Decode.bool)
        (Decode.field "metaKey" Decode.bool)
        (Decode.field "altKey" Decode.bool)
        (Decode.field "key" Decode.string)
        |> Decode.andThen
            (\mods ->
                case mods.key of
                    "t" ->
                        if not mods.ctrl && not mods.meta && not mods.alt then
                            Decode.succeed (ThemeChanged (cycleTheme model.theme))
                        else
                            Decode.fail "ignored"

                    "f" ->
                        if not mods.ctrl && not mods.meta && not mods.alt then
                            Decode.succeed (FontChanged (cycleFont model.font))
                        else
                            Decode.fail "ignored"

                    "/" ->
                        if not mods.ctrl && not mods.meta && not mods.alt then
                            Decode.succeed ToggleCommandPalette
                        else
                            Decode.fail "ignored"

                    "r" ->
                        if not mods.ctrl && not mods.meta && not mods.alt then
                            Decode.succeed ToggleReaderMode
                        else
                            Decode.fail "ignored"

                    "Escape" ->
                        Decode.succeed CloseCommandPalette

                    _ ->
                        Decode.fail "ignored"
            )


cycleTheme : Theme -> Theme
cycleTheme theme =
    case theme of
        Theme.Minimal -> Theme.BW
        Theme.BW -> Theme.Studio
        Theme.Studio -> Theme.Terminal
        Theme.Terminal -> Theme.Darkroom
        Theme.Darkroom -> Theme.Carbon
        Theme.Carbon -> Theme.Minimal


cycleFont : Font -> Font
cycleFont font =
    case font of
        Inter -> Crimson
        Crimson -> JetBrains
        JetBrains -> Fira
        Fira -> SpaceGrotesk
        SpaceGrotesk -> Rubik
        Rubik -> IBMPlex
        IBMPlex -> Times
        Times -> Helvetica
        Helvetica -> Inter


-- VIEW


view : Model -> Browser.Document Msg
view model =
    let
        themeAttr = Attr.attribute "data-theme" (Theme.themeToString model.theme)
        fontAttr = Attr.attribute "data-font" (Theme.fontToString model.font)
        matrixAttr = Attr.attribute "data-matrix" (Theme.matrixToString model.matrix)
        readerClass = if model.readerMode then "reader-mode" else ""
    in
    { title = Content.siteConfig.title
    , body =
        [ div
            [ Attr.class readerClass
            , themeAttr
            , fontAttr
            , matrixAttr
            ]
            [ viewWipBanner model
            , viewNavigation model
            , viewCommandPalette model
            , viewMainContent model
            , Footer.view
                { currentPath = Route.toString model.route
                , pragueTime = model.pragueTime
                , profileAvailable = Content.profile.available
                , onThemeChange = ThemeChanged (cycleTheme model.theme)
                , onFontChange = FontChanged (cycleFont model.font)
                , theme = model.theme
                , font = model.font
                , navParadigm = model.navParadigm == Sidebar
                }
            ]
        ]
    }


viewWipBanner : Model -> Html Msg
viewWipBanner model =
    if model.wipBannerDismissed || model.readerMode then
        text ""
    else
        div [ Attr.class "wip-banner" ]
            [ span [ Attr.class "wip-text" ]
                [ span [ Attr.class "wip-msg" ] [ text "WIP — WEBSITE IS UNDER MAINTENANCE" ]
                , span [ Attr.class "wip-sep" ] [ text "·" ]
                , span [ Attr.class "wip-time" ] [ text model.pragueTime ]
                ]
            ]


viewNavigation : Model -> Html Msg
viewNavigation model =
    case model.navParadigm of
        Sidebar ->
            NavSidebar.view
                { navItems = navItems
                , socialLinks = Content.socialLinks
                , profileName = Content.profile.name
                , currentPath = Route.toString model.route
                , profileAvailable = Content.profile.available
                , onNavigate = NoOp
                }

        _ ->
            NavHybrid.view
                { navItems = navItems
                , socialLinks = Content.socialLinks
                , profileName = Content.profile.name
                , currentPath = Route.toString model.route
                , accordionOpen = model.accordionOpen
                , navGroupOpen = model.navGroupOpen
                , connectionsGroupOpen = model.connectionsGroupOpen
                , onToggleAccordion = ToggleAccordion
                , onToggleNavGroup = ToggleNavGroup
                , onToggleConnectionsGroup = ToggleConnectionsGroup
                }


viewCommandPalette : Model -> Html Msg
viewCommandPalette model =
    if model.commandPaletteOpen then
        CommandPalette.view
            { routes = paletteRoutes
            , onSelect = CommandPaletteMsg << CommandPalette.SelectRoute
            , onClose = CloseCommandPalette
            }
    else
        text ""


viewMainContent : Model -> Html Msg
viewMainContent model =
    let
        content =
            case model.route of
                Home ->
                    Home.view

                Works ->
                    Works.view

                Talks ->
                    Talks.view

                Likes ->
                    Likes.view

                Blog ->
                    Blog.view

                Gifts ->
                    Gifts.view

                CV ->
                    CV.view

                Process ->
                    ProcessPage.view

                Terminal ->
                    Terminal.view

                Media ->
                    Media.view

                Academia ->
                    Academia.view

                Admin ->
                    Html.map AdminMsg (Admin.view model.adminModel)

                NotFound ->
                    NotFound.view

        sidebarClass =
            case model.navParadigm of
                Sidebar -> "main-content--sidebar"
                _ -> ""
    in
    Html.main_ [ Attr.class ("main-content " ++ sidebarClass) ]
        [ content ]


-- NAV ITEMS


navItems : List { href : String, label : String, archived : Bool }
navItems =
    [ { href = "/media", label = "media", archived = False }
    , { href = "/academia", label = "re:mix", archived = False }
    , { href = "/terminal", label = "terminal", archived = False }
    , { href = "/process", label = "process", archived = False }
    , { href = "/works", label = "works", archived = False }
    , { href = "/talks", label = "talks", archived = False }
    , { href = "/likes", label = "likes", archived = False }
    , { href = "/blog", label = "blog", archived = False }
    , { href = "/gifts", label = "gifts", archived = False }
    , { href = "/cv", label = "cv", archived = False }
    , { href = "/admin", label = "admin", archived = False }
    ]


port copyToClipboard : String -> Cmd msg


paletteRoutes : List ( String, Route )
paletteRoutes =
    [ ( "g w", Works )
    , ( "g t", Talks )
    , ( "g l", Likes )
    , ( "g b", Blog )
    , ( "g g", Gifts )
    , ( "g c", CV )
    , ( "g p", Process )
    , ( "g m", Media )
    , ( "g a", Academia )
    , ( "g h", Home )
    , ( "g d", Admin )
    ]
