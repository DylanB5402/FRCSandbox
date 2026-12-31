### FRCSandbox

This repo contains a devcontainer for running WPILib Java robot programs in simulation in Github Codespaces. It also contains an example robot program configured for simulation.

This works by running robot code in the devcontainer and forwarding NetworkTables websocket traffic over a public port to a dashboard running in your browser.

[Doglog Studio](https://doglog.dev/) is the intended frontend since it supports secure websockets for remote sim connections.

Add the [example devcontainer](./examples/consumer-devcontainer.json) to your own robot project to get started.

The [legacy devcontainer](./legacy/) contains a previous implementation that shipped the whole wpilib tool suite, alongside an ascope lite fork that supports secure websockets. Doglog Studio over Advantage Scope is recommended because of its native secure websocket support, but the legacy implementation may still be useful reference. 