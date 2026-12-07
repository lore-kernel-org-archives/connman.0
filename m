Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796654580;
	b=kDgeowFV2m/ks61BCMMV2ihCTThBFhurkTk1zHJU8zagtZudeY2I4nn9VjmPVvzlguuZ
	 79HGQVMmvok05u4SzYm5n/wnWNT1D2NiT0XT1WIJ3WCYbWli1I+gfdsqWOJFXTeL6T5Ab
	 LBYTaPVHBO2z9p1kU0QdEN+fdz/+wHd0+5XbAfFIstlpv48XfgKH+CnVM5ZfbRfZ4Vsjf
	 ZE3lDKUqPpaQ8Swoqm+Hu/SrfZO6p8groxN/Te4wh1BX3Gv6MhLVcYtgTPAHEUtJJzRo0
	 qc6ZN/mdKzYRFQnSPs8+ACGn/1o1q1gV3XwOkp0NSjQT70seAsM90GhXxve6cAh/nOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654580;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=R6K1PJjewJKx7dFyp4QEnAD8kq53YoJ6Talkhb/vwoo=;
	b=dMja1oi4seowBaOhfjIfkfDGQFGx0Kz+4+zQAvDVP1Ms7WmZuymQWU3fwmDb5TFjl+Eo
	 pOOlbGv+aYIXgI+DXB5GqF4T9dODoTwNzHFCnumE0JiSImNExzCzflz4AV7RJpX4Oktyg
	 5lrDi+zgFjZbHP5lbTm+fNUUVXINVkWFOnyAkfG+jbOjukwQX0+VD0h83bwsMax5JgTlo
	 jLc7o3bEb54ymI1/80vwZ1Vim+A4AwNX8SgnObYsMdhjA8JRduLQt73L6JHEfwV5uVgVR
	 ikXg3+PcofNE7PB2U2M0mDk2BaGq2lum4nzYivmhSWjlGNAyM0iRLVcwQR7+gAasgzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1z5DlLI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91717606A33A
	for <connman@lists.linux.dev>; Mon,  7 Dec 2026 14:43:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1z5DlLI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796654580;
	b=oBT4S42Y0aVyh0twfsIayHdWcbdlzbav7BAzdVXo8J23G37U1S+jabAm7ZFAC6/twd8/
	 aOQwo5heKl8txF6Ip5Ne8UE354MTMWT3ILUEHLeyfC5HI7ByFXZKXsuVdFEnNNh618SZb
	 DuWk+qRkwb5YT/ibLpiDPr5AOcJpxnO61TfU1yGHPuQiZcOQpCIL4Sfm/DuEjNWG/0uyn
	 91k/sv/U6HxivraiKPRzoU6D4z4u00FvgJcVNr6pLovoqosS3v4z0MXhHBq0GcTNooU1s
	 xYvoN0SbDuN//LybX4HYe7u0Rso9uL0NsRb/AfumF9MgfjVYJ3jydh1PWKBFaUThHFg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796654580;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=R6K1PJjewJKx7dFyp4QEnAD8kq53YoJ6Talkhb/vwoo=;
	b=cSlXrpwPFXTRhoYu41CnsE8diZTKJn0aK3Cy0J1xmB34lmmKoa8V912ygqeZBVXJTAPq
	 NpBwj4nIzuz2aH3Rs8rrW0SgtJCZYifbhK+pC9mgreiD8Eafi1tdQ1SjIjmFPaKhabJ+b
	 /RY6o2V5zUp9YdwbblumRsN+K1jFlvcas+HOYZIU5jUnePRRp1oY5e8Q5xXQ7g54KqAWU
	 elDBANpV2QsWr839yBdBUkrDXijwJlXgMyZ89AAKHztxURn3IWt7aXrIq+LDS5VLVZskl
	 0hPfERkGXQuBbQTrPOqT1Jb6zTx8qplubNFsCmDc/NerXhiMZJTdnuHvN9ezFVCPIrg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BDCDD1F00A1A;
	Mon,  7 Dec 2026 14:42:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654580;
	bh=R6K1PJjewJKx7dFyp4QEnAD8kq53YoJ6Talkhb/vwoo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Q1z5DlLIMGBop9J840Lop6uKTyWiPQRd5h9qEMtJXTGYm7Dv+oQPVe1/pvjLc52KN
	 X/NXPU0ahGqyNd1tpU8LCF7go9xHT8Y8tlwNm4IyrGvjJG58DbtnSfQRfPeN/BbYjm
	 m9llS+DME9jIHEnX/JxeCoLxC/77+OM/KPwY0MyK+a0ZHNfGeFtWf6RhMztkGePKbq
	 V0klAeynVEJxPPbBKlR+Et/Vbbo+iNcNcYD+2d7oOrIL1AqQEEjx2P+lxUVjPgV5jg
	 KETzH1OUt7woCWxd1zEGsABKSWyNSwWYkMbQn3TafyRlPuqOw3PtaL84fyeTB7KvSs
	 KThV5oDjeNq3A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1E18D50D61;
	Mon,  7 Dec 2026 14:42:59 +0000 (UTC)
From: Kamil Rodzik via B4 Relay <devnull+kamil.rodzik.intive.com@kernel.org>
Subject: [PATCH 0/2] gweb: Fix https requests and a busy loop on failed
 writes
Date: Mon, 07 Dec 2026 15:42:58 +0100
Message-Id: <20261207-gweb-send-watch-and-tls-v1-0-f798f1aca975@intive.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPLFFmsC/yXMSQrDMAyF4asErSuIDBnoVUoXHpREobjFcgYIu
 XvdZve+xfsPUE7CCvfqgMSrqLxjAd0q8JONI6OEYjC1acnUHY4bO1SOATeb/YS2rPxSpMYHGqi
 1jeuhvD+JB9n/5cfzsi5uZp9/OTjPL5F2NEx7AAAA
X-Change-ID: 20261207-gweb-send-watch-and-tls-15cd1f16a5b8
To: connman@lists.linux.dev
Cc: Grant Erickson <gerickson@nuovations.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796654578; l=2044;
 i=kamil.rodzik@intive.com; s=20261207; h=from:subject:message-id;
 bh=h8VJr4VfATaY3BfwddaHg3r0FyJ+umw/ndtXAAY+xXM=;
 b=v8J13SlLnY1oROBESq78NsFqdDgD/P8ciZrBQ5mKWo1QOTEDW5VQPVScXYTmTgb8gmgGKNvtf
 Zf5It/bnKHaDxN1QkCUbQYGO1UCelr7A59DFq6jFmjeIjRwDuZhmYn6
X-Developer-Key: i=kamil.rodzik@intive.com; a=ed25519;
 pk=o4bFrhquWwCsoR55zwQg1j4VYWHF+kKqaKFitEdzWOU=
X-Endpoint-Received: by B4 Relay for kamil.rodzik@intive.com/20261207 with
 auth_id=1781
X-Original-From: Kamil Rodzik <kamil.rodzik@intive.com>
Reply-To: kamil.rodzik@intive.com

We found the busy loop fixed by 1/2 on connman 1.42 on an embedded
device. A captive portal redirected the online check to https, the
portal rejected the TLS 1.0 handshake that giognutls offers, and
connmand went to 100 % CPU and stopped answering D-Bus on every check
of that network.

On master the busy loop is hidden by a second bug, fixed in 2/2: since
35b9bec4248f no https request uses TLS, so no handshake happens and
the request fails right away. The order keeps every commit free of the
busy loop.

To reproduce 1/2 with 2/2 applied but without 1/2:

  openssl req -x509 -newkey rsa:2048 -nodes -keyout key.pem \
          -out cert.pem -days 1 -subj /CN=localhost
  openssl s_server -accept 4433 -cert cert.pem -key key.pem -tls1_2 -www

then request https://localhost:4433/ with gweb from a process whose
main loop keeps running after the result (tools/web-test quits its
loop in the result callback, so it does not show it). The result is
reported as "Handshake failed" and the process then spins at 100 %
CPU. With 1/2 it stays idle. With 2/2 applied, requests to a TLS 1.0
server and to a plain http server behave the same with and without
1/2.

The series applies to master and on top of the pending "wispr:
Complete Every Online Check, So Continuous Mode Never Stalls" series
[1], without conflicts. With that series applied the busy loop is
still there, and 1/2 still stops it.

[1] https://lore.kernel.org/connman/20261112042551.1613107-1-gerickson@nuovations.com/

giognutls still only offers TLS 1.0 and SSL 3.0, so https requests to
current servers keep failing. This series does not change that.

---
Kamil Rodzik (2):
      gweb: Stop the send watch when a write fails
      gweb: Use TLS again for https URLs

 gweb/gweb.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)
---
base-commit: 9e46e4a021cd8566b942d1a72b41b14a0a58f506
change-id: 20261207-gweb-send-watch-and-tls-15cd1f16a5b8

Best regards,
--  
Kamil Rodzik <kamil.rodzik@intive.com>


