--[[
  _  _      _       _           _  _      _     
 | \| |_  _| |_ _ _(_)_____ __ | || |_  _| |__  
 | .` | || |  _| '_| / -_) \ / | __ | || | '_ \ 
 |_|\_|\_,_|\__|_| |_\___/_\_\ |_||_|\_,_|_.__/  
  -------------------------------------------
 • Nutriex UI library - By CyberX      
 • Version: 3.1.5
 • Nutriex Security Version: 4.5                
]]

local Services = setmetatable({}, {
    __index = function(self, serviceName)
        local service = game:GetService(serviceName)
        rawset(self, serviceName, service)
        return service
    end
})

local MarketplaceService = Services.MarketplaceService
local UserInputService = Services.UserInputService
local TweenService = Services.TweenService
local HttpService = Services.HttpService
local RunService = Services.RunService
local Players = Services.Players

local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

local CoreGui = if typeof(gethui) == "function" then gethui() else Services.CoreGui

local NutriexLibrary = {
 Themes = {
    Darker = {
        ["Color Hub 1"] = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, Color3.fromRGB(15, 15, 15)),
            ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 0, 0)),
            ColorSequenceKeypoint.new(1.00, Color3.fromRGB(15, 15, 15))
        }),
        ["Color Hub 2"] = Color3.fromRGB(18, 18, 18),
        ["Color Stroke"] = Color3.fromRGB(45, 45, 45),
        ["Color Theme"] = Color3.fromRGB(255, 255, 255),
        ["Color Text"] = Color3.fromRGB(245, 245, 245),
        ["Color Dark Text"] = Color3.fromRGB(120, 120, 120)
    },

    -- 1. Crimson Blood
    CrimsonBlood = {
        ["Color Hub 1"] = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, Color3.fromRGB(26, 8, 11)),
            ColorSequenceKeypoint.new(0.50, Color3.fromRGB(10, 3, 5)),
            ColorSequenceKeypoint.new(1.00, Color3.fromRGB(26, 8, 11))
        }),
        ["Color Hub 2"] = Color3.fromRGB(22, 10, 13),
        ["Color Stroke"] = Color3.fromRGB(75, 22, 30),
        ["Color Theme"] = Color3.fromRGB(255, 55, 80),
        ["Color Text"] = Color3.fromRGB(250, 238, 240),
        ["Color Dark Text"] = Color3.fromRGB(145, 95, 105)
    },

    -- 2. Cyber Neon
    CyberNeon = {
        ["Color Hub 1"] = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, Color3.fromRGB(16, 12, 32)),
            ColorSequenceKeypoint.new(0.50, Color3.fromRGB(7, 6, 16)),
            ColorSequenceKeypoint.new(1.00, Color3.fromRGB(16, 12, 32))
        }),
        ["Color Hub 2"] = Color3.fromRGB(18, 15, 34),
        ["Color Stroke"] = Color3.fromRGB(68, 45, 115),
        ["Color Theme"] = Color3.fromRGB(0, 235, 255),
        ["Color Text"] = Color3.fromRGB(240, 248, 255),
        ["Color Dark Text"] = Color3.fromRGB(125, 120, 165)
    },

    -- 3. Emerald Matrix
    EmeraldMatrix = {
        ["Color Hub 1"] = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, Color3.fromRGB(8, 22, 14)),
            ColorSequenceKeypoint.new(0.50, Color3.fromRGB(3, 10, 6)),
            ColorSequenceKeypoint.new(1.00, Color3.fromRGB(8, 22, 14))
        }),
        ["Color Hub 2"] = Color3.fromRGB(11, 24, 17),
        ["Color Stroke"] = Color3.fromRGB(28, 72, 46),
        ["Color Theme"] = Color3.fromRGB(45, 255, 125),
        ["Color Text"] = Color3.fromRGB(235, 255, 242),
        ["Color Dark Text"] = Color3.fromRGB(105, 150, 122)
    },

    -- 4. Midnight Ocean
    MidnightOcean = {
        ["Color Hub 1"] = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, Color3.fromRGB(10, 20, 34)),
            ColorSequenceKeypoint.new(0.50, Color3.fromRGB(5, 10, 18)),
            ColorSequenceKeypoint.new(1.00, Color3.fromRGB(10, 20, 34))
        }),
        ["Color Hub 2"] = Color3.fromRGB(13, 24, 38),
        ["Color Stroke"] = Color3.fromRGB(32, 62, 95),
        ["Color Theme"] = Color3.fromRGB(65, 175, 255),
        ["Color Text"] = Color3.fromRGB(238, 247, 255),
        ["Color Dark Text"] = Color3.fromRGB(110, 138, 165)
    },

    -- 5. Royal Amethyst
    RoyalAmethyst = {
        ["Color Hub 1"] = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, Color3.fromRGB(22, 12, 34)),
            ColorSequenceKeypoint.new(0.50, Color3.fromRGB(10, 5, 16)),
            ColorSequenceKeypoint.new(1.00, Color3.fromRGB(22, 12, 34))
        }),
        ["Color Hub 2"] = Color3.fromRGB(24, 15, 36),
        ["Color Stroke"] = Color3.fromRGB(72, 38, 105),
        ["Color Theme"] = Color3.fromRGB(185, 95, 255),
        ["Color Text"] = Color3.fromRGB(248, 240, 255),
        ["Color Dark Text"] = Color3.fromRGB(140, 115, 165)
    },

    -- 6. Solar Amber
    SolarAmber = {
        ["Color Hub 1"] = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, Color3.fromRGB(28, 18, 6)),
            ColorSequenceKeypoint.new(0.50, Color3.fromRGB(12, 8, 2)),
            ColorSequenceKeypoint.new(1.00, Color3.fromRGB(28, 18, 6))
        }),
        ["Color Hub 2"] = Color3.fromRGB(26, 19, 9),
        ["Color Stroke"] = Color3.fromRGB(85, 58, 20),
        ["Color Theme"] = Color3.fromRGB(255, 185, 45),
        ["Color Text"] = Color3.fromRGB(255, 248, 232),
        ["Color Dark Text"] = Color3.fromRGB(155, 132, 95)
    },

    -- 7. Sunset Coral
    SunsetCoral = {
        ["Color Hub 1"] = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, Color3.fromRGB(30, 13, 14)),
            ColorSequenceKeypoint.new(0.50, Color3.fromRGB(14, 6, 8)),
            ColorSequenceKeypoint.new(1.00, Color3.fromRGB(30, 13, 14))
        }),
        ["Color Hub 2"] = Color3.fromRGB(28, 15, 17),
        ["Color Stroke"] = Color3.fromRGB(88, 40, 44),
        ["Color Theme"] = Color3.fromRGB(255, 110, 90),
        ["Color Text"] = Color3.fromRGB(255, 242, 240),
        ["Color Dark Text"] = Color3.fromRGB(158, 112, 112)
    },

    -- 8. Sakura Rose
    SakuraRose = {
        ["Color Hub 1"] = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, Color3.fromRGB(28, 12, 20)),
            ColorSequenceKeypoint.new(0.50, Color3.fromRGB(13, 5, 10)),
            ColorSequenceKeypoint.new(1.00, Color3.fromRGB(28, 12, 20))
        }),
        ["Color Hub 2"] = Color3.fromRGB(26, 14, 21),
        ["Color Stroke"] = Color3.fromRGB(85, 36, 62),
        ["Color Theme"] = Color3.fromRGB(255, 115, 180),
        ["Color Text"] = Color3.fromRGB(255, 242, 248),
        ["Color Dark Text"] = Color3.fromRGB(155, 110, 132)
    },

    -- 9. Arctic Frost
    ArcticFrost = {
        ["Color Hub 1"] = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, Color3.fromRGB(14, 24, 30)),
            ColorSequenceKeypoint.new(0.50, Color3.fromRGB(7, 13, 17)),
            ColorSequenceKeypoint.new(1.00, Color3.fromRGB(14, 24, 30))
        }),
        ["Color Hub 2"] = Color3.fromRGB(17, 27, 34),
        ["Color Stroke"] = Color3.fromRGB(45, 78, 95),
        ["Color Theme"] = Color3.fromRGB(130, 225, 255),
        ["Color Text"] = Color3.fromRGB(242, 251, 255),
        ["Color Dark Text"] = Color3.fromRGB(120, 150, 165)
    },

    -- 10. Graphite Slate
    GraphiteSlate = {
        ["Color Hub 1"] = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, Color3.fromRGB(22, 25, 31)),
            ColorSequenceKeypoint.new(0.50, Color3.fromRGB(13, 15, 19)),
            ColorSequenceKeypoint.new(1.00, Color3.fromRGB(22, 25, 31))
        }),
        ["Color Hub 2"] = Color3.fromRGB(25, 28, 35),
        ["Color Stroke"] = Color3.fromRGB(56, 62, 74),
        ["Color Theme"] = Color3.fromRGB(155, 175, 215),
        ["Color Text"] = Color3.fromRGB(240, 244, 250),
        ["Color Dark Text"] = Color3.fromRGB(125, 133, 148)
    },

    -- 11. Toxic Lime
    ToxicLime = {
        ["Color Hub 1"] = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, Color3.fromRGB(17, 25, 8)),
            ColorSequenceKeypoint.new(0.50, Color3.fromRGB(8, 12, 3)),
            ColorSequenceKeypoint.new(1.00, Color3.fromRGB(17, 25, 8))
        }),
        ["Color Hub 2"] = Color3.fromRGB(20, 27, 11),
        ["Color Stroke"] = Color3.fromRGB(56, 82, 24),
        ["Color Theme"] = Color3.fromRGB(175, 255, 45),
        ["Color Text"] = Color3.fromRGB(246, 255, 232),
        ["Color Dark Text"] = Color3.fromRGB(132, 154, 102)
    },

    -- 12. Volcano Magma
    VolcanoMagma = {
        ["Color Hub 1"] = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, Color3.fromRGB(30, 11, 5)),
            ColorSequenceKeypoint.new(0.50, Color3.fromRGB(13, 4, 2)),
            ColorSequenceKeypoint.new(1.00, Color3.fromRGB(30, 11, 5))
        }),
        ["Color Hub 2"] = Color3.fromRGB(27, 13, 7),
        ["Color Stroke"] = Color3.fromRGB(88, 34, 16),
        ["Color Theme"] = Color3.fromRGB(255, 85, 25),
        ["Color Text"] = Color3.fromRGB(255, 240, 232),
        ["Color Dark Text"] = Color3.fromRGB(156, 106, 90)
    },

    -- 13. Synthwave Violet
    SynthwaveViolet = {
        ["Color Hub 1"] = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, Color3.fromRGB(25, 10, 32)),
            ColorSequenceKeypoint.new(0.50, Color3.fromRGB(11, 4, 15)),
            ColorSequenceKeypoint.new(1.00, Color3.fromRGB(25, 10, 32))
        }),
        ["Color Hub 2"] = Color3.fromRGB(27, 13, 35),
        ["Color Stroke"] = Color3.fromRGB(82, 32, 105),
        ["Color Theme"] = Color3.fromRGB(240, 65, 215),
        ["Color Text"] = Color3.fromRGB(252, 238, 252),
        ["Color Dark Text"] = Color3.fromRGB(148, 108, 155)
    },

    -- 14. Mocha Espresso
    MochaEspresso = {
        ["Color Hub 1"] = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, Color3.fromRGB(24, 17, 13)),
            ColorSequenceKeypoint.new(0.50, Color3.fromRGB(11, 8, 6)),
            ColorSequenceKeypoint.new(1.00, Color3.fromRGB(24, 17, 13))
        }),
        ["Color Hub 2"] = Color3.fromRGB(26, 19, 15),
        ["Color Stroke"] = Color3.fromRGB(68, 49, 38),
        ["Color Theme"] = Color3.fromRGB(215, 165, 125),
        ["Color Text"] = Color3.fromRGB(248, 240, 234),
        ["Color Dark Text"] = Color3.fromRGB(140, 120, 108)
    },

    -- 15. Carbon Gold
    CarbonGold = {
        ["Color Hub 1"] = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, Color3.fromRGB(20, 18, 12)),
            ColorSequenceKeypoint.new(0.50, Color3.fromRGB(6, 6, 4)),
            ColorSequenceKeypoint.new(1.00, Color3.fromRGB(20, 18, 12))
        }),
        ["Color Hub 2"] = Color3.fromRGB(21, 19, 14),
        ["Color Stroke"] = Color3.fromRGB(78, 64, 30),
        ["Color Theme"] = Color3.fromRGB(255, 210, 75),
        ["Color Text"] = Color3.fromRGB(252, 249, 236),
        ["Color Dark Text"] = Color3.fromRGB(148, 136, 102)
 },
	},
	Info = {
		Version = "3.1.5"
	},
	Save = {
		UISize = {487, 242},
		TabSize = 160,
		Theme = "Darker"
	},
	Settings = {},
	Connection = {},
	Instances = {},
	Elements = {},
	Options = {},
	Flags = {},
	Tabs = {},
	Icons = (function()
		return {
			["accessibility"] = "rbxassetid://10709751939",
			["activity"] = "rbxassetid://10709752035",
			["airvent"] = "rbxassetid://10709752131",
			["airplay"] = "rbxassetid://10709752254",
			["alarmcheck"] = "rbxassetid://10709752405",
			["alarmclock"] = "rbxassetid://10709752630",
			["alarmclockoff"] = "rbxassetid://10709752508",
			["alarmminus"] = "rbxassetid://10709752732",
			["alarmplus"] = "rbxassetid://10709752825",
			["album"] = "rbxassetid://10709752906",
			["alertcircle"] = "rbxassetid://10709752996",
			["alertoctagon"] = "rbxassetid://10709753064",
			["alerttriangle"] = "rbxassetid://10709753149",
			["aligncenter"] = "rbxassetid://10709753570",
			["aligncenterhorizontal"] = "rbxassetid://10709753272",
			["aligncentervertical"] = "rbxassetid://10709753421",
			["alignendhorizontal"] = "rbxassetid://10709753692",
			["alignendvertical"] = "rbxassetid://10709753808",
			["alignhorizontaldistributecenter"] = "rbxassetid://10747779791",
			["alignhorizontaldistributeend"] = "rbxassetid://10747784534",
			["alignhorizontaldistributestart"] = "rbxassetid://10709754118",
			["alignhorizontaljustifycenter"] = "rbxassetid://10709754204",
			["alignhorizontaljustifyend"] = "rbxassetid://10709754317",
			["alignhorizontaljustifystart"] = "rbxassetid://10709754436",
			["alignhorizontalspacearound"] = "rbxassetid://10709754590",
			["alignhorizontalspacebetween"] = "rbxassetid://10709754749",
			["alignjustify"] = "rbxassetid://10709759610",
			["alignleft"] = "rbxassetid://10709759764",
			["alignright"] = "rbxassetid://10709759895",
			["alignstarthorizontal"] = "rbxassetid://10709760051",
			["alignstartvertical"] = "rbxassetid://10709760244",
			["alignverticaldistributecenter"] = "rbxassetid://10709760351",
			["alignverticaldistributeend"] = "rbxassetid://10709760434",
			["alignverticaldistributestart"] = "rbxassetid://10709760612",
			["alignverticaljustifycenter"] = "rbxassetid://10709760814",
			["alignverticaljustifyend"] = "rbxassetid://10709761003",
			["alignverticaljustifystart"] = "rbxassetid://10709761176",
			["alignverticalspacearound"] = "rbxassetid://10709761324",
			["alignverticalspacebetween"] = "rbxassetid://10709761434",
			["anchor"] = "rbxassetid://10709761530",
			["angry"] = "rbxassetid://10709761629",
			["annoyed"] = "rbxassetid://10709761722",
			["aperture"] = "rbxassetid://10709761813",
			["apple"] = "rbxassetid://10709761889",
			["archive"] = "rbxassetid://10709762233",
			["archiverestore"] = "rbxassetid://10709762058",
			["armchair"] = "rbxassetid://10709762327",
			["arrowbigdown"] = "rbxassetid://10747796644",
			["arrowbigleft"] = "rbxassetid://10709762574",
			["arrowbigright"] = "rbxassetid://10709762727",
			["arrowbigup"] = "rbxassetid://10709762879",
			["arrowdown"] = "rbxassetid://10709767827",
			["arrowdowncircle"] = "rbxassetid://10709763034",
			["arrowdownleft"] = "rbxassetid://10709767656",
			["arrowdownright"] = "rbxassetid://10709767750",
			["arrowleft"] = "rbxassetid://10709768114",
			["arrowleftcircle"] = "rbxassetid://10709767936",
			["arrowleftright"] = "rbxassetid://10709768019",
			["arrowright"] = "rbxassetid://10709768347",
			["arrowrightcircle"] = "rbxassetid://10709768226",
			["arrowup"] = "rbxassetid://10709768939",
			["arrowupcircle"] = "rbxassetid://10709768432",
			["arrowupdown"] = "rbxassetid://10709768538",
			["arrowupleft"] = "rbxassetid://10709768661",
			["arrowupright"] = "rbxassetid://10709768787",
			["asterisk"] = "rbxassetid://10709769095",
			["atsign"] = "rbxassetid://10709769286",
			["award"] = "rbxassetid://10709769406",
			["axe"] = "rbxassetid://10709769508",
			["axis3d"] = "rbxassetid://10709769598",
			["baby"] = "rbxassetid://10709769732",
			["backpack"] = "rbxassetid://10709769841",
			["baggageclaim"] = "rbxassetid://10709769935",
			["banana"] = "rbxassetid://10709770005",
			["banknote"] = "rbxassetid://10709770178",
			["barchart"] = "rbxassetid://10709773755",
			["barchart2"] = "rbxassetid://10709770317",
			["barchart3"] = "rbxassetid://10709770431",
			["barchart4"] = "rbxassetid://10709770560",
			["barcharthorizontal"] = "rbxassetid://10709773669",
			["barcode"] = "rbxassetid://10747360675",
			["baseline"] = "rbxassetid://10709773863",
			["bath"] = "rbxassetid://10709773963",
			["battery"] = "rbxassetid://10709774640",
			["batterycharging"] = "rbxassetid://10709774068",
			["batteryfull"] = "rbxassetid://10709774206",
			["batterylow"] = "rbxassetid://10709774370",
			["batterymedium"] = "rbxassetid://10709774513",
			["beaker"] = "rbxassetid://10709774756",
			["bed"] = "rbxassetid://10709775036",
			["beddouble"] = "rbxassetid://10709774864",
			["bedsingle"] = "rbxassetid://10709774968",
			["beer"] = "rbxassetid://10709775167",
			["bell"] = "rbxassetid://10709775704",
			["bellminus"] = "rbxassetid://10709775241",
			["belloff"] = "rbxassetid://10709775320",
			["bellplus"] = "rbxassetid://10709775448",
			["bellring"] = "rbxassetid://10709775560",
			["bike"] = "rbxassetid://10709775894",
			["binary"] = "rbxassetid://10709776050",
			["bitcoin"] = "rbxassetid://10709776126",
			["bluetooth"] = "rbxassetid://10709776655",
			["bluetoothconnected"] = "rbxassetid://10709776240",
			["bluetoothoff"] = "rbxassetid://10709776344",
			["bluetoothsearching"] = "rbxassetid://10709776501",
			["bold"] = "rbxassetid://10747813908",
			["bomb"] = "rbxassetid://10709781460",
			["bone"] = "rbxassetid://10709781605",
			["book"] = "rbxassetid://10709781824",
			["bookopen"] = "rbxassetid://10709781717",
			["bookmark"] = "rbxassetid://10709782154",
			["bookmarkminus"] = "rbxassetid://10709781919",
			["bookmarkplus"] = "rbxassetid://10709782044",
			["bot"] = "rbxassetid://10709782230",
			["box"] = "rbxassetid://10709782497",
			["boxselect"] = "rbxassetid://10709782342",
			["boxes"] = "rbxassetid://10709782582",
			["briefcase"] = "rbxassetid://10709782662",
			["brush"] = "rbxassetid://10709782758",
			["bug"] = "rbxassetid://10709782845",
			["building"] = "rbxassetid://10709783051",
			["building2"] = "rbxassetid://10709782939",
			["bus"] = "rbxassetid://10709783137",
			["cake"] = "rbxassetid://10709783217",
			["calculator"] = "rbxassetid://10709783311",
			["calendar"] = "rbxassetid://10709789505",
			["calendarcheck"] = "rbxassetid://10709783474",
			["calendarcheck2"] = "rbxassetid://10709783392",
			["calendarclock"] = "rbxassetid://10709783577",
			["calendardays"] = "rbxassetid://10709783673",
			["calendarheart"] = "rbxassetid://10709783835",
			["calendarminus"] = "rbxassetid://10709783959",
			["calendaroff"] = "rbxassetid://10709788784",
			["calendarplus"] = "rbxassetid://10709788937",
			["calendarrange"] = "rbxassetid://10709789053",
			["calendarsearch"] = "rbxassetid://10709789200",
			["calendarx"] = "rbxassetid://10709789407",
			["calendarx2"] = "rbxassetid://10709789329",
			["camera"] = "rbxassetid://10709789686",
			["cameraoff"] = "rbxassetid://10747822677",
			["car"] = "rbxassetid://10709789810",
			["carrot"] = "rbxassetid://10709789960",
			["cast"] = "rbxassetid://10709790097",
			["charge"] = "rbxassetid://10709790202",
			["check"] = "rbxassetid://10709790644",
			["checkcircle"] = "rbxassetid://10709790387",
			["checkcircle2"] = "rbxassetid://10709790298",
			["checksquare"] = "rbxassetid://10709790537",
			["chefhat"] = "rbxassetid://10709790757",
			["cherry"] = "rbxassetid://10709790875",
			["chevrondown"] = "rbxassetid://10709790948",
			["chevronfirst"] = "rbxassetid://10709791015",
			["chevronlast"] = "rbxassetid://10709791130",
			["chevronleft"] = "rbxassetid://10709791281",
			["chevronright"] = "rbxassetid://10709791437",
			["chevronup"] = "rbxassetid://10709791523",
			["chevronsdown"] = "rbxassetid://10709796864",
			["chevronsdownup"] = "rbxassetid://10709791632",
			["chevronsleft"] = "rbxassetid://10709797151",
			["chevronsleftright"] = "rbxassetid://10709797006",
			["chevronsright"] = "rbxassetid://10709797382",
			["chevronsrightleft"] = "rbxassetid://10709797274",
			["chevronsup"] = "rbxassetid://10709797622",
			["chevronsupdown"] = "rbxassetid://10709797508",
			["chrome"] = "rbxassetid://10709797725",
			["circle"] = "rbxassetid://10709798174",
			["circledot"] = "rbxassetid://10709797837",
			["circleellipsis"] = "rbxassetid://10709797985",
			["circleslashed"] = "rbxassetid://10709798100",
			["citrus"] = "rbxassetid://10709798276",
			["clapperboard"] = "rbxassetid://10709798350",
			["clipboard"] = "rbxassetid://10709799288",
			["clipboardcheck"] = "rbxassetid://10709798443",
			["clipboardcopy"] = "rbxassetid://10709798574",
			["clipboardedit"] = "rbxassetid://10709798682",
			["clipboardlist"] = "rbxassetid://10709798792",
			["clipboardsignature"] = "rbxassetid://10709798890",
			["clipboardtype"] = "rbxassetid://10709798999",
			["clipboardx"] = "rbxassetid://10709799124",
			["clock"] = "rbxassetid://10709805144",
			["clock1"] = "rbxassetid://10709799535",
			["clock10"] = "rbxassetid://10709799718",
			["clock11"] = "rbxassetid://10709799818",
			["clock12"] = "rbxassetid://10709799962",
			["clock2"] = "rbxassetid://10709803876",
			["clock3"] = "rbxassetid://10709803989",
			["clock4"] = "rbxassetid://10709804164",
			["clock5"] = "rbxassetid://10709804291",
			["clock6"] = "rbxassetid://10709804435",
			["clock7"] = "rbxassetid://10709804599",
			["clock8"] = "rbxassetid://10709804784",
			["clock9"] = "rbxassetid://10709804996",
			["cloud"] = "rbxassetid://10709806740",
			["cloudcog"] = "rbxassetid://10709805262",
			["clouddrizzle"] = "rbxassetid://10709805371",
			["cloudfog"] = "rbxassetid://10709805477",
			["cloudhail"] = "rbxassetid://10709805596",
			["cloudlightning"] = "rbxassetid://10709805727",
			["cloudmoon"] = "rbxassetid://10709805942",
			["cloudmoonrain"] = "rbxassetid://10709805838",
			["cloudoff"] = "rbxassetid://10709806060",
			["cloudrain"] = "rbxassetid://10709806277",
			["cloudrainwind"] = "rbxassetid://10709806166",
			["cloudsnow"] = "rbxassetid://10709806374",
			["cloudsun"] = "rbxassetid://10709806631",
			["cloudsunrain"] = "rbxassetid://10709806475",
			["cloudy"] = "rbxassetid://10709806859",
			["clover"] = "rbxassetid://10709806995",
			["code"] = "rbxassetid://10709810463",
			["code2"] = "rbxassetid://10709807111",
			["codepen"] = "rbxassetid://10709810534",
			["codesandbox"] = "rbxassetid://10709810676",
			["coffee"] = "rbxassetid://10709810814",
			["cog"] = "rbxassetid://10709810948",
			["coins"] = "rbxassetid://10709811110",
			["columns"] = "rbxassetid://10709811261",
			["command"] = "rbxassetid://10709811365",
			["compass"] = "rbxassetid://10709811445",
			["component"] = "rbxassetid://10709811595",
			["conciergebell"] = "rbxassetid://10709811706",
			["connection"] = "rbxassetid://10747361219",
			["contact"] = "rbxassetid://10709811834",
			["contrast"] = "rbxassetid://10709811939",
			["cookie"] = "rbxassetid://10709812067",
			["copy"] = "rbxassetid://10709812159",
			["copyleft"] = "rbxassetid://10709812251",
			["copyright"] = "rbxassetid://10709812311",
			["cornerdownleft"] = "rbxassetid://10709812396",
			["cornerdownright"] = "rbxassetid://10709812485",
			["cornerleftdown"] = "rbxassetid://10709812632",
			["cornerleftup"] = "rbxassetid://10709812784",
			["cornerrightdown"] = "rbxassetid://10709812939",
			["cornerrightup"] = "rbxassetid://10709813094",
			["cornerupleft"] = "rbxassetid://10709813185",
			["cornerupright"] = "rbxassetid://10709813281",
			["cpu"] = "rbxassetid://10709813383",
			["croissant"] = "rbxassetid://10709818125",
			["crop"] = "rbxassetid://10709818245",
			["cross"] = "rbxassetid://10709818399",
			["crosshair"] = "rbxassetid://10709818534",
			["crown"] = "rbxassetid://10709818626",
			["cupsoda"] = "rbxassetid://10709818763",
			["curlybraces"] = "rbxassetid://10709818847",
			["currency"] = "rbxassetid://10709818931",
			["database"] = "rbxassetid://10709818996",
			["delete"] = "rbxassetid://10709819059",
			["diamond"] = "rbxassetid://10709819149",
			["dice1"] = "rbxassetid://10709819266",
			["dice2"] = "rbxassetid://10709819361",
			["dice3"] = "rbxassetid://10709819508",
			["dice4"] = "rbxassetid://10709819670",
			["dice5"] = "rbxassetid://10709819801",
			["dice6"] = "rbxassetid://10709819896",
			["dices"] = "rbxassetid://10723343321",
			["diff"] = "rbxassetid://10723343416",
			["disc"] = "rbxassetid://10723343537",
			["divide"] = "rbxassetid://10723343805",
			["dividecircle"] = "rbxassetid://10723343636",
			["dividesquare"] = "rbxassetid://10723343737",
			["dollarsign"] = "rbxassetid://10723343958",
			["download"] = "rbxassetid://10723344270",
			["downloadcloud"] = "rbxassetid://10723344088",
			["droplet"] = "rbxassetid://10723344432",
			["droplets"] = "rbxassetid://10734883356",
			["drumstick"] = "rbxassetid://10723344737",
			["edit"] = "rbxassetid://10734883598",
			["edit2"] = "rbxassetid://10723344885",
			["edit3"] = "rbxassetid://10723345088",
			["egg"] = "rbxassetid://10723345518",
			["eggfried"] = "rbxassetid://10723345347",
			["electricity"] = "rbxassetid://10723345749",
			["electricityoff"] = "rbxassetid://10723345643",
			["equal"] = "rbxassetid://10723345990",
			["equalnot"] = "rbxassetid://10723345866",
			["eraser"] = "rbxassetid://10723346158",
			["euro"] = "rbxassetid://10723346372",
			["expand"] = "rbxassetid://10723346553",
			["externallink"] = "rbxassetid://10723346684",
			["eye"] = "rbxassetid://10723346959",
			["eyeoff"] = "rbxassetid://10723346871",
			["factory"] = "rbxassetid://10723347051",
			["fan"] = "rbxassetid://10723354359",
			["fastforward"] = "rbxassetid://10723354521",
			["feather"] = "rbxassetid://10723354671",
			["figma"] = "rbxassetid://10723354801",
			["file"] = "rbxassetid://10723374641",
			["filearchive"] = "rbxassetid://10723354921",
			["fileaudio"] = "rbxassetid://10723355148",
			["fileaudio2"] = "rbxassetid://10723355026",
			["fileaxis3d"] = "rbxassetid://10723355272",
			["filebadge"] = "rbxassetid://10723355622",
			["filebadge2"] = "rbxassetid://10723355451",
			["filebarchart"] = "rbxassetid://10723355887",
			["filebarchart2"] = "rbxassetid://10723355746",
			["filebox"] = "rbxassetid://10723355989",
			["filecheck"] = "rbxassetid://10723356210",
			["filecheck2"] = "rbxassetid://10723356100",
			["fileclock"] = "rbxassetid://10723356329",
			["filecode"] = "rbxassetid://10723356507",
			["filecog"] = "rbxassetid://10723356830",
			["filecog2"] = "rbxassetid://10723356676",
			["filediff"] = "rbxassetid://10723357039",
			["filedigit"] = "rbxassetid://10723357151",
			["filedown"] = "rbxassetid://10723357322",
			["fileedit"] = "rbxassetid://10723357495",
			["fileheart"] = "rbxassetid://10723357637",
			["fileimage"] = "rbxassetid://10723357790",
			["fileinput"] = "rbxassetid://10723357933",
			["filejson"] = "rbxassetid://10723364435",
			["filejson2"] = "rbxassetid://10723364361",
			["filekey"] = "rbxassetid://10723364605",
			["filekey2"] = "rbxassetid://10723364515",
			["filelinechart"] = "rbxassetid://10723364725",
			["filelock"] = "rbxassetid://10723364957",
			["filelock2"] = "rbxassetid://10723364861",
			["fileminus"] = "rbxassetid://10723365254",
			["fileminus2"] = "rbxassetid://10723365086",
			["fileoutput"] = "rbxassetid://10723365457",
			["filepiechart"] = "rbxassetid://10723365598",
			["fileplus"] = "rbxassetid://10723365877",
			["fileplus2"] = "rbxassetid://10723365766",
			["filequestion"] = "rbxassetid://10723365987",
			["filescan"] = "rbxassetid://10723366167",
			["filesearch"] = "rbxassetid://10723366550",
			["filesearch2"] = "rbxassetid://10723366340",
			["filesignature"] = "rbxassetid://10723366741",
			["filespreadsheet"] = "rbxassetid://10723366962",
			["filesymlink"] = "rbxassetid://10723367098",
			["fileterminal"] = "rbxassetid://10723367244",
			["filetext"] = "rbxassetid://10723367380",
			["filetype"] = "rbxassetid://10723367606",
			["filetype2"] = "rbxassetid://10723367509",
			["fileup"] = "rbxassetid://10723367734",
			["filevideo"] = "rbxassetid://10723373884",
			["filevideo2"] = "rbxassetid://10723367834",
			["filevolume"] = "rbxassetid://10723374172",
			["filevolume2"] = "rbxassetid://10723374030",
			["filewarning"] = "rbxassetid://10723374276",
			["filex"] = "rbxassetid://10723374544",
			["filex2"] = "rbxassetid://10723374378",
			["files"] = "rbxassetid://10723374759",
			["film"] = "rbxassetid://10723374981",
			["filter"] = "rbxassetid://10723375128",
			["fingerprint"] = "rbxassetid://10723375250",
			["flag"] = "rbxassetid://10723375890",
			["flagoff"] = "rbxassetid://10723375443",
			["flagtriangleleft"] = "rbxassetid://10723375608",
			["flagtriangleright"] = "rbxassetid://10723375727",
			["flame"] = "rbxassetid://10723376114",
			["flashlight"] = "rbxassetid://10723376471",
			["flashlightoff"] = "rbxassetid://10723376365",
			["flaskconical"] = "rbxassetid://10734883986",
			["flaskround"] = "rbxassetid://10723376614",
			["fliphorizontal"] = "rbxassetid://10723376884",
			["fliphorizontal2"] = "rbxassetid://10723376745",
			["flipvertical"] = "rbxassetid://10723377138",
			["flipvertical2"] = "rbxassetid://10723377026",
			["flower"] = "rbxassetid://10747830374",
			["flower2"] = "rbxassetid://10723377305",
			["focus"] = "rbxassetid://10723377537",
			["folder"] = "rbxassetid://10723387563",
			["folderarchive"] = "rbxassetid://10723384478",
			["foldercheck"] = "rbxassetid://10723384605",
			["folderclock"] = "rbxassetid://10723384731",
			["folderclosed"] = "rbxassetid://10723384893",
			["foldercog"] = "rbxassetid://10723385213",
			["foldercog2"] = "rbxassetid://10723385036",
			["folderdown"] = "rbxassetid://10723385338",
			["folderedit"] = "rbxassetid://10723385445",
			["folderheart"] = "rbxassetid://10723385545",
			["folderinput"] = "rbxassetid://10723385721",
			["folderkey"] = "rbxassetid://10723385848",
			["folderlock"] = "rbxassetid://10723386005",
			["folderminus"] = "rbxassetid://10723386127",
			["folderopen"] = "rbxassetid://10723386277",
			["folderoutput"] = "rbxassetid://10723386386",
			["folderplus"] = "rbxassetid://10723386531",
			["foldersearch"] = "rbxassetid://10723386787",
			["foldersearch2"] = "rbxassetid://10723386674",
			["foldersymlink"] = "rbxassetid://10723386930",
			["foldertree"] = "rbxassetid://10723387085",
			["folderup"] = "rbxassetid://10723387265",
			["folderx"] = "rbxassetid://10723387448",
			["folders"] = "rbxassetid://10723387721",
			["forminput"] = "rbxassetid://10723387841",
			["forward"] = "rbxassetid://10723388016",
			["frame"] = "rbxassetid://10723394389",
			["framer"] = "rbxassetid://10723394565",
			["frown"] = "rbxassetid://10723394681",
			["fuel"] = "rbxassetid://10723394846",
			["functionsquare"] = "rbxassetid://10723395041",
			["gamepad"] = "rbxassetid://10723395457",
			["gamepad2"] = "rbxassetid://10723395215",
			["gauge"] = "rbxassetid://10723395708",
			["gavel"] = "rbxassetid://10723395896",
			["gem"] = "rbxassetid://10723396000",
			["ghost"] = "rbxassetid://10723396107",
			["gift"] = "rbxassetid://10723396402",
			["giftcard"] = "rbxassetid://10723396225",
			["gitbranch"] = "rbxassetid://10723396676",
			["gitbranchplus"] = "rbxassetid://10723396542",
			["gitcommit"] = "rbxassetid://10723396812",
			["gitcompare"] = "rbxassetid://10723396954",
			["gitfork"] = "rbxassetid://10723397049",
			["gitmerge"] = "rbxassetid://10723397165",
			["gitpullrequest"] = "rbxassetid://10723397431",
			["gitpullrequestclosed"] = "rbxassetid://10723397268",
			["gitpullrequestdraft"] = "rbxassetid://10734884302",
			["glass"] = "rbxassetid://10723397788",
			["glass2"] = "rbxassetid://10723397529",
			["glasswater"] = "rbxassetid://10723397678",
			["glasses"] = "rbxassetid://10723397895",
			["globe"] = "rbxassetid://10723404337",
			["globe2"] = "rbxassetid://10723398002",
			["grab"] = "rbxassetid://10723404472",
			["graduationcap"] = "rbxassetid://10723404691",
			["grape"] = "rbxassetid://10723404822",
			["grid"] = "rbxassetid://10723404936",
			["griphorizontal"] = "rbxassetid://10723405089",
			["gripvertical"] = "rbxassetid://10723405236",
			["hammer"] = "rbxassetid://10723405360",
			["hand"] = "rbxassetid://10723405649",
			["handmetal"] = "rbxassetid://10723405508",
			["harddrive"] = "rbxassetid://10723405749",
			["hardhat"] = "rbxassetid://10723405859",
			["hash"] = "rbxassetid://10723405975",
			["haze"] = "rbxassetid://10723406078",
			["headphones"] = "rbxassetid://10723406165",
			["heart"] = "rbxassetid://10723406885",
			["heartcrack"] = "rbxassetid://10723406299",
			["hearthandshake"] = "rbxassetid://10723406480",
			["heartoff"] = "rbxassetid://10723406662",
			["heartpulse"] = "rbxassetid://10723406795",
			["helpcircle"] = "rbxassetid://10723406988",
			["hexagon"] = "rbxassetid://10723407092",
			["highlighter"] = "rbxassetid://10723407192",
			["history"] = "rbxassetid://10723407335",
			["home"] = "rbxassetid://10723407389",
			["hourglass"] = "rbxassetid://10723407498",
			["icecream"] = "rbxassetid://10723414308",
			["image"] = "rbxassetid://10723415040",
			["imageminus"] = "rbxassetid://10723414487",
			["imageoff"] = "rbxassetid://10723414677",
			["imageplus"] = "rbxassetid://10723414827",
			["import"] = "rbxassetid://10723415205",
			["inbox"] = "rbxassetid://10723415335",
			["indent"] = "rbxassetid://10723415494",
			["indianrupee"] = "rbxassetid://10723415642",
			["infinity"] = "rbxassetid://10723415766",
			["info"] = "rbxassetid://10723415903",
			["inspect"] = "rbxassetid://10723416057",
			["italic"] = "rbxassetid://10723416195",
			["japaneseyen"] = "rbxassetid://10723416363",
			["joystick"] = "rbxassetid://10723416527",
			["key"] = "rbxassetid://10723416652",
			["keyboard"] = "rbxassetid://10723416765",
			["lamp"] = "rbxassetid://10723417513",
			["lampceiling"] = "rbxassetid://10723416922",
			["lampdesk"] = "rbxassetid://10723417016",
			["lampfloor"] = "rbxassetid://10723417131",
			["lampwalldown"] = "rbxassetid://10723417240",
			["lampwallup"] = "rbxassetid://10723417356",
			["landmark"] = "rbxassetid://10723417608",
			["languages"] = "rbxassetid://10723417703",
			["laptop"] = "rbxassetid://10723423881",
			["laptop2"] = "rbxassetid://10723417797",
			["lasso"] = "rbxassetid://10723424235",
			["lassoselect"] = "rbxassetid://10723424058",
			["laugh"] = "rbxassetid://10723424372",
			["layers"] = "rbxassetid://10723424505",
			["layout"] = "rbxassetid://10723425376",
			["layoutdashboard"] = "rbxassetid://10723424646",
			["layoutgrid"] = "rbxassetid://10723424838",
			["layoutlist"] = "rbxassetid://10723424963",
			["layouttemplate"] = "rbxassetid://10723425187",
			["leaf"] = "rbxassetid://10723425539",
			["library"] = "rbxassetid://10723425615",
			["lifebuoy"] = "rbxassetid://10723425685",
			["lightbulb"] = "rbxassetid://10723425852",
			["lightbulboff"] = "rbxassetid://10723425762",
			["linechart"] = "rbxassetid://10723426393",
			["link"] = "rbxassetid://10723426722",
			["link2"] = "rbxassetid://10723426595",
			["link2off"] = "rbxassetid://10723426513",
			["list"] = "rbxassetid://10723433811",
			["listchecks"] = "rbxassetid://10734884548",
			["listend"] = "rbxassetid://10723426886",
			["listminus"] = "rbxassetid://10723426986",
			["listmusic"] = "rbxassetid://10723427081",
			["listordered"] = "rbxassetid://10723427199",
			["listplus"] = "rbxassetid://10723427334",
			["liststart"] = "rbxassetid://10723427494",
			["listvideo"] = "rbxassetid://10723427619",
			["listx"] = "rbxassetid://10723433655",
			["loader"] = "rbxassetid://10723434070",
			["loader2"] = "rbxassetid://10723433935",
			["locate"] = "rbxassetid://10723434557",
			["locatefixed"] = "rbxassetid://10723434236",
			["locateoff"] = "rbxassetid://10723434379",
			["lock"] = "rbxassetid://10723434711",
			["login"] = "rbxassetid://10723434830",
			["logout"] = "rbxassetid://10723434906",
			["luggage"] = "rbxassetid://10723434993",
			["magnet"] = "rbxassetid://10723435069",
			["mail"] = "rbxassetid://10734885430",
			["mailcheck"] = "rbxassetid://10723435182",
			["mailminus"] = "rbxassetid://10723435261",
			["mailopen"] = "rbxassetid://10723435342",
			["mailplus"] = "rbxassetid://10723435443",
			["mailquestion"] = "rbxassetid://10723435515",
			["mailsearch"] = "rbxassetid://10734884739",
			["mailwarning"] = "rbxassetid://10734885015",
			["mailx"] = "rbxassetid://10734885247",
			["mails"] = "rbxassetid://10734885614",
			["map"] = "rbxassetid://10734886202",
			["mappin"] = "rbxassetid://10734886004",
			["mappinoff"] = "rbxassetid://10734885803",
			["maximize"] = "rbxassetid://10734886735",
			["maximize2"] = "rbxassetid://10734886496",
			["medal"] = "rbxassetid://10734887072",
			["megaphone"] = "rbxassetid://10734887454",
			["megaphoneoff"] = "rbxassetid://10734887311",
			["meh"] = "rbxassetid://10734887603",
			["menu"] = "rbxassetid://10734887784",
			["messagecircle"] = "rbxassetid://10734888000",
			["messagesquare"] = "rbxassetid://10734888228",
			["mic"] = "rbxassetid://10734888864",
			["mic2"] = "rbxassetid://10734888430",
			["micoff"] = "rbxassetid://10734888646",
			["microscope"] = "rbxassetid://10734889106",
			["microwave"] = "rbxassetid://10734895076",
			["milestone"] = "rbxassetid://10734895310",
			["minimize"] = "rbxassetid://10734895698",
			["minimize2"] = "rbxassetid://10734895530",
			["minus"] = "rbxassetid://10734896206",
			["minuscircle"] = "rbxassetid://10734895856",
			["minussquare"] = "rbxassetid://10734896029",
			["monitor"] = "rbxassetid://10734896881",
			["monitoroff"] = "rbxassetid://10734896360",
			["monitorspeaker"] = "rbxassetid://10734896512",
			["moon"] = "rbxassetid://10734897102",
			["morehorizontal"] = "rbxassetid://10734897250",
			["morevertical"] = "rbxassetid://10734897387",
			["mountain"] = "rbxassetid://10734897956",
			["mountainsnow"] = "rbxassetid://10734897665",
			["mouse"] = "rbxassetid://10734898592",
			["mousepointer"] = "rbxassetid://10734898476",
			["mousepointer2"] = "rbxassetid://10734898194",
			["mousepointerclick"] = "rbxassetid://10734898355",
			["move"] = "rbxassetid://10734900011",
			["move3d"] = "rbxassetid://10734898756",
			["movediagonal"] = "rbxassetid://10734899164",
			["movediagonal2"] = "rbxassetid://10734898934",
			["movehorizontal"] = "rbxassetid://10734899414",
			["movevertical"] = "rbxassetid://10734899821",
			["music"] = "rbxassetid://10734905958",
			["music2"] = "rbxassetid://10734900215",
			["music3"] = "rbxassetid://10734905665",
			["music4"] = "rbxassetid://10734905823",
			["navigation"] = "rbxassetid://10734906744",
			["navigation2"] = "rbxassetid://10734906332",
			["navigation2off"] = "rbxassetid://10734906144",
			["navigationoff"] = "rbxassetid://10734906580",
			["network"] = "rbxassetid://10734906975",
			["newspaper"] = "rbxassetid://10734907168",
			["octagon"] = "rbxassetid://10734907361",
			["option"] = "rbxassetid://10734907649",
			["outdent"] = "rbxassetid://10734907933",
			["package"] = "rbxassetid://10734909540",
			["package2"] = "rbxassetid://10734908151",
			["packagecheck"] = "rbxassetid://10734908384",
			["packageminus"] = "rbxassetid://10734908626",
			["packageopen"] = "rbxassetid://10734908793",
			["packageplus"] = "rbxassetid://10734909016",
			["packagesearch"] = "rbxassetid://10734909196",
			["packagex"] = "rbxassetid://10734909375",
			["paintbucket"] = "rbxassetid://10734909847",
			["paintbrush"] = "rbxassetid://10734910187",
			["paintbrush2"] = "rbxassetid://10734910030",
			["palette"] = "rbxassetid://10734910430",
			["palmtree"] = "rbxassetid://10734910680",
			["paperclip"] = "rbxassetid://10734910927",
			["partypopper"] = "rbxassetid://10734918735",
			["pause"] = "rbxassetid://10734919336",
			["pausecircle"] = "rbxassetid://10735024209",
			["pauseoctagon"] = "rbxassetid://10734919143",
			["pentool"] = "rbxassetid://10734919503",
			["pencil"] = "rbxassetid://10734919691",
			["percent"] = "rbxassetid://10734919919",
			["personstanding"] = "rbxassetid://10734920149",
			["phone"] = "rbxassetid://10734921524",
			["phonecall"] = "rbxassetid://10734920305",
			["phoneforwarded"] = "rbxassetid://10734920508",
			["phoneincoming"] = "rbxassetid://10734920694",
			["phonemissed"] = "rbxassetid://10734920845",
			["phoneoff"] = "rbxassetid://10734921077",
			["phoneoutgoing"] = "rbxassetid://10734921288",
			["piechart"] = "rbxassetid://10734921727",
			["piggybank"] = "rbxassetid://10734921935",
			["pin"] = "rbxassetid://10734922324",
			["pinoff"] = "rbxassetid://10734922180",
			["pipette"] = "rbxassetid://10734922497",
			["pizza"] = "rbxassetid://10734922774",
			["plane"] = "rbxassetid://10734922971",
			["play"] = "rbxassetid://10734923549",
			["playcircle"] = "rbxassetid://10734923214",
			["plus"] = "rbxassetid://10734924532",
			["pluscircle"] = "rbxassetid://10734923868",
			["plussquare"] = "rbxassetid://10734924219",
			["podcast"] = "rbxassetid://10734929553",
			["pointer"] = "rbxassetid://10734929723",
			["poundsterling"] = "rbxassetid://10734929981",
			["power"] = "rbxassetid://10734930466",
			["poweroff"] = "rbxassetid://10734930257",
			["printer"] = "rbxassetid://10734930632",
			["puzzle"] = "rbxassetid://10734930886",
			["quote"] = "rbxassetid://10734931234",
			["radio"] = "rbxassetid://10734931596",
			["radioreceiver"] = "rbxassetid://10734931402",
			["rectanglehorizontal"] = "rbxassetid://10734931777",
			["rectanglevertical"] = "rbxassetid://10734932081",
			["recycle"] = "rbxassetid://10734932295",
			["redo"] = "rbxassetid://10734932822",
			["redo2"] = "rbxassetid://10734932586",
			["refreshccw"] = "rbxassetid://10734933056",
			["refreshcw"] = "rbxassetid://10734933222",
			["refrigerator"] = "rbxassetid://10734933465",
			["regex"] = "rbxassetid://10734933655",
			["repeat"] = "rbxassetid://10734933966",
			["repeat1"] = "rbxassetid://10734933826",
			["reply"] = "rbxassetid://10734934252",
			["replyall"] = "rbxassetid://10734934132",
			["rewind"] = "rbxassetid://10734934347",
			["rocket"] = "rbxassetid://10734934585",
			["rockingchair"] = "rbxassetid://10734939942",
			["rotate3d"] = "rbxassetid://10734940107",
			["rotateccw"] = "rbxassetid://10734940376",
			["rotatecw"] = "rbxassetid://10734940654",
			["rss"] = "rbxassetid://10734940825",
			["ruler"] = "rbxassetid://10734941018",
			["russianruble"] = "rbxassetid://10734941199",
			["sailboat"] = "rbxassetid://10734941354",
			["save"] = "rbxassetid://10734941499",
			["scale"] = "rbxassetid://10734941912",
			["scale3d"] = "rbxassetid://10734941739",
			["scaling"] = "rbxassetid://10734942072",
			["scan"] = "rbxassetid://10734942565",
			["scanface"] = "rbxassetid://10734942198",
			["scanline"] = "rbxassetid://10734942351",
			["scissors"] = "rbxassetid://10734942778",
			["screenshare"] = "rbxassetid://10734943193",
			["screenshareoff"] = "rbxassetid://10734942967",
			["scroll"] = "rbxassetid://10734943448",
			["search"] = "rbxassetid://10734943674",
			["send"] = "rbxassetid://10734943902",
			["separatorhorizontal"] = "rbxassetid://10734944115",
			["separatorvertical"] = "rbxassetid://10734944326",
			["server"] = "rbxassetid://10734949856",
			["servercog"] = "rbxassetid://10734944444",
			["servercrash"] = "rbxassetid://10734944554",
			["serveroff"] = "rbxassetid://10734944668",
			["settings"] = "rbxassetid://10734950309",
			["settings2"] = "rbxassetid://10734950020",
			["share"] = "rbxassetid://10734950813",
			["share2"] = "rbxassetid://10734950553",
			["sheet"] = "rbxassetid://10734951038",
			["shield"] = "rbxassetid://10734951847",
			["shieldalert"] = "rbxassetid://10734951173",
			["shieldcheck"] = "rbxassetid://10734951367",
			["shieldclose"] = "rbxassetid://10734951535",
			["shieldoff"] = "rbxassetid://10734951684",
			["shirt"] = "rbxassetid://10734952036",
			["shoppingbag"] = "rbxassetid://10734952273",
			["shoppingcart"] = "rbxassetid://10734952479",
			["shovel"] = "rbxassetid://10734952773",
			["showerhead"] = "rbxassetid://10734952942",
			["shrink"] = "rbxassetid://10734953073",
			["shrub"] = "rbxassetid://10734953241",
			["shuffle"] = "rbxassetid://10734953451",
			["sidebar"] = "rbxassetid://10734954301",
			["sidebarclose"] = "rbxassetid://10734953715",
			["sidebaropen"] = "rbxassetid://10734954000",
			["sigma"] = "rbxassetid://10734954538",
			["signal"] = "rbxassetid://10734961133",
			["signalhigh"] = "rbxassetid://10734954807",
			["signallow"] = "rbxassetid://10734955080",
			["signalmedium"] = "rbxassetid://10734955336",
			["signalzero"] = "rbxassetid://10734960878",
			["siren"] = "rbxassetid://10734961284",
			["skipback"] = "rbxassetid://10734961526",
			["skipforward"] = "rbxassetid://10734961809",
			["skull"] = "rbxassetid://10734962068",
			["slack"] = "rbxassetid://10734962339",
			["slash"] = "rbxassetid://10734962600",
			["slice"] = "rbxassetid://10734963024",
			["sliders"] = "rbxassetid://10734963400",
			["slidershorizontal"] = "rbxassetid://10734963191",
			["smartphone"] = "rbxassetid://10734963940",
			["smartphonecharging"] = "rbxassetid://10734963671",
			["smile"] = "rbxassetid://10734964441",
			["smileplus"] = "rbxassetid://10734964188",
			["snowflake"] = "rbxassetid://10734964600",
			["sofa"] = "rbxassetid://10734964852",
			["sortasc"] = "rbxassetid://10734965115",
			["sortdesc"] = "rbxassetid://10734965287",
			["speaker"] = "rbxassetid://10734965419",
			["sprout"] = "rbxassetid://10734965572",
			["square"] = "rbxassetid://10734965702",
			["star"] = "rbxassetid://10734966248",
			["starhalf"] = "rbxassetid://10734965897",
			["staroff"] = "rbxassetid://10734966097",
			["stethoscope"] = "rbxassetid://10734966384",
			["sticker"] = "rbxassetid://10734972234",
			["stickynote"] = "rbxassetid://10734972463",
			["stopcircle"] = "rbxassetid://10734972621",
			["stretchhorizontal"] = "rbxassetid://10734972862",
			["stretchvertical"] = "rbxassetid://10734973130",
			["strikethrough"] = "rbxassetid://10734973290",
			["subscript"] = "rbxassetid://10734973457",
			["sun"] = "rbxassetid://10734974297",
			["sundim"] = "rbxassetid://10734973645",
			["sunmedium"] = "rbxassetid://10734973778",
			["sunmoon"] = "rbxassetid://10734973999",
			["sunsnow"] = "rbxassetid://10734974130",
			["sunrise"] = "rbxassetid://10734974522",
			["sunset"] = "rbxassetid://10734974689",
			["superscript"] = "rbxassetid://10734974850",
			["swissfranc"] = "rbxassetid://10734975024",
			["switchcamera"] = "rbxassetid://10734975214",
			["sword"] = "rbxassetid://10734975486",
			["swords"] = "rbxassetid://10734975692",
			["syringe"] = "rbxassetid://10734975932",
			["table"] = "rbxassetid://10734976230",
			["table2"] = "rbxassetid://10734976097",
			["tablet"] = "rbxassetid://10734976394",
			["tag"] = "rbxassetid://10734976528",
			["tags"] = "rbxassetid://10734976739",
			["target"] = "rbxassetid://10734977012",
			["tent"] = "rbxassetid://10734981750",
			["terminal"] = "rbxassetid://10734982144",
			["terminalsquare"] = "rbxassetid://10734981995",
			["textcursor"] = "rbxassetid://10734982395",
			["textcursorinput"] = "rbxassetid://10734982297",
			["thermometer"] = "rbxassetid://10734983134",
			["thermometersnowflake"] = "rbxassetid://10734982571",
			["thermometersun"] = "rbxassetid://10734982771",
			["thumbsdown"] = "rbxassetid://10734983359",
			["thumbsup"] = "rbxassetid://10734983629",
			["ticket"] = "rbxassetid://10734983868",
			["timer"] = "rbxassetid://10734984606",
			["timeroff"] = "rbxassetid://10734984138",
			["timerreset"] = "rbxassetid://10734984355",
			["toggleleft"] = "rbxassetid://10734984834",
			["toggleright"] = "rbxassetid://10734985040",
			["tornado"] = "rbxassetid://10734985247",
			["toybrick"] = "rbxassetid://10747361919",
			["train"] = "rbxassetid://10747362105",
			["trash"] = "rbxassetid://10747362393",
			["trash2"] = "rbxassetid://10747362241",
			["treedeciduous"] = "rbxassetid://10747362534",
			["treepine"] = "rbxassetid://10747362748",
			["trees"] = "rbxassetid://10747363016",
			["trendingdown"] = "rbxassetid://10747363205",
			["trendingup"] = "rbxassetid://10747363465",
			["triangle"] = "rbxassetid://10747363621",
			["trophy"] = "rbxassetid://10747363809",
			["truck"] = "rbxassetid://10747364031",
			["tv"] = "rbxassetid://10747364593",
			["tv2"] = "rbxassetid://10747364302",
			["type"] = "rbxassetid://10747364761",
			["umbrella"] = "rbxassetid://10747364971",
			["underline"] = "rbxassetid://10747365191",
			["undo"] = "rbxassetid://10747365484",
			["undo2"] = "rbxassetid://10747365359",
			["unlink"] = "rbxassetid://10747365771",
			["unlink2"] = "rbxassetid://10747397871",
			["unlock"] = "rbxassetid://10747366027",
			["upload"] = "rbxassetid://10747366434",
			["uploadcloud"] = "rbxassetid://10747366266",
			["usb"] = "rbxassetid://10747366606",
			["user"] = "rbxassetid://10747373176",
			["usercheck"] = "rbxassetid://10747371901",
			["usercog"] = "rbxassetid://10747372167",
			["userminus"] = "rbxassetid://10747372346",
			["userplus"] = "rbxassetid://10747372702",
			["userx"] = "rbxassetid://10747372992",
			["users"] = "rbxassetid://10747373426",
			["utensils"] = "rbxassetid://10747373821",
			["utensilscrossed"] = "rbxassetid://10747373629",
			["venetianmask"] = "rbxassetid://10747374003",
			["verified"] = "rbxassetid://10747374131",
			["vibrate"] = "rbxassetid://10747374489",
			["vibrateoff"] = "rbxassetid://10747374269",
			["video"] = "rbxassetid://10747374938",
			["videooff"] = "rbxassetid://10747374721",
			["view"] = "rbxassetid://10747375132",
			["voicemail"] = "rbxassetid://10747375281",
			["volume"] = "rbxassetid://10747376008",
			["volume1"] = "rbxassetid://10747375450",
			["volume2"] = "rbxassetid://10747375679",
			["volumex"] = "rbxassetid://10747375880",
			["wallet"] = "rbxassetid://10747376205",
			["wand"] = "rbxassetid://10747376565",
			["wand2"] = "rbxassetid://10747376349",
			["watch"] = "rbxassetid://10747376722",
			["waves"] = "rbxassetid://10747376931",
			["webcam"] = "rbxassetid://10747381992",
			["wifi"] = "rbxassetid://10747382504",
			["wifioff"] = "rbxassetid://10747382268",
			["wind"] = "rbxassetid://10747382750",
			["wraptext"] = "rbxassetid://10747383065",
			["wrench"] = "rbxassetid://10747383470",
			["x"] = "rbxassetid://10747384394",
			["xcircle"] = "rbxassetid://10747383819",
			["xoctagon"] = "rbxassetid://10747384037",
			["xsquare"] = "rbxassetid://10747384217",
			["zoomin"] = "rbxassetid://10747384552",
			["zoomout"] = "rbxassetid://10747384679"
		}
	end)()
}

local function genId(len)
	len = len or 12
	local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
	local out = table.create(len)
	for i = 1, len do
		local idx = math.random(1, #chars)
		out[i] = string.sub(chars, idx, idx)
	end
	return table.concat(out)
end

local function resolveUiRoot()
	local okGethui, hui = pcall(function()
		return (typeof(gethui) == "function" and gethui()) or nil
	end)
	if okGethui and typeof(hui) == "Instance" then
		return hui
	end

	local okCore, core = pcall(function()
		return game:GetService("CoreGui")
	end)
	if okCore and typeof(core) == "Instance" then
		local testOk = pcall(function()
			local f = Instance.new("Folder")
			f.Parent = core
			f:Destroy()
		end)
		if testOk then
			return core
		end
	end

	local players = game:GetService("Players")
	local lp = players.LocalPlayer
	return lp and lp:FindFirstChildOfClass("PlayerGui") or nil
end

local ViewportSize = workspace.CurrentCamera.ViewportSize
local UIScale = ViewportSize.Y / 450

local Settings = NutriexLibrary.Settings
local Flags = NutriexLibrary.Flags

local SetProps, SetChildren, InsertTheme, Create do
	InsertTheme = function(Instance, Type)
		table.insert(NutriexLibrary.Instances, {
			Instance = Instance,
			Type = Type
		})
		return Instance
	end
	
	SetChildren = function(Instance, Children)
		if Children then
			table.foreach(Children, function(_,Child)
				Child.Parent = Instance
			end)
		end
		return Instance
	end
	
	SetProps = function(Instance, Props)
		if Props then
			table.foreach(Props, function(prop, value)
				Instance[prop] = value
			end)
		end
		return Instance
	end
	
	Create = function(...)
		local args = {...}
		if type(args) ~= "table" then return end
		local new = Instance.new(args[1])
		local Children = {}
		
		if type(args[2]) == "table" then
			SetProps(new, args[2])
			SetChildren(new, args[3])
			Children = args[3] or {}
		elseif typeof(args[2]) == "Instance" then
			new.Parent = args[2]
			SetProps(new, args[3])
			SetChildren(new, args[4])
			Children = args[4] or {}
		end
		return new
	end
	
	local function Save(file)
		if readfile and isfile and isfile(file) then
			local decode = HttpService:JSONDecode(readfile(file))
			
			if type(decode) == "table" then
				if rawget(decode, "UISize") then NutriexLibrary.Save["UISize"] = decode["UISize"] end
				if rawget(decode, "TabSize") then NutriexLibrary.Save["TabSize"] = decode["TabSize"] end
				if rawget(decode, "Theme") and VerifyTheme(decode["Theme"]) then NutriexLibrary.Save["Theme"] = decode["Theme"] end
			end
		end
	end
	
	pcall(Save, "Nutriex_Config.json")
end

local Funcs = {} do
	function Funcs:InsertCallback(tab, func)
		if type(func) == "function" then
			table.insert(tab, func)
		end
		return func
	end
	
	function Funcs:FireCallback(tab, ...)
		for _,v in ipairs(tab) do
			if type(v) == "function" then
				task.spawn(v, ...)
			end
		end
	end
	
	function Funcs:ToggleVisible(Obj, Bool)
		Obj.Visible = Bool ~= nil and Bool or Obj.Visible
	end
	
	function Funcs:ToggleParent(Obj, Parent)
		if Bool ~= nil then
			Obj.Parent = Bool
		else
			Obj.Parent = not Obj.Parent and Parent
		end
	end
	
	function Funcs:GetConnectionFunctions(ConnectedFuncs, func)
		local Connected = { Function = func, Connected = true }
		
		function Connected:Disconnect()
			if self.Connected then
				table.remove(ConnectedFuncs, table.find(ConnectedFuncs, self.Function))
				self.Connected = false
			end
		end
		
		function Connected:Fire(...)
			if self.Connected then
				task.spawn(self.Function, ...)
			end
		end
		
		return Connected
	end
	
	function Funcs:GetCallback(Configs, index)
		local func = Configs[index] or Configs.Callback or function()end
		
		if type(func) == "table" then
			return ({function(Value) func[1][func[2]] = Value end})
		end
		return {func}
	end
end

local Connections, Connection = {}, NutriexLibrary.Connection do
	local function NewConnectionList(List)
		if type(List) ~= "table" then return end
		
		for _,CoName in ipairs(List) do
			local ConnectedFuncs, Connect = {}, {}
			Connection[CoName] = Connect
			Connections[CoName] = ConnectedFuncs
			Connect.Name = CoName
			
			function Connect:Connect(func)
				if type(func) == "function" then
					table.insert(ConnectedFuncs, func)
					return Funcs:GetConnectionFunctions(ConnectedFuncs, func)
				end
			end
			
			function Connect:Once(func)
				if type(func) == "function" then
					local Connected;
					
					local _NFunc;_NFunc = function(...)
						task.spawn(func, ...)
						Connected:Disconnect()
					end
					
					Connected = Funcs:GetConnectionFunctions(ConnectedFuncs, _NFunc)
					return Connected
				end
			end
		end
	end
	
	function Connection:FireConnection(CoName, ...)
		local Connection = type(CoName) == "string" and Connections[CoName] or Connections[CoName.Name]
		for _,Func in pairs(Connection) do
			task.spawn(Func, ...)
		end
	end
	
	NewConnectionList({"FlagsChanged", "ThemeChanged", "FileSaved", "ThemeChanging", "OptionAdded"})
end

local GetFlag, SetFlag, CheckFlag do
	CheckFlag = function(Name)
		return type(Name) == "string" and Flags[Name] ~= nil
	end
	
	GetFlag = function(Name)
		return type(Name) == "string" and Flags[Name]
	end
	
	SetFlag = function(Flag, Value)
		if Flag and (Value ~= Flags[Flag] or type(Value) == "table") then
			Flags[Flag] = Value
			Connection:FireConnection("FlagsChanged", Flag, Value)
		end
	end
	
	local db
	Connection.FlagsChanged:Connect(function(Flag, Value)
		local ScriptFile = Settings.ScriptFile
		if not db and ScriptFile and writefile then
			db=true;task.wait(0.1);db=false
			
			local Success, Encoded = pcall(function()
				-- local _Flags = {}
				-- for _,Flag in pairs(Flags) do _Flags[_] = Flag.Value end
				return HttpService:JSONEncode(Flags)
			end)
			
			if Success then
				local Success = pcall(writefile, ScriptFile, Encoded)
				if Success then
					Connection:FireConnection("FileSaved", "Script-Flags", ScriptFile, Encoded)
				end
			end
		end
	end)
end
local uiName = genId(14)
local uiRoot = resolveUiRoot()

local ScreenGui = Create("ScreenGui", uiRoot, {
	Name = uiName,
}, {
	Create("UIScale", {
		Scale = UIScale,
		Name = genId(8),
	})
})
local ScreenFind = CoreGui:FindFirstChild(ScreenGui.Name)
if ScreenFind and ScreenFind ~= ScreenGui then
	ScreenFind:Destroy()
end

local function GetStr(val)
	if type(val) == "function" then
		return val()
	end
	return val
end

local function ConnectSave(Instance, func)
	Instance.InputBegan:Connect(function(Input)
		if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
			while UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do task.wait()
			end
		end
		func()
	end)
end

local function CreateTween(Configs)
	local Instance = Configs[1] or Configs.Instance
	local Prop = Configs[2] or Configs.Prop
	local NewVal = Configs[3] or Configs.NewVal
	local Time = Configs[4] or Configs.Time or 0.5
	local TweenWait = Configs[5] or Configs.wait or false
	local TweenInfo = TweenInfo.new(Time, Enum.EasingStyle.Quint)
	
	local Tween = TweenService:Create(Instance, TweenInfo, {[Prop] = NewVal})
	Tween:Play()
	if TweenWait then
		Tween.Completed:Wait()
	end
	return Tween
end

local function MakeDrag(Instance)
	task.spawn(function()
		SetProps(Instance, {
			Active = true,
			AutoButtonColor = false
		})
		
		local DragStart, StartPos, InputOn
		
		local function Update(Input)
			local delta = Input.Position - DragStart
			local Position = UDim2.new(StartPos.X.Scale, StartPos.X.Offset + delta.X / UIScale, StartPos.Y.Scale, StartPos.Y.Offset + delta.Y / UIScale)
			-- Instance.Position = Position
			CreateTween({Instance, "Position", Position, 0.35})
		end
		
		Instance.MouseButton1Down:Connect(function()
			InputOn = true
		end)
		
		Instance.InputBegan:Connect(function(Input)
			if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
				StartPos = Instance.Position
				DragStart = Input.Position
				
				while UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do RunService.Heartbeat:Wait()
					if InputOn then
						Update(Input)
					end
				end
				InputOn = false
			end
		end)
	end)
	return Instance
end

local function VerifyTheme(Theme)
	for name,_ in pairs(NutriexLibrary.Themes) do
		if name == Theme then
			return true
		end
	end
end

local function SaveJson(FileName, save)
	if writefile then
		local json = HttpService:JSONEncode(save)
		writefile(FileName, json)
	end
end

local Theme = NutriexLibrary.Themes[NutriexLibrary.Save.Theme]

local function AddEle(Name, Func)
	NutriexLibrary.Elements[Name] = Func
end

local function Make(Ele, Instance, props, ...)
	local Element = NutriexLibrary.Elements[Ele](Instance, props, ...)
	return Element
end

AddEle("Corner", function(parent, CornerRadius)
	local New = SetProps(Create("UICorner", parent, {
		CornerRadius = CornerRadius or UDim.new(0, 7)
	}), props)
	return New
end)

AddEle("Stroke", function(parent, props, ...)
	local args = {...}
	local New = InsertTheme(SetProps(Create("UIStroke", parent, {
		Color = args[1] or Theme["Color Stroke"],
		Thickness = args[2] or 1,
		ApplyStrokeMode = "Border"
	}), props), "Stroke")
	return New
end)

AddEle("Button", function(parent, props, ...)
	local args = {...}
	local New = InsertTheme(SetProps(Create("TextButton", parent, {
		Text = "",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Theme["Color Hub 2"],
		AutoButtonColor = false
	}), props), "Frame")
	
	New.MouseEnter:Connect(function()
		New.BackgroundTransparency = 0.4
	end)
	New.MouseLeave:Connect(function()
		New.BackgroundTransparency = 0
	end)
	if args[1] then
		New.Activated:Connect(args[1])
	end
	return New
end)

AddEle("Gradient", function(parent, props, ...)
	local args = {...}
	local New = InsertTheme(SetProps(Create("UIGradient", parent, {
		Color = Theme["Color Hub 1"]
	}), props), "Gradient")
	return New
end)

local function ButtonFrame(Instance, Title, Description, HolderSize)
	local TitleL = InsertTheme(Create("TextLabel", {
		Font = Enum.Font.Ubuntu,
		TextColor3 = Theme["Color Text"],
		Size = UDim2.new(1, -20),
		AutomaticSize = "Y",
		Position = UDim2.new(0, 0, 0.5),
		AnchorPoint = Vector2.new(0, 0.5),
		BackgroundTransparency = 1,
		TextTruncate = "AtEnd",
		TextSize = 10,
		TextXAlignment = "Left",
		Text = "",
		RichText = true
	}), "Text")
	
	local DescL = InsertTheme(Create("TextLabel", {
		Font = Enum.Font.Ubuntu,
		TextColor3 = Theme["Color Dark Text"],
		Size = UDim2.new(1, -20),
		AutomaticSize = "Y",
		Position = UDim2.new(0, 12, 0, 15),
		BackgroundTransparency = 1,
		TextWrapped = true,
		TextSize = 8,
		TextXAlignment = "Left",
		Text = "",
		RichText = true
	}), "DarkText")

	local Frame = Make("Button", Instance, {
		Size = UDim2.new(1, 0, 0, 25),
		AutomaticSize = "Y",
		Name = "Option"
	})Make("Corner", Frame, UDim.new(0, 6))
	
	LabelHolder = Create("Frame", Frame, {
		AutomaticSize = "Y",
		BackgroundTransparency = 1,
		Size = HolderSize,
		Position = UDim2.new(0, 10, 0),
		AnchorPoint = Vector2.new(0, 0)
	}, {
		Create("UIListLayout", {
			SortOrder = "LayoutOrder",
			VerticalAlignment = "Center",
			Padding = UDim.new(0, 2)
		}),
		Create("UIPadding", {
			PaddingBottom = UDim.new(0, 5),
			PaddingTop = UDim.new(0, 5)
		}),
		TitleL,
		DescL,
	})
	
	local Label = {}
	function Label:SetTitle(NewTitle)
		if type(NewTitle) == "string" and NewTitle:gsub(" ", ""):len() > 0 then
			TitleL.Text = NewTitle
		end
	end
	function Label:SetDesc(NewDesc)
		if type(NewDesc) == "string" and NewDesc:gsub(" ", ""):len() > 0 then
			DescL.Visible = true
			DescL.Text = NewDesc
			LabelHolder.Position = UDim2.new(0, 10, 0)
			LabelHolder.AnchorPoint = Vector2.new(0, 0)
		else
			DescL.Visible = false
			DescL.Text = ""
			LabelHolder.Position = UDim2.new(0, 10, 0.5)
			LabelHolder.AnchorPoint = Vector2.new(0, 0.5)
		end
	end
	
	Label:SetTitle(Title)
	Label:SetDesc(Description)
	return Frame, Label
end

local function GetColor(Instance)
	if Instance:IsA("Frame") then
		return "BackgroundColor3"
	elseif Instance:IsA("ImageLabel") then
		return "ImageColor3"
	elseif Instance:IsA("TextLabel") then
		return "TextColor3"
	elseif Instance:IsA("ScrollingFrame") then
		return "ScrollBarImageColor3"
	elseif Instance:IsA("UIStroke") then
		return "Color"
	end
	return ""
end

function NutriexLibrary:GetIcon(index)
	if type(index) ~= "string" or index:find("rbxassetid://") or #index == 0 then
		return index
	end
	
	local firstMatch = nil
	index = string.lower(index):gsub("lucide", ""):gsub("-", "")
	
	if self.Icons[index] then
	  return self.Icons[index]
	end
	
	for Name, Icon in self.Icons do
		if Name == index then
			return Icon
		elseif not firstMatch and Name:find(index, 1, true) then
			firstMatch = Icon
		end
	end
	
	return firstMatch or index
end

function NutriexLibrary:SetTheme(NewTheme)
	if not VerifyTheme(NewTheme) then return end
	
	NutriexLibrary.Save.Theme = NewTheme
	SaveJson("Nutriex_Config.json", NutriexLibrary.Save)
	Theme = NutriexLibrary.Themes[NewTheme]
	
	Connection:FireConnection("ThemeChanged", NewTheme) 
	
	for _, Val in ipairs(NutriexLibrary.Instances) do
		if Val.Type == "Gradient" then
			Val.Instance.Color = Theme["Color Hub 1"]
		elseif Val.Type == "Frame" then
			Val.Instance.BackgroundColor3 = Theme["Color Hub 2"]
		elseif Val.Type == "Stroke" then
			Val.Instance[GetColor(Val.Instance)] = Theme["Color Stroke"]
		elseif Val.Type == "Theme" then
			Val.Instance[GetColor(Val.Instance)] = Theme["Color Theme"]
		elseif Val.Type == "Text" then
			Val.Instance[GetColor(Val.Instance)] = Theme["Color Text"]
		elseif Val.Type == "DarkText" then
			Val.Instance[GetColor(Val.Instance)] = Theme["Color Dark Text"]
		elseif Val.Type == "ScrollBar" then
			Val.Instance[GetColor(Val.Instance)] = Theme["Color Theme"]
		end
	end
end

function NutriexLibrary:SetScale(NewScale)
	NewScale = ViewportSize.Y / math.clamp(NewScale, 300, 2000)
	UIScale, ScreenGui.Scale.Scale = NewScale, NewScale
end
--// Code Logic \\--
function NutriexLibrary:MakeWindow(Configs)
    Configs = Configs or {}
    local WTitle = Configs[1] or Configs.Name or Configs.Title or "Nutriex Hub"
    local WMiniText = Configs[2] or Configs.SubTitle or ""
    
    Settings.ScriptFile = Configs[3] or Configs.SaveFolder or false
    
    local function LoadFile()
        local File = Settings.ScriptFile
        if type(File) ~= "string" or not readfile or not isfile then return end
        
        local success, exists = pcall(isfile, File)
        if success and exists then
            local readSuccess, content = pcall(readfile, File)
            if readSuccess and type(content) == "string" then
                local jsonSuccess, decoded = pcall(function() return HttpService:JSONDecode(content) end)
                if jsonSuccess and type(decoded) == "table" then
                    Flags = decoded
                end
            end
        end
    end
    LoadFile()
    
    local SaveData = NutriexLibrary.Save or {}
    local UISizeX = math.clamp((SaveData.UISize and SaveData.UISize[1]) or 500, 430, 1000)
    local UISizeY = math.clamp((SaveData.UISize and SaveData.UISize[2]) or 320, 200, 500)
    local TabSizeX = math.clamp(SaveData.TabSize or 150, 135, 250)

    local MainBgColor = Color3.fromRGB(255, 255, 255)
    if typeof(Theme["Color Hub 1"]) == "Color3" then
        MainBgColor = Theme["Color Hub 1"]
    end

    local MainFrame = InsertTheme(Create("ImageButton", ScreenGui, {
        Size = UDim2.fromOffset(UISizeX, UISizeY),
        Position = UDim2.new(0.5, -UISizeX / 2, 0.5, -UISizeY / 2),
        BackgroundTransparency = 0.05,
        BackgroundColor3 = MainBgColor,
        Name = "Hub",
        AutoButtonColor = false
    }), "Main")
    
    if typeof(Theme["Color Hub 1"]) == "ColorSequence" then
        Create("UIGradient", MainFrame, {
            Color = Theme["Color Hub 1"],
            Rotation = 45
        })
    else
        Make("Gradient", MainFrame, { Rotation = 45 })
    end

    local MainCorner = Make("Corner", MainFrame)
    if MainCorner:IsA("UICorner") then
        MainCorner.CornerRadius = UDim.new(0, 10)
    end

    Make("Stroke", MainFrame, {
        Color = Theme["Color Stroke"] or Color3.fromRGB(35, 35, 35),
        Transparency = 0.4
    })

    MakeDrag(MainFrame)
    
    local Components = Create("Folder", MainFrame, { Name = "Components" })
    local DropdownHolder = Create("Folder", ScreenGui, { Name = "Dropdown" })
    
    local TopBar = Create("Frame", Components, {
        Size = UDim2.new(1, 0, 0, 30),
        BackgroundTransparency = 1,
        Name = "Top Bar"
    })
    
    local Title = InsertTheme(Create("TextLabel", TopBar, {
        Position = UDim2.new(0, 15, 0.5, 0),
        AnchorPoint = Vector2.new(0, 0.5),
        AutomaticSize = Enum.AutomaticSize.XY,
        Text = WTitle,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextSize = 13,
        TextColor3 = Theme["Color Text"] or Color3.fromRGB(245, 245, 245),
        BackgroundTransparency = 1,
        Font = Enum.Font.Ubuntu,
        Name = "Title"
    }), "Text")
    
    local SubTitle = InsertTheme(Create("TextLabel", Title, {
        Size = UDim2.fromScale(0, 1),
        AutomaticSize = Enum.AutomaticSize.X,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(1, 6, 0.85, 0),
        Text = WMiniText,
        TextColor3 = Theme["Color Dark Text"] or Color3.fromRGB(130, 130, 130),
        BackgroundTransparency = 1,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Bottom,
        TextSize = 9,
        Font = Enum.Font.Ubuntu,
        Name = "SubTitle"
    }), "DarkText")
    
    local MainScroll = InsertTheme(Create("ScrollingFrame", Components, {
        Size = UDim2.new(0, TabSizeX, 1, -TopBar.Size.Y.Offset),
        Position = UDim2.new(0, 0, 1, 0),
        AnchorPoint = Vector2.new(0, 1),
        ScrollBarThickness = 2,
        BackgroundTransparency = 1,
        ScrollBarImageTransparency = 0.3,
        ScrollBarImageColor3 = Theme["Color Theme"] or Color3.fromRGB(255, 255, 255),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        BorderSizePixel = 0,
        Name = "Tab Scroll"
    }, {
        Create("UIPadding", {
            PaddingLeft = UDim.new(0, 10),
            PaddingRight = UDim.new(0, 10),
            PaddingTop = UDim.new(0, 8),
            PaddingBottom = UDim.new(0, 8)
        }),
        Create("UIListLayout", {
            Padding = UDim.new(0, 5),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }), "ScrollBar")
    
    local Containers = Create("Frame", Components, {
        Size = UDim2.new(1, -MainScroll.Size.X.Offset, 1, -TopBar.Size.Y.Offset),
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        Name = "Containers"
    })

    local ControlSize1 = MakeDrag(Create("ImageButton", MainFrame, {
        Size = UDim2.new(0, 35, 0, 35),
        Position = UDim2.fromOffset(UISizeX, UISizeY),
        Active = true,
        AnchorPoint = Vector2.new(0.8, 0.8),
        BackgroundTransparency = 1,
        Name = "Control Hub Size"
    }))
    
    local ControlSize2 = MakeDrag(Create("ImageButton", MainFrame, {
        Size = UDim2.new(0, 20, 1, -30),
        Position = UDim2.new(0, TabSizeX, 1, 0),
        AnchorPoint = Vector2.new(0.5, 1),
        Active = true,
        BackgroundTransparency = 1,
        Name = "Control Tab Size"
    }))
    
    local Minimized = false
    local SaveSize = MainFrame.Size
    
    local function UpdateLayout()
        if Minimized then return end
        
        local Pos1, Pos2 = ControlSize1.Position, ControlSize2.Position
        local NewWidth = math.clamp(Pos1.X.Offset, 430, 1000)
        local NewHeight = math.clamp(Pos1.Y.Offset, 200, 500)
        local NewTabWidth = math.clamp(Pos2.X.Offset, 135, 250)
        
        ControlSize1.Position = UDim2.fromOffset(NewWidth, NewHeight)
        ControlSize2.Position = UDim2.new(0, NewTabWidth, 1, 0)
        
        MainScroll.Size = UDim2.new(0, NewTabWidth, 1, -TopBar.Size.Y.Offset)
        Containers.Size = UDim2.new(1, -NewTabWidth, 1, -TopBar.Size.Y.Offset)
        MainFrame.Size = ControlSize1.Position
    end
    
    ControlSize1:GetPropertyChangedSignal("Position"):Connect(UpdateLayout)
    ControlSize2:GetPropertyChangedSignal("Position"):Connect(UpdateLayout)
    
    if type(ConnectSave) == "function" then
        ConnectSave(ControlSize1, function()
            if not Minimized and type(SaveJson) == "function" then
                NutriexLibrary.Save.UISize = {MainFrame.Size.X.Offset, MainFrame.Size.Y.Offset}
                SaveJson("Nutriex_Config.json", NutriexLibrary.Save)
            end
        end)
        
        ConnectSave(ControlSize2, function()
            if type(SaveJson) == "function" then
                NutriexLibrary.Save.TabSize = MainScroll.Size.X.Offset
                SaveJson("Nutriex_Config.json", NutriexLibrary.Save)
            end
        end)
    end
   
    local ButtonsFolder = Create("Folder", TopBar, { Name = "Buttons" })
    
    local CloseButton = Create("ImageButton", {
        Size = UDim2.new(0, 15, 0, 15),
        Position = UDim2.new(1, -12, 0.5, 0),
        AnchorPoint = Vector2.new(1, 0.5),
        BackgroundTransparency = 1,
        Image = "rbxassetid://10747384394",
        ImageTransparency = 0.3,
        ImageColor3 = Theme["Color Text"] or Color3.fromRGB(245, 245, 245),
        AutoButtonColor = false,
        Name = "Close"
    })
    
    local MinimizeButton = Create("ImageButton", {
        Size = UDim2.new(0, 15, 0, 15),
        Position = UDim2.new(1, -34, 0.5, 0),
        AnchorPoint = Vector2.new(1, 0.5),
        BackgroundTransparency = 1,
        Image = "rbxassetid://10734896206",
        ImageTransparency = 0.3,
        ImageColor3 = Theme["Color Text"] or Color3.fromRGB(245, 245, 245),
        AutoButtonColor = false,
        Name = "Minimize"
    })
    
    CloseButton.Parent = ButtonsFolder
    MinimizeButton.Parent = ButtonsFolder
    
    CloseButton.MouseEnter:Connect(function()
        CreateTween({CloseButton, "ImageTransparency", 0, 0.15})
        CreateTween({CloseButton, "ImageColor3", Color3.fromRGB(255, 75, 75), 0.15})
    end)
    CloseButton.MouseLeave:Connect(function()
        CreateTween({CloseButton, "ImageTransparency", 0.3, 0.15})
        CreateTween({CloseButton, "ImageColor3", Theme["Color Text"] or Color3.fromRGB(245, 245, 245), 0.15})
    end)

    MinimizeButton.MouseEnter:Connect(function()
        CreateTween({MinimizeButton, "ImageTransparency", 0, 0.15})
    end)
    MinimizeButton.MouseLeave:Connect(function()
        CreateTween({MinimizeButton, "ImageTransparency", 0.3, 0.15})
    end)
    
    local Window = {}
    local WaitClick = false
    
    function Window:CloseBtn()
        if typeof(Window.Dialog) == "function" then
           Window:Dialog({
			Title = "Close",
			Text = "You Want Close Nutriex Hub?",
			Options = {
				{"Confirm", function()
					ScreenGui:Destroy()
				end},
				{"Cancel"}
			  }
          })
        else
            ScreenGui:Destroy()
        end
    end
    
    function Window:MinimizeBtn()
        if WaitClick then return end
        WaitClick = true
        
        if Minimized then
            MinimizeButton.Image = "rbxassetid://10734896206"
            CreateTween({MainFrame, "Size", SaveSize, 0.22, true})
            ControlSize1.Visible = true
            ControlSize2.Visible = true
            Minimized = false
        else
            MinimizeButton.Image = "rbxassetid://10734924532"
            SaveSize = MainFrame.Size
            ControlSize1.Visible = false
            ControlSize2.Visible = false
            CreateTween({MainFrame, "Size", UDim2.fromOffset(MainFrame.Size.X.Offset, TopBar.Size.Y.Offset), 0.22, true})
            Minimized = true
        end
        
        WaitClick = false
    end
    
    function Window:Minimize()
        MainFrame.Visible = not MainFrame.Visible
    end
    
    CloseButton.Activated:Connect(function()
        Window:CloseBtn()
    end)
    
    MinimizeButton.Activated:Connect(function()
        Window:MinimizeBtn()
    end)
    
    function Window:AddMinimizeButton(MinConfigs)
        MinConfigs = MinConfigs or {}
        local Button = MakeDrag(Create("ImageButton", ScreenGui, {
            Size = UDim2.fromOffset(35, 35),
            Position = UDim2.fromScale(0.15, 0.15),
            BackgroundTransparency = 0.2,
            BackgroundColor3 = typeof(Theme["Color Hub 2"]) == "Color3" and Theme["Color Hub 2"] or Color3.fromRGB(20, 20, 20),
            AutoButtonColor = false,
            Name = "FloatingMinimizeBtn"
        }))
        
        local Stroke, Corner
        if MinConfigs.Corner then
            Corner = Make("Corner", Button)
            SetProps(Corner, MinConfigs.Corner)
        end
        if MinConfigs.Stroke then
            Stroke = Make("Stroke", Button)
            SetProps(Stroke, MinConfigs.Stroke)
        end
        
        if MinConfigs.Button then
            SetProps(Button, MinConfigs.Button)
        end
        
        Button.Activated:Connect(function()
            Window:Minimize()
        end)
        
        return {
            Stroke = Stroke,
            Corner = Corner,
            Button = Button
        }
    end

    function Window:Set(Val1, Val2)
        if type(Val1) == "string" then
            Title.Text = Val1
        end
        if type(Val2) == "string" then
            SubTitle.Text = Val2
        end
    end        
function Window:Dialog(Configs)
    if MainFrame:FindFirstChild("Dialog") then return end
    if Minimized then
        Window:MinimizeBtn()
    end
    
    local DTitle = Configs[1] or Configs.Title or "Dialog"
    local DText = Configs[2] or Configs.Text or "This is a Dialog"
    local DOptions = Configs[3] or Configs.Options or {}
    
    local Screen = Create("Frame", MainFrame, {
        BackgroundTransparency = 1,
        Active = true,
        BackgroundColor3 = Theme["Color Stroke"] or Color3.fromRGB(0, 0, 0),
        Size = UDim2.new(1, 0, 1, 0),
        Name = "Dialog",
        ZIndex = 50
    })
    
    if MainCorner then
        MainCorner:Clone().Parent = Screen
    end
    
    local Frame = Create("Frame", Screen, {
        Active = true,
        Size = UDim2.fromOffset(270, 165),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Theme["Color Hub 2"] or Color3.fromRGB(20, 20, 20),
        BorderSizePixel = 0,
        ZIndex = 51
    })
    Make("Gradient", Frame, {Rotation = 270})
    Make("Corner", Frame, UDim.new(0, 10))
    Make("Stroke", Frame)
    
    local DialogScale = Instance.new("UIScale")
    DialogScale.Scale = 0.85
    DialogScale.Parent = Frame
    
    InsertTheme(Create("TextLabel", Frame, {
        Font = Enum.Font.Ubuntu,
        Size = UDim2.new(1, -30, 0, 22),
        Text = DTitle,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = Theme["Color Text"] or Color3.fromRGB(255, 255, 255),
        TextSize = 15,
        Position = UDim2.fromOffset(15, 12),
        BackgroundTransparency = 1,
        ZIndex = 52
    }), "Text")
    
    InsertTheme(Create("TextLabel", Frame, {
        Font = Enum.Font.Ubuntu,
        Size = UDim2.new(1, -30, 0, 55),
        Text = DText,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        TextColor3 = Theme["Color Dark Text"] or Color3.fromRGB(180, 180, 180),
        TextSize = 12,
        Position = UDim2.fromOffset(15, 38),
        BackgroundTransparency = 1,
        TextWrapped = true,
        ZIndex = 52
    }), "DarkText")
    
    local ButtonsHolder = Create("Frame", Frame, {
        Size = UDim2.new(1, -24, 0, 34),
        Position = UDim2.new(0, 12, 1, -12),
        AnchorPoint = Vector2.new(0, 1),
        BackgroundTransparency = 1,
        ZIndex = 52
    })
    
    Create("UIListLayout", ButtonsHolder, {
        Padding = UDim.new(0, 8),
        VerticalAlignment = Enum.VerticalAlignment.Center,
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Center
    })
    
    CreateTween({Screen, "BackgroundTransparency", 0.4, 0.15})
    CreateTween({DialogScale, "Scale", 1, 0.15})
    
    local ButtonsList, Dialog = {}, {}
    
    function Dialog:Button(BtnConfigs)
        local Name = BtnConfigs[1] or BtnConfigs.Name or BtnConfigs.Title or "Confirm"
        local Callback = BtnConfigs[2] or BtnConfigs.Callback or function() end
        
        local Button = Create("TextButton", ButtonsHolder, {
            Text = Name,
            Font = Enum.Font.Ubuntu,
            TextSize = 12,
            TextColor3 = Theme["Color Text"] or Color3.fromRGB(255, 255, 255),
            BackgroundColor3 = Color3.fromRGB(15, 15, 15),
            AutoButtonColor = true,
            BorderSizePixel = 0,
            ZIndex = 53
        })
        
        Make("Corner", Button, UDim.new(0, 6))
        Make("Stroke", Button)
        
        table.insert(ButtonsList, Button)
        
        local TotalButtons = #ButtonsList
        for _, btn in ipairs(ButtonsList) do
            btn.Size = UDim2.new(1 / TotalButtons, -(((TotalButtons - 1) * 8) / TotalButtons), 1, 0)
        end
        
        Button.Activated:Connect(function()
            Dialog:Close()
            Callback()
        end)
    end
    
    function Dialog:Close()
        CreateTween({Screen, "BackgroundTransparency", 1, 0.12})
        CreateTween({DialogScale, "Scale", 0.85, 0.12, true})
        Screen:Destroy()
    end
    
    for _, btnData in ipairs(DOptions) do
        Dialog:Button(btnData)
    end
    
    return Dialog
end
	function Window:SelectTab(TabSelect)
		if type(TabSelect) == "number" then
			NutriexLibrary.Tabs[TabSelect].func:Enable()
		else
			for _,Tab in pairs(NutriexLibrary.Tabs) do
				if Tab.Cont == TabSelect.Cont then
					Tab.func:Enable()
				end
			end
		end
	end
local ContainerList = {}

function Window:MakeTab(paste, Configs)
	if type(paste) == "table" then Configs = paste end
	Configs = Configs or {}
	local TName = Configs[1] or Configs.Title or Configs.Name or "Tab!"
	local TIcon = Configs[2] or Configs.Icon or ""

	if type(NutriexLibrary) == "table" and type(NutriexLibrary.GetIcon) == "function" then
		TIcon = NutriexLibrary:GetIcon(TIcon)
	end

	if type(TIcon) ~= "string" or not TIcon:find("rbxassetid://") or TIcon:gsub("rbxassetid://", ""):len() < 6 then
		TIcon = false
	end

	local ThemeColor = Theme["Color Theme"] or Color3.fromRGB(88, 101, 242)
	local StrokeColor = Theme["Color Stroke"] or Color3.fromRGB(45, 48, 62)
	local TextColor = Theme["Color Text"] or Color3.fromRGB(245, 245, 245)
	local TabSurface = (typeof(Theme["Color Hub 2"]) == "Color3" and Theme["Color Hub 2"]) or Color3.fromRGB(28, 28, 34)

	local TabSelect = Make("Button", MainScroll, {
		Size = UDim2.new(1, 0, 0, 30),
		BackgroundColor3 = TabSurface,
		BackgroundTransparency = 1,
		AutoButtonColor = false
	})
	Make("Corner", TabSelect, UDim.new(0, 9))

	local TabStroke = Create("UIStroke", TabSelect, {
		Color = ThemeColor,
		Thickness = 1,
		Transparency = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	})

	local LabelTitle = InsertTheme(Create("TextLabel", TabSelect, {
		Size = UDim2.new(1, TIcon and -34 or -22, 1, 0),
		Position = UDim2.fromOffset(TIcon and 30 or 16, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.Ubuntu,
		Text = TName,
		TextColor3 = TextColor,
		TextSize = 11.5,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTransparency = (FirstTab and 0.45) or 0,
		TextTruncate = Enum.TextTruncate.AtEnd
	}), "Text")

	local LabelIcon = InsertTheme(Create("ImageLabel", TabSelect, {
		Position = UDim2.new(0, 9, 0.5, 0),
		Size = UDim2.new(0, 14, 0, 14),
		AnchorPoint = Vector2.new(0, 0.5),
		Image = TIcon or "",
		BackgroundTransparency = 1,
		ImageTransparency = (FirstTab and 0.45) or 0,
		ImageColor3 = TextColor,
		Visible = TIcon and true or false
	}), "Text")

	local Selected = InsertTheme(Create("Frame", TabSelect, {
		Size = FirstTab and UDim2.new(0, 3, 0, 0) or UDim2.new(0, 3, 0, 16),
		Position = UDim2.new(0, 3, 0.5, 0),
		AnchorPoint = Vector2.new(0, 0.5),
		BackgroundColor3 = ThemeColor,
		BackgroundTransparency = FirstTab and 1 or 0,
		BorderSizePixel = 0
	}), "Theme")
	Make("Corner", Selected, UDim.new(1, 0))

	local Container = InsertTheme(Create("ScrollingFrame", {
		Size = UDim2.new(1, 0, 1, 0),
		Position = UDim2.new(0, 0, 1, 0),
		AnchorPoint = Vector2.new(0, 1),
		ScrollBarThickness = 2,
		BackgroundTransparency = 1,
		ScrollBarImageTransparency = 0.25,
		ScrollBarImageColor3 = ThemeColor,
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		BorderSizePixel = 0,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		Name = ("Container_%s"):format(TName:gsub("[%s%W]+", "_"))
	}, {
		Create("UIPadding", {
			PaddingLeft = UDim.new(0, 10),
			PaddingRight = UDim.new(0, 10),
			PaddingTop = UDim.new(0, 10),
			PaddingBottom = UDim.new(0, 10)
		}),
		Create("UIListLayout", {
			Padding = UDim.new(0, 6),
			SortOrder = Enum.SortOrder.LayoutOrder
		})
	}), "ScrollBar")

	table.insert(ContainerList, Container)

	if not FirstTab then
		Container.Parent = Containers
	end

	local Tab = { Enabled = (FirstTab == false), Name = TName, Cont = Container }
	local SwitchToken = 0
	local LastSwitch = 0

	local function applyTabVisual(active, hover)
		if active then
			CreateTween({ TabSelect, "BackgroundColor3", TabSurface, 0.16 })
			CreateTween({ TabSelect, "BackgroundTransparency", 0.15, 0.16 })
			CreateTween({ TabStroke, "Color", ThemeColor, 0.16 })
			CreateTween({ TabStroke, "Transparency", 0.45, 0.16 })
			CreateTween({ LabelTitle, "TextColor3", TextColor, 0.14 })
			CreateTween({ LabelTitle, "TextTransparency", 0, 0.14 })
			if TIcon then
				CreateTween({ LabelIcon, "ImageColor3", TextColor, 0.14 })
				CreateTween({ LabelIcon, "ImageTransparency", 0, 0.14 })
			end
			CreateTween({ Selected, "Size", UDim2.new(0, 3, 0, 16), 0.2, false, Enum.EasingStyle.Back, Enum.EasingDirection.Out })
			CreateTween({ Selected, "BackgroundTransparency", 0, 0.14 })
		elseif hover then
			CreateTween({ TabSelect, "BackgroundColor3", StrokeColor, 0.14 })
			CreateTween({ TabSelect, "BackgroundTransparency", 0.55, 0.14 })
			CreateTween({ TabStroke, "Transparency", 1, 0.14 })
			CreateTween({ LabelTitle, "TextColor3", TextColor, 0.14 })
			CreateTween({ LabelTitle, "TextTransparency", 0.18, 0.14 })
			if TIcon then
				CreateTween({ LabelIcon, "ImageColor3", TextColor, 0.14 })
				CreateTween({ LabelIcon, "ImageTransparency", 0.18, 0.14 })
			end
			CreateTween({ Selected, "Size", UDim2.new(0, 3, 0, 8), 0.14 })
			CreateTween({ Selected, "BackgroundTransparency", 0.55, 0.14 })
		else
			CreateTween({ TabSelect, "BackgroundTransparency", 1, 0.14 })
			CreateTween({ TabStroke, "Transparency", 1, 0.14 })
			CreateTween({ LabelTitle, "TextColor3", TextColor, 0.14 })
			CreateTween({ LabelTitle, "TextTransparency", 0.45, 0.14 })
			if TIcon then
				CreateTween({ LabelIcon, "ImageColor3", TextColor, 0.14 })
				CreateTween({ LabelIcon, "ImageTransparency", 0.45, 0.14 })
			end
			CreateTween({ Selected, "Size", UDim2.new(0, 3, 0, 0), 0.14 })
			CreateTween({ Selected, "BackgroundTransparency", 1, 0.14 })
		end
	end

	TabSelect.MouseEnter:Connect(function()
		if not Tab.Enabled then
			applyTabVisual(false, true)
		end
	end)

	TabSelect.MouseLeave:Connect(function()
		if not Tab.Enabled then
			applyTabVisual(false, false)
		end
	end)

	local function Tabs()
		local now = os.clock()
		if now - LastSwitch < 0.08 then return end
		if Container.Parent == Containers and Tab.Enabled then return end
		LastSwitch = now

		SwitchToken += 1
		local currentToken = SwitchToken

		for _, Frame in ipairs(ContainerList) do
			if Frame:IsA("ScrollingFrame") and Frame ~= Container then
				Frame.Parent = nil
			end
		end

		if type(NutriexLibrary) == "table" and type(NutriexLibrary.Tabs) == "table" then
			for _, tabData in ipairs(NutriexLibrary.Tabs) do
				if tabData.Cont ~= Container and tabData.func and type(tabData.func.Disable) == "function" then
					tabData.func:Disable()
				end
			end
		end

		Tab.Enabled = true
		Container.Parent = Containers
		Container.CanvasPosition = Vector2.new(0, 0)
		Container.Position = UDim2.new(0, 0, 1, 12)
		Container.Size = UDim2.new(1, 0, 1, 0)

		applyTabVisual(true, false)
		CreateTween({ Container, "Position", UDim2.new(0, 0, 1, 0), 0.24, false, Enum.EasingStyle.Quint, Enum.EasingDirection.Out })

		task.delay(0.26, function()
			if currentToken == SwitchToken and Tab.Enabled then
				Container.Position = UDim2.new(0, 0, 1, 0)
			end
		end)
	end

	TabSelect.Activated:Connect(Tabs)

	if not FirstTab then
		applyTabVisual(true, false)
	end

	FirstTab = true
	if type(NutriexLibrary) == "table" and type(NutriexLibrary.Tabs) == "table" then
		table.insert(NutriexLibrary.Tabs, { TabInfo = { Name = TName, Icon = TIcon }, func = Tab, Cont = Container })
	end

	function Tab:Disable()
		self.Enabled = false
		SwitchToken += 1
		local currentToken = SwitchToken

		applyTabVisual(false, false)

		task.delay(0.16, function()
			if currentToken == SwitchToken and not self.Enabled and Container.Parent ~= Containers then
				Container.Parent = nil
			end
		end)
	end

	function Tab:Enable()
		Tabs()
	end

	function Tab:SetTitle(NewTitle)
		if type(NewTitle) == "string" then
			TName = NewTitle
			LabelTitle.Text = TName
			Container.Name = ("Container_%s"):format(TName:gsub("[%s%W]+", "_"))
		end
	end

	function Tab:Visible(Bool)
		if type(Funcs) == "table" then
			if type(Funcs.ToggleVisible) == "function" then
				Funcs:ToggleVisible(TabSelect, Bool)
			end
			if type(Funcs.ToggleParent) == "function" then
				Funcs:ToggleParent(Container, Bool, Containers)
			end
		else
			TabSelect.Visible = Bool
			if not Bool then Container.Parent = nil end
		end
	end

	function Tab:Destroy()
		SwitchToken += 1
		for i, c in ipairs(ContainerList) do
			if c == Container then
				table.remove(ContainerList, i)
				break
			end
		end
		TabSelect:Destroy()
		Container:Destroy()
	end

local GuiService = game:GetService("GuiService")

local function hyperStr(val)
	if type(GetStr) == "function" then
		return GetStr(val)
	end
	return tostring(val or "")
end

local function ensureHyperScale(inst, defaultScale)
	local scale = inst:FindFirstChildOfClass("UIScale")
	if not scale then
		scale = Instance.new("UIScale")
		scale.Scale = defaultScale or 1
		scale.Parent = inst
	end
	return scale
end

function Tab:AddSection(Configs)
	local SectionName = type(Configs) == "string" and Configs or Configs[1] or Configs.Name or Configs.Title or Configs.Section or "Section"

	local SectionFrame = Create("Frame", Container, {
		Size = UDim2.new(1, 0, 0, 28),
		BackgroundTransparency = 1,
		Name = "Option"
	})

	local Indicator = InsertTheme(Create("Frame", SectionFrame, {
		Size = UDim2.new(0, 3, 0, 12),
		Position = UDim2.new(0, 0, 0.5, 0),
		AnchorPoint = Vector2.new(0, 0.5),
		BackgroundColor3 = Theme["Color Theme"] or Color3.fromRGB(88, 101, 242),
		BorderSizePixel = 0
	}), "Theme")
	Make("Corner", Indicator, UDim.new(1, 0))

	local SectionLabel = InsertTheme(Create("TextLabel", SectionFrame, {
		Font = Enum.Font.Ubuntu,
		Text = SectionName,
		TextColor3 = Theme["Color Text"] or Color3.fromRGB(255, 255, 255),
		Size = UDim2.new(1, -20, 1, 0),
		Position = UDim2.new(0, 12, 0, 0),
		BackgroundTransparency = 1,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left
	}), "Text")

	local Section = {}

	if type(NutriexLibrary) == "table" and type(NutriexLibrary.Options) == "table" then
		table.insert(NutriexLibrary.Options, { type = "Section", Name = SectionName, func = Section })
	end

	function Section:Visible(Bool)
		if Bool == nil then
			SectionFrame.Visible = not SectionFrame.Visible
			return SectionFrame.Visible
		end
		SectionFrame.Visible = Bool
	end

	function Section:Destroy()
		SectionFrame:Destroy()
	end

	function Section:Set(New)
		if New then
			SectionName = hyperStr(New)
			SectionLabel.Text = SectionName
			CreateTween({ Indicator, "Size", UDim2.new(0, 5, 0, 18), 0.14, false, Enum.EasingStyle.Back, Enum.EasingDirection.Out })
			task.delay(0.16, function()
				if Indicator and Indicator.Parent then
					CreateTween({ Indicator, "Size", UDim2.new(0, 3, 0, 12), 0.22, false, Enum.EasingStyle.Quint, Enum.EasingDirection.Out })
				end
			end)
		end
	end

	function Section:Get()
		return SectionName
	end

	return Section
end

function Tab:AddParagraph(Configs)
	Configs = Configs or {}
	local PName = Configs[1] or Configs.Title or "Paragraph"
	local PDesc = Configs[2] or Configs.Text or ""

	local Frame, LabelFunc = ButtonFrame(Container, PName, PDesc, UDim2.new(1, -16))

	local Paragraph = {}
	function Paragraph:Visible(...) Funcs:ToggleVisible(Frame, ...) end
	function Paragraph:Destroy() Frame:Destroy() end
	function Paragraph:SetTitle(Val)
		LabelFunc:SetTitle(hyperStr(Val))
	end
	function Paragraph:SetDesc(Val)
		LabelFunc:SetDesc(hyperStr(Val))
	end
	function Paragraph:Set(Val1, Val2)
		if Val1 and Val2 then
			LabelFunc:SetTitle(hyperStr(Val1))
			LabelFunc:SetDesc(hyperStr(Val2))
		elseif Val1 then
			LabelFunc:SetDesc(hyperStr(Val1))
		end
	end
	return Paragraph
end

function Tab:AddButton(Configs)
	Configs = Configs or {}
	local BName = Configs[1] or Configs.Name or Configs.Title or "Button!"
	local BDescription = Configs.Desc or Configs.Description or ""
	local Callback = Funcs:GetCallback(Configs, 2)

	local FButton, LabelFunc = ButtonFrame(Container, BName, BDescription, UDim2.new(1, -16))

	local ButtonIcon = Create("ImageLabel", FButton, {
		Size = UDim2.new(0, 15, 0, 15),
		Position = UDim2.new(1, -12, 0.5, 0),
		AnchorPoint = Vector2.new(1, 0.5),
		BackgroundTransparency = 1,
		Image = "rbxassetid://10709791437",
		ImageTransparency = 0.25,
		ImageColor3 = Theme["Color Text"] or Color3.fromRGB(245, 245, 245)
	})

	FButton.MouseEnter:Connect(function()
		CreateTween({ ButtonIcon, "ImageTransparency", 0, 0.15 })
		CreateTween({ ButtonIcon, "Position", UDim2.new(1, -9, 0.5, 0), 0.16, false, Enum.EasingStyle.Quint, Enum.EasingDirection.Out })
	end)

	FButton.MouseLeave:Connect(function()
		CreateTween({ ButtonIcon, "ImageTransparency", 0.25, 0.15 })
		CreateTween({ ButtonIcon, "Position", UDim2.new(1, -12, 0.5, 0), 0.18, false, Enum.EasingStyle.Quint, Enum.EasingDirection.Out })
	end)

	FButton.Activated:Connect(function()
		Funcs:FireCallback(Callback)
	end)

	local Button = {}
	function Button:Visible(...) Funcs:ToggleVisible(FButton, ...) end
	function Button:Destroy() FButton:Destroy() end
	function Button:Callback(...) Funcs:InsertCallback(Callback, ...) end
	function Button:Set(Val1, Val2)
		if type(Val1) == "string" and type(Val2) == "string" then
			LabelFunc:SetTitle(Val1)
			LabelFunc:SetDesc(Val2)
		elseif type(Val1) == "string" then
			LabelFunc:SetTitle(Val1)
		elseif type(Val1) == "function" then
			Callback = Val1
		end
	end
	return Button
end

function Tab:AddToggle(Configs)
	Configs = Configs or {}
	local TName = Configs[1] or Configs.Name or Configs.Title or "Toggle"
	local TDesc = Configs.Desc or Configs.Description or ""
	local Callback = Funcs:GetCallback(Configs, 3)
	local Flag = Configs[4] or Configs.Flag or false
	local Default = Configs[2] or Configs.Default or false
	if CheckFlag(Flag) then Default = GetFlag(Flag) end

	local Button, LabelFunc = ButtonFrame(Container, TName, TDesc, UDim2.new(1, -44))

	local ToggleHolder = InsertTheme(Create("Frame", Button, {
		Size = UDim2.new(0, 40, 0, 20),
		Position = UDim2.new(1, -10, 0.5, 0),
		AnchorPoint = Vector2.new(1, 0.5),
		BackgroundColor3 = Theme["Color Stroke"] or Color3.fromRGB(35, 35, 35),
		BackgroundTransparency = 0.15
	}), "Stroke")
	Make("Corner", ToggleHolder, UDim.new(1, 0))

	local Slider = Create("Frame", ToggleHolder, {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, -6, 1, -6),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		AnchorPoint = Vector2.new(0.5, 0.5)
	})

	local ToggleKnob = InsertTheme(Create("Frame", Slider, {
		Size = UDim2.new(0, 14, 0, 14),
		Position = UDim2.new(0, 0, 0.5, 0),
		AnchorPoint = Vector2.new(0, 0.5),
		BackgroundColor3 = Theme["Color Theme"] or Color3.fromRGB(88, 101, 242)
	}), "Theme")
	Make("Corner", ToggleKnob, UDim.new(1, 0))

	local WaitClick = false
	local function SetToggle(Val)
		if WaitClick then return end
		WaitClick = true
		Default = Val == true
		SetFlag(Flag, Default)
		Funcs:FireCallback(Callback, Default)

		if Default then
			CreateTween({ ToggleHolder, "BackgroundColor3", Theme["Color Theme"] or Color3.fromRGB(88, 101, 242), 0.22, false, Enum.EasingStyle.Quint, Enum.EasingDirection.Out })
			CreateTween({ ToggleHolder, "BackgroundTransparency", 0.72, 0.22 })
			CreateTween({ ToggleKnob, "BackgroundColor3", Theme["Color Text"] or Color3.fromRGB(255, 255, 255), 0.2 })
			CreateTween({ ToggleKnob, "BackgroundTransparency", 0, 0.2 })
			CreateTween({ ToggleKnob, "Size", UDim2.new(0, 18, 0, 14), 0.12, false, Enum.EasingStyle.Quint, Enum.EasingDirection.Out })
			CreateTween({ ToggleKnob, "Position", UDim2.new(1, 0, 0.5, 0), 0.24, false, Enum.EasingStyle.Quint, Enum.EasingDirection.Out })
			CreateTween({ ToggleKnob, "AnchorPoint", Vector2.new(1, 0.5), 0.22 })
			task.delay(0.14, function()
				if ToggleKnob and ToggleKnob.Parent then
					CreateTween({ ToggleKnob, "Size", UDim2.new(0, 14, 0, 14), 0.16, false, Enum.EasingStyle.Back, Enum.EasingDirection.Out })
				end
			end)
		else
			CreateTween({ ToggleHolder, "BackgroundColor3", Theme["Color Stroke"] or Color3.fromRGB(35, 35, 35), 0.22, false, Enum.EasingStyle.Quint, Enum.EasingDirection.Out })
			CreateTween({ ToggleHolder, "BackgroundTransparency", 0.15, 0.22 })
			CreateTween({ ToggleKnob, "BackgroundColor3", Theme["Color Theme"] or Color3.fromRGB(88, 101, 242), 0.2 })
			CreateTween({ ToggleKnob, "BackgroundTransparency", 0.55, 0.2 })
			CreateTween({ ToggleKnob, "Size", UDim2.new(0, 18, 0, 14), 0.12, false, Enum.EasingStyle.Quint, Enum.EasingDirection.Out })
			CreateTween({ ToggleKnob, "Position", UDim2.new(0, 0, 0.5, 0), 0.24, false, Enum.EasingStyle.Quint, Enum.EasingDirection.Out })
			CreateTween({ ToggleKnob, "AnchorPoint", Vector2.new(0, 0.5), 0.22 })
			task.delay(0.14, function()
				if ToggleKnob and ToggleKnob.Parent then
					CreateTween({ ToggleKnob, "Size", UDim2.new(0, 14, 0, 14), 0.16, false, Enum.EasingStyle.Back, Enum.EasingDirection.Out })
				end
			end)
		end

		task.wait(0.18)
		WaitClick = false
	end

	task.spawn(SetToggle, Default)

	Button.Activated:Connect(function()
		SetToggle(not Default)
	end)

	local ToggleApi = {}
	function ToggleApi:Visible(...) Funcs:ToggleVisible(Button, ...) end
	function ToggleApi:Destroy() Button:Destroy() end
	function ToggleApi:Callback(...)
		local extra = { ... }
		if #extra > 0 then
			Funcs:InsertCallback(Callback, unpack(extra))
		end
	end
	function ToggleApi:Set(Val1, Val2)
		if type(Val1) == "string" and type(Val2) == "string" then
			LabelFunc:SetTitle(Val1)
			LabelFunc:SetDesc(Val2)
		elseif type(Val1) == "string" then
			LabelFunc:SetTitle(Val1, false, true)
		elseif type(Val1) == "boolean" then
			if WaitClick and Val2 then
				repeat task.wait() until not WaitClick
			end
			task.spawn(SetToggle, Val1)
		elseif type(Val1) == "function" then
			Callback = Val1
		end
	end
	return ToggleApi
end
function Tab:AddDropdown(Configs)
	Configs = Configs or {}
	local DName = Configs[1] or Configs.Name or Configs.Title or "Dropdown"
	local DDesc = Configs.Desc or Configs.Description or ""
	local DOptions = Configs[2] or Configs.Options or {}
	local OpDefault = Configs[3] or Configs.Default or {}
	local Flag = Configs[5] or Configs.Flag or false
	local DMultiSelect = Configs.MultiSelect or false
	local Callback = Funcs:GetCallback(Configs, 4)

	local Button, LabelFunc = ButtonFrame(Container, DName, DDesc, UDim2.new(1, -188))

	local ThemeColor = Theme["Color Theme"] or Color3.fromRGB(88, 101, 242)
	local StrokeColor = Theme["Color Stroke"] or Color3.fromRGB(45, 48, 62)
	local TextColor = Theme["Color Text"] or Color3.fromRGB(245, 245, 245)
	local SurfaceColor = Theme["Color Hub 2"] or Color3.fromRGB(24, 24, 30)

	local SelectedFrame = InsertTheme(Create("Frame", Button, {
		Size = UDim2.new(0, 154, 0, 24),
		Position = UDim2.new(1, -10, 0.5, 0),
		AnchorPoint = Vector2.new(1, 0.5),
		BackgroundColor3 = Theme["Color Background"] or Color3.fromRGB(28, 28, 35),
		BackgroundTransparency = 0.14,
		BorderSizePixel = 0
	}), "Background")
	Make("Corner", SelectedFrame, UDim.new(1, 0))

	local SelectedStroke = InsertTheme(Create("UIStroke", SelectedFrame, {
		Color = StrokeColor,
		Thickness = 1,
		Transparency = 0.35,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	}), "Stroke")

	local ActiveLabel = InsertTheme(Create("TextLabel", SelectedFrame, {
		Size = UDim2.new(1, -28, 1, 0),
		Position = UDim2.new(0, 10, 0, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.Ubuntu,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextColor3 = TextColor,
		Text = "..."
	}), "Text")

	local Arrow = Create("ImageLabel", SelectedFrame, {
		Size = UDim2.new(0, 14, 0, 14),
		Position = UDim2.new(1, -9, 0.5, 0),
		AnchorPoint = Vector2.new(1, 0.5),
		Image = "rbxassetid://10709791523",
		ImageColor3 = TextColor,
		ImageTransparency = 0.35,
		BackgroundTransparency = 1
	})

	local NoClickFrame = Create("TextButton", DropdownHolder, {
		Name = "AntiClick",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Visible = false,
		Text = "",
		ZIndex = 60
	})

	local DropFrame = InsertTheme(Create("Frame", NoClickFrame, {
		Size = UDim2.new(0, 158, 0, 0),
		BackgroundTransparency = 1,
		BackgroundColor3 = SurfaceColor,
		AnchorPoint = Vector2.new(0, 1),
		Name = "DropdownFrame",
		ClipsDescendants = true,
		Active = true,
		ZIndex = 61
	}), "Frame")
	Make("Corner", DropFrame, UDim.new(0, 12))
	Make("Gradient", DropFrame, { Rotation = 45 })

	local DropStroke = InsertTheme(Create("UIStroke", DropFrame, {
		Color = StrokeColor,
		Thickness = 1,
		Transparency = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	}), "Stroke")

	local DropScale = ensureHyperScale(DropFrame, 0.92)

	local ScrollFrame = InsertTheme(Create("ScrollingFrame", DropFrame, {
		ScrollBarImageColor3 = ThemeColor,
		Size = UDim2.new(1, 0, 1, 0),
		ScrollBarThickness = 2,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		CanvasSize = UDim2.new(),
		ScrollingDirection = Enum.ScrollingDirection.Y,
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		Active = true,
		ZIndex = 62
	}, {
		Create("UIPadding", {
			PaddingLeft = UDim.new(0, 6),
			PaddingRight = UDim.new(0, 6),
			PaddingTop = UDim.new(0, 6),
			PaddingBottom = UDim.new(0, 6)
		}),
		Create("UIListLayout", {
			Padding = UDim.new(0, 3)
		})
	}), "ScrollBar")

	local ScrollSize, WaitClick = 6, false
	local uiScaleFactor = (type(UIScale) == "number" and UIScale > 0) and UIScale or 1

	local function GetFrameSize()
		return UDim2.fromOffset(158, ScrollSize)
	end

	local function CalculatePos()
		local FramePos = SelectedFrame.AbsolutePosition
		local ScreenSize = ScreenGui.AbsoluteSize
		local ClampX = math.clamp((FramePos.X / uiScaleFactor), 0, math.max(0, (ScreenSize.X / uiScaleFactor) - DropFrame.Size.X.Offset))
		local ClampY = math.clamp((FramePos.Y / uiScaleFactor), 0, ScreenSize.Y / uiScaleFactor)

		local NewPos = UDim2.fromOffset(ClampX, ClampY)
		local AnchorPoint = FramePos.Y > ScreenSize.Y / 1.4 and 1 or ScrollSize > 80 and 0.5 or 0
		DropFrame.AnchorPoint = Vector2.new(0, AnchorPoint)
		CreateTween({ DropFrame, "Position", NewPos, 0.14, false, Enum.EasingStyle.Quint, Enum.EasingDirection.Out })
	end

	local function Disable()
		if not NoClickFrame.Visible or WaitClick then return end
		WaitClick = true
		CreateTween({ SelectedStroke, "Color", StrokeColor, 0.18 })
		CreateTween({ SelectedStroke, "Transparency", 0.35, 0.18 })
		CreateTween({ Arrow, "Rotation", 0, 0.2, false, Enum.EasingStyle.Quint, Enum.EasingDirection.Out })
		CreateTween({ Arrow, "ImageColor3", TextColor, 0.18 })
		CreateTween({ Arrow, "ImageTransparency", 0.35, 0.18 })
		CreateTween({ DropScale, "Scale", 0.92, 0.18, false, Enum.EasingStyle.Quad, Enum.EasingDirection.In })
		CreateTween({ DropFrame, "BackgroundTransparency", 1, 0.18 })
		if DropStroke then CreateTween({ DropStroke, "Transparency", 1, 0.18 }) end
		CreateTween({ DropFrame, "Size", UDim2.new(0, 158, 0, 0), 0.22, false, Enum.EasingStyle.Quint, Enum.EasingDirection.In })
		task.delay(0.23, function()
			NoClickFrame.Visible = false
			WaitClick = false
		end)
	end

	local function CalculateSize()
		local Count = 0
		for _, Frame in ipairs(ScrollFrame:GetChildren()) do
			if Frame:IsA("GuiObject") and Frame.Name == "Option" then
				Count += 1
			end
		end
		ScrollSize = (math.clamp(Count, 0, 10) * 26) + 12
		if NoClickFrame.Visible then
			CreateTween({ DropFrame, "Size", GetFrameSize(), 0.2, false, Enum.EasingStyle.Quint, Enum.EasingDirection.Out })
		end
	end

	local function Minimize()
		if WaitClick then return end
		WaitClick = true
		if NoClickFrame.Visible then
			WaitClick = false
			Disable()
		else
			CalculatePos()
			CalculateSize()
			NoClickFrame.Visible = true
			DropFrame.BackgroundTransparency = 1
			DropScale.Scale = 0.9
			if DropStroke then DropStroke.Transparency = 1 end

			CreateTween({ SelectedStroke, "Color", ThemeColor, 0.18 })
			CreateTween({ SelectedStroke, "Transparency", 0.1, 0.18 })
			Arrow.Image = "rbxassetid://10709790948"
			CreateTween({ Arrow, "Rotation", 180, 0.22, false, Enum.EasingStyle.Back, Enum.EasingDirection.Out })
			CreateTween({ Arrow, "ImageColor3", ThemeColor, 0.18 })
			CreateTween({ Arrow, "ImageTransparency", 0.05, 0.18 })
			CreateTween({ DropFrame, "BackgroundTransparency", 0.06, 0.2 })
			if DropStroke then CreateTween({ DropStroke, "Transparency", 0.3, 0.2 }) end
			CreateTween({ DropScale, "Scale", 1, 0.24, false, Enum.EasingStyle.Back, Enum.EasingDirection.Out })
			CreateTween({ DropFrame, "Size", GetFrameSize(), 0.26, false, Enum.EasingStyle.Quint, Enum.EasingDirection.Out })
			task.delay(0.27, function()
				WaitClick = false
			end)
		end
	end

	local AddNewOptions, GetOptions, AddOption, RemoveOption, Select, Selected do
		local Default = type(OpDefault) ~= "table" and { OpDefault } or OpDefault
		local MultiSelect = DMultiSelect
		local Options = {}
		Selected = MultiSelect and {} or (CheckFlag(Flag) and GetFlag(Flag) or Default[1])

		if MultiSelect then
			for index, Value in pairs(CheckFlag(Flag) and GetFlag(Flag) or Default) do
				if type(index) == "string" and (DOptions[index] or table.find(DOptions, index)) then
					Selected[index] = Value
				elseif DOptions[Value] then
					Selected[Value] = true
				end
			end
		end

		local function CallbackSelected()
			SetFlag(Flag, if MultiSelect then Selected else tostring(Selected or "..."))
			Funcs:FireCallback(Callback, Selected)
		end

		local function UpdateLabel()
			if MultiSelect then
				local list = {}
				for index, Value in pairs(Selected) do
					if Value then
						table.insert(list, index)
					end
				end
				ActiveLabel.Text = #list > 0 and table.concat(list, ", ") or "..."
			else
				ActiveLabel.Text = tostring(Selected or "...")
			end
		end

		local function UpdateSelected()
			if MultiSelect then
				for _, v in pairs(Options) do
					local nodes, Stats = v.nodes, v.Stats
					CreateTween({ nodes[1], "BackgroundColor3", Stats and ThemeColor or SurfaceColor, 0.2 })
					CreateTween({ nodes[1], "BackgroundTransparency", Stats and 0.84 or 1, 0.2 })
					CreateTween({ nodes[2], "BackgroundTransparency", Stats and 0 or 1, 0.22 })
					CreateTween({ nodes[2], "Size", Stats and UDim2.fromOffset(3, 14) or UDim2.fromOffset(3, 4), 0.24, false, Enum.EasingStyle.Back, Enum.EasingDirection.Out })
					CreateTween({ nodes[3], "TextTransparency", Stats and 0 or 0.42, 0.22 })
				end
			else
				for _, v in pairs(Options) do
					local Slt = v.Value == Selected
					local nodes = v.nodes
					CreateTween({ nodes[1], "BackgroundColor3", Slt and ThemeColor or SurfaceColor, 0.2 })
					CreateTween({ nodes[1], "BackgroundTransparency", Slt and 0.84 or 1, 0.2 })
					CreateTween({ nodes[2], "BackgroundTransparency", Slt and 0 or 1, 0.22 })
					CreateTween({ nodes[2], "Size", Slt and UDim2.fromOffset(3, 15) or UDim2.fromOffset(3, 4), 0.24, false, Enum.EasingStyle.Back, Enum.EasingDirection.Out })
					CreateTween({ nodes[3], "TextTransparency", Slt and 0 or 0.42, 0.22 })
				end
			end
			UpdateLabel()
		end

		Select = function(Option)
			if not Option then return end
			if MultiSelect then
				Option.Stats = not Option.Stats
				Option.LastCB = tick()
				Selected[Option.Name] = Option.Stats
				CallbackSelected()
			else
				Option.LastCB = tick()
				Selected = Option.Value
				CallbackSelected()
				Disable()
			end
			UpdateSelected()
		end

		AddOption = function(index, Value)
			local actualValue = Value ~= nil and Value or index
			local Name = tostring(type(index) == "string" and index or actualValue)

			if Options[Name] then return end
			Options[Name] = {
				index = index,
				Value = actualValue,
				Name = Name,
				Stats = false,
				LastCB = 0
			}

			if MultiSelect then
				local Stats = Selected[Name]
				Selected[Name] = Stats or false
				Options[Name].Stats = Stats
			end

			local OptionButton = Make("Button", ScrollFrame, {
				Name = "Option",
				Size = UDim2.new(1, 0, 0, 23),
				Position = UDim2.new(0, 0, 0.5, 0),
				AnchorPoint = Vector2.new(0, 0.5),
				BackgroundColor3 = SurfaceColor,
				BackgroundTransparency = 1,
				ZIndex = 63
			})
			Make("Corner", OptionButton, UDim.new(0, 7))

			local IsSelected = InsertTheme(Create("Frame", OptionButton, {
				Position = UDim2.new(0, 4, 0.5, 0),
				Size = UDim2.new(0, 3, 0, 4),
				BackgroundColor3 = ThemeColor,
				BackgroundTransparency = 1,
				AnchorPoint = Vector2.new(0, 0.5),
				ZIndex = 64
			}), "Theme")
			Make("Corner", IsSelected, UDim.new(1, 0))

			local OptionName = InsertTheme(Create("TextLabel", OptionButton, {
				Size = UDim2.new(1, -18, 1, 0),
				Position = UDim2.new(0, 13, 0, 0),
				Text = Name,
				TextColor3 = TextColor,
				Font = Enum.Font.Ubuntu,
				TextSize = 11,
				TextXAlignment = Enum.TextXAlignment.Left,
				BackgroundTransparency = 1,
				TextTransparency = 0.42,
				TextTruncate = Enum.TextTruncate.AtEnd,
				ZIndex = 64
			}), "Text")

			OptionButton.MouseEnter:Connect(function()
				local isCurrent = MultiSelect and Options[Name].Stats or (Options[Name].Value == Selected)
				if not isCurrent then
					CreateTween({ OptionButton, "BackgroundColor3", TextColor, 0.14 })
					CreateTween({ OptionButton, "BackgroundTransparency", 0.93, 0.14 })
				end
			end)
			OptionButton.MouseLeave:Connect(function()
				UpdateSelected()
			end)

			OptionButton.Activated:Connect(function()
				Select(Options[Name])
			end)

			Options[Name].nodes = { OptionButton, IsSelected, OptionName }
		end

		RemoveOption = function(index, Value)
			local Name = tostring(type(index) == "string" and index or Value)
			local entry = Options[Name]
			if entry then
				if MultiSelect then
					Selected[Name] = nil
				elseif Selected == entry.Value then
					Selected = nil
				end
				if entry.nodes and entry.nodes[1] then
					entry.nodes[1]:Destroy()
				end
				table.clear(entry)
				Options[Name] = nil
			end
		end

		GetOptions = function()
			return Options
		end

		AddNewOptions = function(List, Clear)
			if Clear then
				for k, v in pairs(Options) do
					RemoveOption(k, v.Value)
				end
			end
			for k, v in pairs(List or {}) do
				AddOption(k, v)
			end
			CallbackSelected()
			UpdateSelected()
			CalculateSize()
		end

		for k, v in pairs(DOptions or {}) do
			AddOption(k, v)
		end
		CallbackSelected()
		UpdateSelected()
	end

	Button.MouseEnter:Connect(function()
		if not NoClickFrame.Visible then
			CreateTween({ SelectedStroke, "Transparency", 0.15, 0.16 })
		end
	end)
	Button.MouseLeave:Connect(function()
		if not NoClickFrame.Visible then
			CreateTween({ SelectedStroke, "Transparency", 0.35, 0.18 })
		end
	end)

	Button.Activated:Connect(Minimize)
	NoClickFrame.MouseButton1Down:Connect(Disable)
	NoClickFrame.MouseButton1Click:Connect(Disable)
	MainFrame:GetPropertyChangedSignal("Visible"):Connect(Disable)
	SelectedFrame:GetPropertyChangedSignal("AbsolutePosition"):Connect(CalculatePos)

	ScrollFrame.ChildAdded:Connect(CalculateSize)
	ScrollFrame.ChildRemoved:Connect(CalculateSize)
	CalculatePos()
	CalculateSize()

	local Dropdown = {}
	function Dropdown:Visible(...) Funcs:ToggleVisible(Button, ...) end
	function Dropdown:Destroy()
		NoClickFrame:Destroy()
		Button:Destroy()
	end
	function Dropdown:Callback(...)
		local extra = { ... }
		if #extra > 0 then
			Funcs:InsertCallback(Callback, unpack(extra))(Selected)
		end
	end

	function Dropdown:Add(...)
		local NewOptions = { ... }
		if type(NewOptions[1]) == "table" then
			for k, v in pairs(NewOptions[1]) do
				AddOption(k, v)
			end
		else
			for _, Name in ipairs(NewOptions) do
				AddOption(Name)
			end
		end
		CalculateSize()
		UpdateSelected()
	end

	function Dropdown:Remove(Option)
		for index, Value in pairs(GetOptions()) do
			if (type(Option) == "number" and index == Option) or Value.Name == Option then
				RemoveOption(index, Value.Value)
			end
		end
		CalculateSize()
		UpdateSelected()
	end

	function Dropdown:Select(Option)
		if type(Option) == "string" then
			for _, Val in pairs(Options) do
				if Val.Name == Option then
					Select(Val)
				end
			end
		elseif type(Option) == "number" then
			local i = 0
			for _, Val in pairs(Options) do
				i += 1
				if i == Option then
					Select(Val)
				end
			end
		end
	end

	function Dropdown:Set(Val1, Clear)
		if type(Val1) == "table" then
			AddNewOptions(Val1, not Clear)
		elseif type(Val1) == "function" then
			Callback = Val1
		end
	end

	return Dropdown
end
function Tab:AddSlider(Configs)
	Configs = Configs or {}
	local SName = Configs[1] or Configs.Name or Configs.Title or "Slider!"
	local SDesc = Configs.Desc or Configs.Description or ""
	local RawMin = Configs[2] or Configs.MinValue or Configs.Min or 10
	local RawMax = Configs[3] or Configs.MaxValue or Configs.Max or 100
	local Increase = Configs[4] or Configs.Increase or 1
	if type(Increase) ~= "number" or Increase <= 0 then
		Increase = 1
	end

	local Callback = Funcs:GetCallback(Configs, 6)
	local Flag = Configs[7] or Configs.Flag or false
	local Default = Configs[5] or Configs.Default or RawMin

	if CheckFlag(Flag) then
		local flagged = GetFlag(Flag)
		if type(flagged) == "number" then
			Default = flagged
		end
	end

	local MinVal, MaxVal = RawMin, RawMax

	local Button, LabelFunc = ButtonFrame(Container, SName, SDesc, UDim2.new(1, -180))

	local SliderHolder = Create("TextButton", Button, {
		Size = UDim2.new(0.45, 0, 1, 0),
		Position = UDim2.new(1, -10, 0, 0),
		AnchorPoint = Vector2.new(1, 0),
		AutoButtonColor = false,
		Text = "",
		BackgroundTransparency = 1
	})

	local SliderBar = InsertTheme(Create("Frame", SliderHolder, {
		BackgroundColor3 = Theme["Color Stroke"] or Color3.fromRGB(35, 35, 35),
		Size = UDim2.new(1, -45, 0, 6),
		Position = UDim2.new(0, 0, 0.5, 0),
		AnchorPoint = Vector2.new(0, 0.5),
		BorderSizePixel = 0
	}), "Stroke")
	Make("Corner", SliderBar, UDim.new(1, 0))

	local Indicator = InsertTheme(Create("Frame", SliderBar, {
		BackgroundColor3 = Theme["Color Theme"] or Color3.fromRGB(88, 101, 242),
		Size = UDim2.fromScale(0.3, 1),
		BorderSizePixel = 0
	}), "Theme")
	Make("Corner", Indicator, UDim.new(1, 0))

	local SliderIcon = Create("Frame", SliderBar, {
		Size = UDim2.new(0, 14, 0, 14),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		Position = UDim2.fromScale(0.3, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BorderSizePixel = 0,
		ZIndex = 2
	})
	Make("Corner", SliderIcon, UDim.new(1, 0))

	local KnobStroke = Create("UIStroke", SliderIcon, {
		Color = Theme["Color Theme"] or Color3.fromRGB(88, 101, 242),
		Transparency = 0.72,
		Thickness = 2,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	})

	local LabelVal = InsertTheme(Create("TextLabel", SliderHolder, {
		Size = UDim2.new(0, 38, 0, 20),
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0),
		BackgroundTransparency = 1,
		TextColor3 = Theme["Color Text"] or Color3.fromRGB(245, 245, 245),
		Font = Enum.Font.FredokaOne,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Right
	}), "Text")

	local CurrentValue = Default
	local isDragging = false
	local activeInput = nil

	local function roundStep(val)
		local stepped = math.floor((val / Increase) + 0.5) * Increase
		stepped = math.clamp(stepped, MinVal, MaxVal)
		return math.floor(stepped * 100 + 0.5) / 100
	end

	local function UpdateLabel(NewValue)
		local Number = roundStep(NewValue)
		CurrentValue = Number
		LabelVal.Text = tostring(Number)
		Funcs:FireCallback(Callback, CurrentValue)
	end

	local function ControlPos(inputPos)
		local inset = GuiService:GetGuiInset()
		local rawX = (inputPos and inputPos.X) or (UserInputService:GetMouseLocation().X - inset.X)
		local barLeft = SliderBar.AbsolutePosition.X
		local barWidth = math.max(SliderBar.AbsoluteSize.X, 1)
		local ScaledPos = math.clamp((rawX - barLeft) / barWidth, 0, 1)
		SliderIcon.Position = UDim2.new(ScaledPos, 0, 0.5, 0)
	end

	local function UpdateValues()
		local SliderPos = math.clamp(SliderIcon.Position.X.Scale, 0, 1)
		Indicator.Size = UDim2.new(SliderPos, 0, 1, 0)
		local rawInterpolated = MinVal + (SliderPos * (MaxVal - MinVal))
		UpdateLabel(rawInterpolated)
	end

	SliderHolder.MouseEnter:Connect(function()
		if not isDragging then
			CreateTween({ SliderIcon, "Size", UDim2.new(0, 16, 0, 16), 0.16, false, Enum.EasingStyle.Back, Enum.EasingDirection.Out })
			CreateTween({ KnobStroke, "Transparency", 0.35, 0.16 })
		end
	end)

	SliderHolder.MouseLeave:Connect(function()
		if not isDragging then
			CreateTween({ SliderIcon, "Size", UDim2.new(0, 14, 0, 14), 0.16, false, Enum.EasingStyle.Quint, Enum.EasingDirection.Out })
			CreateTween({ KnobStroke, "Transparency", 0.72, 0.16 })
		end
	end)

	SliderHolder.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			isDragging = true
			activeInput = input
			CreateTween({ SliderBar, "Size", UDim2.new(1, -45, 0, 8), 0.14, false, Enum.EasingStyle.Quint, Enum.EasingDirection.Out })
			CreateTween({ SliderIcon, "Size", UDim2.new(0, 18, 0, 18), 0.14, false, Enum.EasingStyle.Back, Enum.EasingDirection.Out })
			CreateTween({ KnobStroke, "Transparency", 0.15, 0.14 })
			Container.ScrollingEnabled = false
			ControlPos(input.Position)
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if isDragging and input == activeInput and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			ControlPos(input.Position)
		end
	end)

	UserInputService.InputEnded:Connect(function(input)
		if isDragging and input == activeInput then
			isDragging = false
			activeInput = nil
			CreateTween({ SliderBar, "Size", UDim2.new(1, -45, 0, 6), 0.18, false, Enum.EasingStyle.Quint, Enum.EasingDirection.Out })
			CreateTween({ SliderIcon, "Size", UDim2.new(0, 14, 0, 14), 0.18, false, Enum.EasingStyle.Quint, Enum.EasingDirection.Out })
			CreateTween({ KnobStroke, "Transparency", 0.72, 0.18 })
			Container.ScrollingEnabled = true
			SetFlag(Flag, CurrentValue)
		end
	end)

	local function SetSlider(NewValue)
		if type(NewValue) ~= "number" or isDragging then return end
		local clamped = roundStep(NewValue)
		local span = math.max(MaxVal - MinVal, 1e-6)
		local SliderPos = math.clamp((clamped - MinVal) / span, 0, 1)

		SetFlag(Flag, clamped)
		CreateTween({ SliderIcon, "Position", UDim2.fromScale(SliderPos, 0.5), 0.24, false, Enum.EasingStyle.Quint, Enum.EasingDirection.Out })
	end

	SliderIcon:GetPropertyChangedSignal("Position"):Connect(UpdateValues)
	task.spawn(function()
		SetSlider(Default)
		UpdateValues()
	end)

	local Slider = {}
	function Slider:Set(NewVal1, NewVal2)
		if NewVal1 and NewVal2 then
			LabelFunc:SetTitle(NewVal1)
			LabelFunc:SetDesc(NewVal2)
		elseif type(NewVal1) == "string" then
			LabelFunc:SetTitle(NewVal1)
		elseif type(NewVal1) == "function" then
			Callback = NewVal1
		elseif type(NewVal1) == "number" then
			SetSlider(NewVal1)
		end
	end
	function Slider:Callback(...)
		local extra = { ... }
		if #extra > 0 then
			Funcs:InsertCallback(Callback, unpack(extra))(tonumber(CurrentValue))
		end
	end
	function Slider:Visible(...) Funcs:ToggleVisible(Button, ...) end
	function Slider:Destroy() Button:Destroy() end
	return Slider
end
function Tab:AddTextBox(Configs)
	Configs = Configs or {}
	local TName = Configs[1] or Configs.Name or Configs.Title or "Text Box"
	local TDesc = Configs.Desc or Configs.Description or ""
	local TDefault = Configs[2] or Configs.Default or ""
	local TPlaceholderText = Configs[5] or Configs.PlaceholderText or "Input..."
	local TClearText = Configs[3] or Configs.ClearText or false
	local Callback = Funcs:GetCallback(Configs, 4)

	if type(TDefault) ~= "string" then
		TDefault = tostring(TDefault)
	end
	if TDefault:gsub(" ", ""):len() < 1 then
		TDefault = ""
	end

	local Button, LabelFunc = ButtonFrame(Container, TName, TDesc, UDim2.new(1, -184))

	local ThemeColor = Theme["Color Theme"] or Color3.fromRGB(88, 101, 242)
	local TextColor = Theme["Color Text"] or Color3.fromRGB(245, 245, 245)
	local StrokeColor = Theme["Color Stroke"] or Color3.fromRGB(55, 55, 65)

	local SelectedFrame = InsertTheme(Create("Frame", Button, {
		Size = UDim2.new(0, 156, 0, 24),
		Position = UDim2.new(1, -10, 0.5, 0),
		AnchorPoint = Vector2.new(1, 0.5),
		BackgroundColor3 = Theme["Color Background"] or Color3.fromRGB(26, 26, 32),
		BackgroundTransparency = 0.14,
		BorderSizePixel = 0
	}), "Background")
	Make("Corner", SelectedFrame, UDim.new(1, 0))

	local FocusGlow = Create("Frame", SelectedFrame, {
		Name = "FocusGlow",
		Size = UDim2.new(1, 6, 1, 6),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = ThemeColor,
		BackgroundTransparency = 1,
		ZIndex = 0
	})
	Make("Corner", FocusGlow, UDim.new(1, 0))

	local BoxStroke = InsertTheme(Create("UIStroke", SelectedFrame, {
		Color = StrokeColor,
		Thickness = 1.1,
		Transparency = 0.35,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	}), "Stroke")

	local Pencil = Create("ImageLabel", SelectedFrame, {
		Size = UDim2.new(0, 12, 0, 12),
		Position = UDim2.new(0, 9, 0.5, 0),
		AnchorPoint = Vector2.new(0, 0.5),
		Image = "rbxassetid://15637081879",
		BackgroundTransparency = 1,
		ImageColor3 = TextColor,
		ImageTransparency = 0.45,
		ZIndex = 2
	})

	local TextBoxInput = InsertTheme(Create("TextBox", SelectedFrame, {
		Size = UDim2.new(1, -44, 1, 0),
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 26, 0.5, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.Ubuntu,
		TextSize = 11.5,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = TextColor,
		PlaceholderColor3 = Theme["Color Dark Text"] or Color3.fromRGB(135, 135, 150),
		ClearTextOnFocus = TClearText,
		PlaceholderText = TPlaceholderText,
		Text = TDefault,
		ClipsDescendants = true,
		ZIndex = 2
	}), "Text")

	local ClearBtn = Create("ImageButton", SelectedFrame, {
		Size = UDim2.new(0, 13, 0, 13),
		Position = UDim2.new(1, -8, 0.5, 0),
		AnchorPoint = Vector2.new(1, 0.5),
		BackgroundTransparency = 1,
		Image = "rbxassetid://10747384394",
		ImageColor3 = TextColor,
		ImageTransparency = 0.55,
		Visible = TDefault ~= "",
		AutoButtonColor = false,
		ZIndex = 3
	})

	local TextBox = { OnChanging = false }
	local isFocused = false

	local function SyncClearVisibility()
		ClearBtn.Visible = TextBoxInput.Text ~= ""
	end

	local function FireInput()
		local Text = TextBoxInput.Text
		if TextBox.OnChanging then
			Text = TextBox.OnChanging(Text) or Text
			if TextBoxInput.Text ~= Text then
				TextBoxInput.Text = Text
			end
		end
		SyncClearVisibility()
		Funcs:FireCallback(Callback, Text)
	end

	Button.MouseEnter:Connect(function()
		if not isFocused then
			CreateTween({ BoxStroke, "Transparency", 0.12, 0.16 })
		end
	end)

	Button.MouseLeave:Connect(function()
		if not isFocused then
			CreateTween({ BoxStroke, "Transparency", 0.35, 0.18 })
		end
	end)

	ClearBtn.Activated:Connect(function()
		TextBoxInput.Text = ""
		SyncClearVisibility()
		FireInput()
	end)

	TextBoxInput:GetPropertyChangedSignal("Text"):Connect(function()
		SyncClearVisibility()
		if TextBox.OnChanging then
			local updated = TextBox.OnChanging(TextBoxInput.Text)
			if type(updated) == "string" and updated ~= TextBoxInput.Text then
				TextBoxInput.Text = updated
			end
		end
	end)

	-- HyperOS Focus Pill + Halo
	TextBoxInput.Focused:Connect(function()
		isFocused = true
		CreateTween({ SelectedFrame, "BackgroundTransparency", 0.04, 0.2, false, Enum.EasingStyle.Quint, Enum.EasingDirection.Out })
		CreateTween({ FocusGlow, "BackgroundTransparency", 0.88, 0.22, false, Enum.EasingStyle.Quint, Enum.EasingDirection.Out })
		CreateTween({ Pencil, "ImageTransparency", 0, 0.18 })
		CreateTween({ Pencil, "ImageColor3", ThemeColor, 0.18 })
		CreateTween({ BoxStroke, "Color", ThemeColor, 0.2 })
		CreateTween({ BoxStroke, "Thickness", 1.4, 0.2 })
		CreateTween({ BoxStroke, "Transparency", 0.05, 0.2 })
	end)

	TextBoxInput.FocusLost:Connect(function()
		isFocused = false
		CreateTween({ SelectedFrame, "BackgroundTransparency", 0.14, 0.22, false, Enum.EasingStyle.Quint, Enum.EasingDirection.Out })
		CreateTween({ FocusGlow, "BackgroundTransparency", 1, 0.22, false, Enum.EasingStyle.Quint, Enum.EasingDirection.Out })
		CreateTween({ Pencil, "ImageTransparency", 0.45, 0.2 })
		CreateTween({ Pencil, "ImageColor3", TextColor, 0.2 })
		CreateTween({ BoxStroke, "Color", StrokeColor, 0.2 })
		CreateTween({ BoxStroke, "Thickness", 1.1, 0.2 })
		CreateTween({ BoxStroke, "Transparency", 0.35, 0.2 })
		FireInput()
	end)

	if TDefault ~= "" then
		task.spawn(FireInput)
	end

	function TextBox:Visible(...) Funcs:ToggleVisible(Button, ...) end
	function TextBox:Destroy() Button:Destroy() end
	function TextBox:Callback(...) Funcs:InsertCallback(Callback, ...) end

	function TextBox:Set(Val1, Val2)
		if type(Val1) == "string" and type(Val2) == "string" then
			LabelFunc:SetTitle(Val1)
			LabelFunc:SetDesc(Val2)
		elseif type(Val1) == "string" then
			TextBoxInput.Text = Val1
			SyncClearVisibility()
			FireInput()
		elseif type(Val1) == "function" then
			Callback = Val1
		end
	end

	return TextBox
end
function Tab:AddColorPicker(Configs)
	Configs = Configs or {}
	local TitleText = Configs[1] or Configs.Title or Configs.Name or "Color Picker"
	local DefaultColor = Configs.Default or Configs.Color or Configs[2] or Color3.fromRGB(88, 101, 242)
	if typeof(DefaultColor) ~= "Color3" then
		DefaultColor = Color3.fromRGB(88, 101, 242)
	end

	local Flag = Configs.Flag
	if Flag and type(Flags) == "table" and typeof(Flags[Flag]) == "table" then
		local f = Flags[Flag]
		if f.R and f.G and f.B then
			DefaultColor = Color3.new(f.R, f.G, f.B)
		end
	elseif Flag and type(Flags) == "table" and typeof(Flags[Flag]) == "Color3" then
		DefaultColor = Flags[Flag]
	end

	local Callback = Configs.Callback or (type(Configs[2]) == "function" and Configs[2]) or (type(Configs[3]) == "function" and Configs[3]) or function() end

	local h, s, v = Color3.toHSV(DefaultColor)
	local CurrentColor = DefaultColor
	local Expanded = false
	local LastFire = 0

	local CardSurface = (typeof(Theme["Color Hub 2"]) == "Color3" and Theme["Color Hub 2"]) or Color3.fromRGB(28, 28, 34)
	local TextColor = Theme["Color Text"] or Color3.fromRGB(245, 245, 245)
	local StrokeColor = Theme["Color Stroke"] or Color3.fromRGB(48, 52, 66)

	local Holder = Create("Frame", Container, {
		Size = UDim2.new(1, 0, 0, 38),
		BackgroundColor3 = CardSurface,
		BackgroundTransparency = 0.25,
		BorderSizePixel = 0,
		ClipsDescendants = true
	})
	Make("Corner", Holder, UDim.new(0, 8))
	local HolderStroke = Make("Stroke", Holder, { Color = StrokeColor, Transparency = 0.65 })

	local HeaderBtn = Create("TextButton", Holder, {
		Size = UDim2.new(1, 0, 0, 38),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false
	})

	local Label = Create("TextLabel", HeaderBtn, {
		Position = UDim2.fromOffset(12, 0),
		Size = UDim2.new(1, -76, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.Ubuntu,
		Text = TitleText,
		TextColor3 = TextColor,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd
	})

	local Preview = Create("Frame", HeaderBtn, {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -12, 0.5, 0),
		Size = UDim2.fromOffset(42, 20),
		BackgroundColor3 = CurrentColor,
		BorderSizePixel = 0
	})
	Make("Corner", Preview, UDim.new(1, 0))
	Make("Stroke", Preview, { Color = TextColor, Transparency = 0.75 })

	local PickerPanel = Create("Frame", Holder, {
		Position = UDim2.fromOffset(10, 42),
		Size = UDim2.new(1, -20, 0, 118),
		BackgroundTransparency = 1,
		Visible = false
	})

	local SVBox = Create("ImageButton", PickerPanel, {
		Size = UDim2.new(1, -26, 0, 92),
		BackgroundColor3 = Color3.fromHSV(h, 1, 1),
		AutoButtonColor = false,
		BorderSizePixel = 0
	})
	Make("Corner", SVBox, UDim.new(0, 6))

	local SatOverlay = Create("Frame", SVBox, {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0
	})
	Make("Corner", SatOverlay, UDim.new(0, 6))
	Create("UIGradient", SatOverlay, {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(1, 1)
		})
	})

	local ValOverlay = Create("Frame", SVBox, {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(0, 0, 0),
		BorderSizePixel = 0
	})
	Make("Corner", ValOverlay, UDim.new(0, 6))
	Create("UIGradient", ValOverlay, {
		Rotation = 90,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(1, 0)
		})
	})

	local SVCursor = Create("Frame", SVBox, {
		Size = UDim2.fromOffset(10, 10),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(s, 1 - v),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0
	})
	Make("Corner", SVCursor, UDim.new(1, 0))
	Make("Stroke", SVCursor, { Color = Color3.new(0, 0, 0), Thickness = 1.5 })

	local HueBar = Create("ImageButton", PickerPanel, {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, 0, 0, 0),
		Size = UDim2.fromOffset(16, 92),
		AutoButtonColor = false,
		BorderSizePixel = 0
	})
	Make("Corner", HueBar, UDim.new(0, 6))
	Create("UIGradient", HueBar, {
		Rotation = 90,
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, Color3.fromHSV(0, 1, 1)),
			ColorSequenceKeypoint.new(0.17, Color3.fromHSV(0.17, 1, 1)),
			ColorSequenceKeypoint.new(0.33, Color3.fromHSV(0.33, 1, 1)),
			ColorSequenceKeypoint.new(0.50, Color3.fromHSV(0.50, 1, 1)),
			ColorSequenceKeypoint.new(0.67, Color3.fromHSV(0.67, 1, 1)),
			ColorSequenceKeypoint.new(0.83, Color3.fromHSV(0.83, 1, 1)),
			ColorSequenceKeypoint.new(1.00, Color3.fromHSV(1, 1, 1))
		})
	})

	local HueCursor = Create("Frame", HueBar, {
		Size = UDim2.new(1, 4, 0, 4),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, h, 0),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0
	})
	Make("Corner", HueCursor, UDim.new(1, 0))
	Make("Stroke", HueCursor, { Color = Color3.new(0, 0, 0), Thickness = 1 })

	local HexBox = Create("TextBox", PickerPanel, {
		Position = UDim2.fromOffset(0, 98),
		Size = UDim2.new(1, -66, 0, 20),
		BackgroundColor3 = Color3.fromRGB(18, 18, 22),
		Font = Enum.Font.Code,
		Text = "#" .. CurrentColor:ToHex():upper(),
		TextColor3 = TextColor,
		TextSize = 11,
		ClearTextOnFocus = false
	})
	Make("Corner", HexBox, UDim.new(0, 5))

	local ResetBtn = Create("TextButton", PickerPanel, {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, 0, 0, 98),
		Size = UDim2.fromOffset(60, 20),
		BackgroundColor3 = Color3.fromRGB(42, 44, 54),
		Font = Enum.Font.Ubuntu,
		Text = "Reset",
		TextColor3 = TextColor,
		TextSize = 11,
		AutoButtonColor = false
	})
	Make("Corner", ResetBtn, UDim.new(0, 5))

	local function applyColor(newColor, fireCb)
		CurrentColor = newColor
		h, s, v = Color3.toHSV(newColor)
		Preview.BackgroundColor3 = newColor
		SVBox.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
		SVCursor.Position = UDim2.fromScale(math.clamp(s, 0, 1), math.clamp(1 - v, 0, 1))
		HueCursor.Position = UDim2.new(0.5, 0, math.clamp(h, 0, 1), 0)
		HexBox.Text = "#" .. newColor:ToHex():upper()

		if Flag and type(Flags) == "table" then
			Flags[Flag] = { R = newColor.R, G = newColor.G, B = newColor.B }
		end

		if fireCb then
			local now = os.clock()
			if now - LastFire >= 0.03 then
				LastFire = now
				task.spawn(Callback, newColor)
			end
		end
	end

	local function bindDrag(box, onUpdate)
		local active = false
		local moveConn, endConn

		local function updateFromInput(input)
			local absPos = box.AbsolutePosition
			local absSize = box.AbsoluteSize
			if absSize.X <= 0 or absSize.Y <= 0 then return end
			local rx = math.clamp((input.Position.X - absPos.X) / absSize.X, 0, 1)
			local ry = math.clamp((input.Position.Y - absPos.Y) / absSize.Y, 0, 1)
			onUpdate(rx, ry)
		end

		box.InputBegan:Connect(function(input)
			if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
				return
			end
			active = true
			updateFromInput(input)

			moveConn = UserInputService.InputChanged:Connect(function(moveInput)
				if not active then return end
				if moveInput.UserInputType == Enum.UserInputType.MouseMovement or moveInput.UserInputType == Enum.UserInputType.Touch then
					updateFromInput(moveInput)
				end
			end)

			endConn = UserInputService.InputEnded:Connect(function(endInput)
				if endInput.UserInputType == Enum.UserInputType.MouseButton1 or endInput.UserInputType == Enum.UserInputType.Touch then
					active = false
					if moveConn then moveConn:Disconnect() moveConn = nil end
					if endConn then endConn:Disconnect() endConn = nil end
					task.spawn(Callback, CurrentColor)
				end
			end)
		end)
	end

	bindDrag(SVBox, function(rx, ry)
		s = rx
		v = 1 - ry
		applyColor(Color3.fromHSV(h, s, v), true)
	end)

	bindDrag(HueBar, function(_, ry)
		h = ry
		applyColor(Color3.fromHSV(h, s, v), true)
	end)

	HexBox.FocusLost:Connect(function()
		local clean = HexBox.Text:gsub("#", ""):gsub("%s+", "")
		if #clean == 6 then
			local ok, parsed = pcall(Color3.fromHex, clean)
			if ok and typeof(parsed) == "Color3" then
				applyColor(parsed, true)
				task.spawn(Callback, parsed)
				return
			end
		end
		HexBox.Text = "#" .. CurrentColor:ToHex():upper()
	end)

	ResetBtn.Activated:Connect(function()
		applyColor(DefaultColor, true)
		task.spawn(Callback, DefaultColor)
	end)

	HeaderBtn.Activated:Connect(function()
		Expanded = not Expanded
		if Expanded then
			PickerPanel.Visible = true
			CreateTween({ Holder, "Size", UDim2.new(1, 0, 0, 168), 0.2 })
			CreateTween({ HolderStroke, "Transparency", 0.25, 0.2 })
		else
			CreateTween({ Holder, "Size", UDim2.new(1, 0, 0, 38), 0.2 })
			CreateTween({ HolderStroke, "Transparency", 0.65, 0.2 })
			task.delay(0.2, function()
				if not Expanded then PickerPanel.Visible = false end
			end)
		end
	end)

	applyColor(CurrentColor, false)

	local Picker = {}
	function Picker:Set(color)
		if typeof(color) == "Color3" then
			applyColor(color, true)
		end
	end
	function Picker:Get()
		return CurrentColor
	end
	function Picker:Destroy()
		Holder:Destroy()
	end
	return Picker
end

function Tab:AddDiscordInvite(Configs)
	Configs = Configs or {}
	local Title = Configs[1] or Configs.Name or Configs.Title or "Discord Server"
	local Desc = Configs.Desc or Configs.Description or "Join our community for updates and support!"
	local Logo = Configs[2] or Configs.Logo or "rbxassetid://10723041280"
	local Invite = Configs[3] or Configs.Invite or "https://discord.gg/"

	local TweenService = game:GetService("TweenService")
	local TweenFast = TweenInfo.new(0.20, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
	local TweenSpring = TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

	local ThemeColor = Theme["Color Theme"] or Color3.fromRGB(88, 101, 242)
	local StrokeColor = Theme["Color Stroke"] or Color3.fromRGB(45, 48, 62)
	local TextColor = Theme["Color Text"] or Color3.fromRGB(245, 245, 245)
	local DarkTextColor = Theme["Color Dark Text"] or Color3.fromRGB(165, 165, 180)

	local InviteHolder = Create("Frame", Container, {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Name = "DiscordInviteOption",
		BackgroundTransparency = 1
	})

	local FrameHolder = InsertTheme(Create("Frame", InviteHolder, {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = Theme["Color Hub 2"] or Color3.fromRGB(24, 24, 30),
		BackgroundTransparency = 0.08,
		ClipsDescendants = false
	}), "Frame")

	Make("Corner", FrameHolder, UDim.new(0, 12))
	Make("Gradient", FrameHolder, { Rotation = 35 })

	local Stroke = InsertTheme(Create("UIStroke", FrameHolder, {
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Color = StrokeColor,
		Transparency = 0.35,
		Thickness = 1
	}), "Stroke")

	Create("ImageLabel", FrameHolder, {
		Name = "Shadow",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.55),
		Size = UDim2.new(1, 14, 1, 14),
		BackgroundTransparency = 1,
		Image = "rbxassetid://6015897843",
		ImageColor3 = Color3.fromRGB(0, 0, 0),
		ImageTransparency = 0.68,
		ScaleType = Enum.ScaleType.Slice,
		SliceCenter = Rect.new(49, 49, 499, 499),
		ZIndex = 0
	})

	Create("UIPadding", FrameHolder, {
		PaddingTop = UDim.new(0, 10),
		PaddingBottom = UDim.new(0, 10),
		PaddingLeft = UDim.new(0, 10),
		PaddingRight = UDim.new(0, 10)
	})

	local ContentStack = Create("Frame", FrameHolder, {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		ZIndex = 2
	})

	Create("UIListLayout", ContentStack, {
		Padding = UDim.new(0, 10),
		SortOrder = Enum.SortOrder.LayoutOrder
	})

	local HeaderFrame = Create("Frame", ContentStack, {
		Size = UDim2.new(1, 0, 0, 38),
		BackgroundTransparency = 1,
		LayoutOrder = 1,
		ZIndex = 2
	})

	local ImageLabel = Create("ImageLabel", HeaderFrame, {
		Size = UDim2.fromOffset(38, 38),
		Position = UDim2.fromOffset(0, 0),
		Image = Logo ~= "" and Logo or "rbxassetid://10723041280",
		BackgroundTransparency = 1,
		ZIndex = 2
	})
	Make("Corner", ImageLabel, UDim.new(0, 11))
	local LogoStroke = InsertTheme(Create("UIStroke", ImageLabel, {
		Color = StrokeColor,
		Transparency = 0.45,
		Thickness = 1
	}), "Stroke")

	local ShortInvite = tostring(Invite):gsub("^https?://", "")
	local InviteTag = Create("TextLabel", HeaderFrame, {
		Size = UDim2.new(0, 0, 0, 18),
		AutomaticSize = Enum.AutomaticSize.X,
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, 0, 0, 0),
		TextColor3 = ThemeColor,
		BackgroundColor3 = ThemeColor,
		BackgroundTransparency = 0.86,
		Font = Enum.Font.Ubuntu,
		TextSize = 9.5,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Text = "  " .. ShortInvite .. "  ",
		ZIndex = 2
	})
	Make("Corner", InviteTag, UDim.new(1, 0))
	Create("UISizeConstraint", InviteTag, { MaxSize = Vector2.new(150, 18) })

	local LTitle = InsertTheme(Create("TextLabel", HeaderFrame, {
		Size = UDim2.new(1, -198, 0, 18),
		Position = UDim2.fromOffset(46, 0),
		Font = Enum.Font.Ubuntu,
		TextColor3 = TextColor,
		TextXAlignment = Enum.TextXAlignment.Left,
		BackgroundTransparency = 1,
		TextSize = 12.5,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Text = Title,
		ZIndex = 2
	}), "Text")

	local LDesc = InsertTheme(Create("TextLabel", HeaderFrame, {
		Size = UDim2.new(1, -46, 0, 16),
		Position = UDim2.fromOffset(46, 20),
		Font = Enum.Font.Ubuntu,
		TextColor3 = DarkTextColor,
		TextXAlignment = Enum.TextXAlignment.Left,
		BackgroundTransparency = 1,
		TextSize = 10,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Text = Desc,
		ZIndex = 2
	}), "DarkText")

	local JoinButton = Create("TextButton", ContentStack, {
		Size = UDim2.new(1, 0, 0, 30),
		Text = "Join Discord Server",
		Font = Enum.Font.Ubuntu,
		TextSize = 11.5,
		TextColor3 = Color3.fromRGB(255, 255, 255),
		BackgroundColor3 = Color3.fromRGB(88, 101, 242),
		AutoButtonColor = false,
		LayoutOrder = 2,
		ZIndex = 2
	})
	Make("Corner", JoinButton, UDim.new(0, 9))
	local JoinScale = ensureHyperScale(JoinButton, 1)

	local ButtonStroke = Create("UIStroke", JoinButton, {
		Color = Color3.fromRGB(255, 255, 255),
		Transparency = 0.85,
		Thickness = 1
	})

	FrameHolder.MouseEnter:Connect(function()
		TweenService:Create(Stroke, TweenFast, { Transparency = 0.12, Color = ThemeColor }):Play()
		TweenService:Create(LogoStroke, TweenFast, { Transparency = 0.2 }):Play()
	end)

	FrameHolder.MouseLeave:Connect(function()
		TweenService:Create(Stroke, TweenFast, { Transparency = 0.35, Color = StrokeColor }):Play()
		TweenService:Create(LogoStroke, TweenFast, { Transparency = 0.45 }):Play()
	end)

	JoinButton.MouseEnter:Connect(function()
		if not JoinButton:GetAttribute("Copied") then
			TweenService:Create(JoinButton, TweenFast, { BackgroundColor3 = Color3.fromRGB(71, 82, 196) }):Play()
		end
		TweenService:Create(ButtonStroke, TweenFast, { Transparency = 0.65 }):Play()
	end)

	JoinButton.MouseLeave:Connect(function()
		TweenService:Create(JoinScale, TweenFast, { Scale = 1 }):Play()
		TweenService:Create(ButtonStroke, TweenFast, { Transparency = 0.85 }):Play()
		if not JoinButton:GetAttribute("Copied") then
			TweenService:Create(JoinButton, TweenFast, { BackgroundColor3 = Color3.fromRGB(88, 101, 242) }):Play()
		end
	end)

	JoinButton.MouseButton1Down:Connect(function()
		TweenService:Create(JoinScale, TweenFast, { Scale = 0.975 }):Play()
	end)

	local ClickDelay = false
	JoinButton.Activated:Connect(function()
		if setclipboard then
			setclipboard(Invite)
		end

		TweenService:Create(JoinScale, TweenSpring, { Scale = 1.02 }):Play()
		task.delay(0.14, function()
			if JoinScale and JoinScale.Parent then
				TweenService:Create(JoinScale, TweenFast, { Scale = 1 }):Play()
			end
		end)

		if ClickDelay then return end
		ClickDelay = true
		JoinButton:SetAttribute("Copied", true)

		TweenService:Create(JoinButton, TweenFast, {
			BackgroundColor3 = Color3.fromRGB(43, 165, 90)
		}):Play()
		JoinButton.Text = "Link Copied to Clipboard!"

		task.wait(2.5)

		JoinButton:SetAttribute("Copied", false)
		TweenService:Create(JoinButton, TweenFast, {
			BackgroundColor3 = Color3.fromRGB(88, 101, 242)
		}):Play()
		JoinButton.Text = "Join Discord Server"
		ClickDelay = false
	end)

	local DiscordInvite = {}
	function DiscordInvite:Destroy() InviteHolder:Destroy() end
	function DiscordInvite:Visible(...) Funcs:ToggleVisible(InviteHolder, ...) end
	return DiscordInvite
end
		return Tab
	end
	
	CloseButton.Activated:Connect(Window.CloseBtn)
	MinimizeButton.Activated:Connect(Window.MinimizeBtn)
	return Window
end
return NutriexLibrary
