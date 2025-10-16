*** Settings ***
Library    SeleniumLibrary
Variables  ./variables.robot
Suite Setup  Open Browser To Login Page
Suite Teardown  Close Browser

*** Variables ***
${BROWSER}           chrome
${LOGIN_URL}         https://nacrm--naceuat.sandbox.my.salesforce.com/
${USERNAME}          perftestuser001@jci.com.nacrm.naceuat
${PASSWORD}          Performance@001
${QUOTE_ID}          US2513019

*** Test Cases ***
Login And Search Quote
    Login To Salesforce
    Search For Quote

*** Keywords ***
Open Browser To Login Page
    Open Browser    ${LOGIN_URL}    ${BROWSER}
    Maximize Browser Window

Login To Salesforce
    Input Text    id=username    ${USERNAME}
    Input Text    id=password    ${PASSWORD}
    Click Button    id=Login
    

Search For Quote
    Input Text    xpath=//input[contains(@placeholder, "Search...")]    ${QUOTE_ID}
    Press Keys    xpath=//input[contains(@placeholder, "Search...")]    ENTER
    Wait Until Page Contains Element    xpath=//a[contains(text(), "${QUOTE_ID}")]

*** Teardown ***
Close Browser
