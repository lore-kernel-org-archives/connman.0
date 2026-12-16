Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418886;
	b=UxSgKnTYu+2bQ0nFdxFBYedKYztDiCklluHGwUq8nKLmWtnykR5cGh+QHlJfITOQBsqQ
	 lrhDrxKDg421uASAulnCJIpjch9yBklhuPmZmZ2W/XQmRcCENkbPPsuCJ4LEuXf8/rFDs
	 GLzYYKfljGC8gt84F4EZDxPbyPbbw4Dg94HlkBv+fN0afC6F4AofQJFgJz+2ua9M3OvJS
	 h0XJxZbWUkcw6/HPFIRdDLixhKJBuXkhvI8EXSUoyjUEZOJCcid6QWETrCjDvGfJULZZb
	 VZ1FIdW22OMpFwPypEq5z2yBxZCUT4Q52U9kzrD8fqZdv8Y26pwsiMIaTxUOkLgf1IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418886;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=qTkE4u9q+SWe9PCye7p6RjWXEXp8NhMBrejmaltSUnE=;
	b=v54VECAtcx6BPPmKTDsDWY9yMMbCR4vGyk9aaxQs7mIIt1c4cmnzbqfvKDsBFYXXj6k+
	 cEXTjMrZX7uOWtndeYfxvYWjFfl9BA5xzQIeBNSP7ELrNp1LuytDJEvtqSgsF839VIsE0
	 BKy8Iwg8AxJisMkg3lLi7P82eOutdtNMCw3iz4TVCADf9kmF+SXqaTagFF6FHtZ8aT1el
	 /EHMcZZCqI8E4P/I2N9CBAVdBk5MwQZxWooMfexKqzl7xvrf5SNueW/jTRsnrl4JS5O8L
	 fDCUyPdq9095L8JJqTWVA+INKA04B+auACfJQCsjlMmOL/cPgwW3AXvVuSnRJ8WGenQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=KE8qBZDn;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0091C606A31F
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:01:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0091C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=KE8qBZDn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=qTkE4u9q+SWe9PCye7p6RjWXEXp8NhMBrejmaltSUnE=; b=KE8qBZDn+0b6pvKLOMB8w38lvX
	457BqxEsu/KFr+H7R1lkXQlVNSCm2PpVczjqw7/u5qOWHzdPCGVpz4BsS5vh+/RFLevU057j2FPG0
	OYViCchq/7/Zg1f/XDbVY1EjilQSlyeaF1YPqm4NTX9CBCzYwWmzrUTVOC8ckKEyAot4b06aIVGjI
	SQvYxSJ3Te7W4puU+36VYI9UgeCBRPg89qIwdwfNiaAFE540IMHXbDWr7oP8Qen9hIRujYKfadnRf
	i7zwQGJxqepxmBBCIVj62D7JBmD1Q32TCVAxwsJi92ysJ+FYgCK7yLqGgrI2O3jqm2Fl80uKTLgUN
	G9Hv+Wmg==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdml6-0000000BFTK-0hBu
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:01:24 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 19/41] vpn-config: Return correct VPN dir in get_dir() and constify it.
Date: Wed, 16 Dec 2026 12:58:51 +0200
Message-ID: <20261216105953.1634433-20-jussi.laakkonen@jolla.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216105953.1634433-1-jussi.laakkonen@jolla.com>
References: <20261216105953.1634433-1-jussi.laakkonen@jolla.com>
X-Mailing-List: connman@lists.linux.dev
List-Id: <connman.lists.linux.dev>
List-Post: <mailto:connman@lists.linux.dev>
List-Help: <mailto:connman+help@lists.linux.dev>
List-Subscribe: <mailto:connman+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:connman+unsubscribe@lists.linux.dev>
List-Owner: <mailto:connman+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-Score: -1.6 (-)
X-Rspam-Report: Action: no action
 Symbol: RCVD_TLS_ALL(0.00)
 Symbol: FROM_HAS_DN(0.00)
 Symbol: FROM_EQ_ENVFROM(0.00)
 Symbol: MID_CONTAINS_FROM(1.00)
 Symbol: LOCAL_OUTBOUND(0.00)
 Symbol: TO_DN_NONE(0.00)
 Symbol: TO_MATCH_ENVRCPT_ALL(0.00)
 Symbol: MIME_GOOD(-0.10)
 Symbol: BAYES_HAM(-3.00)
 Symbol: RCVD_VIA_SMTP_AUTH(0.00)
 Symbol: ARC_NA(0.00)
 Symbol: ASN(0.00)
 Symbol: RCVD_COUNT_ONE(0.00)
 Symbol: MIME_TRACE(0.00)
 Symbol: RCPT_COUNT_ONE(0.00)
 Symbol: KAPSI_OUTBOUND(0.00)
 Symbol: R_MISSING_CHARSET(0.50)
 X-Symbol: RCVD_TLS_ALL(0.00); All hops used encrypted transports
 X-Symbol: FROM_HAS_DN(0.00); From header has a display name
 X-Symbol: FROM_EQ_ENVFROM(0.00); From address is the same as the envelope
 X-Symbol: MID_CONTAINS_FROM(1.00); Message-ID contains From address
 X-Symbol: LOCAL_OUTBOUND(0.00); Mail from local to external domain
 X-Symbol: TO_DN_NONE(0.00); None of the recipients have display names
 X-Symbol: TO_MATCH_ENVRCPT_ALL(0.00); All of the recipients match the envelope
 X-Symbol: MIME_GOOD(-0.10); Known content-type [text/plain]
 X-Symbol: BAYES_HAM(-3.00); Message probably ham, probability:  [100.00%]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: RCPT_COUNT_ONE(0.00); One recipient [1]
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-20-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

When user dir is in use return that to provide correct path for configs.
Change the function to return const char* as there is no need to
allocate a new variable at each call.
---
 vpn/vpn-config.c | 23 ++++++++---------------
 1 file changed, 8 insertions(+), 15 deletions(-)

diff --git a/vpn/vpn-config.c b/vpn/vpn-config.c
index 965b75ef..ada9d9fc 100644
--- a/vpn/vpn-config.c
+++ b/vpn/vpn-config.c
@@ -315,7 +315,8 @@ static void check_keys(GKeyFile *keyfile, const char *group,
 	g_strfreev(avail_keys);
 }
 
-static int load_config(struct vpn_config *config, char *path, enum what action)
+static int load_config(struct vpn_config *config, const char *path,
+							enum what action)
 {
 	GKeyFile *keyfile;
 	gsize length;
@@ -407,15 +408,15 @@ static bool validate_ident(const char *ident)
 	return true;
 }
 
-static char *get_dir(void)
+static const char *get_dir(void)
 {
-	return g_strdup_printf("%s", VPN_STORAGEDIR);
+	return USER_VPN_STORAGEDIR ? USER_VPN_STORAGEDIR : VPN_STORAGEDIR;
 }
 
 static int read_configs(void)
 {
 	GDir *dir;
-	char *path = get_dir();
+	const char *path = get_dir();
 
 	DBG("path %s", path);
 
@@ -455,8 +456,6 @@ static int read_configs(void)
 		g_dir_close(dir);
 	}
 
-	g_free(path);
-
 	return 0;
 }
 
@@ -493,7 +492,7 @@ static void config_notify_handler(struct inotify_event *event,
 
 	if (event->mask & (IN_MODIFY | IN_MOVED_TO)) {
 		struct vpn_config *config;
-		char *path = get_dir();
+		const char *path = get_dir();
 
 		config = g_hash_table_lookup(config_table, ident);
 		if (config) {
@@ -515,14 +514,12 @@ static void config_notify_handler(struct inotify_event *event,
 			if (config)
 				load_config(config, path, ADD);
 		}
-
-		g_free(path);
 	}
 }
 
 int __vpn_config_init(void)
 {
-	char *dir = get_dir();
+	const char *dir = get_dir();
 
 	DBG("");
 
@@ -531,14 +528,12 @@ int __vpn_config_init(void)
 
 	connman_inotify_register(dir, config_notify_handler, NULL, NULL);
 
-	g_free(dir);
-
 	return read_configs();
 }
 
 void __vpn_config_cleanup(void)
 {
-	char *dir = get_dir();
+	const char *dir = get_dir();
 
 	DBG("");
 
@@ -546,8 +541,6 @@ void __vpn_config_cleanup(void)
 
 	connman_inotify_unregister(dir, config_notify_handler, NULL);
 
-	g_free(dir);
-
 	g_hash_table_destroy(config_table);
 	config_table = NULL;
 
-- 
2.47.3

