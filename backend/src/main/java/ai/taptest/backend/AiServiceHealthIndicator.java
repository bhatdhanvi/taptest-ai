package ai.taptest.backend;

import java.net.http.HttpClient;
import java.time.Duration;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.health.contributor.Health;
import org.springframework.boot.health.contributor.HealthIndicator;
import org.springframework.http.client.JdkClientHttpRequestFactory;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestClient;
import org.springframework.web.client.RestClientException;

@Component
final class AiServiceHealthIndicator implements HealthIndicator {
    private final RestClient client;

    AiServiceHealthIndicator(
            @Value("${taptest.ai.base-url}") String baseUrl) {
        var httpClient = HttpClient.newBuilder()
                .connectTimeout(Duration.ofSeconds(2))
                .build();
        var requestFactory = new JdkClientHttpRequestFactory(httpClient);
        requestFactory.setReadTimeout(Duration.ofSeconds(3));
        this.client = RestClient.builder().baseUrl(baseUrl)
                .requestFactory(requestFactory)
                .build();
    }

    @Override
    public Health health() {
        try {
            var response = client.get()
                    .uri("/health")
                    .retrieve()
                    .body(AiHealthResponse.class);
            return response != null && "UP".equals(response.status())
                    ? Health.up().build()
                    : Health.down().build();
        } catch (RestClientException exception) {
            return Health.down().build();
        }
    }

    private record AiHealthResponse(String status) {}
}
