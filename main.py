import tkinter as tk
import random

# A lightweight, dependency-free desktop companion inspired by the reference photo.
BG = '#f7e8c9'
FUR = '#d9a56d'
LIGHT = '#f1cc98'
DARK = '#65472f'

class CatPet:
    def __init__(self, root):
        self.root = root
        root.title('Mochi · 桌宠')
        root.overrideredirect(True)
        root.attributes('-topmost', True)
        root.configure(bg=BG)
        root.geometry('+620+300')
        self.canvas = tk.Canvas(root, width=220, height=210, bg=BG, highlightthickness=0)
        self.canvas.pack()
        self.x = self.y = 0
        self.drag = None
        self.mood = 'idle'
        self.draw()
        self.canvas.bind('<ButtonPress-1>', self.start_drag)
        self.canvas.bind('<B1-Motion>', self.move)
        self.canvas.bind('<ButtonRelease-1>', self.stop_drag)
        self.canvas.bind('<Button-3>', self.menu)
        self.canvas.bind('<Double-Button-1>', self.pet)
        self.animate()

    def draw(self):
        c = self.canvas
        c.delete('all')
        # enormous fluffy tail
        c.create_oval(8, 132, 152, 190, fill=FUR, outline=LIGHT, width=5)
        for x,y in [(35,145),(60,137),(86,145),(112,139),(130,153)]:
            c.create_oval(x,y,x+30,y+27,fill=FUR,outline=FUR)
        # seated fluffy body
        c.create_oval(72, 82, 190, 188, fill=FUR, outline=LIGHT, width=5)
        c.create_oval(91, 113, 171, 184, fill=LIGHT, outline=LIGHT)
        # ears and head
        c.create_polygon(78,65,82,20,119,48, fill=FUR, outline=LIGHT, width=4)
        c.create_polygon(137,47,174,18,178,68, fill=FUR, outline=LIGHT, width=4)
        c.create_oval(72, 36, 184, 133, fill=FUR, outline=LIGHT, width=5)
        c.create_oval(82, 77, 174, 130, fill=LIGHT, outline=LIGHT)
        # cool, slightly narrowed eyes
        c.create_oval(96, 76, 119, 95, fill='#b58a3c', outline=DARK, width=2)
        c.create_oval(143, 76, 166, 95, fill='#b58a3c', outline=DARK, width=2)
        c.create_oval(106, 78, 113, 94, fill='#211c18')
        c.create_oval(153, 78, 160, 94, fill='#211c18')
        c.create_polygon(126, 99, 138, 99, 132, 106, fill='#8a5546', outline=DARK)
        c.create_line(132,106,132,111, fill=DARK, width=2)
        c.create_arc(122,105,133,117,start=300,extent=120,style='arc',outline=DARK,width=2)
        c.create_arc(132,105,143,117,start=120,extent=120,style='arc',outline=DARK,width=2)
        for yy in [103,110]:
            c.create_line(91,yy,119,yy+2,fill=LIGHT,width=2)
            c.create_line(145,yy+2,173,yy,fill=LIGHT,width=2)
        c.create_oval(116, 174, 147, 188, fill=LIGHT, outline=LIGHT)
        c.create_text(132, 202, text='双击摸摸我', fill=DARK, font=('Microsoft YaHei UI', 9))
        if self.mood == 'love':
            c.create_text(198, 54, text='♥', fill='#e77d79', font=('Arial', 20, 'bold'))

    def start_drag(self, e): self.drag = (e.x_root-self.root.winfo_x(), e.y_root-self.root.winfo_y())
    def move(self, e):
        if self.drag:
            self.root.geometry(f'+{e.x_root-self.drag[0]}+{e.y_root-self.drag[1]}')
    def stop_drag(self, _): self.drag = None
    def pet(self, _):
        self.mood = 'love'; self.draw(); self.root.after(1300, self.reset_mood)
    def reset_mood(self): self.mood = 'idle'; self.draw()
    def animate(self):
        # subtle breathing bob
        self.canvas.move('all', 0, 1 if random.random() < .5 else -1)
        self.root.after(900, self.animate)
    def menu(self, event):
        m = tk.Menu(self.root, tearoff=0)
        m.add_command(label='置顶 ✓', command=lambda: self.root.attributes('-topmost', True))
        m.add_command(label='退出桌宠', command=self.root.destroy)
        m.tk_popup(event.x_root, event.y_root)

root = tk.Tk()
CatPet(root)
root.mainloop()

