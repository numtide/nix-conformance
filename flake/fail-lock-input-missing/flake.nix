{
  inputs.b.url = "git+file://@work@/nope";
  outputs = { self, b }: { result = 1; };
}
