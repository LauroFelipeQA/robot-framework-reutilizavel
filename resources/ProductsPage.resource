*** Settings ***
Library    Browser

*** Keywords ***
Select Product
    [Arguments]    ${product_id}=item_4_title_link
    Click    id=${product_id}
    Wait For Elements State    id=add-to-cart    visible    timeout=5s

Add Product To Cart
    Click    id=add-to-cart

Go To Cart
    Click    id=shopping_cart_container
    Wait For Elements State    id=cart_contents_container    visible    timeout=5s
