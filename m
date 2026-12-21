Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849545;
	b=WZE9lVP8yBCC5bJwlbSnBfp3RY7aAjBJvQmwN6pjUL0A37yLrWDnfTCUSoyE88K31Q12
	 PbWHuiWw615dGAmxMnE1Mr2E3RZhaeJFmua2wUNRuIPVmecYN0ibmYuIUlmpmC2V+JVxH
	 FWnwHmkdr0p7NBiEsE5OVTwkBdw34eyktQjZvZhhGppaYktBHZnEjY3HlyLgvLp2UbKSE
	 Dz1MxAImQZ0MUPlXiv7I/uryTsmwdN/XyHpEhb5gf4Rw6nBO1FJPkHRVYj/7nWHm2IyFu
	 evExGyb11FrPWNF/mbco7gHzsn3tRoFcxAyuMWb0VcyqbNVqY0vl9yBaulfBg3NAiZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849545;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=BhWPiMUPH1DW0yGNab1ZIRIkUNdidc4hpB9yeEX6wBI=;
	b=3XpTJQiAN96xeNyVNAj8S62VxHl3z9o8m1l19l4MnNJ3c1CWDnOy49L0nJyIbL4DqXh4
	 ZFRMJHDkHga79OLpyFW4iMupdugR85mjIAua4uQ/aUKRNyomykcwkNL1aDoAv1kUoMrZs
	 9hh1jS93RKQYQyqOpYonofltaUnvKzkeupprvRqx3uSQ0UzIvnu7azrgOLJWYXlUmKNGt
	 rNsr5c6PtB8GaS8xe2rUyDUHF93EhIpSZ6Ys/FukfQixtVnBnPKBE5v1g/hcCpHE3Ohp2
	 M1smxTxfe0anywDXxxB1pNFF/Vwk/2OEcp6kh9EVCb1WRKd3CkHsk0wBHochgkKz7fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=luBEeCCF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71AE7606A332
	for <connman@lists.linux.dev>; Mon, 21 Dec 2026 10:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=luBEeCCF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C80221F000D9;
	Mon, 21 Dec 2026 10:39:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797849545;
	bh=BhWPiMUPH1DW0yGNab1ZIRIkUNdidc4hpB9yeEX6wBI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=luBEeCCFhgFtYyw3KlNb8DfixozbxhQmki7xd2ItVrbXy995UPGibt31idF9ZDy14
	 6BqU2xs0v0aEAmaUeQYH5DJ5eP/siCSrUGJ3PU7gJvybeNXI0HOzU2z7gsvLiTvJxf
	 NjW1Q6aV8GqX3+EUPu/5sn3D2fA1fLhLlJhzZyUg=
Date: Mon, 21 Dec 2026 11:39:41 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: "Ashishkumar Parmar -X (asparmar - E INFOCHIPS PRIVATE LIMITED at Cisco)" <asparmar@cisco.com>
Cc: "andimiu@pm.me" <andimiu@pm.me>,
	"connman@lists.linux.dev" <connman@lists.linux.dev>,
	"Deepak Rathore -X (deeratho - E INFOCHIPS PRIVATE LIMITED at Cisco)" <deeratho@cisco.com>,
	"Viral Chavda (vchavda)" <vchavda@cisco.com>
Subject: Re: [PATCH] gdhcp: bound DHCPv6 domain-list parsing
Message-ID: <2026122124-delighted-whole-1dea@gregkh>
References: <179274561161.81299.4579745057858200074@pm.me>
 <20261204064742.3198380-1-asparmar@cisco.com>
 <2026120410-cyclic-september-e6cb@gregkh>
 <PH0PR11MB5902885B1750C18D9BA60C30CF592@PH0PR11MB5902.namprd11.prod.outlook.com>
X-Mailing-List: connman@lists.linux.dev
List-Id: <connman.lists.linux.dev>
List-Post: <mailto:connman@lists.linux.dev>
List-Help: <mailto:connman+help@lists.linux.dev>
List-Subscribe: <mailto:connman+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:connman+unsubscribe@lists.linux.dev>
List-Owner: <mailto:connman+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <PH0PR11MB5902885B1750C18D9BA60C30CF592@PH0PR11MB5902.namprd11.prod.outlook.com>

On Mon, Dec 21, 2026 at 10:06:09AM +0000, Ashishkumar Parmar -X (asparmar - E INFOCHIPS PRIVATE LIMITED at Cisco) wrote:
> Hi Greg,
> Thanks for the clarification. I’m not requesting a CVE assignment from the kernel.org CVE team.

But that is who you emailed this request to.  Please be more careful.

