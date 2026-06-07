*** Settings ***
Documentation    Test Suite: Midtrans E2E Checkout Flow
...              Menguji alur dari "Buy Now" hingga halaman pembayaran muncul.

Library         SeleniumLibrary
Resource        ../Resources/Variables/variables.robot
Resource        ../Resources/Keywords/common_keywords.robot
Resource        ../Resources/Keywords/store_page_keywords.robot
Resource        ../Resources/Keywords/checkout_keywords.robot

Suite Setup     Open Browser Midtrans
Suite Teardown  Close Browser


*** Test Cases ***

TC-001 Verify Store Page Is Successfully Loaded
    [Documentation]    Memastikan demo.midtrans.com dapat dibuka dengan benar.
    [Tags]    smoke    halaman_utama

    # Given: User membuka browser
    # Then: Halaman toko berhasil ditampilkan
    Verify Store Page Is Loaded
    Take Screenshot    TC001_halaman_utama
    Log    TC-001 PASS: Halaman toko berhasil dimuat.


TC-002 Click Buy Now And Verify Shopping Cart Form Is Visible
    [Documentation]    Klik tombol BUY NOW dan pastikan form Shopping Cart muncul.
    [Tags]    regression    buy_now

    # Given: Halaman toko sudah terbuka
    # When: User klik BUY NOW
    Click Buy Now Button

    # Then: Form Shopping Cart muncul
    Verify Shopping Cart Form Is Visible
    Log    TC-002 PASS: Form Shopping Cart muncul setelah klik Buy Now.


TC-003 Fill Customer Data in Shopping Cart Form
    [Documentation]    Menghapus data lama dan mengisi semua field customer.
    [Tags]    regression    form_customer

    # Given: Form Shopping Cart sudah muncul
    # When: User mengisi semua field
    Log    WHEN: User mengisi data: ${CUSTOMER_NAME}, ${CUSTOMER_EMAIL}, ${CUSTOMER_PHONE}, ${CUSTOMER_CITY}
    Fill All Customer Data

    # Then: Semua field terisi dengan data baru
    Log    TC-003 PASS: Data customer berhasil diisi.


TC-004 Checkout and Verify Midtrans Payment Page Is Visible
    [Documentation]    Klik CHECKOUT lalu verifikasi popup Snap Midtrans muncul.
    [Tags]    e2e    critical    checkout

    # Given: Form sudah diisi data customer yang valid
    # When: User klik CHECKOUT
    Click Checkout Button

    # Then: Halaman pembayaran Midtrans muncul
    Verify Midtrans Payment Page Is Visible
    Log    TC-004 PASS: Halaman pembayaran Midtrans berhasil muncul!


TC-005 Full E2E Flow: From Buy Now To Payment Page
    [Documentation]    Menjalankan seluruh alur E2E dalam satu test case.
    [Tags]    e2e    full_flow
    [Setup]     Open Browser Midtrans
    [Teardown]  Close Browser

    # STEP 1: Buka halaman toko
    Log    === STEP 1: Verifikasi halaman toko ===
    Verify Store Page Is Loaded

    # STEP 2: Klik Buy Now
    Log    === STEP 2: Klik Buy Now ===
    Click Buy Now Button
    Verify Shopping Cart Form Is Visible

    # STEP 3: Isi data customer
    Log    === STEP 3: Isi data customer ===
    Fill All Customer Data

    # STEP 4: Klik Checkout
    Log    === STEP 4: Klik Checkout ===
    Click Checkout Button

    # STEP 5: Verifikasi halaman pembayaran
    Log    === STEP 5: Verifikasi halaman pembayaran ===
    Verify Midtrans Payment Page Is Visible

    Log    TC-005 PASS: Full E2E Checkout berhasil!

TC-006-Negative Checkout With Invalid Customer Data Should Show Error
    [Documentation]    Memverifikasi error muncul saat checkout dengan data tidak valid.                
    [Tags]    negative    validation
    [Setup]     Open Browser Midtrans
    [Teardown]  Close Browser

    # --- Kondisi: Format email salah ---
    Log    === Checkout dengan format email salah ===
    Click Buy Now Button
    Verify Shopping Cart Form Is Visible
    Fill Form With Invalid Email
    Click Checkout Button
    Verify Checkout Error Message

    Log    TC-006 PASS: Error muncul saat format email salah.

