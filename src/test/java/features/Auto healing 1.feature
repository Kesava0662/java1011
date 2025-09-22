Feature: Auto healing 11
#Regression Type
#Correct Values = true
#Incorrect Values = false
#Illegal Values = false
#Invalid Values = false
#Boundary Values = false
#Edge Cases Values = false

@Verify_menu_options
@uid1699655644
@set21
@test001
Scenario Outline: Verify menu options in the page
Given I have access to application
When I clicked Books in demo web shop
And I clicked Computers in demo web shop
And I clicked Electronics in demo web shop
And I clicked Apparel Shoes in demo web shop
And I clicked Digital downloads in demo web shop
And I clicked Jewelry in demo web shop
And I clicked Gift Cards in demo web shop
Then '<page>' is displayed with '<content>'

Examples:
|SlNo.|page|content|
|1|Demo Web Shop|NA|

#Total No. of Test Cases : 1

@Verify_the_options
@uid758093949
@set21
@test002
Scenario Outline: Verify the options
Given I have access to application
When I clicked Log in in demo web shop
And I clicked Register in demo web shop
And I clicked Shopping cart in demo web shop
And I clicked Wishlist in demo web shop
Then '<page>' is displayed with '<content>'

Examples:
|SlNo.|page|content|
|1|Demo Web Shop|NA|

#Total No. of Test Cases : 2

@Verify_user_is_able_to_login
@uid1234968664
@set21
@test003
Scenario Outline: Verify user is able to login
Given I have access to application
When I clicked Log in in demo web shop
And I entered Email2 in demo web shop login as '<Email2>'
And I entered Password2 in demo web shop login as '<Password2>'
And I selected Log in2 in demo web shop login

Examples:
|SlNo.|Email2|Password2|
|1|qwerty75@gmail.com|qwerty@1234|

#Total No. of Test Cases : 3

