Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418860;
	b=21pNqV6IEHenzL5DQ0juNUZbDhmOY4bKGO9hF7Jr8E4BAB56abrApCgK7LkperhZA8aY
	 h1BaBAH5bI0Ume1soDlezgLicc1zVtUC+xWMfp8uUpyOyvOuE4iJxQf0kOMcuSeC1PRpL
	 SgE6J/iWzg1YKBMMvxZz2ZCVYTCa+n9LUWrmzpGeDmRXBN7Zf2NsAZrSEjhcAYOQDgVZy
	 w+XQ1XTajvvW2y2tyH4udjHKoV53R+FS7VHUu24AJgZ53rMOIn2WTA6D34HCpK+HGiSSR
	 G8e9Mfe4cRE/WRjVQJ8K9+g4JePL9oLGHgY0eNadaMjaJ6KNNeFwWOvLvc+bDNwl64A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418860;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=91Uc3fjorcIbrYghmknvCFKeW6Ycy6qchWxWLBkDZlw=;
	b=EfdXmo79kb4jSO17TI/oBniQGaItOR7opGffTrkMmmTbNhatT/nOvXkJrQ0Up+JrAe9v
	 r4Rlc9zPzO8udlrjkF0oBxjyUbYdmGIKqnCw6kanwEOya7jOuN6dYgRQ0naUYzU0eb1h0
	 hDzfJGTkFs1dHZeTwaVgG3LMUE3FCf4I5D0RtswWjPs6eDANj4SNu+K0TNkoVhPPUgY+a
	 iuRYihYfLlZ85BdoQMuLSzRQX8QCZdU6g9ZrfroHbHwNoeTY3d9fThVlta2sBIVp3YnpM
	 ZkUj2z5yC+SknOjduzwNZ8Dn6oFxyi552ocrilbWZyrqtCJlLNpzfQL9q86ST9hvjYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=LVDBh7EM;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3142606A322
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3142606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=LVDBh7EM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=91Uc3fjorcIbrYghmknvCFKeW6Ycy6qchWxWLBkDZlw=; b=LVDBh7EMNokDacwRDpIfpm0s0O
	riwG4sPdGIwJuP6rHtgC/ZwlYHU573WcFrkSBWH5n1NrBPvkyIlh79DKJZmuf7URyKGAWvO28jldn
	85bFtjqthfeXWGAcjHjQXbi4g6EarnD5B8z/QZXpp8ZEg22JIoGUXeSAUTNg+niYlmB77QUzUDel+
	QYUVabLYDTWU94n0Z9V7oEMTEbesnt+6XAngKn7Y374qJ4IXjwAzQT2ZHlyBlS2w1Q/rB2/HYK4Oc
	gLUM2q8fnvTbsY0sA4Ktxs6ycv10Sk1bxqDWPe+07XFtbR9WB+OK54vdRGbkQFa1DpAlOUOsP71iM
	7wolf7XA==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmkg-0000000BFTK-1laK
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:00:58 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 12/41] vpn: Add support for setting user dirs via D-Bus
Date: Wed, 16 Dec 2026 12:58:44 +0200
Message-ID: <20261216105953.1634433-13-jussi.laakkonen@jolla.com>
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
X-Rspam-Score: -1.4 (-)
X-Rspam-Report: Action: no action
 Symbol: RCVD_TLS_ALL(0.00)
 Symbol: FROM_HAS_DN(0.00)
 Symbol: FROM_EQ_ENVFROM(0.00)
 Symbol: MID_CONTAINS_FROM(1.00)
 Symbol: LOCAL_OUTBOUND(0.00)
 Symbol: TO_DN_NONE(0.00)
 Symbol: TO_MATCH_ENVRCPT_ALL(0.00)
 Symbol: MIME_GOOD(-0.10)
 Symbol: BAYES_HAM(-2.84)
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
 X-Symbol: BAYES_HAM(-2.84); Message probably ham, probability:  [99.30%]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: RCPT_COUNT_ONE(0.00); One recipient [1]
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-13-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

Reorganize initialization in main.c to have D-Bus and log setup before
storage and rest are initialized. Storage requires D-Bus to be
initialized before the user change D-Bus interface is registered.

Register only unloading and loading of provider functions to storage.c
since with VPNs no preparations or post actions are required. In
addition, use the __vpn_settings_set_binary_user_override() as
finalization function to change the user for running a VPN, if it was
previously set.
---
 vpn/main.c | 29 ++++++++++++++++++-----------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/vpn/main.c b/vpn/main.c
index 042e56d7..13ef93f6 100644
--- a/vpn/main.c
+++ b/vpn/main.c
@@ -170,6 +170,12 @@ unsigned int connman_timeout_input_request(void)
 	return __vpn_settings_get_timeout_inputreq();
 }
 
+static struct connman_storage_callbacks storage_callbacks = {
+	.load =		vpn_provider_unload_providers,
+	.unload =	vpn_provider_load_providers,
+	.finalize = 	__vpn_settings_set_binary_user_override,
+};
+
 int main(int argc, char *argv[])
 {
 	GOptionContext *context;
@@ -224,28 +230,29 @@ int main(int argc, char *argv[])
 
 	__connman_log_init(argv[0], option_debug, option_detach, false,
 			"Connection Manager VPN daemon", VERSION);
+
 	__connman_dbus_init(conn);
 
 	if (!option_config)
-		__vpn_settings_init(CONFIGMAINFILE);
+		__vpn_settings_init(CONFIGMAINFILE, CONFIGDIR);
 	else
-		__vpn_settings_init(option_config);
+		__vpn_settings_init(option_config, CONFIGDIR);
 
 	__connman_inotify_init();
 	__connman_storage_init(__vpn_settings_get_storage_root(),
 			__vpn_settings_get_storage_dir_permissions(),
 			__vpn_settings_get_storage_file_permissions());
 
-	if (g_mkdir_with_parents(VPN_STATEDIR,
-			__vpn_settings_get_storage_dir_permissions()) < 0) {
-		if (errno != EEXIST)
-			perror("Failed to create state directory");
-	}
+	mode_t dir_perm = __vpn_settings_get_storage_dir_permissions();
+	if (__connman_storage_create_dir(VPN_STATEDIR, dir_perm))
+		perror("Failed to create VPN state directory");
 
-	if (g_mkdir_with_parents(VPN_STORAGEDIR,
-			__vpn_settings_get_storage_dir_permissions()) < 0) {
-		if (errno != EEXIST)
-			perror("Failed to create VPN storage directory");
+	if (__connman_storage_create_dir(VPN_STORAGEDIR, dir_perm)) {
+		perror("Failed to create VPN storage directory");
+	} else {
+		if (__connman_storage_register_dbus(STORAGE_DIR_TYPE_VPN,
+					&storage_callbacks))
+			perror("Failed to register VPN storage D-Bus");
 	}
 
 	umask(__vpn_settings_get_umask());
-- 
2.47.3

