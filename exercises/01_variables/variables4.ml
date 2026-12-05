(* TODO: Replace ??? with the value of the local let ... in expression *)

let () =
  let result =
    let x = 5 in
    let y = 3 in
    x + y
  in
  assert (result = ???);
  print_endline "Scoping understood!"
