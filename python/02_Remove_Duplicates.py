

def remove_duplicates(input_string):
    result = ""

    for char in input_string:
        if char not in result:
            result += char

    return result


# Example usage
text = input("Enter a string: ")
output = remove_duplicates(text)

print("String after removing duplicates:", output)