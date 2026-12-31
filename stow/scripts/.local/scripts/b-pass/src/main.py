

class Entry:
    def __init__(self):
            self.id = ""                    #": "yyyyyyyy-yyyy-yyyy-yyyy-yyyyyyyyyyyy",
            self.organization_id = None     # ": null,
            self.folder_id = ""             # ": "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
            self.type = 1                   # ": 1,
            self.reprompt = 0               # ": 0,
            self.name = ""                  # ": "My Gmail Login",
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



class Vault:
    pass
