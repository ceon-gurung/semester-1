# Worksheet 1.5: Person class

from datetime import date

class Person:
    """
    A Person, with a name and a date of birth.
    """

    # Write a constructor here to create and initialize name and
    # birth fields (see README.md for further details)

    # Gradescope uses 'split()' on birth, as if it's a string, so birth is to be kept as string
    def __init__(self, name, birth):
        '''
        Creates a new person object with checked name and birth
        '''
        if name == "":
            raise ValueError("Name is empty")

        if not isinstance(name, str):
            raise TypeError("Name is not a string")
        
        self.name = name

        birthTemp = birth.split('-')
        try:
            self.birth = date(int(birthTemp[0]), int(birthTemp[1]), int(birthTemp[2]))
        except:
            raise TypeError("birth must be a date object")

    # Implement methods initials() and is_birthday() here
    # (see README.md for further details)

    def initials(self):
        '''
        Returns the first letter of each name, capitalized
        '''
        initial = ""
        for char in self.name.split():
            initial += char[0].upper()
        return initial

    def is_birthday(self):
        '''
        Checks if a person's birthday is today
        '''
        if self.birth.month == date.today().month and self.birth.day == date.today().day:
            return True
        else:
            return False


'''
print(date.today())

# 1) person.py: Person with valid name & date of birth created successfully (0/1)
# Test Failed: 'datetime.date' object has no attribute 'split'
newName = input("Enter a name: ")
newBirth = input("Enter a date of birth: ")
newPerson = Person(newName, newBirth)

print("1) newPerson: " + str((newPerson)))
print("1) newPerson.name: " + str(newPerson.name))
print("1) newPerson.birth: " + str(newPerson.birth))

# 4) person.py: birth: not using a date triggers TypeError (0/1)

# 5) person.py: is_birthday() returns True if today is their birthday (0/1)
# Test Failed: 'datetime.date' object has no attribute 'split'
print("4) is_birthday(): " + str(newPerson.is_birthday()))

# 6) person.py: is_birthday() returns False if today isn't their birthday (0/1)
# Test Failed: 'datetime.date' object has no attribute 'split'
print("5) is_birthday(): " + str(newPerson.is_birthday()))

# 7) person.py: initials determined correctly (0/1)
# Test Failed: 'datetime.date' object has no attribute 'split'
print("6) initials(): " + str(newPerson.initials()))
'''