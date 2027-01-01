;;; -*- lexical-binding: t; -*-

(use-package elfeed
  :ensure t
  :bind ("C-x w" . elfeed)
  :init
  (setq elfeed-feeds
        '("https://manateelazycat.github.io/feed.xml"
          "http://www.gcores.com/rss"
          "http://www.yystv.cn/rss/feed"
          "https://dontpanic.blog/feed/")))

(provide 'init-elfeed)
