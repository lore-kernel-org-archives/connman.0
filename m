Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418887;
	b=hk1yEDdczK0B8USWeQCMHcVj7KgLN9Nq+zxGVwwtfM6eHeO/yXySf896onErIyE5bviB
	 fKNAR4rlvXtJjRI5kQKSvLLCzFm4uHDSQ0dc284kVuGas7KmV4GUsvXXkq6kPR3E5fgOE
	 JybvP1u8bodrAPu+mQjRcChmGnkC6vMnMt0oHmEk1y25FWLvkkwZBTKw8giQHpTBMOOD9
	 cuaP95metFsy7eevD57foBRHAgYTv2QXeE3Egtwlsz9zGwhSBPBaRieraMNSi1hNz97R9
	 B+N1s16fNcABY1lNW1DzbIOxau/ErGcaDObNzqj+3t9E9Cm7ADTAFnzSwZxFh4G5zVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418887;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=RyxLrSFW/IJcgo073IyY5b90JoOUhkEdFQzaULqxYcw=;
	b=4qjGxwVs8NDfMk7WltCWgUSKbK3hkXA65ohlasiENYwXP/+uGIUEWMqpBUhm4G4Nr5HD
	 /VFLT5S12VgIm4a5LQbosYOX9sEtE+ytiyTW2QyT7sSYy26sARrYfizWjNFxk2UslMbQM
	 1m++PgLvwHTZN04lkaR9iseaT8zU0123E03Hi/TwFAyNb/tjAgDH5553qOtN0r8EhBSPF
	 1NUjpy7x2rFn5YMt6dSLY/15RyJmR9eJLVs4EPeFzY7dlvyZtk5YVStpg5YFzL6cnEPcv
	 YLJ98OePn95+FeesYu7KdVFZG5lHV4sJx4m1xK7a9tV3ikyRdmpOevlYKboPDoK/oow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=QJvtuseA;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 009BE606A320
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:01:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 009BE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=QJvtuseA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=RyxLrSFW/IJcgo073IyY5b90JoOUhkEdFQzaULqxYcw=; b=QJvtuseAnYMSCR0RIq14AqjBOD
	hyTtp/kpjuJXgbolCXHK14CZItKSQc204UCN0w56CX2LdEmkVw2tpY23IM5VeZZvJ0OOoO1pgKi+l
	e3afI4VvdZsYjTa+U29OXKYwp/STq7zs4gX3B6vANY/sTlrPOGpOKrNFbLWj2yzJnlqA8uUXfdPKE
	6KhCV7YA/pEmGu4BnfL6iksF61fp582HzcKZH6uJmodF9twD9npXgjCPZmBDmC2kf+wzlc6LF8jM6
	+m42BXizs/ZjqQQFLKNTw0Cgwlm9SYjBKw7EtFA+v01XZZ4RDJMBKeQmREXrp6evUqYKP06cN2xpv
	KSydDqLA==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmlA-0000000BFTK-1X0N
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:01:24 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 20/41] stats: Replace use of STORAGEDIR with connman_storage_dir_for()
Date: Wed, 16 Dec 2026 12:58:52 +0200
Message-ID: <20261216105953.1634433-21-jussi.laakkonen@jolla.com>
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
 X-Symbol: BAYES_HAM(-2.94); Message probably ham, probability:  [99.74%]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: RCPT_COUNT_ONE(0.00); One recipient [1]
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-21-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

---
 src/stats.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/src/stats.c b/src/stats.c
index 1df41f14..e061871b 100644
--- a/src/stats.c
+++ b/src/stats.c
@@ -672,12 +672,15 @@ int __connman_stats_service_register(struct connman_service *service)
 {
 	struct stats_file *file;
 	char *name, *dir;
+	const char *ident;
+	const char *storagedir;
 	int err;
 
 	DBG("service %p", service);
 
-	dir = g_strdup_printf("%s/%s", STORAGEDIR,
-				connman_service_get_identifier(service));
+	ident = connman_service_get_identifier(service);
+	storagedir = connman_storage_dir_for(ident);
+	dir = g_build_filename(storagedir, ident, NULL);
 
 	/* If the dir doesn't exist, create it */
 	if (!g_file_test(dir, G_FILE_TEST_IS_DIR)) {
@@ -705,10 +708,8 @@ int __connman_stats_service_register(struct connman_service *service)
 		return -EALREADY;
 	}
 
-	name = g_strdup_printf("%s/%s/data", STORAGEDIR,
-				connman_service_get_identifier(service));
-	file->history_name = g_strdup_printf("%s/%s/history", STORAGEDIR,
-				connman_service_get_identifier(service));
+	name = g_build_filename(dir, "data", NULL);
+	file->history_name = g_build_filename(dir, "history", NULL);
 
 	/* TODO: Use a global config file instead of hard coded value. */
 	file->account_period_offset = 1;
-- 
2.47.3

