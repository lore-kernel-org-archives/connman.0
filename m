Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418826;
	b=QN7zWtFusMRDazfWGu48zonbMsbkZRLaOxsDDQ77vwQW40WCt7ufB2Ld2f3xKV6iD0q/
	 rJSCrBXPqwHpR/QREtjI0XmIFe2GovqC5ZI7o0ru6URYWguD/Y7d8KEOx4y2HCfmxqo9s
	 xjsIeIYLAfKGDhqLbz5NpSkZS9URA3Eds0r2DgLVjuYCI2oX4vLzYo2o1O9UWqrnkLbX8
	 mp0ThocKR0JEDxERQ41zl3ge0kfFvKZmMyzQ/ALTu5RmVh2J/lwbPd6fBwNFe5+2x438j
	 BmaA5JE/C8Wa1dQq+pbCvTS1a2m2G9+qytMkvZI9EQNpHEqLZMd1l3yirkK8zlyk7zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418826;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=+SJi+8JjYX21XE6Gr1foC9fyl1lFSI/5bTXhuT7ri8A=;
	b=3GmPaK5v8dm6HG5Pt68makQJ+gwpJpubujsv2qfsQMDpVio6MDQY8x4Md5UHH03ezQVN
	 MlKSJENnHCmOH2Ow7Uo3ZbGCgGcDAf1PBeSeSNHYW/5knuc3gnwSTF+G3ZsfLlRyQwyvE
	 I4WQvVA4/6Brh4ndNZrmkBJXAXV6+pS6T0j7FV8OUjSOlp5FEsmoqgcrY5BYFt1lxsRkE
	 PKk00pHuoi80Kbc6n92HqEDMFEg5YrTz5qslmwZop0u1NTAxeZTlAqRmJzab2NKOwtKB1
	 dM/9AVIb1b+8LEwIdSIx8xQSaHYl5zVYG4WgQ8B6B+k1bnRh2K9JQ3wj589j0s+0TqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=sq72Ckns;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C173606A322
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C173606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=sq72Ckns
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=+SJi+8JjYX21XE6Gr1foC9fyl1lFSI/5bTXhuT7ri8A=; b=sq72Ckns95WNb/7ir+IJ58NoY6
	1PNOGglxnRff9DcRHk2OK+/g9k7T7Df5y1wWjscDxq13xznnBVNRehOtpzI21Us8YaLjS/LSZ7kRm
	hyHij3pzLbnl8AIiODKuGtKnL1xE3cnn+9A0Uc4vUhG1mm6HvQKgWgJ/s6MwfWM5T73GpmTpV0LTJ
	FAI3RefJgVj5+cRHI+l9qejm7zya4gzt3AEywuHVBVybwV89eLlV7cTrlBDc8Pgx1pQ8PxfrqYQg4
	krO3dALqBD0LDZXyYOlKR5gAgPet/bxAZhbu6YyvsNV6kplCiJUyTiARThETBeghVOI+lYUk5DfaH
	0AGUaBkg==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmk8-0000000BFTK-1obT;
	Wed, 16 Dec 2026 13:00:24 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Cc: jussi.laakkonen@jolla.com
Subject: [PATCH 04/41] storage: Add use filesystem permissions read from config
Date: Wed, 16 Dec 2026 12:58:36 +0200
Message-ID: <20261216105953.1634433-5-jussi.laakkonen@jolla.com>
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
 Symbol: RCPT_COUNT_TWO(0.00)
 Symbol: BAYES_HAM(-3.00)
 Symbol: RCVD_VIA_SMTP_AUTH(0.00)
 Symbol: ARC_NA(0.00)
 Symbol: ASN(0.00)
 Symbol: RCVD_COUNT_ONE(0.00)
 Symbol: MIME_TRACE(0.00)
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
 X-Symbol: RCPT_COUNT_TWO(0.00); Two recipients [2]
 X-Symbol: BAYES_HAM(-3.00); Message probably ham, probability:  [100.00%]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-5-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

From: jussi.laakkonen@jolla.com

Use the filesystem permissions read from config for storage
initialization. Use these when creating dirs and files, also at daemon
startup. Define new config values, permissions are following chmod octal
number format:
 - StorageRoot            = root for daemon storage
 - StateDirectory         = the state directory for the daemon to use
 - StorageDirPermissions  = permissions in octal form for dirs
 - StorageFilePermissions = permissions in octal form for files
 - Umask                  = umask in octal form

Co-authored-by: Jussi Laakkonen <jussi.laakkonen@jolla.com>
---
 src/connman.h | 11 +++++++-
 src/main.c    | 70 ++++++++++++++++++++++++++++++++++++++++++++++++---
 src/storage.c | 49 +++++++++++++++++++++++++++++++++---
 vpn/main.c    | 42 +++++++++++++------------------
 4 files changed, 139 insertions(+), 33 deletions(-)

diff --git a/src/connman.h b/src/connman.h
index 78c610a8..3b9a3c3c 100644
--- a/src/connman.h
+++ b/src/connman.h
@@ -284,7 +284,16 @@ int __connman_resolvfile_remove(int index, const char *domain, const char *serve
 int __connman_resolver_redo_servers(int index);
 int __connman_resolver_set_mdns(int index, bool enabled);
 
-int __connman_storage_init(void);
+#define STORAGEDIR __connman_storage_dir()
+#define VPN_STORAGEDIR __connman_vpn_storage_dir()
+#define STORAGE_DIR_MODE __connman_storage_dir_mode()
+#define STORAGE_FILE_MODE __connman_storage_file_mode()
+
+const char *__connman_storage_dir(void);
+const char *__connman_vpn_storage_dir(void);
+int __connman_storage_dir_mode(void);
+int __connman_storage_file_mode(void);
+int __connman_storage_init(const char *root, int dir_mode, int file_mode);
 void __connman_storage_cleanup(void);
 GKeyFile *__connman_storage_open_global(void);
 GKeyFile *__connman_storage_load_global(void);
diff --git a/src/main.c b/src/main.c
index e0b495e7..7499a2ac 100644
--- a/src/main.c
+++ b/src/main.c
@@ -43,6 +43,9 @@
 
 #define DEFAULT_INPUT_REQUEST_TIMEOUT (120 * 1000)
 #define DEFAULT_BROWSER_LAUNCH_TIMEOUT (300 * 1000)
+#define DEFAULT_STORAGE_DIR_PERMISSIONS (0700)
+#define DEFAULT_STORAGE_FILE_PERMISSIONS (0600)
+#define DEFAULT_UMASK (0077)
 
 #define DEFAULT_ONLINE_CHECK_IPV4_URL "http://ipv4.connman.net/online/status.html"
 #define DEFAULT_ONLINE_CHECK_IPV6_URL "http://ipv6.connman.net/online/status.html"
@@ -117,6 +120,10 @@ static struct {
 	bool single_tech;
 	char **tethering_technologies;
 	bool persistent_tethering_mode;
+	char *storage_root;
+	mode_t storage_dir_permissions;
+	mode_t storage_file_permissions;
+	mode_t umask;
 	bool enable_6to4;
 	char *vendor_class_id;
 	bool enable_online_check;
@@ -153,6 +160,9 @@ static struct {
 	.single_tech = false,
 	.tethering_technologies = NULL,
 	.persistent_tethering_mode = false,
+	.storage_dir_permissions = DEFAULT_STORAGE_DIR_PERMISSIONS,
+	.storage_file_permissions = DEFAULT_STORAGE_FILE_PERMISSIONS,
+	.umask = DEFAULT_UMASK,
 	.enable_6to4 = false,
 	.vendor_class_id = NULL,
 	.enable_online_check = true,
@@ -191,6 +201,10 @@ static struct {
 #define CONF_SINGLE_TECH                "SingleConnectedTechnology"
 #define CONF_TETHERING_TECHNOLOGIES      "TetheringTechnologies"
 #define CONF_PERSISTENT_TETHERING_MODE  "PersistentTetheringMode"
+#define CONF_STORAGE_ROOT               "StorageRoot"
+#define CONF_STORAGE_DIR_PERMISSIONS    "StorageDirPermissions"
+#define CONF_STORAGE_FILE_PERMISSIONS   "StorageFilePermissions"
+#define CONF_UMASK                      "Umask"
 #define CONF_ENABLE_6TO4                "Enable6to4"
 #define CONF_VENDOR_CLASS_ID            "VendorClassID"
 #define CONF_ENABLE_ONLINE_CHECK        "EnableOnlineCheck"
@@ -228,6 +242,10 @@ static const char *supported_options[] = {
 	CONF_SINGLE_TECH,
 	CONF_TETHERING_TECHNOLOGIES,
 	CONF_PERSISTENT_TETHERING_MODE,
+	CONF_STORAGE_ROOT,
+	CONF_STORAGE_DIR_PERMISSIONS,
+	CONF_STORAGE_FILE_PERMISSIONS,
+	CONF_UMASK,
 	CONF_ENABLE_6TO4,
 	CONF_VENDOR_CLASS_ID,
 	CONF_ENABLE_ONLINE_CHECK,
@@ -429,6 +447,29 @@ static void online_check_settings_log(void)
 		connman_settings.online_check_successes_threshold);
 }
 
+static gboolean parse_perm(GKeyFile *config, const char *group,
+					const char *key, mode_t *perm)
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
 	GError *error = NULL;
@@ -621,6 +662,17 @@ static void parse_config(GKeyFile *config, const char *file)
 
 	g_clear_error(&error);
 
+	connman_settings.storage_root = __connman_config_get_string(config,
+				GENERAL_GROUP, CONF_STORAGE_ROOT, NULL);
+
+	parse_perm(config, GENERAL_GROUP, CONF_STORAGE_DIR_PERMISSIONS,
+				&connman_settings.storage_dir_permissions);
+
+	parse_perm(config, GENERAL_GROUP, CONF_STORAGE_FILE_PERMISSIONS,
+				&connman_settings.storage_file_permissions);
+
+	parse_perm(config, GENERAL_GROUP, CONF_UMASK, &connman_settings.umask);
+
 	boolean = __connman_config_get_bool(config, GENERAL_GROUP,
 					CONF_ENABLE_6TO4, &error);
 	if (!error)
@@ -1230,13 +1282,23 @@ int main(int argc, char *argv[])
 
 	__connman_dbus_init(conn);
 
-	__connman_inotify_init();
-	__connman_storage_init();
-
 	if (!option_config)
 		config_init(CONFIGMAINFILE);
 	else
-		config_init(option_config);
+		config_init(option_config);;
+
+	__connman_inotify_init();
+	__connman_storage_init(connman_settings.storage_root,
+				connman_settings.storage_dir_permissions,
+				connman_settings.storage_file_permissions);
+
+	if (g_mkdir_with_parents(STORAGEDIR,
+			connman_settings.storage_dir_permissions) < 0) {
+		if (errno != EEXIST)
+			perror("Failed to create storage directory");
+	}
+
+	umask(connman_settings.umask);
 
 	__connman_util_init();
 	__connman_technology_init();
diff --git a/src/storage.c b/src/storage.c
index d3241874..80573f8c 100644
--- a/src/storage.c
+++ b/src/storage.c
@@ -485,6 +485,8 @@ static int storage_save(GKeyFile *keyfile, char *pathname)
 	gsize length = 0;
 	GError *error = NULL;
 	int ret = 0;
+	const mode_t perm = STORAGE_FILE_MODE;
+	const mode_t old_mask = umask(~perm & 0777);
 
 	data = g_key_file_to_data(keyfile, &length, NULL);
 
@@ -494,7 +496,17 @@ static int storage_save(GKeyFile *keyfile, char *pathname)
 		ret = -EIO;
 	}
 
+	if (ret == 0) {
+		ret = chmod(pathname, perm);
+		if (ret < 0) {
+			ret = -errno;
+			DBG("Failed to set permissions 0%o on %s: %s",
+					perm, pathname, strerror(errno));
+		}
+	}
+
 	g_free(data);
+	umask(old_mask);
 
 	return ret;
 }
@@ -641,7 +653,7 @@ int __connman_storage_save_service(GKeyFile *keyfile, const char *service_id)
 
 	/* If the dir doesn't exist, create it */
 	if (!g_file_test(dirname, G_FILE_TEST_IS_DIR)) {
-		if (mkdir(dirname, MODE) < 0) {
+		if (mkdir(dirname, STORAGE_DIR_MODE) < 0) {
 			if (errno != EEXIST) {
 				g_free(dirname);
 				return -errno;
@@ -832,9 +844,40 @@ gchar **__connman_storage_get_providers(void)
 	return result;
 }
 
-int __connman_storage_init(void)
+static char *storage_dir = NULL;
+static char *vpn_storage_dir = NULL;
+static int storage_dir_mode;
+static int storage_file_mode;
+
+const char *__connman_storage_dir(void)
 {
-	DBG("");
+	return storage_dir;
+}
+
+const char *__connman_vpn_storage_dir(void)
+{
+	return vpn_storage_dir;
+}
+
+int __connman_storage_dir_mode(void)
+{
+	return storage_dir_mode;
+}
+
+int __connman_storage_file_mode(void)
+{
+	return storage_file_mode;
+}
+
+int __connman_storage_init(const char *dir, int dir_mode, int file_mode)
+{
+	const char *root = dir ? dir : DEFAULT_STORAGE_ROOT;
+
+	DBG("%s 0%o 0%o", root, dir_mode, file_mode);
+	storage_dir = g_strconcat(root, "/connman", NULL);
+	vpn_storage_dir = g_strconcat(root, "/connman-vpn", NULL);
+	storage_dir_mode = dir_mode;
+	storage_file_mode = file_mode;
 	keyfile_init();
 	return 0;
 }
diff --git a/vpn/main.c b/vpn/main.c
index a2016729..1b8a9251 100644
--- a/vpn/main.c
+++ b/vpn/main.c
@@ -203,30 +203,6 @@ int main(int argc, char *argv[])
 		}
 	}
 
-	if (mkdir(VPN_STATEDIR, S_IRUSR | S_IWUSR | S_IXUSR |
-				S_IRGRP | S_IXGRP | S_IROTH | S_IXOTH) < 0) {
-		if (errno != EEXIST)
-			perror("Failed to create state directory");
-	}
-
-	/*
-	 * At some point the VPN stuff is migrated into VPN_STORAGEDIR
-	 * and this mkdir() call can be removed.
-	 */
-	if (mkdir(STORAGEDIR, S_IRUSR | S_IWUSR | S_IXUSR |
-				S_IRGRP | S_IXGRP | S_IROTH | S_IXOTH) < 0) {
-		if (errno != EEXIST)
-			perror("Failed to create storage directory");
-	}
-
-	if (mkdir(VPN_STORAGEDIR, S_IRUSR | S_IWUSR | S_IXUSR |
-				S_IRGRP | S_IXGRP | S_IROTH | S_IXOTH) < 0) {
-		if (errno != EEXIST)
-			perror("Failed to create VPN storage directory");
-	}
-
-	umask(0077);
-
 	main_loop = g_main_loop_new(NULL, FALSE);
 
 	signal = setup_signalfd();
@@ -255,7 +231,23 @@ int main(int argc, char *argv[])
 		__vpn_settings_init(option_config);
 
 	__connman_inotify_init();
-	__connman_storage_init();
+	__connman_storage_init(__vpn_settings_get_storage_root(),
+			__vpn_settings_get_storage_dir_permissions(),
+			__vpn_settings_get_storage_file_permissions());
+
+	if (g_mkdir_with_parents(VPN_STATEDIR,
+			__vpn_settings_get_storage_dir_permissions()) < 0) {
+		if (errno != EEXIST)
+			perror("Failed to create state directory");
+	}
+
+	if (g_mkdir_with_parents(VPN_STORAGEDIR,
+			__vpn_settings_get_storage_dir_permissions()) < 0) {
+		if (errno != EEXIST)
+			perror("Failed to create VPN storage directory");
+	}
+
+	umask(__vpn_settings_get_umask());
 
 	__connman_agent_init();
 	__vpn_provider_init();
-- 
2.47.3

