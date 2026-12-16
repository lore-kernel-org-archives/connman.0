Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418865;
	b=d5y0WeU7QyTBYzcU7s+3fChfkoTy0msmDzvmw7ESop1WRI6+1GAxFPc7um683R6tjtEw
	 iTzYwQrINjaHSj4GebrP4bv8HpmFRo1dqVSllNMR02vg7XY3qdCw9kS44gRbCCz/9ND0q
	 EpCcuChrCj07j/PijU41G9cUEebDqz9Ck9EeDygqyRRYhhve3mqSFBaa1kEaBlMAL5ZL2
	 PIOBh566w40scbKxzL3vOmiU5eYjyVDIr3tBYKjfO1Y4Uzamf8pufPGC5XDHPowk1GrVW
	 Zf1Z6mlV7IqK0SRmrux9zwwyqYfaj4lfIOzZQw5kxcASknHgRubJGnwhYTXltTc8n8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418865;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=vBwEd63Jdd3UUjEmXT+5MnJ2ajIGR26sTzSoZbp5LLA=;
	b=iAeBlXeVQ1al5bNqbx2eraG4IPEKwLdvep9ART2PfPYv00SC1ZY8kfzwUogUZ8TIEWg4
	 8eU67R8r2+ZYA11NX4GFygJr9ICn0LD9QnI/6U3pRW1j9uazcCAfnp5YaEsQp67M1nWJF
	 n6eotwSeyl7vpXdpZF23UTdMtfAWbp32DkgL6S+aEBfTBQZMNG+zupjnJ7XFHQQPDBJlv
	 BUGvv+uhBAeeADf0ejdWQXmNf1xIbb3W332BxJ/pT4vvCcIPOPwX7foj4DOeIjggXFtdd
	 pZCCTxUdOiSBCBVj3rnBbDNdt412xgrjoncHP41CBWa4s7mGcNpf4GCy4zz3rauvQlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=mAIGYwOB;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B15EB606A320
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B15EB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=mAIGYwOB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=vBwEd63Jdd3UUjEmXT+5MnJ2ajIGR26sTzSoZbp5LLA=; b=mAIGYwOBkwOCzPfKENLq1CFHMf
	oN9sijv6HnvHCIAK7MCv4aUachlwHoSQQh5SQfcHA8Tp4XZGAf2gqP+v+G8BWHip+fK2h6lQWPSf1
	30PCx4+fC4XOX1ha6sas2DHNyCkQoQj8CNiWAjPk/iMuWlkTVc6LxK8qYfKXbG2Un+3tGKOzLigf0
	N9qyJ7krqtCs8fFVmHo68qL05YceZh/3TrLQnhGT1LEWsSiK0PqNDksoD6T0cXQdOdP8t3wtlTBFN
	6CrS9awb2qMADkcsc3xwbh+pbK91NR2Rdaom5mQIYjIiZLTWzoyirU1t6ou0RfdLz2ZwT5h8+2YKF
	vs1dVXfw==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmko-0000000BFTK-3az4
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:01:03 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 14/41] doc: Document net.connman.Storage ChangeUser D-Bus API
Date: Wed, 16 Dec 2026 12:58:46 +0200
Message-ID: <20261216105953.1634433-15-jussi.laakkonen@jolla.com>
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
 X-Symbol: BAYES_HAM(-2.83); Message probably ham, probability:  [99.26%]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: RCPT_COUNT_ONE(0.00); One recipient [1]
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-15-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

Describe the functionality of the ChangeUser method and list the errors
with their description in storage-api.txt.
---
 doc/storage-api.txt | 39 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 doc/storage-api.txt

diff --git a/doc/storage-api.txt b/doc/storage-api.txt
new file mode 100644
index 00000000..5521cae4
--- /dev/null
+++ b/doc/storage-api.txt
@@ -0,0 +1,39 @@
+Storage
+============
+
+Service		net.connman
+Interface	net.connman.Storage
+Object path	/
+
+Methods		void ChangeUser(uint32 uid)
+
+			Change the user for storage. This affects WiFi and
+			VPN service use. Both WiFi and VPN services are loaded
+			from the users' storage paths, other services are
+			shared with main user (usually, root). User also has
+			own main settings file defining the offline state as
+			well as the states of each technology. Each technology
+			is first put down to make sure that correct state is
+			restored. Offline state is changed according to
+			configuration. Change is in effect first with vpnd,
+			and if successful then connmand will do the change as
+			well.
+
+			User id (uid) must be a valid uid in the system for an
+			user that has a valid login shell. If the user id is
+			not valid InvalidArguments error is returned.
+
+			If a VPN has a regular, non-system user set as user to
+			run the VPN binary the changed user overrides the
+			configured user. In case system user is used override
+			is not used. This is a VPN configuration specific.
+
+			If the user is already enabled nothing is done. Error
+			AlreadyEnabled is returned instead.
+
+			If the user calling the method is not allowed to use
+			the method PermissionDenied error is returned.
+
+			Possible Errors: [service].Error.InvalidArguments
+					 [service].Error.AlreadyEnabled
+					 [service].Error.PermissionDenied
-- 
2.47.3

