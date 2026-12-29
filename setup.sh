#!/bin/sh
# Run with no arguments to check this copy, or pass an existing project root.
set -eu

fail() {
    printf '%s\n' "$1" >&2
    exit 1
}

[ "$#" -le 1 ] || fail '用法：sh setup.sh [已有项目的根目录]'
base=$(CDPATH='' cd -P "$(dirname "$0")" && pwd -P)
src="$base/.agents/skills/fuxitong"
files='SKILL.md
agents/openai.yaml
references/scope.md
references/study-notes.md
references/point-study.md
references/question-generation.md
references/tools.md'

for dir in "$base/.agents" "$base/.agents/skills" "$src" "$src/agents" "$src/references"; do
    [ -d "$dir" ] && [ ! -L "$dir" ] || fail "请检查技能源目录：$dir"
done
for file in $files; do
    path="$src/$file"
    [ -f "$path" ] && [ -s "$path" ] && [ -r "$path" ] && [ ! -L "$path" ] ||
        fail "请检查技能文件：$file"
    case "$file" in
        references/*) grep -Fq "($file)" "$src/SKILL.md" || fail "技能入口缺少链接：$file" ;;
    esac
done
grep -qx 'name: fuxitong[[:space:]]*' "$src/SKILL.md" || fail '技能入口名称不符。'

if [ "$#" -eq 0 ]; then
    printf '%s\n' '复习通的 7 个文件与入口链接均已就绪。请在本仓库根目录打开助手。'
else
    target=$1
    case "$target" in
        '') fail '请提供已有项目的根目录。' ;;
        /*) ;;
        *) target="./$target" ;;
    esac
    while [ "${target%/}" != "$target" ] && [ "$target" != / ]; do
        target=${target%/}
    done
    [ -d "$target" ] && [ ! -L "$target" ] || fail '请指定已有项目的真实目录。'
    root=$(CDPATH='' cd -P "$target" && pwd -P)
    for dir in "$root/.agents" "$root/.agents/skills"; do
        [ ! -L "$dir" ] || fail "不能安装到符号链接：$dir"
        [ -d "$dir" ] || mkdir "$dir" || fail "无法创建目录：$dir"
    done
    dest="$root/.agents/skills/fuxitong"
    [ ! -L "$dest" ] && [ ! -e "$dest" ] || fail "目标已存在，请先备份并移走旧版：$dest"
    mkdir "$dest"
    mkdir "$dest/agents" "$dest/references"
    for file in $files; do
        cp "$src/$file" "$dest/$file"
    done
    printf '复习通已安装。请在项目根目录打开助手：%s\n' "$root"
fi
printf '%s\n' 'Codex：$fuxitong 帮我复习这章。' 'DeepSeek Harness：/fuxitong 帮我复习这章。'
