Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419116;
	b=feMeF5T/5Cg/5taGI0n2vSwyEzpseUtQpas6WInH4TF36cLdjgKXdu/3Qc/eCxb7hAWh
	 /HdZMB4rdK+MfiBIVY9fITOLHGK8/rkdLs+3WDHqOgRig34zy034lmm6NyjC2mfF5rvOm
	 H6LrK1nHQ7dwfk5WyPSCFvGK8eg6a3ZQP7jn6Gopq+2D3aZ4Xo3yoFdZRwpwSxHwsDHI5
	 tAqfxw5sUfETAGEH4690lIwSRRWzMFFYnERTaTcJab5Ae0NLrOMuMcnWYpotFAFtDuQH1
	 0V7Gz+XKXSXaXqHyzD2gJAXeK4TM9BmiKQPxROy8Nt9ezrlf7RTaBZRZ8e9ElQPqYoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419116;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=CrA9MedbgRaofYhWXAdgMzzRKv0sBSiEQYitxhcmFZ8=;
	b=OqTotLTKQj5/XtoUou5bwgECojxtfca2xB/Fy6xL29JUeSi32TMQgYDdzrebt6z28XKq
	 qYcpwBwIwkRlTx7kHe3dPZoTQQ/SG5VvO5AHV2/ptOTy+vbfY2kQ+IvjCLLVQe+1QrRK7
	 wVMbys7wlchjCfqhg2VB2ZsekXBV2LoE2CV9NxpmDeZhrkYeYQrDEZwY7He2VGShz1Rhn
	 CFA8Git9R12I4tD5bFWY76rqBRN3AUtXb/IQfUecjUPzKHqGi2UgI+pV60feGldT+CTQl
	 RVhqC+pV1ITvSH1iy+o+3wvFbSk1HfzyD4WsFKMpvuRvfrlBDxZAgW715Ci0zFTRbZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=jhWbvbdW;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FDFC606A31F
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FDFC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=jhWbvbdW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=CrA9MedbgRaofYhWXAdgMzzRKv0sBSiEQYitxhcmFZ8=; b=jhWbvbdWXwp+GztIGQwuyIUNfm
	VH8tweVRt7MmM/L2EZQU8ZKpH7UfDm7qPy9ehSWT/0R17z+nyIa8ppddE2wMbuNCOzXHS99RiPbba
	a+Y1p2bsZCHWabxqI6oWdrg84cPtemm498YKzRNoJhnQGj0vnuDYVOLRICmSLHQtyEi0lQjCfziHR
	fWyRMgEd9Iqsm4wJaiLxT++iWjdoXP86v7YFDa82XsLkGb8RohP34F5NKRzMARGrOXxc46P0CK16S
	Au8RPwbr1rqeSR119ePu0M/iy1383XF8tLBEO2hMv2WM33xKjNiyVfl+4ZjGrY7lCUYfPk6VyytSf
	gqxVzaMQ==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmos-0000000BFTK-2MgA
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:05:14 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 30/41] vpn-provider: Report if saving of provider fails.
Date: Wed, 16 Dec 2026 12:59:02 +0200
Message-ID: <20261216105953.1634433-31-jussi.laakkonen@jolla.com>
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
 Symbol: BAYES_HAM(-2.98)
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
 X-Symbol: BAYES_HAM(-2.98); Message probably ham, probability:  [99.93%]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: RCPT_COUNT_ONE(0.00); One recipient [1]
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-31-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

Return the real result of saving operation in vpn_provider_save() in
addition to reporting the result.
---
 vpn/vpn-provider.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/vpn/vpn-provider.c b/vpn/vpn-provider.c
index 192ac1e1..cd66949e 100644
--- a/vpn/vpn-provider.c
+++ b/vpn/vpn-provider.c
@@ -1259,6 +1259,7 @@ static int vpn_provider_save(struct vpn_provider *provider)
 {
 	GKeyFile *keyfile;
 	const char *value;
+	int err;
 
 	DBG("provider %p immutable %s", provider,
 					provider->immutable ? "yes" : "no");
@@ -1322,10 +1323,14 @@ static int vpn_provider_save(struct vpn_provider *provider)
 	if (provider->driver && provider->driver->save)
 		provider->driver->save(provider, keyfile);
 
-	__connman_storage_save_provider(keyfile, provider->identifier);
+	err = __connman_storage_save_provider(keyfile, provider->identifier);
+	if (err)
+		connman_error("Provider %s was not saved: %s",
+					provider->identifier, strerror(-err));
+
 	g_key_file_unref(keyfile);
 
-	return 0;
+	return err;
 }
 
 struct vpn_provider *__vpn_provider_lookup(const char *identifier)
-- 
2.47.3

