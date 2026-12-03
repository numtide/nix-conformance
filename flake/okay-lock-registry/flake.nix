{
  inputs.c.url = "flake:c";
  outputs = { self, b, c }: { result = [ b.v c.v ]; };
}
