*** Settings ***
# =============================================================
# FILE: common_keywords.robot
# DESKRIPSI: Keywords yang bersifat umum dan bisa dipakai di banyak test suite (setup, teardown, helper umum).
# =============================================================
Library     SeleniumLibrary
Resource    ../Variables/variables.robot


*** Keywords ***

# ------------------------------------------------------------
# KEYWORD: Open Browser Midtrans
# Digunakan sebagai Suite/Test Setup
# ------------------------------------------------------------
Open Browser Midtrans
    [Documentation]    Membuka browser Chrome dan membuka URL demo Midtrans.
    Open Browser    ${BASE_URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Implicit Wait    ${IMPLICIT_WAIT}
    Wait Until Page Contains Element    tag:body    timeout=${PAGE_LOAD_WAIT}
    Log    Browser berhasil dibuka: ${BASE_URL}

# ------------------------------------------------------------
# KEYWORD: Close Browser
# Digunakan sebagai Suite/Test Teardown
# ------------------------------------------------------------
Close Browser
    [Documentation]    Menutup browser setelah test selesai.
    Capture Page Screenshot    filename=EMBED
    Close All Browsers
    Log    Browser ditutup.

# ------------------------------------------------------------
# KEYWORD: Take Screenshot
# ------------------------------------------------------------
Take Screenshot
    [Arguments]    ${nama_file}=screenshot
    [Documentation]    Mengambil screenshot dengan nama file yang diberikan.
    Capture Page Screenshot    filename=${nama_file}.png
    Log    Screenshot diambil: ${nama_file}.png

# ------------------------------------------------------------
# KEYWORD: Wait and Click
# ------------------------------------------------------------
Wait and Click
    [Arguments]    ${locator}
    [Documentation]    Menunggu elemen muncul lalu mengkliknya.
    Wait Until Element Is Visible    ${locator}    timeout=${LONG_WAIT}
    Click Element    ${locator}
    Log    Berhasil klik elemen: ${locator}

# ------------------------------------------------------------
# KEYWORD: Wait and Fill Field
# ------------------------------------------------------------
Wait and Fill Field
    [Arguments]    ${locator}    ${nilai}
    [Documentation]    Menunggu field muncul lalu mengisinya dengan nilai.
    Wait Until Element Is Visible    ${locator}    timeout=${LONG_WAIT}
    Clear Element Text    ${locator}
    Input Text    ${locator}    ${nilai}
    Log    Field diisi dengan nilai: ${nilai}

# ------------------------------------------------------------
# KEYWORD: Scroll to Element
# ------------------------------------------------------------
Scroll to Element
    [Arguments]    ${locator}
    [Documentation]    Scroll halaman sampai elemen terlihat di layar.
    Scroll Element Into View    ${locator}
    Sleep    ${SHORT_WAIT}
