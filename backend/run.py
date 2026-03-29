from app import create_app, db
from app.utils.seed_data import seed_data

# use 'development' config from app/config.py
app = create_app('development')

# Run DB setup at startup, not via before_first_request
with app.app_context():
    db.create_all()
    try:
        seed_data()
        print("Seed data created successfully!")
    except Exception:
        # Probably already seeded; ignore
        pass

@app.route("/")
def index():
    return {"message": "Drive Saathi API is running"}, 200

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=True)
