# My task is to create an algorithm that uses Python code to check whether the allow list contains any IP addresses identified on the remove list. 
# If so, I should remove those IP addresses from the file containing the allow list.
print("Portfolio exercise -- https://www.coursera.org/learn/automate-cybersecurity-tasks-with-python -- Create another algorithm")

import_file = "allow_list.txt"
print("Import allow file: " + import_file)

with open(import_file) as allow_list_file:
    ip_addresses = allow_list_file.read()
    ip_addresses =  ip_addresses.split()

print(ip_addresses)

remove_file = "remove_list.txt"
print("Import remove file: " + remove_file)

with open(remove_file) as remove_list_file:
    forbidden_ip_addresses = remove_list_file.read()
    remove_list =  forbidden_ip_addresses.split()

print(remove_list)

for element in remove_list:
    print(element)
    if element in ip_addresses:
        ip_addresses.remove(element)
    else:
        print("Element wasn't part of the file")

print(ip_addresses)

new_file_content = "\n".join(ip_addresses)

with open(import_file, "w") as allow_list_file:
    allow_list_file.write(new_file_content)