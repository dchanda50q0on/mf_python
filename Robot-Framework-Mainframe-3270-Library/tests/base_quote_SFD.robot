*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${BROWSER}              Chrome
${URL}                  https://nacrm--naceuat.sandbox.my.salesforce.com/
${USERNAME}             perftestuser001@jci.com.nacrm.naceuat
${PASSWORD}             Performance@001
${OPPTY_NAME}           PTScript01_Peak
${QUOTE_NUM}           US2513019
${START_DATE}          03/01/2025
${END_DATE}            03/10/2025

*** Test Cases ***
Login And Create Base Quote
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Page Contains Element    id=username    timeout=10s
    Input Text    id=username    ${USERNAME}
    Input Text    id=password    ${PASSWORD}
    Click Button    id=Login
    Wait Until Page Contains Element    xpath=//input[@placeholder='Search Salesforce']    timeout=10s

    Navigate To Oracle Quotes
    Clone Base Quote
    Fill Quote Details
    Submit Quote
    [Teardown]    Close Browser

*** Keywords ***
Navigate To Oracle Quotes
    Click Element    xpath=//a[contains(@href,'cafsl__Oracle_Quote__c')]
    Wait Until Page Contains Element    xpath=//a[contains(text(),'${OPPTY_NAME}')]    timeout=10s
    Click Element    xpath=//a[contains(text(),'${OPPTY_NAME}')]

Clone Base Quote
    Wait Until Page Contains Element    xpath=//a[contains(text(),'${QUOTE_NUM}')]    timeout=10s
    Click Element    xpath=//a[contains(text(),'${QUOTE_NUM}')]
    Click Button    xpath=//button[contains(text(),'Clone')]

Fill Quote Details
    Wait Until Page Contains Element    xpath=//input[contains(@name,'startDate')]    timeout=10s
    Input Text    xpath=//input[contains(@name,'startDate')]    ${START_DATE}
    Input Text    xpath=//input[contains(@name,'endDate')]    ${END_DATE}

Submit Quote
    Click Button    xpath=//button[contains(text(),'Save')]
    Wait Until Page Contains    Quote has been created successfully    timeout=10s