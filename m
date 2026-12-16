Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419116;
	b=MPh+ZM9ZB4I3Uieebhq5lsFwCpNGOhWHf+Jh/GcvnOkYeOmJs7yh59PrJkqOwnUMYrgs
	 Grn+AoD37FX0dXQktVDPOMFEVZOfBkSajAXTi2CLCYjd3peLxGFrZXA/5Mw2YWCgoOBfe
	 5hUthdbBnGEzZYMR8sIIZ3Ciys03uRLr6tVVl76V/zpz1SL5zfFa7gPT2Ty+iPQQgaaz4
	 LKxWB+QmFR8esmme4IIfglgV7qWmN2yvaR6DE5ccPQ2Ztme0MjLR2KJPtW9QfU3hksBLC
	 dh4j1fjD7OIA3YxlYvAl6FoOcHzipbl/6cV8E5JAEeurj8tHcWdRsJxUNO8rFfwGdlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419116;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=pyYEeZ1mUGwP2L8MGK8i3pprsAeblMkIH9V1NmlgfiA=;
	b=J6l/BKOxJvymc5qtSZSX1qVXeGsbgCH54HQpCyCyiYtm3LP6cT6vBa3LJivQZwuh0SwS
	 ByVAB4geqTJ1TtBIWR1Y9MmiW8Yqxnygn65JBp1ZPZG1k8An3Fu1Vz93WruWz1PpsXwI8
	 3lExil2oEhGrF3kA58xG2ZmbHBddKu72f9tF7V6o0X3KUMUtomFO7OxJt/HTVBwIY03lA
	 3gjzFci5baIoiaN6sG6QkToQPjd9TXKVI5GR+roTndFX+5jrhm7zgyNE6GkgBGuYlVdAE
	 hGaXr7Jt3UAJGcMsheDIWKRFE92DSWSCahyEHpWoZ58eJJp4QkwdcJOdo68E8IayyQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b="gDo/c7oY";
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BEB6606A32E
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BEB6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=gDo/c7oY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=pyYEeZ1mUGwP2L8MGK8i3pprsAeblMkIH9V1NmlgfiA=; b=gDo/c7oYHw69l+qlsrhyIj9UCH
	CpEqm/xerBp4rmM2pUQcL2HljcaRedS16/nWP5IFGyiSuQiHrPE2AWGQLb1ANeDWcBseFq8z9Nc/d
	7LG+ktZfd0ZlwAStpESyvM5xp/w1ySozatfaQXyYTBpmWrCg97oqpue5+OJVfDWPoQsrSPGaZyuUE
	ks69oigQTvs/1w3qgmFLaeNlBTr9D3keW8N9rYSzyTFHsYe4IZ5R7ysOJGA246y8pHU7d6Rm7aDKa
	9dsXcxi/SVu17zwTYJLZyiSpv0UDSOa2HBodnH+ht93UWfidd43FRZ/KbFokEkdVTiOgPp0yAXhJR
	tT5qLGZw==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmos-0000000BFTK-3zsY
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:05:14 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 32/41] session-test: use DEFAULT_STORAGE_ROOT for the policy dir path
Date: Wed, 16 Dec 2026 12:59:04 +0200
Message-ID: <20261216105953.1634433-33-jussi.laakkonen@jolla.com>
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
 Symbol: BAYES_HAM(-2.92)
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
 X-Symbol: BAYES_HAM(-2.92); Message probably ham, probability:  [99.66%]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: RCPT_COUNT_ONE(0.00); One recipient [1]
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-33-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

---
 tools/session-test.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/session-test.c b/tools/session-test.c
index 48191d47..d084b301 100644
--- a/tools/session-test.c
+++ b/tools/session-test.c
@@ -32,7 +32,7 @@
 
 #include "session-test.h"
 
-#define POLICYDIR STORAGEDIR "/session_policy_local"
+#define POLICYDIR DEFAULT_STORAGE_ROOT "/session_policy_local"
 
 enum test_session_state {
 	TEST_SESSION_STATE_0 = 0,
-- 
2.47.3

