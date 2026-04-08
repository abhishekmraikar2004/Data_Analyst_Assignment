

def convert_minutes(total_minutes):
    hours = total_minutes // 60
    remaining_minutes = total_minutes % 60
    
    return f"{hours} hrs {remaining_minutes} minutes"


# Example usage
minutes = int(input("Enter total minutes: "))
result = convert_minutes(minutes)

print("Converted Time:", result)