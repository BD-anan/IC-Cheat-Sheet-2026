# IC License Cheat Sheet 2026

เว็บ wiki แบบ static สำหรับติวสอบ IC License (IC Plain) สร้างจากโน้ต Obsidian ด้วย [Quartz v5](https://quartz.jzhao.xyz/) เผยแพร่ผ่าน GitHub Pages

เนื้อหาทั้งหมดอยู่ในโฟลเดอร์ `content/` (สำเนาจาก Obsidian vault) แบ่งเป็น 3 หมวด — ความรู้พื้นฐาน, จรรยาบรรณ, ตราสารทั่วไป — รองรับ wikilink, backlink, graph view, search, สารบัญ และสูตรคำนวณ (KaTeX) ภาษาไทยเต็มรูปแบบ

---

## ⚠️ ต้องแก้ก่อน deploy: baseUrl

เปิดไฟล์ `quartz.config.yaml` แล้วแก้บรรทัด `baseUrl` ให้เป็น GitHub username ของคุณ:

```yaml
baseUrl: USERNAME.github.io/IC-Cheat-Sheet-2026
```

เช่น ถ้า username คือ `tranak` ก็เปลี่ยนเป็น `tranak.github.io/IC-Cheat-Sheet-2026`
(บรรทัด footer link ในไฟล์เดียวกันก็แก้ `USERNAME` เป็นชื่อคุณได้เช่นกัน)

---

## 🚀 วิธีเอาขึ้น GitHub (repo: IC-Cheat-Sheet-2026)

รันคำสั่งนี้ในโฟลเดอร์นี้ (ทีละบรรทัด):

```bash
git init
git add .
git commit -m "Initial commit: IC License Quartz wiki"
git branch -M main
git remote add origin https://github.com/USERNAME/IC-Cheat-Sheet-2026.git
git push -u origin main
```

> เปลี่ยน `USERNAME` เป็น GitHub username ของคุณ
> ถ้า repo มีไฟล์อยู่แล้ว (เช่น README) ให้ใช้ `git pull origin main --allow-unrelated-histories` ก่อน push หรือใช้ `git push -u origin main --force` เพื่อเขียนทับ

## ⚙️ เปิด GitHub Pages (ทำครั้งเดียว)

1. ไปที่ repo บน GitHub → **Settings** → **Pages**
2. หัวข้อ **Build and deployment** → **Source** เลือก **GitHub Actions**
3. เข้าแท็บ **Actions** รอ workflow "Deploy Quartz site to GitHub Pages" ทำงานเสร็จ (~1-2 นาที)
4. เว็บจะขึ้นที่ **https://USERNAME.github.io/IC-Cheat-Sheet-2026/**

ทุกครั้งที่ `git push` เข้าสาขา `main` เว็บจะ build และอัปเดตอัตโนมัติ

---

## 🖥️ พรีวิวบนเครื่องตัวเอง (ไม่บังคับ)

ต้องมี Node.js v22 ขึ้นไป

```bash
npm ci
npx quartz plugin install
npx quartz build --serve
```

เปิด http://localhost:8080

## ✏️ อัปเดตเนื้อหา

แก้ไฟล์ `.md` ในโฟลเดอร์ `content/` (หรือก๊อปโน้ตใหม่จาก Obsidian vault มาทับ) แล้ว `git add . && git commit && git push` — เว็บจะอัปเดตเอง

โฟลเดอร์ `content/index.md` คือหน้าแรก (สารบัญรวม)
