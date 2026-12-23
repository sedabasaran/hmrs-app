
package hrms.hrms;

// Import JUnit testing framework
import org.junit.jupiter.api.Test;

// Import Spring Boot testing framework
import org.springframework.boot.test.context.SpringBootTest;

// Import Spring profile configuration
import org.springframework.test.context.ActiveProfiles;

// Load the Spring Boot application context
@SpringBootTest

// Activate application-test.properties
@ActiveProfiles("test")
class HrmsApplicationTests {

    // Verify that the application context loads
    @Test
    void contextLoads() {
    }
}
