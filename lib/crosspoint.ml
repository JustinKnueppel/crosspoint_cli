type server_mode = STA | AP

let server_mode_of_string = function "AP" -> AP | _ -> STA
let string_of_server_mode = function STA -> "STA" | AP -> "AP"

let pp_server_mode = function
  | STA -> "Station Mode"
  | AP -> "Access Point Mode"

type status_response = {
  version : string;
  ip : string;
  mode : server_mode;
  rssi : int;
  free_heap : int;
  uptime : int;
}

let status_response_of_json json =
  let open Yojson.Safe.Util in
  {
    version = json |> member "version" |> to_string;
    ip = json |> member "ip" |> to_string;
    mode =
      (match json |> member "mode" |> to_string with "AP" -> AP | _ -> STA);
    rssi = json |> member "rssi" |> to_int;
    free_heap = json |> member "freeHeap" |> to_int;
    uptime = json |> member "uptime" |> to_int;
  }

let string_of_status_response res =
  let { version; ip; mode; rssi; free_heap; uptime } = res in
  Printf.sprintf
    "Version: %s\n\
     IP: %s\n\
     Mode: %s\n\
     RSSI: %d dBm\n\
     Free heap: %d bytes\n\
     Uptime: %d seconds"
    version ip (pp_server_mode mode) rssi free_heap uptime

type file = { name : string; size : int; is_directory : bool; is_epub : bool }
type list_params = { path : string option }
type list_response = file list
type upload_query_params = { path : string option }

type upload_response_error =
  | ErrCreateFile of string
  | ErrWrite of string
  | ErrFlush of string
  | ErrAborted of string
  | ErrUnknown of string

type upload_response = (unit, upload_response_error) result
type mkdir_params = { name : string; path : string option }

type mkdir_response_error =
  | ErrMissingName of string
  | ErrFolderNameEmpty of string
  | ErrFolderExists of string
  | ErrFailedToCreateFolder of string

type mkdir_response = (unit, mkdir_response_error) result
type delete_params = Path of string | Paths of string list

type delete_response_error =
  | ErrMissingArg of string
  | ErrBothPathsProvided of string
  | ErrInvalidPathsFormat of string
  | ErrEmptyPaths of string
  | ErrFailedToDelete of string

type delete_response = (unit, delete_response_error) result
type config = { host : string }
type request_env = { env : Eio_unix.Stdenv.base; switch : Eio.Switch.t }

open Piaf

let get_status cfg { env; switch } =
  let open Result.Syntax in
  let* response =
    Client.Oneshot.get ~sw:switch env (Uri.of_string (cfg.host ^ "/api/status"))
  in
  if Status.is_successful response.status then
    let* body_str = Body.to_string response.body in
    match Yojson.Safe.from_string body_str with
    | json -> Ok (status_response_of_json json)
    | exception Yojson.Json_error msg -> Error (`Msg ("JSON Parse error" ^ msg))
  else
    let message = Status.to_string response.status in
    Error (`Msg ("HTTP Error: " ^ message))
