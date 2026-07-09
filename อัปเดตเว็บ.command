#!/bin/bash
# ดับเบิลคลิกไฟล์นี้เพื่อซิงก์เนื้อหาจาก Obsidian แล้ว push ขึ้น GitHub อัตโนมัติ
cd "$(dirname "$0")" || exit 1

echo "📋 กำลังซิงก์เนื้อหาจาก Obsidian..."
rm -rf "content/wiki-IC-หมวด1" "content/wiki-IC-หมวด2" "content/wiki-IC-หมวด3"
cp -R "../wiki-IC-หมวด1" "../wiki-IC-หมวด2" "../wiki-IC-หมวด3" content/
cp "../00 สารบัญรวม IC License.md" "content/index.md"

echo "⬆️  กำลัง push ขึ้น GitHub..."
git add -A
if git commit -m "อัปเดตเนื้อหา $(date '+%Y-%m-%d %H:%M')" ; then
  git push
  echo ""
  echo "✅ เสร็จแล้ว! รอ 1-2 นาที เว็บจะอัปเดตที่:"
  echo "   https://BD-anan.github.io/IC-Cheat-Sheet-2026/"
else
  echo "ℹ️  ไม่มีการเปลี่ยนแปลง (เนื้อหาเหมือนเดิม) ไม่ต้อง push"
fi

echo ""
echo "กด Enter เพื่อปิดหน้าต่างนี้"
read
