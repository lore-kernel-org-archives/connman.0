Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418852;
	b=Y5zmM3G7q8ajGvOpPxJEbP1bLfQqm/fyX7oUP4Bo4uvWIiQVzX6T/4dnDqzpf1jr5Dpg
	 hIyxLWjZIvYouCwKC3GQx9Lp6wg+ylMT5ouLVrjgw0Ti6xt8Xy6FTP8YVMPtxwcqawEKH
	 iHRSSXhtQFC6x8EzfTfwRAEGEy5omtFbfzN1IV0dv7kC5XMtnI/hz2p8niBvwTPq8pZzK
	 w9ycL/r/F2XFywK0tQ0C1c7/xQzexzcWdsFVl8QiAuw+jVC5eDW6eoFyvbGnpinwhLdx7
	 AiJOfqF7hSs0+aXC+av2t32vprkPCvtLiFp858sxXIDveWJj7lOM/tO7C/yPljVYJGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418852;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=Np9yeRFLI9rRRxND38zSAYaRdiwExetyo6td1iDBkds=;
	b=5CZqTGeqM7KWsoOyVXbGyug/Zg5NFaXwRAjYbiPK6BLfJH/CYyBbK//UvE1uvQY5Ux8E
	 QM6+063svNBH/UO5YNfJOdTCKu3g++lIiBX9/1crHfaZUREsIxZI4mNNSE1ro/If1Dr1p
	 vkleXmwVxFp7ngkzWZPUcOsePhiSSXV0zLjpde4EHw2R+39fXeTNmIi7g75ekP2i+f6B9
	 Lrh00rZxbSePIRNDSoLqKVDFwQTrE5W8Xt76FuhBVl4M+BAvOrAalWDINsQWqG0rdSJWi
	 2dnpnDY/1H4xVjSD/C5ViR2pc3TbtjjUc4OeAaCdThyURWEpL0AwvGjE9jl0ehCUkSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=0rVdqule;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D005B606A321
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D005B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=0rVdqule
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=Np9yeRFLI9rRRxND38zSAYaRdiwExetyo6td1iDBkds=; b=0rVdqulezRb+kdVUYudFJdCMsE
	izsf6GX/yOWCRyy0n05yhdoJ01yKD0kp9Hk1hrmr8FKM6DENlaK2EcYn4Por3abTMfH4Wo4nlKkXN
	4yd2idULzFBSorAeQN3I8JawHA04ePg0S6mjpBg7br7EmoWD1TsUouuoWp25z1zmqTh8eQbwJeH1b
	LPYIHonvj5GmUhJi4MShk5CNK5cdnAqCcLqv/pB8VYbO2Tic2+1SQq5kuvB5q88mTVf29biweFCRr
	8Dq2TVm8H0Q++PN9TxDtayzjWUGxvYkj3zdWiXslNc8xRtKaOlkamNFPbood/9j0MMpR3zCe26jBy
	Q5Jsx45A==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmkX-0000000BFTK-3kXG
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:00:50 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 10/41] vpn-settings: Implement user override for running a VPN
Date: Wed, 16 Dec 2026 12:58:42 +0200
Message-ID: <20261216105953.1634433-11-jussi.laakkonen@jolla.com>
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
 X-Symbol: TEXT_WORDS_TRUNCATED(0.00); A text part has more words than are processed [sampled=1]
 X-Symbol: FROM_HAS_DN(0.00); From header has a display name
 X-Symbol: FROM_EQ_ENVFROM(0.00); From address is the same as the envelope
 X-Symbol: RCVD_TLS_ALL(0.00); All hops used encrypted transports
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
 Message-ID: 20261216105953.1634433-11-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

Add possibility to override the user that is used to run a VPN binary.
This setting is not read from configs and is a runtime setting only.
The main use for this is when active user has been changed and the VPN
binary is configured to be ran as different user.

The override is used if the VPN plugin specific config or the VPN daemon
config has an username specified. If the configured username is a system
user or is missing override is not used. Reason is that VPN's without
config or configured system user may have been set because of system
limitations.

Support both uid as string and username in both system binary user and
users. Add checking of both types, uid as string and username in setting
and getting the override.

For allowing to set the system users that are not overridden by the
active user change setting "SystemBinaryUsers" is implemented. This
string list, similar to SupplementaryGroups, is read from the
DACPrivileges group and can be defined only in the vpnd main config
file. If this setting is omitted, override is prevented only for the
root user or the user running the process (uid equals process euid).

Rename vpn_settings_is_system_user() to vpn_settings_get_user_type() in
order to return the real result of the requested user. Add enum
vpn_settings_user_type for the values.

If the user is not found return VPN_SETTINGS_USER_TYPE_NOT_FOUND. Using
this in vpn-settings.c and vpnc.c to separate the system user from
normal user and unknown user fixes the errorous use in case the override
user is being set but the user in the config file for the VPN is not
found. If there is no override set for an invalid user simply return
NULL, otherwise use the override.

The VPN_SETTINGS_USER_TYPE_NOT_SET is for cases when there is no user
set in configs. In such case no override must be used if set as this
defaults to using root user. Normal user VPN_SETTINGS_USER_TYPE_REGULAR
can be overridden and system user VPN_SETTINGS_USER_TYPE_SYSTEM cannot.

Change the finalize function (__vpn_settings_set_binary_user_override())
according to storage.c changes.
---
 vpn/plugins/vpnc.c |  2 +-
 vpn/vpn-settings.c | 92 +++++++++++++++++++++++++++++++++++-----------
 vpn/vpn.h          | 17 ++++++++-
 3 files changed, 87 insertions(+), 24 deletions(-)

diff --git a/vpn/plugins/vpnc.c b/vpn/plugins/vpnc.c
index 73012c5b..d14f0757 100644
--- a/vpn/plugins/vpnc.c
+++ b/vpn/plugins/vpnc.c
@@ -448,7 +448,7 @@ static char *create_pid_path(const char *user, const char *group)
 	if (!user || !*user)
 		return NULL;
 
-	if (vpn_settings_is_system_user(user))
+	if (vpn_settings_get_user_type(user) != VPN_SETTINGS_USER_TYPE_REGULAR)
 		return NULL;
 
 	pwd = vpn_util_get_passwd(user);
diff --git a/vpn/vpn-settings.c b/vpn/vpn-settings.c
index f3e42852..e2bfd22c 100644
--- a/vpn/vpn-settings.c
+++ b/vpn/vpn-settings.c
@@ -49,6 +49,7 @@ static struct {
 	char *binary_user;
 	char *binary_group;
 	char **binary_supplementary_groups;
+	char *binary_user_override;
 	char **system_binary_users;
 } connman_vpn_settings  = {
 	.timeout_inputreq		= DEFAULT_INPUT_REQUEST_TIMEOUT,
@@ -60,6 +61,7 @@ static struct {
 	.binary_user			= NULL,
 	.binary_group			= NULL,
 	.binary_supplementary_groups	= NULL,
+	.binary_user_override		= NULL,
 	.system_binary_users		= NULL,
 };
 
@@ -100,7 +102,27 @@ mode_t __vpn_settings_get_umask()
 	return connman_vpn_settings.umask;
 }
 
-bool vpn_settings_is_system_user(const char *user)
+void __vpn_settings_set_binary_user_override(uid_t uid, void *user_data)
+{
+	struct passwd *pwd;
+
+	if (connman_vpn_settings.binary_user_override) {
+		g_free(connman_vpn_settings.binary_user_override);
+		connman_vpn_settings.binary_user_override = NULL;
+	}
+
+	/* Setting override to root (0) resets the override */
+	if (!uid)
+		return;
+
+	pwd = getpwuid(uid);
+	if (!pwd)
+		return;
+
+	connman_vpn_settings.binary_user_override = g_strdup(pwd->pw_name);
+}
+
+enum vpn_settings_user_type vpn_settings_get_user_type(const char *user)
 {
 	struct passwd *pwd;
 	struct passwd *system_pwd;
@@ -111,33 +133,25 @@ bool vpn_settings_is_system_user(const char *user)
 	 * case after the override is reset.
 	 */
 	if (!user)
-		return true;
+		return VPN_SETTINGS_USER_TYPE_NOT_SET;
 
 	DBG("check user \"%s\"", user);
 
 	/*
-	 * Ignore errors if no entry was found. Treat as system user to
-	 * prevent using an invalid override.
+	 * Ignore errors if no entry was found. When the user cannot be
+	 * resolved user = NOT_FOUND.
 	 */
 	pwd = vpn_util_get_passwd(user);
 	if (!pwd)
-		return true;
-
-	if (!connman_vpn_settings.system_binary_users) {
-		DBG("no binary users set");
+		return VPN_SETTINGS_USER_TYPE_NOT_FOUND;
 
-		/*
-		 * Check if the user is root, or the uid equals to process
-		 * effective uid.
-		 */
-		return !pwd->pw_uid || pwd->pw_uid == geteuid();
-	}
-
-	/* Root set as user or the effective user id */
+	/* Check if the user is root, or the uid equals to process's euid */
 	if (!pwd->pw_uid || pwd->pw_uid == geteuid())
-		return true;
+		return VPN_SETTINGS_USER_TYPE_SYSTEM;
 
-	for (i = 0; connman_vpn_settings.system_binary_users[i]; i++) {
+	for (i = 0; connman_vpn_settings.system_binary_users &&
+				connman_vpn_settings.system_binary_users[i];
+				i++) {
 		const char *system_user =
 				connman_vpn_settings.system_binary_users[i];
 
@@ -146,18 +160,51 @@ bool vpn_settings_is_system_user(const char *user)
 			continue;
 
 		if (pwd->pw_uid == system_pwd->pw_uid)
-			return true;
+			return VPN_SETTINGS_USER_TYPE_SYSTEM;
 	}
 
-	return false;
+	return VPN_SETTINGS_USER_TYPE_REGULAR;
 }
 
 const char *vpn_settings_get_binary_user(struct vpn_plugin_data *data)
 {
+	enum vpn_settings_user_type user_type;
+	const char *binary_user;
+
 	if (data && data->binary_user)
-		return data->binary_user;
+		binary_user = data->binary_user;
+	else
+		binary_user = connman_vpn_settings.binary_user;
+
+	user_type = vpn_settings_get_user_type(binary_user);
+	switch (user_type) {
+	/*
+	 * If the user is not set do not allow to use override as this will
+	 * default to using root user.
+	 */
+	case VPN_SETTINGS_USER_TYPE_NOT_SET:
+		return NULL;
+	/*
+	 * User not found on the system, if no override return NULL. Return
+	 * override if set, otherwise use the binary user in config.
+	 */
+	case VPN_SETTINGS_USER_TYPE_NOT_FOUND:
+		if (!connman_vpn_settings.binary_user_override)
+			return NULL;
+
+		/* fall through */
+	/* Return override user if it is set to override other user */
+	case VPN_SETTINGS_USER_TYPE_REGULAR:
+		if (connman_vpn_settings.binary_user_override)
+			return connman_vpn_settings.binary_user_override;
+
+		break;
+	/* System user cannot be overridden */
+	case VPN_SETTINGS_USER_TYPE_SYSTEM:
+		break;
+	}
 
-	return connman_vpn_settings.binary_user;
+	return binary_user;
 }
 
 const char *vpn_settings_get_binary_group(struct vpn_plugin_data *data)
@@ -385,6 +432,7 @@ void __vpn_settings_cleanup()
 	g_free(connman_vpn_settings.binary_group);
 	g_strfreev(connman_vpn_settings.binary_supplementary_groups);
 	g_strfreev(connman_vpn_settings.system_binary_users);
+	g_free(connman_vpn_settings.binary_user_override);
 
 	if (plugin_hash) {
 		g_hash_table_destroy(plugin_hash);
diff --git a/vpn/vpn.h b/vpn/vpn.h
index 7a04ac50..fe890a47 100644
--- a/vpn/vpn.h
+++ b/vpn/vpn.h
@@ -3,6 +3,7 @@
  *  ConnMan VPN daemon
  *
  *  Copyright (C) 2012-2013  Intel Corporation. All rights reserved.
+ *  Copyright (C) 2014-2020  Jolla Ltd. All rights reserved.
  *
  *  This program is free software; you can redistribute it and/or modify
  *  it under the terms of the GNU General Public License version 2 as
@@ -125,6 +126,12 @@ void __vpn_settings_cleanup(void);
 GKeyFile *__vpn_settings_load_config(const char *file);
 unsigned int __vpn_settings_get_timeout_inputreq(void);
 
+const char *__vpn_settings_get_storage_root(void);
+mode_t __vpn_settings_get_storage_dir_permissions(void);
+mode_t __vpn_settings_get_storage_file_permissions(void);
+mode_t __vpn_settings_get_umask(void);
+void __vpn_settings_set_binary_user_override(uid_t uid, void *user_data);
+
 struct vpn_plugin_data;
 
 int vpn_settings_parse_vpn_plugin_config(const char* plugin_name);
@@ -135,7 +142,15 @@ const char * vpn_settings_get_binary_user(struct vpn_plugin_data *data);
 const char * vpn_settings_get_binary_group(struct vpn_plugin_data *data);
 char ** vpn_settings_get_binary_supplementary_groups(
 	struct vpn_plugin_data *data);
-bool vpn_settings_is_system_user(const char *user);
+
+enum vpn_settings_user_type {
+	VPN_SETTINGS_USER_TYPE_NOT_SET = 0,
+	VPN_SETTINGS_USER_TYPE_NOT_FOUND,
+	VPN_SETTINGS_USER_TYPE_REGULAR,
+	VPN_SETTINGS_USER_TYPE_SYSTEM,
+};
+
+enum vpn_settings_user_type vpn_settings_get_user_type(const char *user);
 
 struct passwd *vpn_util_get_passwd(const char *username);
 struct group *vpn_util_get_group(const char *groupname);
-- 
2.47.3

