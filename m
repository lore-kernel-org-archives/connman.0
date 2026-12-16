Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418830;
	b=dA183lCOwyz4TQO8/8jKY1j4y8vorS6C4HfOplQEDS6ojqb3EmczLHj+xEZAx0gjCCpT
	 3ULOeoGJiw+g7adnUG/+FhTlqO6gHS0xDcBuFl9YNGspg5UvIwZ2Wh+I9KY7Gotj/MW43
	 NRm8uonBSKXAmMxZofF+5mptI8RiFiRrm9HlEScT8ig52XjgPsZDsFeW5T8Frqh1NpK96
	 38K9XKQQR3c1aB9nEAMswLLZoMAUGQkwBowznaEEsw8jPGmU/Oc5XrfPvrZUXvnWjz2Io
	 0RgogItMiWd+bP5y8Ia9J89vnUq0FERPJKutSk1djjoMN+BRi9co+tbZZOwrEzcr2ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418830;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=uHT+Y0cBDFJPdpOUHnFITNuwSyXNcK0h7ZvmObbBW4o=;
	b=omORNH98tTiGFlX7lEyJYYqnVvzUzG/EJVOB4nPIxYzWB4MEhkwuLalcxSNU6rWMPoJ1
	 Ll5+FHjJEZ8fwvJ0MaEGzYl2+d5MU8z9M77fatij6RhVYC1sE2S4TibnjOAW1OLkCW/OI
	 z5Yyuxb9gVfuTgTmMvPPjuvYq7ucQbkhka+17nJaWJat0s7uZ2PDqUtTL2tOKFoutYZRr
	 efgx4rKwUPBwFAgSHQxbXTyWlB1yKU3GRGfazZSraAEWvI2VMiMODIELRPrd/D8Jyw/wj
	 fZTSWCsKlZqodwINdzTS879HPHGAlmg7SgqBiZFPVPpShIRmHV4jFV5PNHdDdx2Yk+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=fg6Yk2o7;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DEA0606A320
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DEA0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=fg6Yk2o7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=uHT+Y0cBDFJPdpOUHnFITNuwSyXNcK0h7ZvmObbBW4o=; b=fg6Yk2o7awmH6MBwvqQPtAvBrM
	egs8bC19r317DCtuXPHsYeFvwipuCY7/HcGfDO+hAR/VhVZcNDSyG9HCCQ8mGV10sL6WNTN6Hrgpn
	HN+vxCxGzGu499Kr18Sj0NOYaXnzWGmgXKFG2SXxLjymI33pzf03AXtfCFGfQKtEhdapm0FEaY+Yl
	ohsafUcPqi6sNIQhR5SVCzXHtw00F7FdSsiTL21enoRWUkgZ559IRyUgaKibQvbgPd0WNLZpy8JJx
	+Z/4W1l/olcHG4iwUGPTY2bbUuDZiUbBvjG9nOt8YZ+T8JRU8Upn37ay5mGdpmuMwPcSJRV4IPzL0
	OFSZY2TA==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmkC-0000000BFTK-2e8u
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:00:28 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 05/41] vpn: Expose state dir func to plugins and fix storage dir return
Date: Wed, 16 Dec 2026 12:58:37 +0200
Message-ID: <20261216105953.1634433-6-jussi.laakkonen@jolla.com>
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
 Message-ID: 20261216105953.1634433-6-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

Expose vpn_settings_get_state_dir() to plugins and use it instead of
buildtime vpn_statedir.

Return default storage dir if not set in VPN settings.
---
 Makefile.plugins | 6 ------
 vpn/vpn.h        | 6 ++++++
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/Makefile.plugins b/Makefile.plugins
index bd5049ec..466eb490 100644
--- a/Makefile.plugins
+++ b/Makefile.plugins
@@ -80,7 +80,6 @@ vpn_plugins_wireguard_la_SOURCES = src/shared/mnlg.h src/shared/mnlg.c \
 					vpn/plugins/wireguard.c
 vpn_plugins_wireguard_la_CFLAGS = $(plugin_cflags) @LIBMNL_CFLAGS@ \
 					-DWIREGUARD=\"@WIREGUARD@\" \
-					-DVPN_STATEDIR=\""$(vpn_statedir)"\" \
 					-DSCRIPTDIR=\""$(build_scriptdir)"\"
 vpn_plugins_wireguard_la_LDFLAGS = $(plugin_ldflags)
 vpn_plugins_wireguard_la_LIBADD = @LIBMNL_LIBS@
@@ -101,7 +100,6 @@ vpn_plugin_objects += $(plugins_openconnect_la_OBJECTS)
 vpn_plugins_openconnect_la_SOURCES = vpn/plugins/openconnect.c
 vpn_plugins_openconnect_la_CFLAGS = $(plugin_cflags) \
 					-DOPENCONNECT=\"@OPENCONNECT@\" \
-					-DVPN_STATEDIR=\""$(vpn_statedir)"\" \
 					-DSCRIPTDIR=\""$(build_scriptdir)"\" \
                                         @LIBOPENCONNECT_CFLAGS@
 vpn_plugins_openconnect_la_LDFLAGS = $(plugin_ldflags)
@@ -120,7 +118,6 @@ vpn_plugin_LTLIBRARIES += vpn/plugins/openvpn.la
 vpn_plugin_objects += $(plugins_openvpn_la_OBJECTS)
 vpn_plugins_openvpn_la_SOURCES = vpn/plugins/openvpn.c
 vpn_plugins_openvpn_la_CFLAGS = $(plugin_cflags) -DOPENVPN=\"@OPENVPN@\" \
-					-DVPN_STATEDIR=\""$(vpn_statedir)"\" \
 					-DSCRIPTDIR=\""$(build_scriptdir)"\"
 vpn_plugins_openvpn_la_LDFLAGS = $(plugin_ldflags)
 endif
@@ -137,7 +134,6 @@ vpn_plugin_LTLIBRARIES += vpn/plugins/vpnc.la
 vpn_plugin_objects += $(plugins_vpnc_la_OBJECTS)
 vpn_plugins_vpnc_la_SOURCES = vpn/plugins/vpnc.c
 vpn_plugins_vpnc_la_CFLAGS = $(plugin_cflags) -DVPNC=\"@VPNC@\" \
-					-DVPN_STATEDIR=\""$(vpn_statedir)"\" \
 					-DRUNSTATEDIR=\""$(runstatedir)"\" \
 					-DSCRIPTDIR=\""$(build_scriptdir)"\"
 vpn_plugins_vpnc_la_LDFLAGS = $(plugin_ldflags)
@@ -155,7 +151,6 @@ vpn_plugin_LTLIBRARIES += vpn/plugins/l2tp.la
 vpn_plugin_objects += $(plugins_l2tp_la_OBJECTS)
 vpn_plugins_l2tp_la_SOURCES = vpn/plugins/l2tp.c
 vpn_plugins_l2tp_la_CFLAGS = $(plugin_cflags) -DL2TP=\"@L2TP@\" \
-					-DVPN_STATEDIR=\""$(vpn_statedir)"\" \
 					-DSCRIPTDIR=\""$(build_scriptdir)"\"
 vpn_plugins_l2tp_la_LDFLAGS = $(plugin_ldflags)
 endif
@@ -173,7 +168,6 @@ vpn_plugin_objects += $(plugins_pptp_la_OBJECTS)
 vpn_plugins_pptp_la_SOURCES = vpn/plugins/pptp.c
 vpn_plugins_pptp_la_CFLAGS = $(plugin_cflags) -DPPPD=\"@PPPD@\" \
 					-DPPTP=\"@PPTP@\" \
-					-DVPN_STATEDIR=\""$(vpn_statedir)"\" \
 					-DSCRIPTDIR=\""$(build_scriptdir)"\"
 vpn_plugins_pptp_la_LDFLAGS = $(plugin_ldflags)
 endif
diff --git a/vpn/vpn.h b/vpn/vpn.h
index 1f8c8fcd..7a04ac50 100644
--- a/vpn/vpn.h
+++ b/vpn/vpn.h
@@ -114,6 +114,12 @@ char **__vpn_config_get_string_list(GKeyFile *key_file, const char *group_name,
 bool __vpn_config_get_boolean(GKeyFile *key_file, const char *group_name,
 			const char *key, bool default_value);
 
+#ifndef VPN_STATEDIR
+#define VPN_STATEDIR vpn_settings_get_state_dir()
+#endif
+
+const char *vpn_settings_get_state_dir(void);
+
 int __vpn_settings_init(const char *file);
 void __vpn_settings_cleanup(void);
 GKeyFile *__vpn_settings_load_config(const char *file);
-- 
2.47.3

