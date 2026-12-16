Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418890;
	b=FpopRJe+RS5p5370MPCc52FY128MHKyM50ry51Nm5XTOwVync8SveMNPf75NQtgT6JxB
	 l0bqnWCtE/NsL5oZMHH1eKiNgqgsamz7Y9dpVx0oEs+HtgUHss+x+gJ4KVA+91Hq+ltSK
	 DOkQlSy1JXrd/t4lO0bpAb4r5rq0gUqBFecY9kNf9rFxt1NFUSbIkzpVpmWruLKWUyIGk
	 KVaKYtebhUql4ac+T4fZXB3Slhz2MNSyZ7CyGN6PNloaKsLwj0xQTUB22pzWM1jI6IQ2f
	 8XCpRjfR1rZxJkraY9tj3PDd60rlw73jM55vE2VtmRyoX47vpyv/4R0BUT7ewVwthYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418890;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=C2LwoQnbB135+fRIEyRdPuquhlnYT8gefdJ5H0+eGWs=;
	b=FMKhX4++nlzK57tmx0mf3M+CWpWiaPaoW0zkf+6Eg1KVYKPFj5kxkpThBiHipd4GT9nD
	 MItWoC+po5l9pr23/e432NHm6Wi8fpm9QP2+1v3yOktTDZW/rin6LQtRBCjc+uFMGCabD
	 dQ/nlpIaETlbbr0jcvfiTzJGLIZIJzinAPZgRThUzG4A19xrjsjPGTNfOcHzobLtUNpwq
	 QM8kH2gvA20Yn+Ojiy7WXnFso+PRaokNS0wz0Ujv5zYk4AfYi+sWjyZM2Vt62JaSXRjEj
	 Q0AqOAjGIpNVgXcQRf3XR2MT6JzhG4f8ozu+NFEcQ/BfNakfmayA9WF4jWLNaMBkQaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=m8vN2TwA;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97159606A327
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97159606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=m8vN2TwA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=C2LwoQnbB135+fRIEyRdPuquhlnYT8gefdJ5H0+eGWs=; b=m8vN2TwAsMyjBKFfr1AlQV1wPb
	2zbveFEfStiLlT91293wSNbpp+ehL93UjZeDLvbQkGt/ri/oObn75qTyjkCOelbVvQYvDSmnVCYMc
	HIWrIPS2z5SuSPBnXsV8U35vdMAtj28qg6nq3Aep1BkQmI/bWgnGI/WtXNh0vZVNuXjZ7BEIfjkNL
	qwtagLa1kJBurbeDaMpZt+V+6ZL2znt8AoVewBjn8gpnG6I851eS8YWyGicaDAsxLa+/HvmJ1HX0y
	qDMH6p1eJiSSJPODYFSrDHmd/0w4lw9I+T5lWPYcaejPbE4BG+NZfD/5N3QpyMu3acaqiQS+U9uv9
	hLFx8FAg==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmlF-0000000BFTK-0dA4
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:01:29 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 26/41] config: Register to storage notifications for config inotify
Date: Wed, 16 Dec 2026 12:58:58 +0200
Message-ID: <20261216105953.1634433-27-jussi.laakkonen@jolla.com>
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
 X-Symbol: BAYES_HAM(-2.86); Message probably ham, probability:  [99.40%]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: RCPT_COUNT_ONE(0.00); One recipient [1]
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-27-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

Listen and react to user id changes in config.c. Add a notifier for the
new user to listen for config changes. If the user id is different from
the one connmand is running, add notifier to it and copy the storagedir
of that user to be removed later on from inotify (shutdown or another
user change).
---
 src/config.c | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/src/config.c b/src/config.c
index 813853af..48772895 100644
--- a/src/config.c
+++ b/src/config.c
@@ -1012,6 +1012,30 @@ static void config_notify_handler(struct inotify_event *event,
 		g_hash_table_remove(config_table, ident);
 }
 
+static char *user_storage_dir = NULL;
+
+static void uid_changed(uid_t uid)
+{
+	if (user_storage_dir) {
+		connman_inotify_unregister(user_storage_dir,
+					config_notify_handler, NULL);
+		g_free(user_storage_dir);
+	}
+
+	/* If not set USER_STORAGEDIR is NULL */
+	user_storage_dir = g_strdup(USER_STORAGEDIR);
+
+	if (uid != geteuid())
+		connman_inotify_register(user_storage_dir,
+					config_notify_handler, NULL, NULL);
+}
+
+static struct connman_notifier config_notifier = {
+	.name			= "config",
+	.priority		= CONNMAN_NOTIFIER_PRIORITY_DEFAULT,
+	.storage_uid_changed	= uid_changed
+};
+
 int __connman_config_init(void)
 {
 	DBG("");
@@ -1020,6 +1044,7 @@ int __connman_config_init(void)
 						NULL, unregister_config);
 
 	connman_inotify_register(STORAGEDIR, config_notify_handler, NULL, NULL);
+	connman_notifier_register(&config_notifier);
 
 	return read_configs();
 }
@@ -1030,8 +1055,16 @@ void __connman_config_cleanup(void)
 
 	cleanup = true;
 
+	connman_notifier_unregister(&config_notifier);
+
 	connman_inotify_unregister(STORAGEDIR, config_notify_handler, NULL);
 
+	if (user_storage_dir) {
+		connman_inotify_unregister(user_storage_dir,
+					config_notify_handler, NULL);
+		g_free(user_storage_dir);
+	}
+
 	g_hash_table_destroy(config_table);
 	config_table = NULL;
 
-- 
2.47.3

