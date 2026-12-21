Post-deployment availability monitoring ensures continuous application accessibility and performance validation through automated testing mechanisms.

Application health verification requires systematic monitoring to detect service degradation, connection failures, and performance anomalies.

Health endpoints provide standardized interfaces for automated monitoring systems. These endpoints range from simple HTTP status responses to comprehensive system validation that exercises critical application components.

Database connectivity validation through health endpoints enables simultaneous verification of application accessibility and backend system integration, providing comprehensive system health assessment.

Application Insights Standard tests provide managed, recurring availability monitoring without requiring you to build a custom test framework.

Azure Application Insights provides native availability testing capabilities that integrate seamlessly with deployment pipelines and release gate configurations.

Azure availability tests support any publicly accessible HTTP or HTTPS endpoint without requiring application modifications or instrumentation code.

External service dependency monitoring enables validation of third-party REST APIs and services critical to application functionality, extending availability coverage beyond internal systems.

## Standard availability tests

Standard tests send requests to an endpoint and measure its availability and response time. You can configure the HTTP method, request headers and body, expected status code, content matching, timeout, and TLS/SSL certificate checks.

To create a Standard test:

1. Create or select a [workspace-based Application Insights resource](/azure/azure-monitor/app/create-workspace-resource).
2. Open **Availability** and select **Add Standard test**.
3. Enter a test name and the public HTTP or HTTPS URL to monitor. Application instrumentation isn't required for the endpoint.
4. Configure the request, test frequency, and test locations. Microsoft recommends at least five locations to help distinguish endpoint failures from location-specific network problems.
5. Set the success criteria, such as the expected HTTP status code, response timeout, and optional content match. Enable certificate validation and proactive expiry checks as appropriate.
6. Select **Create**, then review the test's results in the **Availability** experience.
7. Review the availability alert rule and configure an action group for notifications. Creating a test alone doesn't configure the recipients for your email or other notifications.

Use the results to investigate failed requests and response-time changes. Review location thresholds and retries to reduce alerts caused by transient network failures.

## Legacy tests and migration

URL ping tests are deprecated. Their originally announced September 30, 2026 retirement was extended to **September 30, 2028**, when existing URL ping tests are removed. Review Standard-test pricing and migrate before that date.

Don't use the older URL-ping/multi-step web-test model as the setup path for new monitoring. Legacy multi-step tests still appear in troubleshooting documentation, but Standard tests are the current recommended managed offering. Custom `TrackAvailability()` examples are archived Classic API guidance, not the default approach for a new implementation.

Standard tests focus on endpoint availability. If you need complex user-journey monitoring, evaluate an appropriate synthetic monitoring solution rather than assuming a single-request Standard test reproduces every legacy multi-step scenario. Azure Load Testing validates performance under load; it isn't a drop-in replacement for recurring availability monitoring.

For current setup, migration details, and alert configuration, see [Application Insights availability tests](/azure/azure-monitor/app/availability).
