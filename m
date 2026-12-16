Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418843;
	b=5teumZMXQ49dS2vjkMFBSMFA2GdxZvD43VuxRz2jxTjAeFFrdBeS01qdRbfxK8t5XSGZ
	 JmWHl3y+VV4ix/aF3WHncwPkUXLEV0ObF1pvsSas1n0LOWhr1fVt91hOxtzmYXV/CmVuM
	 IaNCgQa28RqqM6KPiLZcXbyOxLTH8DHOYNOX5jRZy5Nd/An+CFsw76y13u1LjSFJMHYjK
	 t6ILEXfZwXjLNmpWdYTj/4At33yw15vRnwvJJ8OZUewTaam6U4YUdBcg35ojqLmedWU+Z
	 mGC9Lu52ISW0dmYUX+h1jyPFST9Z+UZWlpSeybmYm/u92S+g9GW9ZiIbE+ORQ4KjZ3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418843;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=Z/yUdralwqBMnPN53LXBEMGFt/0kXHm3hLRFhnzPkts=;
	b=EM0JOKG6pEsEJMqpuVmO1UvCKiLTL/wAuX1PIuVCt6QduHPUOSGPsnV3fmQAxhZnI6Nb
	 djQWR0ciBVtq1mqpy6Myw+4FKSPLtrPjRMViiMTA9uUrQVPCqT4q8mZeGnorq4EsVeAa/
	 QLg2H5TZQojG4b4UhRhRjGQ387oy6RmOgMdU6mwRnMBscRCZGo4Gf2mT5HTph2cJ1gJHZ
	 7oPbr5p+0PeUTaJ8Zw49r7AHEi6ZbGUKGN3C5f24Fc1vfuK3k20iC2nL76r5LopwU+OBX
	 lMcLpResPtCeafPD5ilLAMq3iqMNUxIrCLF/GljSwGT704Du1RARWJ0X0QAFm80+pSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b="dl/l0W5d";
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5871C606A331
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:00:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5871C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=dl/l0W5d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=Z/yUdralwqBMnPN53LXBEMGFt/0kXHm3hLRFhnzPkts=; b=dl/l0W5dsJDtA7Be1co9ZxvCup
	280jaULbzLfgbO47oeg4kbRlsvzo/2fJahLjX95bW1dJ1Mur1uCgoDZouKmeXOfzJ0CQy/UpLP2UR
	KeI1EcpEJRE5vT9mdvcqgtdJ/VGEKTuXc6RQgjtm+73meg9Yxq5tjMY5xKoesK9SMz/w/8b8yAodz
	ScDDtVnNe/UMtKOBX5bJLlsIR5X6YeUeFCaZNGaQzQjPKPAubjB7ypcsl8yC50/a2kiqYd5mZcMZa
	mHgqfd7QOnR2w9Lnj4f+1ZPOTqX4GvD2oBdVmYz4WFhjV02S0euNxFBkM/Ygwi/DTFAZ+1GO4yo1b
	/4hOXafw==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmkP-0000000BFTK-1xDA
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:00:41 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 08/41] technology: Add pre and post setup functions for user change
Date: Wed, 16 Dec 2026 12:58:40 +0200
Message-ID: <20261216105953.1634433-9-jussi.laakkonen@jolla.com>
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
 X-Symbol: BAYES_HAM(-3.00); Message probably ham, probability:  [99.99%]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: RCPT_COUNT_ONE(0.00); One recipient [1]
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-9-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

When doing preparation setup all technologies in use will be disabled.
All pending scans are disabled, by device and to make sure that each
reply is sent __connman_technology_scan_stopped() is called in addition.
Offline mode is not changed and does not affect the preparation setup.

When doing post setup the offline mode is read from the new settings
file. Next each technology is updated based on its "Enable" value in the
settings file. If the technology is to be enabled but ConnMan is in
offline mode enabling of the technology is skipped and enable persistent
is set to enable restoring the technology when leaving offline mode. To
ensure that overrides are not set the offline mode is set first if it is
disabled and currently in offline mode.

According to __connman_technology_add_device() the power indication is
not done if a non-rfkill device is simply enabled.
__connman_technology_enabled() will trigger the change. This is added to
technology_affect_devices() functionality to ensure that proper power
indication is done when device reports that it is already enabled.
---
 src/technology.c | 201 ++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 200 insertions(+), 1 deletion(-)

diff --git a/src/technology.c b/src/technology.c
index 56c93bc9..619603d3 100644
--- a/src/technology.c
+++ b/src/technology.c
@@ -3,6 +3,7 @@
  *  Connection Manager
  *
  *  Copyright (C) 2007-2013  Intel Corporation. All rights reserved.
+ *  Copyright (C) 2014-2020  Jolla Ltd. All rights reserved.
  *
  *  This program is free software; you can redistribute it and/or modify
  *  it under the terms of the GNU General Public License version 2 as
@@ -716,6 +717,11 @@ static int technology_affect_devices(struct connman_technology *technology,
 		else
 			err_dev = __connman_device_disable(device);
 
+		if (!technology->rfkill_driven) {
+			if (enable_device && err_dev == -EALREADY)
+				__connman_technology_enabled(technology->type);
+		}
+
 		if (err_dev < 0 && err_dev != -EALREADY)
 			err = err_dev;
 	}
@@ -813,8 +819,10 @@ static int technology_enable(struct connman_technology *technology)
 					technology->tethering)
 		set_tethering(technology, true);
 
-	if (technology->rfkill_driven)
+	if (technology->rfkill_driven) {
 		err = __connman_rfkill_block(technology->type, false);
+		DBG("rfkill err %d/%s", -err, strerror(-err));
+	}
 
 	err_dev = technology_affect_devices(technology, true);
 
@@ -1713,6 +1721,197 @@ void __connman_technology_set_connected(enum connman_service_type type,
 			DBUS_TYPE_BOOLEAN, &val);
 }
 
+bool __connman_technology_disable_all()
+{
+	GSList *list;
+	GSList *devlist;
+	GKeyFile *keyfile;
+	int err;
+
+	/*
+	 * If there is no keyfile present then none of the technologies are
+	 * enabled. Disabling of the technologies is skipped as all should be
+	 * off.
+	 */
+	keyfile = __connman_storage_load_global();
+	if (!keyfile) {
+		DBG("no keyfile found, all devices should be off.");
+		return false;
+	}
+
+	for (list = technology_list; list; list = list->next) {
+		struct connman_technology *technology = list->data;
+
+		if (!technology->enabled)
+			continue;
+
+		DBG("disabling enabled technology %p/%s", technology,
+					get_name(technology->type));
+
+		for (devlist = technology->device_list; devlist;
+						devlist = devlist->next) {
+			struct connman_device *device = devlist->data;
+
+			if (!connman_device_get_scanning(device,
+						technology->type))
+				continue;
+
+			err = connman_device_set_scanning(device,
+						technology->type, false);
+			if (err)
+				DBG("failed to stop scan: %s",
+							strerror(-err));
+		}
+
+		/* To make sure that all scan requests are replied */
+		reply_scan_pending(technology, -ECANCELED);
+
+		err = technology_disable(technology);
+		if (!err) {
+			if (technology_disabled(technology))
+				DBG("tech %p already powered off", technology);
+		}
+
+		if (err != -EBUSY)
+			technology->enable_persistent = false;
+
+		DBG("result %s", err ? strerror(-err) : "ok");
+	}
+
+	g_key_file_unref(keyfile);
+
+	return true;
+}
+
+bool __connman_technology_enable_from_config()
+{
+	GSList *list;
+	GKeyFile *keyfile;
+	GError *error = NULL;
+	const char *identifier;
+	bool offlinemode = false;
+	bool value;
+	int err;
+
+	keyfile = __connman_storage_load_global();
+	if (!keyfile) {
+		connman_warn("No global settings found, all techs are off.");
+		return false;
+	}
+
+	offlinemode = g_key_file_get_boolean(keyfile, "global",
+				"OfflineMode", &error);
+	if (error) {
+		offlinemode = false;
+		g_clear_error(&error);
+	}
+
+	DBG("offlinemode %s", offlinemode ? "true" : "false");
+
+	/*
+	 * If new mode is online but in offline mode, set new mode to
+	 * avoid setting offline override without actual need when a
+	 * technology is enabled.
+	 */
+	if (!offlinemode && global_offlinemode) {
+		DBG("in offline mode, set to online");
+		__connman_technology_set_offlinemode(offlinemode);
+	}
+
+	for (list = technology_list; list; list = list->next) {
+		struct connman_technology *technology = list->data;
+
+		identifier = get_name(technology->type);
+		if (!identifier)
+			continue;
+
+		value = g_key_file_get_boolean(keyfile, identifier,
+					"Enable", &error);
+		if (error) {
+			value = false;
+			g_clear_error(&error);
+		}
+
+		if (technology->rfkill_driven && technology->hardblocked) {
+			DBG("technology %p/%s hardblocked, not set as %s",
+					technology, get_name(technology->type),
+					value ? "enabled" : "disabled");
+			technology_save(technology);
+			continue;
+		}
+
+		DBG("technology %p/%s set as %s", technology,
+					get_name(technology->type),
+					value ? "enabled" : "disabled");
+
+		if (!value) {
+			if (!technology->enabled) {
+				DBG("tech %p/%s already disabled", technology,
+						get_name(technology->type));
+				continue;
+			}
+
+			err = technology_disable(technology);
+			if (!err) {
+				if (technology_disabled(technology))
+					DBG("tech %p already powered off",
+								technology);
+			}
+
+			DBG("tech %p/%s enabled set as disabled, result %s",
+						technology,
+						get_name(technology->type),
+						err ? strerror(-err) : "ok");
+		} else {
+			/*
+			 * Don't enable in offline mode but set
+			 * enable_persistent to make sure tech is enabled
+			 * when leaving offline mode.
+			*/
+			if (offlinemode) {
+				DBG("tech %p/%s not enabled in offlinemode",
+						technology,
+						get_name(technology->type));
+
+				technology->enable_persistent = value;
+
+				continue;
+			}
+
+			if (technology->enabled) {
+				DBG("tech %p/%s already enabled", technology,
+						get_name(technology->type));
+				continue;
+			}
+
+			err = technology_enable(technology);
+			if (!err) {
+				if (__connman_technology_enabled(
+							technology->type))
+					DBG("tech %p already powered on",
+								technology);
+			}
+
+			DBG("tech %p/%s disabled set as enabled, result %s",
+						technology,
+						get_name(technology->type),
+						err ? strerror(-err) : "ok");
+		}
+
+		if (err != -EBUSY)
+			technology->enable_persistent = value;
+
+		technology_save(technology);
+	}
+
+	DBG("setting offline mode %s", offlinemode ? "true" : "false");
+	__connman_technology_set_offlinemode(offlinemode);
+
+	g_key_file_unref(keyfile);
+
+	return true;
+}
+
 static bool technology_apply_rfkill_change(struct connman_technology *technology,
 						bool softblock,
 						bool hardblock,
-- 
2.47.3

