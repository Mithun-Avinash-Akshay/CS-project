import pymysql
import tkinter as tk
from tkinter import messagebox

# ------------------- DATABASE -------------------
db = pymysql.connect(host="localhost", user="root", password="YourNewPassword", database="recipebook")
cursor = db.cursor()

# ------------------- UTILITY -------------------
def make_scroll_frame(parent, bg="#c0eb6c"):
    canvas = tk.Canvas(parent, bg=bg, highlightthickness=0)
    scroll = tk.Scrollbar(parent, orient="vertical", command=canvas.yview)
    frame = tk.Frame(canvas, bg=bg)
    canvas_frame = canvas.create_window((0,0), window=frame, anchor="nw")
    canvas.configure(yscrollcommand=scroll.set)

    def update(event):
        canvas.configure(scrollregion=canvas.bbox("all"))
    frame.bind("<Configure>", update)
    canvas.pack(side="left", fill="both", expand=True, padx=10)
    scroll.pack(side="right", fill="y")
    return frame

def make_label(parent, text, size=12, bold=False, fg="black", bg=None, wrap=0):
    font = ("Arial", size, "bold") if bold else ("Arial", size)
    return tk.Label(parent, text=text, font=font, fg=fg, bg=bg, wraplength=wrap, justify="left")

def get_names(ids):
    if not ids: return []
    cursor.execute("SELECT ingredient_name FROM ingredients WHERE ingredient_id IN (" + ",".join(["%s"]*len(ids)) + ")", ids)
    return [i[0] for i in cursor.fetchall()]

# ------------------- MAIN WINDOW -------------------
root = tk.Tk()
root.title("Digital Recipe Book")
root.geometry("550x650")
root.config(bg="#c0eb6c")

make_label(root, "DIGITAL RECIPE BOOK\nSelect Ingredients You Have", 25, True, "#b03a2e", "#c0eb6c").pack(pady=12)

# Ingredient selection
ingredient_frame = make_scroll_frame(root)
cursor.execute("SELECT * FROM ingredients")
ingredients = cursor.fetchall()
ingredient_vars = {}
r = c = 0
for ing in ingredients:
    var = tk.BooleanVar()
    f = tk.Frame(ingredient_frame, bg="#fff8f0", bd=0.5, relief="solid")
    f.grid(row=r, column=c, padx=10, pady=5, sticky="w")
    tk.Checkbutton(f, text=ing[2]+" "+ing[1], variable=var, font=("Arial",13), fg="#2e4053", bg=f["bg"], selectcolor="#fff8f0").pack(fill="x", padx=5, pady=3)
    ingredient_vars[str(ing[0])] = var
    c += 1
    if c >= 4:
        c = 0
        r += 1

# ------------------- VIEW FULL -------------------
def view_full(r):
    win = tk.Toplevel(root)
    win.title("Recipe: "+r[1])
    win.geometry("600x600")
    win.config(bg="#a6ffde")

    make_label(win, r[1], 16, True, "#b03a2e", "#a6ffde").pack(pady=10, anchor="w", fill="x")
    ing_ids = r[2].split(",")
    ing_list = get_names(ing_ids)
    make_label(win, "Ingredients: "+", ".join(ing_list), 12, True, "#8b4513", "#fff8f0").pack(padx=20, pady=5, anchor="w", fill="x")
    make_label(win, r[4], 12, False, "#4d2600", "#fff8f0", 560).pack(padx=20, pady=10, anchor="w", fill="x")

def view_full_by_id(rid):
    cursor.execute("SELECT * FROM recipes WHERE recipe_id=%s", (rid,))
    rec = cursor.fetchone()
    if rec:
        view_full(rec)

# ------------------- GET RECIPES -------------------
def get_recipes():
    selected = [k for k in ingredient_vars if ingredient_vars[k].get()]
    if not selected:
        messagebox.showwarning("No Ingredients", "Select at least one!")
        return

    cursor.execute("SELECT * FROM recipes")
    all_recipes = cursor.fetchall()
    suggestions = []
    for r in all_recipes:
        req = r[2].split(",")
        match = sum(1 for s in selected if s in req)
        if match:
            rl = list(r)
            rl.append(match*100/len(req))
            suggestions.append(rl)
    suggestions.sort(key=lambda x:x[-1], reverse=True)

    win = tk.Toplevel(root)
    win.title("Recipe Suggestions")
    win.geometry("600x520")
    win.config(bg="#a6ffde")
    make_label(win, "Top Recipe Matches", 16, True, "#b03a2e", "#a6ffde").pack(pady=10, anchor="w", fill="x")

    frame_r = make_scroll_frame(win, "#a6ffde")
    if suggestions:
        for r in suggestions[:3]:
            f = tk.Frame(frame_r, bd=0.5, relief="solid", bg="#fff8f0")
            f.pack(fill="x", padx=10, pady=10)
            make_label(f, "✓ "+r[1]+" ("+str(int(r[-1]))+"% match)", 14, True, "#922b21", f["bg"]).pack(anchor="w", padx=10, pady=5, fill="x")
            make_label(f, r[3], 11, False, "black", f["bg"], 560).pack(anchor="w", padx=10, pady=2, fill="x")
            make_label(f, "Ingredients Required: "+", ".join(get_names(r[2].split(","))), 11, False, "black", f["bg"], 560).pack(anchor="w", padx=10, pady=2, fill="x")
            make_label(f, "Ingredients You Have: "+", ".join(get_names(selected)), 11, False, "black", f["bg"], 560).pack(anchor="w", padx=10, pady=2, fill="x")
            make_label(f, "Calories: "+str(r[5])+" kcal | Fat: "+str(r[6])+"g | Protein: "+str(r[7])+"g", 11, True, "black", f["bg"]).pack(anchor="w", padx=10, pady=5, fill="x")

            btn = tk.Frame(f, bg=f["bg"])
            btn.pack(anchor="w", padx=10, pady=5, fill="x")
            tk.Button(btn, text="VIEW FULL RECIPE", font=("Arial", 11, "bold"),
                      bg="#ff7f50", fg="white", command=lambda rid=r[0]: view_full_by_id(rid)).pack(side="left", padx=5)
            def add_fav(recipe=r):
                cursor.execute("SELECT * FROM favorites WHERE recipe_id=%s", (recipe[0],))
                if cursor.fetchone() is None:
                    cursor.execute("INSERT INTO favorites (recipe_id, recipe_name) VALUES (%s,%s)", (recipe[0], recipe[1]))
                    db.commit()
                    messagebox.showinfo("Added", recipe[1]+" added to Favorites!")
                else:
                    messagebox.showinfo("Already Exists", recipe[1]+" is already in Favorites.")
            tk.Button(btn, text="❤️ Add to Favorites", font=("Arial", 11, "bold"), bg="#ffcccc", fg="black", command=add_fav).pack(side="left", padx=5)
    else:
        make_label(frame_r, "No Matching Recipe Found!", 14, True, "red", frame_r["bg"]).pack(pady=20, fill="x")

# ------------------- VIEW FAVORITES -------------------
def view_favorites():
    cursor.execute("SELECT recipe_id FROM favorites")
    favs = cursor.fetchall()
    win = tk.Toplevel(root)
    win.title("Favorite Recipes")
    win.geometry("600x450")
    win.config(bg="#e851ae")
    if favs:
        make_label(win, "Your Favorite Recipes", 16, True, "#2e4053", win["bg"]).pack(pady=10, fill="x")
        for f in favs:
            cursor.execute("SELECT * FROM recipes WHERE recipe_id=%s", (f[0],))
            r = cursor.fetchone()
            if not r: continue
            f_frame = tk.Frame(win, bd=0.5, relief="solid", bg="#fff8f0")
            f_frame.pack(fill="x", padx=10, pady=5)
            make_label(f_frame, "❤️ "+r[1], 13, True, "#2e4053", f_frame["bg"]).pack(side="left", fill="x")
            tk.Button(f_frame, text="VIEW FULL RECIPE", font=("Arial", 11, "bold"),
                      bg="#ff7f50", fg="white", command=lambda rid=r[0]: view_full_by_id(rid)).pack(side="right", padx=5)
    else:
        make_label(win, "No favorites added yet!", 14, True, "red", win["bg"]).pack(pady=20, fill="x")

# ------------------- MAIN BUTTONS -------------------
tk.Button(root, text="Get Recipes", font=("Arial", 15, "bold"), bg="#ff7f50", fg="white", relief="raised", bd=3, command=get_recipes).pack(pady=10, ipadx=15, ipady=5)
tk.Button(root, text="View Favorites", font=("Arial", 15, "bold"), bg="#ff61b8", fg="black", relief="raised", bd=3, command=view_favorites).pack(pady=10, ipadx=15, ipady=5)

root.mainloop()

