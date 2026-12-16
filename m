Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418869;
	b=Vmn4AtH59riVdxmHQwL+IFZ2xsvSC130CTySJpEff1OCID0G4tOj0ucGa4GWzIquWcci
	 N7jU6RreC0jEESuJ0inQ2Yft124O6D2Q5SHlXCXc/fColjCiDJrav2pSHsB536RlDRmQK
	 fqk/6ZGS/ciaS1dEjrzztcroQsaeEMxJt6EARSn0A5agRy6WJkczTpjP1FHa8nx5MZupc
	 j3h9VQFtC7uijE0PzZ4No9bXG7ew9W6Wo1CBMf8yrL19gMvESoa+vnZEWJ3xGXkDeOvJn
	 ZDy7y9YYfo1JTDkJKbbti9c7+aUwMGt+C31IlFhlZbrrjMgYsbAkfZS2QgBEiOASo+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418869;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=TbKMZ6oVutFPTnG6NIl7EiCJ2O3XzlALC/B6hsznre8=;
	b=EUodyAWVTip9iCsmfcKG3RyKrtyF50fGh7dwQiSmOFMBC/ch+HaaQmn1doLAkjbp1g0+
	 giYGMXPDj/NjAKsH0simC/nsqOMcdIpGetOId4qkbvadHN4dx8uXsocz8aqqPRNeRBGID
	 ZNrcujjSHc3P5au6cByYV0o1/9Bf0hAtY/KlTXm5QTXvduj2GotP2Rqwxnr/7gZg1iJoV
	 yZWjaPVw0v/puOVybk5GjOHyzCImxMUty+8AjnoMOgoonxQA/5xwFFgj6O1epR1Q9210y
	 QhTIOnjs8wa8prl0NOG+d1GgYAdwi/tfnbxPYCVXS3FF+CBgc03VV8s5ZCuY/l/xLOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=cNV8Vy9f;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7576606A31F
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7576606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=cNV8Vy9f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=TbKMZ6oVutFPTnG6NIl7EiCJ2O3XzlALC/B6hsznre8=; b=cNV8Vy9fNtXMSv6ULe82FyvZhW
	ggzvPFaSpZtitiTQvrSuczca3RxBG+P+Xz7UbvUW45kFyfjbRdSs9lXnAA8Rq1B4cEKdohEZjooU8
	DTEWgoFgNjkRlEu769fDhfDtoC7jaWfzfXmWIDYR2Y5ReJA5+4VHPtoBGlvL2NCyXWWViszLKp+dA
	DWpA6m3Jk3O4WnHi+OGE81LHJatl+Sps0X8xhZH7Avz5c5MvwOxTFWJ4eVrgeVM5HDjGF3uYJuqmp
	R7AAIpuiGpPJiTqdpOKUGUwj5rIz/j8+MomV3e9qB979343f1rw3WUdO7wnFary91glvU5szxD/k7
	0MgpUtbA==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmkp-0000000BFTK-0d3Z
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:01:07 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 15/41] vpn: Use get_connections() as connmand finalize func.
Date: Wed, 16 Dec 2026 12:58:47 +0200
Message-ID: <20261216105953.1634433-16-jussi.laakkonen@jolla.com>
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
 Symbol: BAYES_HAM(-2.97)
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
 X-Symbol: BAYES_HAM(-2.97); Message probably ham, probability:  [99.87%]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: RCPT_COUNT_ONE(0.00); One recipient [1]
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-16-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

Implemented vpn_finalize() function to register as callback to storage.c
to be ran as the last function in the user change process. This function
simply calls the get_connections() as if connmand notices vpnd being up.

The purpose of this is to get the users' VPN services from the vpnd when
connmand has dealt its part in the user change process. Since the
message to vpnd is sent first, vpnd should have loaded all VPNs when
the request sent by get_connections() arrives.
---
 plugins/vpn.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/plugins/vpn.c b/plugins/vpn.c
index 1a6b0194..710ad258 100644
--- a/plugins/vpn.c
+++ b/plugins/vpn.c
@@ -42,6 +42,7 @@
 #include <connman/notifier.h>
 #include <connman/vpn-dbus.h>
 #include <connman/inet.h>
+#include <connman/storage.h>
 #include <gweb/gresolv.h>
 
 #define DBUS_TIMEOUT 10000
@@ -2221,7 +2222,13 @@ static void vpn_service_state_changed(struct connman_service *service,
 	vpn_disconnect_check();
 }
 
-static const struct connman_notifier vpn_notifier = {
+static void vpn_finalize(uid_t uid, void *user_data)
+{
+	if (get_connections(user_data) != -EINPROGRESS)
+		connman_warn("cannot retrieve VPN connections");
+}
+
+static struct connman_notifier vpn_notifier = {
 	.name                   = "vpn",
 	.priority               = CONNMAN_NOTIFIER_PRIORITY_DEFAULT,
 	.default_changed        = vpn_service_list_changed,
@@ -2271,6 +2278,8 @@ static int vpn_init(void)
 	}
 
 	connman_notifier_register(&vpn_notifier);
+	connman_storage_update_finalize_cb(vpn_finalize, &provider_driver);
+
 	return err;
 
 remove:
-- 
2.47.3

