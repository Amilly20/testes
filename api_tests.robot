*** Settings ***
Library    RequestsLibrary

*** Variables ***
${BASE_URL}    https://restful-booker.herokuapp.com

*** Test Cases ***
Teste - Gerar Token de Autorizacao
    ${auth_body}=    Create Dictionary    username=admin    password=password123
    Create Session    restful_session    ${BASE_URL}
    ${resp}=    POST On Session    restful_session    /auth    json=${auth_body}
    Log    ${resp.json()}
    Should Be Equal As Integers    ${resp.status_code}    200
    ${token}=    Set Variable    ${resp.json()}[token]
    Set Global Variable    ${token}

Teste - Criar um Agendamento e Deletar
    # Criar o agendamento (POST)
    ${booking_dates}=    Create Dictionary    checkin=2024-01-01    checkout=2024-01-02
    ${booking_body}=    Create Dictionary    firstname=Amill    lastname=Teste    totalprice=150    depositpaid=${False}
    ...    bookingdates=${booking_dates}    additionalneeds=Lembrancinha
    ${resp}=    POST On Session    restful_session    /booking    json=${booking_body}
    Log    ${resp.json()}
    Should Be Equal As Integers    ${resp.status_code}    200
    ${bookingid}=    Set Variable    ${resp.json()}[bookingid]

    # Deletar o agendamento que acabamos de criar (DELETE)
    ${headers}=    Create Dictionary    Cookie=token=${token}
    ${resp}=    DELETE On Session    restful_session    /booking/${bookingid}    headers=${headers}
    Log    ${resp.status_code}
    Should Be Equal As Integers    ${resp.status_code}    201