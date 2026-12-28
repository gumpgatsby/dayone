DayOne · 每日成长中枢（邮箱登录与跨设备同步版）

一、部署前准备
1. 打开 https://supabase.com/ 注册并创建一个新 Project。
2. 进入 Project -> SQL Editor -> New query，将本文件夹中的 supabase_setup.sql 全部复制进去并 Run。
3. 进入 Project Settings -> API，复制 Project URL 和 anon / publishable public key。
4. 用文本编辑器打开 config.js，将 YOUR_SUPABASE_PROJECT_URL 和 YOUR_SUPABASE_ANON_PUBLIC_KEY 替换为刚才复制的值。只能使用 anon public key，绝对不要把 service_role key 放进网页。

二、发布到 GitHub Pages
1. 将本文件夹内所有文件和 icons 文件夹上传到 GitHub 仓库根目录（包括 config.js、supabase_setup.sql）。
2. 仓库 Settings -> Pages -> Deploy from a branch -> main -> /(root)，保存并等待发布。
3. 使用 HTTPS 的 GitHub Pages 地址打开网页。

三、邮箱登录与同步
1. 在第一台设备打开 DayOne，输入邮箱和至少 6 位密码，点“注册”。
2. 如果 Supabase 要求邮箱验证，先打开验证邮件完成验证，再回到 DayOne 登录。
3. 在另一台设备打开同一个 HTTPS 地址，使用相同邮箱和密码登录。
4. 登录后会读取云端记录；此后新增或修改内容会自动保存本机并延迟上传云端。也可点“立即同步”。

四、重要说明
- 未配置 Supabase 时，DayOne 仍可像旧版一样在本机使用，但不会跨设备同步。
- 现有设备的旧版本地数据会在该设备首次登录时与云端数据合并并上传。建议先在存有旧记录的设备登录，再在另一台设备登录。
- 两台设备同时编辑同一条旧记录时，当前版本以合并记录为主；同一天心情和专注分钟采用云端/本机合并规则，复杂的同时编辑冲突不保证逐字段解决。
- 离线时记录会先保存在本机；重新联网后会尝试同步。请打开页面并保持网络，必要时点“立即同步”。
- 每个账号的数据受 Supabase Row Level Security 保护，只能访问自己的记录。不要在科研日志中填写患者姓名、身份证号、病历号等可识别隐私信息。
- Supabase 免费额度、项目休眠策略及邮箱发送限制以其官方当前规则为准。

五、隐私与安全
- config.js 中的 anon public key 是前端公开密钥，数据安全依赖数据库 RLS 策略；不要关闭 RLS。
- 不要把 service_role key、数据库密码或其他私密密钥放入网页或 GitHub 仓库。
- 如公开仓库，config.js 会被任何访问者看到；anon key 本身可公开，但必须保留 RLS。若希望配置不公开，可使用私有仓库或部署平台环境变量构建方案。
