let () =
  Eio_main.run (fun env ->
      Eio.Switch.run (fun sw ->
          let cfg : Crosspoint_cli.Crosspoint.config =
            { host = "http://10.35.0.132" }
          in
          match
            Crosspoint_cli.Crosspoint.get_status cfg { env; switch = sw }
          with
          | Ok status ->
              status |> Crosspoint_cli.Crosspoint.string_of_status_response
              |> print_endline
          | Error _ -> print_endline "failed"))
