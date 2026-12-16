Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418877;
	b=trzVlobTl0w+eu/2EAPYmcREagz/8nwuuXBBMtxoARE0MzOIsWAxk3FydwqKRoXW1W8Y
	 yDu0MGu3RybBRPlUSTDxgnHoSPVMZW2lsrFmfqqDTGhPnq2tO5+Tte3I/l34I1l6kQ0QN
	 7KtCsEfVeRW2VYfb91TXvNoejst4QKWJTLQhA0W705waKCKjfzDbdcrUnAPFCnOA3gh6F
	 0ybCAk00C5rtBaI07Olvnt7qlnUjJpLRc8EQkQJGcauWrHioDGs/R5gxDzsCWks81M5e+
	 wMeIz7oR1wtCau27meH8yQsgvY+B9VfzpXu7yY042DUZiTt1aj92ZziTwW4QRIJClWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418877;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=q6DixmvytzCCB9+bENO3un5ZZscE9k+UUlOtHJjvhrk=;
	b=xPNex2esy9yrh2kmpusv98aGNBGmHkDT3P6r1k8oOG7DxJ/bMAF7V+SD7kRIk8GBFCEO
	 3APBstILeACA+50XzftrK71Eg5HyfLjulQrglyLcWEb2PoG4XeZ+eLAIrSTcdz2TlFvAv
	 AZ21p6Df01gXFSUAwwgglwipJkB6vUoWis3Rqx05CW8adt63s3SaERJxNepLbfh1JICZx
	 lNbnS7gdPNZM6sZp4SiTxbo3O6nO5yANid5EqwMS6IgOTXRfu/VbfsJlzecpr5E4qK87S
	 5bZw/SK/PiZ+RCuUAGPSAUQaOtp8wSc5LrGUC9IIywTtzxmYc+RLEG5KxYUNh0ZWURw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=M4eSoLvR;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D22D606A31F
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D22D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=M4eSoLvR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=q6DixmvytzCCB9+bENO3un5ZZscE9k+UUlOtHJjvhrk=; b=M4eSoLvRzf4eTZpfE/IrxVr0AE
	/GNjnceKAiWHK5m4MtGDvfpfyjQw4NlktLwAiEmAmyKRP8J2eZtx5W1zy01n0Un8ZfSQZGhOVkBVa
	+QWNfdBC801NDcpQAsewV16etFPcMggkFeiVKwN/RomkNSvc1xqvRqG2YqkDNFCCb+zFTuFmkg3Tp
	4KXBYf7Y2HrXYpLOakDoUtUycpi44TLuLIdX4k6QUPyZ3soh13eKPAirZbJtxh33X3ObfFhk1WXvr
	7CWJP/Kus7X59JsxYXvmuW2kRmuEQziEHT521n8F/Zlnn7HIv1PCJoTvDlUUuEh+x16mdlO8bCkoE
	jayRDzIg==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmkx-0000000BFTK-2dOi
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:01:15 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 17/41] technology: Add a generic rfkill-agnostic state changed func.
Date: Wed, 16 Dec 2026 12:58:49 +0200
Message-ID: <20261216105953.1634433-18-jussi.laakkonen@jolla.com>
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
 X-Symbol: BAYES_HAM(-3.00); Message probably ham, probability:  [99.98%]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: RCPT_COUNT_ONE(0.00); One recipient [1]
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-18-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

Implement technology_changed_state() to make it easier to indicate a
state change on a technology regardless of the rfkill use. This takes
the functionality from __connman_technology_{enabled,disabled}().

Main reason is to use this when changing the user to get all proper
indications sent via D-Bus. Also when using delayed enabling this is to
be used to make the code less obfuscated.
---
 src/technology.c | 64 ++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 56 insertions(+), 8 deletions(-)

diff --git a/src/technology.c b/src/technology.c
index e95d289c..87194e8b 100644
--- a/src/technology.c
+++ b/src/technology.c
@@ -907,6 +907,37 @@ static int technology_disable(struct connman_technology *technology)
 	return err;
 }
 
+/*
+ * This function supports notifying about power change for both rfkill and
+ * non-rfkill technologies.
+ */
+static int technology_changed_state(struct connman_technology *technology,
+								bool on)
+{
+	if (on) {
+		if (technology->rfkill_driven) {
+			if (technology->tethering_persistent)
+				enable_tethering(technology);
+		}
+
+		return technology_enabled(technology);
+	} else {
+		if (!technology->rfkill_driven) {
+			GSList *list;
+
+			for (list = technology->device_list; list;
+						list = list->next) {
+				struct connman_device *device = list->data;
+
+				if (connman_device_get_powered(device))
+					return 0;
+			}
+		}
+
+		return technology_disabled(technology);
+	}
+}
+
 static gboolean enable_delayed(gpointer user_data)
 {
 	struct connman_technology *technology = user_data;
@@ -937,7 +968,10 @@ static gboolean enable_delayed(gpointer user_data)
 		 */
 		break;
 	case 0:
-		technology_enabled(technology);
+		if (technology_changed_state(technology, true))
+			connman_warn("technology %p state not notified",
+						technology);
+
 		break;
 	default:
 		break;
@@ -1884,8 +1918,12 @@ bool __connman_technology_disable_all(void)
 			connman_warn("could not reply to pending request");
 
 		err = technology_disable(technology);
-		if (!err)
-			technology_disabled(technology);
+		if (!err) {
+			if (technology_changed_state(technology, false))
+				connman_warn("technology %p state change not "
+							"notified",
+							technology);
+		}
 
 		if (err != -EBUSY)
 			technology->enable_persistent = false;
@@ -1968,8 +2006,13 @@ bool __connman_technology_enable_from_config()
 			}
 
 			err = technology_disable(technology);
-			if (!err)
-				technology_disabled(technology);
+			if (!err) {
+				if (technology_changed_state(technology,
+							false))
+					connman_warn("technology %p state"
+							"change not notified",
+							technology);
+			}
 
 			DBG("tech %p/%s enabled set as disabled, result %s",
 						technology,
@@ -2006,11 +2049,16 @@ bool __connman_technology_enable_from_config()
 							technology);
 			} else {
 				err = technology_enable(technology);
-				if (!err)
-					technology_enabled(technology);
-				else if (err == -EBUSY)
+				if (!err) {
+					if (technology_changed_state(
+							technology, true))
+						connman_warn("tech %p state"
+							"change notify fail",
+							technology);
+				} else if (err == -EBUSY) {
 					technology_init_enable_delayed(
 								technology);
+				}
 			}
 
 			DBG("tech %p/%s disabled set as enabled, result %s",
-- 
2.47.3

