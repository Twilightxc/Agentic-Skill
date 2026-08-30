**Trigger:** Load when choosing or implementing IoT device-to-cloud communication protocols — MQTT, CoAP, AMQP, or low-power radio (LoRaWAN, Zigbee, BLE, 6LoWPAN).

# IoT Communication Protocols

## Protocol Selection

| Protocol | Best fit | Trade-off |
|---|---|---|
| MQTT | Many small devices, persistent connections, pub/sub fan-out | Needs a broker; TCP overhead isn't ideal for the most constrained radios |
| CoAP | Extremely constrained devices, UDP-based, request/response | No built-in pub/sub; retries are the application's responsibility over UDP |
| AMQP | Backend-to-backend or gateway-to-cloud with strong delivery guarantees | Heavier than MQTT; rarely runs on the device itself |
| LoRaWAN | Long range, very low power, tiny payloads, multi-year battery life | Very low bandwidth and strict duty-cycle limits; unsuitable for frequent/large payloads |
| Zigbee/6LoWPAN | Local mesh, moderate power, home/building automation | Limited range per hop; mesh adds routing complexity |
| BLE | Short range, phone-to-device pairing, very low power | Short range only; not for direct cloud connectivity |

## QoS Selection (MQTT)
- QoS 0 (fire-and-forget): high-frequency, non-critical telemetry where an occasional lost reading doesn't matter
- QoS 1 (at-least-once): commands/alerts — dedupe on the receiving end by message ID, since delivery can duplicate
- QoS 2 (exactly-once): only when true exactly-once semantics matter enough to justify the extra round-trips

## Lossy-Network Design
- Assume every message can be dropped, delayed, or duplicated — this is the normal case for radio links, not an edge case
- Make consumers idempotent and payloads self-describing (timestamp + sequence number) rather than relying on delivery order
- Favor the async ingestion pattern from `skill_backend.md` on the receiving end — don't assume a device can hold a synchronous connection open
