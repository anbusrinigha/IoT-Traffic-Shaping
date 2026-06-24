# IoT Traffic Shaping Testbed

This repository contains the implementation and experimental setup for evaluating traffic-shaping mechanisms for IoT privacy on the sb4 testbed.

## Topology

Client --> Gateway (Click Router) --> Server

The gateway node runs Click and performs traffic shaping before forwarding traffic to the server. Packet captures are collected and analyzed to evaluate the impact of shaping on traffic characteristics.

## Components

### Testbed Setup

- Client, gateway, and server configuration scripts
- Automated topology setup for sb4 nodes
- End-to-end connectivity validation

### Click-Based Traffic Shaping

- Baseline forwarding configuration
- Constant-rate padding implementation
- Click router configurations for traffic processing and forwarding

### Traffic Replay Framework

- Replay of IoT packet traces through the testbed
- Traffic capture at different points in the topology
- Support for evaluating shaped and unshaped traffic

### Analysis Framework

- Packet capture processing
- Traffic characterization and statistical analysis
- Visualization of traffic behavior before and after shaping

## Constant-Rate Padding

The constant-rate padding mechanism maintains a regular transmission pattern by releasing packets at fixed intervals. When no real packet is available, a padding packet is transmitted to preserve the output rate.

The implementation is integrated into the Click-based gateway to support controlled traffic-shaping experiments and privacy evaluation.

## Repository Structure

traffic-shaping/
├── config.sh
├── setup_nodes.sh
├── run_client.sh
├── run_gateway.sh
├── run_server.sh
├── click/
│   ├── configs/
│   │   ├── ap_forward.click
│   │   └── ap_crp.click
│   └── elements/local/
│       ├── constantratepadding.cc
│       └── constantratepadding.hh
├── pcaps/
├── results/
└── README.md

## Current Focus

- Traffic replay integration using IoT packet traces
- End-to-end validation of the Click-based traffic-shaping framework
- Collection of packet captures for evaluation
- Development of analysis and visualization tools for traffic characterization
- Repository organization and documentation

## Research Goal

The objective of this work is to evaluate how traffic-shaping mechanisms can reduce information leakage from IoT network traffic while maintaining network functionality. The framework enables experimentation with different shaping approaches and supports quantitative evaluation using captured traffic traces and derived metrics.
