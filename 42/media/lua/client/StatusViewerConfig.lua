StatusViewerConfig = {}

--------------------------------------------------
-- Mod Information
--------------------------------------------------

StatusViewerConfig.Version = "0.2.1"

--------------------------------------------------
-- Window
--------------------------------------------------

StatusViewerConfig.Window = {
    Width = 220,
    Height = 250,

    DefaultX = 200,
    DefaultY = 200,

    BackgroundAlpha = 0.70,

    Border = {
        R = 1,
        G = 1,
        B = 1,
        A = 0.30
    }
}

--------------------------------------------------
-- Layout
--------------------------------------------------

StatusViewerConfig.Layout = {

    TitleHeight = 28,

    HeaderY = 35,

    LineHeight = 18,

    FooterHeight = 30,

    Padding = 10,

    MarginLeft = 10
}
--------------------------------------------------
-- Color Themes
--------------------------------------------------

StatusViewerConfig.Theme = "Default"

StatusViewerConfig.Themes = {

    Default = {
        BarBackground = {
            R = 0.3,
            G = 0.3,
            B = 0.3,
            A = 0.35,
        },

        BarFill = {
            R = 0.8,
            G = 0.8,
            B = 0.8,
            A = 0.8,
        },
    },

    Green = {
        BarBackground = {
            R = 0.15,
            G = 0.25,
            B = 0.15,
            A = 0.35,
        },

        BarFill = {
            R = 0.3,
            G = 0.8,
            B = 0.3,
            A = 0.8,
        },
    },

    Red = {
        BarBackground = {
            R = 0.25,
            G = 0.15,
            B = 0.15,
            A = 0.35,
        },

        BarFill = {
            R = 0.8,
            G = 0.3,
            B = 0.3,
            A = 0.8,
        },
    },

}