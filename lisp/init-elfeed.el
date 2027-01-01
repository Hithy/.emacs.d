;;; -*- lexical-binding: t; -*-

(require-package 'elfeed)

(keymap-global-set "C-x w" #'elfeed)

(setq elfeed-feeds
      '("https://manateelazycat.github.io/feed.xml"
        "http://www.gcores.com/rss"
        "http://www.yystv.cn/rss/feed"
        "https://dontpanic.blog/feed/"
        ))

(provide 'init-elfeed)
