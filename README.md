# 圣经知识大闯关 · 云端工作台 V1

## 包含内容
- `index.html`：手机/电脑可用的单页网页
- `supabase-check.sql`：检查表、RLS 和策略的 SQL
- `README.md`：部署说明

## 使用前提
Supabase 项目中已创建 `public.questions` 表，字段至少包含：
`id, user_id, code, title, category, question_1, answer_1, question_2, answer_2, verse_reference, difficulty, verification_status, notes, created_at`
并启用 RLS，且存在允许 authenticated 用户按 `auth.uid() = user_id` 读写的策略。

## 本地测试
直接用浏览器打开 `index.html`，输入 Supabase Project URL 和 Publishable key，再用 Supabase Authentication 中已确认的邮箱密码登录。

## Vercel 部署
1. 将本文件夹内容上传到 GitHub 仓库根目录。
2. 在 Vercel 选择 Import Project，导入该仓库。
3. Framework Preset 选 Other；Build Command 和 Output Directory 留空（静态 HTML）。
4. 点击 Deploy。
5. 打开部署网址，输入 Project URL 和 Publishable key 登录。

## 安全
- 只在网页中使用 Publishable key。
- 绝不要把 Secret key、service_role key 或数据库密码放入网页。
- RLS 必须开启。Publishable key 本身不是数据权限边界，RLS 才是关键保护。
- 当前版本题目默认待核对；当前页面只实现题库登录、添加、读取。视频脚本和 AI 出题功能将在后续版本加入。
