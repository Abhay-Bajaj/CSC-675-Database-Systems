from app.services.media_service import MediaService


def print_media(media):
    print(
        "  id:", media.media_volume_id,
        "| title:", media.media_title,
        "| location:", media.file_location,
        "| uploaded:", media.upload_date
    )


def upload_media():
    title = input("Media title: ").strip()
    description = input("Description (optional): ").strip()
    file_location = input("File location: ").strip()
    user_account_id = int(input("User account id: "))
    media_type_id = int(input("Media type id: "))
    decimal_id = int(input("Decimal classification id: "))
    channel_id = int(input("Channel id: "))

    if description == "":
        description = None

    media = MediaService.upload_media(
        media_title=title,
        media_description=description,
        file_location=file_location,
        user_account_id=user_account_id,
        media_type_id=media_type_id,
        decimal_id=decimal_id,
        channel_id=channel_id
    )

    print("Uploaded media with id", media.media_volume_id)


def list_media():
    media_items = MediaService.list_media()

    if len(media_items) == 0:
        print("No media found.")
        return

    for media in media_items:
        print_media(media)


def search_media():
    title = input("Media title: ").strip()
    media_items = MediaService.search_media(title)

    if len(media_items) == 0:
        print("No matching media found.")
        return

    for media in media_items:
        print_media(media)


def update_media():
    media_id = int(input("Media id: "))
    title = input("New title (leave blank to keep current): ").strip()
    description = input(
        "New description (leave blank to keep current): "
    ).strip()
    file_location = input(
        "New file location (leave blank to keep current): "
    ).strip()

    changes = {}

    if title:
        changes["media_title"] = title

    if description:
        changes["media_description"] = description

    if file_location:
        changes["file_location"] = file_location

    if len(changes) == 0:
        print("No changes entered.")
        return

    media = MediaService.update_media(media_id, **changes)

    print("Updated media:")
    print_media(media)


def delete_media():
    media_id = int(input("Media id: "))
    MediaService.delete_media(media_id)
    print("Deleted media", media_id)


def show_media_menu():
    while True:
        print("")
        print("===== Media Catalogue =====")
        print("1. Upload media")
        print("2. List media")
        print("3. Search media")
        print("4. Update media")
        print("5. Delete media")
        print("0. Return to main menu")

        choice = input("Pick an option: ").strip()

        try:
            if choice == "0":
                break

            if choice == "1":
                upload_media()

            elif choice == "2":
                list_media()

            elif choice == "3":
                search_media()

            elif choice == "4":
                update_media()

            elif choice == "5":
                delete_media()

            else:
                print("Not a valid option")

        except ValueError as error:
            print("Error:", error)

        except Exception as error:
            print("Error:", error)