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

    def get_database_schema(self):
        try:
            inspector = inspect(self.engine)
            schema = {}
            for table_name in inspector.get_table_names():
                columns = [
                    {
                        'name': col['name'],
                        'type': str(col['type']),
                        'nullable': col['nullable'],
                        'primary_key': col.get('primary_key', False)
                    }
                    for col in inspector.get_columns(table_name)
                ]
                schema[table_name] = {
                    'columns': columns,
                    'primary_key': inspector.get_pk_constraint(table_name)['constrained_columns'],
                    'foreign_keys': [
                        {
                            'constrained_columns': fk['constrained_columns'],
                            'referred_table': fk['referred_table'],
                            'referred_columns': fk['referred_columns']
                        }
                        for fk in inspector.get_foreign_keys(table_name)
                    ]
                }
            return schema
        except Exception as e:
            print(f"Lỗi schema: {e}")
            raise

    def generate_sql_prompt(self, question, schema):
        lines = []
        for table, info in schema.items():
            cols = ", ".join(f"{c['name']} ({c['type']})" for c in info['columns'])
            pk = ", ".join(info['primary_key'])
            fk = ", ".join(
                f"{', '.join(fk['constrained_columns'])} -> {fk['referred_table']}({', '.join(fk['referred_columns'])})"
                for fk in info['foreign_keys']
            ) or "Không có"
            lines.append(f"Bảng {table}:\n- Cột: {cols}\n- Khóa chính: {pk}\n- Khóa ngoại: {fk}")
        schema_text = "\n".join(lines)

        prompt = f"""\
        Bạn là chuyên gia chuyển câu hỏi tiếng Việt thành SQL. Dưới đây là schema CSDL:
        {schema_text}
        Câu hỏi: "{question}"
        Yêu cầu:
        - Trả về duy nhất câu lệnh SQL hợp lệ, bắt đầu bằng SELECT với các table có tên bắt đầu chữ thường.
        - Lấy tối đa 10 bản ghi cho một câu query.
        - Không giải thích.
        """

        return prompt

	



