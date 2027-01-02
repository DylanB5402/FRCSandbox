### FRCSandbox

This repo contains a devcontainer for running WPILib Java robot programs in simulation in Github Codespaces. It also contains an example robot program configured for simulation.

This works by running robot code in the devcontainer and forwarding NetworkTables websocket traffic over a public port to a dashboard running in your browser.

[Doglog Studio](https://doglog.dev/) is the intended frontend since it supports secure websockets for remote sim connections.

Copy [devcontainer.json](./.devcontainer/devcontainer.json) into your project's `.devcontainer/` directory and open it in Codespaces. It uses the stock Java 25 image; no custom image or setup scripts are needed.

Run `./gradlew run` from the robot project directory (`robotCode/` here). For headless simulation, disable the GUI and enable the WebSocket server as shown in [build.gradle](./robotCode/build.gradle). Enter the two URLs printed on attach in DogLog Studio. Codespaces makes both NetworkTables (5810) and simulator controls (3300) public, so anyone with the URLs can access them.

The [legacy devcontainer](./legacy/) contains a previous implementation that shipped the whole wpilib tool suite, alongside an ascope lite fork that supports secure websockets. Doglog Studio over Advantage Scope is recommended because of its native secure websocket support, but the legacy implementation may still be useful reference.
