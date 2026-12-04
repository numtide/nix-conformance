{
  inputs.b = { type = "git"; url = "file://@work@/b"; dir = ""; };
  outputs = { self, b }: { result = b.v; };
}
