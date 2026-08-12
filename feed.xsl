<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="html" encoding="utf-8" indent="yes"/>
<xsl:template match="/">
<html lang="en">
<head>
<meta charset="utf-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1.0"/>
<title><xsl:value-of select="rss/channel/title"/></title>
<style>
body{font:16px/1.6 -apple-system,BlinkMacSystemFont,"Segoe UI",Helvetica,Arial,sans-serif;color:#111;background:#fff;margin:0;padding:0 20px}
.w{max-width:760px;margin:0 auto;padding:56px 0 80px}
h1{font-size:30px;letter-spacing:-.02em;margin:0 0 10px}
.lede{color:#555;margin:0 0 26px}
.note{background:#f4f4f2;border-left:4px solid #111;padding:14px 18px;margin:0 0 40px;font-size:14.5px}
code{font-family:ui-monospace,SFMono-Regular,Menlo,monospace;font-size:13.5px;background:#fff;border:1px solid #ddd;padding:2px 6px}
h2{font-size:19px;margin:34px 0 4px}
h2 a{color:#111;text-decoration:none;border-bottom:2px solid #d7f06a}
.d{font-family:ui-monospace,SFMono-Regular,Menlo,monospace;font-size:12px;text-transform:uppercase;letter-spacing:.1em;color:#777;margin:0 0 10px}
.body{color:#333;font-size:15px}
.body ul{padding-left:20px}
a{color:#111}
hr{border:0;border-top:1px solid #e3e3e3;margin:34px 0 0}
@media(prefers-color-scheme:dark){body{background:#111;color:#eee}h2 a,a{color:#eee}.note{background:#1c1c1c;border-color:#eee}.lede,.d{color:#aaa}.body{color:#ccc}code{background:#000;border-color:#444}hr{border-top-color:#333}}
</style>
</head>
<body><div class="w">
<h1><xsl:value-of select="rss/channel/title"/></h1>
<p class="lede"><xsl:value-of select="rss/channel/description"/></p>
<div class="note">
  <b>This is an RSS feed.</b> Paste this page's address —
  <code>https://stateofopensource.ai/feed.xml</code> — into a feed reader to be notified
  whenever a new edition of the report ships. Or
  <a href="https://stateofopensource.ai/changelog.html">read the changelog</a> instead.
</div>
<xsl:for-each select="rss/channel/item">
  <h2><a href="{link}"><xsl:value-of select="title"/></a></h2>
  <p class="d"><xsl:value-of select="pubDate"/></p>
  <div class="body"><xsl:value-of select="description" disable-output-escaping="yes"/></div>
  <hr/>
</xsl:for-each>
</div></body>
</html>
</xsl:template>
</xsl:stylesheet>
