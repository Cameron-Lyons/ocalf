(lang dune 3.0)

(name ocalf)

(generate_opam_files true)

(source
 (github Cameron-Lyons/ocalf))

(authors "Cameron Lyons")

(maintainers "Cameron Lyons")

(license MIT)

(documentation https://github.com/Cameron-Lyons/ocalf)

(package
 (name ocalf)
 (synopsis "An OCaml training course")
 (description "A rustlings-style interactive learning course for OCaml")
 (depends
  (ocaml (>= 4.14))
  dune
  toml
  (cmdliner (>= 1.1.0))
  (fileutils (>= 0.6.0))))
