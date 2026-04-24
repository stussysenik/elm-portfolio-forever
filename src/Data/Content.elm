module Data.Content exposing
    ( Entry
    , GalleryItem
    , ProcessStep
    , Profile
    , Skill
    , SocialLink
    , Tool
    , galleryItems
    , getHighlight
    , processSteps
    , profile
    , siteConfig
    , skills
    , socialLinks
    , sortedInterviews
    , sortedTalks
    , sortedWorks
    , tools
    )


type alias Entry =
    { year : Int
    , month : Maybe Int
    , title : String
    , description : Maybe String
    , links : List { label : String, url : String }
    , featured : Maybe String
    , category : Maybe String
    , tools : List String
    }


type alias Skill =
    { name : String
    , category : String
    , proficiency : Float
    , yearsUsed : Maybe Int
    }


type alias Tool =
    { name : String
    , category : String
    , expertise : String
    , url : Maybe String
    }


type alias GalleryItem =
    { id : String
    , title : String
    , thumbnail : String
    , category : List String
    , year : Int
    , description : Maybe String
    , featured : Bool
    , link : Maybe String
    , tools : List String
    }


type alias Profile =
    { name : String
    , taglines : List { lang : String, text : String }
    , shortBio : String
    , longBio : String
    , location : String
    , available : Bool
    , email : Maybe String
    , edition : String
    , createdDate : String
    }


type alias SocialLink =
    { label : String
    , url : String
    }


type alias SiteConfig =
    { name : String
    , title : String
    , tagline : String
    }


type alias ProcessStep =
    { number : String
    , title : String
    , description : String
    , ascii : String
    }


profile : Profile
profile =
    { name = "Stüssy Senik"
    , taglines =
        [ { lang = "de", text = "Design Engineer · Creative Producer" }
        , { lang = "ja", text = "クリエイティブ・テクノロジスト" }
        ]
    , shortBio = "Building at the intersection of engineering, creative production, and design — from code to camera"
    , longBio = """I'm a formally trained Software Engineer turned Artist & self-taught Designer with over 8 years of experience crafting delight through impactful interfaces, experiences & artifacts.

My practice focuses on the application of computational techniques as a tool to augment the design & art direction process. I'm a creator at heart & I'm deeply passionate about:

a) Building platforms & systems that enable creation, encourage tinkering while empowering businesses and individual creators

b) Designing novel, effective interactive experiences that challenge the status quo"""
    , location = "NYC / PRAGUE"
    , available = True
    , email = Just "itsmxzou@gmail.com"
    , edition = "01"
    , createdDate = "January 2026"
    }


siteConfig : SiteConfig
siteConfig =
    { name = profile.name
    , title = profile.name
    , tagline = profile.taglines |> List.head |> Maybe.map .text |> Maybe.withDefault ""
    }


socialLinks : List SocialLink
socialLinks =
    [ { label = "soundcloud", url = "https://on.soundcloud.com/b7PpyyqCuScmugtNZc" }
    , { label = "imdb", url = "https://www.imdb.com/name/nm14502866/" }
    , { label = "github", url = "https://github.com/stussysenik" }
    , { label = "linkedin", url = "https://www.linkedin.com/in/mxzou" }
    , { label = "instagram", url = "https://instagram.com/mx.zou" }
    , { label = "x", url = "https://x.com/mx_zou" }
    , { label = "dribbble", url = "#" }
    , { label = "behance", url = "#" }
    , { label = "letterboxd", url = "#" }
    , { label = "storygraph", url = "#" }
    , { label = "email", url = "mailto:itsmxzou@gmail.com" }
    ]


works : List Entry
works =
    [ { year = 2026, month = Just 1, title = "mymind.com clone", description = Nothing, links = [ { label = "personal software", url = "https://curate-your-own-network.stussysenik.com" } ], featured = Just "orange", category = Just "personal software", tools = [] }
    , { year = 2026, month = Just 1, title = "iPod emulator", description = Nothing, links = [ { label = "link", url = "https://ipod-music.vercel.app" } ], featured = Just "cloud", category = Just "tool", tools = [ "JavaScript", "WebGL", "ARKit" ] }
    , { year = 2026, month = Just 1, title = "spinning wheel AR face filter lottery", description = Nothing, links = [ { label = "try here", url = "https://spinning-wheel-filter.vercel.app" } ], featured = Just "ocean", category = Just "tool", tools = [ "JavaScript", "WebGL", "ARKit" ] }
    , { year = 2025, month = Just 12, title = "uyr-problem", description = Nothing, links = [ { label = "cooking", url = "https://uyr-problem.vercel.app" } ], featured = Just "cloud", category = Just "tool", tools = [ "JavaScript", "WebGL" ] }
    , { year = 2025, month = Just 12, title = "infinite checklist", description = Nothing, links = [ { label = "todo", url = "https://infinite-checklist.vercel.app" } ], featured = Nothing, category = Just "tool", tools = [] }
    , { year = 2025, month = Just 12, title = "typewriter that doesn't delete, or can't go back", description = Nothing, links = [ { label = "try here", url = "https://clean-writer.vercel.app" } ], featured = Just "gold", category = Just "tool", tools = [] }
    , { year = 2025, month = Just 12, title = "ARE YOU HAVING A CREATIVE BLOCK?", description = Nothing, links = [ { label = "link", url = "https://creative-block.vercel.app" } ], featured = Just "ocean", category = Just "art", tools = [] }
    , { year = 2025, month = Just 12, title = "AR b-boy filter", description = Nothing, links = [ { label = "link", url = "https://bboy-filter.vercel.app" } ], featured = Just "pink", category = Just "AR/XR", tools = [] }
    , { year = 2024, month = Just 11, title = "PH-213 - Electricity, Current and Magnetism concepts viz", description = Nothing, links = [ { label = "https", url = "https://ph213.vercel.app" } ], featured = Just "electric-green", category = Just "science", tools = [] }
    , { year = 2025, month = Just 2, title = "DVD corner video animation", description = Nothing, links = [ { label = "link", url = "https://dvd-video-animation.vercel.app" } ], featured = Nothing, category = Just "art", tools = [ "Three.js", "WebGL" ] }
    , { year = 2024, month = Just 10, title = "@WAVELENGTH RADIO", description = Nothing, links = [ { label = "link", url = "https://wavelength-radio.vercel.app" } ], featured = Just "cloud", category = Just "music DJ", tools = [] }
    ]


talks : List Entry
talks =
    [ { year = 2025, month = Just 12, title = "26' season", description = Nothing, links = [ { label = "info", url = "#" } ], featured = Nothing, category = Nothing, tools = [] }
    ]


interviews : List Entry
interviews =
    [ { year = 2025, month = Just 12, title = "good things are coming (soon)", description = Nothing, links = [ { label = "link", url = "#" } ], featured = Nothing, category = Nothing, tools = [] }
    ]


sortEntries : List Entry -> List Entry
sortEntries entries =
    List.sortWith
        (\a b ->
            if a.year /= b.year then
                compare b.year a.year
            else
                compare (Maybe.withDefault 0 b.month) (Maybe.withDefault 0 a.month)
        )
        entries


sortedWorks : List Entry
sortedWorks =
    sortEntries works


sortedTalks : List Entry
sortedTalks =
    sortEntries talks


sortedInterviews : List Entry
sortedInterviews =
    sortEntries interviews


skills : List Skill
skills =
    [ { name = "Motion Design", category = "design", proficiency = 0.85, yearsUsed = Just 6 }
    , { name = "UX & Product Design", category = "design", proficiency = 0.75, yearsUsed = Just 5 }
    , { name = "Visual Design", category = "design", proficiency = 0.9, yearsUsed = Just 8 }
    , { name = "Sound Design", category = "design", proficiency = 0.7, yearsUsed = Just 4 }
    , { name = "3D & CGI", category = "design", proficiency = 0.8, yearsUsed = Just 5 }
    , { name = "Unreal Engine", category = "technology", proficiency = 0.75, yearsUsed = Just 3 }
    , { name = "Rhino & Grasshopper", category = "technology", proficiency = 0.7, yearsUsed = Just 4 }
    , { name = "WebGPU & WASM", category = "technology", proficiency = 0.8, yearsUsed = Just 3 }
    , { name = "Three.js & WebGL", category = "technology", proficiency = 0.85, yearsUsed = Just 5 }
    , { name = "Hardware & Sensors", category = "technology", proficiency = 0.65, yearsUsed = Just 3 }
    , { name = "Creative Coding", category = "technology", proficiency = 0.9, yearsUsed = Just 8 }
    , { name = "Art Direction", category = "art", proficiency = 0.85, yearsUsed = Just 6 }
    , { name = "Filmmaking", category = "art", proficiency = 0.8, yearsUsed = Just 5 }
    , { name = "Lighting Design", category = "art", proficiency = 0.75, yearsUsed = Just 4 }
    , { name = "Digital Fabrication", category = "art", proficiency = 0.6, yearsUsed = Just 2 }
    , { name = "Illustration", category = "art", proficiency = 0.7, yearsUsed = Just 6 }
    ]


tools : List Tool
tools =
    [ { name = "Unreal Engine 5", category = "software", expertise = "proficient", url = Just "https://unrealengine.com" }
    , { name = "Rhino 3D", category = "software", expertise = "proficient", url = Nothing }
    , { name = "Blender", category = "software", expertise = "expert", url = Nothing }
    , { name = "Cinema 4D", category = "software", expertise = "proficient", url = Nothing }
    , { name = "After Effects", category = "software", expertise = "expert", url = Nothing }
    , { name = "DaVinci Resolve", category = "software", expertise = "proficient", url = Nothing }
    , { name = "Figma", category = "software", expertise = "expert", url = Nothing }
    , { name = "Ableton Live", category = "software", expertise = "proficient", url = Nothing }
    , { name = "TouchDesigner", category = "software", expertise = "learning", url = Nothing }
    , { name = "TypeScript", category = "language", expertise = "expert", url = Nothing }
    , { name = "Python", category = "language", expertise = "proficient", url = Nothing }
    , { name = "Rust", category = "language", expertise = "learning", url = Nothing }
    , { name = "GLSL/WGSL", category = "language", expertise = "proficient", url = Nothing }
    , { name = "C++", category = "language", expertise = "learning", url = Nothing }
    , { name = "Three.js", category = "framework", expertise = "expert", url = Nothing }
    , { name = "SvelteKit", category = "framework", expertise = "expert", url = Nothing }
    , { name = "React", category = "framework", expertise = "proficient", url = Nothing }
    , { name = "WebGPU", category = "framework", expertise = "proficient", url = Nothing }
    , { name = "Arduino", category = "hardware", expertise = "proficient", url = Nothing }
    , { name = "Raspberry Pi", category = "hardware", expertise = "proficient", url = Nothing }
    , { name = "ARRI / RED Cameras", category = "hardware", expertise = "proficient", url = Nothing }
    ]


galleryItems : List GalleryItem
galleryItems =
    [ { id = "threejs", title = "Three.js", thumbnail = "/gallery/threejs.jpg", category = [ "technology" ], year = 2010, description = Nothing, featured = True, link = Nothing, tools = [] }
    , { id = "under-neon", title = "Under Neon Lights", thumbnail = "/gallery/neon.jpg", category = [ "film", "art" ], year = 2017, description = Nothing, featured = True, link = Nothing, tools = [] }
    , { id = "3d-comic", title = "3D Comic", thumbnail = "/gallery/comic.jpg", category = [ "technology", "art" ], year = 2020, description = Nothing, featured = False, link = Nothing, tools = [] }
    , { id = "model-viewer", title = "<model-viewer>", thumbnail = "/gallery/model-viewer.jpg", category = [ "technology" ], year = 2018, description = Nothing, featured = False, link = Nothing, tools = [] }
    , { id = "crystal", title = "Crystal", thumbnail = "/gallery/crystal.jpg", category = [ "art", "technology" ], year = 2017, description = Nothing, featured = False, link = Nothing, tools = [] }
    , { id = "obsolidian", title = "Obsolidian", thumbnail = "/gallery/obsolidian.jpg", category = [ "technology" ], year = 2020, description = Nothing, featured = False, link = Nothing, tools = [] }
    ]


getHighlight : Entry -> Maybe String
getHighlight entry =
    case entry.featured of
        Just "yellow" -> Just "1"
        Just "green" -> Just "2"
        Just "electric-green" -> Just "3"
        Just "orange" -> Just "4"
        Just "ocean" -> Just "5"
        Just "gold" -> Just "6"
        Just "pink" -> Just "7"
        Just "cloud" -> Just "8"
        Just "red" -> Just "9"
        _ -> Nothing


processSteps : List ProcessStep
processSteps =
    [ { number = "01"
      , title = "Research & Discovery"
      , description = "Deep dive into the problem space. Understand constraints, audit existing solutions, identify opportunities."
      , ascii = """
┌─────────┐
│ OBSERVE │
│  & MAP  │
└────┬────┘
     ↓
"""
      }
    , { number = "02"
      , title = "Prototype & Explore"
      , description = "Rapid iteration through code sketches, visual experiments, and technical proof-of-concepts."
      , ascii = """
┌─────────┐
│  BUILD  │
│  BREAK  │
│ REBUILD │
└────┬────┘
     ↓
"""
      }
    , { number = "03"
      , title = "Refine & Polish"
      , description = "Transform rough prototypes into production-ready artifacts. Details matter."
      , ascii = """
┌─────────┐
│ ITERATE │
│ ITERATE │
│ ITERATE │
└────┬────┘
     ↓
"""
      }
    , { number = "04"
      , title = "Ship & Document"
      , description = "Deploy to the world. Write about the journey. Share the source."
      , ascii = """
┌─────────┐
│ RELEASE │
│ & SHARE │
└─────────┘
"""
      }
    ]
