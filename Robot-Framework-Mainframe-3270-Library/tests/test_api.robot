*** Settings ***
Library    RequestsLibrary

*** Variables ***
${BASE_URL}    https://jsonplaceholder.typicode.com



*** Test Cases ***
API Test - Get User
    Get User Details


*** Keywords ***
Get User Details
    Create Session    jsonplaceholder    ${BASE_URL}
    ${response}=    GET On Session    jsonplaceholder    /users/1
    Should Be Equal As Strings    ${response.status_code}    200
    Log    ${response.json()}