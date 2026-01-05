NIXNAME ?= nixos-dev

# Quick rebuild
switch:
	sudo nixos-rebuild switch --flake .#$(NIXNAME)

# Test without activating
test:
	sudo nixos-rebuild test --flake .#$(NIXNAME)

# Update flake inputs
update:
	nix flake update

# Clean old generations
clean:
	sudo nix-collect-garbage -d
