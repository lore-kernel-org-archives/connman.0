Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797772509;
	b=ffSte/6bMb01MU53dK4MXul7Y2RvjVNZt6nKN+C4mQpkG3tyZ58nxedX3uRyy1Ai1g0s
	 1SjE+h8U9txycVXy/wSLiULKKz+71uh0YZ6ecnV5pzk5VFF1U+JLx7XHW1PEoMdxMnATM
	 M41JLApjbmImwaIz12mZCwbUdMPIE6451mINhkaolObwS+64pSi6mGsuayHrNtfUIpY+j
	 gzkgDX0UumTftL5EAoIOaJjVcY8MzUVE1NTUWJjeZT3R2rG92cnFVzO3hnHZeXSZultHz
	 9ubLy71Vxx7tuSpKxPipoTby3mXG/cu0zUafKoANTkYsrT29u1IJDyudlkD18deBLYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772509;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kn5OB0oUhClepdfFdpI4Y6tfCKBFs5TNWbkAhff8WOg=;
	b=nxg9ItETo/Z80/J9ZPcd4pb/xS10E7R3dyXvkcumd4q16OV9JfY7oKi4rnp8CTOUzXoB
	 48LE7tVgn4HmZI9NM3PmtznfbNFVSYKQdxgahOlUVvJ6xUNrwSYtM5WB6ZckI6ofZqkPM
	 5wm4waPlzs1qYW1P9lLuRlD7VE6gUvkoyKvmCRmrjKNSZOk1Bu38bdimAVMFaHGXPATJe
	 O8xUBfvTWP1M9bgfAShnrgE7BqVyblKyriGhr28tMww3fXqXF1BHq4puPZy/FAKnEXmKI
	 ZZ5Tr6KjEWxmlaZUGL52Qv55XfyA90L1Or19JZx0ka6qQmBrf9TGuxwzybsZbtaSEtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7Fwpqx+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A82606A31A
	for <connman@lists.linux.dev>; Sun, 20 Dec 2026 13:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7Fwpqx+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797772509;
	b=J2JaM7SOYN0j+58GWrb2W+37HuKw2WOCzktqtKxy+vdTkBXq0WRrr0Wsu5MAgArwRVyc
	 PdI+eRNzB1f4zpRwTu8ZFxp9YAp5NsGvahm5QchM6ug0AXtt19UU7+LjUha5FH40IXiB/
	 BzicAutb2WNToNghIa6JWtOO2DMIBQFOTFolzVxoojS0E2PNfwFustXKqXli1pC9v9XFO
	 pGr21rpEGMo4j776zYAKJ5uojDE3XQ9NvTWMhJUKbvLBcLKIf8eEs88vzAZFybs90L0ED
	 vnYtmKdZbSLDZ7m9S1KkEsI/w98HbBEB694okTC3YQICOCuiS+tsp7reT9SScUdMXsw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797772509;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kn5OB0oUhClepdfFdpI4Y6tfCKBFs5TNWbkAhff8WOg=;
	b=hjZkEI753oxQjVZEjBNxw79CjcYs0UrByNG+Q4sQui8+MMsAhBau9ccv/3N2t8BYPrw/
	 TtW5+b1yGWG/SEENk/p9wRMUogbPjgn9/2wmyV/F7ELDiBzS1bbste7urdw+4kZ3S8K0v
	 kKeryCi8rgRzgfc48vOeh/t5fYv6uefToFULf2aXE7gVzodmINqfuTM95wWP6v0qeIfWG
	 1mEjWzral39lHHBdXRjU9gPzbYkp4o1CaS402mSQRu70yKOn1e0t6j4dDkuzK/wKC1iM6
	 21V8AW4zTrH9nG1m2tHB3aqE6thAc+Icbuaezqjm/tazIHJ1FBYjWAZYiNVUj1WXZQQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B89C71F000D9
	for <connman@lists.linux.dev>; Sun, 20 Dec 2026 13:15:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797772509;
	bh=kn5OB0oUhClepdfFdpI4Y6tfCKBFs5TNWbkAhff8WOg=;
	h=From:Date:Subject:To:Reply-To;
	b=G7Fwpqx+kYlNr/oLNVm0WyS4TFdAMZycb0K+s0/p/mTOwoK80oi2eeX6myHMfWJMu
	 M7HIUXIAL/yb/Dg//z41qzmRRpPv6mlBfS7yb6zcinAI8uuSk1DE35OwtIX0WFIHB9
	 fWeL1j8RfO4OTMjGPD08XQpsIyW7azMOo692rycABjpil0sn1g6XWNFF43Lp4HNeTN
	 g0/5y5VhTtKo/0j0csPymY/oNs/4FN+JKYcPmHSymggkcHWcAlwdkgOjgno7vEWkBL
	 pEnEt2NjNrsLp59RebXTvrlGdaxCvMLbEljlMHPiPOndaI/Sz+CIC6M7eZhpeIpPLo
	 qcyO3sATUhmtA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 493B855CB5
	for <connman@lists.linux.dev>; Sun, 20 Dec 2026 13:15:08 +0000 (UTC)
From: Oli Z via B4 Relay <devnull+damnms.trustserv.de@kernel.org>
Date: Sun, 20 Dec 2026 14:15:08 +0100
Subject: [PATCH] gsupplicant: Allow WPA-EAP-SHA256 for IEEE 802.1X networks
X-Mailing-List: connman@lists.linux.dev
List-Id: <connman.lists.linux.dev>
List-Post: <mailto:connman@lists.linux.dev>
List-Help: <mailto:connman+help@lists.linux.dev>
List-Subscribe: <mailto:connman+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:connman+unsubscribe@lists.linux.dev>
List-Owner: <mailto:connman+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-wpa-eap-sha256-v1-1-394b2dd6abf0@trustserv.de>
X-B4-Tracking: v=1; b=H4sIANvUJ2sC/x3MMQqAMAxA0atIZgNttB28ijhEjTZLLS2oIN7d4
 viG/x8oklUKDM0DWU4tesQK2zawBI67oK7VQIa8JTJ4JUbhhCUwOY/z4t3cWxbqBGqUsmx6/8N
 xet8P/u+aNGAAAAA=
X-Change-ID: 20261220-wpa-eap-sha256-bc65b41ae23e
To: connman@lists.linux.dev
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797772507; l=1455;
 i=damnms@trustserv.de; s=20261220; h=from:subject:message-id;
 bh=EYx2M/023R02QRQUNa3cDVYPQLD1fFZbUHYHY4BuVBo=;
 b=VfV2pqYukJYl92HyYFueMyQ7EJp+BvWQBIl85wALfbmJGjsaGGwejk8xOo45P8iWM2Bi8EhaS
 4CYBjoZ9dpxDszpXpBFCvyMpKM9fX/M1XNEsDRTYOXuPfsqNB3Y/Brv
X-Developer-Key: i=damnms@trustserv.de; a=ed25519;
 pk=5UoqXiBghNecDy0DFzDT2wLRa13Vzb1JkCBqMr58Hk0=
X-Endpoint-Received: by B4 Relay for damnms@trustserv.de/20261220 with
 auth_id=1937
X-Original-From: Oli Z <damnms@trustserv.de>
Reply-To: damnms@trustserv.de
Content-Transfer-Encoding: 7bit

From: Oli Z <damnms@trustserv.de>

The scan code already maps an AP that offers only WPA-EAP-SHA256 to
IEEE 802.1X security, but the network is then handed to wpa_supplicant
with key_mgmt "WPA-EAP". wpa_supplicant finds no matching BSS, so
WPA3-Enterprise only APs can not be used.

Offer WPA-EAP-SHA256 in addition to WPA-EAP and set management frame
protection to optional, as already done for PSK and SAE networks.

---
Tested with ConnMan 2.0 and PEAP/MSCHAPv2 on RTL8852BE and RTL8852BS,
with APs offering WPA-EAP only, both, and WPA-EAP-SHA256 only.
---
 gsupplicant/supplicant.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/gsupplicant/supplicant.c b/gsupplicant/supplicant.c
index 5e2899536d76501836c295d69fbb20fab073f29b..b0f84086b0bc46d8b547450d9e45d6aa85fb190d 100644
--- a/gsupplicant/supplicant.c
+++ b/gsupplicant/supplicant.c
@@ -4963,7 +4963,9 @@ static void add_network_security(DBusMessageIter *dict, GSupplicantSSID *ssid)
 		add_network_security_proto(dict, ssid);
 		break;
 	case G_SUPPLICANT_SECURITY_IEEE8021X:
-		key_mgmt = "WPA-EAP";
+		key_mgmt = "WPA-EAP WPA-EAP-SHA256";
+		ieee80211w = G_SUPPLICANT_MFP_OPTIONAL;
+		add_network_ieee80211w(dict, ssid, ieee80211w);
 		add_network_security_eap(dict, ssid);
 		add_network_security_ciphers(dict, ssid);
 		add_network_security_proto(dict, ssid);

---
base-commit: 9e46e4a021cd8566b942d1a72b41b14a0a58f506
change-id: 20261220-wpa-eap-sha256-bc65b41ae23e


