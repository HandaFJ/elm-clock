module Main exposing (main)

import Browser
import Html exposing (Html, div, text)
import Html.Attributes exposing (style)
import Task
import Time


-- MAIN


main : Program () Model Msg
main =
    Browser.element
        { init = init
        , view = view
        , update = update
        , subscriptions = subscriptions
        }


-- MODEL


type alias Model =
    { zone : Time.Zone
    , zoneName : Time.ZoneName
    , time : Time.Posix
    }


init : () -> ( Model, Cmd Msg )
init _ =
    ( { zone = Time.utc
      , zoneName = Time.Name "UTC"
      , time = Time.millisToPosix 0
      }
    , Cmd.batch
        [ Task.perform AdjustTimeZone Time.here
        , Task.perform AdjustZoneName Time.getZoneName
        , Task.perform Tick Time.now
        ]
    )


-- UPDATE


type Msg
    = Tick Time.Posix
    | AdjustTimeZone Time.Zone
    | AdjustZoneName Time.ZoneName


update : Msg -> Model -> ( Model, Cmd Msg )
update msg model =
    case msg of
        Tick newTime ->
            ( { model | time = newTime }, Cmd.none )

        AdjustTimeZone newZone ->
            ( { model | zone = newZone }, Cmd.none )

        AdjustZoneName newName ->
            ( { model | zoneName = newName }, Cmd.none )


-- SUBSCRIPTIONS


subscriptions : Model -> Sub Msg
subscriptions _ =
    Time.every 1000 Tick


-- VIEW


view : Model -> Html Msg
view model =
    let
        hour =
            Time.toHour model.zone model.time
                |> String.fromInt
                |> String.padLeft 2 '0'

        minute =
            Time.toMinute model.zone model.time
                |> String.fromInt
                |> String.padLeft 2 '0'

        second =
            Time.toSecond model.zone model.time
                |> String.fromInt
                |> String.padLeft 2 '0'

        zoneText =
            formatZoneName model.zoneName
    in
    div
        [ style "display" "flex"
        , style "flex-direction" "column"
        , style "justify-content" "center"
        , style "align-items" "center"
        , style "height" "100vh"
        , style "margin" "0"
        , style "background-color" "#0f172a"
        , style "color" "#f8fafc"
        , style "font-family" "monospace"
        ]
        [ div
            [ style "font-size" "clamp(3rem, 12vw, 8rem)"
            , style "font-weight" "bold"
            , style "letter-spacing" "0.05em"
            , style "line-height" "1.1"
            ]
            [ text (hour ++ ":" ++ minute ++ ":" ++ second) ]
        , div
            [ style "margin-top" "16px"
            , style "font-size" "clamp(1rem, 2.5vw, 1.5rem)"
            , style "color" "#94a3b8"
            , style "letter-spacing" "0.1em"
            ]
            [ text zoneText ]
        ]


formatZoneName : Time.ZoneName -> String
formatZoneName zoneName =
    case zoneName of
        Time.Name name ->
            name

        Time.Offset minutes ->
            let
                sign =
                    if minutes >= 0 then
                        "+"

                    else
                        "-"

                absMinutes =
                    abs minutes

                hoursPart =
                    String.fromInt (absMinutes // 60)

                minsPart =
                    modBy 60 absMinutes
            in
            if minsPart == 0 then
                "UTC" ++ sign ++ hoursPart

            else
                "UTC" ++ sign ++ hoursPart ++ ":" ++ (String.fromInt minsPart |> String.padLeft 2 '0')