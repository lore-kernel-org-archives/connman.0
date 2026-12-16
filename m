Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418873;
	b=TL2769PJGXH19+4y4fFCrun2vAnnXWH1A2EJK8y0WeFETdpcTf5DwNuluBuchfi7UWMd
	 MFJUEdf2w7ugl+hhKVQxiZzmtcEg2GAtDpXXe01FyHBFd3z+tmz+ZxwMnOs7CV1O4pgdo
	 wtRpIeyW6kxwJbx50nM/4OHgq59EEKUwcEqBSngu1YaVSGag1Dm8EL09dnDMPG6IId3CT
	 wFfLUaXGg+IZUHCJQg/9+KDlA1wkTQnL/zGpXQEt9sKJR9F0McH4NNgsvKqqA8JO7ZiUx
	 kp+E20dzb2VBBiH4rM1l0QpT3D0CM6P0wUCNZ5EkTkuMVvuiNJ2R7cfbpeRnJLGCGbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418873;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=rssXkaDkoP21Jsu2DTDPJYo7z9gC89dBHLeXJeADvdI=;
	b=Ir3nrwG7JAADJX867+/pyNklGKRUcrju1bLk03esYz4iSip3KHgNoHPgPudzGUPs/PbL
	 C5sDr++TeU3ZbqJ/J383Nr7AzKYAy620mll44ifbXAwYQ61bbQqVlYbZ8Hikgt4rKkJlk
	 OcmmSMHEzrGuUQGDstjy0b9bIcn3isjxfGC6n69UBO7BBV0SP+LNr9vm9cIQtYpLL9DaA
	 ppi/4jBLSnJxmLIZwvHlRsJ5wr/GdI1Op+BGgYM9twIdno2q7nXvCsubjaQ5t+lKDAX6q
	 btSawkf5cant2xDJckyOMXvJC3hOgkEG4BJrNGz3XjmbkJ+Jqdb3PLeXK+xdYS258Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=FkJiINCY;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 577A3606A31F
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:01:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 577A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=FkJiINCY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=rssXkaDkoP21Jsu2DTDPJYo7z9gC89dBHLeXJeADvdI=; b=FkJiINCYKCzJuYggkMs96kwTpd
	xgcXjw+KD13H4wQZ6H1Rr0wu0hGqgdVR9ZaiyXpHoAF8c0/rJiYHvjkLgIuo8cAtFqnOLvTI4Sbz+
	rjII3AZyEeA9E1cKkkVh5TVhkc9uTk//EO/5ZhneaiB9DJSF0BSsvrPVMoF9fRw/dKnRc1YryuD+4
	Slm/zyag1AcMoqf5/RuVPwxxRVuVilOi7TOVz74TUMTfnk8duNBMVsUySM/G2lRKjpyb/w0Yls8iZ
	bZPuiVEjevcPx4XTrTiyVjcP00cc28gAWWiXhcDLfFh8EO1TvE06vO4AhPZ/f8w1w0I/eJ5wY/t+w
	5mfu2cmA==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmkt-0000000BFTK-1gYD
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:01:11 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 16/41] technology: Delay enabling if tech is rfkill enabled or busy.
Date: Wed, 16 Dec 2026 12:58:48 +0200
Message-ID: <20261216105953.1634433-17-jussi.laakkonen@jolla.com>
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
 Symbol: TEXT_WORDS_TRUNCATED(0.00)
 Symbol: FROM_HAS_DN(0.00)
 Symbol: FROM_EQ_ENVFROM(0.00)
 Symbol: RCVD_TLS_ALL(0.00)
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
 X-Symbol: TEXT_WORDS_TRUNCATED(0.00); A text part has more words than are processed [sampled=1]
 X-Symbol: FROM_HAS_DN(0.00); From header has a display name
 X-Symbol: FROM_EQ_ENVFROM(0.00); From address is the same as the envelope
 X-Symbol: RCVD_TLS_ALL(0.00); All hops used encrypted transports
 X-Symbol: MID_CONTAINS_FROM(1.00); Message-ID contains From address
 X-Symbol: LOCAL_OUTBOUND(0.00); Mail from local to external domain
 X-Symbol: TO_DN_NONE(0.00); None of the recipients have display names
 X-Symbol: TO_MATCH_ENVRCPT_ALL(0.00); All of the recipients match the envelope
 X-Symbol: MIME_GOOD(-0.10); Known content-type [text/plain]
 X-Symbol: BAYES_HAM(-3.00); Message probably ham, probability:  [100.00%]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: RCPT_COUNT_ONE(0.00); One recipient [1]
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-17-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

Use delayed enabling if the tech to be enabled is rfkill enabled when
re-enabling in multiuser environment or when the enabling reports being
busy. A technology can be busy because of pending reply, that is being
handled by the timeout function, or because of other component / lower
layer. The delay is set to 300ms and timeout function attempts to enable
until enabled (0 or EALREADY is returned).

For the need to reply to a pending power change request a generic error
handler is implemented. This allows to send a reply to the pending power
request with proper error code and reduce duplicate code. Sending
ETIMEDOUT error in other error cases is not proper way to do it, better
to send ECANCELED when the action is canceled.

Also, use EINTR when canceling scans. This seems to be the correct error
code that is to be passed when canceling request. Do the canceling of
the scan before sending pending reply to power change call in the tech
disabling when user is changed - as it is done in other places in
technology.c.
---
 src/technology.c | 220 +++++++++++++++++++++++++++++++++++++----------
 1 file changed, 174 insertions(+), 46 deletions(-)

diff --git a/src/technology.c b/src/technology.c
index 619603d3..e95d289c 100644
--- a/src/technology.c
+++ b/src/technology.c
@@ -31,6 +31,8 @@
 
 #include "connman.h"
 
+#define DELAYED_TIMEOUT 300
+
 static DBusConnection *connection;
 
 static GSList *technology_list = NULL;
@@ -43,8 +45,8 @@ static GSList *techless_device_list = NULL;
 static GHashTable *rfkill_list;
 
 static bool global_offlinemode;
-
 static char *global_regdom = NULL;
+static unsigned int enable_delayed_ids[MAX_CONNMAN_SERVICE_TYPES] = { 0 };
 
 struct connman_rfkill {
 	unsigned int index;
@@ -695,6 +697,38 @@ static gboolean technology_pending_reply(gpointer user_data)
 	return FALSE;
 }
 
+static int technology_send_pending_reply(
+					struct connman_technology *technology,
+					int error)
+{
+	DBusMessage *reply;
+	int err = -ECOMM;
+
+	if (!technology->pending_reply)
+		return -ENOENT;
+
+	if (!error) {
+		err = g_dbus_send_reply(connection, technology->pending_reply,
+					DBUS_TYPE_INVALID) ? 0 : -ECOMM;
+		goto out;
+	}
+
+	reply = __connman_error_failed(technology->pending_reply, error);
+	if (reply)
+		err = g_dbus_send_message(connection, reply) ? 0 : -ECOMM;
+
+out:
+	dbus_message_unref(technology->pending_reply);
+	technology->pending_reply = NULL;
+
+	if (technology->pending_timeout != 0) {
+		g_source_remove(technology->pending_timeout);
+		technology->pending_timeout = 0;
+	}
+
+	return err;
+}
+
 static int technology_affect_devices(struct connman_technology *technology,
 						bool enable_device)
 {
@@ -717,11 +751,6 @@ static int technology_affect_devices(struct connman_technology *technology,
 		else
 			err_dev = __connman_device_disable(device);
 
-		if (!technology->rfkill_driven) {
-			if (enable_device && err_dev == -EALREADY)
-				__connman_technology_enabled(technology->type);
-		}
-
 		if (err_dev < 0 && err_dev != -EALREADY)
 			err = err_dev;
 	}
@@ -736,15 +765,8 @@ static void powered_changed(struct connman_technology *technology)
 	if (!technology->dbus_registered)
 		return;
 
-	if (technology->pending_reply) {
-		g_dbus_send_reply(connection,
-				technology->pending_reply, DBUS_TYPE_INVALID);
-		dbus_message_unref(technology->pending_reply);
-		technology->pending_reply = NULL;
-
-		g_source_remove(technology->pending_timeout);
-		technology->pending_timeout = 0;
-	}
+	if (technology_send_pending_reply(technology, 0) == -ECOMM)
+		connman_warn("could not reply to pending request");
 
 	__sync_synchronize();
 	enabled = technology->enabled;
@@ -885,6 +907,66 @@ static int technology_disable(struct connman_technology *technology)
 	return err;
 }
 
+static gboolean enable_delayed(gpointer user_data)
+{
+	struct connman_technology *technology = user_data;
+	int err;
+
+	DBG("");
+
+	if (!technology || technology->enabled)
+		goto out;
+
+	err = technology_enable(technology);
+	switch (err) {
+	case -EBUSY:
+		/* Make sure the pending reply does not block and continue */
+		if (technology_send_pending_reply(technology, -ECANCELED) ==
+					-ECOMM)
+			connman_warn("could not reply to pending request");
+
+		return G_SOURCE_CONTINUE;
+	case -EINPROGRESS:
+		/* Keep in loop until enabled */
+		return G_SOURCE_CONTINUE;
+	case -EALREADY:
+		/*
+		 * Already enabled, nothing to do and the notify is already
+		 * sent prior to this, as enabled is toggled by
+		 * technology_enabled()/technology_disabled().
+		 */
+		break;
+	case 0:
+		technology_enabled(technology);
+		break;
+	default:
+		break;
+	}
+
+out:
+	enable_delayed_ids[technology->type] = 0;
+	return G_SOURCE_REMOVE;
+}
+
+static int technology_init_enable_delayed(
+					struct connman_technology *technology)
+{
+	DBG("");
+
+	if (!technology)
+		return -EINVAL;
+
+	if (enable_delayed_ids[technology->type]) {
+		DBG("already in progress for type %d", technology->type);
+		return -EALREADY;
+	}
+
+	enable_delayed_ids[technology->type] = g_timeout_add(DELAYED_TIMEOUT,
+				enable_delayed, technology);
+
+	return 0;
+}
+
 static DBusMessage *set_powered(struct connman_technology *technology,
 				DBusMessage *msg, bool powered)
 {
@@ -904,6 +986,9 @@ static DBusMessage *set_powered(struct connman_technology *technology,
 	if (err != -EBUSY) {
 		technology->enable_persistent = powered;
 		technology_save(technology);
+	} else if (powered && err == -EBUSY) {
+		technology_init_enable_delayed(technology);
+		err = -EINPROGRESS;
 	}
 
 make_reply:
@@ -1237,6 +1322,13 @@ static void technology_put(struct connman_technology *technology)
 	if (__sync_sub_and_fetch(&technology->refcount, 1) > 0)
 		return;
 
+	if (enable_delayed_ids[technology->type]) {
+		guint id = enable_delayed_ids[technology->type];
+
+		enable_delayed_ids[technology->type] = 0;
+		g_source_remove(id);
+	}
+
 	reply_scan_pending(technology, -EINTR);
 
 	while (technology->driver_list) {
@@ -1258,12 +1350,8 @@ static void technology_put(struct connman_technology *technology)
 
 	g_slist_free(technology->device_list);
 
-    if (technology->pending_reply) {
-        dbus_message_unref(technology->pending_reply);
-        technology->pending_reply = NULL;
-        g_source_remove(technology->pending_timeout);
-        technology->pending_timeout = 0;
-    }
+	if (technology_send_pending_reply(technology, -ECANCELED) == -ECOMM)
+		connman_warn("could not reply to pending request");
 
 	g_free(technology->path);
 	g_free(technology->regdom);
@@ -1678,25 +1766,49 @@ int __connman_technology_set_offlinemode(bool offlinemode)
 	for (list = technology_list; list; list = list->next) {
 		struct connman_technology *technology = list->data;
 
-		if (offlinemode)
+		if (offlinemode) {
 			err = technology_disable(technology);
-		else {
-			if (technology->hardblocked)
-				continue;
+			continue;
+		}
 
-			if (technology->enable_persistent) {
-				err = technology_enable(technology);
+		if (technology->hardblocked)
+			continue;
+
+		if (!offlinemode && (technology->enable_persistent ||
+					technology->type ==
+					CONNMAN_SERVICE_TYPE_CELLULAR)) {
+			err = technology_enable(technology);
+			switch (err) {
+			case -EINPROGRESS:
+			case -EALREADY:
+			case 0:
 				enabled_tech_count++;
+				break;
+			case -EBUSY:
+				technology_init_enable_delayed(technology);
+				break;
+			default:
+				break;
 			}
 		}
 	}
 
-	if (err == 0 || err == -EINPROGRESS || err == -EALREADY ||
-			(err == -EINVAL && enabled_tech_count == 0)) {
+	switch (err) {
+	case -EINVAL:
+		if (enabled_tech_count > 0)
+			break;
+
+	case -EINPROGRESS:
+		/* fall through */
+	case -EALREADY:
+		/* fall through */
+	case 0:
 		connman_technology_save_offlinemode();
 		__connman_notifier_offlinemode(offlinemode);
-	} else
+		break;
+	default:
 		global_offlinemode = connman_technology_load_offlinemode();
+	}
 
 	return err;
 }
@@ -1721,7 +1833,7 @@ void __connman_technology_set_connected(enum connman_service_type type,
 			DBUS_TYPE_BOOLEAN, &val);
 }
 
-bool __connman_technology_disable_all()
+bool __connman_technology_disable_all(void)
 {
 	GSList *list;
 	GSList *devlist;
@@ -1764,13 +1876,16 @@ bool __connman_technology_disable_all()
 		}
 
 		/* To make sure that all scan requests are replied */
-		reply_scan_pending(technology, -ECANCELED);
+		reply_scan_pending(technology, -EINTR);
+
+		/* Make sure there is no pending reply awaiting */
+		if (technology_send_pending_reply(technology, -ECANCELED) ==
+					-ECOMM)
+			connman_warn("could not reply to pending request");
 
 		err = technology_disable(technology);
-		if (!err) {
-			if (technology_disabled(technology))
-				DBG("tech %p already powered off", technology);
-		}
+		if (!err)
+			technology_disabled(technology);
 
 		if (err != -EBUSY)
 			technology->enable_persistent = false;
@@ -1836,6 +1951,7 @@ bool __connman_technology_enable_from_config()
 			DBG("technology %p/%s hardblocked, not set as %s",
 					technology, get_name(technology->type),
 					value ? "enabled" : "disabled");
+			technology->enable_persistent = value;
 			technology_save(technology);
 			continue;
 		}
@@ -1852,11 +1968,8 @@ bool __connman_technology_enable_from_config()
 			}
 
 			err = technology_disable(technology);
-			if (!err) {
-				if (technology_disabled(technology))
-					DBG("tech %p already powered off",
-								technology);
-			}
+			if (!err)
+				technology_disabled(technology);
 
 			DBG("tech %p/%s enabled set as disabled, result %s",
 						technology,
@@ -1884,11 +1997,19 @@ bool __connman_technology_enable_from_config()
 				continue;
 			}
 
-			err = technology_enable(technology);
-			if (!err) {
-				if (__connman_technology_enabled(
-							technology->type))
-					DBG("tech %p already powered on",
+			/*
+			 * In user change enabling of rfkill devices must be
+			 * delayed to avoid inconsistent state.
+			 */
+			if (technology->rfkill_driven) {
+				err = technology_init_enable_delayed(
+							technology);
+			} else {
+				err = technology_enable(technology);
+				if (!err)
+					technology_enabled(technology);
+				else if (err == -EBUSY)
+					technology_init_enable_delayed(
 								technology);
 			}
 
@@ -2124,6 +2245,8 @@ int __connman_technology_init(void)
 
 void __connman_technology_cleanup(void)
 {
+	int i;
+
 	DBG("");
 
 	while (technology_list) {
@@ -2134,6 +2257,11 @@ void __connman_technology_cleanup(void)
 
 	g_hash_table_destroy(rfkill_list);
 
+	for (i = 0; i < MAX_CONNMAN_SERVICE_TYPES; i++) {
+		if (enable_delayed_ids[i])
+			g_source_remove(enable_delayed_ids[i]);
+	}
+
 	dbus_connection_unref(connection);
 
 	g_free(global_regdom);
-- 
2.47.3

