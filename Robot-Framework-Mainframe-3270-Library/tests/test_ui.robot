*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${BROWSER}    Chrome
${URL}    http://www.google.com    
${KEYWORD}    ChatGPT



*** Test Cases ***
Search using Google.com
    Open Chrome Browser and launch Google.com
    Search for keyword chatgpt
    validate the text "ChatGpt" in the search result
    Close Browser
    
*** Keywords ***
Open Chrome Browser and launch Google.com
    Create Webdriver    ${BROWSER}
    Go To    ${URL}

Search for keyword chatgpt
    Input Text    id: APjFqb    ${KEYWORD}
    Press Key    name:q    \\13
    
validate the text "ChatGpt" in the search result
    Wait Until Page Contains    ${KEYWORD}    30 s


Open Browser with SSL Bypass
    ${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    Call Method    ${options}    add_argument    --ignore-certificate-errors
    Create Webdriver    Chrome    options=${options}