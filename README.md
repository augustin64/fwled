# fwled

Issue `fw-ectool` led commands from non-privileged user too change lights programatically without using `sudo` on the Framework Laptop.

## Compile & Usage

You'll need [`fw-ectool`](https://github.com/DHowett/framework-ec) installed.

```bash
make install  # Will need `sudo` to chown `fwled` binary

# Instead of `sudo fw-ectool led power green`, do:
fwled power green  # Does not need root
fwled power auto
```

## Oh-my-ZSH integration

This repo provides an integration with Oh-my-ZSH to change the power led status based on the state of a shell. The led will turn:
- white whenever a new command is run
- green whenever a command finishes successfully
- red whenever a command fails

With zsh, you can install the `fwled-color` plugin by adding:
- `fwled-color` in your zsh plugins list
- `zsh-plugin/fwled-color.plugin.zsh` to `~/.oh-my-zsh/custom/plugins/fwled-color/fwled-color.plugin.zsh`

One of the issues of this plugin is that the led won't power off before the EC shuts down (~15 mins after the laptop is powered off). You can circumvent that by adding `fwled power auto` as a shutdown hook.
