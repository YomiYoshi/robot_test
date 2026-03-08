*** Settings ***
Library    SeleniumLibrary
Suite Setup       Open Browser To Login Page
Suite Teardown    Close Browser
Test Setup        Go To Products Page

*** Variables ***
${URL}       https://www.saucedemo.com/
${BROWSER}   chrome
${USERNAME}  standard_user
${PASSWORD}  secret_sauce

*** Test Cases ***

Scenario: Checkout Success
    Add Product
    Open Cart
    Checkout
    Fill Info
    Finish
    Verify Success

*** Keywords ***

Open Browser To Login Page
    Open Browser    ${URL}    ${BROWSER}
    Login

Login
    Input Text    id:user-name    ${USERNAME}
    Input Password    id:password    ${PASSWORD}
    Click Button    id:login-button

Go To Products Page
    Go To    https://www.saucedemo.com/inventory.html

Add Product
    Click Button    id:add-to-cart-sauce-labs-backpack

Open Cart
    Click Element    class:shopping_cart_link

Checkout
    Click Button    id:checkout

Fill Info
    Input Text    id:first-name    John
    Input Text    id:last-name     Doe
    Input Text    id:postal-code   10100
    Click Button    id:continue

Finish
    Click Button    id:finish

Verify Success
    Element Should Contain    class:complete-header    Thank you