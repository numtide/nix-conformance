{
  inputs.b.url = "path:./b";
  outputs = inputs: { result = inputs.b.v; };
}
