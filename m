Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418847;
	b=GN+dQ/PubM0EC7liQzoyoz4QsJMIpIsug4nFaajXFclpjN1Lz7eRU+Lu23KZM7uJHzlk
	 hZQ6qrzwMadcppRsPtsb1BrOFyS3Zz1IFxL3BXgAMiDJ30w+SorTmAVjL1MrL0e6FBCCM
	 ULMdpBECvPYxRS7dvzBIjWXohO/IKupU+ULm+Fubv0VZD6nsGeqv+Voh1vDP1RDSKhsCG
	 6hRVb4iYcvO+N1fcj7D4UBlW296AwGo59QCUbHdu+4jIU8p58xmqdQ/Fv5Yi+iR+4J/T9
	 h4IVNLq7wCCkf8vj/ioNf9Gj7/9WnGhH64XauAp6xjIcSzwB1r9fM07n4sevXh3j+8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418847;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=/w7y+VgGPuve1Gd2mGINiWNvoZsYNCWHDZ1j0fC/JjY=;
	b=JFeH/+u6nyiW4MpbkJN3zVwFMyp5F+EEBdx0V2L7dk4GYkUgwh/2zsdNyvq4DcJ1Qhv1
	 J/6DT/sehakh+y6IeutSMaihBKVJ2Krk1trzHv3/aQ6nEJfHWrTOGwfvQ57dJaYOBCAHe
	 Pi/CaAL//LkTsXofpaAZGeoO3Gm/6Cje+hdqenfs5sr4KSizw8ehaj/Y03RVBaFMGxd6C
	 kr7A24+VAYV57NKyv02dMh13KUeWYA+Au7ISZD2LL/P/qta7PtakUTVdLsgjrxu3KuQUO
	 cbwGERfEXO58Pk5xKhxUY1H8kX0htLM6HMJyrtUUieYfIImKBIabRK6kXyhAh294Mog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=zI8HBHkv;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B55E606A31F
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B55E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=zI8HBHkv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=/w7y+VgGPuve1Gd2mGINiWNvoZsYNCWHDZ1j0fC/JjY=; b=zI8HBHkv8jAdhRI/IG26WnGDH9
	haXpmPw6/ahWl8ekgO3A0I0xLPNzOZyXDJuynhAVXwQLMqCNUtUCf/K1lzY/ZPynXAi03mOLPAS53
	6xLdqzfEU/n4FuiB1BHJqAMNXVyEMWjwf/bEfDZN23zjC9ZzxI+k5eStI1POxrJiBu2eFx3Jk6hCN
	BOaY41VIojom4CJIQ6xZuq1OUYeycNPRNXKv1J3e1PNB4H7mvF1B9ns+KxktZtSPQ+fpntLMsmoSk
	ztSatTYJkEbZ5zeAHIUiFvkVecchFmLayvYGPkxBtrT3bc4kmMBnA89cRbBKObgViZKW+q2qocvq3
	dQwD+O8w==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmkT-0000000BFTK-2q6E
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:00:45 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 09/41] vpn-provider: Add functions to load and unload providers for multi-user
Date: Wed, 16 Dec 2026 12:58:41 +0200
Message-ID: <20261216105953.1634433-10-jussi.laakkonen@jolla.com>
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
 Symbol: BAYES_HAM(-2.84)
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
 X-Symbol: BAYES_HAM(-2.84); Message probably ham, probability:  [99.33%]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: RCPT_COUNT_ONE(0.00); One recipient [1]
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-10-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

Load providers for each VPN driver separately using
provider_create_all_from_type() when user/path for storage is changed.
Process is identical to when vpn-provider.c is initialized.

Provider unloading uses the array of provider identifiers to delete the
providers. This is to be called only when user is changed and storage.c
has the unload_only boolean set to avoid having the provider files to be
removed as well.
---
 vpn/vpn-provider.c | 45 +++++++++++++++++++++++++++++++++++++++++++++
 vpn/vpn-provider.h |  5 ++++-
 2 files changed, 49 insertions(+), 1 deletion(-)

diff --git a/vpn/vpn-provider.c b/vpn/vpn-provider.c
index 9c92b5c6..d5d8bb19 100644
--- a/vpn/vpn-provider.c
+++ b/vpn/vpn-provider.c
@@ -3453,6 +3453,51 @@ static void remove_unprovisioned_providers(void)
 	g_strfreev(providers);
 }
 
+void vpn_provider_unload_providers(char **providers, int len)
+{
+	struct vpn_provider *provider;
+	char *identifier;
+	int i;
+
+	DBG("providers %d/%p", len, providers);
+
+	if (!providers)
+		return;
+
+	for (i = 0; i < len && providers[i]; i++) {
+		if (strncmp(providers[i], "provider_", 9))
+			continue;
+
+		DBG("provider %d:%s", i, providers[i]);
+		identifier = providers[i] + 9;
+
+		provider = __vpn_provider_lookup(identifier);
+		if (!provider)
+			continue;
+
+		if (__vpn_provider_delete(provider))
+			DBG("cannot unload provider %s", providers[i]);
+	}
+}
+
+static void load_providers_for_driver(gpointer data, gpointer user_data)
+{
+	struct vpn_provider_driver *driver = data;
+
+	if (!driver)
+		return;
+
+	DBG("loading driver %p name %s", driver, driver->name);
+	provider_create_all_from_type(driver->name);
+}
+
+void vpn_provider_load_providers()
+{
+	DBG("");
+	g_slist_foreach(driver_list, load_providers_for_driver, NULL);
+	remove_unprovisioned_providers();
+}
+
 static gboolean connman_property_changed(DBusConnection *conn,
 				DBusMessage *message,
 				void *user_data)
diff --git a/vpn/vpn-provider.h b/vpn/vpn-provider.h
index 5d1455da..e84e1558 100644
--- a/vpn/vpn-provider.h
+++ b/vpn/vpn-provider.h
@@ -3,7 +3,7 @@
  *  ConnMan VPN daemon
  *
  *  Copyright (C) 2007-2013  Intel Corporation. All rights reserved.
- *  Copyright (C) 2019  Jolla Ltd. All rights reserved.
+ *  Copyright (C) 2019-2021  Jolla Ltd. All rights reserved.
  *
  *  This program is free software; you can redistribute it and/or modify
  *  it under the terms of the GNU General Public License version 2 as
@@ -122,6 +122,9 @@ int vpn_provider_append_route(struct vpn_provider *provider,
 const char *vpn_provider_get_driver_name(struct vpn_provider *provider);
 const char *vpn_provider_get_save_group(struct vpn_provider *provider);
 
+void vpn_provider_unload_providers(char **providers, int len);
+void vpn_provider_load_providers();
+
 const char *vpn_provider_get_name(struct vpn_provider *provider);
 const char *vpn_provider_get_host(struct vpn_provider *provider);
 const char *vpn_provider_get_path(struct vpn_provider *provider);
-- 
2.47.3

