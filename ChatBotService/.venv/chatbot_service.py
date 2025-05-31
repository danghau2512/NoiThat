from sqlalchemy import create_engine, text, inspect
from sshtunnel import SSHTunnelForwarder
from dotenv import load_dotenv
import google.generativeai as genai
import os


class ChatbotService:
    def __init__(self):
        load_dotenv(dotenv_path='config.env')
        self.tunnel = self._setup_ssh_tunnel()
        self.engine = self._setup_database_connection()

    def _setup_ssh_tunnel(self):
        try:
            tunnel = SSHTunnelForwarder(
                (os.getenv("SSH_HOST"), 22),
                ssh_username=os.getenv("SSH_USERNAME"),
                ssh_password=os.getenv("SSH_PASSWORD"),
                remote_bind_address=(os.getenv("SSH_HOST"), 3306)
            )
            tunnel.start()
            print("SSH Tunnel thành công")
            return tunnel
        except Exception as e:
            print(f"Thất bại khi tao SSH tunnel: {e}")
            raise

    def _setup_database_connection(self):
        try:
            engine = create_engine(
                f"mysql+pymysql://{os.getenv('DB_USER')}:{os.getenv('DB_PASSWORD')}"
                f"@127.0.0.1:{self.tunnel.local_bind_port}/csdl_noithat",
                pool_pre_ping=True,
                connect_args={'connect_timeout': 10, 'read_timeout': 20, 'write_timeout': 20}
            )
            print("Database kết nối thanh công")
            return engine
        except Exception as e:
            print(f" Kết nối thất bại  database: {e}")
            raise
