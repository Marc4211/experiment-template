from dotenv import load_dotenv
import os

load_dotenv()
print("Hello, Experiment!")
print("OPENAI_API_KEY set?", bool(os.getenv("OPENAI_API_KEY")))
