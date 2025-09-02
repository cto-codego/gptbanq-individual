// ios/Runner/NetworkExtensions/PacketTunnelProvider.swift
// Move this into a separate Network Extension target of type "Packet Tunnel".
import NetworkExtension
// If using WireGuardKit: import WireGuardKit

class PacketTunnelProvider: NEPacketTunnelProvider {
  override func startTunnel(options: [String : NSObject]? = nil) async throws {
    // TODO: Receive wgConf via providerConfiguration or options and init WireGuard backend.
    let settings = NEPacketTunnelNetworkSettings(tunnelRemoteAddress: "185.192.97.24")
    settings.ipv4Settings = NEIPv4Settings(addresses: ["10.99.101.12"], subnetMasks: ["255.255.255.255"])
    settings.dnsSettings = NEDNSSettings(servers: ["1.1.1.1"])
    try await setTunnelNetworkSettings(settings)
    packetFlow.readPackets { _, _ in }
  }

  override func stopTunnel(with reason: NEProviderStopReason) async {
    // TODO: Tear down backend
  }
}
