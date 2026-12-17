# gh_link(): markdown link to a file in this repo's GitHub copy, for use in inline R in chapters
# (for example: `r gh_link("output/qaqc/q01.1-methods-notes.csv")`).
# The org and repo come from config.yml (prelim_report$github_org and github_repo), so the link follows
# each year's repo. The file must be committed and pushed to the branch, or the link will 404.
#   path   file path relative to the project root (forward slashes)
#   label  link text; defaults to the path, shown as code
#   raw    FALSE: GitHub's viewer page (blob); TRUE: the plain file (raw), which downloads
#   branch branch name
gh_link <- function(path, label = NULL, raw = FALSE, branch = "main") {
  cfg <- yaml::read_yaml(here::here("config.yml"))$prelim_report
  if (is.null(cfg$github_org) || is.null(cfg$github_repo) ||
      !nzchar(cfg$github_org) || !nzchar(cfg$github_repo)) {
    stop("gh_link(): config.yml prelim_report needs github_org and github_repo")
  }
  path <- gsub("\\\\", "/", path)
  text <- if (is.null(label)) paste0("`", path, "`") else label
  # A path with no file extension is treated as a folder (GitHub "tree" page)
  kind <- if (raw) "raw" else if (grepl("\\.[A-Za-z0-9]+$", path)) "blob" else "tree"
  url <- sprintf("https://github.com/%s/%s/%s/%s/%s",
                 cfg$github_org, cfg$github_repo, kind, branch,
                 utils::URLencode(path))
  sprintf("[%s](%s)", text, url)
}
