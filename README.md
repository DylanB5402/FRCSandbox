### FRCSandbox

This repo contains a devcontainer for running WPILib Java robot programs in simulation in Github Codespaces. It also contains an example robot program configured for simulation.

This works by running robot code in the devcontainer and forwarding NetworkTables websocket traffic over a public port to a dashboard running in your browser.

[Doglog Studio](https://doglog.dev/) is the intended frontend since it supports secure websockets for remote sim connections, but the devcontainer also ships a fork of Advantage Scope lite and a virtual desktop if you'd prefer to use Advantage Scope and the default simulation GUI. 

Add the [example devcontainer](./examples/consumer-devcontainer.json) to your own robot project to get started.