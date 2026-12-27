# Mote Folio

Mote 官方主题，独立于 [Mote](https://github.com/usxs/mote) 后端仓库维护与发版。主题包含完整的前台页面、样式、脚本与配置声明，不需要构建步骤。

## 安装与更新

- 发版产物为 `folio.zip`，可在 Mote 后台「主题管理」上传安装。
- Mote 后台可直接检查并更新官方主题（读取 `theme.json` 中的 `repository` 与 `release_asset`）。
- 升级 Mote 时无需升级主题；主题更新也无需升级后端。主题设置按 `theme.folio.*` 保存在站点数据库中，不会因主题更新而丢失。

## 目录结构

```text
theme.json    主题元数据、设置表单 schema、Hero 能力声明
index.html    公共页面壳（由 Mote 进行 SEO / 列表 / 正文 SSR 注入）
error.html    公共错误页（Mote 错误响应使用）
hero.html     首页 Hero 模板（由 Mote 通用 Hero 能力按需注入）
preview.svg   后台预览图
assets/       样式、脚本、封面与图标
```

## theme.json 字段

| 字段 | 说明 |
| --- | --- |
| `id` | 主题唯一标识，需与目录名一致，仅小写字母、数字、`.`、`_`、`-` |
| `name` / `version` / `author` / `description` | 后台展示信息 |
| `preview` | 预览图相对路径 |
| `repository` | 可选，`owner/repo` 形式的 GitHub 仓库，用于后台一键更新 |
| `release_asset` | 可选，Release 中的 zip 资产名，默认 `<id>.zip` |
| `hero` | 可选，声明首页 Hero 模板与开关设置 |
| `settings` | 可选，后台主题设置表单 schema |

`hero` 示例：

```json
{
  "hero": {
    "template": "hero.html",
    "setting": "hero_enabled"
  }
}
```

`setting` 必须对应 `settings` 中一个 `boolean` 字段。Hero 模板支持以下占位符：

- `{{MOTE_SITE_TITLE}}` / `{{MOTE_SITE_DESCRIPTION}}` / `{{MOTE_SITE_MARK}}`
- `{{MOTE_SITE_DESCRIPTION_ATTR}}`（描述为空时输出 ` hidden`）
- `{{MOTE_HERO_LOGO_CLASS}}` / `{{MOTE_HERO_LOGO_CONTENT}}`（有站点 Logo 时输出图片，否则输出站点首字）

`index.html` 与 `error.html` 支持品牌占位符：`{{MOTE_SITE_TITLE}}`、`{{MOTE_SITE_DESCRIPTION}}`、`{{MOTE_SITE_MARK}}`、`{{MOTE_BRAND_LOGO_ATTR}}`、`{{MOTE_BRAND_LOGO_URL}}`、`{{MOTE_BRAND_MARK_ATTR}}`、`{{MOTE_NEWSLETTER_FORM_ATTR}}`、`{{MOTE_NAV}}`、`{{MOTE_ASSET_VERSION}}`（后端静态资源版本号，用于 `fonts.css` 等后端资源缓存刷新）。

## 本地开发

在 Mote 仓库开发时，可将本仓库放入 Mote 的 `themes/folio` 目录（或设置 `MOTE_THEMES_DIR` 指向包含该主题的目录），启动 Mote 后在后台启用即可。修改静态文件后刷新浏览器即可看到变化，无需重新编译后端。

## 发版

推送 `v*` 标签后，GitHub Actions 会校验主题包并发布 `folio.zip` 到 Release。Mote 后台默认拉取本仓库的最新 Release。

## 许可

[MIT](LICENSE)
