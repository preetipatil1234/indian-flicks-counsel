# app.py
from flask import Flask, render_template, request, redirect, url_for, session, flash, jsonify
import os
from werkzeug.utils import secure_filename
import mysql.connector
from datetime import datetime, date
import uuid
from markupsafe import Markup

# ------------- CONFIG -------------
def get_db():
    return mysql.connector.connect(
        host="localhost",
        user="root",
        password="Admin@123",   # <- replace if needed
        database="movie_app",
        autocommit=False
    )

app = Flask(__name__)
app.secret_key = "supersecretkey"

UPLOAD_FOLDER = 'static/profile_pics'
os.makedirs(UPLOAD_FOLDER, exist_ok=True)
app.config['UPLOAD_FOLDER'] = UPLOAD_FOLDER
ALLOWED_EXTENSIONS = {'png', 'jpg', 'jpeg', 'gif'}

# UI display price
SUBSCRIPTION_AMOUNT_DISPLAY = "₹499"

# ------------- UTIL -------------
def allowed_file(filename):
    return '.' in filename and filename.rsplit('.', 1)[1].lower() in ALLOWED_EXTENSIONS

# ------------- DATABASE READS -------------
def read_users():
    db = get_db()
    cursor = db.cursor(dictionary=True)
    cursor.execute("SELECT * FROM users")
    users = cursor.fetchall()
    cursor.close()
    db.close()
    return users

def read_user_by_gmail_password(gmail, password):
    db = get_db()
    cursor = db.cursor(dictionary=True)
    cursor.execute("SELECT * FROM users WHERE gmail=%s AND password=%s", (gmail, password))
    u = cursor.fetchone()
    cursor.close()
    db.close()
    return u

def read_user_by_username(username):
    db = get_db()
    cursor = db.cursor(dictionary=True)
    cursor.execute("SELECT * FROM users WHERE username=%s", (username,))
    u = cursor.fetchone()
    cursor.close()
    db.close()
    return u

def read_movies():
    db = get_db()
    cursor = db.cursor(dictionary=True)
    cursor.execute("SELECT * FROM movies")
    movies = cursor.fetchall()
    cursor.close()
    db.close()
    return movies

def save_search_history(username, query):
    db = get_db()
    cursor = db.cursor()
    cursor.execute("""
        INSERT INTO search_history (username, query)
        VALUES (%s, %s)
    """, (username, query))
    db.commit()
    cursor.close()
    db.close()

def save_watch_history(username, movie):
    db = get_db()
    cursor = db.cursor()
    cursor.execute("""
        INSERT INTO watch_history (username, movie)
        VALUES (%s, %s)
    """, (username, movie))
    db.commit()
    cursor.close()
    db.close()

def save_friend_activity(username, activity):
    db = get_db()
    cursor = db.cursor()
    cursor.execute("INSERT INTO friend_activity (username, activity) VALUES (%s,%s)", (username, activity))
    db.commit()
    cursor.close()
    db.close()


# ------------- DATABASE HELPERS -------------

def activate_premium(user_id):
    db = get_db()
    cursor = db.cursor()
    cursor.execute(
        "UPDATE users SET is_premium = 1 WHERE id = %s",
        (user_id,)
    )
    db.commit()
    cursor.close()
    db.close()


# ------------- ROOT / AUTH -------------
@app.route('/')
def root():
    return redirect(url_for('register'))

@app.route('/register', methods=['GET','POST'])
def register():
    message = ''

    if request.method == 'POST':
        fullname = request.form.get('fullname','').strip()
        username = request.form.get('username','').strip()
        gmail = request.form.get('gmail','').strip()
        city = request.form.get('city','').strip()
        dob = request.form.get('dob')
        password = request.form.get('password','')
        confirm_password = request.form.get('confirm_password','')

        # ---------- BASIC VALIDATION ----------
        if not all([fullname, username, gmail, city, dob, password, confirm_password]):
            message = "❌ Please fill all fields"
            return render_template("registration.html", message=message)

        if password != confirm_password:
            message = "❌ Passwords do not match"
            return render_template("registration.html", message=message)

        # ---------- AGE VALIDATION (18+) ----------
        try:
            dob_date = datetime.strptime(dob, "%Y-%m-%d").date()
            today = date.today()

            age = today.year - dob_date.year - (
                (today.month, today.day) < (dob_date.month, dob_date.day)
            )

            if age < 18:
                message = "❌ Registration allowed only for users 18+"
                return render_template("registration.html", message=message)

        except ValueError:
            message = "❌ Invalid Date of Birth"
            return render_template("registration.html", message=message)

        # ---------- CHECK USER EXIST ----------
        users = read_users()
        if any(u['username'] == username or u['gmail'] == gmail for u in users):
            message = "❌ Username or Email already exists"
            return render_template("registration.html", message=message)

        # ---------- INSERT USER ----------
        db = get_db()
        cursor = db.cursor()
        cursor.execute("""
            INSERT INTO users
            INSERT INTO users (fullname, username, gmail, city, dob, password, joined, subscription, role)
            VALUES (%s,%s,%s,%s,%s,%s,CURDATE(),'Free','')

        """, (fullname, username, gmail, city, dob_date, password))

        db.commit()
        cursor.close()
        db.close()

        return redirect(url_for('login'))

    return render_template("registration.html", message=message)

@app.route('/login', methods=['GET','POST'])
def login():
    message = ''
    if 'user' in session:
        return redirect(url_for('homepage'))

    if request.method == 'POST':
        gmail = request.form.get('gmail','').strip()
        password = request.form.get('password','')

        user_found = read_user_by_gmail_password(gmail, password)

        if user_found:
            # common session values
            session['user'] = user_found['username']
            session['fullname'] = user_found['fullname']
            session['gmail'] = user_found['gmail']
            session['profile_pic'] = user_found.get('profile_pic','')
            session['subscription'] = user_found.get('subscription','Free')
            session['favorites_list'] = (
                user_found.get('favorites','').split(',')
                if user_found.get('favorites') else []
            )

            # ✅ ADMIN CHECK (THIS IS THE KEY FIX)
            if user_found.get('role') == 'admin':
                session['admin'] = True
                flash("Admin Login Successful!", "success")
                return redirect(url_for('admin_dashboard'))
            else:
                session['admin'] = False
                flash("Login Successful!", "success")
                return redirect(url_for('homepage'))

        else:
            message = "Invalid Gmail or Password!"

    return render_template('login.html', message=message)

@app.route('/logout')
def logout():
    session.clear()
    return redirect(url_for('login'))


# ------------- HOMEPAGE / MOVIES -------------
@app.route('/homepage')
def homepage():
    if 'user' not in session:
        return redirect(url_for('login'))
    movies_by_category = {}
    movies = read_movies()
    for row in movies:
        category = row.get('role_type') or 'Trending Now'
        movies_by_category.setdefault(category, []).append({
            'title': row.get('movie'),
            # show hero image on cards
            'image': row.get('hero_image') or 'images/default.jpg',
            'year': row.get('year') or ''
        })
    return render_template(
        'home.html',
        user=session['user'],
        fullname=session.get('fullname',''),
        subscription=session.get('subscription','Free'),
        movies_by_category=movies_by_category
    )


@app.route('/profile', methods=['GET', 'POST'])
def profile():
    if 'user' not in session:
        return redirect(url_for('login'))

    username = session['user']
    db = get_db()
    cursor = db.cursor(dictionary=True)

    # ---------- HANDLE PROFILE PIC UPLOAD ----------
    if request.method == 'POST':
        if 'profile_pic' in request.files:
            file = request.files['profile_pic']

            if file and file.filename != '' and allowed_file(file.filename):
                filename = secure_filename(file.filename)

                # OPTIONAL: make filename unique
                filename = f"{username}_{filename}"

                filepath = os.path.join(app.config['UPLOAD_FOLDER'], filename)
                file.save(filepath)

                cursor.execute(
                    "UPDATE users SET profile_pic=%s WHERE username=%s",
                    (filename, username)
                )
                db.commit()

                session['profile_pic'] = filename

        return redirect(url_for('profile'))

    # ---------- FETCH USER DETAILS ----------
    cursor.execute("""
    SELECT fullname, username, gmail, city, dob, joined, subscription, profile_pic
    FROM users
    WHERE username=%s
""", (username,))

    user = cursor.fetchone()
    cursor.close()
    db.close()

    if not user:
        flash("User not found", "danger")
        return redirect(url_for('homepage'))

    # ---------- AGE CALCULATION ----------
    age = None
    if user['dob']:
        today = date.today()
        age = today.year - user['dob'].year - (
            (today.month, today.day) < (user['dob'].month, user['dob'].day)
        )

    return render_template(
    'profile.html',
    fullname=user['fullname'],
    user=user['username'],
    gmail=user['gmail'],
    city=user['city'],
    dob=user['dob'],
    age=age,
    joined=user['joined'],
    subscription=user['subscription'],
    profile_pic=user['profile_pic']
)






@app.route('/edit_profile', methods=['GET', 'POST'])
def edit_profile():
    if 'user' not in session:
        return redirect(url_for('login'))

    username = session['user']

    db = get_db()
    cursor = db.cursor(dictionary=True)
    cursor.execute("SELECT * FROM users WHERE username=%s", (username,))
    user_data = cursor.fetchone()

    if request.method == 'POST':
        fullname = request.form['fullname']
        gmail = request.form['gmail']
        password = request.form['password']
        mobile = request.form.get('mobile', '')
        bio = request.form.get('bio', '')

        # if password empty keep old password
        if password == "":
            password = user_data['password']

        cursor2 = db.cursor()
        cursor2.execute("""
            UPDATE users SET fullname=%s, gmail=%s, password=%s, mobile=%s, bio=%s 
            WHERE username=%s
        """, (fullname, gmail, password, mobile, bio, username))

        db.commit()
        cursor2.close()
        db.close()

        # update session
        session['fullname'] = fullname
        session['gmail'] = gmail

        flash("Profile updated successfully!", "success")
        return redirect(url_for('profile'))

    db.close()

    return render_template(
        "edit_profile.html",
        fullname=user_data['fullname'],
        gmail=user_data['gmail'],
        mobile=user_data.get('mobile', ''),
        bio=user_data.get('bio', '')
    )




# ------------- PREMIUM / OTT -------------
@app.route('/prime', methods=['GET'])
def prime():
    if 'user' not in session:
        return redirect(url_for('login'))
    return render_template('premium.html', subscription=session.get('subscription','Free'), price=SUBSCRIPTION_AMOUNT_DISPLAY)

@app.route('/activate_premium', methods=['POST'])
def activate_premium():
    if 'user' not in session:
        return redirect(url_for('login'))
    db = get_db()
    cursor = db.cursor()
    cursor.execute("UPDATE users SET subscription='Premium' WHERE username=%s", (session['user'],))
    db.commit()
    cursor.close()
    db.close()
    session['subscription'] = 'Premium'
    flash("🎉 Premium Activated Successfully!", "success")
    return redirect(url_for('prime'))

@app.route('/disable_premium')
def disable_premium():
    if 'user' not in session:
        return redirect(url_for('login'))
    db = get_db()
    cursor = db.cursor()
    cursor.execute("UPDATE users SET subscription='Free' WHERE username=%s", (session['user'],))
    db.commit()
    cursor.close()
    db.close()
    session['subscription'] = 'Free'
    flash("⚠ Premium has been turned OFF.", "info")
    # return to prime page (keeps uniform UX)
    return redirect(url_for('prime'))




# ------------- SEARCH / ROLES / MOVIES -------------
@app.route('/search_history')
def search_history():
    if 'user' not in session:
        return redirect(url_for('login'))

    db = get_db()
    cursor = db.cursor(dictionary=True)
    cursor.execute("""
        SELECT query, timestamp 
        FROM search_history 
        WHERE username=%s 
        ORDER BY timestamp DESC
    """, (session['user'],))
    history = cursor.fetchall()
    cursor.close()
    db.close()

    return render_template("search_history.html", history=history)


@app.route('/choose_role/<language>')
def choose_role(language):
    return render_template(
        "role_buttons.html",
        language=language,
        message='Choose a role',
        subscription=session.get('subscription', 'Free')
    )

@app.route('/search_language', methods=['POST'])
def search_language():
    if 'user' not in session:
        return redirect(url_for('login'))

    language = request.form.get('language', '').strip()

    if not language:
        flash("Please enter a language")
        return redirect(url_for('homepage'))

    # Save search history
    save_search_history(session['user'], f"Searched language: {language}")

    db = get_db()
    cursor = db.cursor(dictionary=True)

    cursor.execute("""
        SELECT DISTINCT role_type
        FROM movies
        WHERE LOWER(language) = LOWER(%s)
    """, (language,))

    roles = cursor.fetchall()
    cursor.close()
    db.close()

    if not roles:
        flash(f"No movies found for {language}")
        return redirect(url_for('homepage'))

    return redirect(url_for('choose_role', language=language))



@app.route('/show_role/<language>/<role>')
def show_role(language, role):

    db = get_db()
    cursor = db.cursor(dictionary=True)
    cursor.execute("""
        SELECT DISTINCT name, hero_image 
        FROM movies 
        WHERE LOWER(language)=LOWER(%s) 
        AND LOWER(role_type)=LOWER(%s)
    """, (language, role))
    people = cursor.fetchall()
    cursor.close()
    db.close()

    return render_template(
        'role_display.html',
        language=language,
        role=role,
        people=people
    )


@app.route('/show_movies/<language>/<role>/<name>')
def show_movies(language, role, name):

    # SAVE ACTOR CLICK
    if 'user' in session:
        save_search_history(session['user'], f"Opened: {name} ({role}) in {language}")

    db = get_db()
    cursor = db.cursor(dictionary=True)
    cursor.execute("""
        SELECT * FROM movies 
        WHERE LOWER(language)=LOWER(%s) 
        AND LOWER(role_type)=LOWER(%s) 
        AND name=%s
    """, (language, role, name))
    movies = cursor.fetchall()
    cursor.close()
    db.close()

    message = '' if movies else f"No movies found for {name}."

    return render_template(
    'movies_display.html',
    language=language,
    role=role,
    name=name,
    movies=movies,
    message=message
)



# ------------- FEEDBACK / SUPPORT / RECHARGE -------------
@app.route('/feedback', methods=['GET','POST'])
def feedback():
    if 'user' not in session:
        return redirect(url_for('login'))
    if request.method == 'POST':
        # you can store feedback into a DB table later
        return render_template('feedback.html', message="Thank you! Your feedback is submitted.")
    return render_template('feedback.html', message=None)

@app.route('/support', methods=['GET','POST'])
def support():
    if 'user' not in session:
        return redirect(url_for('login'))
    if request.method == 'POST':
        return render_template('support.html', message="Your support request is submitted!")
    return render_template('support.html', message=None)

@app.route('/recharge', methods=['GET','POST'])
def recharge():
    if 'user' not in session:
        return redirect(url_for('login'))
    if request.method == 'POST':
        return render_template('recharge.html', message="Recharge Successful!")
    return render_template('recharge.html', message=None)


# ----------------- RECORDINGS PAGE -----------------
@app.route('/recordings')
def recordings():
    if 'user' not in session:
        return redirect(url_for('login'))
    return render_template("recordings.html")


# ----------------- WATCHLIST PAGE -----------------
@app.route('/watchlist')
def watchlist():
    if 'user' not in session:
        return redirect(url_for('login'))

    username = session['user']

    db = get_db()
    cursor = db.cursor(dictionary=True)
    cursor.execute("SELECT watchlist FROM users WHERE username=%s", (username,))
    user = cursor.fetchone()
    cursor.close()
    db.close()

    watchlist = user['watchlist'].split(',') if user and user['watchlist'] else []

    movies = read_movies()

    # ✅ CASE-INSENSITIVE MATCH
    watchlist_items = [
        m for m in movies
        if m['movie'].lower() in [w.lower() for w in watchlist]
    ]

    return render_template("watchlist.html", watchlist_items=watchlist_items)

@app.route('/remove_watchlist', methods=['POST'])
def remove_watchlist():
    if 'user' not in session:
        return redirect(url_for('login'))

    movie_name = request.form.get('movie_name')
    username = session['user']

    db = get_db()
    cursor = db.cursor(dictionary=True)

    # Get current watchlist
    cursor.execute(
        "SELECT watchlist FROM users WHERE username=%s",
        (username,)
    )
    user = cursor.fetchone()
    cursor.close()

    watchlist = user['watchlist'].split(',') if user and user['watchlist'] else []

    # ✅ REMOVE movie
    if movie_name in watchlist:
        watchlist.remove(movie_name)

    cursor2 = db.cursor()
    cursor2.execute(
        "UPDATE users SET watchlist=%s WHERE username=%s",
        (",".join(watchlist), username)
    )

    db.commit()
    cursor2.close()
    db.close()

    flash("Removed from watchlist", "info")
    return redirect(url_for('watchlist'))

@app.route('/add_watchlist', methods=['POST'])
def add_watchlist():
    if 'user' not in session:
        return redirect(url_for('login'))

    # ✅ CLEAN INPUT
    movie_name = request.form.get('movie_name', '').strip()
    username = session['user']

    if not movie_name:
        return redirect(request.referrer)

    db = get_db()
    cursor = db.cursor(dictionary=True)

    cursor.execute("SELECT watchlist FROM users WHERE username=%s", (username,))
    user = cursor.fetchone()
    cursor.close()

    watchlist = user['watchlist'].split(',') if user and user['watchlist'] else []

    # ✅ AVOID DUPLICATES (CASE-INSENSITIVE)
    if movie_name.lower() not in [w.lower() for w in watchlist]:
        watchlist.append(movie_name)

    cursor2 = db.cursor()
    cursor2.execute(
        "UPDATE users SET watchlist=%s WHERE username=%s",
        (",".join(watchlist), username)
    )

    db.commit()
    cursor2.close()
    db.close()

    return redirect(request.referrer)



# ----------------- SETTINGS PAGE -----------------
@app.route('/settings')
def settings():
    if 'user' not in session:
        return redirect(url_for('login'))

    return render_template("settings.html")


# ----------------- FAVORITES PAGE & ADD ROUTE -----------------
@app.route('/favorites')
def favorites():
    if 'user' not in session:
        return redirect(url_for('login'))

    username = session['user']

    db = get_db()
    cursor = db.cursor(dictionary=True)
    cursor.execute("SELECT favorites FROM users WHERE username=%s", (username,))
    user = cursor.fetchone()
    cursor.close()
    db.close()

    favorites = user['favorites'].split(',') if user and user['favorites'] else []

    movies = read_movies()

    # ✅ CASE-INSENSITIVE MATCH
    favorite_movies = [
        m for m in movies
        if m['movie'].lower() in [f.lower() for f in favorites]
    ]

    return render_template("favorites.html", movies=favorite_movies)



@app.route('/add_favorite', methods=['POST'])
def add_favorite():
    if 'user' not in session:
        return redirect(url_for('login'))

    # ✅ CLEAN INPUT (IMPORTANT)
    movie_name = request.form.get('movie_name', '').strip()
    username = session['user']

    if not movie_name:
        return redirect(request.referrer)

    db = get_db()
    cursor = db.cursor(dictionary=True)

    cursor.execute("SELECT favorites FROM users WHERE username=%s", (username,))
    user = cursor.fetchone()
    cursor.close()

    favorites = user['favorites'].split(',') if user and user['favorites'] else []

    # ✅ AVOID DUPLICATES (CASE-INSENSITIVE)
    if movie_name.lower() not in [f.lower() for f in favorites]:
        favorites.append(movie_name)

    cursor2 = db.cursor()
    cursor2.execute(
        "UPDATE users SET favorites=%s WHERE username=%s",
        (",".join(favorites), username)
    )

    db.commit()
    cursor2.close()
    db.close()

    return redirect(request.referrer)


@app.route('/remove_favorite', methods=['POST'])
def remove_favorite():
    if 'user' not in session:
        return redirect(url_for('login'))

    movie_name = request.form.get('movie_name')
    username = session['user']

    db = get_db()
    cursor = db.cursor(dictionary=True)

    # Get current favorites
    cursor.execute("SELECT favorites FROM users WHERE username=%s", (username,))
    user = cursor.fetchone()
    cursor.close()

    favorites = user['favorites'].split(',') if user and user['favorites'] else []

    # Remove movie
    if movie_name in favorites:
        favorites.remove(movie_name)

    cursor2 = db.cursor()
    cursor2.execute(
        "UPDATE users SET favorites=%s WHERE username=%s",
        (",".join(favorites), username)
    )
    db.commit()
    cursor2.close()
    db.close()

    return redirect(request.referrer)



# ------------- CHAT / FRIENDS (MySQL-backed) -------------
def read_chats_db_between(u1, u2):
    db = get_db()
    cursor = db.cursor(dictionary=True)
    cursor.execute("""
        SELECT * FROM chats
        WHERE (from_user=%s AND to_user=%s) OR (from_user=%s AND to_user=%s)
        ORDER BY timestamp
    """, (u1,u2,u2,u1))
    msgs = cursor.fetchall()
    cursor.close()
    db.close()
    return msgs

@app.route('/friends')
def friends_api():
    if 'user' not in session:
        return redirect(url_for('login'))
    users = read_users()
    friends = []
    for u in users:
        if u.get('username') != session['user']:
            friends.append({
                'username': u.get('username'),
                'fullname': u.get('fullname'),
                'profile_pic': u.get('profile_pic','')
            })
    return jsonify(friends)

@app.route('/chat')
def chat_index():
    if 'user' not in session:
        return redirect(url_for('login'))
    return render_template('chat_index.html', user=session['user'])

@app.route('/chat/<friend_username>')
def chat_with(friend_username):
    if 'user' not in session:
        return redirect(url_for('login'))
    if friend_username == session['user']:
        flash("You cannot chat with yourself.")
        return redirect(url_for('chat_index'))
    friend = read_user_by_username(friend_username)
    if not friend:
        flash("Friend not found.")
        return redirect(url_for('chat_index'))
    return render_template('chat_room.html', friend=friend, user=session['user'])

@app.route('/send_message', methods=['POST'])
def send_message():
    if 'user' not in session:
        return jsonify({'ok': False, 'error': 'not_logged_in'}), 401
    data = request.get_json() or {}
    to_user = data.get('to_user')
    text = data.get('message','').strip()
    if not to_user or not text:
        return jsonify({'ok': False, 'error': 'missing_fields'}), 400
    db = get_db()
    cursor = db.cursor()
    uid = str(uuid.uuid4())
    cursor.execute("""
        INSERT INTO chats (id, from_user, to_user, message, timestamp, seen)
        VALUES (%s,%s,%s,%s,%s,%s)
    """, (uid, session['user'], to_user, text.replace('\n','<br>'), datetime.utcnow(), False))
    db.commit()
    cursor.close()
    db.close()
    return jsonify({
        'ok': True,
        'message': {
            'id': uid,
            'from_user': session['user'],
            'to_user': to_user,
            'message': text,
            'timestamp': datetime.utcnow().isoformat(),
            'seen': False
        }
    })

@app.route('/fetch_messages')
def fetch_messages():
    if 'user' not in session:
        return jsonify({'ok': False, 'error': 'not_logged_in'}), 401
    friend = request.args.get('friend')
    if not friend:
        return jsonify({'ok': False, 'error': 'missing_friend'}), 400
    convo = read_chats_db_between(session['user'], friend)
    return jsonify({'ok': True, 'messages': convo})

@app.route('/mark_seen', methods=['POST'])
def mark_seen():
    if 'user' not in session:
        return jsonify({'ok': False}), 401
    data = request.get_json() or {}
    friend = data.get('friend')
    if not friend:
        return jsonify({'ok': False, 'error': 'missing_friend'}), 400
    db = get_db()
    cursor = db.cursor()
    cursor.execute("""
        UPDATE chats SET seen=TRUE WHERE from_user=%s AND to_user=%s AND seen=FALSE
    """, (friend, session['user']))
    db.commit()
    cursor.close()
    db.close()
    return jsonify({'ok': True})

# typing indicator (in-memory simple)
typing_status = {}

@app.route('/typing', methods=['POST'])
def typing():
    if 'user' not in session:
        return jsonify({'ok': False}), 401
    data = request.get_json() or {}
    friend = data.get('friend')
    is_typing = data.get('typing') == True
    if not friend:
        return jsonify({'ok': False, 'error': 'missing_friend'}), 400
    key = f"{session['user']}__{friend}"
    typing_status[key] = is_typing
    return jsonify({'ok': True})

@app.route('/typing_status')
def typing_status_api():
    if 'user' not in session:
        return jsonify({'ok': False}), 401
    friend = request.args.get('friend')
    if not friend:
        return jsonify({'ok': False, 'error': 'missing_friend'}), 400
    key = f"{friend}__{session['user']}"
    status = typing_status.get(key, False)
    return jsonify({'ok': True, 'typing': bool(status)})


# ----------------- MOOD MOVIES -----------------
@app.route('/mood_results', methods=['POST'])
def mood_results():
    mood = request.form.get('mood')

    db = get_db()
    cursor = db.cursor(dictionary=True)

    query = """
        SELECT movie, language, year
        FROM movies
        WHERE mood = %s
        GROUP BY movie, language, year
    """

    cursor.execute(query, (mood,))
    movies = cursor.fetchall()

    return render_template(
        'mood_results.html',
        movies=movies,
        mood=mood
    )


# ------------------- HISTORY ROUTES -------------------


@app.route('/watch_history')
def watch_history():
    if 'user' not in session:
        return redirect(url_for('login'))

    db = get_db()
    cursor = db.cursor(dictionary=True)

    cursor.execute("""
        SELECT movie, timestamp
        FROM watch_history
        WHERE username = %s
        ORDER BY timestamp DESC
    """, (session['user'],))

    history = cursor.fetchall()

    return render_template('watch_history.html', history=history)


@app.route('/clear_watch_history', methods=['POST'])
def clear_watch_history():
    if 'user' not in session:
        return redirect(url_for('login'))

    db = get_db()
    cursor = db.cursor()

    cursor.execute(
        "DELETE FROM watch_history WHERE username = %s",
        (session['user'],)
    )
    db.commit()

    return redirect(url_for('watch_history'))

@app.route('/friend_activity')
def friend_activity():
    if 'user' not in session:
        return redirect(url_for('login'))

    db = get_db()
    cursor = db.cursor(dictionary=True)
    cursor.execute("""
        SELECT activity, timestamp
        FROM friend_activity
        WHERE username=%s
        ORDER BY timestamp DESC
    """, (session['user'],))
    activity = cursor.fetchall()
    cursor.close()
    db.close()

    return render_template("friend_activity.html", activity=activity)


@app.route('/clear_search_history', methods=['POST'])
def clear_search_history():
    if 'user' not in session:
        return redirect(url_for('login'))

    db = get_db()
    cursor = db.cursor()
    cursor.execute("DELETE FROM search_history WHERE username=%s", (session['user'],))
    db.commit()
    cursor.close()
    db.close()

    return redirect(url_for('search_history'))


@app.route('/mood_page')
def mood_page():
    return redirect(url_for('homepage'))


@app.route('/ott')
def ott_home():
    if 'user' not in session:
        return redirect(url_for('login'))

    # ✅ Premium check (SINGLE SOURCE OF TRUTH)
    if session.get('subscription') != 'Premium':
        return redirect(url_for('prime'))  # upgrade page

    # ✅ Premium user → open OTT home
    return render_template('ott_language.html')

@app.route('/ott/hindi')
def ott_hindi_home():
    if 'user' not in session:
        return redirect(url_for('login'))

    if session.get('subscription') != 'Premium':
        return redirect(url_for('prime'))

    db = get_db()
    cursor = db.cursor(dictionary=True)
    cursor.execute("SELECT * FROM ott_series WHERE language='Hindi'")
    series = cursor.fetchall()
    cursor.close()
    db.close()

    return render_template(
        'ott_hindi_home.html',
        movies_by_category={"Trending Now": series}
    )


@app.route('/ott/english')
def ott_english_home():
    if 'user' not in session:
        return redirect(url_for('login'))

    if session.get('subscription') != 'Premium':
        return redirect(url_for('prime'))

    db = get_db()
    cursor = db.cursor(dictionary=True)
    cursor.execute("SELECT * FROM ott_series WHERE language='English'")
    series = cursor.fetchall()
    cursor.close()
    db.close()

    return render_template(
        'ott_english_home.html',
        movies_by_category={"Trending Now": series}
    )





@app.route('/ott/hindi/<genre>')
def ott_hindi_genre_page(genre):
    db = get_db()
    cursor = db.cursor(dictionary=True)

    cursor.execute("""
        SELECT id, title, release_year
        FROM ott_series
        WHERE language = 'Hindi'
        AND LOWER(genre) = LOWER(%s)
    """, (genre,))

    series = cursor.fetchall()
    cursor.close()
    db.close()

    return render_template(
        'ott_hindi_genre.html',
        genre=genre.capitalize(),
        series=series
    )

    
@app.route("/genre/<genre>")
def genre_series(genre):
    db = get_db()
    cursor = db.cursor(dictionary=True)

    cursor.execute("""
        SELECT id, title, release_year
FROM ott_series
WHERE LOWER(genre) = LOWER(%s)
    """, (genre,))

    series = cursor.fetchall()

    print("SERIES SENT TO TEMPLATE:", series)

    cursor.close()
    db.close()

    return render_template(
        "ott_hindi_genre.html",
        series=series
    )



@app.route('/ott/season/<int:season_id>')
def ott_season_episodes(season_id):
    db = get_db()
    cursor = db.cursor(dictionary=True)

    # get season info
    cursor.execute("""
        SELECT season_number 
        FROM ott_seasons 
        WHERE id = %s
    """, (season_id,))
    season = cursor.fetchone()

    # get episodes
    cursor.execute("""
        SELECT episode_number, title
        FROM ott_episodes
        WHERE season_id = %s
        ORDER BY episode_number
    """, (season_id,))
    episodes = cursor.fetchall()

    cursor.close()
    db.close()

    return render_template(
        'ott_episodes.html',
        season=season,
        episodes=episodes
    )

@app.route('/movie/<movie_name>')
def movie_details(movie_name):

    if 'user' not in session:
        return redirect(url_for('login'))

    db = get_db()
    cursor = db.cursor()

    # 🔴 THIS IS THE IMPORTANT PART
    cursor.execute("""
        INSERT INTO watch_history (username, movie)
        VALUES (%s, %s)
    """, (session['user'], movie_name))

    db.commit()

    return redirect(request.referrer or url_for('homepage'))

@app.route('/chatbot', methods=['POST'])
def chatbot():
    data = request.get_json() or {}
    msg = data.get("message", "").lower().strip()

    if not msg:
        return jsonify({"reply": "❗ Please type actor name or mood 😊"})

    db = get_db()
    cursor = db.cursor(dictionary=True)

    # 🔍 SEARCH ACTOR (CORRECT COLUMN)
    cursor.execute("""
        SELECT DISTINCT name
        FROM movies
        WHERE LOWER(name) LIKE %s
    """, (f"%{msg}%",))
    actor = cursor.fetchone()

    if actor:
        cursor.execute("""
            SELECT movie, year
            FROM movies
            WHERE name = %s
        """, (actor['name'],))
        movies = cursor.fetchall()

        if movies:
            reply = f"🎬 {actor['name']} Movies:\n"
            for m in movies:
                reply += f"• {m['movie']} ({m['year']})\n"
        else:
            reply = "😔 No movies found for this actor."

    elif msg in ["yes", "ok", "hmm"]:
        reply = "👉 Try typing actor name like **Yash**, **Prabhas**, or mood like **romantic**"

    elif "romantic" in msg:
        reply = "❤️ Try Romantic movies using Mood Picker!"

    elif "funny" in msg:
        reply = "😂 Comedy movies will cheer you up!"

    elif "premium" in msg:
        reply = "🌟 Premium unlocks OTT, no ads & exclusives!"

    else:
        reply = (
            "🤖 I can help with:\n"
            "• Actor movies (Yash, Prabhas)\n"
            "• Moods (romantic, funny)\n"
            "• Premium & history"
        )

    cursor.close()
    db.close()

    return jsonify({"reply": reply})


# ---------------- ADMIN LOGIN ----------------
@app.route('/admin_login', methods=['GET', 'POST'])
def admin_login():
    if request.method == 'POST':
        email = request.form['email']
        password = request.form['password']

        db = get_db()
        cursor = db.cursor(dictionary=True)
        cursor.execute(
            "SELECT * FROM admin WHERE email=%s AND password=%s",
            (email, password)
        )
        admin = cursor.fetchone()
        cursor.close()
        db.close()

        if admin:
            session.clear()
            session['admin'] = True
            flash("Admin login successful!", "success")
            return redirect(url_for('admin_dashboard'))
        else:
            flash("Invalid admin credentials", "danger")

    return render_template('admin_login.html')



# ---------------- ADMIN DASHBOARD ----------------
@app.route('/admin_dashboard')
def admin_dashboard():
    if not session.get('admin'):
        return redirect(url_for('admin_login'))

    db = get_db()
    cursor = db.cursor(dictionary=True)

    cursor.execute("SELECT COUNT(*) AS total_movies FROM movies")
    total_movies = cursor.fetchone()['total_movies']

    cursor.execute("""
        SELECT
          SUM(mood='funny')      AS funny,
          SUM(mood='scary')      AS scary,
          SUM(mood='family')     AS family,
          SUM(mood='romantic')   AS romantic,
          SUM(mood='emotional')  AS emotional,
          SUM(mood='energetic')  AS energetic
        FROM movies
    """)
    mood_counts = cursor.fetchone()   # ✅ RENAME HERE

    cursor.close()
    db.close()

    return render_template(
        'admin_dashboard.html',
        total_movies=total_movies,
        mood_counts=mood_counts    # ✅ PASS CORRECT VARIABLE
    )


# ---------------- ADD MOVIE ----------------
@app.route('/add_movie', methods=['GET', 'POST'])
def add_movie():
    if not session.get('admin'):
        return redirect(url_for('admin_login'))

    if request.method == 'POST':
        movie = request.form['movie']
        name = request.form['name']
        language = request.form['language']
        role_type = request.form['role_type']
        year = request.form['year']
        mood = request.form['mood']

        db = get_db()
        cursor = db.cursor()
        cursor.execute("""
            INSERT INTO movies (movie, name, language, role_type, year, mood)
            VALUES (%s,%s,%s,%s,%s,%s)
        """, (movie, name, language, role_type, year, mood))
        db.commit()
        cursor.close()
        db.close()

        flash("Movie added successfully!", "success")
        return redirect(url_for('admin_dashboard'))

    return render_template('add_movie.html')


@app.route('/admin_movies')
def admin_movies():
    if not session.get('admin'):
        return redirect(url_for('admin_login'))

    db = get_db()
    cursor = db.cursor(dictionary=True)
    cursor.execute("SELECT * FROM movies ORDER BY id DESC")
    movies = cursor.fetchall()
    cursor.close()
    db.close()

    return render_template('admin_movies.html', movies=movies)

@app.route('/edit_movie/<int:movie_id>', methods=['GET', 'POST'])
def edit_movie(movie_id):
    if not session.get('admin'):
        return redirect(url_for('admin_login'))

    db = get_db()
    cursor = db.cursor(dictionary=True)

    if request.method == 'POST':
        movie = request.form['movie']
        name = request.form['name']
        language = request.form['language']
        role_type = request.form['role_type']
        year = request.form['year']
        mood = request.form['mood']

        cursor.execute("""
            UPDATE movies
            SET movie=%s, name=%s, language=%s, role_type=%s, year=%s, mood=%s
            WHERE id=%s
        """, (movie, name, language, role_type, year, mood, movie_id))

        db.commit()
        cursor.close()
        db.close()

        flash("Movie updated successfully!", "success")
        return redirect(url_for('admin_movies'))

    cursor.execute("SELECT * FROM movies WHERE id=%s", (movie_id,))
    movie_data = cursor.fetchone()
    cursor.close()
    db.close()

    return render_template('edit_movie.html', movie=movie_data)



@app.route('/delete_movie/<int:movie_id>', methods=['POST'])
def delete_movie(movie_id):
    if not session.get('admin'):
        return redirect(url_for('admin_login'))

    db = get_db()
    cursor = db.cursor()
    cursor.execute("DELETE FROM movies WHERE id=%s", (movie_id,))
    db.commit()
    cursor.close()
    db.close()

    flash("Movie deleted successfully!", "danger")
    return redirect(url_for('admin_movies'))

@app.route('/admin_mood_analytics')
def admin_mood_analytics():
    if not session.get('admin'):
        return redirect(url_for('admin_login'))

    db = get_db()
    cursor = db.cursor(dictionary=True)

    cursor.execute("""
        SELECT mood, COUNT(*) AS count
        FROM movies
        WHERE mood IN ('funny','scary','family','romantic','emotional','energetic')
        GROUP BY mood
    """)

    rows = cursor.fetchall()
    cursor.close()
    db.close()

    mood_counts = {
        'funny': 0,
        'scary': 0,
        'family': 0,
        'romantic': 0,
        'emotional': 0,
        'energetic': 0
    }

    for r in rows:
        mood_counts[r['mood']] = r['count']

    return render_template(
        'admin_mood_analytics.html',
        mood_counts=mood_counts   # ✅ THIS IS REQUIRED
    )


@app.route('/admin_users')
def admin_users():
    if not session.get('admin'):
        return redirect(url_for('admin_login'))

    search = request.args.get('search', '')

    db = get_db()
    cursor = db.cursor(dictionary=True)

    if search:
        cursor.execute("""
            SELECT * FROM users
            WHERE gmail LIKE %s
            ORDER BY id DESC
        """, (f"%{search}%",))
    else:
        cursor.execute("SELECT * FROM users ORDER BY id DESC")

    users = cursor.fetchall()
    cursor.close()
    db.close()

    return render_template('admin_users.html', users=users, search=search)

@app.route('/admin_user/<int:user_id>')
def admin_user_profile(user_id):
    if not session.get('admin'):
        return redirect(url_for('admin_login'))

    db = get_db()
    cursor = db.cursor(dictionary=True)
    cursor.execute("SELECT * FROM users WHERE id=%s", (user_id,))
    user = cursor.fetchone()
    cursor.close()
    db.close()

    if not user:
        flash("User not found", "danger")
        return redirect(url_for('admin_users'))

    return render_template('admin_user_profile.html', user=user)


@app.route('/admin_delete_user/<int:user_id>', methods=['POST'])
def admin_delete_user(user_id):
    if not session.get('admin'):
        return redirect(url_for('admin_login'))

    db = get_db()
    cursor = db.cursor()
    cursor.execute("DELETE FROM users WHERE id=%s", (user_id,))
    db.commit()
    cursor.close()
    db.close()

    flash("User deleted successfully", "danger")
    return redirect(url_for('admin_users'))

@app.route('/admin_toggle_user/<int:user_id>')
def admin_toggle_user(user_id):
    if not session.get('admin'):
        return redirect(url_for('admin_login'))

    db = get_db()
    cursor = db.cursor()

    cursor.execute("""
        UPDATE users
        SET is_blocked = IF(is_blocked=1, 0, 1)
        WHERE id=%s
    """, (user_id,))

    db.commit()
    cursor.close()
    db.close()

    return redirect(url_for('admin_users'))


@app.route('/admin_user_activity/<int:user_id>')
def admin_user_activity(user_id):
    if not session.get('admin'):
        return redirect(url_for('admin_login'))

    db = get_db()
    cursor = db.cursor(dictionary=True)

    cursor.execute("SELECT * FROM users WHERE id=%s", (user_id,))
    user = cursor.fetchone()

    cursor.execute("SELECT COUNT(*) AS total FROM watch_history WHERE username=%s", (user['username'],))
    watch = cursor.fetchone()['total']

    cursor.execute("SELECT COUNT(*) AS total FROM search_history WHERE username=%s", (user['username'],))
    search = cursor.fetchone()['total']

    cursor.close()
    db.close()

    return render_template(
        'admin_user_activity.html',
        user=user,
        watch=watch,
        search=search
    )

@app.route('/admin_logout')
def admin_logout():
    session.clear()
    return redirect(url_for('admin_login'))








# ------------- RUN -------------
if __name__ == "__main__":
    app.run(debug=True)
