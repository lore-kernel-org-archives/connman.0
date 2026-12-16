Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418890;
	b=mqOqtDTpsEKzrfPKn7jCIYnvDM9jXmJUU86Mt8eMWb605qzTmOBzVtFzaHHbzLnTuFun
	 0ZvbauJn7WdY2kZiGWJvjeXAr4YId516kUErcQHr2AbfrNUorLGb9C2VJ5H2DO1dX9RqR
	 zbBvAzWRIIaakV7tE2E4vCNw1NQlh6+ypS6nTqscGstLH5WpzoZRMBsaf5e7iyEaQPdXc
	 iZ0QmZZDh42ujQyynNDTBtvBXOV+X9q5DdiUIDaZakrB6cEslPP81ylWksf4RBrbRb4to
	 g30X1QxhG7dQX4bu2zdBDgkEB323lpZLJNuSx8rCkEsP/Bour3eEdOv8sFoA6W6r6ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418890;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=iS24mvxOjUD2T3nU02Gbos7QxnzbSERviBkg6ug/fwU=;
	b=vlyhPLehKNUVL88sbu1LcO+tm9Qb0gSF+fIEw1utGPhnfJJqTbuSfT6nN6cH64qZ8iCy
	 TOx8u3OidNT6O6iYMFdxiLF8fF5WXmcC2OuFvkEL7TGJy7PNjA/MTGbFYN7XrV3l7sT9W
	 v2CJGdVC2BNcQUNTd/IBxURnpAIiiEEshDypD3NvRFU4zg5iWjnpTnT4/cJHOEOe4gdKG
	 LlPlTG7qVJzYcTTYjSSvW1+iK9Izd92PNmaBvBpZXGL19DwIXQnXWbn9veHfJ8Zk9kG0j
	 zhLoVaAvdP1cp8R3cboTQ3wMfSfy2Vb2SD47D5TTL8GAJ2b3y9pvTZ+xV4Kh40vgvIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=DuxkbgLA;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45177606A321
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45177606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=DuxkbgLA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=iS24mvxOjUD2T3nU02Gbos7QxnzbSERviBkg6ug/fwU=; b=DuxkbgLAbxqCJ4LPMEjBHdv1lM
	TES7haPbujJ5FZ9mtwnyxlQUimpMRcS5oTvkDK8VGv/TW7tBuXEnEIctVmD+0J1+n9fHrxhLgzx0P
	ccBvuc881kzAa0A57vbeWcoSc5NNO20loogYACO4cub8a1hsWwoz4EuchB8Dq66Nb2tTG512rhRzA
	sJC9vUtAo9TgC1NnDAH19NxYCrVltUse+Q2HEnlAdyriICfAmy8LV+Oe8h1rOCSVvZ/L+Some2l8F
	IFwbK1khz2IzLBPNQloZYJ/B2Y9h3mOZ1YXosIXTaKcdv6vRS9E9b9VEVgAJSfizIuKd4H+sDPs21
	TqdXlH+w==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmlE-0000000BFTK-33ft
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:01:28 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 24/41] login manager: Implement login manager stub and config option
Date: Wed, 16 Dec 2026 12:58:56 +0200
Message-ID: <20261216105953.1634433-25-jussi.laakkonen@jolla.com>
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
 Message-ID: 20261216105953.1634433-25-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

Add a stub for login manager implementations. This is to be executed
after storage is initialized but before everything else in order to
make it possible to react to the current active user also if connmand
crashes. This is important since initializing storage does not load
anything and the user can be changed without service unloading in case
of a crash. Using login manager as plugin would result in first using
the effective user running connmand, then when plugin is loaded and the
current active user is checked an unnecessary unload-load process will
happen. This stub is place for adding initialization for specific type
of login managers which depend on the build time configuration, e.g.,
systemd.

Add EnableLoginManager boolean config option to main.conf. Setting
value to true allows to use login manager, false ignores login manager.
By default, login EnableLoginManager is off and needs to be explicitly
enabled.
---
 Makefile.am         |  2 +-
 src/connman.h       |  3 +++
 src/login_manager.c | 44 ++++++++++++++++++++++++++++++++++++++++++++
 src/main.c          | 16 ++++++++++++++++
 4 files changed, 64 insertions(+), 1 deletion(-)
 create mode 100644 src/login_manager.c

diff --git a/Makefile.am b/Makefile.am
index 360834b4..a93b1ae7 100644
--- a/Makefile.am
+++ b/Makefile.am
@@ -129,7 +129,7 @@ src_connmand_SOURCES = $(gdhcp_sources) $(gweb_sources) $(stats_sources) \
 			src/6to4.c src/ippool.c src/bridge.c src/nat.c \
 			src/ipaddress.c src/inotify.c src/ipv6pd.c src/peer.c \
 			src/peer_service.c src/machine.c src/util.c \
-			src/acd.c
+			src/acd.c src/login_manager.c
 
 if INTERNAL_DNS_BACKEND
 src_connmand_SOURCES += src/dnsproxy.c
diff --git a/src/connman.h b/src/connman.h
index 9f607e9d..e5c52258 100644
--- a/src/connman.h
+++ b/src/connman.h
@@ -1196,3 +1196,6 @@ int __connman_util_get_random(uint64_t *val);
 unsigned int __connman_util_random_delay_ms(unsigned int secs);
 int __connman_util_init(void);
 void __connman_util_cleanup(void);
+
+int __connman_login_manager_init();
+void __connman_login_manager_cleanup();
diff --git a/src/login_manager.c b/src/login_manager.c
new file mode 100644
index 00000000..98ddbfd3
--- /dev/null
+++ b/src/login_manager.c
@@ -0,0 +1,44 @@
+/*
+ *
+ *  Connection Manager
+ *
+ *  Copyright (C) 2020  Jolla Ltd.
+ *  Copyright (C) 2020  Open Mobile Platform LLC.
+ *
+ *  This program is free software; you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License version 2 as
+ *  published by the Free Software Foundation.
+ *
+ *  This program is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with this program; if not, write to the Free Software
+ *  Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA  02110-1301  USA
+ *
+ */
+
+#ifdef HAVE_CONFIG_H
+#include <config.h>
+#endif
+
+#include <errno.h>
+#include <string.h>
+
+#include "connman.h"
+
+int __connman_login_manager_init()
+{
+	if (!connman_setting_get_bool("EnableLoginManager"))
+		return -EOPNOTSUPP;
+
+	return 0;
+}
+
+void __connman_login_manager_cleanup()
+{
+	if (!connman_setting_get_bool("EnableLoginManager"))
+		return;
+}
diff --git a/src/main.c b/src/main.c
index bb75b962..7978ca9d 100644
--- a/src/main.c
+++ b/src/main.c
@@ -143,6 +143,7 @@ static struct {
 	char *localtime;
 	bool regdom_follows_timezone;
 	char *resolv_conf;
+	bool enable_login_manager;
 } connman_settings  = {
 	.bg_scan = true,
 	.pref_timeservers = NULL,
@@ -183,6 +184,7 @@ static struct {
 	.use_gateways_as_timeservers = false,
 	.localtime = NULL,
 	.resolv_conf = NULL,
+	.enable_login_manager = false,
 };
 
 #define CONF_BG_SCAN                    "BackgroundScanning"
@@ -224,6 +226,7 @@ static struct {
 #define CONF_LOCALTIME                  "Localtime"
 #define CONF_REGDOM_FOLLOWS_TIMEZONE    "RegdomFollowsTimezone"
 #define CONF_RESOLV_CONF                "ResolvConf"
+#define CONF_ENABLE_LOGIN_MANAGER       "EnableLoginManager"
 
 static const char *supported_options[] = {
 	CONF_BG_SCAN,
@@ -265,6 +268,7 @@ static const char *supported_options[] = {
 	CONF_LOCALTIME,
 	CONF_REGDOM_FOLLOWS_TIMEZONE,
 	CONF_RESOLV_CONF,
+	CONF_ENABLE_LOGIN_MANAGER,
 	NULL
 };
 
@@ -764,6 +768,13 @@ static void parse_config(GKeyFile *config, const char *file)
 
 	g_clear_error(&error);
 
+	boolean = __connman_config_get_bool(config, GENERAL_GROUP,
+				CONF_ENABLE_LOGIN_MANAGER, &error);
+	if (!error)
+		connman_settings.enable_login_manager = boolean;
+
+	g_clear_error(&error);
+
 	/* OnlineCheckIPv6URL */
 
 	string = __connman_config_get_string(config, GENERAL_GROUP,
@@ -1144,6 +1155,9 @@ bool connman_setting_get_bool(const char *key)
 	if (g_str_equal(key, CONF_REGDOM_FOLLOWS_TIMEZONE))
 		return connman_settings.regdom_follows_timezone;
 
+	if (g_str_equal(key, CONF_ENABLE_LOGIN_MANAGER))
+		return connman_settings.enable_login_manager;
+
 	return false;
 }
 
@@ -1303,6 +1317,7 @@ int main(int argc, char *argv[])
 
 	umask(connman_settings.umask);
 
+	__connman_login_manager_init();
 	__connman_util_init();
 	__connman_technology_init();
 	__connman_notifier_init();
@@ -1389,6 +1404,7 @@ int main(int argc, char *argv[])
 	__connman_ipconfig_cleanup();
 	__connman_notifier_cleanup();
 	__connman_technology_cleanup();
+	__connman_login_manager_cleanup();
 	__connman_storage_cleanup();
 	__connman_inotify_cleanup();
 
-- 
2.47.3

