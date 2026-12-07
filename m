Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796654580;
	b=WXVoAGSjduAC6BvcnqyLaU/QGaeZ2+jGgjJQWAHgj02w5GCdv4lZEFjvUONBF3BWFVKZ
	 v0et5JDHjZPii4RUQ1b7Xb3yGkz5QaG3gdXabmK/U5170X2wqcWkUhpMYQ3aR1qp/I+XK
	 cWzyG0mrbzr6nou4EP5pTi/EIajaxaewmT1cB/fEwG/h+5PHH1NZyMO1bnudTAmTUFRLZ
	 vTC8rxiB9AHN/EXoFVQCagqmTtlagk5ZcKvAslPsZ4rgPDl737hKsyv3KMvTEmBs46FZ2
	 VsyijyzMqDvSvVxtM37bE0we06X7NSOhOIjY3trttUj93pEI6Uo7K1WAn139/mnVsBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654580;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mrLzZHFujsOuKSkc5lCxbZN1hdCgT0NIJd1H14ucSZY=;
	b=w5CjauBaJH62bjqj3ekCBhKgaZlPXUHrGl4Si5D945//hoFb1ORI3KIL1QtEmge/2KuO
	 grnlZVUuR89CwNBxelsZ3ETtX2apYB5rtQPJY96L1wZ0/6PwMudvMV8W8Sy1cEYVLZOch
	 H3508Bbwh/lGHJMrU4sCi9OgDSNsFQI164Zvw8LJPZiOQavNibmFpG5U6pj3LZMN9SJFj
	 R5NyZuKhy/XIZDnSSJxOzeTRfBSffe2k427zUYN87Kvn5lkQ3nMntYFzwg6kV4fvDfR2D
	 wGYTj78oUdNafYk9xVT6RzCO0hkqdCY3Q/7iyZbC4CtaIQDxI/qgF6TXm8bPmS3pHKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSW06PAh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD552606A33B
	for <connman@lists.linux.dev>; Mon,  7 Dec 2026 14:43:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSW06PAh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796654580;
	b=h2ARymnDpSmEFpXm0OlbdiL44rEXT6IK3wfxyHQ7Wy4oBtyD3a1RTRgkG7ehX2x2Q0+g
	 fDa+wf6DJJlKQJ7K+sORsSN2aeA7EEhkVvOvO8q42gC0xZ5lvqrGAtX3P1r4ZqaElL5uT
	 1ytWGJ6qFO3Z+DdZFCfwqugmNyHTMbAcELmLxr8FFuzY7ChZlc6rYYQogNGQtxYaqOcVU
	 K+/lZ67YNxmEQ9TLXNrWliwzOGNdWikxfs9ABf72B3LCbmYe0vlNvCfQh54zMinQ0FSE9
	 VNmVaJRtNXrmsxNjyVdsk4U+LTtwsdXL2uBa5Md8q09yI/mXs5KL5AqwTvK/UsgCP9w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796654580;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mrLzZHFujsOuKSkc5lCxbZN1hdCgT0NIJd1H14ucSZY=;
	b=fOj/cRwYipD9u2z6iLaXt2+xTFSfugHH8wWj09i7LBhLT5xBaiZTJPL+crTJsHN7qM54
	 30zEAWnZALY2fIQpR3MTBBWNYiVccrVSsXGjZXu+SF0Q2CEyMlF2czctqpKhGXioMtxjv
	 EdUQdyGFwu9hDP5c9UV7LbfYEiMGjxTclSD/YZcbwDJpaEQrL71uyLKg6uTM5ICLj3ogO
	 W8c65dRniKNqgGETgBtovWJmJT11FarpO5X+ACA9d0ZbSMkFug6WZYvQTqU64dpZIIzgq
	 3CD7+U4MA6bLoL5+3ox9XtiI3WZ7gpAsCfhTI5qWtZ9ENyXiO0J+HQhf0rhlh4vi/Xw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BDCB81F00A11;
	Mon,  7 Dec 2026 14:42:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654580;
	bh=mrLzZHFujsOuKSkc5lCxbZN1hdCgT0NIJd1H14ucSZY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WSW06PAh8Q34kiqCYsXe7GutTz3oWp4bfo1yurNkaxdSX7kja5Ci4XpZvs5ZgLbSe
	 QrxL6dZj1lRj+nZ+btTzcd8GLO7dHDvmNYi4k3tJc2fOGiDW0bvaDZy2qHvE8i4kLP
	 SBq+BxqQW5sWbNxoYECLjNOXhuga/MMPeOwr8XK9R5ocCuXNHNMCgYqVHqoFGpIYU0
	 rCxVDLIBge7sxFFcTQ5C8NCfPTj11jYtzl+u/f9sJXs9kyUdIm7QXDWkOMZOZ80oBq
	 g8r6ITBzgAcvqxfn0by+x71vHkrqeA2yhwH/k1WoMSebWEG8rzyV4iwrHm2+tQwGdp
	 kD5OLlhss836w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 45D2A50DA3;
	Mon,  7 Dec 2026 14:42:59 +0000 (UTC)
From: Kamil Rodzik via B4 Relay <devnull+kamil.rodzik.intive.com@kernel.org>
Date: Mon, 07 Dec 2026 15:42:59 +0100
Subject: [PATCH 1/2] gweb: Stop the send watch when a write fails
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
Message-Id: <20261207-gweb-send-watch-and-tls-v1-1-f798f1aca975@intive.com>
References: <20261207-gweb-send-watch-and-tls-v1-0-f798f1aca975@intive.com>
In-Reply-To: <20261207-gweb-send-watch-and-tls-v1-0-f798f1aca975@intive.com>
To: connman@lists.linux.dev
Cc: Grant Erickson <gerickson@nuovations.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796654578; l=2103;
 i=kamil.rodzik@intive.com; s=20261207; h=from:subject:message-id;
 bh=+vitBP0aYmhfnNnb/F2UGjCUs6tvzlk4E3gmzcRHic0=;
 b=Svc5DLMd+nmUigfXj6JBtGwgd3V0Mprkg/KHhvDeqFIQS+ndjuvQJgTaBjoR+CNDXtq7Zge2y
 AIwAq/xn+t0DURoT10E8q2d3IyKn69H3zhiVp7hNbjOXg6EGJGUvZnp
X-Developer-Key: i=kamil.rodzik@intive.com; a=ed25519;
 pk=o4bFrhquWwCsoR55zwQg1j4VYWHF+kKqaKFitEdzWOU=
X-Endpoint-Received: by B4 Relay for kamil.rodzik@intive.com/20261207 with
 auth_id=1781
X-Original-From: Kamil Rodzik <kamil.rodzik@intive.com>
Reply-To: kamil.rodzik@intive.com
Content-Transfer-Encoding: 7bit

From: Kamil Rodzik <kamil.rodzik@intive.com>

When a write to the transport fails, for example because the TLS
handshake was rejected, process_send_buffer() leaves the request in
the send buffer and send_data() keeps its G_IO_OUT watch. The socket
stays writable, so the watch fires again at once and the process
spins at 100 % CPU. The read side reports the failure to the result
callback, but the send watch stays until the session is closed.

The spin runs at default priority and starves lower priority sources,
such as the idle source gdbus uses to dispatch incoming D-Bus
messages, so connmand stops answering D-Bus while it spins.

Remember a failed write and remove the send watch. The failure is
still reported by the read side as before.
---
 gweb/gweb.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/gweb/gweb.c b/gweb/gweb.c
index 0a87da64..b63f6a67 100644
--- a/gweb/gweb.c
+++ b/gweb/gweb.c
@@ -125,6 +125,7 @@ struct web_session {
 	bool body_done;
 	bool more_data;
 	bool request_started;
+	bool send_failed;
 
 	enum chunk_state chunck_state;
 	gsize chunk_size;
@@ -847,8 +848,10 @@ static bool process_send_buffer(struct web_session *session)
 	debug(session->web, "status %u bytes to write %zu bytes written %zu",
 					status, count, bytes_written);
 
-	if (status != G_IO_STATUS_NORMAL && status != G_IO_STATUS_AGAIN)
+	if (status != G_IO_STATUS_NORMAL && status != G_IO_STATUS_AGAIN) {
+		session->send_failed = true;
 		return false;
+	}
 
 	g_string_erase(buf, 0, bytes_written);
 
@@ -999,6 +1002,11 @@ static gboolean send_data(GIOChannel *channel, GIOCondition cond,
 	if (process_send_buffer(session))
 		return TRUE;
 
+	if (session->send_failed) {
+		session->send_watch = 0;
+		return FALSE;
+	}
+
 	if (process_send_file(session))
 		return TRUE;
 
@@ -1010,7 +1018,7 @@ static gboolean send_data(GIOChannel *channel, GIOCondition cond,
 
 	process_send_buffer(session);
 
-	if (session->body_done) {
+	if (session->body_done || session->send_failed) {
 		session->send_watch = 0;
 		return FALSE;
 	}

-- 
2.34.1


