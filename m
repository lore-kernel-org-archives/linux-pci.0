Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797034846;
	b=RTQiTt9GSV3W0pUWP3T8vu6C1ZYtEPXFY/bJjonyxQC+9wvX2YUAP4TCueg/W5oLeZ7Q
	 KOxUJNJeNs27fDv88HgSXkx+MSsEAl9WN4d1hv3GH8CQC0Q95gkzJc9a8HwHMUtYRGY6Q
	 Y7qDjkBB1Q+/YHb0WdLOdIB41EsNteifLbrNQVMuncB3HESMr0oUa9gz0iuxrWbpaDrfd
	 6JfEVHApEWQX6hp6cWxZDQDZTkLz2AxUYGF2RaMU9VEL2g/3+7wR0IzFdaYfCTSAC9Eq4
	 2p6XSQ86gL/V/EHVo7dCsi15mPf64Dq5M+qFCYWUtKZGN7VGvUmBtrbLrMBiv3XkZkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034846;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=pmYKtX4Qisx9U/gueLa0X5SE5EA+wJbSAE/WsVhKCiw=;
	b=1EO/Irs5rgS2gx1mc6nK/qKiRAHKcXCqqbohV9eaZyHGdKOysmKpreRTvhloehB5lfYp
	 FuVHOXBkLiM84WU4om49tV0tZjW0ODHT94LJj8CgrsAMI+AHXCV/BQgjV3ZqyOYNYX/Mm
	 pvA+5pc8cODXVHyRjmQMrCPyVcLS1R3i0e9mAQAGd+ojfIexukdOaW29CoWL8BEDseEaH
	 8D3icriD+Wvjs8TJXWcpozDqvY1LOBpJuC2T6sl7zDXS43Z0QdPtxNPW17krfj4YBzvS8
	 l3pqCEJMGlAenBJtAhhqimrceGT7g9ve/Rpntx0wSw54Xudov+mvS5tgXZsTnePQ3jA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=ZwS2ktYL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.32
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azolkn19010032.outbound.protection.outlook.com [52.103.10.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 163EF606A31A
	for <linux-pci@vger.kernel.org>; Sat, 12 Dec 2026 00:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 163EF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=ZwS2ktYL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I9uxsuUkeZ/alg2Tw3Isd123Wz1w2mjZUOGNLNMfA1ZhQQ9b9mLYs4xiMzJ5WpzQEIQtfYiRHVo2uZLYClKPeL+A7EiIhHOZ+62cOzWuxdd8JQylSoFgryaLNRykBTvaxrz+nTrpEZ1lZDnHLWC9PgG5Zf2f5mlwH0DloM26KNd+5D2hXP4QAN16xbh2swziZpNMrsT/tpJ6A45Hsxe/1ONEjUaIVlYvqtyT7DtD7JWRPCbRD8SHr+7xWwR9rFzMyN1kS2bG1S1bfDdzT7FsZ97RBQhJVwnqGEmq9rI4+S5jUyziZ+Beqz3hLcJ5Mq0heXmHrWsFfRi/uAAv6T25HQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pmYKtX4Qisx9U/gueLa0X5SE5EA+wJbSAE/WsVhKCiw=;
 b=LKRU8tiqcA3fvdht3HBDmx8LIKixwc2G2SydcsFSmyo/17cz6JuPzV3zBgl0Ug4ZlJoqTl7PTV5cA0xQZpNbNKrKTrDyvlBo05KKBd9NiMcjPqLek3q0p46T9AzWcPYKiGTVf/cxW86u2CMD5kqD8laJ3tweRxhdxuYzX7OrSK/YKWSaZSIRRMeXxWlRmXdL3GOZiB1+uxeaaC7rLlgvBMjXDpgboruvz0DmZpEXPQV4J4kX80TwazTBX2pkqv6wbtU2Gmazg2swyAoInSPzbKrlfxozT6dw8yg9tdgd7IuTS4Fs26TPmCrhEz02ZXQUiKvcA5E5DPHz+524DpwodQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pmYKtX4Qisx9U/gueLa0X5SE5EA+wJbSAE/WsVhKCiw=;
 b=ZwS2ktYL3135HxeBMiNucBcnMGs1S4byGcEI30KuGnZWZmj//sjnWXqQa2Ho2I0y31QBv9cJ5q6+lMNixUkUVJW7ccxnDIb+cmv5oULVjbaKTZjy++NbG1B0hjYrTrAzaI7+ZfaLV6ACyK+28TBqqqpzW0kaXh0189r2J8LYc1Dx8e5mfsRpfbDBJwT1ekVk+VGvZCrIGR67AoHWWwwf/m5OeccHz0IHEWMdk6p7LJbuOlN2Ml+tnZFYjYQkw8vDyBJY38uKDNVbMExmGA2FP9UZZ9I6K59J1B5aZqGjM1o5NLHQQQ8Cn08rI1oCG/G8KioxAttlLw61/L+WN4+Pkw==
Received: from MW4PR84MB3217.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:303:1e9::6)
 by CYXPR84MB3742.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:930:da::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Sat, 12 Dec
 2026 00:20:43 +0000
Received: from MW4PR84MB3217.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::9bc9:6c22:819f:2990]) by MW4PR84MB3217.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::9bc9:6c22:819f:2990%3]) with mapi id 15.21.0709.005; Sat, 12 Dec 2026
 00:20:43 +0000
From: ZHIYANG LI <misakalzy@outlook.com>
To: "sumanesh.samanta@broadcom.com" <sumanesh.samanta@broadcom.com>
CC: "shivasharan.srikanteshwara@broadcom.com"
	<shivasharan.srikanteshwara@broadcom.com>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>
Subject: PEX89000 write ordering across virtual switches
Thread-Topic: PEX89000 write ordering across virtual switches
Thread-Index: AQHdic3WKM/f/pKW2U2bTAeCDTIZ4g==
Date: Sat, 12 Dec 2026 00:20:43 +0000
Message-ID:
 <MW4PR84MB321752CE91645F8A7032FE80AF522@MW4PR84MB3217.NAMPRD84.PROD.OUTLOOK.COM>
Accept-Language: en-GB, en-US, zh-CN
Content-Language: en-GB
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR84MB3217:EE_|CYXPR84MB3742:EE_
x-ms-office365-filtering-correlation-id: 43ce702d-aef2-4a69-8878-08df57e5c2c4
x-microsoft-antispam:
 BCL:0;ARA:14566002|31061999003|51005399006|25010399006|24021099003|8062599012|8060799015|19110799012|25031999004|15080799012|15030799006|40105399003|102099032|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?dLG0qNqHBrVWcHGCYt86+QqsDTnTSBj+ODAeGWzz2EhILYryli4VqVlHj9?=
 =?iso-8859-1?Q?cxAOOm6INVu/kRHa4f+j1ZrEh5updr16Bg/BiP6/v1A3LBRZ1jj2CFj20A?=
 =?iso-8859-1?Q?LPQaws37vdwv0Arxyvu4YbM3mQcDFO5noEfqxeQHU69JR/i0rKnLjxMX0w?=
 =?iso-8859-1?Q?9aBG1vNSCZVrFvLLsomF284gKTiq+20LmYmvgmr2uT9CyCVstbh+f7zXty?=
 =?iso-8859-1?Q?p8OpAK4tdknGtf33C/iVhXKdfb3lPFzX/FslRtUgLmdaJGVHcSyJbFdcEM?=
 =?iso-8859-1?Q?gcQkztDjxXbj2ab+hL2gWbEdLcdJMo4gGDx/MExF65HT8ebi8VqQzZ01js?=
 =?iso-8859-1?Q?Eq2ep7lFyUQ+gMyHNqW8kMqRzU5lu4loSZPJN1P8PkAxNrT8BOY++hdqdt?=
 =?iso-8859-1?Q?+6zhseSInC5tqQgPdWTIYpYNA8j+teziGLTEL9GIVDMZoIHI0otpRmXAfT?=
 =?iso-8859-1?Q?qwN4CxwI383IaPSwMQIWN+sGrwY32x06nGh3MECFEFu7dXsIHUtNCLPDPt?=
 =?iso-8859-1?Q?dxFInmNoaZKGfJgiPK40i6qMPbj4jqKRAfWf3Mmjf+/VIEd6atH7UyT91t?=
 =?iso-8859-1?Q?6GG9Tw0HXlKGTnFIdPrrh5Sa4L+LWMi9p+WrzKt064kGP1f3zUL50ZlKHY?=
 =?iso-8859-1?Q?QFn57KskLhoP98hlwdUZuCLEgJ2z93UfTJgpRjnnDGu3upInUKgX4nyWpj?=
 =?iso-8859-1?Q?HU8yBGIKDT6RI1i7jr45RYrPLqTxjxkMLCOp7y4rkQ8RqCZaAp+RCqWqpv?=
 =?iso-8859-1?Q?hSXTv5YgFHCmG0dPquRWQYqez4+yHpcAJJ/NaqzW7uZsvFMirO1Ko5Imuo?=
 =?iso-8859-1?Q?Aivhz+5XaahWhaXadvMym/NP5XPYVab78QFbGxYUuwliuuFR3HQwfloOkL?=
 =?iso-8859-1?Q?sLFW/DJv26s1lk/Ll7o66P5ytQqPqYHRYR3SJ3W7SyfD6gfqKyvFi9upPe?=
 =?iso-8859-1?Q?PtVSXnrYlWwMKoLMFz/KU1lyjH15g7JPNDq9HaL700ApGhOppNb/HRcW1x?=
 =?iso-8859-1?Q?PD/ascCplxWcfspnaKoXTQL9VwwsqBFP9GYGcW?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?wsIejHhDTEAqDa+2UcaoX5sRfjdz85Ucm+HnCLEDzbXEItVbcEkLS+dEum?=
 =?iso-8859-1?Q?UVoPCTa3pAFQaEKpBcad8VBgbbLfggrA7kB82QDgM0vkeZBNMuuX1sa1dV?=
 =?iso-8859-1?Q?rsSym0rj9A7OFXuyQh/tucfze3ecTlbPjbyCj9QpMvpqy4XHK+MmcZaUdI?=
 =?iso-8859-1?Q?WK9w2lcoUsA09kcS8mZmRkWPL9UarvzNp3AcCjw281SuZ/46cvLHAcD1lk?=
 =?iso-8859-1?Q?x0vPmYkkYuQj7t7tVXKBW5wJDffFvf2kG3NjBE+jWk1Z8KT6R+sZiMFawU?=
 =?iso-8859-1?Q?7SdPVCHzzmnbhcCX6pALB9alnsrvU1Di5RmyY5M/M+OmHI0ynuT65U157b?=
 =?iso-8859-1?Q?gDK59p4hVVcttgHVBxqkJGh8y73weYZs1gCmyWteBoVcAzD4WtSr96dhCR?=
 =?iso-8859-1?Q?OBx3mzcLxcON9Cx5m1uDhgg7YJ2L39qC1TGTv0sABsWpiWx5KnCw6kOaIv?=
 =?iso-8859-1?Q?pX6B7bevbG1X9apuK3NsnIj0D5iLGB9F7ZdS//8b1kOr6hQS0wCdLU3+7/?=
 =?iso-8859-1?Q?mTPFu8pb6kdbXQLLQEUC7VKglWhNl0J1jBWkfKZ8W6dqFBaIVeFiio7RHB?=
 =?iso-8859-1?Q?C7dPrwJkznB+41AJsVP1WvA67uYf2zXQSkdadPqJRLRxuK8clXgltOHmja?=
 =?iso-8859-1?Q?yEURKJa7clTRCEVv6lUHIWZyGKaGCGR5baZwBWuY2Z5ikjb/jmyizH/Po8?=
 =?iso-8859-1?Q?Ms/GGcmewYSPocQqsxTwQzxGhKMbjKp7dXDLBynoDBkcmz6aSg83w65asS?=
 =?iso-8859-1?Q?27Nr97x9yJpSPWK2lRDZGsbuKK4s9+qhZ7iak0KoIiuBO39i6IQMJd8XA0?=
 =?iso-8859-1?Q?f2SJwSGNkJqLNmvE3eSOF4AbKLo1DyIuyrmoSiEHiQsv2rhi5fmD3Wm9vM?=
 =?iso-8859-1?Q?EG0NBF3mMGe+32+RQ14jY2E3oaLs7gpQ/COvZcWeLlW+UE5OxrJ+4UdZD6?=
 =?iso-8859-1?Q?gcASdaN6rUPzdc0+GcKxsAyduP/opQpVapr3vwjoaR+KCUWoI8fBE+CS3J?=
 =?iso-8859-1?Q?yWt/1CwSByBeoIED9lWC0ludb5iQeLkIWMdTBfwwbnFU322Oqs7PAITZ5z?=
 =?iso-8859-1?Q?wOcNo/V+9tCQVRVaQ0LAWYcqYbojwvvzvRB9h3CjfuUAmj+8Rl9mhkWIbU?=
 =?iso-8859-1?Q?PywxTldX8UJ/4Ojs2ImkFLTH9ZHK/E9Lrt2UGrA/jgWWZ1JSI9MKHPNLLG?=
 =?iso-8859-1?Q?sN1yO1QwWI8IulJ8w9OAFRMoHtUtBqUKpZYTRu0cGQyxQQAyJsI9bhwGFA?=
 =?iso-8859-1?Q?ozcIo8BKenrB/OfIZZBYBd1dlgGQh2LL2pMzQKsv4uLmp37ql7jsawgAXb?=
 =?iso-8859-1?Q?k8zkpj8OPUg3IHmL2dcSmlh1oHXVexewVTfF0rAQQWwDWYZBSKY3ZWUUWh?=
 =?iso-8859-1?Q?nOWnbsqI2lohlmoRXI+FvPMPwhoHseOTtElaH6EiZfQaxw3Mx6AFQ=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR84MB3217.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 43ce702d-aef2-4a69-8878-08df57e5c2c4
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 00:20:43.6631
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR84MB3742

Hi Sumanesh,=0A=
=0A=
I'm trying to understand the ordering guarantees software can rely on when =
using P2P paths across virtual switches in a PEX89000.=0A=
=0A=
Suppose one ingress port receives Memory Writes W1 followed by W2, with the=
 same Requester ID and Traffic Class, and RO=3D0 and IDO=3D0. Their destina=
tion egress ports belong to different virtual switches within the same phys=
ical chip.=0A=
=0A=
Is W1-before-W2 forwarding order preserved? If W1 is blocked by backpressur=
e before reaching its destination egress port, must W2 wait, or may it proc=
eed to its own egress port?=0A=
=0A=
A clarification or a reference to the relevant documentation would be helpf=
ul.=0A=
=0A=
Thanks,=0A=
Zhiyang Li=
