package stepdefinitions;

import java.time.Duration;

import org.openqa.selenium.chrome.ChromeOptions;

import factory.DriverFactory;
import io.cucumber.java.After;
import io.cucumber.java.Before;

public class Hooks {
    @Before
    public void setup() {
        DriverFactory.getDriver().manage().window().maximize();
        ChromeOptions options = new ChromeOptions();
    }

    @After
    public void tearDown() {
        DriverFactory.quitDriver();
    }
}
