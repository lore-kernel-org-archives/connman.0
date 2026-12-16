Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419121;
	b=zOVmuf5G8O8ngVigxPBNbznjQ17PaJSO0+bi+cz/5dsraybBPQYXsmGF3WnVW8yXRpYA
	 hHFxbZDNLobk8/byK/SUqW36so+GVLeWz5VUgwl+zrk59m4phS8c3oh21HZgvbHeqgEQ6
	 hBqTuQEDrHbHo20q4E77YJZydSePdARPkAcWiQutgfYuSI1h823CTjhMSMTspQfEMgQSb
	 nspMSzr6KgU2zYXvLo80t5l6PAkUOcIlIQ2ZRLFmRApDFM2mBv+HmiOliKjThlAy29m+e
	 uf1XkuD5zrdnWQX0rI0WKgJcmn9dYq+RtEo8yxjvrUk7LiTSoLv2RDfFGRYWhDfhDpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419121;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=hlJCbpb4qnyNkrHzKGF1AWdVWAj/geP3FtZTiDNRC1A=;
	b=bTRXXLgXahlEMwH9MeGAVLsQjtkNFodpufEEek+dQ7LgRWa571ezd5vlw9S5BnODng5N
	 s6Jyn2QWMLRbNoANekoQSJsR+C8N3/eI3pxvEY+pogY3AkB6lErWdeyjMTZOaAB36J+qN
	 NMwpA1+Kb571wezAcsMoSITWRPTCkAHFHvi4oI8PvhcXZv71z7ChO1mlFy+BWLY+6p9/T
	 pQ1QC7yHVjJL+5ZyTi9q3cutr0FBN1lxh4VfFrhDq2qqermerY7PCnJGN/GEPToD7c57s
	 S+mGVQJukBd037J1UYko7xfZPYh9XsPmdho2JeDl42gqhftfDieCRJFb6l3Cn+4vacw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=FGZ9j5qY;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF1C3606A31F
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF1C3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=FGZ9j5qY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=hlJCbpb4qnyNkrHzKGF1AWdVWAj/geP3FtZTiDNRC1A=; b=FGZ9j5qYCL6lfuBQjVax1H+d+2
	nSIo7cOjs0XVN+cs/fXzgPhpIUStjJdNTEcBqnUoLLye0UOHDzdJwVxpSAQukEHvBqjWmggVwQ5y9
	kKWEq27ivehGucRWixWbLr65GT7+4IFAgt4zkA7MPIw0vtnQyQZ6z1d8+nwdmGnUEZGYxScZ2Yr8W
	uh17rmyWrCC3AeACLtD5P6OJFjH6jup+JD7XVgEuZJLWGjsgtOrmB7jBQ/3cBz/dhwSDQmeuCH/Hy
	5fBoLmeJVOAt5T95f2LNYdsw7F53q7wfLeVcgpdctLQi5xMgC0m2YGpwXFbmQNq+GxwZ/H0rn4Ltc
	jJmQgLRw==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmot-0000000BFTK-0x1Y
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:05:19 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 36/41] configure: Add --enable-systemd to enable systemd login manager
Date: Wed, 16 Dec 2026 12:59:08 +0200
Message-ID: <20261216105953.1634433-37-jussi.laakkonen@jolla.com>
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
 Symbol: BAYES_HAM(-2.81)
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
 X-Symbol: BAYES_HAM(-2.81); Message probably ham, probability:  [99.17%]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: RCPT_COUNT_ONE(0.00); One recipient [1]
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-37-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

---
 configure.ac | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/configure.ac b/configure.ac
index dc52cf7e..bf7cfe71 100644
--- a/configure.ac
+++ b/configure.ac
@@ -120,6 +120,18 @@ AC_ARG_ENABLE(hh2serial-gps,
 AM_CONDITIONAL(HH2SERIAL_GPS, test "${enable_hh2serial_gps}" != "no")
 AM_CONDITIONAL(HH2SERIAL_GPS_BUILTIN, test "${enable_hh2serial_gps}" = "builtin")
 
+AC_ARG_ENABLE(systemd, AS_HELP_STRING([--enable-systemd],
+		[enable systemd use, enables systemd login manager]), [
+	if (test "${enableval}" = "yes"); then
+		PKG_CHECK_MODULES(LIBSYSTEMD, libsystemd, dummy=yes,
+			AC_MSG_ERROR(libsystemd is required))
+		CFLAGS="$CFLAGS -DSYSTEMD -DSYSTEMD_LOGIN $LIBSYSTEMD_CFLAGS"
+		LIBS="$LIBS $LIBSYSTEMD_LIBS"
+	fi
+])
+
+AM_CONDITIONAL([SYSTEMD_LOGIN], [test "${enable_systemd}" = "yes"])
+
 AC_ARG_WITH(openconnect, AS_HELP_STRING([--with-openconnect=PROGRAM],
         [specify location of openconnect binary]), [path_openconnect=${withval}])
 
-- 
2.47.3

