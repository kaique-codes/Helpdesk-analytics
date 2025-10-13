from flask import Flask, render_template, request, redirect
import sqlite3

app = Flask(__name__)

def get_db():
    conn = sqlite3.connect('database.db')
    conn.row_factory = sqlite3.Row
    return conn

@app.route('/')
def index():
    conn = get_db()
    chamados = conn.execute('SELECT * FROM chamados').fetchall()
    conn.close()
    return render_template('index.html', chamados=chamados)

@app.route('/novo', methods=['POST'])
def novo():
    titulo = request.form['titulo']
    descricao = request.form['descricao']
    conn = get_db()
    conn.execute('INSERT INTO chamados (titulo, descricao, status) VALUES (?, ?, ?)',
                 (titulo, descricao, 'Aberto'))
    conn.commit()
    conn.close()
    return redirect('/')

@app.route('/atualizar/<int:id>', methods=['POST'])
def atualizar(id):
    novo_status = request.form['status']
    conn = get_db()
    conn.execute('UPDATE chamados SET status = ? WHERE id = ?', (novo_status, id))
    conn.commit()
    conn.close()
    return redirect('/')

if __name__ == '__main__':
    app.run(debug=True)
