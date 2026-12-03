{
  inputs.b.url = "git+file://@work@/b?ref=nope";
  outputs = { self, b }: { result = 1; };
}
