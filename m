Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796222496;
	b=keewY85AJvO4lMfLC8S7Xtgu+yuCO6M6eJBuLDsuaaqEeRj8HORzoTu0J8IcINirmq3B
	 2qaMjls+Hs1HUg4uMQNoXZxKPdKIQ8b32wdbUHHNs9NzfPvdGuDizZMjR0LnBUW0ucJ9O
	 V5vYH9RKz2MMLWn1ukfuU9387CU2Xk2SqI4AkIaB1mZIPWul+jihUZ5JsdGFWPsciqmOS
	 KlozL/3wl138Gia7e7eDAVE52hd9UdkVDTUdQqhZtW3GMSmxXFEoBNo42HbgAubRZJTL1
	 vNBDDxCPbruOMYVzdbKlrzHLeHUDbnbejjMdIofDl35FH0vuJ587raePOkdMNFR8TFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222496;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=zTeRfafcJEsoWefeXVbKGS3Sk5X5sCvdadeXaPimNm4=;
	b=Uk94QRTXU6ScBCU6TV19w1fWl+jwUhqFKxHAzpek43XtKdNlp9g/vujrAgDa6OEW1cHA
	 Gh49fVYYg4CFe/Ccpdh4FRPUVVQ+Lc81fzmZK4cyY99UuyOYpYlZnRA/6JHIXPqZiolDt
	 x3+fxjpHxop99KWcZhBpL511+2LHbC6dW1YYiQ+a9rZp7AHhapEosquPAmBgk7kh1oKD3
	 El5hMZzg4i1wFsyGD0nE4hI0Qjc05i5DbPjIePojfNIi/qJN9jUIPoNSpDM0T7u7UPQW/
	 2Ej82lJYxJtedrDy2KwVZyymCK2388aFNFRfr4yGRXFMuOuS/fmkRvvqMHYD6QO8vJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=GnOknZKq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.22
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazolkn19010022.outbound.protection.outlook.com [52.103.32.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF2A6606A31A
	for <connman@lists.linux.dev>; Wed,  2 Dec 2026 14:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF2A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=GnOknZKq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pjLN84a28MxcgsSybqIrwWrEOLUiH0WmM2GC+i3urshpIAR4hyfJ/3xEUOkaV+7WZ2jbjs8MQBexjpexedyn9gHQs2LqdKooojjPNis1DbisnQBH+8VRd5XHHELT7LEfVHH5HXT9L68wn9/yfpycMJvJCCmTgmM3H6ohKHgobAwenY7ZJzCzg9FrPHvh3VFOPKf5tp/uHg618MtDbvCQsC4JbxBwjmvosfsf+/2cBZvCUqTd5Khoe8j6Sy5e4lSnV1m0507qKxaEkzroFlRa8GlVsvKuJCQYUoca7AJ/2+pPgIdgRwwE0nWHjiCeGAiRa9YoYzTPBOFJtzzJgcP9QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zTeRfafcJEsoWefeXVbKGS3Sk5X5sCvdadeXaPimNm4=;
 b=M4JN5aV8Djc1mpvOOf7RHD7DEbXlXfzWH3TN7Ojhmef9LVBPbBu2De0wCk90S+sm0l98gGnYxQ6/n7mroYEioYq2Pp1nAXYltzrBzFfYatnWrKrT1lsw/uueLwPnexywK/vYtjXPsaUSwr8IcgRM8TcDpL62Lb9ltMh50oRHX1yR0LxAwX3cn2MCNo8vnm3/S43YFSrapL+O6JlaisOPVRdTM3Klcq25lbF5MPu9igcaUq/u+A75MLeSUAFaCAEqS8MDMhPPqEZZpizZr0lhyOeBGAnFmfjSHuRMDRtU70iTtTd2qn50nTCkr8cmOQF8+Z4jJulOYWTKDbzeFsne/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zTeRfafcJEsoWefeXVbKGS3Sk5X5sCvdadeXaPimNm4=;
 b=GnOknZKqDyIlM9Gau//7LtV6owOjsplQeaWwVNveOSWKHW9xnjz6IQF8E+zwwfePvPiCiX1pWwRtjfwyp1nu9s0JiIhUBAyt0dniU8VyNP74hVXIc9xkRo0ntubJGbox3u0QvE5xwJeVqrrmQiJGEirMVNT1ZSeizsVjRyOih4hkZbE0a0yT8mqbROqfMZnlgxAbg/QkXv5PhTSorIHwMBvHHSjC5sPXJrjXOM9369jvy/qYEjwSKp1/0zGrnHzPcX9xOpPrqnRkogDZEkkEKJ3roE5c4tA9RQv8ns5XprgcISnTfDz0J8VlUYh2h4VRXUgb2d6tYXqmZv8YmFG+fA==
Received: from AM9PR02MB6721.eurprd02.prod.outlook.com (2603:10a6:20b:2c5::18)
 by WA4PR02MB948095.eurprd02.prod.outlook.com (2603:10a6:1d0:31::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 14:41:33 +0000
Received: from AM9PR02MB6721.eurprd02.prod.outlook.com
 ([fe80::7fc5:9a7e:92b9:bd7a]) by AM9PR02MB6721.eurprd02.prod.outlook.com
 ([fe80::7fc5:9a7e:92b9:bd7a%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 14:41:33 +0000
Message-ID:
 <AM9PR02MB67216089C148B1CA5B6A5A70944C2@AM9PR02MB6721.eurprd02.prod.outlook.com>
Date: Wed, 2 Dec 2026 15:41:32 +0100
User-Agent: Mozilla Thunderbird
Content-Language: fr
To: connman@lists.linux.dev
From: Sebastian LUCAS <gomme600@hotmail.com>
Subject: [RFC PATCH] wifi: retry saved services after transient connect-failed
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PR1P264CA0045.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:2cb::9) To AM9PR02MB6721.eurprd02.prod.outlook.com
 (2603:10a6:20b:2c5::18)
X-Microsoft-Original-Message-ID:
 <ee5286cc-cb6f-4658-923c-e41289f5f676@hotmail.com>
X-Mailing-List: connman@lists.linux.dev
List-Id: <connman.lists.linux.dev>
List-Post: <mailto:connman@lists.linux.dev>
List-Help: <mailto:connman+help@lists.linux.dev>
List-Subscribe: <mailto:connman+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:connman+unsubscribe@lists.linux.dev>
List-Owner: <mailto:connman+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM9PR02MB6721:EE_|WA4PR02MB948095:EE_
X-MS-Office365-Filtering-Correlation-Id: c920cd62-bf0a-4189-de4b-08df50825c2d
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24021099003|41001999006|6090799003|39105399006|4140399003|25010399006|24071999003|37011999003|20031999006|23021999003|19110799012|25031999004|8060799015|5072599009|15080799012|5062599005|10035399007|40105399003|1602099012|440099028|3412199025|4302099013;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?ckNEUXppTU4zdHdQajNNZFk1bVZpOEl0SFowVFNsT2hoZ3BDUXJGbGxtVWhh?=
 =?utf-8?B?dGFGbkFjdFdlSVdHWENQVUpKaVRTWEUxVENDZExtNjZVSGM5U0tFNmhjWnFl?=
 =?utf-8?B?WmJ1TlVxWG9PNW5OM2hZV0pVTEd2MzBYdk1jZ1FzeUpBM2wrV0dKTUxGYVN0?=
 =?utf-8?B?TTQwSDhzY2FvVmJyNW5mSk1LZWpHSC9DVVhFblVhVGl6QWdJNTlpd01IaDFz?=
 =?utf-8?B?RllaOTZMR2paVTdITUh1SW13d2dTTjdZTUl0VzlBV2p1aU5BTm13eDRGZ00y?=
 =?utf-8?B?NFFvN1dwcHRwSjNXZVRJRUNmTVRxY2pZdUExSlFNR05HdlhvR3BCOGRuVmRI?=
 =?utf-8?B?bjlHL0JNbW8vTHlWa1h1UmxpYU9XaWlGSEp6dHR4M01UQzFjblVINm5wd0xE?=
 =?utf-8?B?NjAwTjZ0b2M5VXRYN2dXUG5aZGhBTDczeVFUSllTNkwreWU1S2UxeTgzNXM1?=
 =?utf-8?B?QmJ5VDIxRU9teHRTRTFTL21DSFNGbEkrMUJxNms0YmxDenA0dzZnMDVwUCtF?=
 =?utf-8?B?em9sS1BFUTJselJPQnZOSUtZQ1h6aFdPVW5BV0ExZTlBdmtCOVdpNnE2YU1N?=
 =?utf-8?B?Zk93eklMdWIwTWZwdWZJa1JIYU9tT1J6N1dTZnJ4RDdQWjczRllBTEJaL3VM?=
 =?utf-8?B?Ny9LYkNRRUtQWkxGTm1tQUNhSmJVeDJ4TFBPRWxLbFdUWEUwUnhPUU9vMVBK?=
 =?utf-8?B?TXBnYXN2d2QyZ1dMRzVSMys1aHQwV2t5dXhnSVFWcXlGTS90VHVaRzVHNERk?=
 =?utf-8?B?cGdUYnVLYk95TGMxNVI4cFpNZlUwOGxKSnJ1eTlETEIvOFJ1OExBNHJTTzVi?=
 =?utf-8?B?dTVGTy9VN1EwTTlxN3lIeUxoY3RyRUVFSnVkQUN5YmpaaExSeUlWTE1kV3M0?=
 =?utf-8?B?UVJhOUpySElnZW1ielB1c1JsWFppWDZQb2ZHQ1JIdjRCckJIK2F1ZExwWm9i?=
 =?utf-8?B?eElyNldxYTBhVFVmYlFaWUR5K1lqK2J6QTZINllzckFjY0lldVpnNjErcGYw?=
 =?utf-8?B?eVNaQmIzbDd2a0Z5bkxUZDZmOTNZVFhSU0VFZmdzOWQ5Zm9QRWYzdE9RbTJ2?=
 =?utf-8?B?aEUyLzRCVU0wTUdLMWtMU2RhVFphdnhCZUN6ckN6bW5EVkZRMUQ0TEl5SUty?=
 =?utf-8?B?dE1qU1ZYMmZZb0ljbkVwUS9YdnZjalZOenFkU09vdGU5REJUTXJrN3ZldEhH?=
 =?utf-8?B?NHltOU9FSzZUZ3VsUmhGMXc5U25uZjVZOUhmNEJwR2xuZ1lrT0czQVhnd3pR?=
 =?utf-8?B?bTAyTjRxSmJnUFNGZkNTK0J1TXROR3Y5MFNjTjRtUmpPOC9UNzByR1BZbnZr?=
 =?utf-8?B?RjlBMTFoMjU3OFF5VHVBdHErRWlrOTRkcTRzWkFqOERwbzZDSGp5eHJuQWJX?=
 =?utf-8?B?NUhVTk44VUpRWk1MZVE1NXY4QTZMNVVEWWVjaSs3YU9MZENqblNpem50YzlB?=
 =?utf-8?B?Q1IzVkk0Z21TbHk2OWZvTkw4RE5wYXdYcUx1Tk5XblBaZFZlWlVUZGhqcS9i?=
 =?utf-8?B?b2RzYStUcjlzZHJiSmJBWlBUSUF2L2RwOU9ZYlFvS2dkS0NvdTlldkN4bTdP?=
 =?utf-8?Q?wWgh41mvMzb+F+vhDlZLXW7G3t5XI1dgsf+49uUQ/gXc/s?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NWxwMTFFRVoxV1ZkQmNoaFFaNVpBUEpkRlFUeklzaEZ1eHI4UU54Z250blJC?=
 =?utf-8?B?RGhWWloxTmpyQm9raTY0MXZPYWsxQlVVV3pqSkpGTUJlbytqQndrZXdxdTRH?=
 =?utf-8?B?MXUvUy80d3QycnI1Q3BDU0JOeWJLSHNEVXp2WTZ1S3ZDWFBIYUVUMTY3bDJZ?=
 =?utf-8?B?c1IyQWdLekxNaEo3ZHB4c09XNjQ0YjgrTHQrK3RKVEczMXM1NlRjQVNyME0y?=
 =?utf-8?B?V3hpZmgrRFRoR2ROcDNzUEp3NGxTLyt1YnBVbU11Mk9HL2hDbmhTWjRBN1JP?=
 =?utf-8?B?VGJGbmxiRlhoY254bXM3NUQzQk9sdWFwL3ZWZVdlSEJBME82T3Y1czRONE95?=
 =?utf-8?B?YXlQTHNmdVY1anBHOG1rNTdDSjZuWGxJSTlQaWhTVDNIa3NSR3I4bjRjMUZO?=
 =?utf-8?B?NVVvNXh3QklaamoxWjVuMHBmcTJRUnNhWmpOclVZNk5sakxyTVpHd1BTSEhu?=
 =?utf-8?B?M0tqdk9OcmRZaE5sb0dFR2JZR1cxbjVHcGxxRlRCbUYvNDVuNkNsL1VEYzVO?=
 =?utf-8?B?ZlBNbng0MW5HYTB6Y21VZVVRZzJ4Wm5kTllZd0FoaEVqbEJIaXZIZWhlUUdM?=
 =?utf-8?B?K1QweGx0YUF5UHJJWHFmamNKcWxobVF3dzJ1SEhESDRxZTRDKzRyL0NIV0tj?=
 =?utf-8?B?dDRpekRtcncwUTZmampHVjFndUhTZEVHbHFQa01nanIzaDhxdEZ0aXdjUS9z?=
 =?utf-8?B?RmUzczVqdGtnTmpzVHhvU1BObm1mS3RaUXFmUzg1SGcxWXdjLzBQWlBxTjVJ?=
 =?utf-8?B?bUR5NUJiS2VTUTF5aFFheUN6UGswSnZIY2ZQVE5rdEZtVkM4MDVmNDlXRFM4?=
 =?utf-8?B?MndaSEJDS2JEZ01wSVpPNEJscHpXUHRnYzNhT3lIbUdKQVArUExUSXZiWlNm?=
 =?utf-8?B?d3FHRWtBenBnOHZMU1NrU0xpZXFWZUVxdzNEOVVtNS81ZkwwWlJ3aFZOMTFP?=
 =?utf-8?B?NHVVMWRSS0NNTG54ZDB2VEh0bGtUc3dleDFwem9xcHByenBGRUc2bzZGUjF0?=
 =?utf-8?B?RTRsMTVZcE9ZUnpIZHRoLzZuVCt3SlF1aVpPekQ0VmVoUk94TkFWSFJqRFFU?=
 =?utf-8?B?ZW5UL0V4bE1wdkw2U0JHTnFqVlhDNmNhR2RBcktKWHFwcGJ1d05VSU1HbXZT?=
 =?utf-8?B?QVNaTGpnQzl1ekt2VmRFMXBRdHlXbHFKdXcyUVc3VitJQ2FDbElEUy9UM3JF?=
 =?utf-8?B?aDh2WVBGRkhoeDNoZWJYaDJGSUthajU4QW50YkZjcFh2Ym5vckZMeXNycEl2?=
 =?utf-8?B?V0JtaWFxTGpUMExiMXZsRGdXcWtIQ1l4RkhmVjNkRnduamkzZVdMMWZEY28w?=
 =?utf-8?B?aUh4ZkFNU1pSYmxROWlmcjJzUDJKclBCbUlGRzcrTVgxM1ovSzFkcU5yZ1Iy?=
 =?utf-8?B?TGhYeGNJREg3bjl5NXEvdUpBcjAzTm5GL2lsVmpadXFSVjZpeW9iTnRxV1pF?=
 =?utf-8?B?T293d0JieWVQc09oRjkwV3RhUzlxUyszY2Q4dy9paElPcXZ5WURLMEhrZDc1?=
 =?utf-8?B?NUhHc0VQWkxYYnFBWlpnUUpROG12YVhSSUxzT1ZDaWRUYjJ0R0twM2o2MEg0?=
 =?utf-8?B?NHNzcEx0UVZhb1Y2eTlCaEJ0Tk12b3EyOHVwQ2dmazZ1Z1MzYWlUMlJpRkJ1?=
 =?utf-8?B?SVFzUkJjSWJubldJUUtpazJxQlVhSW9xL2llR2pHU0F3cXlnaUI1QkQvVkdu?=
 =?utf-8?B?SHNVQ2RXUnp3STczODNGNVM1OHlua3U4QTljL1k3M0poUFRBeFlkMWxFZEtF?=
 =?utf-8?B?ZjRzMHhRZDJPZ3h5aWpkeHphSTU3TWxnMk5oaFlqTzkxSlNPVldvT24ycEFa?=
 =?utf-8?B?eEh0MDk4UHBPa1huUjBNY2JOdEo3Z1dnZWVWZ05kTzlOWExGMGh1NzlnYjJU?=
 =?utf-8?Q?NBz4aER+kZetV?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-9f624.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: c920cd62-bf0a-4189-de4b-08df50825c2d
X-MS-Exchange-CrossTenant-AuthSource: AM9PR02MB6721.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:41:33.4654
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR02MB948095

If a reconnect starts while an AP is still coming up, it can end in
connect-failed. After that, the autoconnect filter skips the service
even when a later scan finds the network again.

Make a saved wifi service eligible for one normal autoconnect pass
when a successful scan sees it again and autoconnect is enabled. Use
an exponential backoff (5 to 60s) and reset it on success. Existing
candidate ordering and restrictions for explicit disconnects and other
errors stay the same.

Signed-off-by: Sebastian <gomme600@hotmail.com>
---
Hi,

Would ConnMan be open to retrying a saved wifi service after a
transient connect-failed once a later scan sees the network again?

We hit this on a Yocto device running ConnMan 1.43, wpa_supplicant 2.10
and mwifiex. Connected to a WPA2-PSK hotspot (Favorite=true,
AutoConnect=true), cycling the hotspot caused an autoconnect attempt to
time out during auth before association/4-way handshake. ConnMan went
to State=failure with Error=connect-failed and stayed stuck there even
after the hotspot came back, until we manually triggered a connect.

Looking at master, autoconnect still skips services in failure. This
seems related to the older "Fix autoconnect after rejection" thread [1]
and the recent "Forgive transient errors" series [2], except here we
need to recover after the connection attempt has already finished.

Is this policy and layering acceptable upstream? Mainly wondering if
connect-failed is too broad given the earlier concern about stale
credentials. If needed, we could limit it to personal networks
(PSK/SAE) or look for a more specific timeout signal instead.

Note: the diff below is against 1.43 (where we ran our hotspot cycling
tests). If the approach looks good, I'll rebase onto master and send a
proper patch.

[1] https://www.mail-archive.com/connman@lists.01.org/msg01425.html
[2] 
https://lore.kernel.org/connman/20260415101501.1048919-2-johannes@dividat.com/T/

Thanks,
Sebastian

diff --git a/include/device.h b/include/device.h
--- a/include/device.h
+++ b/include/device.h
@@ -96,6 +96,7 @@
  bool connman_device_get_scanning(struct connman_device *device,
                  enum connman_service_type type);
  void connman_device_reset_scanning(struct connman_device *device);
+void connman_device_wifi_scan_completed(struct connman_device *device);

  int connman_device_set_string(struct connman_device *device,
                      const char *key, const char *value);
diff --git a/plugins/wifi.c b/plugins/wifi.c
--- a/plugins/wifi.c
+++ b/plugins/wifi.c
@@ -1313,6 +1313,9 @@
      scanning = connman_device_get_scanning(device, 
CONNMAN_SERVICE_TYPE_WIFI);

      if (scanning) {
+        if (result == 0)
+            connman_device_wifi_scan_completed(device);
+
          connman_device_set_scanning(device,
                  CONNMAN_SERVICE_TYPE_WIFI, false);
      }
diff --git a/src/connman.h b/src/connman.h
--- a/src/connman.h
+++ b/src/connman.h
@@ -787,6 +787,7 @@
  int __connman_service_disconnect(struct connman_service *service);
  void __connman_service_set_active_session(bool enable, GSList *list);
  void __connman_service_auto_connect(enum 
connman_service_connect_reason reason);
+void __connman_service_wifi_scan_completed(struct connman_device *device);
  bool __connman_service_remove(struct connman_service *service);
  void __connman_service_set_hidden_data(struct connman_service *service,
                  gpointer user_data);
diff --git a/src/device.c b/src/device.c
--- a/src/device.c
+++ b/src/device.c
@@ -764,6 +764,11 @@
                  mark_network_available, NULL);
  }

+void connman_device_wifi_scan_completed(struct connman_device *device)
+{
+    __connman_service_wifi_scan_completed(device);
+}
+
  /**
  - connman_device_set_scanning:
  - @device: device structure
diff --git a/src/service.c b/src/service.c
--- a/src/service.c
+++ b/src/service.c
@@ -40,6 +40,8 @@
  #include "connman.h"

  #define CONNECT_TIMEOUT        120
+#define WIFI_RETRY_INITIAL_DELAY    5
+#define WIFI_RETRY_MAX_DELAY    60

  #define VPN_AUTOCONNECT_TIMEOUT_DEFAULT 1
  #define VPN_AUTOCONNECT_TIMEOUT_STEP 30
@@ -156,6 +158,9 @@
      bool hidden;
      bool ignore;
      bool autoconnect;
+    bool wifi_retry_scan;
+    unsigned int wifi_retry_delay;
+    gint64 wifi_retry_after;
      struct timeval modified;
      unsigned int order;
      char *name;
@@ -6623,25 +6628,49 @@
      return true;
  }

-static bool is_ignore(struct connman_service *service)
-{
-    if (!service->autoconnect)
-        return true;
+static bool can_autoconnect(struct connman_service *service)
+{
+    if (!service->autoconnect || service->ignore)
+        return false;

      if (service->roaming &&
          !connman_setting_get_bool("AutoConnectRoamingServices"))
-        return true;
-
-    if (service->ignore)
-        return true;
-
-    if (service->state == CONNMAN_SERVICE_STATE_FAILURE)
-        return true;
-
-    if (!is_ipconfig_usable(service))
-        return true;
-
-    return false;
+        return false;
+
+    return is_ipconfig_usable(service);
+}
+
+static bool is_ignore(struct connman_service *service)
+{
+    return service->state == CONNMAN_SERVICE_STATE_FAILURE ||
+        !can_autoconnect(service);
+}
+
+static bool wifi_failure_can_retry(struct connman_service *service)
+{
+    return service->type == CONNMAN_SERVICE_TYPE_WIFI &&
+        service->state == CONNMAN_SERVICE_STATE_FAILURE &&
+        service->error == CONNMAN_SERVICE_ERROR_CONNECT_FAILED &&
+        service->network &&
+        connman_network_get_available(service->network);
+}
+
+void __connman_service_wifi_scan_completed(struct connman_device *device)
+{
+    gint64 now = g_get_monotonic_time();
+    GList *link;
+
+    for (link = service_list; link; link = link->next) {
+        struct connman_service *service = link->data;
+
+        if (!wifi_failure_can_retry(service) || !service->favorite ||
+                !can_autoconnect(service))
+            continue;
+
+        if (connman_network_get_device(service->network) == device &&
+                now >= service->wifi_retry_after)
+            service->wifi_retry_scan = true;
+    }
  }

  static void disconnect_on_last_session(enum connman_service_type type)
@@ -6824,6 +6853,8 @@
      ignore[CONNMAN_SERVICE_TYPE_VPN] = true;

      for (list = services; list; list = list->next) {
+        bool retry_wifi;
+
          service = list->data;

          if (ignore[service->type]) {
@@ -6865,8 +6896,10 @@
              return autoconnecting;
          }

-        if (is_ignore(service) || service->state !=
-                CONNMAN_SERVICE_STATE_IDLE)
+        retry_wifi = service->wifi_retry_scan &&
+                wifi_failure_can_retry(service);
+        if (!can_autoconnect(service) || (!retry_wifi &&
+                service->state != CONNMAN_SERVICE_STATE_IDLE))
              continue;

          if (autoconnect_already_connecting(service, autoconnecting)) {
@@ -6878,6 +6911,15 @@
          DBG("service %p %s %s", service, service->name,
              (preferred) ? "preferred" : reason2string(reason));

+        if (retry_wifi) {
+            service->wifi_retry_scan = false;
+            service->wifi_retry_delay = CLAMP(
+                service->wifi_retry_delay * 2,
+                WIFI_RETRY_INITIAL_DELAY, WIFI_RETRY_MAX_DELAY);
+            service->wifi_retry_after = g_get_monotonic_time() +
+                (gint64)service->wifi_retry_delay * G_USEC_PER_SEC;
+        }
+
          if (__connman_service_connect(service, reason) == 0)
              service_indicate_state(service);

@@ -6894,7 +6936,7 @@
  {
      enum connman_service_connect_reason reason = GPOINTER_TO_UINT(data);
      bool autoconnecting = false;
-    GList *preferred_tech;
+    GList *preferred_tech, *link;

      autoconnect_id = 0;

@@ -6909,6 +6951,13 @@

      if (!autoconnecting || active_count)
          auto_connect_service(service_list, reason, false);
+
+    /* A scan result authorizes a retry in this autoconnect pass only. */
+    for (link = service_list; link; link = link->next) {
+        struct connman_service *service = link->data;
+
+        service->wifi_retry_scan = false;
+    }

      return FALSE;
  }
@@ -9093,6 +9142,9 @@

      case CONNMAN_SERVICE_STATE_READY:
          clear_error(service);
+        service->wifi_retry_scan = false;
+        service->wifi_retry_delay = 0;
+        service->wifi_retry_after = 0;

          if (service->new_service &&
                  __connman_stats_service_register(service) == 0) {

