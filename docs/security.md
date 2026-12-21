# Security

## Cilium network policies

Every pod should have an explicit network policy allowing _only_ its required ingress/egress.

Default is deny everything.

## Cloudflared vs Tailscale

Very few services are exposed publicly. If they are, they are exposed with Cloudfare Tunnels (`cloudflared`).

The rest are exposed via different Tailscale services:

- `talscale-home`: home users
- `tailscale-sre`: trusted dev users
- `tailscale-int`: only admins (me)

Both Cloudflare and Tailscale traffic is routed via Envoy Gateway, and then to workloads.
