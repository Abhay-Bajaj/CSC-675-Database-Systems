from app.services.catalogue_service import CatalogueService


def print_media_type(media_type):
    print(
        "  id:", media_type.media_type_id,
        "| name:", media_type.media_type_name,
        "| description:", media_type.media_type_description
    )


def print_media_class(media_class):
    print(
        "  id:", media_class.class_id,
        "| number:", media_class.class_number,
        "| name:", media_class.class_name
    )


def print_classification(classification):
    print(
        "  id:", classification.decimal_id,
        "| value:", classification.decimal_value,
        "| topic:", classification.topic
    )


def list_media_types():
    media_types = CatalogueService.list_media_types()

    if len(media_types) == 0:
        print("No media types found.")
        return

    for media_type in media_types:
        print_media_type(media_type)


def list_classes():
    classes = CatalogueService.list_classes()

    if len(classes) == 0:
        print("No catalogue classes found.")
        return

    for media_class in classes:
        print_media_class(media_class)


def list_classifications():
    classifications = CatalogueService.list_classifications()

    if len(classifications) == 0:
        print("No decimal classifications found.")
        return

    for classification in classifications:
        print_classification(classification)


def list_classifications_by_class():
    class_id = int(input("Class id: "))

    classifications = CatalogueService.get_classifications_by_class(
        class_id
    )

    if len(classifications) == 0:
        print("No classifications found for that class.")
        return

    for classification in classifications:
        print_classification(classification)


def show_catalogue_menu():
    while True:
        print("")
        print("===== Catalogue =====")
        print("1. List media types")
        print("2. List catalogue classes")
        print("3. List decimal classifications")
        print("4. List classifications by class")
        print("0. Return to main menu")

        choice = input("Pick an option: ").strip()

        try:
            if choice == "0":
                break

            if choice == "1":
                list_media_types()

            elif choice == "2":
                list_classes()

            elif choice == "3":
                list_classifications()

            elif choice == "4":
                list_classifications_by_class()

            else:
                print("Not a valid option")

        except ValueError:
            print("Please enter a number for ids")

        except Exception as error:
            print("Error:", error)