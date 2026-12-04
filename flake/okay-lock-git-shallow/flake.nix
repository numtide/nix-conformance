{
  inputs.b.url = "git+file://@work@/b?ref=main&shallow=1";
  outputs = { self, b }: { result = b.v; };
}
