{
  inputs.b = { url = "file://@work@/b.txt"; flake = false; };
  inputs.c = { url = "file+file://@work@/b.txt"; flake = false; };
  outputs = { self, b, c }: { result = builtins.readFile b; };
}
