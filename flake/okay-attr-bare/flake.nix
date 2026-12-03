{
  outputs = { self }: {
    packages.aarch64-linux.x = "another system";
    x = "bare";
  };
}
