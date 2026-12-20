Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.46.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734030;
	b=v6wwZUWsvGonKrEttvmqWZxf3v+wZ/ODVrL8h/lNgRyiorKkmidqppplvjaBfoSG9DSH
	 SRM95pTZL0qQR3vKSG/thv5SggsQ+jNr0DEYK2TWFW3Pekr0XzY3DB5chvDtrpsZDaPe1
	 oeLq4Fdb5WbjdqSYpr8rElHbvFVHTSRUzcYpIy9UINzUGn4Rc68af4UjA5aJQG9zNMh54
	 t8cBHmsefhBJIpO2cWLgMwKoxmi+hvaBrMi60bk3tUT8rZr+gO45TeBmJpHkv4Iabam0G
	 wKB+kleVYJxkZzlxtk04HGX+yPfXI8FOHf/VPjAB0kqm2WzHDx1YITQ7DJvrNqGRUWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734030;
	h=DMARC-Filter:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:x-ovh-tracer-id:
	 X-VR-SPAMSTATE:X-VR-SPAMSCORE:X-VR-SPAMCAUSE;
	bh=VR+AYKd597z0NLbuskNXLOQHpaReB4SLYFmGkyRUob4=;
	b=BFrq1oPZFZRQrYNwYsoHl9VA4Ql4FqL02pOkEE052DLc1LDz3xiwNINmAl9kmGRCL3DT
	 YKIjw1G6SUcTNf8yBWDRT2RatT7gVjF7ixrQ4ocTx9MeuSwUvctEgZpccsoGNPT3iFS7c
	 1R8xhUsAfEdzEa/ukBa155PwcEUJVxvgmLmeFkpjOrv7E8euIWVJWmqynmdwSvA/gy1d2
	 tMLIUfcSJ3qlbfJfIzm7As/C7M7FsATfoo97VX7jFdHDXdz2XRw8Oe5DA0qqAGPSne47A
	 MPcfyuaVuCjrffgkdS7K6wSaQASIvvv3nFFLxjTCi7nwDyJXV0QX8pDPzPknfJU9a2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=samnazarko.co.uk;
	spf=pass smtp.mailfrom=samnazarko.co.uk;
	arc=none smtp.remote-ip=46.105.46.122
Received: from 4.mo23.mail-out.ovh.net (4.mo23.mail-out.ovh.net [46.105.46.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61BBA606A325
	for <connman@lists.linux.dev>; Sun, 20 Dec 2026 02:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61BBA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=samnazarko.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samnazarko.co.uk
Received: from ex.mail.ovh.net (unknown [10.108.42.159])
	by mo23.mail-out.ovh.net (Postfix) with SMTP id 4jsQS46YLQz7tB5
	for <connman@lists.linux.dev>; Sun, 20 Dec 2026 02:33:40 +0000 (UTC)
From: Sam G Nazarko <email@samnazarko.co.uk>
To: <connman@lists.linux.dev>
CC: Sam G Nazarko <email@samnazarko.co.uk>
Subject: [PATCH 2/3] gdhcp: Randomize the DHCPv4 retransmission delays
Date: Sun, 20 Dec 2026 02:33:14 +0000
Message-ID: <20261220023315.8149-3-email@samnazarko.co.uk>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261220023315.8149-1-email@samnazarko.co.uk>
References: <20261220023315.8149-1-email@samnazarko.co.uk>
X-Mailing-List: connman@lists.linux.dev
List-Id: <connman.lists.linux.dev>
List-Post: <mailto:connman@lists.linux.dev>
List-Help: <mailto:connman+help@lists.linux.dev>
List-Subscribe: <mailto:connman+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:connman+unsubscribe@lists.linux.dev>
List-Owner: <mailto:connman+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: CAS11.indiv.local (172.16.1.11) To DAG16EX2.indiv.local
 (172.16.2.162)
x-ovh-tracer-id: 4504725528495050732
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: dmFkZTGoPpIxx9Ffzz8XdMyoIouY0zCSN1PzfbZCZnigSw40BKOsd8MjhPxO80Y5COHf+yIwXuolzg4SgaJ4jLZ0Dnjq2mlNP+Lr/kKqsFWTh32chukexs1Z05hD/Bo4l8xBWM0S8IHXykkJLDh/lcDuTO0M6KUPRvix6IBeyKPK2zMCS9tQ+Jyo8xRWVJ8h1gQ19aiknRtsvlps6moagDdhOo9WSzSBg2yT++8qwdcYPLUnls1fK7+DCckSa4hioi01N0dOSZSoMudMMi7FhyqkVCgI+cw/eTiZEx875tRXPi37ZATYCHWEM3zI9EDeM+MyX2y9O1d0czcjoldTGx8qgx+Bbsvpl69tOo5CcOx1FG62YthrdOL/q9dwkskTjahplO/jrJFLTg4o5wGuow+gB7+5D7UmN7LGp8zOL5birg7+44YfuQWl1R1ZjGSI+gjI8rvELhiYDRpEGW+72KMExAyhfsatmSMp/mF6iyhW2aNN2xfaKaMjTB3inqTdadKcU9qCusZ7f8acmjbHpbzW5fT3Tha6AVMQ81Ep/PXeQKD3gnb3ZAYe0bF8PZH8hd/qmQzQwo25hEPnziCBip/dIJx8ptGjWXyDTpRXPz5KsoDVolcC5sua/WhKb1tpksYqLIeBk8dR/3pZ2G8I8bYaqa8ksgETcDkLFBQQKaDbNdZskQ

RFC 2131 section 4.1 has clients randomize the delay between
retransmissions, so that clients that start together, after a power
cut for example, do not go on retransmitting together. The DHCPv4
client waits exactly 5 seconds between retransmissions of DISCOVER and
REQUEST messages.

Vary each delay by up to a fifth either way: one second either way at
5 seconds, as in the RFC's example. The average delays and the number
of retransmissions are unchanged, so on average the client gives up
after the same time as before.
---
 gdhcp/client.c | 39 ++++++++++++++++++++++++++++++---------
 1 file changed, 30 insertions(+), 9 deletions(-)

diff --git a/gdhcp/client.c b/gdhcp/client.c
index 5039df60..c43ad110 100644
--- a/gdhcp/client.c
+++ b/gdhcp/client.c
@@ -56,9 +56,10 @@
 #define REQUEST_RETRIES 3
=20
 /*
- * How long to wait after each request in init-reboot state: the request
- * is retransmitted after 1 and 3 seconds, and the client falls back to
- * discovery after 5 seconds, as it did when it sent a single request.
+ * How long to wait after each request in init-reboot state, before the
+ * waits are randomized: the request is retransmitted after 1 and 3
+ * seconds, and the client falls back to discovery after 5 seconds, as it
+ * did when it sent a single request.
  */
 static const unsigned int reboot_waits_ms[] =3D { 1000, 2000, 2000 };
=20
@@ -286,6 +287,26 @@ static guint timeout_start_ms(GDHCPClient *dhcp_client=
, guint32 interval,
 	return timeout_start_timespec(dhcp_client, &timeout, function, data);
 }
=20
+/*
+ * RFC 2131, section 4.1: retransmission delays are randomized, so that
+ * clients that start together, after a power cut for example, do not go
+ * on retransmitting together. Vary the delay by up to a fifth either
+ * way: one second either way at 5 seconds, as in the RFC's example.
+ */
+static guint timeout_start_random_ms(GDHCPClient *dhcp_client,
+					guint32 interval, GSourceFunc function,
+					gpointer data)
+{
+	guint32 spread =3D interval / 5;
+	uint64_t rand;
+
+	__connman_util_get_random(&rand);
+
+	return timeout_start_ms(dhcp_client,
+				interval - spread + rand % (2 * spread + 1),
+				function, data);
+}
+
 /* Initialize the packet with the proper defaults */
 static void init_packet(GDHCPClient *dhcp_client, gpointer pkt, char type)
 {
@@ -1728,8 +1749,8 @@ static void start_request(GDHCPClient *dhcp_client)
=20
 	send_request(dhcp_client);
=20
-	dhcp_client->timeout =3D timeout_start_seconds(dhcp_client,
-							REQUEST_TIMEOUT,
+	dhcp_client->timeout =3D timeout_start_random_ms(dhcp_client,
+							REQUEST_TIMEOUT * 1000,
 							request_timeout,
 							dhcp_client);
 }
@@ -2782,7 +2803,7 @@ static gboolean reboot_timeout(gpointer user_data)
 						dhcp_client->retry_times);
 		send_request(dhcp_client);
=20
-		dhcp_client->timeout =3D timeout_start_ms(dhcp_client,
+		dhcp_client->timeout =3D timeout_start_random_ms(dhcp_client,
 				reboot_waits_ms[dhcp_client->retry_times],
 				reboot_timeout, dhcp_client);
 		return FALSE;
@@ -3005,7 +3026,7 @@ int g_dhcp_client_start(GDHCPClient *dhcp_client, con=
st char *last_address)
 		dhcp_client->retry_times =3D 0;
 		send_request(dhcp_client);
=20
-		dhcp_client->timeout =3D timeout_start_ms(dhcp_client,
+		dhcp_client->timeout =3D timeout_start_random_ms(dhcp_client,
 							reboot_waits_ms[0],
 							reboot_timeout,
 							dhcp_client);
@@ -3013,8 +3034,8 @@ int g_dhcp_client_start(GDHCPClient *dhcp_client, con=
st char *last_address)
 	}
 	send_discover(dhcp_client, addr);
=20
-	dhcp_client->timeout =3D timeout_start_seconds(dhcp_client,
-							DISCOVER_TIMEOUT,
+	dhcp_client->timeout =3D timeout_start_random_ms(dhcp_client,
+							DISCOVER_TIMEOUT * 1000,
 							discover_timeout,
 							dhcp_client);
 	return 0;
--=20
2.34.1

