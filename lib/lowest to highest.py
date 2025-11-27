cart = []

def add_item(item):
    cart.append(item)
    print(item, "added to cart.")

def remove_item(item):
    if item in cart:
        cart.remove(item)
        print(item, "removed from cart.")
    else:
        print(item, "not found in cart.")

def display_cart():
    if cart:
        print("Cart Items:", cart)
    else:
        print("Cart is empty.")

# ---- Menu Driven ----
while True:
    print("\n1. Add Item")
    print("2. Remove Item")
    print("3. Display Cart")
    print("4. Exit")
    
    choice = int(input("Enter your choice: "))
    
    if choice == 1:
        item = input("Enter item to add: ")
        add_item(item)
    elif choice == 2:
        item = input("Enter item to remove: ")
        remove_item(item)
    elif choice == 3:
        display_cart()
    elif choice == 4:
        print("Exiting... Thank you for shopping!")
        break
    else:
        print("Invalid choice!")



