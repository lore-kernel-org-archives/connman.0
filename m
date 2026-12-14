Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.39.139.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257734;
	b=ipUzYBfKJGftJsT/IsBbqklyMgiZNqmBIyfKEEn3Uold81Ls7VW2imeS61Oan/nAJ603
	 bLuPFQ2BrnWT7cr2adnzAWlpn+SnG9/8fiZ0GM1y00jHL3f9IPA/CfgAbu4ESFlNNMTr+
	 btd5OIXLj5YoLcp91niqswurESrYZsZrGeUsgbvYX+UBR3PWZhbj3gIUOoGZ/mjbfU/Si
	 bDwOgJxGgM5Wbe6TQ4NRyav+vfG76FUzlR7RMcy4qS7kkW4HsAe+rQRGq+0gVzh+fIkD4
	 ZV0FQSpbHfARkIggdd4QBK27DRh7+zaPTgYveWx+uHEGxn/4fnp0tUc7B51zHtIOs5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257734;
	h=DMARC-Filter:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:DKIM-Signature:
	 X-Scanned-By;
	bh=q+RLar6hQ7WA4+KIXdQugdnY/xLlw8uqI30oQD0MIcI=;
	b=AAHPJEWk2kCEDp2MZqCweQKey7JwS3GGg0whymPuzwJZcujuw/4lJjkts8sPWQjbQ9oa
	 HxFLJgeM5hJkstdKOJdwK7bummoUPeq+TC633NdLEJjCruijQqqyPrUziwcDIG9CXEDxe
	 Qui2271s2EdTrIa2TmisBZvjpjXkgH8sufht0+24unjKHL5PEnQTelo/r2gN1XjzT7t1M
	 6z00AsMdWT9TD/7xdUFimNKb561XoPkFtlh0/zIv8lHroKJdFiCFBX06zE8y9Tw4gLyYi
	 K0Ffx+sLjdQByBnoWZeHFafVIiqFF4pKAwbY+Q9Gf8v831MezvylmubfoKNrl7Zc2Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=nuovations.com;
	spf=pass smtp.mailfrom=nuovations.com;
	dkim=pass header.d=nuovations.com header.i=@nuovations.com header.a=rsa-sha256 header.s=pair-202401062137 header.b="EMM0/Yo3";
	arc=none smtp.remote-ip=66.39.139.36
Received: from mail5.g24.pair.com (mail5.g24.pair.com [66.39.139.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CBF0606A31D
	for <connman@lists.linux.dev>; Mon, 14 Dec 2026 14:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CBF0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=nuovations.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nuovations.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nuovations.com header.i=@nuovations.com header.a=rsa-sha256 header.s=pair-202401062137 header.b=EMM0/Yo3
Received: from mail5.g24.pair.com (localhost [127.0.0.1])
	by mail5.g24.pair.com (Postfix) with ESMTP id 3AED31600F0
	for <connman@lists.linux.dev>; Mon, 14 Dec 2026 09:15:26 -0500 (EST)
Received: from liminal-ubuntu (aaubervilliers-653-1-260-100.w82-121.abo.wanadoo.fr [82.121.210.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail5.g24.pair.com (Postfix) with ESMTPSA id A90E3124B65
	for <connman@lists.linux.dev>; Mon, 14 Dec 2026 09:15:25 -0500 (EST)
From: Grant Erickson <gerickson@nuovations.com>
To: connman@lists.linux.dev
Subject: [PATCH] service: Signal "Nameservers" when entering or leaving a connected state
Date: Mon, 14 Dec 2026 15:15:03 +0100
Message-ID: <20261214141503.257839-1-gerickson@nuovations.com>
X-Mailer: git-send-email 2.55.0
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nuovations.com; h=from:to:subject:date:message-id:mime-version:content-transfer-encoding; s=pair-202401062137; bh=q+RLar6hQ7WA4+KIXdQugdnY/xLlw8uqI30oQD0MIcI=; b=EMM0/Yo3iqrz5J0QNm0QR9gGCslTs0wJ8GqVxgO84+MZj9s4+zIhZ92ITXgRuwq+ydfUaoN7bBXVkvMD0PkjI1HJiZDIzmgKzJhi9QLn9zLs5jr1IR6PnHKXA/ZS0mniZmLE2nYpLORuGUp9vAh1QTHXj3+fodTR8KKZIGvlGS/yM4Lyr8qYqNVxrUyHck96WQgF6yyZ/aKmUdMOCmESG9Ry8jb8rvm1PsFuSMI5X1FqAYxKH67pXMVp6wygKGTkahE0aLt4opkVijYwJERBtI/ALY10VCO+LHBYrQR/tVJiN+dQLRqnp/J3hF6WE0wuC6H5zDt1ZbAinP4k+etUjg==
X-Scanned-By: mailmunge 3.10

The "Nameservers" property of a service depends on its state:
'append_dns' appends nothing unless the service is connected and,
for a service with no name servers of its own, appends the
"FallbackNameservers" from main.conf, if any.

However, "Nameservers" is signaled only when a name server is added
or removed ('nameservers_changed'), when "Nameservers.Configuration"
changes, or when the service is freed. Entering "ready" signals
"Domains" and "Proxy", whose values depend on the state in the same
way, but not "Nameservers", and "ServicesChanged" carries no
properties for a service that is not new. So, a service with no name
servers of its own, for example, Ethernet connected only by IPv4
link-local addressing, goes from no name servers to the fallback
name servers on becoming "ready" without a "Nameservers" property
change, and back again on disconnecting. A client that tracks service
properties from signals keeps the stale, empty value, while one that
calls 'GetProperties' or 'GetServices' afresh sees the fallback name
servers.

Similarly, a name server added while the service is still being
configured, before it is connected, schedules a "Nameservers" signal
that 'nameservers_changed_cb' drops if the service is still not
connected when it runs, as nothing but the state then changes.

Signal "Nameservers" whenever the service enters or leaves a
connected state.
---
 src/service.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/src/service.c b/src/service.c
index d5869b1471dc..b7089bc24577 100644
--- a/src/service.c
+++ b/src/service.c
@@ -9276,6 +9276,17 @@ static int service_indicate_state(struct connman_service *service)
 	if (!is_connected(old_state) && is_connected(new_state))
 		searchdomain_add_all(service);
 
+	/*
+	 * The "Nameservers" property depends on whether the service is
+	 * connected: it is empty unless it is and, for a service with no
+	 * name servers of its own, holds the fallback name servers, if
+	 * any. Signal it whenever the service enters or leaves a
+	 * connected state, as for "Domains" and "Proxy", so that clients
+	 * do not keep a stale value.
+	 */
+	if (is_connected(old_state) != is_connected(new_state))
+		dns_changed(service);
+
 	switch(new_state) {
 	case CONNMAN_SERVICE_STATE_UNKNOWN:
 
-- 
2.55.0

