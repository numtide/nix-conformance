{
  inputs.b.url = "git+file://@work@/b?dir=sub";
  outputs = { self, b }: { result = b.v; };
}
