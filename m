Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418821;
	b=MOQgZxqRphvwB9rrOWvZbG6OuIktlSmZEiqGhI1p6b9KglXvbRl9ODGTi1w2wz7lIAEg
	 Z+2GY+0v5lRqAxxBA7ycZ+2FQaosnj1d+sDZQDwuio7w9pBvXXNZ5hYzlP/ndlbXFDfBN
	 IUhqX1SU9tyLDU2BVG4xRwKyTedvdalbyOPMu51zpfXXMHgyXdNn3605UO16HcHxOCgjG
	 iN7DXHvonvAg9xRJQ/bK4tc15IYrQqqW5t9PJiHipv6YmqGFpghuBMvzh/8HAnx7ZS+SN
	 qKF6jGeO8zx/fImi8EJU8jWtSwcnllClZQ9PPeJkHSUy2QrFMMuKr9NAbIlB6gJuHzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418821;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=FDwsx3C58GXMUCsqZwsBI4ZKiYwPoQ6uX1/L6p5sKBM=;
	b=eeC1EcprMASO+asKqFsCko6K0c+TG/wfa6emK9muIEzMGHAEeR5HCVWleAoM9FmJ9cxK
	 KZc6Og9Wn5O15wq22Ez06N/EczBauY/qYNcLCQCs3irjuY/dB3Bp8O6H0h1oOLZlZEDgI
	 u64iLD96c6kg1TEZbAP3stN/ITkQYBJXw80I0xpWnQPipihU1N36YA9RGLrQFU5SFMRlw
	 TJf+0g25aRzhimnDOJjyWJqNeW3vfBYU5Z1QarIy8pu9o2qfJvjHCOh+Jsq/QyaOXG7Bd
	 hssYOCpAfWlfBzpdtaqC3g/GTEVUUChnzV19woV+qolXRrE2RRNlo7hblrxcW0HScdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b="ng/jDB/M";
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F5F7606A322
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F5F7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=ng/jDB/M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=FDwsx3C58GXMUCsqZwsBI4ZKiYwPoQ6uX1/L6p5sKBM=; b=ng/jDB/MGaY+NOBnqapzUjRuLB
	llxSCjmy5hZHJKcRr3oPGE49KgYFSEzWs6WMSl2D9j3qBAK5xEZvAt+lziGglr4/iR0m/vFAThd/p
	QNGm1nRHiTKKjVpXrZh7zYD5xXB3Zgf35Rz4zpr8k79HzTcY0VHCT2ajBIjGLy1esKiS3ne5CS829
	E+n/Hubj1YK5+7pMvFRxcCwZmoTc0fcPo2VgNq4ri/r3mxPB0PEaLmB5w6kQnNmlfH2OoJQ2l7cGz
	GQXZvRveIXClKc7LsELVfsgFknb+OICdYf7VewwTpGxdGUzHbNF4K9sWM6crG83twS5cyPHFTMg8/
	N+7pueWw==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmk3-0000000BFTK-1Xvq
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:00:19 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 03/41] vpn-settings: add storage root, state dir, fs perms and umask to settings
Date: Wed, 16 Dec 2026 12:58:35 +0200
Message-ID: <20261216105953.1634433-4-jussi.laakkonen@jolla.com>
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
 Message-ID: 20261216105953.1634433-4-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

Add storage root path, state directory, filesystem permissions and umask
to VPN settings. The permissions are following chmod octal number format:
 - StorageRoot            = root for daemon storage
 - StateDirectory         = the state directory for the daemon to use
 - StorageDirPermissions  = permissions in octal form for dirs
 - StorageFilePermissions = permissions in octal form for files
 - Umask                  = umask in octal form
---
 vpn/vpn-settings.c | 81 +++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 80 insertions(+), 1 deletion(-)

diff --git a/vpn/vpn-settings.c b/vpn/vpn-settings.c
index e78e5019..f3e42852 100644
--- a/vpn/vpn-settings.c
+++ b/vpn/vpn-settings.c
@@ -32,17 +32,31 @@
 #include "vpn.h"
 
 #define DEFAULT_INPUT_REQUEST_TIMEOUT 300 * 1000
-#define PLUGIN_CONFIGDIR CONFIGDIR "/vpn-plugin"
+#define DEFAULT_STORAGE_DIR_PERMISSIONS (0700)
+#define DEFAULT_STORAGE_FILE_PERMISSIONS (0600)
+#define DEFAULT_UMASK (0077)
+
+#define PLUGIN_CONFIGDIR "vpn-plugin"
 #define VPN_GROUP "DACPrivileges"
 
 static struct {
 	unsigned int timeout_inputreq;
+	char *storage_root;
+	char *state_dir;
+	mode_t storage_dir_permissions;
+	mode_t storage_file_permissions;
+	mode_t umask;
 	char *binary_user;
 	char *binary_group;
 	char **binary_supplementary_groups;
 	char **system_binary_users;
 } connman_vpn_settings  = {
 	.timeout_inputreq		= DEFAULT_INPUT_REQUEST_TIMEOUT,
+	.storage_root			= NULL,
+	.state_dir			= NULL,
+	.storage_dir_permissions	= DEFAULT_STORAGE_DIR_PERMISSIONS,
+	.storage_file_permissions	= DEFAULT_STORAGE_FILE_PERMISSIONS,
+	.umask				= DEFAULT_UMASK,
 	.binary_user			= NULL,
 	.binary_group			= NULL,
 	.binary_supplementary_groups	= NULL,
@@ -57,6 +71,35 @@ struct vpn_plugin_data {
 
 GHashTable *plugin_hash = NULL;
 
+const char *vpn_settings_get_state_dir()
+{
+	return connman_vpn_settings.state_dir ?
+				connman_vpn_settings.state_dir :
+				DEFAULT_VPN_STATEDIR;
+}
+
+const char *__vpn_settings_get_storage_root()
+{
+	return connman_vpn_settings.storage_root ?
+				connman_vpn_settings.storage_root :
+				DEFAULT_STORAGE_ROOT;
+}
+
+mode_t __vpn_settings_get_storage_dir_permissions()
+{
+	return connman_vpn_settings.storage_dir_permissions;
+}
+
+mode_t __vpn_settings_get_storage_file_permissions()
+{
+	return connman_vpn_settings.storage_file_permissions;
+}
+
+mode_t __vpn_settings_get_umask()
+{
+	return connman_vpn_settings.umask;
+}
+
 bool vpn_settings_is_system_user(const char *user)
 {
 	struct passwd *pwd;
@@ -161,6 +204,29 @@ static char **get_string_list(GKeyFile *config, const char *group,
 	return str;
 }
 
+static gboolean get_perm(GKeyFile *config, const char *group,
+		const char *key, mode_t *perm)
+{
+	gboolean ok = FALSE;
+	char *str = g_key_file_get_string(config, group, key, NULL);
+	if (str) {
+		/*
+		 * Some people are thinking that # is a comment
+		 * anywhere on the line, not just at the beginning
+		 */
+		unsigned long val;
+		char *comment = strchr(str, '#');
+		if (comment) *comment = 0;
+		val = strtoul(g_strstrip(str), NULL, 0);
+		if (val > 0 && !(val & ~0777UL)) {
+			*perm = (mode_t)val;
+			ok = TRUE;
+		}
+		g_free(str);
+	}
+	return ok;
+}
+
 static void parse_config(GKeyFile *config, const char *file)
 {
 	const char *group = "General";
@@ -179,6 +245,17 @@ static void parse_config(GKeyFile *config, const char *file)
 
 	g_clear_error(&error);
 
+	connman_vpn_settings.storage_root = get_string(config, group,
+						"StorageRoot");
+	connman_vpn_settings.state_dir = get_string(config, group,
+						"StateDirectory");
+
+	get_perm(config, group, "StorageDirPermissions",
+				&connman_vpn_settings.storage_dir_permissions);
+	get_perm(config, group, "StorageFilePermissions",
+				&connman_vpn_settings.storage_file_permissions);
+	get_perm(config, group, "Umask", &connman_vpn_settings.umask);
+
 	connman_vpn_settings.binary_user = get_string(config, VPN_GROUP,
 						"User");
 	connman_vpn_settings.binary_group = get_string(config, VPN_GROUP,
@@ -302,6 +379,8 @@ int __vpn_settings_init(const char *file)
 
 void __vpn_settings_cleanup()
 {
+	g_free(connman_vpn_settings.storage_root);
+	g_free(connman_vpn_settings.state_dir);
 	g_free(connman_vpn_settings.binary_user);
 	g_free(connman_vpn_settings.binary_group);
 	g_strfreev(connman_vpn_settings.binary_supplementary_groups);
-- 
2.47.3

