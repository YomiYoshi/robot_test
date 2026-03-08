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
${DELAY}         0.3 seconds
*** Test Cases ***

Scenario: Open Cart Page
    Add Product
    Open Cart
    Verify Cart Page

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

Verify Cart Page
    Element Text Should Be    class:title    Your Cart