{
  outputs = { self }: {
    result = {
      inherit (self) lastModified lastModifiedDate;
      names = builtins.attrNames self;
      untracked = builtins.pathExists (self + "/untracked");
    };
  };
}
