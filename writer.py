from io import TextIOWrapper
import keyboard, _thread, time

def copy(filepath: str):
    try:
        with open(filepath, "r", encoding="utf-8") as file:
            for line in file:
                keyboard.write(line)
    except FileNotFoundError as e:
        print(f"Error: The file '{filepath}' was not found.")
        raise e
    except Exception as e:
        print(f"An error occurred: {e}")
        raise e


if __name__ == "__main__":
    # Set up stop hotkey
    def stop_program():
        print("Stopping...")
        _thread.interrupt_main()


    print("Press Ctrl + F8 to stop")
    keyboard.add_hotkey("Ctrl+F8", stop_program)


file = input("Insert file path of the text to be typed: ")
print("Press F9 to start typing!")
keyboard.wait("F9")
print("Typing...")
copy(file)