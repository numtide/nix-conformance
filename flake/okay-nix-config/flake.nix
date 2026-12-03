{
  description = "nixConfig is no output and changes no answer";
  nixConfig = { extra-substituters = [ "https://example.org" ]; bash-prompt = "x"; sandbox = true; cores = 1; };
  outputs = { self }: { result = self ? nixConfig; };
}
