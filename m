Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.165.39.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734028;
	b=MYViC13fJkcnpYmhMW44TwaWjGGan6eN5H2RgIDhzWTK8cTRYcGp6sWlPIsoFwa51fBF
	 sKFJ6GKLzjQH8tvoPgImfqzyPMj+myBBXC4Yc3HU41h8WDEc84ODEl10hZ7mSTi+x7Hbv
	 n6o0OHhscyF6maG33z0+ISXbkyD63no+RB66YktnzyrDIwLNYuAc3H3x81dB+Wl2uv4BP
	 dND2qmEgDiQWCFQzEe6A8GNrLsDRL3PC6diBgsxv7yX1IG8QoSKw+Tq0JUmVeYVZmBQ9X
	 bZGNee1Fp0dlhEbWbqEo2TL3eE0zdecVvqItcZZASW85cIaBgYheRfgAa9lD5VqNXlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734028;
	h=DMARC-Filter:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:x-ovh-tracer-id:X-VR-SPAMSTATE:X-VR-SPAMSCORE:
	 X-VR-SPAMCAUSE;
	bh=oJOy2KTVXUp8hD605mNLWOWF8JSgWBYvYwjlxB2X3hw=;
	b=C/rpGzxE3fwgG4W2lFzlizFZD/r7ZJglSXWjTe+R8guO2uBsbW1jMKSn37dEoJtGDZNd
	 IjSa1zmpqDLhJq+EEQPASR8SUKr03i9250bQFwwC6z1mCBWre7ABuvuF2wUtOXD6tceo7
	 IH0/aEFGJ0hJHEXiRSkHcMb5FbFQt42oMR9Mv5YNTSBkacQe1Y9iDtsknDtWabdiR+Tn5
	 qWotgcZJGb62/W/FJV9DYuHamp11+Y6OGywco/RJrp1ge7HO7UacFT3pkbENhqmL3ckFA
	 tYHo6P8OZ04ofgJoirKQzuRfE0KQzqN/Z8Krh8F9V+n8ZaFXxrDCx4msR+xmLVmf7eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=samnazarko.co.uk;
	spf=pass smtp.mailfrom=samnazarko.co.uk;
	arc=none smtp.remote-ip=188.165.39.164
Received: from 4.512.mail-out.ovh.net (4.512.mail-out.ovh.net [188.165.39.164])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E637606A325
	for <connman@lists.linux.dev>; Sun, 20 Dec 2026 02:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E637606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=samnazarko.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samnazarko.co.uk
Received: from ex.mail.ovh.net (unknown [10.108.54.84])
	by mo512.mail-out.ovh.net (Postfix) with SMTP id 4jsQS4161Tz6BLW
	for <connman@lists.linux.dev>; Sun, 20 Dec 2026 02:33:40 +0000 (UTC)
From: Sam G Nazarko <email@samnazarko.co.uk>
To: <connman@lists.linux.dev>
CC: Sam G Nazarko <email@samnazarko.co.uk>
Subject: [PATCH 0/3] gdhcp: Recover sooner from DHCP packets lost after link-up
Date: Sun, 20 Dec 2026 02:33:12 +0000
Message-ID: <20261220023315.8149-1-email@samnazarko.co.uk>
X-Mailer: git-send-email 2.34.1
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
x-ovh-tracer-id: 4504725530347950060
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: dmFkZTGYtsubTCHVC8JXfD46H+f88KnEE1alv8u2iY2ZJGcKXo34yNDGfRsDXYqFJmUbWFXwZu/WxP0I9bASsKko53FvYZoD7bdgmAofI8QexoyNKq/PlYhB0DjMrp+u4okxzAgWhZxcDVgkp6otpxaDY4l3vzpbh3otfxe4AOsW7j/TVhdmIc40hotTrKhyRGpcAb0f3ubRONEL2VeScYEsQHbgXJJtXgc6JqW1Y4uM+oM+Q4G0lfIf5dWpH/9XP56WEh7KhHSO669mbnwloRB7k76mPC8zQY6/V0VNIy5el/l9EKch7Pd00LOiQLUVBFor8Z7Og0WFldyRKPQ7bNl8zzTXaTiSQW2bx/tUcnZWbWw3YFvTCAYpZC3IeCOkiLUOU+JuMPLMgRjFvSvvpSC1/9S3Okjoiwmlyfoym0xP9qtWNBEIVIXfNnQzYV/FOGkuPed+rh1rZXlBIwxcYQwqCEOlNI+SRwDkhmd/OkrkNmtuzZxCNxJK9qHMdVA5N4m2mn6+01iN8GYm6ATqlrygTplffTl+u3XQ2Jx76Byt18U4JWjqUuEqjkBI64RiJEnp3lQhN3/z7tdvPi1pd0GGf/ix1JyDYDQwgioKZi+5y30sde8zx9Zu1Kz49ZneEZ9jKNJn3YQu+tg9o2ZKuRJIZBYpfYUs9vc3Ba94jscv+sAk9w

Some networks pass no traffic for a few seconds after a link comes up.
Behind a UniFi Flex Mini 2.5G switch, a capture on a set-top box with
an stmmac Ethernet controller and an RTL8211F PHY showed nothing
passing in either direction for 4 to 6 seconds after every link-up,
although the PHY reported the link up and both receivers ready
throughout. Behind another switch, the same box received traffic 0.3
seconds after link-up.

The DHCPv4 client sends its first packet as soon as the link is up and
waits 5 seconds before sending another. It gives up a remembered
address after a single unanswered init-reboot request, and a lost
DISCOVER costs it another 5 seconds. Behind that switch, the box had
its address 5.2 to 5.4 seconds after link-up, and 10.4 seconds when
the first DISCOVER was lost as well (once in 5 connections).

This series makes the client retransmit sooner without changing its
worst-case timings:

1. retransmit the init-reboot request after 1 and 3 seconds (RFC 2131,
   section 4.4.2), still falling back to discovery after 5 seconds;
2. randomize the retransmission delays (RFC 2131, section 4.1);
3. retransmit the first DISCOVER after 1 second, with one more
   retransmission so that the client still gives up after about 30
   seconds when there is no server.

Behind that switch, the silence outlasted the init-reboot
retransmissions, and the box had its address 5.4 to 5.7 seconds after
link-up in 4 of 6 connections. In the other 2 the first DISCOVER was
lost as well, and its retransmission a second later gave the box its
address after 6.4 seconds instead of 10.4. Behind the other switch
nothing was lost and the series sent nothing extra: the first
init-reboot request was acknowledged within 0.4 seconds at every boot
and link-up.

Measured with tools/dhcp-test against dnsmasq over a veth pair (with a
local change to dhcp-test to pass a remembered address), three runs of
the series:

                                         master     series
  remembered address, first packet lost  5.04 s     0.87-0.90 s
  remembered address, silent server      5.04 s     5.05-5.19 s
  remembered address, server answers     0.03 s     0.02-0.04 s
  no address, first DISCOVER lost        5.09 s     0.89-0.91 s
  no server, until "no lease"            30.3 s     33.1 s (31 s on average=
)

The third patch is the one that helped behind that switch, but it is
separate because its 1-second delay is shorter than the RFC's example
of 4 seconds for a 10 Mbit/s Ethernet; the first two stand without it.

Sam G Nazarko (3):
  gdhcp: Retransmit the INIT-REBOOT request
  gdhcp: Randomize the DHCPv4 retransmission delays
  gdhcp: Retransmit the first DISCOVER after one second

 gdhcp/client.c | 79 +++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 68 insertions(+), 11 deletions(-)


base-commit: 9e46e4a021cd8566b942d1a72b41b14a0a58f506
--=20
2.34.1

