Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419116;
	b=lLrSNAc2GZiRf+cIwT9/dPWeq1pKloufovFeyfwK42VMEAvR5/F/g77Yc/n/9xyM7RZk
	 i/AX2jar+LiVfC8eXREnIKyi1Brwfr9uyyOaWSK/UYJmUAlbZfF4voTdzlu+EWlj29XTt
	 jDyTqzadi0epJZMvo7q5I4vfmZBAv1qF29eAYGQkiQ7ueRW3wsMK1CgDH8qh5fDDdtisB
	 BTdMyCRt7bHZ+npRRIo4/GzdsWaNHyw5LVA71P8MvRsVshUqXQZLMGUfjRikJDLcSSGXW
	 8QNYeAP33/d0zvc/Kf2Xw/x3laQbdTOT/Ud4YzZnjBz9lq1WJDQGLYF3m/oGY359N0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419116;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=yQhV54K5jArvtUGzl7Q1zY0sZp41E8dSpzRNZFIPwZg=;
	b=0MkxC6yohb/j8cWujFmzACRupdbBTYQeCYd/ccGJ5v5QDO16mbuZHwBK5NXinU8+O94m
	 QgVoBb6J/bCrnUKaXCWySDaQ7uOmTBQTt1CJlfAtoNtemzOPhxRxOY7eTo5oPi+6E4j0I
	 mxzO72MMjEuVSX32GNmHYwkPXk0hVc/ouKbOr6UwDJ4bdhMtPHRqqnyWfYkL3wwR1rLqg
	 W4z3ePWVsuA8gXV4QU5ri6yRuT8y4Yghv75P+5RCixYYicRaCvStZw+YL86Yv56+X/nlj
	 w2H73eMnhNghvBG5pgAUU8/vHcz+seM6pNE3/dsRvnSgprr11ecL24K7ySjdmKYxeiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=t4v5c5hT;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C67D606A320
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C67D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=t4v5c5hT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=yQhV54K5jArvtUGzl7Q1zY0sZp41E8dSpzRNZFIPwZg=; b=t4v5c5hT1cWJuU8IWwoVtdt0k9
	8ZMwrIzsIVySf8eG7+CCWaVExClS/8eBCq9YEw7vnSVOHMYR4FNREqONLtm1l8ze1BornDqGB4VGb
	QHe8qrLfsqTlyMxz4OaMT0134gIMLUkbHUcf5qOMt4OTxZPON5+LIfO+r3sL6/oXx1Led2ntJ+g1Y
	FKYLbt2e6/mZkGq6PfCzlAdW9UB7vf6ZErCF9n4CYhJps91bN2vl0zBE5hRsHsjxWRkGya14NE3U5
	tTqazdZuwA2brgwv+1SiavNjkmpSt4/62g5IjTwUbYQvJtGIEyH6phfPLbk1oH835n5GI+VwDJd3Y
	wrJWSxdw==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmos-0000000BFTK-2c2f
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:05:14 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 31/41] build: Fix tools test after multiuser changes
Date: Wed, 16 Dec 2026 12:59:03 +0200
Message-ID: <20261216105953.1634433-32-jussi.laakkonen@jolla.com>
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
 Message-ID: 20261216105953.1634433-32-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

Add necessary includes for the tools tests.
---
 Makefile.am | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/Makefile.am b/Makefile.am
index c124d518..5b35a48a 100644
--- a/Makefile.am
+++ b/Makefile.am
@@ -384,11 +384,15 @@ tools_polkit_test_LDADD = @DBUS_LIBS@
 
 tools_private_network_test_LDADD = @GLIB_LIBS@ @DBUS_LIBS@
 
-tools_session_test_SOURCES = $(backtrace_sources) src/log.c src/dbus.c src/error.c \
+tools_session_test_SOURCES = $(backtrace_sources) src/log.c src/dbus.c \
+		src/error.c src/storage.c src/inotify.c \
 		tools/session-test.c tools/session-utils.c tools/manager-api.c \
 		tools/session-api.c tools/session-test.h
 tools_session_test_LDADD = gdbus/libgdbus-internal.la \
 				@GLIB_LIBS@ @DBUS_LIBS@ -ldl
+tools_session_test_CFLAGS = $(AM_CFLAGS) \
+		-DDEFAULT_USER_STORAGE=\""$(userstorage)"\" \
+		-DDEFAULT_STORAGE_ROOT=\""$(storageroot)"\"
 
 if XTABLES
 noinst_PROGRAMS += tools/iptables-test tools/ip6tables-test tools/iptables-unit \
@@ -411,7 +415,7 @@ tools_iptables_unit_CFLAGS = @DBUS_CFLAGS@ @GLIB_CFLAGS@ @XTABLES_CFLAGS@ \
 		-DIP6TABLES_SAVE=\""${IP6TABLES_SAVE}"\"
 tools_iptables_unit_SOURCES = $(backtrace_sources) src/log.c \
 		src/iptables.c src/firewall-iptables.c src/nat.c \
-		src/storage.c tools/iptables-unit.c
+		src/storage.c src/inotify.c tools/iptables-unit.c src/error.c src/dbus.c
 tools_iptables_unit_LDADD = gdbus/libgdbus-internal.la \
 				@GLIB_LIBS@ @DBUS_LIBS@ @XTABLES_LIBS@ -ldl
 
-- 
2.47.3

