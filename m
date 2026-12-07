Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.96.102
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796649911;
	b=Ss3Ek7/Ez8hsuvwSR8xGe/bpDHWKlD7IKp7fzxonkPpI39dBoPrEMwS1KJjVBJH1XBBG
	 3xygwF9I2IhHnzNjke6pOSs46mOTB9IAhIVJySgRi0y+t7Ch+UebAmB+OWAisYUKpGpAz
	 5q14KN7Z2igCJi788SYI/vGW96WG8QL4cIpqmuum+95TT49elcgh5PENKnnniDtuc/C7Z
	 gqc6HMV5n8o5v1d2DmXuaI5v8LGQUDQz3FHU2cqvK/i/Gjr2ZibP1T2cxMlGAm3V6TU5O
	 +X3K0B/oQyF3U77LiKUP5RGG5wcaG2eYuEO1nQE8+e2fJB0iPzaGXyWzzWY5N4wUCjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649911;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=DtpJpa0AmswWI4G0YtmOygn5Yb4IYGLj6L9F+EZePXc=;
	b=mI4eQLjzHEAd+EVth9Fn0+R01ekZrKG0FWNEwT/AspUchn0+UwAdfTYMD4Rs17ylXkyg
	 Mc9gtJqcCPcVirnoxGiVN82X0FA2XHahaYO+3CqGHqCJ6UR1Nu3S5g/YDaxpGhIyMlCSn
	 TpIUWXr6oFZGXSgPaB7ftga29X/JaDeSIhc0LmhjVJ7OtKYANGEk4zJwPGoUX/X83mwRd
	 11bjC2sBE/KN3uwYhv9qqPw2FyGdaujVLYzfCD2L+dM4JJvjirf9MjViNhhpMHSYXFU+2
	 TKd88FVD+bqi6zOuBlAOhZTZdqvkjUxmNX9crZNvGWyM6BL5s4moSv51080Vyfbg7bQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=LEWdquIg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.96.102
Received: from LO0P265CU003.outbound.protection.outlook.com (mail-uksouthazon11022102.outbound.protection.outlook.com [52.101.96.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0432E606A31F;
	Mon,  7 Dec 2026 13:25:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0432E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=LEWdquIg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Tm+ruLSfVygayrgitGtyhHsUS7/WYWYeh0W6kOUssdJiSRsuUh/4FQcT8EgS4m1UpA86n5+kuxyT4Fc0zeNNTsJxpLH0ZKOy9r/ow3XsbsHBdB1qvVaMU7G5c5eN6Phi/ADuQ5PEbM08vHgXazyfv8H5HELqXD+1hZEWbDYQSWTBsrdxru+CtG8MD3KZZwuzS4Kgm2TNw8fRK3PoiHiJ7ZVFCx0EeftMaqyvzxL4/1ENgtyeUgXtaREK07+FrRqI4YSRyt380+Salj3T3X4Ht/pE5Zl04QXbbCEbbcM4Dmao6jhfMlL7BubOiuXKHyGCmJMNjk/D/XxyMK+VNKS8hQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DtpJpa0AmswWI4G0YtmOygn5Yb4IYGLj6L9F+EZePXc=;
 b=h8wlVoDhEj+YHJrtOqgC/HzFIL/H14jYsMbMD3fdUBWFmVrwDb5yvnMEprAkua6hpMtiftsagWriIF5YSkzQ765ZxoAE9gBURSBIr5upLBwDkp0HtLjoxSSNY35PQrOfwa85WB6BcAUFTmD7Qj1+6fGlwzHqyngx72mFZKMyHDflcreSW/MLNXX1aj6lTZjwKl1AQO5+lJf0BVhJgDCFlpHflYSSXurvluTFk543ijJgr07UvVXN5aSsBhAdsrzuyKy0weZIOAlbACfbLWidpJEIfTxwcAXBizYa5H7DdCzUoEvBvXxYzLYZOU8cvYXoOf+SiUTth32BAjp51Vn6hg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DtpJpa0AmswWI4G0YtmOygn5Yb4IYGLj6L9F+EZePXc=;
 b=LEWdquIgWssfjcN5QJpU5GOzfrEN7CqytFrxHQnfT2pEB0UI/614+LQYaILp4nYzbjbEpbJROZraLiqgXgop7ovB9oKfGLQeBzH1IULSlTw9UVGtwZHdRaD+jRqOZIO6PE+eKR1yLG2qwOl7sPRvB7CWpRnGzky37aHCQN9JzqQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CWXP265MB1863.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:3b::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 13:25:06 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:25:06 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 13:25:05 +0000
Message-Id: <DNEJ8K4QVLXI.2Y83XEKYTT2X0@garyguo.net>
Subject: Re: [PATCH 0/7] rust: treewide: remove driver unbind callbacks
From: "Gary Guo" <gary@garyguo.net>
To: "Danilo Krummrich" <dakr@kernel.org>, "Gary Guo" <gary@garyguo.net>
Cc: <gregkh@linuxfoundation.org>, <rafael@kernel.org>, <johan@kernel.org>,
 <david.m.ertman@intel.com>, <iweiny@kernel.org>, <leon@kernel.org>,
 <ojeda@kernel.org>, <boqun@kernel.org>, <bjorn3_gh@protonmail.com>,
 <lossin@kernel.org>, <a.hindborg@kernel.org>, <aliceryhl@google.com>,
 <tmgross@umich.edu>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <acourbot@nvidia.com>, <work@onurozkan.dev>, <igor.korotin@linux.dev>,
 <bhelgaas@google.com>, <kwilczynski@kernel.org>, <markus.probst@posteo.de>,
 <driver-core@lists.linux.dev>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-pci@vger.kernel.org>,
 <linux-serial@vger.kernel.org>, <linux-usb@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261112005455.1224352-1-dakr@kernel.org>
 <DMT4Y6N50BGG.3IEM84MO461ZY@garyguo.net>
 <DMTB44YUT8RP.1TL0XPUEC4H6J@kernel.org>
In-Reply-To: <DMTB44YUT8RP.1TL0XPUEC4H6J@kernel.org>
X-ClientProxiedBy: LO4P265CA0148.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2c7::12) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CWXP265MB1863:EE_
X-MS-Office365-Filtering-Correlation-Id: ab72ed87-0cfe-467b-9663-08df54658210
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|10070799003|23010399003|366016|1800799024|376014|10067099003|261021135927099003|56012099006|261028144727099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261026121527099003|261102123227099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	lhV3abUatX7WXx0cQYcTUXZceoWo77Pbjdaw0j8+Vfbaf+LY2vehYT2xnOEE3TM7O8fAObmoTaVYD1TA97HtyPNHCvMEBbm92GYR+LyQ9Z0niB0LyPukwK0DmFk+F52GbR9uF2RB0fMv4mjfk9zphT3j+1R0Dns1uFVPbI+hOgWQM0D8RhOTloKb5RBU8Lc9jqMSJ3EksD73qsYi48Mf1jLgJieRCOixUUa2nP5A0kXZGvpAQAFIMjLVxwnsnRllZiJT69HiH7j7/uX12wQkWT99rRi+IWBAZcyiuyhjmw5lVL0c4OE5fTxeLxrACUmNAaUaZKKBgCP9JXlhipmQ3QQYYkdH0+aFkREmRuD5HtN+hAEl1pWuq1pnoZlConweru28cj9Q5NlNqXUh9JXOOlZ47rZhBSkMOF1K1mYaZX6liYXP7RDzDQubk6YZveOAY99SUi4h86T11DXQSpYMvIBRlXz3PDm97/RuT2ob5k5FOM6VV+cwM334dYaZXFEHKuJIx+zR8k59I8p/tgZAFpuyvFFAR+VllomGQsoD+u09nMB2eF5ZZKSywN75kOBWsuMGE2IVgrYy9liUHBeaz8YsfN9Xl4s1dVujGbzB5d38O4i9eKL8/fBDKarS+YcOb1atqVfDth2H5AnsZM010nORp4XwjZru3JGm+79O8c8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(10070799003)(23010399003)(366016)(1800799024)(376014)(10067099003)(261021135927099003)(56012099006)(261028144727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261026121527099003)(261102123227099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?V0ZnUVpqazlnSDYvbU1pTVlSaDZVMkExdkhNVTlQQTl4WUtWSWR4TVp3K01C?=
 =?utf-8?B?c2JFdXJkNnhPMWg1QnMxeTlyNS9POGt2WFRDaXlpM1l4dWxkYTFkTVFmK3Na?=
 =?utf-8?B?MjJKMUR0WXQ3Q3BJdFNOeFVpTXlJWFRaVTBQSC9la21udXpVMHBnbEVpbnVX?=
 =?utf-8?B?VWhzRFRUY0tjSG8rdk1hRnpQWWNhTmJOY3UyMEtRQ3Z3UUk0OHh2QThXUG9Q?=
 =?utf-8?B?aDh2SDUxbWx1c011VlQyT3F2dG5ZRXVjakNZbU0xdEJGRHZYeFVGVkxuZWFu?=
 =?utf-8?B?WUZGT3BBVitzMFBPN21CUnBSWURvV1I4c1Ivd01URmJDY1ZTeDhlbWRrZnZN?=
 =?utf-8?B?WXZtUitOelFlZjZ1K2pMTk81ZU0xdVVjQjlweWl1enNrd3VCRUJDWHg2d09p?=
 =?utf-8?B?andBeTVUZXZNWHYwMmhVeUtpZlNYdzlwNk9lQzY3RXpZK25EOEhteWhpaVdq?=
 =?utf-8?B?aXB3anV6UHJCQ2RNQ1RvT2VkNUQ5OWVESjJtam93eDZEUnh5Um0wOEF0cWV0?=
 =?utf-8?B?QXZDWWZVNWlkTndxdFBvWGpML2IvRThXZms1WnNuMnlDYWlTbWltM0pveGFY?=
 =?utf-8?B?Ymh0dG0wODlHSnQvZFNuMDBscUhOYVhYMHo4dVovSWlMa2VJWXJINFNweDRG?=
 =?utf-8?B?ZXFlZW8rZnNza3lVU1pJS2JVbUF1YTBXUGM5dnJXQ2V1MXJRNkMwb00yNmN1?=
 =?utf-8?B?OC9xK2ZNTHVEYnJ6WFc0RmJOQ3FWMzZyY28wVjB1dVlIZ2lVa1crQnBIbm9X?=
 =?utf-8?B?V2RPeXRmaitqUUgvcStMQ2JaK0VQNyttMWdqSEFzRWZ4ZmJLWU9IcTZNVEN2?=
 =?utf-8?B?eXg4NXdaSkhQUitpb1lCV1VVV2twbjFxZFRxV3dPYm52a3A0UHZPbzNNazRK?=
 =?utf-8?B?c0tmSks1c1ZqNHdsVW9yYmNOb2QvSnJXRmlCbWs2Y09DK1FXTDd0ZVJpOGtu?=
 =?utf-8?B?a3ZvbE5RR2syMnRDckwyQkdQWkNCUE9mWGpyaGZmL3BvMjYrY2h5RnVDU2Zq?=
 =?utf-8?B?ckZjTXhCN2JNWEJKcW01VVdGMXpoWithSngrS0wvUmlIWWhqdXROaXl1UkxQ?=
 =?utf-8?B?Q2IyWit6K1k0U08xa2hRbHREeDFWaUo0YzZlb2JhNWZFQWh5dXNiaEVoeEVX?=
 =?utf-8?B?OUFjTlpCdDRvcmwra2FaczMrUnVQQ1JjbXYxakd1VGdweEJveUM3ZkJNSTYr?=
 =?utf-8?B?Q3Q0eFMvREVidmJBWkJmNnFjYjdmbXhyRVkzTCtTMGdvc0xZQ0o3S21aTmRB?=
 =?utf-8?B?WHVuYkN4L29CZktPcm8vM21NWVhvbzVPZ0pyZ2d5bmlkYVdOUk9VRmp6TXFY?=
 =?utf-8?B?RjZOV1htRERYTVpMQzBQV1dzZnlVV01KbVlmdTlaN0N2Y0NISFJFWUJJSmto?=
 =?utf-8?B?NEN3Rm8xYjh5SHhXcXJDdkRIRUhzMjZiT09xbDhjZzlmMVU3aUhrOUN6QWZW?=
 =?utf-8?B?cFdtdWJ4N2FkR1NQTG8xUFRMa2wwZjhzajQ3Z0NrR0NXdWRnY2xRZ2hvSHhR?=
 =?utf-8?B?ZjZmeDM2K3AySzVhbXdDcVlFenJtaFBDeDZBV3YvMWJZeU4rbWY5bVpuMmVI?=
 =?utf-8?B?Sm8xWHRRWlp4T2RCSjJUWmY1WXluMCt3bCtVV21ZQWEzMXNDRkJIT0RtQ3Fy?=
 =?utf-8?B?TEpPamtFVzgvVGhyYUZ5QXcwVGhyVnZjRDZJejV0a2ZiZC9ienFWOFNsZzRw?=
 =?utf-8?B?Z3AwWTkralZvczBUQnpEMnRIc255ODZsaStINk5kOWo5ZVFqYkJ0dFdMNEsr?=
 =?utf-8?B?WmEwZnJjcTJBWERCWDdnYkM3RWVqZGZMZHZUaW1xVzNpRmNLUG9uK0VVVjBI?=
 =?utf-8?B?ZDU0T3BvbzNjU09hYzQ2a0dOV0F3NmZsL2RscWFzY1czOXQydUJkUEVLY3d4?=
 =?utf-8?B?K1FDVi9YYWxQVm9SL3p2b05oODFQUjdTUnJvcHZIMW9aL2Rjc01FNndmUXlW?=
 =?utf-8?B?RG5JZ2dVdVpMQU0ycXMyRzRtb2g2MGo4NFRYYWVpVGlnNHlacDNiaHFtYXFr?=
 =?utf-8?B?WWhjK0JjeGIzOXdkdUpnNldzVHdoNGNTbm11c1JSTVBkbExXV2lHRjFXcjJ4?=
 =?utf-8?B?N0NoZGViamVqdnVEWng4K1ZwME1adjJmRVJJVDk4aDl4Q2JxSmNKMTh3Nis2?=
 =?utf-8?B?d0hJTEU1TzN0OVFLbkVVSnRYWHNaRmtHQUhTSnpOd1doS3JKSWpDaGV6N1ly?=
 =?utf-8?B?T3N3cnVic3VtaHU1MUZUT0d5T3I3ajYzWjFlYnA0YnM5TlBSekVOQ3hrczAz?=
 =?utf-8?B?OHBkTjJFQjdtdHVIODhCNjQ0QWRTLzhxSHZ0ZXBLcjh4cGlEUmhsVXY2VS9i?=
 =?utf-8?B?akN3UXMzaDdadmFZVG4vQkIrVElHUkNaaEJqRG1xNDZJZC9OUU9LUT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: ab72ed87-0cfe-467b-9663-08df54658210
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:25:06.1850
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: J4vgsqz5gKZvkKntGaRiNSAiTmoOEWpn4CpPJy5SeSFEM827diNo9jBFEGx4T7zdiU8lofxEvcnaKcscrE+VIQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWXP265MB1863

On Thu Nov 12, 2026 at 2:37 PM GMT, Danilo Krummrich wrote:
> On Thu Nov 12, 2026 at 10:47 AM CET, Gary Guo wrote:
>> On Thu Nov 12, 2026 at 12:52 AM GMT, Danilo Krummrich wrote:
>>> The driver model uses native Rust lifetimes, allowing driver data to
>>> retain device resources and a bound device reference for use in its
>>> destructor. Separate teardown callbacks are therefore no longer needed.
>>>
>>> Remove unbind() from the PCI, platform, auxiliary, serdev and I2C drive=
r
>>> traits, and disconnect() from the USB driver trait. Move the affected
>>> sample teardown into destructors and update the driver documentation.
>>
>> unbind() has the `Device<Core>` state, which the destructor won't be abl=
e to
>> get. Are we sure we won't need it in the future?
>
> Yeah, unbind() was only ever meant to provide a Device<Bound>, so drivers=
 could
> access device resources (such as I/O memory) to communicate with the devi=
ce for
> teardown.

Ok.

Reviewed-by: Gary Guo <gary@garyguo.net>
