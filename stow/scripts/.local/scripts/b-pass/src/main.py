import secrets
import string
import uuid
# import gnupg


class Entry:
    def __init__(self, name="default"):
            self.id = ""                    #": "yyyyyyyy-yyyy-yyyy-yyyy-yyyyyyyyyyyy",
            self.organization_id = None     # ": null,
            self.folder_id = ""             # ": "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
            self.type = 1                   # ": 1,
            self.reprompt = 0               # ": 0,
            self.name = name                # ": "My Gmail Login",
            self.notes = ""                 # : "This is my gmail login for import.",
            self.favorite = False           # ": false,
            self.collection_ids = None      # ": null,

            self.fields = []

            self.login = {
                "username": "",
                "password": "",
                "totp":     "",

                "uris": [
                ]
            }

    def to_json(self):
        return {
            "id": self.id,
            "organizationId": self.organization_id,
            "folderId": self.folder_id,
            "type": self.type,
            "reprompt": self.reprompt,
            "name": self.name,
            "notes": self.notes,
            "favorite": self.favorite,
            "collectionIds": self.collection_ids,
            "fields": self.fields,
            "login": self.login
        }

    def password(self, length:int=36, no_sym:bool=False, no_num:bool=False, no_upper:bool=False, no_lower:bool=False):
        abc = []
        password = ""

        if not no_lower:
            abc += string.ascii_lowercase

        if not no_upper:
            abc += string.ascii_uppercase

        if not no_num:
            abc += string.digits

        if not no_sym:
            abc += string.punctuation

        for _ in range(length):
            password += secrets.choice(abc)

        self.login["password"] = password

class Vault:
    def __init__(self):
        self.entries = []

    def add(self, name:str="default"):
        self.entries.append(Entry(name))


if "__main__" == __name__:
    vault = Vault()

    vault.add()
    vault.add()

    for e in vault.entries:
        print(f"\n{e.name}: \n\t{e.to_json()}")
