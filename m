Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418814;
	b=qsJH83v+8zEAQgQRG3OYt7iH5Q3Ehg5Zsw9z04ZhTFhKNbIb7hKVMDJqyy38xU35hghf
	 qVHgO0lwDd1hQxbZOzW67dsryBsvGkEntzLxwTRjCbPmGaNyOqx9mHfUFC0yt1tudJsnZ
	 GaiikopxSBsv9dxPKCw+dsKZ74XWS0+m3kXwgcys7rxz4pIzrDWvaTWd5KJTZwu7IzmvV
	 neViP5nIBvVZ6aUiz35yj8xhquOZQ2IjkivbVkJ6txZmmUz6A2SHRwCotjV9kesHZR6As
	 lg2iK1pFVSxsOLgoLa7Qpv+pSm9A7MBKVcygRZep8oL9I+0KXWCDo8jVvwmWfPAUKBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418814;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=pTf8MOG60QE1KuP7XuvmdVbOSt6UdRsTBuJT69TqeAM=;
	b=Ks/+PfdxPMSy1r7GPXr+1MY1g7bsoPqo8T6k+1BkV6HmKETX6TNd5l6iXeoguZEuW/x/
	 rYmFetCKEzKNG9XM8qGBe6FeiL4ouStRS9QMD0c8EOx3bp3MmewAGrYNcTmqNi3y7jyGe
	 OJbPM+RuclAjjwqKiklSaLIWKJLC63STgm+LG6dxroIV86kL8MysjBkMWZAN+0w6CgY/+
	 fFa9ySmUTaiX+imf6TG4i9mOuhoA8TvBKnNNyj3VLI4BTa8CX77AaCzHAd0pWkt/FM1Oa
	 HvkWj2kH085balxigOSz00uiCOV2ZuIlLIaS/BSMvkCq4pt3XKX1r3Mj3+eIHNp4ZUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=yulVVqkp;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 732A1606A322
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 732A1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=yulVVqkp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=pTf8MOG60QE1KuP7XuvmdVbOSt6UdRsTBuJT69TqeAM=; b=yulVVqkp6LQHqy+8WJD/r3Ff85
	9hA1doxBo69JjL99DbwVwN2Jmu+YxbRHj6uXBdEZ8mehINBafyF/9p/+O7pfG0zNgyeT3O6mJmPYC
	6iE5W9E94lzW8M0EgAmkLxBf0lZKtXP3XL5enEbyRYBJzn7pDiUS34pg0xKD3MznB7v5DIRc7FD/S
	5iHFBjqNw86dK/5PMMT4iYHQBAoc/zHHNskY/4902zmqiPR0h/xDOekaFi8LS3KWWHrXQAHvgulhi
	wDlVJvTXT2hs823oFjMWiHGnLuTxFKY5ItZPxnQHpVxAt9hUCfAYQCGgvDWTv1iB1NL41Ge5JhnQ9
	o4ij1iVg==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmju-0000000BFTK-0Ci3;
	Wed, 16 Dec 2026 13:00:10 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Cc: Hannu Mallat <hannu.mallat@jollamobile.com>
Subject: [PATCH 01/41] storage: Add init and cleanup routines, cache service and provider info
Date: Wed, 16 Dec 2026 12:58:33 +0200
Message-ID: <20261216105953.1634433-2-jussi.laakkonen@jolla.com>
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
 Symbol: TEXT_WORDS_TRUNCATED(0.00)
 Symbol: FROM_HAS_DN(0.00)
 Symbol: FROM_EQ_ENVFROM(0.00)
 Symbol: RCVD_TLS_ALL(0.00)
 Symbol: MID_CONTAINS_FROM(1.00)
 Symbol: LOCAL_OUTBOUND(0.00)
 Symbol: TO_MATCH_ENVRCPT_ALL(0.00)
 Symbol: BAYES_HAM(-3.00)
 Symbol: MIME_GOOD(-0.10)
 Symbol: RCPT_COUNT_TWO(0.00)
 Symbol: RCVD_VIA_SMTP_AUTH(0.00)
 Symbol: ARC_NA(0.00)
 Symbol: ASN(0.00)
 Symbol: RCVD_COUNT_ONE(0.00)
 Symbol: MIME_TRACE(0.00)
 Symbol: TO_DN_SOME(0.00)
 Symbol: KAPSI_OUTBOUND(0.00)
 Symbol: R_MISSING_CHARSET(0.50)
 X-Symbol: TEXT_WORDS_TRUNCATED(0.00); A text part has more words than are processed [sampled=1]
 X-Symbol: FROM_HAS_DN(0.00); From header has a display name
 X-Symbol: FROM_EQ_ENVFROM(0.00); From address is the same as the envelope
 X-Symbol: RCVD_TLS_ALL(0.00); All hops used encrypted transports
 X-Symbol: MID_CONTAINS_FROM(1.00); Message-ID contains From address
 X-Symbol: LOCAL_OUTBOUND(0.00); Mail from local to external domain
 X-Symbol: TO_MATCH_ENVRCPT_ALL(0.00); All of the recipients match the envelope
 X-Symbol: BAYES_HAM(-3.00); Message probably ham, probability:  [100.00%]
 X-Symbol: MIME_GOOD(-0.10); Known content-type [text/plain]
 X-Symbol: RCPT_COUNT_TWO(0.00); Two recipients [2]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: TO_DN_SOME(0.00); Some of the recipients have display names
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-2-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

From: Hannu Mallat <hannu.mallat@jollamobile.com>

In preparation to storage optimization, add storage init and cleanup
routines that are to be called before storage is used.

Instead of browsing STORAGEDIR every time connman_storage_get_services
or connman_storage_get_providers is called, read directory contents
once into a cache that is updated based on inotify events.

Implemented a read cache for settings files, so that files are not needlessly
read and parsed every time some configuration values is needed. To keep things
simple, any modification of the file on disk will drop the corresponding cache
entry and on next access the file will be re-read.

In order for caching to work, replaced g_key_file_free() with g_key_file_unref()
overall.
---
 plugins/neard.c                |   2 +-
 plugins/session_policy_local.c |   4 +-
 plugins/wifi.c                 |  16 +-
 src/clock.c                    |   4 +-
 src/config.c                   |   2 +-
 src/connman.h                  |   2 +
 src/dhcpv6.c                   |   8 +-
 src/main.c                     |   9 +-
 src/service.c                  |  14 +-
 src/storage.c                  | 463 +++++++++++++++++++++++++++------
 src/technology.c               |   8 +-
 src/timeserver.c               |   4 +-
 tools/session-test.c           |   2 +-
 vpn/main.c                     |   3 +
 vpn/vpn-config.c               |   2 +-
 vpn/vpn-provider.c             |  14 +-
 16 files changed, 430 insertions(+), 127 deletions(-)

diff --git a/plugins/neard.c b/plugins/neard.c
index caaea853..c9019bc6 100644
--- a/plugins/neard.c
+++ b/plugins/neard.c
@@ -439,7 +439,7 @@ static int handle_wcs_data(const uint8_t *tlv_msg, int length)
 	ret = connman_config_provision_mutable_service(keyfile);
 
 out:
-	g_key_file_free(keyfile);
+	g_key_file_unref(keyfile);
 	free_wifi_sc(wsc);
 	return ret;
 }
diff --git a/plugins/session_policy_local.c b/plugins/session_policy_local.c
index 667c3e0e..4163bddc 100644
--- a/plugins/session_policy_local.c
+++ b/plugins/session_policy_local.c
@@ -409,7 +409,7 @@ err:
 	DBG("Unable to load %s: %s", pathname, error->message);
 	g_clear_error(&error);
 
-	g_key_file_free(*keyfile);
+	g_key_file_unref(*keyfile);
 	*keyfile = NULL;
 
 	return err;
@@ -648,7 +648,7 @@ static int load_file(const char *filename, struct policy_file *file)
 	if (err < 0)
 		g_slist_free_full(file->groups, cleanup_group);
 
-	g_key_file_free(keyfile);
+	g_key_file_unref(keyfile);
 
 	return err;
 }
diff --git a/plugins/wifi.c b/plugins/wifi.c
index 9ce7b5a3..6c2d84a1 100644
--- a/plugins/wifi.c
+++ b/plugins/wifi.c
@@ -1083,14 +1083,14 @@ static int get_hidden_connections(GSupplicantScanParams *scan_data)
 		value = g_key_file_get_boolean(keyfile,
 					services[i], "Hidden", NULL);
 		if (!value) {
-			g_key_file_free(keyfile);
+			g_key_file_unref(keyfile);
 			continue;
 		}
 
 		value = g_key_file_get_boolean(keyfile,
 					services[i], "Favorite", NULL);
 		if (!value) {
-			g_key_file_free(keyfile);
+			g_key_file_unref(keyfile);
 			continue;
 		}
 
@@ -1108,7 +1108,7 @@ static int get_hidden_connections(GSupplicantScanParams *scan_data)
 
 		g_free(ssid);
 		g_free(name);
-		g_key_file_free(keyfile);
+		g_key_file_unref(keyfile);
 	}
 
 	/*
@@ -1715,7 +1715,7 @@ static int get_latest_connections(int max_ssids,
 					services[i], "Favorite", NULL);
 		if (!str || g_strcmp0(str, "true")) {
 			g_free(str);
-			g_key_file_free(keyfile);
+			g_key_file_unref(keyfile);
 			continue;
 		}
 		g_free(str);
@@ -1724,7 +1724,7 @@ static int get_latest_connections(int max_ssids,
 					services[i], "AutoConnect", NULL);
 		if (!str || g_strcmp0(str, "true")) {
 			g_free(str);
-			g_key_file_free(keyfile);
+			g_key_file_unref(keyfile);
 			continue;
 		}
 		g_free(str);
@@ -1732,7 +1732,7 @@ static int get_latest_connections(int max_ssids,
 		str = g_key_file_get_string(keyfile,
 					services[i], "Modified", NULL);
 		if (!str) {
-			g_key_file_free(keyfile);
+			g_key_file_unref(keyfile);
 			continue;
 		}
 		util_iso8601_to_timeval(str, &modified);
@@ -1747,7 +1747,7 @@ static int get_latest_connections(int max_ssids,
 			entry = g_try_new(struct last_connected, 1);
 			if (!entry) {
 				g_sequence_free(latest_list);
-				g_key_file_free(keyfile);
+				g_key_file_unref(keyfile);
 				g_free(ssid);
 				return -ENOMEM;
 			}
@@ -1762,7 +1762,7 @@ static int get_latest_connections(int max_ssids,
 		} else
 			g_free(ssid);
 
-		g_key_file_free(keyfile);
+		g_key_file_unref(keyfile);
 	}
 
 	g_strfreev(services);
diff --git a/src/clock.c b/src/clock.c
index 54ac274a..5ea7d936 100644
--- a/src/clock.c
+++ b/src/clock.c
@@ -116,7 +116,7 @@ static void clock_properties_load(void)
 
 	g_free(str);
 
-	g_key_file_free(keyfile);
+	g_key_file_unref(keyfile);
 }
 
 static void clock_properties_save(void)
@@ -144,7 +144,7 @@ static void clock_properties_save(void)
 
 	__connman_storage_save_global(keyfile);
 
-	g_key_file_free(keyfile);
+	g_key_file_unref(keyfile);
 }
 
 enum time_updates __connman_clock_timeupdates(void)
diff --git a/src/config.c b/src/config.c
index bdeebe1b..f806a6d3 100644
--- a/src/config.c
+++ b/src/config.c
@@ -869,7 +869,7 @@ static int load_config(struct connman_config *config)
 			"configuration that can be provisioned!",
 			STORAGEDIR, config->ident);
 
-	g_key_file_free(keyfile);
+	g_key_file_unref(keyfile);
 
 	return 0;
 }
diff --git a/src/connman.h b/src/connman.h
index 7ebda7af..78c610a8 100644
--- a/src/connman.h
+++ b/src/connman.h
@@ -284,6 +284,8 @@ int __connman_resolvfile_remove(int index, const char *domain, const char *serve
 int __connman_resolver_redo_servers(int index);
 int __connman_resolver_set_mdns(int index, bool enabled);
 
+int __connman_storage_init(void);
+void __connman_storage_cleanup(void);
 GKeyFile *__connman_storage_open_global(void);
 GKeyFile *__connman_storage_load_global(void);
 int __connman_storage_save_global(GKeyFile *keyfile);
diff --git a/src/dhcpv6.c b/src/dhcpv6.c
index 0e6b1084..d98e62e6 100644
--- a/src/dhcpv6.c
+++ b/src/dhcpv6.c
@@ -211,7 +211,7 @@ static int set_duid(struct connman_service *service,
 
 		duid = g_try_malloc0(hex_duid_len / 2);
 		if (!duid) {
-			g_key_file_free(keyfile);
+			g_key_file_unref(keyfile);
 			g_free(hex_duid);
 			return -ENOMEM;
 		}
@@ -229,14 +229,14 @@ static int set_duid(struct connman_service *service,
 		ret = g_dhcpv6_create_duid(G_DHCPV6_DUID_LLT, index, type,
 					&duid, &duid_len);
 		if (ret < 0) {
-			g_key_file_free(keyfile);
+			g_key_file_unref(keyfile);
 			return ret;
 		}
 
 		hex_duid = convert_to_hex(duid, duid_len);
 		if (!hex_duid) {
 			g_free(duid);
-			g_key_file_free(keyfile);
+			g_key_file_unref(keyfile);
 			return -ENOMEM;
 		}
 
@@ -247,7 +247,7 @@ static int set_duid(struct connman_service *service,
 	}
 	g_free(hex_duid);
 
-	g_key_file_free(keyfile);
+	g_key_file_unref(keyfile);
 
 	g_dhcpv6_client_set_duid(dhcp_client, duid, duid_len);
 
diff --git a/src/main.c b/src/main.c
index 70909264..e0b495e7 100644
--- a/src/main.c
+++ b/src/main.c
@@ -266,7 +266,7 @@ static GKeyFile *load_config(const char *file)
 		}
 
 		g_error_free(err);
-		g_key_file_free(keyfile);
+		g_key_file_unref(keyfile);
 		return NULL;
 	}
 
@@ -861,7 +861,7 @@ static int config_init(const char *file)
 	check_config(config, file);
 	parse_config(config, file);
 	if (config)
-		g_key_file_free(config);
+		g_key_file_unref(config);
 
 	return 0;
 }
@@ -1230,13 +1230,15 @@ int main(int argc, char *argv[])
 
 	__connman_dbus_init(conn);
 
+	__connman_inotify_init();
+	__connman_storage_init();
+
 	if (!option_config)
 		config_init(CONFIGMAINFILE);
 	else
 		config_init(option_config);
 
 	__connman_util_init();
-	__connman_inotify_init();
 	__connman_technology_init();
 	__connman_notifier_init();
 	__connman_agent_init();
@@ -1322,6 +1324,7 @@ int main(int argc, char *argv[])
 	__connman_ipconfig_cleanup();
 	__connman_notifier_cleanup();
 	__connman_technology_cleanup();
+	__connman_storage_cleanup();
 	__connman_inotify_cleanup();
 
 	__connman_util_cleanup();
diff --git a/src/service.c b/src/service.c
index d5869b14..ae86db45 100644
--- a/src/service.c
+++ b/src/service.c
@@ -552,7 +552,7 @@ int __connman_service_load_modifiable(struct connman_service *service)
 		g_free(str);
 	}
 
-	g_key_file_free(keyfile);
+	g_key_file_unref(keyfile);
 
 	return 0;
 }
@@ -821,7 +821,7 @@ static int service_load(struct connman_service *service)
 					service->identifier, "Hidden", NULL);
 
 done:
-	g_key_file_free(keyfile);
+	g_key_file_unref(keyfile);
 
 	return err;
 }
@@ -1002,7 +1002,7 @@ static int service_save(struct connman_service *service)
 done:
 	__connman_storage_save_service(keyfile, service->identifier);
 
-	g_key_file_free(keyfile);
+	g_key_file_unref(keyfile);
 
 	return err;
 }
@@ -10398,7 +10398,7 @@ void __connman_service_read_ip4config(struct connman_service *service)
 	__connman_ipconfig_load(service->ipconfig_ipv4, keyfile,
 				service->identifier, "IPv4.");
 
-	g_key_file_free(keyfile);
+	g_key_file_unref(keyfile);
 }
 
 void connman_service_create_ip4config(struct connman_service *service,
@@ -10428,7 +10428,7 @@ void __connman_service_read_ip6config(struct connman_service *service)
 	__connman_ipconfig_load(service->ipconfig_ipv6, keyfile,
 				service->identifier, "IPv6.");
 
-	g_key_file_free(keyfile);
+	g_key_file_unref(keyfile);
 }
 
 void connman_service_create_ip6config(struct connman_service *service,
@@ -10968,10 +10968,10 @@ static void remove_unprovisioned_services(void)
 
 	next:
 		if (keyfile)
-			g_key_file_free(keyfile);
+			g_key_file_unref(keyfile);
 
 		if (configkeyfile)
-			g_key_file_free(configkeyfile);
+			g_key_file_unref(configkeyfile);
 
 		g_free(section);
 		g_free(file);
diff --git a/src/storage.c b/src/storage.c
index 90f03ebc..eda7baea 100644
--- a/src/storage.c
+++ b/src/storage.c
@@ -27,6 +27,7 @@
 #include <unistd.h>
 #include <sys/stat.h>
 #include <dirent.h>
+#include <sys/inotify.h>
 
 #include <connman/storage.h>
 
@@ -38,19 +39,343 @@
 #define MODE		(S_IRUSR | S_IWUSR | S_IXUSR | S_IRGRP | \
 			S_IXGRP | S_IROTH | S_IXOTH)
 
+struct storage_subdir {
+	gchar *name;
+	gboolean has_settings;
+};
+
+struct storage_dir_context {
+	gboolean initialized;
+	GList *subdirs;
+};
+
+static struct storage_dir_context storage = {
+	.initialized = FALSE,
+	.subdirs = NULL
+};
+
+struct keyfile_record {
+	gchar *pathname;
+	GKeyFile *keyfile;
+};
+
+static GHashTable *keyfile_hash = NULL;
+
+static void storage_dir_cleanup(void);
+
+static void storage_inotify_subdir_cb(struct inotify_event *event,
+					const char *ident,
+					gpointer user_data);
+
+static void keyfile_inotify_cb(struct inotify_event *event,
+				const char *ident,
+				gpointer user_data);
+
+bool service_id_is_valid(const char *id)
+{
+	char *check = g_strdup_printf("%s/service/%s", CONNMAN_PATH, id);
+	bool valid = dbus_validate_path(check, NULL) == TRUE;
+	if (!valid)
+		DBG("Service ID '%s' is not valid.", id);
+	g_free(check);
+	return valid;
+}
+
+gboolean is_service_dir_name(const char *name)
+{
+	DBG("name %s", name);
+
+	if (strncmp(name, "provider_", 9) == 0 || !service_id_is_valid(name))
+		return FALSE;
+
+	return TRUE;
+}
+
+gboolean is_provider_dir_name(const char *name)
+{
+	DBG("name %s", name);
+
+	if (strncmp(name, "provider_", 9) == 0)
+		return TRUE;
+
+	return FALSE;
+}
+
+gint storage_subdir_cmp(gconstpointer a, gconstpointer b)
+{
+	const struct storage_subdir *d1 = a;
+	const struct storage_subdir *d2 = b;
+
+	DBG("name1 %s name2 %s", d1->name, d2->name);
+
+	return g_strcmp0(d1->name, d2->name);
+}
+
+static void storage_subdir_free(gpointer data)
+{
+	struct storage_subdir *subdir = data;
+	DBG("%s", subdir->name);
+	storage.subdirs = g_list_remove(storage.subdirs, subdir);
+	g_free(subdir->name);
+	g_free(subdir);
+}
+
+static void storage_subdir_unregister(gpointer data)
+{
+	struct storage_subdir *subdir = data;
+	gchar *str;
+
+	DBG("%s", subdir->name);
+	str = g_strdup_printf("%s/%s", STORAGEDIR, subdir->name);
+	connman_inotify_unregister(str, storage_inotify_subdir_cb, subdir);
+	g_free(str);
+}
+
+static void storage_subdir_append(const char *name)
+{
+	struct storage_subdir *subdir;
+	struct stat buf;
+	gchar *str;
+	int ret;
+
+	DBG("%s", name);
+
+	subdir = g_new0(struct storage_subdir, 1);
+	subdir->name = g_strdup(name);
+
+	str = g_strdup_printf("%s/%s/%s", STORAGEDIR, subdir->name, SETTINGS);
+	ret = stat(str, &buf);
+	g_free(str);
+	if (ret == 0)
+		subdir->has_settings = TRUE;
+
+	storage.subdirs = g_list_prepend(storage.subdirs, subdir);
+
+	str = g_strdup_printf("%s/%s", STORAGEDIR, subdir->name);
+	connman_inotify_register(str, storage_inotify_subdir_cb, subdir,
+				storage_subdir_free);
+	g_free(str);
+}
+
+static void storage_inotify_subdir_cb(struct inotify_event *event,
+					const char *ident,
+					gpointer user_data)
+{
+	struct storage_subdir *subdir = user_data;
+
+	DBG("name %s", subdir->name);
+
+	/* Only interested in files here */
+	if (event->mask & IN_ISDIR)
+		return;
+
+	if ((event->mask & IN_DELETE) || (event->mask & IN_MOVED_FROM)) {
+		DBG("delete/move-from %s", event->name);
+		if (!g_strcmp0(event->name, SETTINGS))
+			subdir->has_settings = FALSE;
+		return;
+	}
+
+	if ((event->mask & IN_CREATE) || (event->mask & IN_MOVED_TO)) {
+		DBG("create/move-to %s", event->name);
+		if (!g_strcmp0(event->name, SETTINGS)) {
+			struct stat st;
+			gchar *pathname;
+			pathname = g_strdup_printf("%s/%s/%s", STORAGEDIR,
+						subdir->name, event->name);
+			if (stat(pathname, &st) == 0 && S_ISREG(st.st_mode)) {
+				subdir->has_settings = TRUE;
+			}
+			g_free(pathname);
+		}
+		return;
+	}
+}
+
+static void storage_inotify_cb(struct inotify_event *event, const char *ident,
+				gpointer user_data)
+{
+	DBG("");
+
+	if (event->mask & IN_DELETE_SELF) {
+		DBG("delete self");
+		storage_dir_cleanup();
+		return;
+	}
+
+	/* Only interested in subdirectories here */
+	if (!(event->mask & IN_ISDIR))
+		return;
+
+	if ((event->mask & IN_DELETE) || (event->mask & IN_MOVED_FROM)) {
+		struct storage_subdir key = { .name = event->name };
+		GList *pos;
+
+		DBG("delete/move-from %s", event->name);
+		pos = g_list_find_custom(storage.subdirs, &key,
+					storage_subdir_cmp);
+		if (pos)
+			storage_subdir_unregister(pos->data);
+
+		return;
+	}
+
+	if ((event->mask & IN_CREATE) || (event->mask & IN_MOVED_TO)) {
+		DBG("create %s", event->name);
+		storage_subdir_append(event->name);
+		return;
+	}
+}
+
+static void storage_dir_init(void)
+{
+	DIR *dir;
+	struct dirent *d;
+
+	if (storage.initialized)
+		return;
+
+	DBG("Initializing storage directories.");
+
+	dir = opendir(STORAGEDIR);
+	if (!dir)
+		return;
+
+	while ((d = readdir(dir))) {
+
+		if (strcmp(d->d_name, ".") == 0 || strcmp(d->d_name, "..") == 0)
+			continue;
+
+		switch (d->d_type) {
+		case DT_DIR:
+		case DT_UNKNOWN:
+			storage_subdir_append(d->d_name);
+			break;
+		}
+	}
+
+	closedir(dir);
+
+	connman_inotify_register(STORAGEDIR, storage_inotify_cb, NULL, NULL);
+
+	storage.initialized = TRUE;
+
+	DBG("Initialization done.");
+}
+
+static void storage_dir_cleanup(void)
+{
+	if (!storage.initialized)
+		return;
+
+	DBG("Cleaning up storage directories.");
+
+	connman_inotify_unregister(STORAGEDIR, storage_inotify_cb, NULL);
+
+	while (storage.subdirs)
+		storage_subdir_unregister(storage.subdirs->data);
+	storage.subdirs = NULL;
+
+	storage.initialized = FALSE;
+
+	DBG("Cleanup done.");
+}
+
+static void keyfile_free(gpointer data)
+{
+	struct keyfile_record *record = data;
+	DBG("Freeing record %p for %s", record, record->pathname);
+	g_hash_table_remove(keyfile_hash, record->pathname);
+	g_key_file_unref(record->keyfile);
+	g_free(record->pathname);
+	g_free(record);
+}
+
+static void keyfile_unregister(gpointer data)
+{
+	struct keyfile_record *record = data;
+	char *str = g_strdup(record->pathname);
+	connman_inotify_unregister(str, keyfile_inotify_cb, record);
+	g_free(str);
+}
+
+static void keyfile_insert(const char *pathname, GKeyFile *keyfile)
+{
+	struct keyfile_record *record = g_new0(struct keyfile_record, 1);
+	record->pathname = g_strdup(pathname);
+	record->keyfile = g_key_file_ref(keyfile);
+	g_hash_table_insert(keyfile_hash, record->pathname, record);
+	connman_inotify_register(pathname, keyfile_inotify_cb, record,
+				keyfile_free);
+}
+
+static void keyfile_inotify_cb(struct inotify_event *event,
+				const char *ident,
+				gpointer user_data)
+{
+	struct keyfile_record *record = user_data;
+
+	if ((event->mask & IN_DELETE_SELF) || (event->mask & IN_MOVE_SELF) ||
+		(event->mask & IN_MODIFY) || (event->mask & IN_IGNORED)) {
+		DBG("File for record %p path %s changed, dropping from cache.",
+			record, record->pathname);
+		keyfile_unregister(record);
+		return;
+	}
+}
+
+static void keyfile_init(void)
+{
+	if (keyfile_hash)
+		return;
+
+	DBG("Creating keyfile hash.");
+	keyfile_hash = g_hash_table_new(g_str_hash, g_str_equal);
+}
+
+static void keyfile_cleanup(void)
+{
+	GHashTableIter iter;
+	gpointer key, value;
+
+	if (!keyfile_hash)
+		return;
+
+	g_hash_table_iter_init(&iter, keyfile_hash);
+	while (g_hash_table_iter_next(&iter, &key, &value)) {
+		g_hash_table_iter_steal(&iter);
+		keyfile_unregister(value);
+	}
+	g_hash_table_unref(keyfile_hash);
+	keyfile_hash = NULL;
+}
+
 static GKeyFile *storage_load(const char *pathname)
 {
-	GKeyFile *keyfile = NULL;
+	struct keyfile_record *record = NULL;
 	GError *error = NULL;
+	GKeyFile *keyfile = NULL;
 
+	DBG("Loading %s", pathname);
+
+	record = g_hash_table_lookup(keyfile_hash, pathname);
+	if (record) {
+		DBG("Found record %p for %s from cache.", record, pathname);
+		return g_key_file_ref(record->keyfile);
+	}
+
+	DBG("No keyfile in cache for %s", pathname);
 	keyfile = g_key_file_new();
 
 	if (!g_key_file_load_from_file(keyfile, pathname, 0, &error)) {
 		DBG("Unable to load %s: %s", pathname, error->message);
 		g_clear_error(&error);
 
-		g_key_file_free(keyfile);
+		g_key_file_unref(keyfile);
 		keyfile = NULL;
+	} else {
+		DBG("Storing record for %s into cache.", pathname);
+		keyfile_insert(pathname, keyfile);
 	}
 
 	return keyfile;
@@ -163,59 +488,33 @@ GKeyFile *__connman_storage_load_provider_config(const char *ident)
 
 gchar **connman_storage_get_services(void)
 {
-	struct dirent *d;
-	gchar *str;
-	DIR *dir;
-	GString *result;
-	gchar **services = NULL;
-	struct stat buf;
-	int ret;
-
-	dir = opendir(STORAGEDIR);
-	if (!dir)
-		return NULL;
+	gchar **result = NULL;
+	GList *l;
+	int sum, pos;
 
-	result = g_string_new(NULL);
+	DBG("");
 
-	while ((d = readdir(dir))) {
-		if (strcmp(d->d_name, ".") == 0 ||
-				strcmp(d->d_name, "..") == 0 ||
-				strncmp(d->d_name, "provider_", 9) == 0)
-			continue;
+	if (!storage.initialized) {
+		storage_dir_init();
+		if (!storage.initialized)
+			return NULL;
+	}
 
-		switch (d->d_type) {
-		case DT_DIR:
-		case DT_UNKNOWN:
-			/*
-			 * If the settings file is not found, then
-			 * assume this directory is not a services dir.
-			 */
-			str = g_strdup_printf("%s/%s/settings", STORAGEDIR,
-								d->d_name);
-			ret = stat(str, &buf);
-			g_free(str);
-			if (ret < 0)
-				continue;
-
-			g_string_append_printf(result, "%s/", d->d_name);
-			break;
-		}
+	for (sum = 0, l = storage.subdirs; l; l = l->next) {
+		struct storage_subdir *subdir = l->data;
+		if (is_service_dir_name(subdir->name) && subdir->has_settings)
+			sum++;
 	}
 
-	closedir(dir);
+	result = g_new0(gchar *, sum + 1);
 
-	str = g_string_free(result, FALSE);
-	if (str && str[0] != '\0') {
-		/*
-		 * Remove the trailing separator so that services doesn't end up
-		 * with an empty element.
-		 */
-		str[strlen(str) - 1] = '\0';
-		services = g_strsplit(str, "/", -1);
+	for (pos = 0, l = storage.subdirs; l; l = l->next) {
+		struct storage_subdir *subdir = l->data;
+		if (is_service_dir_name(subdir->name) && subdir->has_settings)
+			result[pos++] = g_strdup(subdir->name);
 	}
-	g_free(str);
 
-	return services;
+	return result;
 }
 
 GKeyFile *connman_storage_load_service(const char *service_id)
@@ -406,49 +705,45 @@ bool __connman_storage_remove_provider(const char *identifier)
 
 gchar **__connman_storage_get_providers(void)
 {
-	GSList *list = NULL;
-	int num = 0, i = 0;
-	struct dirent *d;
-	gchar *str;
-	DIR *dir;
-	struct stat buf;
-	int ret;
-	char **providers;
-	GSList *iter;
+	gchar **result = NULL;
+	GList *l;
+	int sum, pos;
 
-	dir = opendir(STORAGEDIR);
-	if (!dir)
-		return NULL;
+	DBG("");
 
-	while ((d = readdir(dir))) {
-		if (strcmp(d->d_name, ".") == 0 ||
-				strcmp(d->d_name, "..") == 0 ||
-				strncmp(d->d_name, "provider_", 9) != 0)
-			continue;
+	if (!storage.initialized) {
+		storage_dir_init();
+		if (!storage.initialized)
+			return NULL;
+	}
 
-		if (d->d_type == DT_DIR) {
-			str = g_strdup_printf("%s/%s/settings", STORAGEDIR,
-					d->d_name);
-			ret = stat(str, &buf);
-			g_free(str);
-			if (ret < 0)
-				continue;
-			list = g_slist_prepend(list, g_strdup(d->d_name));
-			num += 1;
-		}
+	for (sum = 0, l = storage.subdirs; l; l = l->next) {
+		struct storage_subdir *subdir = l->data;
+		if (is_provider_dir_name(subdir->name) && subdir->has_settings)
+			sum++;
 	}
 
-	closedir(dir);
+	result = g_new0(gchar *, sum + 1);
 
-	providers = g_try_new0(char *, num + 1);
-	for (iter = list; iter; iter = g_slist_next(iter)) {
-		if (providers)
-			providers[i] = iter->data;
-		else
-			g_free(iter->data);
-		i += 1;
+	for (pos = 0, l = storage.subdirs; l; l = l->next) {
+		struct storage_subdir *subdir = l->data;
+		if (is_provider_dir_name(subdir->name) && subdir->has_settings)
+			result[pos++] = g_strdup(subdir->name);
 	}
-	g_slist_free(list);
 
-	return providers;
+	return result;
+}
+
+int __connman_storage_init(void)
+{
+	DBG("");
+	keyfile_init();
+	return 0;
+}
+
+void __connman_storage_cleanup(void)
+{
+	DBG("");
+	storage_dir_cleanup();
+	keyfile_cleanup();
 }
diff --git a/src/technology.c b/src/technology.c
index 933070f0..56c93bc9 100644
--- a/src/technology.c
+++ b/src/technology.c
@@ -207,7 +207,7 @@ done:
 
 	__connman_storage_save_global(keyfile);
 
-	g_key_file_free(keyfile);
+	g_key_file_unref(keyfile);
 }
 
 static void tethering_changed(struct connman_technology *technology)
@@ -494,7 +494,7 @@ static void technology_load(struct connman_technology *technology)
 done:
 	g_free(identifier);
 
-	g_key_file_free(keyfile);
+	g_key_file_unref(keyfile);
 }
 
 bool __connman_technology_get_offlinemode(void)
@@ -531,7 +531,7 @@ static void connman_technology_save_offlinemode(void)
 		}
 	}
 
-	g_key_file_free(keyfile);
+	g_key_file_unref(keyfile);
 }
 
 static bool connman_technology_load_offlinemode(void)
@@ -552,7 +552,7 @@ static bool connman_technology_load_offlinemode(void)
 		g_clear_error(&error);
 	}
 
-	g_key_file_free(keyfile);
+	g_key_file_unref(keyfile);
 
 	return offlinemode;
 }
diff --git a/src/timeserver.c b/src/timeserver.c
index d364f728..29d255a0 100644
--- a/src/timeserver.c
+++ b/src/timeserver.c
@@ -99,7 +99,7 @@ static void save_timeservers(char **servers)
 
 	__connman_storage_save_global(keyfile);
 
-	g_key_file_free(keyfile);
+	g_key_file_unref(keyfile);
 }
 
 static char **load_timeservers(void)
@@ -114,7 +114,7 @@ static char **load_timeservers(void)
 	servers = g_key_file_get_string_list(keyfile, "global",
 						"Timeservers", NULL, NULL);
 
-	g_key_file_free(keyfile);
+	g_key_file_unref(keyfile);
 
 	return servers;
 }
diff --git a/tools/session-test.c b/tools/session-test.c
index 4319e5a4..48191d47 100644
--- a/tools/session-test.c
+++ b/tools/session-test.c
@@ -523,7 +523,7 @@ static void policy_allowed_bearers(const char *allowed_bearers)
 	policy_save(keyfile, pathname);
 
 	g_free(pathname);
-	g_key_file_free(keyfile);
+	g_key_file_unref(keyfile);
 }
 
 static void policy_remove_file(void)
diff --git a/vpn/main.c b/vpn/main.c
index 92c63e20..a2016729 100644
--- a/vpn/main.c
+++ b/vpn/main.c
@@ -255,6 +255,8 @@ int main(int argc, char *argv[])
 		__vpn_settings_init(option_config);
 
 	__connman_inotify_init();
+	__connman_storage_init();
+
 	__connman_agent_init();
 	__vpn_provider_init();
 	__vpn_manager_init();
@@ -281,6 +283,7 @@ int main(int argc, char *argv[])
 	__vpn_manager_cleanup();
 	__vpn_provider_cleanup();
 	__connman_agent_cleanup();
+	__connman_storage_cleanup();
 	__connman_inotify_cleanup();
 	__connman_dbus_cleanup();
 	__connman_log_cleanup(false);
diff --git a/vpn/vpn-config.c b/vpn/vpn-config.c
index 53998cca..965b75ef 100644
--- a/vpn/vpn-config.c
+++ b/vpn/vpn-config.c
@@ -363,7 +363,7 @@ static int load_config(struct vpn_config *config, char *path, enum what action)
 
 	g_strfreev(groups);
 
-	g_key_file_free(keyfile);
+	g_key_file_unref(keyfile);
 
 	return 0;
 }
diff --git a/vpn/vpn-provider.c b/vpn/vpn-provider.c
index dafdaffa..9c92b5c6 100644
--- a/vpn/vpn-provider.c
+++ b/vpn/vpn-provider.c
@@ -1144,7 +1144,7 @@ static int provider_load_from_keyfile(struct vpn_provider *provider,
 	settings = g_key_file_get_keys(keyfile, provider->identifier, &length,
 				NULL);
 	if (!settings) {
-		g_key_file_free(keyfile);
+		g_key_file_unref(keyfile);
 		return -ENOENT;
 	}
 
@@ -1190,7 +1190,7 @@ static int vpn_provider_load(struct vpn_provider *provider)
 
 	provider_load_from_keyfile(provider, keyfile);
 
-	g_key_file_free(keyfile);
+	g_key_file_unref(keyfile);
 	return 0;
 }
 
@@ -1322,7 +1322,7 @@ static int vpn_provider_save(struct vpn_provider *provider)
 		provider->driver->save(provider, keyfile);
 
 	__connman_storage_save_provider(keyfile, provider->identifier);
-	g_key_file_free(keyfile);
+	g_key_file_unref(keyfile);
 
 	return 0;
 }
@@ -2360,7 +2360,7 @@ static void provider_create_all_from_type(const char *provider_type)
 
 		if (strcmp(provider_type, type) != 0) {
 			g_free(type);
-			g_key_file_free(keyfile);
+			g_key_file_unref(keyfile);
 			continue;
 		}
 
@@ -2368,7 +2368,7 @@ static void provider_create_all_from_type(const char *provider_type)
 			DBG("could not create provider");
 
 		g_free(type);
-		g_key_file_free(keyfile);
+		g_key_file_unref(keyfile);
 	}
 	g_strfreev(providers);
 }
@@ -3441,10 +3441,10 @@ static void remove_unprovisioned_providers(void)
 
 	next:
 		if (keyfile)
-			g_key_file_free(keyfile);
+			g_key_file_unref(keyfile);
 
 		if (configkeyfile)
-			g_key_file_free(configkeyfile);
+			g_key_file_unref(configkeyfile);
 
 		g_free(section);
 		g_free(file);
-- 
2.47.3

