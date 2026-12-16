Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419116;
	b=fv6gqhqIc4hi5r5IV4yHDat4yUZb4dwanwI4uCyhDGODw6mKYLF3rvBkkx+ZDf/HA7UY
	 jD3342yiL034Qq+eAI0y6GPpEWeP2EKkSRcl/ejUtasVOohHbgIx0qWpuH82BuQARQ+XV
	 MqaBPsTQJbM+FPiCCOfBZgPF851r4fWYW6Jipe8FLGHrzoUt7lx2N/M4c6tvg1A1k0YMo
	 Hv4jlFmh6PqtzbFmaqcPqLChFZ1gkTR3qg0Ybl0kMTCPiQ6MqVlVRmlmd58sGfALpZznJ
	 VxU8pB9sA1pGnqIFCZ8MKFfy+jPUiKeXfIUfotJhIibtCLO/CYehW0+jIJqp6HzKWFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419116;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=pnT3ACmZqg4ZtAQt/qpUEhC2bMTDDiSr2DufpHfP/lo=;
	b=v4e7HtY30amEd1UglQPwHqXrsttXqpub8kT25I7gmAoEvIhIFB5vwU0huPn0uNe0r6p4
	 RsLbG7PoS2bbfUSlhgdidvvQlG9nMuP4Ms1gykE2027S828W1UQsAzYh29DPbmg0XQGxx
	 g/umzxRT82VGUTFGzf3Dr6gbkTEIYMVAAYFGPpfBO19U3fvgAP/IwK9i0WG5l4P82xq5B
	 nYrBBqoyIuU6idMfcNRC9bzQsNRfZTuX00g4BVYmoHwwYM7JLvk6z+9JdsVx8uNeLgCQx
	 p2PBzi7oNTEUFrFDaodrjfFF5jc1FrEGPWZvyXOrAcPHmIK45RfziyBs/CGJUVE3WUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=tZdIoq49;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F290B606A327
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F290B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=tZdIoq49
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=pnT3ACmZqg4ZtAQt/qpUEhC2bMTDDiSr2DufpHfP/lo=; b=tZdIoq4956ZijRR4oRgGqD1nqc
	xJjt2Wkh+fG1s77EYJplJ1iOyPjPxoJeo6D4GQXq+YhldFo4fSKbS4sojUdSFodanOzlzrn2QWCZF
	g0yu48DOl5FCSEhv8WzQtH4FZtaK9LCIKQG1Fk5x7nR0B4U0h/k2rj6Wj6ItsgLBnxOP47UyIJgbo
	F/yQb0Qx3lhsUFxwODO/2u2gMUAXfgz2+d6fffEqeSZN8LvZ1dv5SR9SfuAaVAN021To/fhgBFFqg
	ebxxG9vYCCryL95klrnOxbQWoiVSGqU1BvPvUVDoDt9mmh38Jf6DYQgkTIUjwnb0tHXFs/Tff+fhA
	AiMozvSA==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmos-0000000BFTK-0yZl
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:05:14 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 29/41] technology: Create settings file in user change post command
Date: Wed, 16 Dec 2026 12:59:01 +0200
Message-ID: <20261216105953.1634433-30-jussi.laakkonen@jolla.com>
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
X-Rspam-Score: -1.1 (-)
X-Rspam-Report: Action: no action
 Symbol: RCVD_TLS_ALL(0.00)
 Symbol: FROM_HAS_DN(0.00)
 Symbol: FROM_EQ_ENVFROM(0.00)
 Symbol: MID_CONTAINS_FROM(1.00)
 Symbol: LOCAL_OUTBOUND(0.00)
 Symbol: TO_DN_NONE(0.00)
 Symbol: TO_MATCH_ENVRCPT_ALL(0.00)
 Symbol: MIME_GOOD(-0.10)
 Symbol: BAYES_HAM(-2.54)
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
 X-Symbol: BAYES_HAM(-2.54); Message probably ham, probability:  [97.95%]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: RCPT_COUNT_ONE(0.00); One recipient [1]
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-30-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

Move the global offline mode initialization from
__connman_technology_init() into a separate function that can be called
also when the __connman_technology_load_from_config() is called as a
post-user change function by storage.c and there is no settings file for
a new user. This ensures the same functionality as when multi-user is
disabled, the initialization creates default settings file with offline
mode only. This change affects only to new users and the function as a
post() function still returns 'false' as there is nothing to process in
this case, all technologies are still off as changing away from previous
user has disabled them.

With return value false the function still indicates that the post()
call was not complete. In this case it is a bit misleading to printout
the message as warning so changed to debug only, since this is a quite
normal action to do with new users.
---
 src/technology.c | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/src/technology.c b/src/technology.c
index 0c08caa6..bb90cea8 100644
--- a/src/technology.c
+++ b/src/technology.c
@@ -1925,6 +1925,14 @@ bool __connman_technology_disable_all(void)
 	return ret;
 }
 
+static void initialize_offline_mode(void)
+{
+	global_offlinemode = connman_technology_load_offlinemode();
+
+	/* This will create settings file if it is missing */
+	connman_technology_save_offlinemode();
+}
+
 bool __connman_technology_enable_from_config()
 {
 	GSList *list;
@@ -1937,7 +1945,13 @@ bool __connman_technology_enable_from_config()
 
 	keyfile = __connman_storage_load_global();
 	if (!keyfile) {
-		connman_warn("No global settings found, all techs are off.");
+		/*
+		 * When the settings file does not exist create it similarly to
+		 * technology is initialization. This concerns new users only.
+		 */
+		initialize_offline_mode();
+
+		DBG("No global settings found, all techs are off.");
 		return false;
 	}
 
@@ -2272,10 +2286,7 @@ int __connman_technology_init(void)
 	rfkill_list = g_hash_table_new_full(g_direct_hash, g_direct_equal,
 							NULL, free_rfkill);
 
-	global_offlinemode = connman_technology_load_offlinemode();
-
-	/* This will create settings file if it is missing */
-	connman_technology_save_offlinemode();
+	initialize_offline_mode();
 
 	return 0;
 }
-- 
2.47.3

