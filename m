Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418890;
	b=xxUYpvui1hPaiAOsZaehMIHbAbcSc6BXSES0IUkOtp7qELjgTBuP7pNRf8IHOLWFXrPv
	 T94ZlbXtwHPasTyIWzBN2uMdbO1im0ISMV6cmhQLADxHeyu8qh/IpDr/cQj76O7tIMHt5
	 wmEl1PEgw/Dy6iU7FTY0fDOCmDmg0NwUd4yTcLfuMRlSUZ1nLUQ+NhICXAe0k7Pr30U55
	 e38IVGHA5L7LtDELEhlUDfng2gBdL5CyEMNmiOQ9qqmlaHiNusNMol2Yek020s+rVdj1P
	 zrKI7pPb6XSnHVCw+Ehzan/cPD5FR3KH7qOChIEoTI3AR77NkHXlzf4uIDMLL1auz+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418890;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=Ot2WV5JY+3XVjJZZzhK/UiQGb/dly+qhp9fqWT73qqQ=;
	b=dUDBaNI8UaAlgwlNF7oAl/bHz99bUyfzuqWMcob/1Qh/bgRR1rmU5jgPsaiUFIruH2Yb
	 Vvwp/Xig04Ncnrd0ga5g81clsi1r5ljOgxyCdoZTBVUT6D63JZ22LoZcooSbzmuKyQ0/v
	 r+NbIHTFyoCxlbBA/m++tAlqocV2cbYPHaCrbth/45eNrDG6wBBnA/eRYWaDDsDfs5PX0
	 IMyYAwhCdEz1dQ96U+4mNrE/yz4BOSVpnmyxbIzA47IWBfjrbNXWqDKweje4fdWEzXp3a
	 FIrBes78YagbGQ2IjB9w3kDOGDCy+rjgVzHnqiptBjR4ChVPo4SWOZ9l51FpvKSGCDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=Gd3wlYye;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45159606A320
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45159606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=Gd3wlYye
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=Ot2WV5JY+3XVjJZZzhK/UiQGb/dly+qhp9fqWT73qqQ=; b=Gd3wlYye9JSQRPT9pubd6RD8gC
	/77zRGmP3QZaAMJLa71NWvjRDtJud9zEXJvShIzUW9g6VwuGgzh3uh34Z9DLZaVub+WG8uKnI6sqN
	FNuFBU7XpFzZ4Oj3wBG8WPCu8CGK0FuDfL5v2wtrTzU358saHP3p4VVGM/92Vwm1hZGyIgWt19u6Z
	uFdrMSOMuA6IqUgnT0d+GZ+cE+Rdddq7PVTP1u0kmDP+uJd6nOoNqUoogn2p6IGEAaql5m392jubU
	V7j0zuotuFthDkmyrxOd/6Px3vSuLMX9tksBpThDULxxe2kfl20rwEisV4dUKqUY6Sk3cnAaGLSjU
	IOTyjO0A==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmlA-0000000BFTK-1n5J
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:01:28 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 21/41] config: Use user storagedir in load/read
Date: Wed, 16 Dec 2026 12:58:53 +0200
Message-ID: <20261216105953.1634433-22-jussi.laakkonen@jolla.com>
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
 Symbol: BAYES_HAM(-2.94)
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
 X-Symbol: BAYES_HAM(-2.94); Message probably ham, probability:  [99.73%]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: RCPT_COUNT_ONE(0.00); One recipient [1]
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-22-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

---
 src/config.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/src/config.c b/src/config.c
index f806a6d3..813853af 100644
--- a/src/config.c
+++ b/src/config.c
@@ -867,7 +867,8 @@ static int load_config(struct connman_config *config)
 	if (!load_service_from_keyfile(keyfile, config))
 		connman_warn("Config file %s/%s.config does not contain any "
 			"configuration that can be provisioned!",
-			STORAGEDIR, config->ident);
+			USER_STORAGEDIR ? USER_STORAGEDIR : STORAGEDIR,
+			config->ident);
 
 	g_key_file_unref(keyfile);
 
@@ -919,7 +920,8 @@ static int read_configs(void)
 
 	DBG("");
 
-	dir = g_dir_open(STORAGEDIR, 0, NULL);
+	dir = g_dir_open(USER_STORAGEDIR ? USER_STORAGEDIR : STORAGEDIR, 0,
+				NULL);
 	if (dir) {
 		const gchar *file;
 
-- 
2.47.3

