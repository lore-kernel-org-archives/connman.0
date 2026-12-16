Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418890;
	b=lM7C63FIAYMY7p+uMAhpAjusxVihfr82xkRv7+ZPHYFNO/UlOdiB/JxWggfAeDK3Tmk9
	 8e3EXvL9Y5DyzegjkFJttVDQr14wUmCRHPs3ntYsMl9QbzdU+O1wLWx/Zzz8n5xePBDLg
	 +h0n4irCEwJzZNmi+qD2y76v1qYgArxh25QViYQV+GvBOIO2rHWsLJRy5+Wg15/3vHIys
	 rG4SIx0QV/B/kSlrWSsWg3MyaFpb37CEJFII6CiBVdGQa3ZfoAuWDy/eBqI6IaRzRcQzX
	 19FGVXRaDSqnP814iX7WzYBA8SrnvhwmPH8cbDSOJqc5MJjKbSggktl2D7RlBFm06tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418890;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=l1Byw11q9S63PjAivSrUL538fxHsamzGCl1mQx80eZQ=;
	b=vDZ4mgc7A5YhGhCUhqpSaO3pTVvN8aCeQsl8uc4YfwkrqexYf3NEdA6DaRKi8p/e9mVH
	 yGuw3Zbkz7JNsR5KCpkPSk7YzHLNUxRabu4DrWAcNaOD6r7sfx9VvmjD5SOVVYbooudEL
	 XQIU7lT9PZCLfpOcnNoWXaDvBDXNWshjcij/EF7sDdn4opK0ev1ajLjzQk3J+Vi2bdqKY
	 gsuGa2VczX0TtS2lXzEqmLVRoUSgfs9+aHEsfCmSxR714EjfbYT0EcJ8+f40u6hvcJ0VS
	 tGweplFUzsuxf/dCGDLsITEwoBdgdvJyLEXG6rLjLUE9xKt+9FD5IIYca71obZTdpKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b="CW/K3TwM";
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16477606A31F
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16477606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=CW/K3TwM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=l1Byw11q9S63PjAivSrUL538fxHsamzGCl1mQx80eZQ=; b=CW/K3TwM3cmQ65DIxHCjSWfZQr
	b9dYzM+y0PXY15h3fBEUuZ0UYfeToeplrNVd8i5Trsx0/Qz6saub5hNvao5aae2V3tCxcG7l3QSsZ
	vi0MwDzTqsOSG5F4A2wmrc4uFP9QalGXZhpmhcFyOFo3Q7o6mckou6qmU9m1LyHWZaRAlIumf0lm6
	fh3MGN35VkmL41PKwYMVAqaVLwBIYq5mzW1X2Mi/asYIXbCCPTBh8HxSfAKE7uDUYv0wg9EP1NPJE
	+MsbEVIM/nCyT+7/uF0i0HfkXLWJuFA7EivBCryip7YKXFub5q3uMxt3+1Birniwk5QwWRU4ZhFD5
	TiVgF+JA==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmlE-0000000BFTK-2b1i
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:01:28 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 22/41] notifier: Add storage uid changed notify functionality
Date: Wed, 16 Dec 2026 12:58:54 +0200
Message-ID: <20261216105953.1634433-23-jussi.laakkonen@jolla.com>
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
 Message-ID: 20261216105953.1634433-23-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

Storage does need to inform about user id changes to other components
using the user change functionality. This enables informing about the
newly set uid.
---
 include/notifier.h |  1 +
 src/connman.h      |  1 +
 src/notifier.c     | 15 +++++++++++++++
 3 files changed, 17 insertions(+)

diff --git a/include/notifier.h b/include/notifier.h
index 9c0909c7..755e8fdc 100644
--- a/include/notifier.h
+++ b/include/notifier.h
@@ -55,6 +55,7 @@ struct connman_notifier {
 	void (*ipconfig_changed) (struct connman_service *service,
 					struct connman_ipconfig *ipconfig);
 	void (*idle_state) (bool idle);
+	void (*storage_uid_changed) (uid_t uid);
 };
 
 int connman_notifier_register(const struct connman_notifier *notifier);
diff --git a/src/connman.h b/src/connman.h
index ddde0219..9f607e9d 100644
--- a/src/connman.h
+++ b/src/connman.h
@@ -991,6 +991,7 @@ void __connman_notifier_service_state_changed(struct connman_service *service,
 					enum connman_service_state state);
 void __connman_notifier_ipconfig_changed(struct connman_service *service,
 					struct connman_ipconfig *ipconfig);
+void __connman_notifier_storage_uid_changed(uid_t uid);
 
 bool __connman_notifier_is_connected(void);
 const char *__connman_notifier_get_state(void);
diff --git a/src/notifier.c b/src/notifier.c
index a39d54c7..ac65dbc2 100644
--- a/src/notifier.c
+++ b/src/notifier.c
@@ -368,6 +368,21 @@ void __connman_notifier_ipconfig_changed(struct connman_service *service,
 	}
 }
 
+void __connman_notifier_storage_uid_changed(uid_t uid)
+{
+	GSList *l = notifier_list;
+
+	while (l) {
+		GSList *next = l->next;
+		const struct connman_notifier *notifier = l->data;
+
+		if (notifier->storage_uid_changed)
+			notifier->storage_uid_changed(uid);
+
+		l = next;
+	}
+}
+
 int __connman_notifier_init(void)
 {
 	DBG("");
-- 
2.47.3

