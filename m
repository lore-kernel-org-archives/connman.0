Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.79.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734029;
	b=a6EfZSEcXus41IVLDOtB/4RPGZjhrH+f3FM+fVSUD9L9RJJ61eGkXo1F4O3M40umuYKX
	 +qg71mnR7CJScIHxktttEN03dT1JzIOCqSNp5J14yDzoE679Q3Jx7QbFzmnO83JS9JU3E
	 LvZ2iJckns3/eA2f/sDLeCrpMkrtNCbyNa+BvPL1M7LlbBlR7M+vFxTZoqJE97aTGo0eO
	 sLRHesDTt030PQrwAWqNZetPjHvoT2otNeYdESCfHHM1jBFbzMsuvUe800mb2klubuToU
	 RhdSifv6V3H0nhH8iwvHKC0pvPT6+zkpBHjSwU7EAYRkYsSQwObLwiJw+aYVHt7NFGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734029;
	h=DMARC-Filter:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:x-ovh-tracer-id:
	 X-VR-SPAMSTATE:X-VR-SPAMSCORE:X-VR-SPAMCAUSE;
	bh=IwWdsaM/ei6u/3RKL2/NL3tiBdhrQ1AqAKZzq2GH6P4=;
	b=N1+f3ePggL6VIZxSjRSGd2fab2I3HznZJgcsEUoGw4NtYA86gfIP/4VBOHkRGlinB2/+
	 QAbfUf9yPxEwSxZX4xUVVSQ5Vu6GxwuE7e/FtjNUehUwfQQksRLmQZXKJfPzM9Wm2TbuA
	 ZVbsOdYts2Dz9+BsL1F8yaK4POhBlpgESE9eFq2rkkb7E0RnAFNuP+DdXDFfIKsWqIBK6
	 RN7B0k3HTVF2JWHNPzNDwSqz+qloOEaFGUttcUk+JZgyTD5fauT+tVejMUPuz5wsYddir
	 G+QfPkDfgLcWRUUVha7zgu611a+dDUMw+ayDBspO3pVVPccLqLwe9/XNs7MQfh3qynw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=samnazarko.co.uk;
	spf=pass smtp.mailfrom=samnazarko.co.uk;
	arc=none smtp.remote-ip=46.105.79.72
Received: from 9.mo545.mail-out.ovh.net (9.mo545.mail-out.ovh.net [46.105.79.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC59606A31A
	for <connman@lists.linux.dev>; Sun, 20 Dec 2026 02:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CC59606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=samnazarko.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samnazarko.co.uk
Received: from ex.mail.ovh.net (unknown [10.108.42.159])
	by mo545.mail-out.ovh.net (Postfix) with SMTP id 4jsQS52Q5dz9s0R
	for <connman@lists.linux.dev>; Sun, 20 Dec 2026 02:33:41 +0000 (UTC)
From: Sam G Nazarko <email@samnazarko.co.uk>
To: <connman@lists.linux.dev>
CC: Sam G Nazarko <email@samnazarko.co.uk>
Subject: [PATCH 3/3] gdhcp: Retransmit the first DISCOVER after one second
Date: Sun, 20 Dec 2026 02:33:15 +0000
Message-ID: <20261220023315.8149-4-email@samnazarko.co.uk>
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
x-ovh-tracer-id: 4505007002704465900
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: dmFkZTGoPpIxx9Ffzz8XdMyoIouY0zCSN1PzfbZCZnigSw40BKOsd8MjhPxO80Y5COHf+yIwXuolzg4SgaJ4jLZ0Dnjq2mlNP+Lr/kKqsFWTh32chukexs1Z05hD/Bo4l8xBWM0S8IHXykkJLDh/lcDuTO0M6KUPRvix6IBeyKPK2zMCS9tQ+Jyo8xRWVJ8h1gQ19aiknRtsvlps6moagDdhOo9WSzSBg2yT++8qwdcYPLUnls1fK7+DCckSa4hioi01N0dOSZSoMudMMi7FhyqkVCgI+cw/eTiZEx875tRXPi37ZATYCHWEM3zI9EDeM+MyX2y9O1d0czcjoldTGx8qgx+BqGPUEMEKZNpQQ8++i2wNUPxYAHYnW6WYcXaKNTgoLiOLAQY4LVrMRSoe1I70TQFyxnRsw3Z6sWNCQHtRTVM8//d35B8p6C82cj7Bn4VWC/fUoZ4wJh4dCrJ4kmdpg+ZDJAsuzSX4I1iKLEX3aWKwaFPQS9/E5a5lxqV2ajM+yWn3IpsNXEPTn6W1M5SxTiGtFMJ93VN9ZnoTWHhnet/0qwi1IeHnd8tUVPBWr5eCaNPo3PFLhiIuiFrCWLH9k3z0H3Oy/zuqw6i2i2R7BGTUKlleh0SEvxehJKyrhFccu5HgXjVXSV3Mykd7AYmsCIn/J2E63tc1mD12tHQ5wjoVwQ

The first DISCOVER can be lost like the init-reboot request: it goes
out as the link comes up, or, after an unanswered init-reboot request,
5 seconds later, when the network may still pass no traffic. The
client then waits another 5 seconds before it tries again. Behind a
UniFi Flex Mini 2.5G switch, which passed nothing for 4 to 6 seconds
after link-up, that left a client without an address for about 10.4
seconds instead of 5.4.

RFC 2131 section 4.1 bases the delay before the first retransmission on
the characteristics of the network, giving 4 seconds as the example for
a 10 Mbit/s Ethernet. Retransmit the first DISCOVER after 1 second, and
allow one more retransmission, so that the client still gives up after
about 30 seconds when there is no server. Behind the same switch, the
first DISCOVER was lost in 2 of 6 link-ups, and its retransmission a
second later gave the client its address after about 6.4 seconds.
---
 gdhcp/client.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/gdhcp/client.c b/gdhcp/client.c
index c43ad110..3dc0dcb2 100644
--- a/gdhcp/client.c
+++ b/gdhcp/client.c
@@ -50,7 +50,15 @@
 #include "common.h"
=20
 #define DISCOVER_TIMEOUT 5
-#define DISCOVER_RETRIES 6
+#define DISCOVER_RETRIES 7
+
+/*
+ * The first DISCOVER is retransmitted after 1 second rather than after
+ * DISCOVER_TIMEOUT, as a DISCOVER sent as the link comes up can be lost.
+ * The extra retransmission keeps the time before giving up at about 30
+ * seconds.
+ */
+#define DISCOVER_FIRST_TIMEOUT_MS 1000
=20
 #define REQUEST_TIMEOUT 5
 #define REQUEST_RETRIES 3
@@ -3035,9 +3043,10 @@ int g_dhcp_client_start(GDHCPClient *dhcp_client, co=
nst char *last_address)
 	send_discover(dhcp_client, addr);
=20
 	dhcp_client->timeout =3D timeout_start_random_ms(dhcp_client,
-							DISCOVER_TIMEOUT * 1000,
-							discover_timeout,
-							dhcp_client);
+					dhcp_client->retry_times =3D=3D 0 ?
+						DISCOVER_FIRST_TIMEOUT_MS :
+						DISCOVER_TIMEOUT * 1000,
+					discover_timeout, dhcp_client);
 	return 0;
 }
=20
--=20
2.34.1

