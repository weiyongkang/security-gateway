use security_gateway::{GatewayConfig, health_check};

#[test]
fn gateway_library_is_accessible() {
    let config = GatewayConfig::default();
    assert!(!config.bind_addr.is_empty());
    assert_eq!(health_check(), "ok");
}
