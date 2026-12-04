{
  inputs.b = { url = "file://@work@/b.txt"; flake = false; };
  outputs = { self, b }: { result = builtins.readFile b; };
}
