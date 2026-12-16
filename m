Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419117;
	b=fyvqg1Wvo9cZbRgehlQsw09PhgtK72EhsG37QZrU0ZHrafcBnKURQwgx2kZTynC6Mz4f
	 wAImTiQTdCA1jAbLl5DTRhJ+qlhMBSy7JXvercTfiuCM6tQbyhbQzvthz5BLUvFK70ILl
	 nwgWBa8WNPdYA45e+bYXfSA8Rp/CQ+oTRFw2f3n+Av2sESOZbo34hrScFGdJAruzAxjWS
	 UC50TNnjUda+KX6vTukdms1/qlxiBVtTMZTgIDqnISj3Zouu/Bhi2/hvwGswVsxa1kSTL
	 mGGz2IBTaN8OzUgiXMyjdkVdaDYot/PKaJtZOskxbqD9m0crZ78kkmf/P34aHMpMEUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419117;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=geclGLzw2JbyKLxoaeiVJKFACRSswEUAjPWn6/KynWk=;
	b=2xjE/V+CRutn8bZBp4M8fRp83i306EqP8jAf5sbOyoWjlRS21DiAT21dCQXOqSPvhChR
	 Z/aEYeTYNdOPudC55A37cjU7LTKYQC3MAg79BBFLbkOSo1wy14wHAXKSFGeWz4aeUMbfM
	 HcU6wB3sFDyFmm5BhB9mscIvNMzI9ZBiwgWcBHV8T6wBFdxJDs7MyV0BVM3YO0JeYsVDc
	 Ibr7lafkI98B3gCugX5NI1M7jb0yCD+tD+AqURL6K5ja+q3uF83hHeWLkHgTwtgZJiubi
	 10SJChnsdGsLFioDiuZY/ORqYXdjT3P95B/nDvTwxa4qlRHaJNmtk4Oc2M+lwiCnacQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=thvPC0yW;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7691606A333
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7691606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=thvPC0yW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=geclGLzw2JbyKLxoaeiVJKFACRSswEUAjPWn6/KynWk=; b=thvPC0yWPORlQ7X2vtxbLbJM1z
	hrSuD82+onYUP6PJGyhV5OLWLH1cOv+0uvsZzaIbo3GlvIYN2xmvt8Dxdm7TJoawFUJo2bwmsPMSe
	FbWeVJzK6871FpxJTeyKlY+eFziWggu/lcjM9byLjqoHXHFIjUWVRpLe1/SMcxOF5tLVN7Sc5sesp
	1INVJdRFp+U7X0iyqzfFgiw9tQ5ixV0r7zp68uA7cNN+FvF9FKfm9pCg+/V/y+2VJxCu9zoDESn/M
	/YlqOtJdRfWT8NbwkTEGPMs3ZTxkvmy5TKdA1CoFKXZ+RCj05944FEAuG6AmQ86gE2PIOsHFExWW8
	+Z9w/tEA==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmot-0000000BFTK-0gSh
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:05:15 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 35/41] doc: Document Storage related conf options incl. permissions
Date: Wed, 16 Dec 2026 12:59:07 +0200
Message-ID: <20261216105953.1634433-36-jussi.laakkonen@jolla.com>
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
 Message-ID: 20261216105953.1634433-36-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

Add documentation for StorageRoot, UserStorage, StorageRootPermissions,
StorageDirPermissions, StorageFilePermissions and Umask.
---
 doc/connman-vpn.conf.5.in | 32 ++++++++++++++++++++++++++++++++
 doc/connman.conf.5.in     | 33 +++++++++++++++++++++++++++++++++
 2 files changed, 65 insertions(+)

diff --git a/doc/connman-vpn.conf.5.in b/doc/connman-vpn.conf.5.in
index 22d32417..67251094 100644
--- a/doc/connman-vpn.conf.5.in
+++ b/doc/connman-vpn.conf.5.in
@@ -55,6 +55,38 @@ The main group to use for running VPN binary. Group name or gid can be used.
 .BI SupplementaryGroups= groupnames/gids
 Comma separated list of supplementary groups to set for the VPN binary. Groups
 can be defined with their names or gid's.
+.TP
+.BI StorageRoot= string
+The root storage dir ConnMan uses for creating connman and connman-vpn
+directories into. This defaults to the build time directory, usually /var/lib
+if omitted. This directory will be created with StorageRootPermissions if it
+does not exist.
+.TP
+.BI UserStorage= string
+The user storage path in user's $HOME to which connman and connman-vpn
+directories are created into. This defaults to the build time directory,
+usually .config if omitted. This directory will be created with
+StorageDirPermissions if it does not exist.
+.TP
+.BI StorageRootPermissions= permissions (int)
+Permissions for creating StorageRoot directory when it does not exist yet.
+The permissions must be given in the Linux File Permissions format using
+Binary references. Defaults to 0755.
+.TP
+.BI StorageDirPermissions= permissions (int)
+Permissions to create directories into StorageRoot. These permsisions are
+used for connman, connman-vpn and all the service and provider subdirectories
+when they are created. The permissions must be given in the Linux File
+Permissions format using Binary references. Defaults to 0700.
+.TP
+.BI StorageFilePermissions= permissions (int)
+Permissions for files created inside connman and connman-vpn subdirectories
+and into the respective service directories. The permissions must be given in
+the Linux File Permissions format using Binary references. Defaults to 0600.
+.BI Umask= permissions (int)
+Umask to be used for files and directories created inside connman and
+connman-vpn subdirectories. The permissions must be given in the Linux File
+Permissions format using Binary references. Defaults to 0077
 .SH "EXAMPLES"
 The following example configuration sets InputRequestTimeout to 10 minutes,
 runs VPNs as user "vpn_user" of group "vpn" with additional supplementary
diff --git a/doc/connman.conf.5.in b/doc/connman.conf.5.in
index a81ac7bb..2ac7af53 100644
--- a/doc/connman.conf.5.in
+++ b/doc/connman.conf.5.in
@@ -338,6 +338,39 @@ If this option is not set, it tries to write into
 @runstatedir@/connman/resolv.conf and fallbacks to @sysconfdir@/resolv.conf if
 it fails (@runstatedir@/connman does not exist or is not writeable).
 If you do not want to update resolv.conf, you can set /dev/null.
+.TP
+.BI StorageRoot= string
+The root storage dir ConnMan uses for creating connman and connman-vpn
+directories into. This defaults to the build time directory, usually /var/lib
+if omitted. This directory will be created with StorageRootPermissions if it
+does not exist.
+.TP
+.BI UserStorage= string
+The user storage path in user's $HOME to which connman and connman-vpn
+directories are created into. This defaults to the build time directory,
+usually .config if omitted. This directory will be created with
+StorageDirPermissions if it does not exist.
+.TP
+.BI StorageRootPermissions= permissions (int)
+Permissions for creating StorageRoot directory when it does not exist yet.
+The permissions must be given in the Linux File Permissions format using
+Binary references. Defaults to 0755.
+.TP
+.BI StorageDirPermissions= permissions (int)
+Permissions to create directories into StorageRoot. These permsisions are
+used for connman, connman-vpn and all the service and provider subdirectories
+when they are created. The permissions must be given in the Linux File
+Permissions format using Binary references. Defaults to 0700.
+.TP
+.BI StorageFilePermissions= permissions (int)
+Permissions for files created inside connman and connman-vpn subdirectories
+and into the respective service directories. The permissions must be given in
+the Linux File Permissions format using Binary references. Defaults to 0600.
+.TP
+.BI Umask= permissions (int)
+Umask to be used for files and directories created inside connman and
+connman-vpn subdirectories. The permissions must be given in the Linux File
+Permissions format using Binary references. Defaults to 0077
 .SH "EXAMPLE"
 The following example configuration disables hostname updates and enables
 ethernet tethering.
-- 
2.47.3

