{
  inputs.b.url = "path:./b";
  outputs = { self, ... }@inputs: { result = builtins.attrNames inputs; };
}
