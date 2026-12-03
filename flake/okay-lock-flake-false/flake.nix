{
  inputs.b = { url = "git+file://@work@/b"; flake = false; };
  outputs = { self, b }: { result = builtins.readFile (b + "/file"); };
}
