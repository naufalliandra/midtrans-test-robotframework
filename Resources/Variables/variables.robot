*** Variables ***

# --- URL ---
${BASE_URL}         https://demo.midtrans.com/

# --- Browser & Timeout ---
${BROWSER}          chrome
${IMPLICIT_WAIT}    10s
${PAGE_LOAD_WAIT}   15s
${SHORT_WAIT}       3s
${MEDIUM_WAIT}      5s
${LONG_WAIT}        10s

# --- Data Customer ---
${CUSTOMER_NAME}      Budi Sanjaya
${CUSTOMER_EMAIL}     budi.sanjaya.test@gmail.com
${CUSTOMER_PHONE}     085198329329
${CUSTOMER_CITY}      Jakarta Barat
${CUSTOMER_ADDRESS}   Jl. Mandala Raya No. 123, RT 01/RW 02
${CUSTOMER_POSTAL}    11440

# ============================================================
# LOCATORS - HALAMAN UTAMA (demo.midtrans.com)
# ============================================================

# --- Tombol "Buy Now" di halaman utama ---
${BTN_BUY_NOW}            css:a.buy

# Error message saat checkout gagal
${ERROR_NOTIFICATION}    css:div.trans-error

# ============================================================
# LOCATORS - FORM / POPUP CART DETAIL
# ============================================================
${INPUT_NAME}         xpath://td[text()='Name']/following-sibling::td//input
${INPUT_EMAIL}        xpath://td[text()='Email']/following-sibling::td//input
${INPUT_PHONE}        xpath://td[text()='Phone no']/following-sibling::td//input
${INPUT_CITY}         xpath://td[text()='City']/following-sibling::td//input
${INPUT_ADDRESS}      xpath://td[text()='Address']/following-sibling::td//textarea
${INPUT_POSTAL}       xpath://td[text()='Postal Code']/following-sibling::td//input

# --- Tombol Checkout ---
${BTN_CHECKOUT}           css:div.cart-checkout

# ============================================================
# LOCATORS - HALAMAN PEMBAYARAN MIDTRANS (Snap)
# ============================================================

# Container utama popup Snap
${SNAP_MODAL}               css:#snap-midtrans

# Header popup menampilkan total harga
${SNAP_ORDER_HEADER}        css:div.order-header

# Daftar metode pembayaran
${SNAP_PAYMENT_LIST}        css:div.payment-container-list
