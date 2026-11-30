Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079898;
	b=CJkRaUZPA4QNPyN6e3F+ok9Jue+NFjk019PGKjx5t8IptDlNx5vkMez3pywJCGZ+3w0R
	 jY3ULLIo7Qf3bAjcCidjCx164mJpurUnQN91bTHgKUZunoOReSc66Ugw+JWhmnW8fcM68
	 LwfvMwa3t8qTJ7Dy0Bbj4rFQSTWJ5wA2CfbngagWHbGd1SF2I3BV0JiEhW3cBgLnML5Ld
	 8F8FmX0oVD5gsj71eTe+zdbYM2O9h9BJ5qESLpro1iDCsc/wrlje5+Q4C7G1TOXFWK6eg
	 9ILyvjpXW+odAoDF56nlA/k0vMdUoBM+dKBI+IqcsIG/VrgjmPxwDbDxEbHEqenz9dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079898;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Cc:Subject:
	 From:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=1VJHRk611i0We77249NDkG3vtfRgNV4JPd/oHE7cnd0=;
	b=iB42407Gxo0yVKBjGEXXM21KFR0mDqNkB2Z6BKFP9LI9qIxLkPsA0WxQCze/KbW0qe4Q
	 cIyuBrerRsYpsJ5cq8wxgcgGL94oYL8j3cQzJ62h6xIVmkmtoMZ9Bj2ElkO5cZMciM87R
	 EyvIWJ4bSMv4mYebU4T/Zr8iITbkqd7x4P3bknmZwr9hojiTsq6NpZ4140jg3DE71aGrE
	 DwBUgKC49l/FajDk/Q+02viC1w4+xq8UXmgBZ8WQ0GAXm05rRD7ZJqMSS9NCTaa5SOX79
	 0uLVN6sFE2uKmXZGo/uoZk6y8smSL3lHwo4ZItGul4jxtQPFAVvTl5PQ0b65ajRSYdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XUOx4ZKS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.31
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012031.outbound.protection.outlook.com [52.101.53.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 637F9606A31A;
	Mon, 30 Nov 2026 23:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 637F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XUOx4ZKS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JuWCHvuJHNCxGZOR2CW2t5Pf6FT2dQu2Hu6WmvKbPJyNbKoXuIXhDDQxtPGJykrTD1R0m7oUckyHojdjvTuOR0AmIXj10D09lZIgspHh9FV1tw9WuFGcm2pFaFOQCIL9WBKCH6M+RCR3uJlfa62FhHlPDAdqgHSdCAWQ/a1htdjOlagugU3hn43b0/QEDRFe45CWAnBmYtapN5X0eZ6hkbm88yl/ld7Hh5g9ub7y0yLTJCSTKzmRmKGegkCgKdzCu637jpxr/ZXZ1PaTL9jz/OLZFFsRyZXCb2uoL3+DALLTc20tky/T3c1iqpppu4AeYtsA7z1DS0/8GL6IRAlLjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1VJHRk611i0We77249NDkG3vtfRgNV4JPd/oHE7cnd0=;
 b=rGRd+AHLBI7mbX25B5nRZUf5QQbi/xPyhALNdTuoteJnZUWfx6jbvm4dcAPB5oNZn1qnF7cTbO95ZztzBhYrP6zI3HRVS/6t62ZEmYW9xwMG5WYcn1pjEB9fphDx+vNMspVN+VR/Cb3dD9yc1nt/MLx/TTLxe+4/odWqNY695IiY1XlV0BmXKLXl+//wxcenemsSGZuisaJ86m5h8Apq8Er00WyfsA7gBggWwo8Mx3T/hhhNUTIgvm1qwJGu6APQSZW3jHKaqvk0XDuUaJehiK8f2cS80i8ZLGumNPAT3LzWsVXa73xXxfiOVMnAHmnuOsyNAOcHjww3m4hRYc3GAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1VJHRk611i0We77249NDkG3vtfRgNV4JPd/oHE7cnd0=;
 b=XUOx4ZKS3iMDprZXHDr8yyqIB6jxX/+6H3KX7efO3+EuWoOmE7xj+BMZK9kw/51qw9WbA8I+aBsSrs6lLGRiUh2AXu37t5cskc/reBoovqRtKagprWNzPYOkqF20Zgc4UEJeQRJ03idA3zwPkt/VuE6BtIiBPAzomiYkWZr/+9YPt6F4LcmlW07QN51w2WewH7hqd2L748DRkqmdtN+C0U+3Eoe50A6knecupeNpV5sPUmYWYaq4OGxmTNoTyc+Rvo1bViHEWYiGB3oOuWTd4KvbHp3Ip1H/2QrYnlUIBeH9PyNl2wOhRNeYBUN45DdZ58ZyvuLtF5H3u3SYlxy9JQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CYXPR12MB9318.namprd12.prod.outlook.com (2603:10b6:930:de::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 23:04:53 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Mon, 30 Nov 2026
 23:04:52 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 08:04:45 +0900
Message-Id: <DN8X6KGMDH8M.3CRJSLIX8SLRS@nvidia.com>
To: "Gary Guo" <gary@kernel.org>
Cc: "Yury Norov" <yury.norov@gmail.com>, "Miguel Ojeda" <ojeda@kernel.org>,
 "Boqun Feng" <boqun@kernel.org>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>,
 "Trevor Gross" <tmgross@umich.edu>, "Danilo Krummrich" <dakr@kernel.org>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 "Bjorn Helgaas" <bhelgaas@google.com>,
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 <rust-for-linux@vger.kernel.org>, <linux-pci@vger.kernel.org>, "Gary Guo"
 <gary@garyguo.net>
Subject: Re: [PATCH] rust: num: remove narrowing `uX_into_uY` functions
From: "Alexandre Courbot" <acourbot@nvidia.com>
References: <20261130-dev-num-v1-1-a1b907bfd440@garyguo.net>
In-Reply-To: <20261130-dev-num-v1-1-a1b907bfd440@garyguo.net>
X-ClientProxiedBy: TYCP301CA0071.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:7d::18) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CYXPR12MB9318:EE_
X-MS-Office365-Filtering-Correlation-Id: db002a31-877e-41d4-850f-08df4f36579f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|7416014|376014|10070799003|23010399003|10067099003|56012099006|11063799006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	xQDOX/BGOCjfzcFNH/bmRjIebnQ0J8otla5odXOJ10B1d3y/6lOMuk6KATr/0ROAYzV0Jlc5vM6OgmDbJHHPsvMJ5/NWn8Hos8EsA/oIWa23oZ2N8rFMjUc9KKaXd8Zd3feaVx1wpbb0DFqaNfeoKMU142fr4LyRfGRR/gI1y0F595SpqccCyCXIojjojzDft15mAzA0xn6Li0fxNDu4fUKwHsqssMwHqVi0zJkEHfeNgsM7qiSGRujnZ26myyLt7Y4HOHkzbJHBnpjglJrI/LHKD1JVKtaMkXLcHf6CXgnrXbD/4zylQE1W5UOH0R2YsnVJDT8hXjJAEm6LBjFrTjHTDM7pW1jI3cwEFByquSQGDBp2ChGJ2yEjLdiZkhKlkm0TKpvVQHPgO2UgCE8XySaYm5Vzzxy/SS7a4io0xdj1jjHs2ABfpjPrlQT1pAECsaKAeTWkJvk+ngD0WObg4IwnG5tnwzAz7qYqq6vcMjnsTjyjbe8a/+EY+2xt/+Dr2JuZisr/ZIV47JAz/YUnPHmgyMPfIYeJ6e4YadSeHAPW2Z1ivfTEhDncjjCXKUC01ZCbNRSjq26GCz0I1MFHmfMuLv5sYQNgIWh0RBbadDYnXpo5jWXC+4rAsxP5aZVv0v9UACNfyZs6Yviqi7Kg+i6UhQ6WKER9Tfq2tkkLHbk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(10070799003)(23010399003)(10067099003)(56012099006)(11063799006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?L2EyT0tXTkFKRGtsWGk3ZDZabXF0SzFQQS9CU3cwWXF5MjZhR1NmTnBtdmRz?=
 =?utf-8?B?SUgrYjVpZDlnakp2RUFXZ3FiRUhEaDcxSmMycXB1QlpSOVhXVjBLWW9SNVlJ?=
 =?utf-8?B?NWh5L1pJZXFMYWNsbWtGYmZOVGU4QUNNcENoUElPM0N2WVBJQm1YeFJWMFZD?=
 =?utf-8?B?N3Bvc0ptR2J3Rm9JZExsMUZCY0RHZ1pya0VkSHhRV1NzL1FycVZxbmJCNmE5?=
 =?utf-8?B?SkRIaEZkNDFrNFVrclhaY1d0bmRqTVY1dXdxWVptN0dXYUJWRVl2c01UN3U0?=
 =?utf-8?B?TGVycHYvWWI1MzNRRjludndkaEtISFovVFNRVk5sMmFZdHAxSGRmblBhUGs2?=
 =?utf-8?B?cUdnSVNwRE94dDJJa3hYRmhEek9DdEVtNGI3MTJWOGJ4Q2doNXlXZm0vV2NW?=
 =?utf-8?B?eFlNeUJrcG9XTmo4TUtrOWFob1pqakplcm5TYTl2REFOWVhObFBDOCtGVXFk?=
 =?utf-8?B?N25IQzZoR2pNZzgxdEJ4V092cDNZa2RhL0lVSVg0dW55dEcwNFQ4UXVyWGdk?=
 =?utf-8?B?VnFBK2xZUEprRjhrWXVGRHB0L3ZmeVMxTWxVZGg0Tm1aOGVDWERiTjl3THZK?=
 =?utf-8?B?NElFMzhibWJPK0VPYnYyT3NnaHd0akhENEVPbFR0TW01bmhwYUxMRk5pZjYy?=
 =?utf-8?B?MDRRWng2QUY5QnZleGFmT3dWdGs3allNMC81aFVUTFhqeE4wcHFabEdCL29E?=
 =?utf-8?B?R1N5UGFSU1BhUm5zcXBvY3R5WndyT2lvQWprK2hQR3FjU081RTU1c05xQ1FW?=
 =?utf-8?B?eDdTTkE0Ry9CbHZqeFQ2TGZBVEVWdm4xZ2tzTGtleVhXVm1ZaEowK1ArYUxv?=
 =?utf-8?B?MmNzZWVhRHV1UXhjaTNaR3NSOWQ2WXF4R1pIOTJvVGIvZTJsNzBNMlJIMTIz?=
 =?utf-8?B?cVlMcC9GZ1hYL2MrY2JsVVJRZFBVK2IrdDlJbmxvS1B6eHJCVnZMUUVma3ZP?=
 =?utf-8?B?SkN2cGdxZkgrQjF6VlBsRlhYcTNaTXhSUUtqMUhhSXpFSXQxM3FPMnA5L0RJ?=
 =?utf-8?B?SC9NSnRSZkhOMlE2T0s2bkZ3eVRwcGNpYzlKSm9MdTVTWFRnTGEwYm5xbVYz?=
 =?utf-8?B?OG1Ic0ljWkRxeXZpNngzSEZaVFd0ZHVXOXEwUS9Ddnk2QmhtdG5UMXF6a2kz?=
 =?utf-8?B?QWU5cWEyb0pTd3MxVW9vRy9FelhRL1BaZDJTajk2N0VRakIxR1Q1bFhoRnZK?=
 =?utf-8?B?cGk3cmdzVUFPbzBnakdOVzFRdkt5b0ZqQmhtOWUyak1Nc3orMUlXd2QvbnZG?=
 =?utf-8?B?WTFjQ1RYWmhFSWVnY2Zxa2lrUTNLOE9sWEVrZXRIbGhiWmozSjRweXhaV2o0?=
 =?utf-8?B?YWdIeGgvVFdRbi9namk0QWVBNnVvSU5FZXpkWlNiTEZiSllyaFlrZFJvMHZk?=
 =?utf-8?B?cHhvQTlhVUt5emJRYU5ERXZLUVNEWEo5V08rMVIxeFBnVUFvNDEzc0Z6NVE3?=
 =?utf-8?B?RG1DcjBkdEg1MysvNlFYV3BqMjcxaGxHVkZsNG01WDNQWWE0SGJsU0w2Q3Ux?=
 =?utf-8?B?cVNlYjBkSm9VMUZZNkIzcEtTRGlEcWVQcFlpVDhqN2Q1Rzc3aFZ1YlNxenZC?=
 =?utf-8?B?eHV3VlFxYWJRdkFMK3pZdmpLL2NSZXZac2hnSmVhT3RrRUR4SlZvNDk1MkJn?=
 =?utf-8?B?YzN4Q2tLckJncmNsTkgxdnJjaDZHTTJ4ZkhaNEJ3UWVQZi9JRFNFcDk2bElI?=
 =?utf-8?B?bUVJV2hyTWFhUDhENGVTRW1TTEdFTlFiNGh2QmhHN2lGSlZHNkpFbU5GUUZT?=
 =?utf-8?B?aGRjSW1KL1hpRHhPU0szc1dMdUNibEgxMldjYXBPdTNaTU5ORkJHdkVBS0F0?=
 =?utf-8?B?VVlCaldZTlE1OHlSVnV3ZjhWUHRwZW5OZ1FWeTdJOFlXbmtFU0FDcGc1Q25N?=
 =?utf-8?B?UVBMMGo5K3gyb3dBeCtmSURzdHM4WXNuS3JGT1pVQTR1NmFSQlVTZmROUVUy?=
 =?utf-8?B?WXRVQTBHeFlsYllqd0lPeHlkSDNjWldTZ0hHbmhKS1ZRdjgxamZ0YVhvNi9m?=
 =?utf-8?B?VWprenc0VzhYNnlKaXVlSW9raDg2TjR6dWNySWNIU1ZHNGNZWldySXBCcTkz?=
 =?utf-8?B?emR6NTcvK3pqK0VGUlRPemdwZGkvRUtLZkRPeDFBeXp0dEpFQS9mOHRGV0lp?=
 =?utf-8?B?OFRvczBudVpacmpEckFkcW9LL2FDTjFQcHJsazNKTFFRTkM2MUdUOVkxQWc2?=
 =?utf-8?B?UjJFWnE3SlRTeVFyclRMdHJjODNvcHRyYzFPTVZIYW84elZtTVJxdE1PaWRq?=
 =?utf-8?B?cFpFRVJxR0hEVjd0NE5DbFdkeEtadU1TcjF5bEgzbThRaEFUWGFYRnZ2SElr?=
 =?utf-8?B?ZzJmdkpaaWZtRTIyRjBnU1N3eFhraGI1UlBiYWpFRVVta1dJeDRRLzMrYXVP?=
 =?utf-8?Q?v4CbKalIZyKOCfxwOzvTTBDoJn/82H+cP6oisdKkynExk?=
X-MS-Exchange-AntiSpam-MessageData-1: hp8Dlp2wna3GRg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: db002a31-877e-41d4-850f-08df4f36579f
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 23:04:52.9159
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PizoRCKqSDnMBUvFJgdA5qf9i/N3ZJ9ePph8JK/zdqWOp22KHbkcEJME7r4EKmhMP8fFzZGCp6tBR3zITAjjXA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR12MB9318

On Mon Nov 30, 2026 at 11:18 PM JST, Gary Guo wrote:
> From: Gary Guo <gary@garyguo.net>
>
> Their functionality has been superseded by the `cv!` macro. Thus remove
> them.
>
> Signed-off-by: Gary Guo <gary@garyguo.net>

Acked-by: Alexandre Courbot <acourbot@nvidia.com>
