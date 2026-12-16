Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419130;
	b=ms7iwOAWazvaCF70hh3qoUsMKS6Osf3c8f+KkHEV5MiFmtRQpnS4x9TfFfSHFC75Bhhr
	 VRWdaWTYXxBhmk6H/9Vk/XPtKcEA+tGyKecq0+SJXoBQOofMULWVgZWR4B7ZkMmz2NR4h
	 G5b+Ew8Dl4qBhVFxIR/WGSIHg/2RL8a+2gAmatCFjMGKFZiq09JeXFfqGFzDPb73ONAZG
	 o/ZUYpuYlaFtQQ2hjppzx5u2Fllajq8dR0OBv3iCwinxudiqdLuxa8pemYCOnLofCxE7p
	 b55rJtKyfKref0D2oFUwajMopBOG1VAHu/oWN0tTncdSRPmllRYhvCPqu8p1CCB3Qzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419130;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=whusgYbN1Z7YvYqutRcFy/YjtGvQkHxJlZo0jGvLLrc=;
	b=0E3mfYCi4ZxQjvw/fehk+sWwGJ7YBIysBRzxYgS/K0P/g+hG6CHC02ohyb1OAsl6bJsC
	 6h/cSVfokMD14f2+AQFCoyeW78JJzqclDXB1VUrq7pM7B/NrFxbn1o8Ja5zYLYTDwGi0B
	 9hL09gHDiTipYwdp8oyo58QkEhEz8BfXhKdm881DJiocDIbOVRhwUJopaydXfkdqo+TZ4
	 tyWH2mHOSmcawwQt80D76X2dGEv9vrRiHoSjKUnipYuWxaWMrTSdS7f4bYoWkDlfaIj52
	 GhvI/rn30JumHQJzSZsmEf2lqCeou4+pViOMcP4JlpobtJ2dHFk2Rxuc9TYEf0w7SPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b="GFzgEw/g";
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F29C606A321
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F29C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=GFzgEw/g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=whusgYbN1Z7YvYqutRcFy/YjtGvQkHxJlZo0jGvLLrc=; b=GFzgEw/gT9zljrH194jf40l1FP
	6kk0nLj63+EHrIt8jLtv04XkqMnq9yKqvooYRXWuU0o5cjwgYPvEiSn3+IKqCK39PRppHwT16WY/t
	0dPVQ6//M20iEU15nL+jZKWvQJnT3Ugkrd5s+upplBwslvMIm3yfL1T/UmKjdM2942IHe9+sG+5/9
	DxKEW/5H3gCmTPwoP/EY8+oMz6rZ26DJrB2RHUxvTy7DN1xl9ZzyOMiGKDeq2FPUmUG8YSDPe2rO4
	cENMBSViPsdQ35tELOC3QrUMf3B0ig36BzOmA8NnGEfQkmh/8fyvip1sbh0v+rjjR/ylhkd6x/rFJ
	sCiYlq0Q==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmp6-0000000BFTK-1Ld5
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:05:28 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 40/41] systemd: Add set uid/gid and dac override caps
Date: Wed, 16 Dec 2026 12:59:12 +0200
Message-ID: <20261216105953.1634433-41-jussi.laakkonen@jolla.com>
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
 Message-ID: 20261216105953.1634433-41-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

For multiuser to work, and to make it possible to change the effective
user and group id CAP_SETUID and CAP_SETGID are required. In order to
make it possible to store the WLAN and VPN information to user's $HOME
it is necessary to have CAP_DAC_OVERRIDE.

Implementation detail: ProtectHome must be set to "no" or "false" in systemd
systemd service files. The value is set/kept as "true" here hence the optional
use of the systemd-logind use.
---
 src/connman.service.in     | 4 ++--
 vpn/connman-vpn.service.in | 6 ++++--
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/src/connman.service.in b/src/connman.service.in
index 7376346e..9e1b8780 100644
--- a/src/connman.service.in
+++ b/src/connman.service.in
@@ -13,8 +13,8 @@ BusName=net.connman
 Restart=on-failure
 ExecStart=@sbindir@/connmand -n
 StandardOutput=null
-CapabilityBoundingSet=CAP_NET_ADMIN CAP_NET_BIND_SERVICE CAP_NET_RAW CAP_SYS_TIME CAP_SYS_MODULE CAP_SYS_ADMIN
-ProtectHome=true
+CapabilityBoundingSet=CAP_NET_ADMIN CAP_NET_BIND_SERVICE CAP_NET_RAW CAP_SYS_TIME CAP_SYS_MODULE CAP_SYS_ADMIN CAP_DAC_OVERRIDE CAP_SETUID CAP_SETGID
+ProtectHome=true
 ProtectSystem=full
 
 [Install]
diff --git a/vpn/connman-vpn.service.in b/vpn/connman-vpn.service.in
index 3bb52e12..cc035f47 100644
--- a/vpn/connman-vpn.service.in
+++ b/vpn/connman-vpn.service.in
@@ -1,13 +1,15 @@
 [Unit]
 Description=ConnMan VPN service
+Requires=dbus.socket connman.service
+After=dbus.socket connman.service
 
 [Service]
 Type=dbus
 BusName=net.connman.vpn
 ExecStart=@sbindir@/connman-vpnd -n
 StandardOutput=null
-CapabilityBoundingSet=CAP_KILL CAP_NET_ADMIN CAP_NET_BIND_SERVICE CAP_NET_RAW CAP_SETGID CAP_SETUID CAP_CHOWN CAP_FOWNER
-ProtectHome=read-only
+CapabilityBoundingSet=CAP_KILL CAP_NET_ADMIN CAP_NET_BIND_SERVICE CAP_NET_RAW CAP_SETGID CAP_SETUID CAP_CHOWN CAP_FOWNER CAP_DAC_OVERRIDE
+ProtectHome=true
 ProtectSystem=full
 
 [Install]
-- 
2.47.3

