use security_gateway::GatewayConfig;

fn main() {
    let config = GatewayConfig::default();
    println!(
        "Starting {} v{} on {}",
        env!("CARGO_PKG_NAME"),
        env!("CARGO_PKG_VERSION"),
        config.bind_addr
    );
}
