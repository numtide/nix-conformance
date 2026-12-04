{
  description = "the attributes of self";
  outputs = { self }: {
    result = {
      type = self._type;
      names = builtins.attrNames self;
      sourceInfo = builtins.attrNames self.sourceInfo;
      inputs = builtins.attrNames self.inputs;
      sameOutputs = self.outputs.x == self.x;
      sameOutPath = self.outPath == self.sourceInfo.outPath;
      stringOfSelf = "${self}" == self.outPath;
      readsItself = builtins.pathExists (self + "/flake.nix");
    };
    x = 1;
  };
}
