module Route exposing (Route(..), fromUrl, href, toString)

import Html exposing (Attribute)
import Html.Attributes as Attr
import Url exposing (Url)
import Url.Parser as Parser exposing (Parser, oneOf, s, top)


type Route
    = Home
    | Works
    | Talks
    | Likes
    | Blog
    | Gifts
    | CV
    | Process
    | Terminal
    | Media
    | Academia
    | Admin
    | NotFound


parser : Parser (Route -> a) a
parser =
    oneOf
        [ Parser.map Home top
        , Parser.map Works (s "works")
        , Parser.map Talks (s "talks")
        , Parser.map Likes (s "likes")
        , Parser.map Blog (s "blog")
        , Parser.map Gifts (s "gifts")
        , Parser.map CV (s "cv")
        , Parser.map Process (s "process")
        , Parser.map Terminal (s "terminal")
        , Parser.map Media (s "media")
        , Parser.map Academia (s "academia")
        , Parser.map Admin (s "admin")
        ]


fromUrl : Url -> Route
fromUrl url =
    case Parser.parse parser url of
        Just route ->
            route

        Nothing ->
            NotFound


toString : Route -> String
toString route =
    case route of
        Home ->
            "/"

        Works ->
            "/works"

        Talks ->
            "/talks"

        Likes ->
            "/likes"

        Blog ->
            "/blog"

        Gifts ->
            "/gifts"

        CV ->
            "/cv"

        Process ->
            "/process"

        Terminal ->
            "/terminal"

        Media ->
            "/media"

        Academia ->
            "/academia"

        Admin ->
            "/admin"

        NotFound ->
            "/404"


href : Route -> Attribute msg
href route =
    Attr.href (toString route)
