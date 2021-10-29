# Git使用指南

## git使用简单指南

推荐使用命令行进行操作，更加的方便和快速
你在图形简介的任何操作都会转化为命令行，所以直接一点，直接使用命令行。

## 1. 添加本地仓库

```zsh
git status // 查看当前仓库的变动的文件
git add . // .代表把这次修改的都确定提交
git add test.js // 只把test.js这个文件进行提交
git commit -m '本次提交的文本' // 
```

推荐每次有不是必传上远程仓库的时候使用这一部分就足够了；基本和svn一致

## 2. 发送到远程仓库

```zsh
git push origin master // master是要上传的分支的名称
```

到这一步，远程仓库上面分支master的内容就会和你本地的保持一致了

> 如果不解决冲突的话，是没有办法提交的.同svn

### 2.1 拉去线上的代码

```zsh
git pull origin master
```

## 3. 分支的创建和使用

```zsh
git branch dev // 创建分支dev
git checkout dev // 切换到dev分支，此时当前处于的分支一般来说可以从编辑器右下角中看出来
```

```zsh
git checkout -b dev // 上面的操作合并起来。创建分支dev并切换到dev分支
```

如果需要将本地的分支提交给远程

```zsh
git push origin 本地分支 // 如果远程有同名的话，就会提送到同名的分支上面
```

### 3.1 切换远程的分支

基本思路和svn一致，都是需要在本地创建文件夹，然后把这个文件夹和远程上面的仓库给进行绑定

```zsh
git branch -a // 本地和远程的所有分支都展示出来，远程的分支应该是红色字体
git checkout -b 本地分支名字 origin/远程分支名字 // 本地创建分支 然后和 远程的进行绑定
```

## 4. 合并分支，并删除分支

```zsh
git merge dev // 合并指定分支：如果当前的分支是master，那么就是把dev合并到master当中
git branch -d dev // 合并完毕之后就可以删除该分支
```
> 一定多用分支

## 5. 分支的其他操作

```zsh
git branch // 查看分支
git branch branchName // 创建分支
git checkout branName // 切换分支
git checkout -b branchName // 创建分支并进行切换
git merge branchName // 指定对应的分支合并到当前分支
git branch -d branchName // 删除分支
```

## 6. 分支管理策略

master必然是固定的线上版本,只和线上最新版本对应，是稳定的。dev是不稳定的，每个小伙伴都在dev上面干活，每个人在本地都有自己的分支，时不时往分支dev上面合并给就可以了；
如果想要对一个独立版本进行测试的话，就在远程终端在创建一个独立分支，比如现在的chat分支。

## 7. 出现了已经合并到dev中，但是项目需要上线的时候，不需要一部分功能的情况

在dev回滚到没有这部分功能的版本上面；此时其他人本地分支都有自己的做的模块。拉取dev之后，再把自己本地分支的内容合并到dev中,这样子就是除了不用上线的那部分，其他人的代码就可以无损失的合并到dev，然后提交测试

## 8. 其他使用的命令行

### 本地的代码和远程的有冲突时候

**临时保存到本地的一个虚拟仓库当中**

```bash
git stash
```

**查看stash列表中的内容**

> 会按照你添加到虚拟仓库的顺序来进行排列

```bash
git stash list
```

**拉去线上远程仓库 并将本地的虚拟仓库和远程仓库的进行合并

```bash
git push
git stash pop stash@{0}
```

