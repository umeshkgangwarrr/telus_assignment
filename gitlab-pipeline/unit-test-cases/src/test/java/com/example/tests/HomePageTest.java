package com.example.tests;

import org.junit.jupiter.api.*;
import org.openqa.selenium.*;
import org.openqa.selenium.chrome.ChromeDriver;
import io.github.bonigarcia.wdm.WebDriverManager;

public class HomePageTest {

    private WebDriver driver;

    @BeforeAll
    static void setupClass() {
        WebDriverManager.chromedriver().setup();
    }

    @BeforeEach
    void setupTest() {
        driver = new ChromeDriver();
        driver.manage().window().maximize();
        driver.manage().timeouts().implicitlyWait(java.time.Duration.ofSeconds(10));
    }

    @AfterEach
    void teardown() {
        if (driver != null) {
            driver.quit();
        }
    }

    @Test
    void shouldLoadPublicUrlAndCheckTitle() {
        String targetUrl = System.getProperty("TARGET_URL", "https://example.org");
        driver.get(targetUrl);
        String title = driver.getTitle();
        Assertions.assertFalse(title.isBlank(), "Page title should not be blank");
        System.out.println("Title: " + title);
    }

    @Test
    void shouldFindElementByCss() {
        String targetUrl = System.getProperty("TARGET_URL", "https://example.org");
        driver.get(targetUrl);
        WebElement body = driver.findElement(By.cssSelector("body"));
        Assertions.assertNotNull(body, "Body element should exist");
    }
}