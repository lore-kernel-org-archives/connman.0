Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419116;
	b=io7bVoTdJQivTEK7fndn+tFdRl2AUe2Sn1p0HresPxvzGxzaiuvy7agxLGwCyN5s20FL
	 D4YMXGLOy1VtYdOCqasCF7RAbTutibZp130CS41g6BmBzrzjVJOO+dJgykQGl1CPXrqp9
	 hlQEU6y35rtey4CvncVC7ztZ9Y38D39fePkAgfwWfQAkuqlO0+43wl8pJApKQQwsG4vBJ
	 e4l/6n6Ipw6KhNen++h3vfv4awRSEmCKzxTv86GdbSyeJwD/wmSFb9hSghows/6CDlEwR
	 n1xDKloGzPkvMuFfoXENFhzP3ysn0Hkuz8a4hBhxurPsXnY0nhwVJzHiT7r9R76zaIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419116;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=EwemG/J9fC5DCw256PriDMJBZEG19o2/1OYfm1CfMnU=;
	b=Id8QyLe/4zchZwKSod6PreVBj0jZVer8Kf354eVkjvGJoyMaflq4KWoXjD3C0On5nnqz
	 xd8rbrp9IYimlY9EasHyvN4ZQ5O5zWwZJ/XGsP30pJlf4JvBahPtOoJg8y9drZTJk3ndb
	 V4IZ2w363+zjQ0McSIhMfLE3ZE6T4mGqXp7V0MQzyO8ibm9SBUDn6KcfA+uph6Bs89x1M
	 JooqeOTzI5kggttFTFLfm0bPFlHGNipelxlxkYl/TOTXb6wHQkZAZeadiAEpDlx2uXz2x
	 YilsJZu4N0J9GIyG/LwROuZvmnrlAcnjVr3SNKG+1VDOoNRb9/zKmDO8hDLX82S34ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=yAsM13IO;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 840E7606A331
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 840E7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=yAsM13IO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=EwemG/J9fC5DCw256PriDMJBZEG19o2/1OYfm1CfMnU=; b=yAsM13IOjgDgRtL056ftVbwnBJ
	X+rb7Cwcub13PxV6qgR9RIW2I2r7poc6sor951QeF79xhnVE4oWOOGNgBKiJ0wLj3Hur4osY8etkt
	BiUYPN9DEtdKMkYY9Xd0Jo5UMml7xD+uTCLfENiV5pywRawQ3NXFVq23wQ0BYMdUKXpQiZg0Ivh9I
	DfMvoprgJCHkAl2xA3y+RiVO78aqEukTShVmHTckq1r5PM5BL9pv56lL8mvqAlGfU37puQtNNYYCo
	6GdHA0/fbcWXmePqWuNhdMSB7aGD5T2b0e/R7f3uQiT/99F1R0mgHW80aWx4xjTsjETLOn73vuNhD
	FQ8JYtRA==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmot-0000000BFTK-02Im
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:05:15 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 33/41] main: Add support for UserStorage path configuration
Date: Wed, 16 Dec 2026 12:59:05 +0200
Message-ID: <20261216105953.1634433-34-jussi.laakkonen@jolla.com>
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
 X-Symbol: BAYES_HAM(-3.00); Message probably ham, probability:  [99.98%]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: RCPT_COUNT_ONE(0.00); One recipient [1]
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-34-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

Read "UserStorage" from the configuration file and use it for storage
initialization as path for user specific data when multiuser is enabled.
Use the default build time path for both storage root and user storage
when omitted from configuration file.

Always allocate StorageRoot when missing in config file. Use defaults
for StorageRoot and UserStorage when the config file is missing.
---
 src/main.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/src/main.c b/src/main.c
index f8ab4ecf..989bbe11 100644
--- a/src/main.c
+++ b/src/main.c
@@ -126,6 +126,7 @@ static struct {
 	mode_t storage_dir_permissions;
 	mode_t storage_file_permissions;
 	mode_t umask;
+	char *user_storage_dir;
 	bool enable_6to4;
 	char *vendor_class_id;
 	bool enable_online_check;
@@ -210,6 +211,7 @@ static struct {
 #define CONF_STORAGE_ROOT_PERMISSIONS   "StorageRootPermissions"
 #define CONF_STORAGE_DIR_PERMISSIONS    "StorageDirPermissions"
 #define CONF_STORAGE_FILE_PERMISSIONS   "StorageFilePermissions"
+#define CONF_USER_STORAGE_DIR           "UserStorage"
 #define CONF_UMASK                      "Umask"
 #define CONF_ENABLE_6TO4                "Enable6to4"
 #define CONF_VENDOR_CLASS_ID            "VendorClassID"
@@ -253,6 +255,7 @@ static const char *supported_options[] = {
 	CONF_STORAGE_ROOT_PERMISSIONS,
 	CONF_STORAGE_DIR_PERMISSIONS,
 	CONF_STORAGE_FILE_PERMISSIONS,
+	CONF_USER_STORAGE_DIR,
 	CONF_UMASK,
 	CONF_ENABLE_6TO4,
 	CONF_VENDOR_CLASS_ID,
@@ -510,6 +513,11 @@ static void parse_config(GKeyFile *config, const char *file)
 			g_strdup(DEFAULT_ONLINE_CHECK_IPV6_URL);
 		connman_settings.online_check_interval_style =
 			g_strdup(DEFAULT_ONLINE_CHECK_INTERVAL_STYLE);
+
+		connman_settings.storage_root = g_strdup(DEFAULT_STORAGE_ROOT);
+		connman_settings.user_storage_dir =
+			g_strdup(DEFAULT_USER_STORAGE);
+
 		return;
 	}
 
@@ -672,7 +680,19 @@ static void parse_config(GKeyFile *config, const char *file)
 	g_clear_error(&error);
 
 	connman_settings.storage_root = __connman_config_get_string(config,
-				GENERAL_GROUP, CONF_STORAGE_ROOT, NULL);
+				GENERAL_GROUP, CONF_STORAGE_ROOT, &error);
+	if (error)
+		connman_settings.storage_root = g_strdup(DEFAULT_STORAGE_ROOT);
+
+	g_clear_error(&error);
+
+	connman_settings.user_storage_dir = __connman_config_get_string(config,
+				GENERAL_GROUP, CONF_USER_STORAGE_DIR, &error);
+	if (error)
+		connman_settings.user_storage_dir =
+						g_strdup(DEFAULT_USER_STORAGE);
+
+	g_clear_error(&error);
 
 	parse_perm(config, GENERAL_GROUP, CONF_STORAGE_ROOT_PERMISSIONS,
 				&connman_settings.storage_root_permissions);
@@ -1308,10 +1328,11 @@ int main(int argc, char *argv[])
 	if (!option_config)
 		config_init(CONFIGMAINFILE);
 	else
-		config_init(option_config);;
+		config_init(option_config);
 
 	__connman_inotify_init();
 	__connman_storage_init(connman_settings.storage_root,
+				connman_settings.user_storage_dir,
 				connman_settings.storage_dir_permissions,
 				connman_settings.storage_file_permissions);
 
@@ -1450,6 +1471,8 @@ int main(int argc, char *argv[])
 	g_free(connman_settings.online_check_ipv4_url);
 	g_free(connman_settings.online_check_ipv6_url);
 	g_free(connman_settings.localtime);
+	g_free(connman_settings.storage_root);
+	g_free(connman_settings.user_storage_dir);
 
 	g_free(option_debug);
 	g_free(option_wifi);
-- 
2.47.3

