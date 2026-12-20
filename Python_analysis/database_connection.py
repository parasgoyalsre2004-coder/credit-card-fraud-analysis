import os
from pathlib import Path
from dotenv import load_dotenv

# Locate our project folder
project_folder = Path(__file__).resolve().parent.parent

# Locate the .env file
env_path = project_folder / ".env"

# Load environment variables
load_dotenv(env_path, override=True)

# Retrieve database credentials
db_user = os.getenv("DB_USER")
db_password = os.getenv("DB_PASSWORD")
db_name = os.getenv("DB_NAME")

# Check whether credentials loaded
print("Username:", db_user)
print("Password loaded:", bool(db_password))
print("Database:", db_name)

from sqlalchemy import create_engine, URL, text

# Create database connection URL
url = URL.create(
    "mysql+pymysql",
    username=db_user,
    password=db_password,
    host=os.getenv("DB_HOST"),
    port=int(os.getenv("DB_PORT", "3306")),
    database=db_name
)

# Create SQLAlchemy engine
engine = create_engine(url)

# Test connection
with engine.connect() as connection:
    result = connection.execute(text("SELECT 1"))

    print("MySQL connected successfully!")
    print("Query result:", result.scalar())
