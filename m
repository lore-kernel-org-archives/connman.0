Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.36.141.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734028;
	b=tLUVByW23SvKLftv0/nWyN4X7xG3CKjhBygShUweprxFMmCISpNYLZseBrc6OIxNjZvH
	 V5pHslCNM39vEh44iSMrgLup3SbdSuIBR8MtXl2zkVsIBxmJyOY9tz2VkmJAq5xJBeZI3
	 dHv3P2/DaSgtBz0zjgHEDtiG6NlFAEUnccxNO/jJeFCZOFCMeSdmFIDO916827OlVqe8N
	 MvM2e/6556K26IZq/lGMoY0Wx2nRVQYIKbLWQseR4Oa/wbH85BtqDJnW6tC0vvmImbCjU
	 QC0Jkfu/HVwGF0KekK3TyFo/gk0nBYN3N4FRqTPtp1Ntxjat7HN15KsscwQLVnJtCLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734028;
	h=DMARC-Filter:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:x-ovh-tracer-id:
	 X-VR-SPAMSTATE:X-VR-SPAMSCORE:X-VR-SPAMCAUSE;
	bh=+uXRAtUyceE1EuPLqsZ2+nmPd5lkXtWpx1ZYpEctwQ8=;
	b=R++HKCTMCtxaokuqpJhmE9OTrStrpkBS3w4v+HdWq+iEG0ufn+TODcomZaBFpcTKKcF3
	 PyWF5AJkNLLgXwz3qST8oLeZVqVla31DvmaKT2kdGjraKb7W0gm/YxyByMvdTO3bO+9Yq
	 Rz9dRBZO9dvbG+YViMIrm1PTPa+h66JFoJpiOHykn0oDfK3YRJgENO8HBx81buP/Bw45h
	 Tfyv2aW2NGHZ7VZYgSa/q1IWlz7KLN9DDWCMlWyG3ibkOG0iarTS3+7y6CfMrBS1M5vut
	 effDzWoMSrd7oPLJyZQYZFic2t978Nh8K9iKIFWGWUx/KMvOStgcKfbKgUfvzcGb8iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=samnazarko.co.uk;
	spf=pass smtp.mailfrom=samnazarko.co.uk;
	arc=none smtp.remote-ip=54.36.141.1
Received: from smtpout1.r2.mail-out.ovh.net (smtpout1.r2.mail-out.ovh.net [54.36.141.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2695C606A31A
	for <connman@lists.linux.dev>; Sun, 20 Dec 2026 02:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2695C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=samnazarko.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samnazarko.co.uk
Received: from ex.mail.ovh.net (unknown [10.108.54.84])
	by mo511.mail-out.ovh.net (Postfix) with SMTP id 4jsQS43x2Mz9s4m
	for <connman@lists.linux.dev>; Sun, 20 Dec 2026 02:33:40 +0000 (UTC)
From: Sam G Nazarko <email@samnazarko.co.uk>
To: <connman@lists.linux.dev>
CC: Sam G Nazarko <email@samnazarko.co.uk>
Subject: [PATCH 1/3] gdhcp: Retransmit the INIT-REBOOT request
Date: Sun, 20 Dec 2026 02:33:13 +0000
Message-ID: <20261220023315.8149-2-email@samnazarko.co.uk>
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
x-ovh-tracer-id: 4504725529265098732
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: dmFkZTGoPpIxx9Ffzz8XdMyoIouY0zCSN1PzfbZCZnigSw40BKOsd8MjhPxO80Y5COHf+yIwXuolzg4SgaJ4jLZ0Dnjq2mlNP+Lr/kKqsFWTh32chukexs1Z05hD/Bo4l8xBWM0S8IHXykkJLDh/lcDuTO0M6KUPRvix6IBeyKPK2zMCS9tQ+Jyo8xRWVJ8h1gQ19aiknRtsvlps6moagDdhOo9WSzSBg2yT++8qwdcYPLUnls1fK7+DCckSa4hioi01N0dOSZSoMudMMi7FhyqkVCgI+cw/eTiZEx875tRXPi37ZATYCHWEM3zI9EDeM+MyX2y9O1d0czcjoldTGx8qgx+Bje50IXl8PtGUrMl75jo6Vexlkbcq5K2W7GPqXGV+mnpuQwU2tMYKGNnFeoL9/AH0Rpy3mEcdMyKTvNIz3tvjUkdqaFoGvvGKJriWjtTz0FEKWACUbgBx3vNXgdVe6z45BxHEEr3xSLfztjXha4dlXP7L4sS0zaF7ORJiu5jus0JVltq/LJQvPRNC+/wZ99h9i/wCMW845kzmzBHVX4FjuKXQPTMHdzS6oRv8H2OhAlrvfooIRUYQMyEFSp9I0Luxp0UsPNksHXsewXDKOFpmWBi647FVzZqQsXphFtx8zM3inLjIG6TPJLeh7a8eiRfX2A/+t81ctdh6aDYDSn5SYg

A client that remembers its address sends a single DHCPREQUEST in
init-reboot state, and falls back to discovery if nothing comes back
within 5 seconds, taking the silence to mean that the server does not
know the address. But the request goes out as soon as the link comes
up, and some networks pass no traffic for a while after that: behind a
UniFi Flex Mini 2.5G switch, a capture on the client showed nothing
passing in either direction for 4 to 6 seconds after link-up, although
the PHY reported the link up and both receivers ready throughout. When
the request is lost, the client spends 5 seconds, and a whole discovery
exchange, getting an address that the server would have acknowledged
at once.

RFC 2131 section 4.4.2 has the client retransmit the request before it
reverts to discovery. Retransmit it after 1 and 3 seconds, and fall
back to discovery after 5 seconds as before, so that a server that
stays silent, because the client has moved to another network for
example, is given up on no later than now. When the network starts
passing traffic within 3 seconds, a retransmission gets the address
confirmed without discovery; behind the switch above, the silence
outlasted these retransmissions too.
---
 gdhcp/client.c | 35 +++++++++++++++++++++++++++++++----
 1 file changed, 31 insertions(+), 4 deletions(-)

diff --git a/gdhcp/client.c b/gdhcp/client.c
index 976773ac..5039df60 100644
--- a/gdhcp/client.c
+++ b/gdhcp/client.c
@@ -55,6 +55,13 @@
 #define REQUEST_TIMEOUT 5
 #define REQUEST_RETRIES 3
=20
+/*
+ * How long to wait after each request in init-reboot state: the request
+ * is retransmitted after 1 and 3 seconds, and the client falls back to
+ * discovery after 5 seconds, as it did when it sent a single request.
+ */
+static const unsigned int reboot_waits_ms[] =3D { 1000, 2000, 2000 };
+
 typedef enum _listen_mode {
 	L_NONE,
 	L2,
@@ -2762,6 +2769,25 @@ static gboolean discover_timeout(gpointer user_data)
 static gboolean reboot_timeout(gpointer user_data)
 {
 	GDHCPClient *dhcp_client =3D user_data;
+
+	/*
+	 * RFC 2131, section 4.4.2: retransmit the request before reverting
+	 * to discovery. A request sent just as the link comes up is often
+	 * lost, and the server would answer the next one.
+	 */
+	if ((size_t) dhcp_client->retry_times + 1 <
+					G_N_ELEMENTS(reboot_waits_ms)) {
+		dhcp_client->retry_times++;
+		debug(dhcp_client, "retransmit init-reboot request (retries %d)",
+						dhcp_client->retry_times);
+		send_request(dhcp_client);
+
+		dhcp_client->timeout =3D timeout_start_ms(dhcp_client,
+				reboot_waits_ms[dhcp_client->retry_times],
+				reboot_timeout, dhcp_client);
+		return FALSE;
+	}
+
 	dhcp_client->retry_times =3D 0;
 	dhcp_client->requested_ip =3D 0;
 	dhcp_client->state =3D INIT_SELECTING;
@@ -2976,12 +3002,13 @@ int g_dhcp_client_start(GDHCPClient *dhcp_client, c=
onst char *last_address)
 		debug(dhcp_client, "DHCP client start with state init_reboot");
 		dhcp_client->requested_ip =3D addr;
 		dhcp_client->state =3D REBOOTING;
+		dhcp_client->retry_times =3D 0;
 		send_request(dhcp_client);
=20
-		dhcp_client->timeout =3D timeout_start_seconds(dhcp_client,
-								REQUEST_TIMEOUT,
-								reboot_timeout,
-								dhcp_client);
+		dhcp_client->timeout =3D timeout_start_ms(dhcp_client,
+							reboot_waits_ms[0],
+							reboot_timeout,
+							dhcp_client);
 		return 0;
 	}
 	send_discover(dhcp_client, addr);
--=20
2.34.1

