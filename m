Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418856;
	b=uHZEQM9EBrTJ8ox4lNTvR3fcKDiSY05aGHCRRaopa44rSo+GIm5J8JfWOd6VyFGkVIYv
	 0n1VbjAEwDP14xNlOJCh0YqhlqsOr27sJOxS+xDPgAifUpirSk3xQm59j1NNX6u53h++L
	 BGPKl3Q4hRO76kak4VWly+HwWjhFSHz65gej/79EUmxc8K7n+oDsmEGFsRAYxDnmdExY8
	 3viQo85T8R2wDgphXaqB2WQKWEOL73uXIo2HoCGx2jlhHhsanj1HdVOMp9OrSbu3fye4F
	 amU7olZsacoACEHEtPDFiTsDvyQousVx98M5wehRV+4/hU2EmCceCJkqvpBcffHLFUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418856;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=daqik5x8lfltRClVkjyap9QU3mISNr/6ht4WRo/Jz1Q=;
	b=QEwm9J2nbyvpMLVvNOjeROZAyj0SNvsS9tpdEfMH9PqiDKw3VVtay5InI51kIjVuQiAL
	 aKGB9Ho9d2V8pgogwPv9L/3MUPfC6DHCg2X4gY+3zXs33omdaOgiAFV8vt7QHw6oPujbp
	 4Xg04h4iqhkFmCUQ0wArVeLf27tBVJZniPvDspoEVPK4CgL1eVrADSN6+qm1+/qk7a68o
	 /n3Po/xUf1eiWjv/chipBKxsDKA4Mgx5SVcs27mS3mf9srXIesxYpSOYTnhoi8cCxwDyI
	 My423atgnX4I3lpvDmmJ3p8Cus9luv3qfKOZ952SzpnWNt/h107kqsX5ggDHmJy7JFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=r1aCYBsh;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06EE7606A320
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06EE7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=r1aCYBsh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=daqik5x8lfltRClVkjyap9QU3mISNr/6ht4WRo/Jz1Q=; b=r1aCYBshMTNXuB6ViJoJEfwZ73
	85Mq97vPnSUsNvjq2Bo207yI5hRfgbpSNT0spRP2ZS6+L+q4sRy3/jxAJq3QjDoao+eYmRPhps57j
	bT3ofeSVSQuJByngSec4wlTJWvXAhPRTzgO7NgP7cN+sC0joDX0S+CmQWZ+aHOugTxiN9d96vcUJY
	FQxkRoQgXIpLghhlso3Hx4XEvqnHDvhPq0INAu0E7YuCTPUoZvvD/e8E7Zlw8C3QdMx/WE1DQSIHe
	81pQN0Ewsd8zSRmppsAasfL3E7WCxxolyFjpdfWu6RUemCNujKFISxvmoAFXNNUOZ/3mv3npDawDM
	JdL9qbhg==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmkc-0000000BFTK-0gmx
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:00:54 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 11/41] vpn-settings: Make VPN plugin dir configurable
Date: Wed, 16 Dec 2026 12:58:43 +0200
Message-ID: <20261216105953.1634433-12-jussi.laakkonen@jolla.com>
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
 Message-ID: 20261216105953.1634433-12-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

Add config root path as parameter to __vpn_settings_init() to make the
path configurable. The config root path is amended with the
PLUGIN_CONFIGDIR ("vpn-plugin"). Also, always apply default values to
vpn settings when initializing and reset them to NULL when cleanup is
called.
---
 vpn/main.c         |  1 +
 vpn/vpn-settings.c | 33 +++++++++++++++++++++++++++++++--
 vpn/vpn.h          |  3 +--
 3 files changed, 33 insertions(+), 4 deletions(-)

diff --git a/vpn/main.c b/vpn/main.c
index 1b8a9251..042e56d7 100644
--- a/vpn/main.c
+++ b/vpn/main.c
@@ -3,6 +3,7 @@
  *  ConnMan VPN daemon
  *
  *  Copyright (C) 2012-2013  Intel Corporation. All rights reserved.
+ *  Copyright (C) 2015-2020  Jolla Ltd. All rights reserved.
  *
  *  This program is free software; you can redistribute it and/or modify
  *  it under the terms of the GNU General Public License version 2 as
diff --git a/vpn/vpn-settings.c b/vpn/vpn-settings.c
index e2bfd22c..22e179f9 100644
--- a/vpn/vpn-settings.c
+++ b/vpn/vpn-settings.c
@@ -72,6 +72,7 @@ struct vpn_plugin_data {
 };
 
 GHashTable *plugin_hash = NULL;
+static char *configdir = NULL;
 
 const char *vpn_settings_get_state_dir()
 {
@@ -350,7 +351,7 @@ int vpn_settings_parse_vpn_plugin_config(const char *name)
 	if (vpn_settings_get_vpn_plugin_config(name))
 		return -EALREADY;
 
-	file = g_strconcat(PLUGIN_CONFIGDIR, "/", name, ext, NULL);
+	file = g_strconcat(configdir, "/", name, ext, NULL);
 
 	config =  __vpn_settings_load_config(file);
 
@@ -412,10 +413,22 @@ GKeyFile *__vpn_settings_load_config(const char *file)
 	return keyfile;
 }
 
-int __vpn_settings_init(const char *file)
+int __vpn_settings_init(const char *file, const char *dir)
 {
 	GKeyFile *config;
 
+	if (!file || !dir)
+		return -EINVAL;
+
+	connman_vpn_settings.timeout_inputreq = DEFAULT_INPUT_REQUEST_TIMEOUT;
+	connman_vpn_settings.storage_dir_permissions =
+				DEFAULT_STORAGE_DIR_PERMISSIONS;
+	connman_vpn_settings.storage_file_permissions =
+				DEFAULT_STORAGE_FILE_PERMISSIONS;
+	connman_vpn_settings.umask = DEFAULT_UMASK;
+
+	configdir = g_build_filename(dir, PLUGIN_CONFIGDIR, NULL);
+
 	config = __vpn_settings_load_config(file);
 	parse_config(config, file);
 	if (config)
@@ -427,12 +440,28 @@ int __vpn_settings_init(const char *file)
 void __vpn_settings_cleanup()
 {
 	g_free(connman_vpn_settings.storage_root);
+	connman_vpn_settings.storage_root = NULL;
+
 	g_free(connman_vpn_settings.state_dir);
+	connman_vpn_settings.state_dir = NULL;
+
 	g_free(connman_vpn_settings.binary_user);
+	connman_vpn_settings.binary_user = NULL;
+
 	g_free(connman_vpn_settings.binary_group);
+	connman_vpn_settings.binary_group = NULL;
+
 	g_strfreev(connman_vpn_settings.binary_supplementary_groups);
+	connman_vpn_settings.binary_supplementary_groups = NULL;
+
 	g_strfreev(connman_vpn_settings.system_binary_users);
+	connman_vpn_settings.system_binary_users = NULL;
+
 	g_free(connman_vpn_settings.binary_user_override);
+	connman_vpn_settings.binary_user_override = NULL;
+
+	g_free(configdir);
+	configdir = NULL;
 
 	if (plugin_hash) {
 		g_hash_table_destroy(plugin_hash);
diff --git a/vpn/vpn.h b/vpn/vpn.h
index fe890a47..c3615e52 100644
--- a/vpn/vpn.h
+++ b/vpn/vpn.h
@@ -120,8 +120,7 @@ bool __vpn_config_get_boolean(GKeyFile *key_file, const char *group_name,
 #endif
 
 const char *vpn_settings_get_state_dir(void);
-
-int __vpn_settings_init(const char *file);
+int __vpn_settings_init(const char *file, const char *dir);
 void __vpn_settings_cleanup(void);
 GKeyFile *__vpn_settings_load_config(const char *file);
 unsigned int __vpn_settings_get_timeout_inputreq(void);
-- 
2.47.3

