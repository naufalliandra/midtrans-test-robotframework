*** Settings ***
Library     SeleniumLibrary
Resource    ../Variables/variables.robot
Resource    common_keywords.robot


*** Keywords ***

Fill All Customer Data
    Fill Name Field
    Fill Email Field
    Fill Phone Field
    Fill City Field
    Fill Address Field
    Fill Postal Code Field
    Take Screenshot    03_form_sudah_diisi
    Log    Semua data customer berhasil diisi.

Fill Name Field
    [Arguments]    ${name}=${CUSTOMER_NAME}
    Wait and Fill Field    ${INPUT_NAME}    ${name}

Fill Email Field
    [Arguments]    ${email}=${CUSTOMER_EMAIL}
    Wait and Fill Field    ${INPUT_EMAIL}    ${email}

Fill Phone Field
    [Arguments]    ${phone}=${CUSTOMER_PHONE}
    Wait and Fill Field    ${INPUT_PHONE}    ${phone}

Fill City Field
    [Arguments]    ${city}=${CUSTOMER_CITY}
    Wait and Fill Field    ${INPUT_CITY}    ${city}

Fill Address Field
    [Arguments]    ${address}=${CUSTOMER_ADDRESS}
    Wait Until Page Contains Element    ${INPUT_ADDRESS}    timeout=${LONG_WAIT}
    Scroll to Element    ${INPUT_ADDRESS}
    Wait and Fill Field    ${INPUT_ADDRESS}    ${address}

Fill Postal Code Field
    [Arguments]    ${postal_code}=${CUSTOMER_POSTAL}
    Wait Until Page Contains Element    ${INPUT_POSTAL}    timeout=${LONG_WAIT}
    Scroll to Element    ${INPUT_POSTAL}
    Wait and Fill Field    ${INPUT_POSTAL}    ${postal_code}

Click Checkout Button
    Wait Until Element Is Visible    ${BTN_CHECKOUT}    timeout=${LONG_WAIT}
    Scroll Element Into View         ${BTN_CHECKOUT}
    Sleep                            ${SHORT_WAIT}
    Click Element                    ${BTN_CHECKOUT}
    Sleep                            ${MEDIUM_WAIT}
    Log    Tombol CHECKOUT berhasil diklik.
    Take Screenshot                 04_setelah_checkout_diklik

Verify Midtrans Payment Page Is Visible
    Sleep    ${LONG_WAIT}

    # Verifikasi 1: Cek iframe Snap muncul di halaman utama
    Wait Until Element Is Visible    ${SNAP_MODAL}
    ...    timeout=${LONG_WAIT}
    ...    error= Popup Snap Midtrans tidak muncul!
    Log    Verifikasi 1 LULUS: iframe Snap muncul.

    # Switch ke dalam iframe agar bisa akses kontennya
    Select Frame    ${SNAP_MODAL}

    # Verifikasi 2: Order header (total harga) di dalam iframe
    Wait Until Element Is Visible    ${SNAP_ORDER_HEADER}
    ...    timeout=${LONG_WAIT}
    ...    error= Order header tidak ditemukan!
    Log    Verifikasi 2 LULUS: Order header tampil.

    # Verifikasi 3: Daftar metode pembayaran di dalam iframe
    Wait Until Element Is Visible    ${SNAP_PAYMENT_LIST}
    ...    timeout=${LONG_WAIT}
    ...    error= Daftar metode pembayaran tidak muncul!
    Log    Verifikasi 3 LULUS: Daftar metode pembayaran tersedia.

    # Kembali ke frame utama
    Unselect Frame

    Take Screenshot    05_halaman_pembayaran_snap
    Log    SUKSES: Popup Snap Midtrans berhasil terverifikasi!

Clear Required Fields
    [Documentation]    Mengosongkan field Name.
    Click Element    ${INPUT_NAME}
    Press Keys       ${INPUT_NAME}     CTRL+a    DELETE
    Take Screenshot        TC-006_fields_cleared

Verify Checkout Error Message
    [Documentation]    Memverifikasi pesan error muncul saat field wajib kosong.
    Wait Until Element Is Visible    ${ERROR_NOTIFICATION}
    ...    timeout=${LONG_WAIT}
    ...    error= Error message tidak muncul
    Element Should Contain    ${ERROR_NOTIFICATION}    Sorry, something went wrong
    Take Screenshot    TC-006_error_message
    Log    Error message berhasil terverifikasi.

Fill Form With Invalid Email
    [Documentation]    Mengisi form dengan data valid kecuali email format salah.
    Wait and Fill Field    ${INPUT_NAME}     ${CUSTOMER_NAME}
    Wait and Fill Field    ${INPUT_EMAIL}    invalid-email-format
    Wait and Fill Field    ${INPUT_PHONE}    ${CUSTOMER_PHONE}
