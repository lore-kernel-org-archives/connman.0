Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796644267;
	b=wxS19AxCrmseOzPilaQcdWiGtPoSCOPa8AtVr8lmYc+Bnjy98Ygzl6HoHVCJU/AS+tC5
	 a/BkbEHI/sbBDgw4i1YX204tbWOE7XlBM7N44petQwpY6m+UPclUbrklSAlfz93jwqwjC
	 DmGl8ylzBtnEois7j3Jk25Fxfh67nEKF1+q30G+n02GAvp4LIuH0dTtqGs/ufko7V0pBI
	 nGG4ITElShJNXrvavRHl3Njvp9nRC614qYN1gJWPzU7uTWND0JSP6thCr3DaON38m3Loh
	 xEFIPw7P3jpyy9ujHghvaZglAvGm323SeaKqSbQNeeTsiL9evhrSnKvrTI2jkrTO57A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644267;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Content-Language:From:To:Cc:Subject:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=J9BOEbd0Xu/QjeWV6UYfSWN1YPIV8jeGEZxwHjl+QMc=;
	b=3ycEXqqYIVFCLV9tS1mKH2AIS4ul49DucG/BvNXcuxsFC5zuqlW18ExQttVjDdJU4JfQ
	 hkFEonzfkj09hNfdZXugV2kdtxjgOWR7yF3cFCui8IsWm8hjM63iUlAM0FVQA8xValctr
	 +Th0xN5CLm761x3Szg+AxT3+UNJgifPMubbfqLz8wWXNA636h3bdECvTCamLV2L5dZChh
	 rZm4UMUP4gjBu2LSkYOv6WJfDCBfW4szuj+mYQFxpe3Ynkfnrf0UpepOgEFZxg3eX02Fz
	 X1dyDVjULOjdviTjlUh4g55nY8qQrA+QHyTBBmuPu6E9mHbTk6SnYFfPL57U1FwawLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=BtiDFLnz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.4
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazolkn19010004.outbound.protection.outlook.com [52.103.32.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE5C606A332
	for <connman@lists.linux.dev>; Mon,  7 Dec 2026 11:51:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CE5C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=BtiDFLnz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EEtMMCPTxtgPNArUMGmf9SGCRbsXsgQz9Nyltx/4jvr1OaLtr4Rw9QjypwhCBJk4D3GKM6ETVHi36hpfVR0OKqvbW/ZtpTG5o/XIVdNQLz61XfUP4Tt1IwcSqhOs91JwPI1jkOvz/4hjWy5DrvlQuAdpD5kEBRmtyOCjAQLzyU+lVQDhy0Gu25aNhz35m2OgCcQMsX8QD9izdyWhjPFj41+FhNY2BliDbv1WKpJRueBQTqchxTxxT6jS2prjTSs56FICDeGKPgyT/qP66zhNKdcKl5Vkzvcf2R91bkk2pbpsm5R9CnqBJkVcOresRS+KOAFlvzjQJPCJwJULpgiFFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J9BOEbd0Xu/QjeWV6UYfSWN1YPIV8jeGEZxwHjl+QMc=;
 b=Q3sjMkQZCR/kC1XgrSOJPs44CCD7h/0nGcaEbO18FfHV4W+iJCIPP3z57QpHVri3CWbKz0gF7L9pe9oD7XU3efB7LKRiMMfKC0iQYflpEuk1BFX4sXWKIR5CRmblQMgKb14N98JScwUQpJY+AoDSQUXLIZ9inCRCtSf1oDJw03c466En8Z4aUP+o7OVBf8uyK+cszIR/rBv60Kco7ml/2uyg0a/rAmXMZeHIoZl6FUqJQe6/VBIat0ukYspiiJiSnRF/nmaQ6fO6BYOys4oRu2qv41ytKPAcH9jBJBOXTrTBuFVNplKP+P7cRByt/UWcnZakvPr5yyhKpjrjdSREuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J9BOEbd0Xu/QjeWV6UYfSWN1YPIV8jeGEZxwHjl+QMc=;
 b=BtiDFLnzC6d4a2058sgiKYiM5nkyxyG3xLMSJzOpjFv0i/O4bXQ697V30S+rjKmkIJFI9q1U7pmA5RPygYhzv4hxL7DwpzFSQc5atTSfgWDH7zWK+L4r2KfWC9043gTuTsKI/je+hQz/qJYO/5DEYDVFYO/axVibdE+JX69SBL5k8SuUV2SNd/xu8n8ZB1RqGpHaQB5mTFpmkzy+oIDyaWJ3QU/xXa/G5ePXLYDkh0hGKgcpxTLL5LHUGzT3HdJCiZR7XUIxZ0CbUp/GSa53ldvXm5FIFZxVZy/x7fLRJ9Xy7sCOoNAwa8MWV9N7au6Fo77uAH3biQX5B43KwBh7yw==
Received: from AM9PR02MB6721.eurprd02.prod.outlook.com (2603:10a6:20b:2c5::18)
 by VI0PR02MB11918.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 11:51:04 +0000
Received: from AM9PR02MB6721.eurprd02.prod.outlook.com
 ([fe80::7fc5:9a7e:92b9:bd7a]) by AM9PR02MB6721.eurprd02.prod.outlook.com
 ([fe80::7fc5:9a7e:92b9:bd7a%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 11:51:04 +0000
Message-ID:
 <AM9PR02MB67214D79F3DE1B64A16C578794572@AM9PR02MB6721.eurprd02.prod.outlook.com>
Date: Mon, 7 Dec 2026 12:51:02 +0100
User-Agent: Mozilla Thunderbird
Content-Language: fr
From: Sebastian LUCAS <gomme600@hotmail.com>
To: connman@lists.linux.dev
Cc: jacek.kapelanczyk@cnh.com, gerickson@nuovations.com
Subject: [PATCH] wispr: Do not cancel another service's online check
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PR1P264CA0088.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:345::15) To AM9PR02MB6721.eurprd02.prod.outlook.com
 (2603:10a6:20b:2c5::18)
X-Microsoft-Original-Message-ID:
 <d782cd80-68dd-4735-b3a0-e9808e994cab@hotmail.com>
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
X-MS-TrafficTypeDiagnostic: AM9PR02MB6721:EE_|VI0PR02MB11918:EE_
X-MS-PublicTrafficType: Email
client-request-id: 86b1889a-9e65-4fca-b481-b11cba1a1993
request-id: 28ff70c8-5d97-44f3-5c45-08df54585edd
X-MS-Office365-Filtering-Correlation-Id: 28ff70c8-5d97-44f3-5c45-08df54585edd
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|55001999006|24021099003|25010399006|4140399003|16041099003|41001999006|25031999004|37011999003|5072599009|19110799012|23021999003|15080799012|8060799015|5062599005|12121999013|6090799003|40105399003|53005399003|440099028|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?OURyZUVqTE5qZFBqcG54UVdORjh6L1JTYmlPVWVkM09pQzFIU29Wd0Vqekxx?=
 =?utf-8?B?TThQdzkzWnZxSDBpSkpmQm9ZOC9VdlA0Y3JaOEh5YmdNK0svdWNmaEJYbXFr?=
 =?utf-8?B?WWR4UnZpNkR6SllCUnM4NXBOOEV2dWI5UmFuSWtUYnJ0bXlFWVdiM2c3eE1j?=
 =?utf-8?B?RzhRTTVweTl4OVBrUEhFbytQRlhNU3J1SmVBVWV1WDVFYjM0SUVlVi9kd2VQ?=
 =?utf-8?B?czFySVdFRVVXOTROMHMrTFAvYzAwU2h5U1Z6WkxZS3pQeG9ZUzZIM2tNdWUr?=
 =?utf-8?B?WlVLOGp3Z2VlWXJjTnRMUno1VWQ1OFRJcG9UTjJuVzVSUk15OFZjd0RmTmpG?=
 =?utf-8?B?Wkd0Q2FtVWFyUm1WK29mb05JU3Q2eFlTZVV3OTRCTFAzS0tNMmxWazc3QjJ2?=
 =?utf-8?B?WVNNL2F3L0EwY2VrcUQxZFB2QWIxNmo5VFVVeTF1dEJsMEFlMmQ5MHl0eGRP?=
 =?utf-8?B?WS9LNFhxcG0wZi9MaXk3dHYzZHErdnBxNXZGbE5WSy83VnpZU3NrQURUSnlk?=
 =?utf-8?B?UUpncW44ckUyZjFCS3BreWVSNlAyV1F0QUJtR3JOT0RiY0FNQlk3Nkcvby9N?=
 =?utf-8?B?dlBkS04xd1N3WnVzUjcyUHlYV3Fjd091TDVEZWE3N0lIaHQrb2FQdGdGVEth?=
 =?utf-8?B?cDE1ck40UVl6UUh1aU05aWszSjc2TVpSakozM2VNNVhYNzVvVTdZWVo1SllY?=
 =?utf-8?B?WHRYbjdad1BIL3k2clZaN2lla3NTMjdFQTFqM1VIUTRwdERMdTc4R3N3bEZ3?=
 =?utf-8?B?OHZEanNoR2ROTk0ralE5UUlHSkpzMXhQeEw5KzBML1JBT0xsdU4wUkh0M2Q1?=
 =?utf-8?B?WjI5R0dkN2lmQlk4QStYbVlRVFlYV2RuRjd0Ui9Ld1BCNjYzOW54ZUxYNHF2?=
 =?utf-8?B?UEZQOHo4ZzZBUWVMTUZ6dHhXNzQxSW94dVhTRCtUOVIyT0FoelZTblJtU3FM?=
 =?utf-8?B?NWRUdCs1THpHZmxlbU04amRoTmVFbng4ODllL2JVWG91R1VVNEgzZi9NenBU?=
 =?utf-8?B?a085UzQ0dnY4dzRsT0xMS28wZlZzZldNbDRwNU0rakZZQ1JjNHg3aDdKMGNy?=
 =?utf-8?B?VDJXV1NaSTlwNG9BaGhrR0dOVURnc0tEKy9BYUQwR2NaLzFzQ1EzTnUrZ3Zs?=
 =?utf-8?B?K2hKcmltOUt5TlQyWGw4bEIyQWdzVXlKWUNlcmJ4ZmFMMzBDR3NXeng4dFZY?=
 =?utf-8?B?c1JZd3lWUTU5aXNld25pbTkxd3VLQXMrU3hSTVp6Y2xjS3B0SDFEWjZJS25w?=
 =?utf-8?B?bU0yV2RFb3dnMWt3cm04MGV4QkN5VTd6NHJvcmJqdklhOVJvSmc2M1JaaVF6?=
 =?utf-8?B?SHE4aGI1Q2xBRWM3ajczY1ZJVi9TTFB0SitWdXcyNW00dmRmMHBYb1dYUTl5?=
 =?utf-8?B?ajQwQjhLcTVwWU9HUzNrNkpjRXJGM0NNbGJQTDIrMWpzbnlFS2I1UGxNVTFs?=
 =?utf-8?B?VW8zVWJYYUFQbXZVTWpQYnc0cTV3RC83bk1iV3NJc1o3QVlFWWZKTFAvNlZz?=
 =?utf-8?B?RWhRQ3psUzkveUQzVmpUQ0xrSm5Bc3ZkQTFRd0hwbmJ2Tkx5WllnaEtuMGlK?=
 =?utf-8?Q?NNQnKj0qIc/BUuI24XU4MRW58gWcc2OKdMNLKdhh/zmH5M?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SGhNajIzWGFseVMwVkZ5ZXQ1ZEozY0hWcllKaGRFc3hlQ3Uva1dkUzUxdStP?=
 =?utf-8?B?V0w4Y3NZZDd1TFhQVTV3UTd3ZWdHNlB3bkp3SWEzSnYzOXR2NTdXWjhHdEdB?=
 =?utf-8?B?clYyK1hiQkpoaUJCcmN4TDQ1VU9XR0tKMk9SQnJnRDc0VkwxRnVmMXhuU0FG?=
 =?utf-8?B?Y2F2aDlvcmNIcTJRTkp4UnJzUVJROGZzajlTUTkyQ2VjUFFqNFI2VDVqY1Fj?=
 =?utf-8?B?WXZieFIxQzBGQ1hRNElXZzl5RFNCTGk3c0FHNHR2aVQ2MEx5Tm9meVM3K3lq?=
 =?utf-8?B?RHloTHNobXN0WUZtV3o4dWMwSkk2VkU5UzkxY1hPS09rRnI0Z3pDbG9sZUYy?=
 =?utf-8?B?emNNL05YS0QraTRBbjJJdytKdFBRWDFORXk1d1pETHk3bVlSbmo5VktGeFMw?=
 =?utf-8?B?bXIrSUNNZHdHRXhBWVpSSTVtazROQXdlT1pMVGcvZEJQb3V2ZTI5KzhEaDNp?=
 =?utf-8?B?dTNKRWp2YkZlZVcwWjl5WnpzY3pOZWNDWTlGQ3dLeXdOZnBMb2FUYllVUW91?=
 =?utf-8?B?TmYwdDVCa0M3SEtvNDR1aU16djVRVE1aVzBPNkg0TW84SEVFZm56U3cwQS9M?=
 =?utf-8?B?c1gvZWdTT2NlQXM3ZkhKVXdGbDh3ZG9sVkY4dklRM3NudmhLeGRRcWptbHpY?=
 =?utf-8?B?QVYrSHp2U0lVUk16U1VlOFM4cGtSNXdnSS9tNVFQbXMrVjBabllXc0RZdlUr?=
 =?utf-8?B?eDYwbzBOSlp2UjI4aFlSeXBraUo3d212ZHQ4STQzdFNFbDluM00vbTg2UVZD?=
 =?utf-8?B?djlSLzZiTFZheURDMDJpVGNPQTMrWmZZeXIrSnNtbzRjS0s3K0loZzJLeG5m?=
 =?utf-8?B?eVJFbnJOWk1KOWtlVTJsRzd1V2lDZk1MUU8vaTFPZG1qek9iK1oxT29VNXVT?=
 =?utf-8?B?cHFML3dIK1kzcWFVSWxMd1NjUXpWMmx5OW4xeXdXZnhyQ3ovUmU1SUx3d0d5?=
 =?utf-8?B?OFdNdm52MVdld3NEd3BIR1Q3VEp1cUpoU3Q0ak1XdG9vK0xQR0xKek1aUW56?=
 =?utf-8?B?dlVzVlpyYkZSZGVia0JPZzQreGQyVzA0ckRYUHZHaVF5TFI3TWcyOVhXVzZN?=
 =?utf-8?B?b3I1UUcxd2JYQnhOWGVsSnBtNzhvQ1l0UWJpY2xlY1piSWY1WkVnWFJaamtV?=
 =?utf-8?B?ekdBejZncEJwV0R2V3NuanhXeEc5T1JWUXVRcHNPVTVlUVpxbkJoaTAvcGdD?=
 =?utf-8?B?eHAzK05ZZjl5N0c2SnRBMzlINXQxM1ZuTVdVYTlNN3hSYkltRTNDL3RhWHVL?=
 =?utf-8?B?cE1rWHR1dmFjOWR5cWhhdmtXRlZkaGRqY2hyVkhUbW5vcnllNS9OdkpXM1ls?=
 =?utf-8?B?UUkzNkcvdHBvUWxLUXdpOHBHdUJqTmZlWWRZcTlPWE9ITS8vUlV5QktDZGsv?=
 =?utf-8?B?MlphcHVTQ0h3b0ZSZUZoUXZiMmdOc1RBenhPMnN2TW1yei8yQXBrNTMwclF3?=
 =?utf-8?B?ZmR5VjRDdlFscm1sVWlyT1VIR3hXRGJyUjJ5QjBlQzRiSFl2NnQ2bHF5R2Fi?=
 =?utf-8?B?d1ZUMnI2dXVhQ0pIUmhSSEExT3A5SGFEWXo2Z2JEaGFvdFJqdzhoNFgvOHJ1?=
 =?utf-8?B?RTZUS1p6UWhTZ3crWHZuT1VhL3hHT2MreVBvWmlWQjFXLzdnaUlTenhEcmd3?=
 =?utf-8?B?MXZ5MjRITEhCbmZ5N3hjdklBbGRaeHpPaXVjcVcvQWE4b0cvWk5hQlNJcGk5?=
 =?utf-8?B?djV0bXNHL3hDblBsK3BueU5hM3RpeXpKeTg3b3VGNHVZV1FLZkNQTlp6bCtV?=
 =?utf-8?B?Smh4eUJyanpVa3lteWlpeHFGRForbzV5cm9TREQzcXBqclNGd095Sjc3Vlo2?=
 =?utf-8?B?eHM1cStPUFJqc2NZb0R5UGNrTnllY3hydXVsOTZCTmY5azdvTkd5cTM5ckUy?=
 =?utf-8?Q?/dDD+nIv6vXiX?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-9f624.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 28ff70c8-5d97-44f3-5c45-08df54585edd
X-MS-Exchange-CrossTenant-AuthSource: AM9PR02MB6721.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 11:51:03.9521
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR02MB11918

WISPr portal contexts are tracked per network interface index and IP
configuration type. When several services share the same interface,
'__connman_wispr_cancel' looks up the context using only the interface
index of the requesting service and cancels whatever context it finds,
regardless of which service owns it.

As a result, removing one service can cancel the online check of
another, connected, service on the same interface.

Only cancel the context if it belongs to the requesting service,
otherwise return -ENOENT as if no matching check had been found.

Suggested-by: Jacek Kapelanczyk <jacek.kapelanczyk@cnh.com>
Signed-off-by: Sebastian LUCAS <sebastian.lucas@actia.fr>
---
  src/wispr.c | 10 ++++++++++
  1 file changed, 10 insertions(+)

diff --git a/src/wispr.c b/src/wispr.c
index a40cf35..b8e6195 100644
--- a/src/wispr.c
+++ b/src/wispr.c
@@ -1732,6 +1732,16 @@ int __connman_wispr_cancel(struct connman_service 
*service,
      if (!wp_context)
          return -ENOENT;

+    if (wp_context->service != service) {
+        DBG("wp_context %p belongs to service %p (%s), not %p (%s)",
+            wp_context,
+            wp_context->service,
+ connman_service_get_identifier(wp_context->service),
+            service,
+            connman_service_get_identifier(service));
+        return -ENOENT;
+    }
+
      cancel_connman_wispr_portal_context(wp_context);

      portal_manage_failure_status(wp_context, -ECANCELED,
-- 
2.39.5

