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

Scenario: Add Product To Cart
    Add Product    Sauce Labs Backpack
    Verify Cart Badge    1

Scenario: Remove Product
    Add Product    Sauce Labs Backpack
    Remove Product    Sauce Labs Backpack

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
    [Arguments]    ${name}
    Click Button    xpath://div[text()='${name}']/ancestor::div[@class='inventory_item']//button

Remove Product
    [Arguments]    ${name}
    Click Button    xpath://div[text()='${name}']/ancestor::div[@class='inventory_item']//button

Verify Cart Badge
    [Arguments]    ${num}
    Element Text Should Be    class:shopping_cart_badge    ${num}