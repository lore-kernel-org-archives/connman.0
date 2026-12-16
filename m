Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419112;
	b=r98FSddlPiGc9Zja90imTVJrt9acWY07Xw2wVhfnklWIkqGynuvqZXzUrhkV1vmg0tzx
	 94pr9PLAdQ3X9pWfbCtlKkKfmnI62dhgXvFSJKBdC9qQDvO115Shjr3bpxeENwhjg/l1g
	 HR0W7QZ7pbRVJjriyBwWPjdsiAWfEGiiju73b9AYNbW2A+TNQGe4ykpDMTDmNp3+JJpo3
	 pvzhX5ISp2NXRq5Xyve5lTi4GgxkMshTb9ks/EiLF0ZTCg+kIxccymeZ2eNyJ+7wjRse5
	 uDkFs7EbCn9Hcl0VYxHHtOb4cwcA8e83LtjPLnfzNGr943Ay2tNJ2qhHoC7peZDXvZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419112;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=eRJPtdtgQiEtVg9ykVho/3cdv8E/K+ZqBmdxeg1ZEP4=;
	b=c3r2wgfU+xHAeYzNTXbicHdXud+UUVqmoT1VgRVaKosbAKTgVcT+zmqUAN29X7OK8zpA
	 MT983YU9MZxiexv5zAAZ7g0Vbe4CeK6tnijbVFJWJuKIgJF0qnVGWY4xhUt1TmXvu6ZCW
	 9i5Pn/j0lXTN2mpFMnJgy8vmicTBEJZwdYQqwUWA8arJ0AZ4T13B1kbBsjVJhgz/wCxNz
	 7EsIJbj4J9eg2J2PWh/FtZw2sUGd4W1t+37TLn0LbmgrKm1aE3rpubgaypwX3uv4Wtsx3
	 2qDa4cVru1pmk9nJCKPf1VVNBDY2yjs+hG43vvngAELU1G7kXYm3IaJdpHv6/B7/eMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=jrbqVVJB;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39EB7606A327
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39EB7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=jrbqVVJB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=eRJPtdtgQiEtVg9ykVho/3cdv8E/K+ZqBmdxeg1ZEP4=; b=jrbqVVJBcBkr9wP/fHl9+NPhba
	H6XjoPzJYcZ10NKgakGARae+U7S6WPOFjY+TLcjKA0Z0f1qC6x2rYxj4IeTquXAGQ39Ml7G3NswvT
	N8hU4I4vra6ESHhE9b/rZXj1+7T6BtfCCqg5XC7WeyKgQniqJYaglHsnp0kmJdlzqnwAHvDxaZXWV
	vYp1G3icb8i085rerplCTMww/WsNF5WDx6k7wwEhkT3+T1tlNiKE7QTpPTa1VGqQxnyyxKXme9vYf
	I5jmmsIptzUf7ncIy3EV0ZmIf7XbgfLKPxoaKBesVlqIG3el4+GX5DP8hh/UPGJ8UQLdLXALbQG/O
	ul/P3npg==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmon-0000000BFTK-2rtG;
	Wed, 16 Dec 2026 13:05:09 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Cc: Boleslaw Tokarski <boleslaw.tokarski@jolla.com>
Subject: [PATCH 27/41] vpn: Limit user change requests to connman dbus
Date: Wed, 16 Dec 2026 12:58:59 +0200
Message-ID: <20261216105953.1634433-28-jussi.laakkonen@jolla.com>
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
 Symbol: TO_MATCH_ENVRCPT_ALL(0.00)
 Symbol: BAYES_HAM(-3.00)
 Symbol: MIME_GOOD(-0.10)
 Symbol: RCPT_COUNT_TWO(0.00)
 Symbol: RCVD_VIA_SMTP_AUTH(0.00)
 Symbol: ARC_NA(0.00)
 Symbol: ASN(0.00)
 Symbol: RCVD_COUNT_ONE(0.00)
 Symbol: MIME_TRACE(0.00)
 Symbol: TO_DN_SOME(0.00)
 Symbol: KAPSI_OUTBOUND(0.00)
 Symbol: R_MISSING_CHARSET(0.50)
 X-Symbol: RCVD_TLS_ALL(0.00); All hops used encrypted transports
 X-Symbol: FROM_HAS_DN(0.00); From header has a display name
 X-Symbol: FROM_EQ_ENVFROM(0.00); From address is the same as the envelope
 X-Symbol: MID_CONTAINS_FROM(1.00); Message-ID contains From address
 X-Symbol: LOCAL_OUTBOUND(0.00); Mail from local to external domain
 X-Symbol: TO_MATCH_ENVRCPT_ALL(0.00); All of the recipients match the envelope
 X-Symbol: BAYES_HAM(-3.00); Message probably ham, probability:  [100.00%]
 X-Symbol: MIME_GOOD(-0.10); Known content-type [text/plain]
 X-Symbol: RCPT_COUNT_TWO(0.00); Two recipients [2]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: TO_DN_SOME(0.00); Some of the recipients have display names
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-28-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

From: Boleslaw Tokarski <boleslaw.tokarski@jolla.com>

vpnd establishes a D-Bus connection to communicate the state of the
peered daemon. This information is used to establish the unique name of
the peer (connmand in this case), and limit the user change requests to
only be granted from the trusted peer.
---
 vpn/main.c         |  7 ++++---
 vpn/vpn-provider.c | 31 +++++++++++++++++++++++++++++--
 vpn/vpn.h          |  1 +
 3 files changed, 34 insertions(+), 5 deletions(-)

diff --git a/vpn/main.c b/vpn/main.c
index 13ef93f6..0cdf8192 100644
--- a/vpn/main.c
+++ b/vpn/main.c
@@ -171,9 +171,10 @@ unsigned int connman_timeout_input_request(void)
 }
 
 static struct connman_storage_callbacks storage_callbacks = {
-	.load =		vpn_provider_unload_providers,
-	.unload =	vpn_provider_load_providers,
-	.finalize = 	__vpn_settings_set_binary_user_override,
+	.unload =			vpn_provider_unload_providers,
+	.load =				vpn_provider_load_providers,
+	.finalize = 			__vpn_settings_set_binary_user_override,
+	.get_peer_dbus_name =		__vpn_provider_get_connman_dbus_name,
 };
 
 int main(int argc, char *argv[])
diff --git a/vpn/vpn-provider.c b/vpn/vpn-provider.c
index d5d8bb19..192ac1e1 100644
--- a/vpn/vpn-provider.c
+++ b/vpn/vpn-provider.c
@@ -124,8 +124,9 @@ static unsigned int get_connman_state_timeout;
 static guint connman_signal_watch;
 static guint connman_service_watch;
 
-static bool connman_online;
-static bool state_query_completed;
+static bool connman_online = false;
+static bool state_query_completed = false;
+static char *connman_dbus_name = NULL;
 
 static void append_properties(DBusMessageIter *iter,
 				struct vpn_provider *provider);
@@ -3552,6 +3553,7 @@ static void get_connman_state_reply(DBusPendingCall *call, void *user_data)
 
 	const char *key;
 	const char *str;
+	const char *sender_name;
 
 	DBG("");
 
@@ -3587,6 +3589,19 @@ static void get_connman_state_reply(DBusPendingCall *call, void *user_data)
 		goto done;
 	}
 
+	sender_name = dbus_message_get_sender(reply);
+
+	if (!connman_dbus_name) {
+		connman_dbus_name = g_strdup(sender_name);
+		DBG("Got connman dbus sender name: %s", connman_dbus_name);
+	} else {
+		if (g_strcmp0(connman_dbus_name, sender_name)) {
+			connman_error("D-Bus state reply from %s, expected %s",
+					connman_dbus_name, sender_name);
+			goto done;
+		}
+	}
+
 	if (!dbus_message_iter_init(reply, &array))
 		goto done;
 
@@ -3705,6 +3720,15 @@ static void connman_service_watch_disconnected(DBusConnection *conn,
 
 	/* Set state query variable to initial state */
 	state_query_completed = false;
+
+	/* Drop the D-Bus connection name */
+	g_free(connman_dbus_name);
+	connman_dbus_name = NULL;
+}
+
+const char *__vpn_provider_get_connman_dbus_name()
+{
+	return connman_dbus_name;
 }
 
 int __vpn_provider_init(void)
@@ -3763,4 +3787,7 @@ void __vpn_provider_cleanup(void)
 	g_dbus_remove_watch(connection, connman_signal_watch);
 
 	dbus_connection_unref(connection);
+
+	g_free(connman_dbus_name);
+	connman_dbus_name = NULL;
 }
diff --git a/vpn/vpn.h b/vpn/vpn.h
index c3615e52..29c40825 100644
--- a/vpn/vpn.h
+++ b/vpn/vpn.h
@@ -97,6 +97,7 @@ int __vpn_provider_remove(const char *path);
 int __vpn_provider_delete(struct vpn_provider *provider);
 void __vpn_provider_cleanup(void);
 int __vpn_provider_init();
+const char *__vpn_provider_get_connman_dbus_name(void);
 
 #include "vpn-rtnl.h"
 
-- 
2.47.3

