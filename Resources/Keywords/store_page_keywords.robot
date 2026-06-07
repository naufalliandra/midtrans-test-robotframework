*** Settings ***
# =============================================================
# FILE: store_page_keywords.robot
# Keywords untuk interaksi di halaman utama toko Midtrans.
# =============================================================
Library     SeleniumLibrary
Resource    ../Variables/variables.robot
Resource    common_keywords.robot


*** Keywords ***

# ------------------------------------------------------------
# KEYWORD: Verify Store Page Is Loaded
# ------------------------------------------------------------
Verify Store Page Is Loaded
    [Documentation]    Memastikan halaman utama toko berhasil ditampilkan.
    Wait Until Page Contains Element    tag:body    timeout=${PAGE_LOAD_WAIT}
    ${title}=    Get Title
    Should Contain    ${title}    Sample Store
    Log    Halaman Sample Store berhasil dimuat. Title: ${title}

# ------------------------------------------------------------
# KEYWORD: Click Buy Now Button
# ------------------------------------------------------------
Click Buy Now Button
    Wait and Click    ${BTN_BUY_NOW}
    Sleep             ${SHORT_WAIT}
    Take Screenshot   01_setelah_klik_buy_now

# ------------------------------------------------------------
# KEYWORD: Verify Shopping Cart Form Is Visible
# Cek dengan melihat apakah field Name sudah tampil
# ------------------------------------------------------------
Verify Shopping Cart Form Is Visible
    [Documentation]    Memastikan form Shopping Cart muncul setelah klik Buy Now.
    Wait Until Element Is Visible    ${INPUT_NAME}    timeout=${LONG_WAIT}
    Log    Form Shopping Cart berhasil muncul.
    Take Screenshot                 02_form_shopping_cart
