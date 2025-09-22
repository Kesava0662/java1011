package stepdefinitions;
    
import io.cucumber.java.en.*;
import workflows.SeleniumWorkFlow;
import common.*;

  @SuppressWarnings("all")
  public class DemoWebShopLoginStepDefinition
	{
      SeleniumWorkFlow workFlow = new SeleniumWorkFlow();
      
            @When("^I entered Email2 in demo web shop login as '(.*)'$")			
            public void whenIEnteredEmail2InDemoWebShopLoginAsemail2(String  varemail2)
            {
                workFlow.enterText(varemail2, 0, "Demo Web Shop Login", "Demo Web Shop Login.Email2TextBoxXPATH", "XPATH");
                
            }
            @When("^I entered Password2 in demo web shop login as '(.*)'$")			
            public void whenIEnteredPassword2InDemoWebShopLoginAspassword2(String  varpassword2)
            {
                workFlow.enterText(varpassword2, 0, "Demo Web Shop Login", "Demo Web Shop Login.Password2TextBoxXPATH", "XPATH");
                
            }
            @When("^I selected Log in2 in demo web shop login$")			
            public void whenISelectedLogIn2InDemoWebShopLogin()
            {
                workFlow.clickedElement(0, "Demo Web Shop Login", "Demo Web Shop Login.Login2ButtonXPATH", "XPATH");
                
            }
    }