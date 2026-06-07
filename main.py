from flask import Flask, request, jsonify
import psycopg2
from psycopg2.extras import RealDictCursor

app = Flask(__name__)

# Параметры подключения (измени под себя)
conn = psycopg2.connect(
    host='localhost',
    port=5433,           # у тебя может быть 5432
    database='node_api',
    user='',
    password=''      # замени на свой пароль
)

@app.route('/', methods=['GET'])
def get_posts():
    cur = conn.cursor(cursor_factory=RealDictCursor)
    cur.execute('SELECT * FROM posts ORDER BY id DESC')
    posts = cur.fetchall()
    cur.close()
    return jsonify(posts)

@app.route('/posts/add', methods=['POST'])
def add_post():
    data = request.form
    title = data.get('title')
    anons = data.get('anons')
    full_text = data.get('full_text')
    cur = conn.cursor()
    cur.execute(
        'INSERT INTO posts (title, anons, full_text) VALUES (%s, %s, %s)',
        (title, anons, full_text)
    )
    conn.commit()
    cur.close()
    return 'Post added successfully'

@app.route('/posts/<int:id>', methods=['DELETE'])
def delete_post(id):
    cur = conn.cursor()
    cur.execute('DELETE FROM posts WHERE id = %s', (id,))
    conn.commit()
    cur.close()
    return 'Post deleted successfully'

if __name__ == '__main__':
    app.run(port=3000, debug=True)