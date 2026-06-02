(lang dune 3.20)

(name crosspoint_cli)

(generate_opam_files true)

(source
 (github JustinKnueppel/crosspoint_cli))

(authors "Justin Knueppel <justinknueppel@gmail.com>")

(maintainers "Justin Knueppel <justinknueppel@gmail.com>")

(license MIT)

(documentation https://github.com/JustinKnueppel/crosspoint_cli/blob/master/README.md)

(package
 (name crosspoint_cli)
 (synopsis "CLI to interact with a Crosspoint e-reader")
 (description "CLI that can perform basic operations with an e-reader using the Crosspoint firmware")
 (depends ocaml yojson piaf)
 (tags
  ("crosspoint" "e-reader")))
