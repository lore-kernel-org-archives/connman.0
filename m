Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419134;
	b=HWC9sJXwja4ss54wGqPji38tHwqCtADYXf0FXH7pn3j687zrMjC+2N7ow0inKUbPV89s
	 FDLhVXTSuxiJBOvG8tE+p6fN0dm/o2TzT6Pwjx0eBa9SjlGLtuidnDBkRfDzlDqVuk58A
	 Lg1rL1FChcTY85DgIoRwd9O3u3iHxH0+QGJAI4pxpnyKze1jsVyTyemXNYVIanMb6clQ1
	 jXVjwvY0jveKZpfUEj9Vfq+3sokxiYuJ44sFpydlq7F5k/tlU737fLrO+LRq/XR4n/zNo
	 bb+zzubYu0DC9l8Z2l67blpKI/q1r4rTZNm3+OpRtEKgCuaL8JMOAMzpU5AG06QRo7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419134;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=qdUi+YTXLeLgb5ar0skcGA8eRMPIQ7uy+pQ4ROFbTIc=;
	b=lyzmyJHscZe+A5piPNdo7PcTMNe90Pxdbo0i/y40gJehwKF89xlNLFYMjSW5jdmAEMYS
	 zOL/f5t5pjrPb3nfE/AjAIhayZQzX6VEmm4KAhF1veIIiMyx2hDfEHwRQIp1a7VXgFi8c
	 wbUo24UItGMBfnRoqODzYXV5dSn/OE5FzQS149rsD/dc9O20O314YGzlxrjNhDaEVgJHf
	 PPomfWRGiXCU9jRaRChL8GmtoA/R++DNBhuJ5x/9PFvxAivUgvPc+n87QphagtIOlKfFe
	 RYwkalPXommXbeRWFlSJDbTGNlfFZEIZhzSCimzrcw1sZG1kSSDTyQi0hfM3aXHna3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=H50UviL0;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10961606A31F
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:05:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10961606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=H50UviL0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=qdUi+YTXLeLgb5ar0skcGA8eRMPIQ7uy+pQ4ROFbTIc=; b=H50UviL0fVbPJlnKKrZ/aL4PIb
	Cfqe4160z8uq43hytKTijvTStxUNnEZD/e7xxvunZBQdoh1bOedGDOgInTQ2v57j8M3gFgSB4DKu7
	AuQQKhyfQwGWrCdp7cJRo22HRL17cCm6una2YXIv7bofGtOIRzkgVC845RoFobp4dEqv0rZJmqX2i
	bi8q5yp3SXQXMXiciRJarTz48ZPnsv9YMiRE9WCUi25P/zKqAUga6YEZ3E+ZQjYjz1RPzUH9+UqsU
	bjkTKAR5LHVVKappmClryX7cUnVXCdyyTFFi4okzadBUrx3bP7Ugg7LI4eFyCtLUgIwhq/OShID49
	3hOBsZvQ==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmp6-0000000BFTK-1ls1
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:05:32 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 41/41] unit: Add euid and egid to storage unit tests
Date: Wed, 16 Dec 2026 12:59:13 +0200
Message-ID: <20261216105953.1634433-42-jussi.laakkonen@jolla.com>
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
 Symbol: BAYES_HAM(-2.99)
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
 X-Symbol: BAYES_HAM(-2.99); Message probably ham, probability:  [99.96%]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: RCPT_COUNT_ONE(0.00); One recipient [1]
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-42-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

---
 unit/test-storage.c | 43 ++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 42 insertions(+), 1 deletion(-)

diff --git a/unit/test-storage.c b/unit/test-storage.c
index be5dd677..1dd8feca 100644
--- a/unit/test-storage.c
+++ b/unit/test-storage.c
@@ -853,30 +853,35 @@ static struct passwd passwd_list[] = {
 	{
 		.pw_name = "root",
 		.pw_uid = UID_ROOT,
+		.pw_gid = UID_ROOT,
 		.pw_shell = "/bin/bash",
 		.pw_dir = NULL,
 	},
 	{
 		.pw_name = "user",
 		.pw_uid = UID_USER,
+		.pw_gid = UID_USER,
 		.pw_shell = "/bin/sh",
 		.pw_dir = NULL,
 	},
 	{
 		.pw_name = "user2",
 		.pw_uid = UID_USER2,
+		.pw_gid = UID_USER2,
 		.pw_shell = "/usr/bin/sh",
 		.pw_dir = NULL,
 	},
 	{
 		.pw_name = "invalid",
 		.pw_uid = UID_INVALID,
+		.pw_gid = UID_INVALID,
 		.pw_shell = "/usr/bin/nologin",
 		.pw_dir = NULL,
 	},
 	{
 		.pw_name = "http",
 		.pw_uid = UID_HTTP,
+		.pw_gid = UID_HTTP,
 		.pw_shell = "/bin/false",
 		.pw_dir = NULL,
 	}
@@ -923,9 +928,45 @@ static void clean_pwd()
 	}
 }
 
+uid_t euid = 0;
+gid_t egid = 0;
+
 uid_t geteuid(void)
 {
-	return 0;
+	return euid;
+}
+
+gid_t getegid(void)
+{
+	return egid;
+}
+
+int seteuid(uid_t uid)
+{
+	int i;
+
+	for (i = 0; i < G_N_ELEMENTS(passwd_list); i++) {
+		if (passwd_list[i].pw_uid == uid) {
+			euid = uid;
+			return 0;
+		}
+	}
+
+	return -ENOENT;
+}
+
+int setegid(gid_t gid)
+{
+	int i;
+
+	for (i = 0; i < G_N_ELEMENTS(passwd_list); i++) {
+		if (passwd_list[i].pw_gid == gid) {
+			egid = gid;
+			return 0;
+		}
+	}
+
+	return -ENOENT;
 }
 
 static char *user_shells[] = { "/bin/sh", "/bin/bash", "/usr/bin/sh",
-- 
2.47.3

