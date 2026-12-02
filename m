Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.189.232
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796191705;
	b=2wMg3MPm/hsN6dZ6o52C1BZVcNYiFFKuxfH+utedtFyKbmqffnvV81PN6KyOr9qQRaUq
	 EikerXHafrYGpeFY0tFoe8zwtfgJ44As/4n7tZUfNagMu5ng65ZaD5mhve9hfwNottMEn
	 fGZCEG7Iv14AGvuaD3KpExeA+ou9TI680drcccgF/NDLhNQtHycCcjpzevdD5VaqsT1Qr
	 NEIVlPOR0uoZZO2OYjyXpDpnu0ZE1xilEu06+aDSJ7heyxhKwX6EZyL+IcZogeM/vrpvJ
	 AaYLcrYCizT6YiOgjWW0EG1p4sIw6p80kIDS5WleJYNgYCL37tE9uyH4jyoccMzB5zQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191705;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-MDID:X-PPE-STACK:
	 X-MDID-O:X-PPE-TRUSTED;
	bh=hpHx7jpN7DzoC+c3z+HDOzJlPQHgQLnKhR7KvRvwisM=;
	b=aRst8I8AxE80pNTEW6nRas06SYF/kaTzxDC5YZ+Nq1pDYmpsR6MbAlOd4ErZSIc55aw+
	 t+xBfrCXqwCD8Tw4EggQKWjSiKpp73UR0UBWXBTl1PXTLhOo3pXM78KdKUqsPIhMcyVh9
	 OBFS6uo2rlABSBTLZOu916BXa7G6To1A8aEzcHfqYXnFsTjVOiUY7T+IFrNGC8foyWrkl
	 G1YLp08/8j5Gs6Mvf22ugs9TIjDU0zbDBXXuL67c3SROwtgXGvuGMsdJIP5FRTJ/kVY7r
	 wFC/ss0ZD0dXVp1xUXdH2UpiM3vidKhC+//pLnzXIa++wzieKEOZZhLQ0dhvlCKYlJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=lamco.io;
	spf=pass smtp.mailfrom=lamco.io;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.189.232
Received: from dispatch1-usg1.ppe-hosted.com (dispatch1-usg1.ppe-hosted.com [205.220.189.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B70606A31A;
	Wed,  2 Dec 2026 06:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6B70606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lamco.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lamco.io
Received: from m0423495.ppops.net (ip6-localhost [127.0.0.1])
	by engine.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTP id F2CB06005D;
	Wed,  2 Dec 2026 06:08:17 +0000 (UTC)
X-Virus-Scanned: Proofpoint Essentials engine
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11022135.outbound.protection.outlook.com [40.107.200.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-usg1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id D45F62C0073;
	Wed,  2 Dec 2026 06:08:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JE/onQrVDpb6UfOqPcJmZD1aOr2q8PgI4tnOrVW6LgcBYxPoPP8Jd6/TBkU/ey92h8GMkVbw2PhJCLnApqsDwzrVbOgeCubN6APN4dr2tOKuKV2FjyLHVMxvGlZXfaigtm4scuD67TCdkM4KKoabnFJo+0Lvl8jis31qNsI2S6VjC/szuYQ83wetTuwFpmAefiLjp52afnqvkdr3H8i5KaOfgbAiiVrHl3RxxXedETS+FB3wEHmOLvqx5mDzivR5lk+4yZW6xe4anh4yAtKfYP308KbUqq3LkKGOG/k9VI8Di6HSx87XrUXNQ5lWK35MtxyhhoIfVh17uCVGKHYj5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hpHx7jpN7DzoC+c3z+HDOzJlPQHgQLnKhR7KvRvwisM=;
 b=kPU8STjNqqZqNEiN6MbizC4swWvNNWHHRM1mYF+bUMl1VUHaVyovaZWM33fImGLNAQGch0r9fCsyxr/IVaZrkTejblNbbK3RiA8jJkrc7xQJqrjAlGwsJ4bNFKvsI05Tyew/e1zq+7mj3zFaDuPBmEIqnTIoMYt4zAV/ujS2AIRQ1vqAIwwrGbRle88PpoxHtaRPJKqyG3nz/WGX/9qs4xXcuV0qQ57lYjKvfCif3w3RMJuJsDXrYNtr1Fd2mdfWsLtePZmXp0nREKkNHbDepPXBOcxFVxJuqMdrvw2ouJ2FrHXjw/E9+RX6LchoD+Fa3DQeQrMXS9QNbPo+FJl+Ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=lamco.io; dmarc=pass action=none header.from=lamco.io;
 dkim=pass header.d=lamco.io; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=lamco.io;
Received: from CH0PR07MB9822.namprd07.prod.outlook.com (2603:10b6:610:190::5)
 by MN2PR07MB7293.namprd07.prod.outlook.com (2603:10b6:208:1d7::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 06:08:14 +0000
Received: from CH0PR07MB9822.namprd07.prod.outlook.com
 ([fe80::87f5:6b57:7b0c:97e0]) by CH0PR07MB9822.namprd07.prod.outlook.com
 ([fe80::87f5:6b57:7b0c:97e0%5]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 06:08:14 +0000
From: Greg Lamberson <greg@lamco.io>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
 regressions@lists.linux.dev
Subject: [PATCH] PCI: Don't move a window's start when it holds a
 non-power-of-2 resource
Date: Wed, 02 Dec 2026 00:08:07 -0600
Message-ID: <179619168710.49678.17788537403657229665@lamco.io>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CH0P221CA0048.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:610:11d::29) To CH0PR07MB9822.namprd07.prod.outlook.com
 (2603:10b6:610:190::5)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH0PR07MB9822:EE_|MN2PR07MB7293:EE_
X-MS-Office365-Filtering-Correlation-Id: ad13bd2b-fb18-43bf-294a-08df503aa666
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|10070799003|376014|366016|6133799003|18002099003|261022105027099003|56012099006|261026121527099003|261102123227099003|261009223027099003|261028144727099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	HNaV4+pRKvwVpiuJ1ZnOOHIw/xLL7VHaO6vMshfNuoONA5gcamHs48a4k/HB3zGoVHX1IjUYnGldPRifzhUsi0WXt7dFEvL/s8zpdMbgRtHfG6ubjCUCeNs4gD1wlzEaBJuNvlBcv/fDB/vXwnBrnIEm2+0FtN2ynnR47Zm4cDZs/SotQ0clsPIMAGVX+SXJV0azVOkO7UXkIPCdDZRkmWYHc0TeITHwaKGtqMTkouD6E/7YRtOdte8BSjWXl3EBzAFLOXwo8iJy9/Ae8tqYmy4XrgpExj6HjRY855gpwGxJklm4me0NwgneVfeTv02YDQ5i8bFafwFBcYnlgheLakxsEMEqcN0eLNv2ChnXgXg0pGgznWyOO+9+hczSDEZlYVQY01hvgekIGmVxGqz8Vm6jm2f7buT2PwRxRbdcQt/IW1yoAE2KJPm3dy0oCexdEnKvEeHr8PZBlVWLvpSrtdIuRj3NRFcNCOGtd2g1MpZmrBFFQPz26gPK6z++6CkjjGRJn/mGw4+0uASAU4lZPBJAEodYnB2YNWmwWoVqCojMsw024u39/9yhEUP/kD94bD68Po13aahiDdD9LR4t07zyw77HR9cYVZ+8hGE0xQLwraMervIQFMf9T/hRuwFAeoBYXaGSE9jO9/rKWjJmu+Xd340K5+jl+CJWKbR2QKE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR07MB9822.namprd07.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(10070799003)(376014)(366016)(6133799003)(18002099003)(261022105027099003)(56012099006)(261026121527099003)(261102123227099003)(261009223027099003)(261028144727099003)(261026140227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Kzd6MzhKYm5qVmNNZ2NOVzIySXlKazBKbTFBRExEQ3dzQWpSbkNMc0RRdllJ?=
 =?utf-8?B?VVdKSWoyeGIwQ3ltM0FVT2oxU0hTWmZYYnMrdmN4TG1acjFIOHp0d1JlT2dX?=
 =?utf-8?B?Z1lEbzBWcFFTQ2JzU2p6bVFsMmJQTEZlQXE5UzV0L3hMTzJ3SUR3NTgwalR1?=
 =?utf-8?B?ck1raTVhVlBPUzNYYnRZM1hxMnVjT01xYnlKM0xjT0JyWWlJbERDdDNqVFR1?=
 =?utf-8?B?ZXdNSGU5aGdyYXFjN25YK1NaWkI1QTdvZ0hEUVFiZUdKZjJXSEpSMjI1cGVG?=
 =?utf-8?B?UGxyaXJ2VU1MM09mcUQ3cmRXbkRaQzNiSXhnVlBSNng4L3pkRW5VbnR6a2Vr?=
 =?utf-8?B?RnoyeE1TVmlUcGlLNGZ4TlFTTTJVeGc1MUxyTVFFSEI3ZUIvdzhuZElXRGJQ?=
 =?utf-8?B?Zk1vMUxSdEszU2FaSFpCeVloYTA5VVZGZXFYQktDQXBQV21adEJkZGkwNGFQ?=
 =?utf-8?B?WUg4b1gzQWlFZFI2MytlWnRCdHM3eGhqM1FGMlE0WGtDTVpqVXdMeGdHbUhN?=
 =?utf-8?B?M29pV21FTlV5NE51bVc2SUlDd1JyZEJGMWZ3V3FNbm8wMFd3NlNSTVlHWlBG?=
 =?utf-8?B?NUcvY0hnN1pncVE3UFlnWVhxNkhVVVZOSmd3R1VrYUowNnRvRFRhb2FLV2xw?=
 =?utf-8?B?KzlPS3M4VEgrbmRteFFIQWV0TTFHUXNPS1BueklKQ21iMnk0QXZwcmhOQ2xu?=
 =?utf-8?B?OGJXV0dyYjg5cmp4ZWFUNlhIbFFYa0pMeklub2NZZllBN1lEOVRRY3VCY0Ji?=
 =?utf-8?B?cTV6aGRRVjdsZndBVlpvTkh2S0pLLzg1bW1BQVZOdVN0QWJaN1JySmV2Z2M2?=
 =?utf-8?B?R0tWQWtpSWZUQ1huMTNtaXgwT2JBTzRPQ3Uydm5pOWZ3dEY2c3I1azNtdnha?=
 =?utf-8?B?MWpNZ2VuaVM1RVhPRXU5WVN0N3M3aDVCVWZXNEFmZkZQSDFveFdCbEROVkpl?=
 =?utf-8?B?dTVYcFh4SUJMWVpRZHkwTFJrZmNndzc1eFYxckh3eDk4UHgzSitTVW0xRWVW?=
 =?utf-8?B?VElHVjNWL3c0THVybnFrbHNWUCt6VTNZZlpYL1ZITWNxRzJNaGlYbkpQUXow?=
 =?utf-8?B?Y05xZkx4NlcxbFFobnZnOGlWcG9uQWpDTFl2L21xRUpmZ3hjVGVhelJETWha?=
 =?utf-8?B?RVRqZFNKRkg4UkJhbVdvUkdvVzhsNXZNODBZMFlpdHM1YkhsaVlsOFJsZWxt?=
 =?utf-8?B?eFNQYVhnUTEvTnVpajBURW9uZ0k2Q0VDbTJsNWJxbE16Rkh3L21hU3A3RFJ3?=
 =?utf-8?B?c1NaQWppYkYyVTFNWEJaTCtzSE1vRU9leDZmMTU2dldNK3B6eUF3bVBsalBW?=
 =?utf-8?B?RVZJUE13ckVCdXJGc0ViSXFEU0lRcHZrc0tMTDdwLzhpZGQ0eE1pN2JvSXI1?=
 =?utf-8?B?MlRhQ25oTDJyTUowZE9KSHlNWi9GcUxOVGlteDI3K0lESlRLOFZHaVVHRkVz?=
 =?utf-8?B?K3pRbmpVU0JBZUpJTnppM0hzaGQ2ZTBMK0R1OGdNVHY4cjJMbmI2WmthaTYy?=
 =?utf-8?B?WTlTVXJlNmtxR0U5dTdTRC9PMWRSenJnM3ZWZEM1VEtnemtxUlY1TkxxOE5j?=
 =?utf-8?B?TG5HVE5BZ3NkUW5ROG5NWDBjOU81QlZhdW9oS1ZrNXVEQ1JzUU56QTY5MjNt?=
 =?utf-8?B?czBENFIvTUFvaElHVnRkYllZbHVXai9KWlB6MDRTVWdaN3VmM0VzV0czdm1j?=
 =?utf-8?B?QldlemE1WDZjcUpyTHBiaDdaTitsVm13RklkTm5JNDRLaEZ4S0hVbVg0cEtZ?=
 =?utf-8?B?L2h6SDFOdlU0RldlWXluWUJEeXNWL3NTMFFBQjlmc1lQUDBHOHNSQVVBTXRX?=
 =?utf-8?B?V1BadHNRaWNiN3VlNEdEVmdDMHo0OEQxY1g2blBGb2ZXSjVja215OG5DQ2pU?=
 =?utf-8?B?bzJ0cFZQK0xUVjd2V2oybkloSktYdlROZnVwWU85dzlUbFRtMEl6ZTQrZ2FK?=
 =?utf-8?B?U3UyM2MwWk9SS055LzgyNlFpWXQxbDZGME1kWEpKbnJ0WWlvSkkrYU55QzJo?=
 =?utf-8?B?Y1FwQ3p0a0hzcCt0QytSck15a3RuaEwxWDNiUUgvZkZlRGdxM2JqNG1Cb2JF?=
 =?utf-8?B?a2tDODJlUFJuYmdYOEZGcHJJYmF2Tnk1dkR1eWtlVW9pNUlSVFZSWmhPUmww?=
 =?utf-8?B?MktlVktQSXhNbkhQZVV4SWVocktGLzVuMVpTeDVCZW4rR1V6WmQzWVRsc0ZW?=
 =?utf-8?B?UE9vZys1UkdaZ0RPZDMxMFN0SGt5ZEk2MFZ5cVdDOWtRcERvZG5OVlU0eHNJ?=
 =?utf-8?B?b1lBUTFMeHJEanVMb2pLaktCQ1FqdGpBd3hNNUN4Y2R4L2phMVU1dlFjV2du?=
 =?utf-8?B?N2wwSTV3NXI1OCtick5VZFdwd2VscDB0dmp1SFVxZEoxUHUraFpXUT09?=
X-Exchange-RoutingPolicyChecked:
	aUOXzpuqTd5g48XsDdW4FHWP6h0sSWqimQthnQ+9MnM8esFenLP6Twl8fGI0JeH+W99CWv9dv0mQBfGVBuNyS8XyHTgsdkfDSTH38gDZktG2FY89TO/UYE1+dqOIvS5cKgjgfgUc/jCv0VtNpIjwYPsApMTqQJuJiHc5l9ogr8RgjkR9LE401UtX27Pp6t35z1QWw5E4VaOKzxKftCgHtv0Aa+NpqrzI4/MVNz2DdwWwsVq1EP2aeDAks9voEnIiYq3OFz287HLbpWtMXBLYqgVJqOU6Oi/x0fw93XVLv5xaZgRVdhW6ByXWLRp6O1y89Cz1nLMGgXlWld2/pR8yaQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	yv0B31OxbvsKKg7yb9VKkZuki3QAiJ74uKUXj8vqEsXaSHDf19ELR9IhWl0uhY4g5AsQaoraaBbvvrVzqo8GpXcpDD2YoEWywU/Y2L2S8BNO4Z1W/luzxh+Yw/lGZ+Y/Yf+tD/T8+bbKeYWkCGSr3puvygs7F9+w66XJ0ej0Ainn7GeHyqyYxCRv6xyhaK3e7GaoGMS9/Etl/u/oyZVm/ooHoPvQkJXYvGDrL4Z0MAPKSmklkVSYJS8UTH8AR2zkc03jCZCw9tvXs8arkvShyNCVkIvsV08/eNMC40XzbCPT7n5BtKzgtUdJA9LPFkWH8jKpWt7ui/QXfjMRzUBTIwCJ05gt1mv98IWlN/ghwGr8VM4lYwHeML37pJMpjzJxkb/U7mVYCEDWo48avy5yaI8i5x8z1idmpu0t2VK64wGnQvKEw52XwFMLWNduRvtLuYGvGeUsOhCpbdvOkF4kQayhTW5BEIo9FfCEeYG79Jaf6xCJI+MXqT+oMftOTHZtJhj5Ew/3jOqXK6lf0iGzyMcsP2ZZRGOfcdlrw7iEBiy8jzQcS8Nk3eqIS4PbvyD0zGEEl/1jxTK/Brj2wFTvwfGZ50Dya7f3mgvWQrPQVC0=
X-OriginatorOrg: lamco.io
X-MS-Exchange-CrossTenant-Network-Message-Id: ad13bd2b-fb18-43bf-294a-08df503aa666
X-MS-Exchange-CrossTenant-AuthSource: CH0PR07MB9822.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 06:08:14.1959
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 41970caf-9d15-4ba7-bce3-02b104df56b0
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yklzC7W/+0jFQ6ShvaWKW/u+nS3CxotiEGx6qrROexljlrXeRgsjsRF26A4avtA3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR07MB7293
X-MDID: 1796191697-ZEMePD8-OT3T
X-PPE-STACK: {"stack":"usg1"}
X-MDID-O:
 usg1;us-east-1b;1796191697;ZEMePD8-OT3T;<greg@lamco.io>;d5d2f66e84e8b4dfc0a4e4ecd43d31e5
X-PPE-TRUSTED: V=1;DIR=OUT;

pci_align_resource() moves a bridge window's start down by the part of
its size that isn't a multiple of its alignment, so the smaller
resources can fill the space before the first aligned address. That
relies on every resource below the window having a power-of-2 size. An
IOV resource is the VF BAR size times TotalVFs, which isn't a power of 2
unless TotalVFs is.

On an Intel Arc Pro B60, BAR 2 is 32 GiB and each of the seven VF BAR 2s
is 8 GiB, so the window needs 88 GiB plus 128 MiB, aligned to 32 GiB.
Its start is moved down by 24 GiB plus 128 MiB, BAR 2 is placed at the
lowest 32 GiB boundary in the window, and the 56 GiB IOV resource then
fits neither below nor above it. Since v7.1, enabling SR-IOV fails:

  xe 0000:03:00.0: not enough MMIO resources for SR-IOV
  xe 0000:03:00.0: [drm] PF: Failed to enable 5 VFs (-ENOMEM)

Keep the aligned start for a window that holds a resource whose size
isn't a power of 2, directly or behind child bridges.

Fixes: 9036bd0efcb6 ("PCI: Align head space better")
Cc: stable@vger.kernel.org # v7.1+
Signed-off-by: Greg Lamberson <greg@lamco.io>
---
I tested this on Proxmox's 7.3.5 kernel with the patch applied, on an
AMD Raphael board with the B60 behind the card's own switch. With the
patch, VF BAR 2 is assigned at the same address v7.0 gives it and all
five VFs come up. Without it, the same kernel logs the two lines above.
I haven't booted pci/next or mainline on that machine. The patch
applies cleanly to both, and setup-res.c builds with W=1 on pci/next
without warnings.

I used Claude (claude-opus-5-5) to trace the cause and write this
patch. I've reviewed the change and tested it on the affected machine.

 drivers/pci/setup-res.c | 50 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/drivers/pci/setup-res.c b/drivers/pci/setup-res.c
index 376f09630a4a..8b2b6d5ef5ed 100644
--- a/drivers/pci/setup-res.c
+++ b/drivers/pci/setup-res.c
@@ -260,10 +260,49 @@ resource_size_t pci_resource_alignment(const struct pci_dev *dev,
 	return resource_alignment(res);
 }
 
+/*
+ * Whether @win of @bus->self holds, directly or behind child bridges, a
+ * resource whose size isn't a power of 2. An IOV resource is the VF BAR size
+ * times TotalVFs, so it's a power of 2 only when TotalVFs is.
+ */
+static bool pbus_window_holds_npot(struct pci_bus *bus,
+				   const struct resource *win)
+{
+	struct pci_dev *dev;
+
+	list_for_each_entry(dev, &bus->devices, bus_list) {
+		struct resource *r;
+		int i;
+
+		pci_dev_for_each_resource(dev, r, i) {
+			if (!r->flags || (r->flags & IORESOURCE_DISABLED) ||
+			    !resource_size(r))
+				continue;
+			if (pbus_select_window(bus, r) != win)
+				continue;
+			if (pci_resource_is_bridge_win(i)) {
+				if (dev->subordinate &&
+				    pbus_window_holds_npot(dev->subordinate, r))
+					return true;
+				continue;
+			}
+			if (!is_power_of_2(resource_size(r)))
+				return true;
+		}
+	}
+
+	return false;
+}
+
 /*
  * For mem bridge windows, try to relocate tail remainder space to space
  * before res->start if there's enough free space there. This enables
  * tighter packing for resources.
+ *
+ * The head can only be filled when every resource below the window has a
+ * power-of-2 size. A resource that isn't one may be larger than the head and
+ * still need its own alignment, so a window holding one keeps its aligned
+ * start.
  */
 resource_size_t pci_align_resource(struct pci_dev *dev,
 				   const struct resource *res,
@@ -290,6 +329,17 @@ resource_size_t pci_align_resource(struct pci_dev *dev,
 	if (empty_res->start > start_addr)
 		return res->start;
 
+	/*
+	 * @res is the allocator's copy of the window, so find the window itself
+	 * among the bridge's resources by type.
+	 */
+	if (dev->hdr_type == PCI_HEADER_TYPE_BRIDGE && dev->subordinate &&
+	    pbus_window_holds_npot(dev->subordinate,
+				   pci_resource_n(dev, res->flags & IORESOURCE_PREFETCH ?
+						  PCI_BRIDGE_PREF_MEM_WINDOW :
+						  PCI_BRIDGE_MEM_WINDOW)))
+		return res->start;
+
 	pci_dbg(dev, "%pR: moving candidate start address below align to %llx\n",
 		res, (unsigned long long)start_addr);
 	return start_addr;
-- 
2.47.3

