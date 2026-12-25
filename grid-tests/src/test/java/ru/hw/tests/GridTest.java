package ru.hw.tests;

import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.Test;
import org.openqa.selenium.MutableCapabilities;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeOptions;
import org.openqa.selenium.firefox.FirefoxOptions;
import org.openqa.selenium.remote.RemoteWebDriver;

import java.net.URL;
import java.time.Duration;

import static org.junit.jupiter.api.Assertions.assertTrue;

/**
 * Тест, запускаемый на Selenium Grid (Selenoid) по адресу
 * http://localhost:4444/wd/hub. Параметры передаются из run_grid.sh:
 * -Dstand.url, -Dbrowser, -Dbrowser.version.
 */
class GridTest {

    private static final String GRID_URL = "http://localhost:4444/wd/hub";

    private WebDriver driver;

    private MutableCapabilities capabilities(String browser) {
        switch (browser.toLowerCase()) {
            case "chrome":
                return new ChromeOptions();
            case "firefox":
                return new FirefoxOptions();
            default:
                throw new IllegalArgumentException("Unsupported browser: " + browser + ", supported: chrome, firefox");
        }
    }

    @Test
    void standIsReachableFromGrid() throws Exception {
        String standUrl = System.getProperty("stand.url");
        String browser = System.getProperty("browser", "chrome");
        String browserVersion = System.getProperty("browser.version", "");

        MutableCapabilities capabilities = capabilities(browser);
        if (!browserVersion.isEmpty()) {
            capabilities.setCapability("browserVersion", browserVersion);
        }

        driver = new RemoteWebDriver(new URL(GRID_URL), capabilities);
        driver.manage().timeouts().pageLoadTimeout(Duration.ofSeconds(30));
        driver.get(standUrl);

        assertTrue(driver.getCurrentUrl().startsWith(standUrl), "Должен открыться переданный стенд");
    }

    @AfterEach
    void tearDown() {
        if (driver != null) {
            driver.quit();
        }
    }
}
