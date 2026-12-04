{
  inputs.b.url = "path:./b";
  inputs.c.url = "path:./c";
  inputs.d.follows = "c";
  outputs = { self, b, c, d }: { result = d.v; };
}
