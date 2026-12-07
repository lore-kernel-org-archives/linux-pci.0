Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.99
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796649638;
	b=jalJatm9+GCM+/WGylXc4bYoi6sOXz4qo6CFwIyl5oEDoRoUPpfYeJC8igEf5xdKdL5w
	 4xYOhAe1omcQnrxlC77Wn+Nn3r64Vsx+0zXgQeppOOjaWXI4wdIfgIpj+KEFizLcwDPSb
	 y3m1zlhv66TnHQD3ljaDc/2op8JrUQzdtJwG4U7BIt66GBy4c1uOn23fTsvNgZeLVhnMR
	 E4ex3IiOwSaiWCSZeM3qOVaQV/iWAumN4nhECyitdZijGYU9ozhStkgj/6/4K/xXN/Ci7
	 GsJUs1gDE7OFfmMr1ka4++0Ng8BJI2IPvnBohDTwqL+CcjFDmA30xHrucT+qjYXiPZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649638;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=g0hJWGP6P191uclEqSerQ4WzK64HP3OUI48uXayQzC4=;
	b=jQhm1EMUEBrVETTNEGoHUjE3c7K+lGQTeZ+yQo72qJreAxHiCyhcaS6LhWRTAUqPr0Br
	 T9PR4ZmcKNm/UQwHYANIgzVmKapsTRe0trFUiSxgxdERLFotfM7+MWH4SJI1fspOLUOvL
	 2SbwTzv7ocx3qkehIzABjFr54ncnRf5ZLI/3MfpPQhVBrO4OJbi9bJIZy7bG3V8alc3OS
	 vrbjKioNlppU5FPksJweB8XAK88ikGcikncvxBnGzdf4+xmf3fcx9ag/kCCPkzowynSaY
	 EUzwFGnLudnUyxsc6fPeKuqzoYAXl8uQx1p7q5B8lCqzZ9QhRmD++zagv82QbnJKiOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=oiNnWGiy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.99
Received: from LO2P265CU024.outbound.protection.outlook.com (mail-uksouthazon11021099.outbound.protection.outlook.com [52.101.95.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D9CC606A32D;
	Mon,  7 Dec 2026 13:20:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D9CC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=oiNnWGiy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xpyNKCeXYh4992V5g7M7Pg+P0xwshP9yXNB27RrB7DuTPPtTIgnEGHe0zzcpWbPkDEBczExOdocSZe3h1Ws96io9HEJlzCRC0hlVfMqsm4szT3v83mURc5rAslBZZD2BO54lZMlRD7mKF7rr3L2WF5/h9XehUOD2DnUn9tCPKfR7lRYAUJ6n4esDz67gsmw1iIab4B/6ckTGstPi0Ri3K4MTjMSRIYOqiYzsproS6ErGghjfyrqODehhMHOu9Oked+tvriUP3BcfVlsIdbc140w5WVE437OzKlle2gd9MnXzThSpQ1vfGMmjLcQDGPiVtgLXyjXUqdaiCZYTDGYMZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g0hJWGP6P191uclEqSerQ4WzK64HP3OUI48uXayQzC4=;
 b=wYsUCVbSY/FMKswZBVB3UjHLizcUgxyRsRByVC4t7nEJSLTxPK39nDNvT3JEQmMAGhM1W0T2Tx8b7usciSoNQ4PRG5jZ3zSOpoaUYQiBdOOUgJoR7V1deeRt4KrWAbqA0BMwulIvhtw42fn336QyhGlu1POoI0WVdU04k5ylAQMIqJDJnfKaVkoTs3C1mFE1xKa9uPgbjWfC3UJYo5g5UXj9hy1gR0xr6+OM3XXWAycDVsKcJ6UPYJgTt1watxWFhGJ9Sf6Cb0I4F3osR6Ew5xjf14dy3j3xiLRlS/iWgb0inpRGsWUA58i4ER/7BQeByrQ30ZoINIQ3++MEV4ciiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g0hJWGP6P191uclEqSerQ4WzK64HP3OUI48uXayQzC4=;
 b=oiNnWGiyF7d1TBiC8DMnXVhJBtXZa13dh2SlNd9bHtGRawXLKBSFkTfzXwIDM6eN5LI1HsLc0LZ9pFdxSTC1Plx7L2BSSEsF81aq5S8kpnu7KhJ5ZrWcVg8hlKPKMUWyP2YDfme8HBBRQOT7iSe6NyWuQ7b7rucCFl4R/WbuyqM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CWXP265MB2519.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:9b::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 13:20:33 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:20:32 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 13:20:31 +0000
Message-Id: <DNEJ52BBPXDJ.3QZXKMG591S1S@garyguo.net>
Cc: <driver-core@lists.linux.dev>, <linux-pci@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] rust: pci: let drivers opt in to driver_override
From: "Gary Guo" <gary@garyguo.net>
To: "Danilo Krummrich" <dakr@kernel.org>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <alex@shazbot.org>, <xinmengs@nvidia.com>,
 <ojeda@kernel.org>, <boqun@kernel.org>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>,
 <daniel.almeida@collabora.com>, <tamird@kernel.org>, <acourbot@nvidia.com>,
 <work@onurozkan.dev>
X-Mailer: aerc 0.22.0
References: <20261206193147.618146-1-dakr@kernel.org>
In-Reply-To: <20261206193147.618146-1-dakr@kernel.org>
X-ClientProxiedBy: LO4P265CA0233.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:315::19) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CWXP265MB2519:EE_
X-MS-Office365-Filtering-Correlation-Id: 5f19255a-615e-4d47-b858-08df5464decf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|7416014|1800799024|10070799003|6133799003|261021121427099003|3023799007|921020|18002099003|22082099003|56012099006|261102123227099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+19QaAlxbmSValAfqDjqCqgJ6tY9azDp7uNWiD2ugkQyZp0xy0JrBAeegq3WS+IRWEbEYWKuxsFUmtG3+RuLpPmVNddYLRu+B3rMYOJyt5qbqj4Xs4wWSX3HfTMKc8hbFhoKZd0eA3en4m7COClvolI90mXCZpvaXSRRBxvzw6PJzx4W75p6ppf5Luz2isclwcvFwgJEued8ezWSaFhqA/Ks1oDif1/NS+U3WVW6NTvALYHmML6XT1Eq88y/shDix4Caxo7ulqVDCrpV7zoPEVSrb+LSfv9+GjY2kfkY7p8fnsZm1iNHyw0SUfWvDk9k4n8bQFOm9PGlaThnVIqjnpSNDXagNKM/WjB5B5mLysOFDs7btNbH7nDFp987ag8HMHCghmk+81wyqo3e77JBsTUh8THFpu0rTnggAKjxFj1rQ2nUOeMwWGLql6yJZx5611DQ+wfXzk9uQuuu2d/4yl1fU1jrGvU9+iW3092O5BuM1YZtA4tggIbONCdGm67ZXzXxsSuNG1E97xSY0FEAjL7M85NJeyMPa7y+xGTCuKivPkQAKIkN7vMY5dyDPh0RpNZl5xtnkUjr8WA4ZP2JBjWmBMaGmqeEG9UynTcwZWDxhVNkM8DucfR6mODY/GV4B4jQwPHJKqT+t+uWDFPNKqYhJ7OoeYSsjIDTNbVdCCJ012wFAt8zYZmPD89G/CrZ7pEZ7obIj7MIdm8tZo3m2Q==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(10070799003)(6133799003)(261021121427099003)(3023799007)(921020)(18002099003)(22082099003)(56012099006)(261102123227099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cXZYMTlHcGNsQ0xkbkZvdHpySS91ZHR0QUp4ZGRiei8rZXBJYW9nVnRyUFh3?=
 =?utf-8?B?cjdRemRaMDVYQklJR2Y2QUdWYU4xc3BCNXFLMUJWR0V1ODJ4c2FlbVpGWitB?=
 =?utf-8?B?YXEzb3dodDBpSHl1SmtQL0dTTU9PSmRhV0RHYi9SWTZ2RjlCK3RGSVArR0NE?=
 =?utf-8?B?eFR5d1FnWC9YQit3VGdqNXRFNk1melJFVXRZeHdIVzNKWTA3NUdaNDJaNmU3?=
 =?utf-8?B?V2gwbU1CUnBveEs0RkZKOGJtOTQzcmM2cGo0S2FiK3lRM3pXWnpHZ0F0Qnk1?=
 =?utf-8?B?MForcU56NHkyRGFlRllyWjkzT2FKL2dwQ0FWMkhxd1RhSUd3dlBwdTFjZjdz?=
 =?utf-8?B?bVI5dEt1c2lqd0RKb1FCOEFNd0hRMXFaODZQM1ZiVy96ZHQxdnh0L2p5ZHBO?=
 =?utf-8?B?cVRydDkyejhKU1hqVWFqNkI1OUVnRm9LdkRsUWdGelVNNmtseXoycm5odHZj?=
 =?utf-8?B?Q3RkdTY4WFcvK2lkOXJYY3I1RjBvQWE1eEF0NUFERkk0YzFXOVZhem1pbndP?=
 =?utf-8?B?blhiYTNkZS9MT1YyclFiSGkvM3djSkVhOGlkSFJDanprVndmUjB6emhKeGNx?=
 =?utf-8?B?YStmSGpGdDA3RWJKT1Z3d1NvTUpkVzVyNHRRZy84azZvYTlKRm9PdVpncHZ3?=
 =?utf-8?B?aFJWOVdOanM3L3lXVlpSM25IbWcrTXFtY1MwWUIrcHdHYWxub1FvekhGUlBu?=
 =?utf-8?B?R0hMcDJYM1NjTGd0TVBiaG5mM3FGUDU5Q2pmcGhqNWpMR2ZndVI5MzlBby83?=
 =?utf-8?B?dHRUZE5tQXRrcC9vZXgwSmVaZEFjaUo4bndWd3pPWjlmNlU0S1FPWG9zWG5S?=
 =?utf-8?B?UVRMYi9vaUNwSTVPOWN3ZWdnZE1JVk1sZzQ1ZGViSkNWSGczdVkvRURIYnlv?=
 =?utf-8?B?cUxVQW1sZ2RIaDRDZU51Mml6c3lzVjJVdTljdlo2aDdEL0haZ0F1NlZnazFJ?=
 =?utf-8?B?Ri9tYTBHazNEVjRWcVNSVll4M1Uva2h1ZU1mOEIwZjRMcENKSEtmdzk3L1Bj?=
 =?utf-8?B?WGpaOWJTZFJNT3BYWkllN0N2aXYrSENwY1VmcHBkZnpBaG9QbWFvMjlFNnlZ?=
 =?utf-8?B?YklYdTRQZHdMTG9sTFdjK3FWR3dWMlE5S1pnMUVHMUN5ZytsTlp1b1ZPanBG?=
 =?utf-8?B?VWUvY1Npd3ZicDlmWHJUSWJVeXdpbTVDdTk2N3EyL0dWeTF3M25OYlJaNUtO?=
 =?utf-8?B?cWZ1d2tYSjFrVElLMUR0aWtqY0VUR0NwdE9sTkFoUVBackZ0dHVkbmhDVytx?=
 =?utf-8?B?MTlXZUNnNEZMVDBaYUg3NFRMZzZLaE9XNVFYYStsYUNMYkZDWmY0dmE0cEpK?=
 =?utf-8?B?YS9IV2dPMHE5cHhFNmlzdngvS29KNEdDQnFEZUw3VTF3WmVHcTBHcGtFWE8x?=
 =?utf-8?B?ak02b0F1eE1tUHZFQVZtV3UrQ1M2d2thOHM0dXlUSkMvMHUwUkRZM29IQVlG?=
 =?utf-8?B?Q040MmlhaGc4U1V6NnZJVmdhUDdud2UwdGxld2o2K0N4bU55K012Q1hpZGQv?=
 =?utf-8?B?YUg2VU9lOWlLWjNaL05wTnBBTzljUHlPZ1JJSXN6NEYrekZpR3ZleHhIYU96?=
 =?utf-8?B?NUh1aDN6QjdNUzRmVTF2TWhRVWVCdUpsbjhUQ29sUGNTejQ5bGFxbHJiTTNY?=
 =?utf-8?B?MHZ0d1RlSlVTNHNTZHVDaGhVTk5yYXQ2RFVXZzRJbERRRFptbi9aMERDWnB3?=
 =?utf-8?B?RjdXa3FWNTQxSFk1NWJ2bm1Na0lRZVltMWI4blQ4aGh2ODUvNDIwUDRhWUxZ?=
 =?utf-8?B?SUx4dUVrZm94V1MwUFFZRmJQOHpGWmpVaFFwYzRDeldNTDI3Z05ILzJmdWZx?=
 =?utf-8?B?bmlTNDh0aFZqNjRkM0RoTjhIODBla2wvSEZZUmNnWEYvMWpyMUlZVGZQVkwv?=
 =?utf-8?B?UzhwT3BNMXRyOVd5WURybFRLYmxOdFdjdkZtQzU2NE1QcDFuYTNSZ09RV1dX?=
 =?utf-8?B?RlFvNHJ3UGViNzFzL3FTejF5WUMzcG01K215WXlFSldGOEJ4QWkxbHRuM3Vh?=
 =?utf-8?B?WmNRUi9KVjFYUW9NQWhBRG1Qei8zNG1WbWFoTml3TkpuaXMxazF5aFB4REhw?=
 =?utf-8?B?QUlyT3RQMkdGNVhZQlQxUzdoUVFnbjdvL1dVakhPaUVJaFpRMWxVY2RTOVB4?=
 =?utf-8?B?bGtIeUU4TWVWeWZxTkZEVXlDVEhwcFpjeHpaU2JQd01QTnp0ZWIzSnh0VEho?=
 =?utf-8?B?VlBTMGVjcUUybHBwVjZmSkpDaWJiNGxKUEhUUFJ5YXdMSnAxRUE0VjRuVzB4?=
 =?utf-8?B?Rm1KdVl2UFUrNlRhNWxJTzdxWjlPcTZEOXJpTDFCSFptbmZON1cwT3lnWjVR?=
 =?utf-8?B?VW5wc3pVZGljd3pPSEFPL3k2aUt1MGFFeWs3YkphSGo5VGFvMzFtdz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f19255a-615e-4d47-b858-08df5464decf
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:20:32.3114
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yy62Jez3xsEIuIZtUgvikV0LLaWJwwGw8IWc2vMiicaQ0sI4+rzk90Ms208JDmb9d3UQnBmMkh3co8UZykBEyA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWXP265MB2519

On Sun Dec 6, 2026 at 7:31 PM GMT, Danilo Krummrich wrote:
> Expose SUPPORT_DRIVER_OVERRIDE on pci::Driver, defaulting to false.
>=20
> Commit 9472d33e3998 ("driver core: Disable driver overriding by
> default") introduced the support_driver_override flag for drivers to opt
> in to matching through driver_override.
>=20
> Upcoming VFIO drivers such as nova-vgpu will need this support to bind
> PCI devices through driver_override.
>=20
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

Reviewed-by: Gary Guo <gary@garyguo.net>

> ---
>  rust/kernel/pci.rs | 9 +++++++++
>  1 file changed, 9 insertions(+)

