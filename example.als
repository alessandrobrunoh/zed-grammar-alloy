// This is a basic Grafana Alloy configuration for testing purposes.

// Define a local service to scrape metrics from.
// Replace 'your-application-name' with the name of your application,
// and 'localhost:9090' with the actual address and port of your application's metrics endpoint.
prometheus.scrape "your_application_metrics" {
  targets    = [{"__address__" = "localhost:9090", "job" = "your-application-name"}]
  forward_to = [prometheus.remote_write.default.receiver]
}

// Configure a remote write endpoint to send metrics to.
// This could be your Grafana Cloud Prometheus instance or a local Prometheus.
// Replace the URL with your actual remote write endpoint.
prometheus.remote_write "default" {
  endpoint {
    url = "http://localhost:9009/api/v1/write" // Example: local Prometheus remote write endpoint
    // If you need authentication, uncomment and fill in the basic_auth block:
    // basic_auth {
    //   username = "your_username"
    //   password = "your_password"
    // }
  }
}

// You can add more components here as needed for your specific test,
// e.g., to collect logs (loki.source.file), traces (otelcol.receiver.otlp), etc.
