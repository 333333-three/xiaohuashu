# 将项目提交到 GitHub

当前项目已初始化 Git，并有一次提交「项目初始化」。按下面步骤即可推送到 GitHub。

## 步骤一：在 GitHub 上创建新仓库

1. 打开 https://github.com/new  
2. **Repository name** 填写：`xiaohashu-master_ai`（或你喜欢的名字）  
3. 选择 **Public**，**不要**勾选 “Add a README file”  
4. 点击 **Create repository**

## 步骤二：在本地添加远程并推送

在 **PowerShell** 或 **命令提示符** 中进入项目目录后执行：

```powershell
# 进入项目目录（请按你的实际路径修改）
cd "c:\Users\333\Desktop\项目\xiaohashu-master_ai"

# 添加远程（把 YOUR_USERNAME 换成你的 GitHub 用户名，YOUR_REPO 换成仓库名）
git remote add origin https://github.com/YOUR_USERNAME/xiaohashu-master_ai.git

# 推送到 GitHub
git push -u origin main
```

如果使用 **SSH**：

```powershell
git remote add origin git@github.com:YOUR_USERNAME/xiaohashu-master_ai.git
git push -u origin main
```

## 使用脚本推送（可选）

也可以使用项目里的脚本，只需传入仓库地址：

```powershell
cd "c:\Users\333\Desktop\项目\xiaohashu-master_ai"
.\push-to-github.ps1 -RepoUrl "https://github.com/YOUR_USERNAME/xiaohashu-master_ai.git"
```

## 首次推送时可能提示登录

- **HTTPS**：会弹出浏览器或要求输入 GitHub 用户名和 **Personal Access Token**（密码已不再支持）。  
  Token 创建：GitHub → Settings → Developer settings → Personal access tokens  
- **SSH**：需先在 GitHub 添加本机公钥。  
  - 生成密钥：`ssh-keygen -t ed25519 -C "your_email@example.com"`  
  - 将 `~/.ssh/id_ed25519.pub` 内容添加到 GitHub → Settings → SSH and GPG keys  

完成以上步骤后，项目就会出现在你的 GitHub 仓库列表中。
