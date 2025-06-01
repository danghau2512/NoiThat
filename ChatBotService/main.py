from flask import Flask, request, jsonify
from chatbot_service import ChatbotService

app = Flask(__name__)
service = ChatbotService()


@app.route('/chat', methods=['POST'])
def ask():
    try:
        data = request.get_json()
        question = data.get('question', '')

        answer = service.post(question)
        return jsonify({"question": question, "answer": answer})
    except Exception as e:
        return jsonify({"error": str(e)}), 500



if __name__ == '__main__':
    app.run(debug=True)
