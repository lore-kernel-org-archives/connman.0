Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418881;
	b=bVmvrTY2P0nvuE5H8tKRjOIunFVbtG5ra33A9JdfgH2f8BI3W+5AvM1GnSJ1axry/FjA
	 ZDd/pyhKmK/ACyvUxqQTqGdBlKIY8u7Gh9wW7vDvoMF3KOmqU5xuTCKa53OLy9X158g8u
	 hJTA83IOvKThJdxxcHLhR/z0qrFWdFwjp1EwK803LAMHDg1A2m/Qid+9/zcCePMkWhnyN
	 0RJftbOD/6ANAoPFDt0xoLy3Gk3j2rcvHJd1TuCgV0rN6dkStYgRFcoOfH/c49QbmRhdU
	 krEb0nbYb6rl+Syi4jh3+RWhFlzFidmyKRL3Sr6InCKcqNm37fgKPdJAL+SH8EIypmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418881;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=Z3+LgT6BUc5gue9oYfg6GBFSmqM/bAPvl7OBrMHeQhE=;
	b=GE+cBBslJ06391g/8khnvMsq9eI6uBjkJsgO1AefbIm2hOr58CNoz8AEWiyCWWgE1P04
	 myRD7+LCiNcgmQ2JKDmoDVOa0NhBrUvyxmQooQWZkcBw22OqP9bpXCfEj72WgK9W1nXqA
	 xhIQW1C6/QTY9H/CC/2nmL4CvRptac9d1gfrtZBAnjWzgWfdD1mOIUJdMmN1G0gCip96U
	 +X1tOzor2ZVdRixp4acQlfXKwMCQ/475l2bcSqXrPUar+kcCewQaMzmyu2SkJ/N5lwVyO
	 ZdDrKqyw75uLHdv+4sDdQq70AIvDQr/MhgSaJ0hR93lbMxPG9398ctzo92lAXZy/E2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=ufyZ0zoi;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB2C606A332
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DB2C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=ufyZ0zoi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=Z3+LgT6BUc5gue9oYfg6GBFSmqM/bAPvl7OBrMHeQhE=; b=ufyZ0zoitHP8gwonoG6Ii07TDA
	r4NDSx5sGscCwYljOcKKpqEqx+DLYiR4oJV/l2UaTeQRFC+No8/F4Gf54kCfqQlQ2MiZimvu7vJEH
	xKEox41fAa3g9kCU11liRZPtGvHsK/aOdlYUIxO5zKt1nIxI587rXKaOjzWDGLbmfcBPop0vLNu8K
	PA547yNY3cAyuiSKEphAgsLGjKvqhSprp9+KZcanwxOg1z+41diKbaO8wh2R+j9HN+FwOHkmFYAat
	KJvP8V4Dqanxv2Z9EgsxnmAFbTQRSn1bNoQlc27QD2YZMbytfHzWT56UFUXV85BeW6F5fKhEaCqGh
	sGS3pexQ==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdml1-0000000BFTK-3pFY
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:01:20 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 18/41] technology: Disable all techs regardless of the keyfile
Date: Wed, 16 Dec 2026 12:58:50 +0200
Message-ID: <20261216105953.1634433-19-jussi.laakkonen@jolla.com>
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
 Symbol: BAYES_HAM(-2.86)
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
 X-Symbol: BAYES_HAM(-2.86); Message probably ham, probability:  [99.41%]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: RCPT_COUNT_ONE(0.00); One recipient [1]
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-19-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

Disable all technologies even when keyfile is missing. Even though
missing keyfile usually means that there shouldn't be any technologies
enabled it can be that the keyfile has been already manually removed or
deleted prior to calling the __connman_technology_disable_all(). Utilize
the return value as a indication of failing to disable a tech instead.
---
 src/technology.c | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/src/technology.c b/src/technology.c
index 87194e8b..0c08caa6 100644
--- a/src/technology.c
+++ b/src/technology.c
@@ -1871,19 +1871,8 @@ bool __connman_technology_disable_all(void)
 {
 	GSList *list;
 	GSList *devlist;
-	GKeyFile *keyfile;
 	int err;
-
-	/*
-	 * If there is no keyfile present then none of the technologies are
-	 * enabled. Disabling of the technologies is skipped as all should be
-	 * off.
-	 */
-	keyfile = __connman_storage_load_global();
-	if (!keyfile) {
-		DBG("no keyfile found, all devices should be off.");
-		return false;
-	}
+	bool ret = true;
 
 	for (list = technology_list; list; list = list->next) {
 		struct connman_technology *technology = list->data;
@@ -1923,6 +1912,8 @@ bool __connman_technology_disable_all(void)
 				connman_warn("technology %p state change not "
 							"notified",
 							technology);
+		} else {
+			ret = false;
 		}
 
 		if (err != -EBUSY)
@@ -1931,9 +1922,7 @@ bool __connman_technology_disable_all(void)
 		DBG("result %s", err ? strerror(-err) : "ok");
 	}
 
-	g_key_file_unref(keyfile);
-
-	return true;
+	return ret;
 }
 
 bool __connman_technology_enable_from_config()
-- 
2.47.3

