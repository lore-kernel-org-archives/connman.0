Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796654581;
	b=MQL0FVVZWy5nX9BwIcmLM326lkyu1Q1NjVlit6XNPIJJy+pqtrFxSMZg4Jsf2hqS0lSN
	 j33qg8mcp/cOr7yz/Ijgz0mOzikdIuADH6mnavNRmYLnpiECYZRfQ65J5ZWT+Hx8mzK8G
	 W9ROvViyzvim+6gDOPLYfS/5a563Tjzz5v8uxvpEC53DHbvX+jdHYHT1r17RU2pfY3ICR
	 bxZMrr4KklptU5q5OoLrfWXz8Bku+zJwDBl9CZceS8amRaeGYRTKFDT0VrEQZODdOWvjQ
	 0adzEvW7occIPvySDhF9qKp5nYWb6UMRFdZiXvIEpZEQYnggMqJ8vCpJn+8+PEkmTfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654581;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PUM1QyFmnfeMCpUJmXxZYzTMco5L5lQoLSOTMsJ5uLI=;
	b=GI8do7+06DhAKDuJNNUgyL8D1mIKjvpLh9WrnN7stsWid+qGAtoBHPLdird0xhiFyAFY
	 oVLx4O9IZrKPb/qIJIkzsMtbCqqzo8XE71piQDD0mAWXiu10FW6BCZxQ60xA9CFV3+XqH
	 hppKWKdk9h6My/OfXopibGzPNfMOsqoPBba9ZeR+WzeRFS52eFyRU0hayk4YK1fwStgsw
	 lb6iFJXuR4f15K0wgIu7MLNXFX5Ji/UMg1TzDEfKaIAJjcTbT3lau/tMck2KHMCPr0M9l
	 2Wk/o7DcJgqqUheGYLUYfW43w+8leRKyNS2g+Ox3T67+sUVcRiyO+WO9gAFiBpg7d6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nOGydAG3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D76606A33B
	for <connman@lists.linux.dev>; Mon,  7 Dec 2026 14:43:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nOGydAG3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796654581;
	b=NaNedoiEIhADu0TNWWb2QOzdcfL5IPGzrsiS9EYg8pRpxLzqGZby7yj8WOhNGTiicjo/
	 pb8BOtT91p4lC6vxfUPPG+5QRT62wxGHoiiaPy0jqUqjZg/ixDRZ3O3Uk6DisRVhjze70
	 zuDTLFEBebnvBU9mE7MzrKrqWzLE9qIrjlppGgTx8gwsKDZ9YELruJmsRzLbAXC3BKaWF
	 aBv9idi3TFH2PLJO5x5vexbMbsXVH5nYZLywLdB4dTZK0+lSElVOey2akBpJyU+1VVlZS
	 ngx19JL9BJgIsKmVytCZdmQ8lu2CDuKcAWr72KvzdGEl5b2PhuAkzc/geqS7OG4y+Rw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796654581;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PUM1QyFmnfeMCpUJmXxZYzTMco5L5lQoLSOTMsJ5uLI=;
	b=UAWHrEWe/LcRVpiNHSuQ5Xp+r+8ZT2NY1OI+f0WGQQLN18uF7O5UiaW597/G0ps7FbGW
	 PM6ubid+TyCylDn7PMlkN1WNM3q3FBsK/YpmCFBNPV5DUdcF4O523jy9FIbkdnHCFdKmr
	 cEadmYucFpsaZSVCgl2ucqwsN7v3cf1pX2NwKm4Pqa9jnIUpeeqjJR5pTkE8cLcDUFVr8
	 idgBXIduQW/QM3P2mXAnSCHVI5G4IoQ/nDHOKK1bHzCwfyezWpP6+gthTEyvWzroCw0AD
	 ejVbkrhAJCG3DbbDitZF6QHr/2xzPzM8P6LVwckMeAoXxt1RVKgttdW3ReHdaMA2MsQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DFAB21F00A18;
	Mon,  7 Dec 2026 14:42:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654580;
	bh=PUM1QyFmnfeMCpUJmXxZYzTMco5L5lQoLSOTMsJ5uLI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nOGydAG3Pt63aHW2tL39rzJojX3dxQEKidOS1GHdWu6ScW8H9IBczfQjwb0mC0BhO
	 APKRtigk7vEzvrbdjyyzPzjj1d8d8HsX3qMbSKtyut0vKThdvx1A7Vg0wtodxcXWo8
	 jMsuIoo9TV4yA6DGbc9lKVbtqQpjJl7vrItg5r1MWMsdBAqnJ7W1ldV5gxhV7/aUfh
	 VRtOuhtGgxYlxuUVzIi41Idnc15zoLvEzgVYB3j8SYyB8qS4tV7h8zcNFQmwmIsXNF
	 7Ihd/483IdCgxGS5C8ltbhrh4yJ8lmdbv5OUN69Qp/6RYTnrg0/FrhB5LadDK2KUEn
	 4G3XqnSVQDdww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6C19050DA4;
	Mon,  7 Dec 2026 14:42:59 +0000 (UTC)
From: Kamil Rodzik via B4 Relay <devnull+kamil.rodzik.intive.com@kernel.org>
Date: Mon, 07 Dec 2026 15:43:00 +0100
Subject: [PATCH 2/2] gweb: Use TLS again for https URLs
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
Message-Id: <20261207-gweb-send-watch-and-tls-v1-2-f798f1aca975@intive.com>
References: <20261207-gweb-send-watch-and-tls-v1-0-f798f1aca975@intive.com>
In-Reply-To: <20261207-gweb-send-watch-and-tls-v1-0-f798f1aca975@intive.com>
To: connman@lists.linux.dev
Cc: Grant Erickson <gerickson@nuovations.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796654578; l=1129;
 i=kamil.rodzik@intive.com; s=20261207; h=from:subject:message-id;
 bh=bbB9OaPs5BjhbSFm+mHmfGHfpcH0UyR+mH7nMmTONLE=;
 b=ZGYx0Soxg6VOznEtZfaxhWgmBLHxGC+lX/qDMOwYX+1s0OC7Oe7qw9vkAXFzQAuhrrBbm+omp
 icSC9InO8QzCl9g8+rVqbO+OvmCI1IBxK0bRVc0FG+CfLopUK5nozB5
X-Developer-Key: i=kamil.rodzik@intive.com; a=ed25519;
 pk=o4bFrhquWwCsoR55zwQg1j4VYWHF+kKqaKFitEdzWOU=
X-Endpoint-Received: by B4 Relay for kamil.rodzik@intive.com/20261207 with
 auth_id=1781
X-Original-From: Kamil Rodzik <kamil.rodzik@intive.com>
Reply-To: kamil.rodzik@intive.com
Content-Transfer-Encoding: 7bit

From: Kamil Rodzik <kamil.rodzik@intive.com>

Since the URL parsing was refactored, a request for an https URL gets
port 443 but no longer sets SESSION_FLAG_USE_TLS. gweb then opens a
plain TCP connection to port 443 and sends the request unencrypted,
and the server rejects it. This breaks every https request, including
online check redirects to https portals.

Set the flag again for the https scheme.

Fixes: 35b9bec4248f ("gweb: Refactor 'parse_request_and_proxy_urls'.")
---
 gweb/gweb.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/gweb/gweb.c b/gweb/gweb.c
index b63f6a67..21bcc089 100644
--- a/gweb/gweb.c
+++ b/gweb/gweb.c
@@ -2298,9 +2298,10 @@ static int parse_request_url(struct web_session *session,
 	 * the "http" scheme and port 80.
 	 */
 	if (scheme) {
-		if (g_ascii_strcasecmp(scheme, "https") == 0)
+		if (g_ascii_strcasecmp(scheme, "https") == 0) {
 			session->port = 443;
-		else if (g_ascii_strcasecmp(scheme, "http") == 0)
+			session->flags |= SESSION_FLAG_USE_TLS;
+		} else if (g_ascii_strcasecmp(scheme, "http") == 0)
 			session->port = 80;
 		else {
 			err = -EINVAL;

-- 
2.34.1


