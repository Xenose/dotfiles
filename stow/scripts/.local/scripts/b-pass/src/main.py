import os
import secrets
import string
import uuid
# import gnupg
import argparse


class Entry:
    def __init__(self, name="default"):
            self.local_uuid = uuid.uuid4()
            self.local_last_update = None

            self.id = None                  #": "yyyyyyyy-yyyy-yyyy-yyyy-yyyyyyyyyyyy",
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
        self.entries = {}

    def add(self, name:str="default"):
        if name in self.entries.keys():
            print("Entry in vault use --force to override or --password to generate new password")
        else:
            self.entries[name] = Entry(name)

    def to_json(self):
        out = {}

        for name in self.entries.keys():
            out[name] = {
                "file_name": str(self.entries[name].local_uuid),
                "last_updated": self.entries[name].local_last_update,
            }

        return out


def parse_args():
    parser = argparse.ArgumentParser(prog="B-Pass")
    subparser = parser.add_subparsers()

    # Create subcommand
    p_create = subparser.add_parser("create")

    p_create.add_argument("--force")
    p_create.add_argument("--password")
    p_create.add_argument("--username")
    p_create.add_argument("--recovery")
    p_create.add_argument("--opt");

    # Update subcommand
    p_update = subparser.add_parser("update")

    p_update.add_argument("--force")
    p_update.add_argument("--password")
    p_update.add_argument("--username")
    p_update.add_argument("--recovery")
    p_update.add_argument("--opt");

    # Sync subcommand
    p_sync = subparser.add_parser("sync")
    p_sync.add_argument("--force")

    # Copy subcommand
    p_copy = subparser.add_parser("copy")

    p_copy.add_argument("--password")
    p_copy.add_argument("--username")
    p_copy.add_argument("--recovery")
    p_copy.add_argument("--opt");


def main():
    home = os.getenv("HOME");
    config = os.getenv("XDG_CONFIG_HOME")   # Read for the program config
    local = os.getenv("XDG_DATA_HOME")      # Where we store the vault
    cache = os.getenv("XDG_CACHE_HOME")     # Where we store the decrypted registry

    vault = Vault()
    
    vault.add()
    vault.add()

    for name in vault.entries.keys():
        print(f"\n{name} : {vault.entries[name].local_uuid} \n\t{vault.entries[name].to_json()}")

    print(vault.to_json())


if "__main__" == __name__:
    main()
