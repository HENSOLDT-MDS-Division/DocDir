args:
{
  docdir = {
    evalArgs = args;

    # Check if an input has an override.
    # The command line tool nix do not set rev for self, but in scope of
    # Hydra, this approach is no suffient. Therefor we check all inputs.
    configured =
      let
        lock = builtins.fromJSON (builtins.readFile ./flake.lock);
        inputs = builtins.mapAttrs
          (input_name: node_name: args ? input_name && lock.nodes.${node_name}.locked.rev == args.${input_name}.rev)
          lock.nodes.${lock.root}.inputs;
      in
      args.self ? rev
      && builtins.all (id: id) (builtins.attrValues inputs);
  };
}
