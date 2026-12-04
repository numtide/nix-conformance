{
  inputs.b.url = "git+file://@work@/b";
  outputs = { self, b }: { result = 1; };
}
