Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419125;
	b=yaPDCwJyTwNn+SGkL06FNnNi0ZmxozDycGq1G1g0/sC17imrkk3BN5gsxZZ7oK206azA
	 rLqX1Y1dVmu+UyCXFnfDTF/0m+NFHc7khfGljPET3zuvq/8ZRakOEX51Tz0U4kDJvj9zJ
	 xLbe80RQf3CidMDNrRZWgdmhwz0Y1jiVZ9pqRB/zJQuA2HtzTI/qMAFVdOJYz3ekFUAtL
	 g9iqPaz51hCb3DfacZK35RtQsbPeXcqRhVi5FQnfFElRXGcrxye96bjXfs65HXElzs6qf
	 8dAvJy3aJ50M1WmDFWub1AetFKhHvD8BSCgIPu2qwOPLQmf8HSniELmIagkBx1eDVmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419125;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=lp92n1DnDECN9JSP/4484LxWdoLJnQ98BUz4P6/w5xA=;
	b=SGQrN8VABHVvpeWZT2QPu3SGLlyb/nbqoPEGOFD+xDXc23xCN7vGB3OhN4LVWA+NbsFb
	 ODKjdJjOgTiEuVrZXGuAV2F+j3+SCeuyEAQxzHWZAGYO2VeJ4hGfQ6wAc9pYYFsRLPZUA
	 vSzURdUv3CmmnCh79C6EJJluNKt/CCG3dXYJD8xO56TAb2D3TksDOL3eSY40Q2OjTaaIc
	 FurF82KtKMzu+Ht2ncq1BGtwtKEs56D88bRhxblMP4ZXk94RP9a83XTsw3+jKyrs/cAGE
	 t0UOPlGQUWn4GXzxDhuT4IfpTc5RKEtMgAK/FZsVOWP+wU98Kl9bGESkWBNpzkhRyOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=cvJ8YFpR;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F18606A31F
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56F18606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=cvJ8YFpR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=lp92n1DnDECN9JSP/4484LxWdoLJnQ98BUz4P6/w5xA=; b=cvJ8YFpRU4BD7tYyAIuNgWCcDl
	qLQy+JawnDF3BvLqTCPXi1nXTvRBxzAp+xucg9jATID3zsvB8rrYJ1O05Od1DQRcp9GAAEIIyMYc0
	xkzrbex2JDpVfbHYxzmRh6CsWXmTHQwCzk1pUYNRAeSLJS0qdTjrYR7tcW6ye0NtRoz7qkevgbMeq
	IUqrg+O0RZzxCym46pBO+euGqq5k0p81dgFyVYN7+Gn0JN00OS3kKi+o4HLUmJlV6CJypwS/KvN3q
	3oWTKmfwTPGM5wtuJFKzi/zj8n+VTQRHKpBnnLw88+lc4gotfRhEd73q41sEX6BEIN4jdbdBWfILQ
	dRczL77A==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmox-0000000BFTK-1oVr
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:05:23 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 37/41] build: Fix VPN plugin builds after multiuser changes
Date: Wed, 16 Dec 2026 12:59:09 +0200
Message-ID: <20261216105953.1634433-38-jussi.laakkonen@jolla.com>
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
X-Rspam-Score: -1.5 (-)
X-Rspam-Report: Action: no action
 Symbol: RCVD_TLS_ALL(0.00)
 Symbol: FROM_HAS_DN(0.00)
 Symbol: FROM_EQ_ENVFROM(0.00)
 Symbol: MID_CONTAINS_FROM(1.00)
 Symbol: LOCAL_OUTBOUND(0.00)
 Symbol: TO_DN_NONE(0.00)
 Symbol: TO_MATCH_ENVRCPT_ALL(0.00)
 Symbol: MIME_GOOD(-0.10)
 Symbol: BAYES_HAM(-2.89)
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
 X-Symbol: BAYES_HAM(-2.89); Message probably ham, probability:  [99.54%]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: RCPT_COUNT_ONE(0.00); One recipient [1]
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-38-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

Fix VPNC plugin build by adding -DRUNSTATEDIR.
Fix L2TP plugin build by adding -DVPN_STATEDIR.

Each plugin uses these values differently. VPNC creates a pid file,
whereas L2TP creates configuration for the daemon to use.
---
 Makefile.plugins | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Makefile.plugins b/Makefile.plugins
index 466eb490..07f46ac9 100644
--- a/Makefile.plugins
+++ b/Makefile.plugins
@@ -128,7 +128,7 @@ builtin_vpn_source = vpn/plugins/vpn.c vpn/plugins/vpn.h
 if VPNC_BUILTIN
 builtin_vpn_modules += vpnc
 builtin_vpn_sources += vpn/plugins/vpnc.c
-builtin_vpn_cflags += -DVPNC=\"@VPNC@\"
+builtin_vpn_cflags += -DVPNC=\"@VPNC@\" -DRUNSTATEDIR=\""$(runstatedir)"\"
 else
 vpn_plugin_LTLIBRARIES += vpn/plugins/vpnc.la
 vpn_plugin_objects += $(plugins_vpnc_la_OBJECTS)
@@ -145,12 +145,13 @@ builtin_vpn_source = vpn/plugins/vpn.c vpn/plugins/vpn.h
 if L2TP_BUILTIN
 builtin_vpn_modules += l2tp
 builtin_vpn_sources += vpn/plugins/l2tp.c
-builtin_vpn_cflags += -DL2TP=\"@L2TP@\"
+builtin_vpn_cflags += -DL2TP=\"@L2TP@\" -DVPN_STATEDIR=\""$(runstatedir)"\"
 else
 vpn_plugin_LTLIBRARIES += vpn/plugins/l2tp.la
 vpn_plugin_objects += $(plugins_l2tp_la_OBJECTS)
 vpn_plugins_l2tp_la_SOURCES = vpn/plugins/l2tp.c
 vpn_plugins_l2tp_la_CFLAGS = $(plugin_cflags) -DL2TP=\"@L2TP@\" \
+					-DVPN_STATEDIR=\""$(runstatedir)"\" \
 					-DSCRIPTDIR=\""$(build_scriptdir)"\"
 vpn_plugins_l2tp_la_LDFLAGS = $(plugin_ldflags)
 endif
-- 
2.47.3

