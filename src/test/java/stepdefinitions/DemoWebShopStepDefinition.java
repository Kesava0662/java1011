package stepdefinitions;
    
import io.cucumber.java.en.*;
import workflows.SeleniumWorkFlow;
import common.*;

  @SuppressWarnings("all")
  public class DemoWebShopStepDefinition
	{
      SeleniumWorkFlow workFlow = new SeleniumWorkFlow();
      
            @When("^I clicked Apparel Shoes in demo web shop$")			
            public void whenIClickedApparelShoesInDemoWebShop()
            {
                workFlow.clickedElement(0, "Demo Web Shop", "Demo Web Shop.ApparelShoesLinkXPATH", "XPATH");
                
            }
            @When("^I clicked Books in demo web shop$")			
            public void whenIClickedBooksInDemoWebShop()
            {
                workFlow.clickedElement(0, "Demo Web Shop", "Demo Web Shop.BooksLinkXPATH", "XPATH");
                
            }
            @When("^I clicked Computers in demo web shop$")			
            public void whenIClickedComputersInDemoWebShop()
            {
                workFlow.clickedElement(0, "Demo Web Shop", "Demo Web Shop.ComputersLinkXPATH", "XPATH");
                
            }
            @When("^I clicked Digital downloads in demo web shop$")			
            public void whenIClickedDigitalDownloadsInDemoWebShop()
            {
                workFlow.clickedElement(0, "Demo Web Shop", "Demo Web Shop.DigitaldownloadsLinkXPATH", "XPATH");
                
            }
            @When("^I clicked Electronics in demo web shop$")			
            public void whenIClickedElectronicsInDemoWebShop()
            {
                workFlow.clickedElement(0, "Demo Web Shop", "Demo Web Shop.ElectronicsLinkXPATH", "XPATH");
                
            }
            @When("^I clicked Gift Cards in demo web shop$")			
            public void whenIClickedGiftCardsInDemoWebShop()
            {
                workFlow.clickedElement(0, "Demo Web Shop", "Demo Web Shop.GiftCardsLinkXPATH", "XPATH");
                
            }
            @When("^I clicked Jewelry in demo web shop$")			
            public void whenIClickedJewelryInDemoWebShop()
            {
                workFlow.clickedElement(0, "Demo Web Shop", "Demo Web Shop.JewelryLinkXPATH", "XPATH");
                
            }
            @When("^I clicked Log in in demo web shop$")			
            public void whenIClickedLogInInDemoWebShop()
            {
                workFlow.clickedElement(0, "Demo Web Shop", "Demo Web Shop.LoginLinkXPATH", "XPATH");
                
            }
            @When("^I clicked Register in demo web shop$")			
            public void whenIClickedRegisterInDemoWebShop()
            {
                workFlow.clickedElement(0, "Demo Web Shop", "Demo Web Shop.RegisterLinkXPATH", "XPATH");
                
            }
            @When("^I clicked Shopping cart in demo web shop$")			
            public void whenIClickedShoppingCartInDemoWebShop()
            {
                workFlow.clickedElement(0, "Demo Web Shop", "Demo Web Shop.ShoppingcartLinkXPATH", "XPATH");
                
            }
            @When("^I clicked Wishlist in demo web shop$")			
            public void whenIClickedWishlistInDemoWebShop()
            {
                workFlow.clickedElement(0, "Demo Web Shop", "Demo Web Shop.WishlistLinkXPATH", "XPATH");
                
            }
             @Then("^'(.*)' is displayed with '(.*)'$")			
            public void thenpageIsDisplayedWithcontent(String  varpage, String varcontent)
            {
                Assertion.isTrue(workFlow.verifyDefaultpageIsdisplayed(varpage), "Then '<page>' is displayed with '<content>'");
                Assertion.isTrue(workFlow.verifymessageIsDisplayed(varcontent), "");
                
            }
    }