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
        self.gemini_model = self._configure_gemini()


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

	
    def _configure_gemini(self):
        try:
            api_key = os.getenv("GEMINI_API_KEY")
            if not api_key:
                raise ValueError("GEMINI_API_KEY sai rooif")
            genai.configure(api_key=api_key)
            print("Gemini model được ta")
            return genai.GenerativeModel('gemini-2.0-flash')
        except Exception as e:
            print(f" Kết nối thất bại Gemini: {e}")
            return None



