{
  inputs.b.url = "git+file://@work@/b";
  inputs.b.inputs.c.follows = "d";
  inputs.d.url = "git+file://@work@/d";
  outputs = { self, b, d }: { result = b.v; };
}
