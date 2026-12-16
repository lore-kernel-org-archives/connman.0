Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418891;
	b=XK51RWX70kpnIMYOs1Nr4iqtZx+bk4kF4hSGij4LyCMHBCmNaepyhDUeN1J81RRo8gfk
	 cIW43CEDHJJj1lD8xoyU1Vma/ZPviLOa2VfOdsJJEB6hsE7xH14bPc0ZJ8tlKzUTyZgHu
	 l8YzD5dQNCQZz2PXd8fqZxw0asdYvmOHPbbSWVkPppgTCv0yo+EOrvF3x6RieDQk3fHyQ
	 j6MInisbxhrvzOIrhbeRthRVbZc/xp4sHdl5Z43C7FUPD4z+4ekrmgAy3nhN+sVEhLUsk
	 HFWJuGIsCQjO8Ih35Veg1tpjZh25P0gE6k3mbkLvCgDKsqeQeYJ8gCYYrUX/QXAZ/RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418891;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=TvXcj8r2d4Cq+DjN2eTQpSCMUFL2rUhG9yslXA42a7Q=;
	b=wgysKIFah8Kbzte76cjkRoGjPgfLtiQz+ast92lbwv1j242OAWGkajOBkLFXcOZzxrJG
	 XtcGJ7VctRMnFT3Mq8PR1V4WqdtsojASJ+3NRPWB455ihISb87Gu0V+k8eN8eb9FHaIaV
	 hHKYoCYLKL6PWdSz9qugzQyQOP4VDHp9vILt7QhsADgyeWOQ3vR43+rj/XUAnxPAlByk8
	 n1VWGw+5A6klMgSZst8W8qaYfGVz88Y5yxX2I0PDhGr7Aoi72Zt4zAfDFFhNnidFoDqHe
	 uglctvPwUWwa3Pn91u/aRGpCCz2jCq9J4S31x3E/qsQzh21LI7Tsv2kARuEnIa359Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=ldigNAMI;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45214606A322
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45214606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=ldigNAMI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=TvXcj8r2d4Cq+DjN2eTQpSCMUFL2rUhG9yslXA42a7Q=; b=ldigNAMIfNJeAAShnm/gbxxvAr
	H1jPj5yR7KqRV6flssR4+c6p5ftVGHcCLTTVL3TyH9/veTO6fS8iTZsHDnlgQhMt518rXsiGsMCao
	ISRA5fLzpXp3f//nIq1H/1VbOoA/8HwMTXPwuEA9UvYDQ+XBE/DdKuNtsPCFZKZKpzLHtLD5O1gsH
	HMzB7jvtF+bO7l8nYArHvdjI4uNeaEk5BYtX3rdxA+iURKdmU/M/0QrzH2qgCkUesdDecgQGywule
	wk7OjyOCV9kTDWg5qI2S4svjqiM4HoYv2aaJCDvBf9Gr4AJd64Dav8iwCpj8uyqJY8O7gVxmtoaQg
	9aINMlpQ==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmlE-0000000BFTK-2pfq
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:01:28 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 23/41] main: Add uid changed notifier use to storage callbacks.
Date: Wed, 16 Dec 2026 12:58:55 +0200
Message-ID: <20261216105953.1634433-24-jussi.laakkonen@jolla.com>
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
 Symbol: BAYES_HAM(-2.83)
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
 X-Symbol: BAYES_HAM(-2.83); Message probably ham, probability:  [99.29%]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: RCPT_COUNT_ONE(0.00); One recipient [1]
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-24-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

Use __connman_notifier_storage_uid_changed() as storage uid_changed
callback.
---
 src/main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/src/main.c b/src/main.c
index bc3f8401..bb75b962 100644
--- a/src/main.c
+++ b/src/main.c
@@ -1222,6 +1222,7 @@ static struct connman_storage_callbacks storage_callbacks = {
 	.unload =	__connman_service_unload_services,
 	.load =		__connman_service_load_services,
 	.post =		__connman_technology_enable_from_config,
+	.uid_changed =	__connman_notifier_storage_uid_changed,
 };
 
 int main(int argc, char *argv[])
-- 
2.47.3

