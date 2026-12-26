# 过渡期官网发布目标：默认同时覆盖旧站与 coskai.cn；显式指定目标时只发单站。
# 输出格式：<ssh 别名>|<站点根>|<规范域名>
site_target_lines() {
  if [ "${1:-0}" = 1 ]; then
    printf '%s|%s|%s\n' "$2" "$3" "$4"
  else
    printf '%s\n' \
      'cosk-site|/opt/cosk/cosk-site|www.cosk.ai' \
      'coskai-cn|/opt/cosk/cosk-site|www.coskai.cn'
  fi
}
