Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797927143;
	b=F8DAuZIsxuHypKtyqrZ4QGPUL9TctwcCPubmIHqBIkTeYlYwzrWkUjo/jwndSx/Woj+i
	 ck1xgk2XTVLAoJiuUUp5/lVWiWNXht+tTzzLBc6Xasmt9FQ/A+X5g+VhempxOQnRtvz7Q
	 rum//013bvNWzHtIW7ihJuE0muzHtqfT3hw70oGXK8p7BR9nkf2/7IMsf7x5xuOwE5XSV
	 hMWU83mDW0bBQx//cxG1nOdSyX4Wua70ooU4Ib4A2I4GlSRJZnfSI3KVhBbDXZJEcvtx0
	 6U7wrVRO+UXZFfzYZxg+nGKoweyrY3W8pL1UulYHH/yyBGVHBje/+Tx5QnEjMs82MPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927143;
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
	bh=J5Qx8L2fZaBHsq7zmcLJFie7DKPx1Z/nhwf1XfoLngM=;
	b=XYYkYe2C7vSlnUO/Y+qYkXvgcjD4J/q9Z6w4083GGHTnFqGqJ/JPFA1Hg/3G/i/EpMn8
	 2EaSrJzBJ9h6qGQD80/3NiOlV4I0QT6Kxmz4n/Ewjrz/TCWQXWdh1RVY9hXuBtab45LL0
	 th52jpSM5xHHBznXPLW8UcC6+tbZZxkYwThJZ/NeC4RXYPO3XTlPCG/FVNfSE4cZltdzn
	 pDmHvLMNNI9vyvJjttDDiUlTRchGUhl15ztgFMyBdMw9ERKAvUpgJd4Pjt5vc4Irgf/Pa
	 uF+4FWDlYhAoPSkiYKYPs4tMASBg9ezsvKddGK0LVpOQe8kcvuplr1gBITIDMrJGKhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=p3HUuxSj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.26
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010026.outbound.protection.outlook.com [52.101.56.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE26606A31A;
	Tue, 22 Dec 2026 08:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DE26606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=p3HUuxSj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TNJaUqqr3a5zpEPDCLieJ/XI+0l/Ych5fuskNQrQtzK0rL4IrI5xZ+nYMxCPEVjLLp1bfCGc3OE+vBk3i7KAWiONn2Hue46Pb9ixuAcWRVQhZ/OL03gGuhCMC/Zj67l6HwZpdZpdfSRNmi5ziVju9JKNXMNUgoYnqdU6O1r9IrHcwrlK0TmNfCfrIlT5AqUUsJvRGvoWoVxHYSTven90wwTSwMfAInXZ3Rzd3JgKZoF7dAYjTem8f0BDRtlR8m8OHwSRxnxYmeFVOtbjhOsAjYy3K3jJPjhaWHqbh3a5dxmRAeitpbrYSuvR8m92vZ2BWi5SeH0dikgm2JasJpewNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J5Qx8L2fZaBHsq7zmcLJFie7DKPx1Z/nhwf1XfoLngM=;
 b=J+wbTq67+MjiprGLZtfNmqYFZ2CLmvU/CbWD8xBq1BGeiLEzaQX92HFVGYrVlCACv3Yq6T9mqfNSMMkcDzLYJSWJj14n+SmESVd30CkoJDJQseCdy9eHcHRvOcn/BxuN6hsyzeF/sxH0F3AAhQtjkyuIhWY6SMbwaj2Hi1+3hlSuA0iu1Gm0qWI/dYZ1x03hzKLhOya+tRFa+WxaX2L77P10bGkuRUMbKqXSRQRJ/BJAEsLL+CloSwqvx9EteVyaMjf+9KS8EoU0qIDFAnsvfuLIB99OkVFkTUSLOM7yyvDAVvhGDkHR2EiM0HL80tTXP/gbnAtLlY2+lpOsqqgyQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J5Qx8L2fZaBHsq7zmcLJFie7DKPx1Z/nhwf1XfoLngM=;
 b=p3HUuxSjhlW/hFm3aQ0MNra5GN8Pf86BxulDfqn+Hcr6LgXlbfOxOTxVUrNs1Wc5Y3OK5s7i4mwzW8WyacjbBEDgHiCKYtkTh8Pwd5v1s1VwwE50ttMD932S7srRmyJPUX6TVi/3L3MPsMqc0JZyGvlSukGwoTQ4zkP8L7YDf1nfpABLgoBDYpDkntDWC/Od4sHAK6Z74JcXNLLVkz2atlu/NfPtc2wElJytvWhsKVnI9EbwMjSLOukjdRuO5qSaG96U2AZS4e8xndxUZXohJ34w8Eaj6HdAaFu+UXkROSoV/vHdXoMtTyb4/ikIRtU1VVhj1P/lroB0JtYdQNlpWQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by IA1PR12MB6017.namprd12.prod.outlook.com (2603:10b6:208:3d7::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 08:12:18 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 08:12:18 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 17:12:15 +0900
Message-Id: <DNR3Z7MDDWNK.1CJVIWCIN6LAI@nvidia.com>
To: "Georgios Androutsopoulos" <georgeandrout13@gmail.com>
Cc: <dakr@kernel.org>, <ojeda@kernel.org>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <boqun@kernel.org>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>,
 <daniel.almeida@collabora.com>, <tamird@kernel.org>, <work@onurozkan.dev>,
 <andrewjballance@gmail.com>, <linux-pci@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>
Subject: Re: [PATCH] rust: pci: reject non-MMIO BAR mappings
From: "Alexandre Courbot" <acourbot@nvidia.com>
References: <20261222032316.2324296-1-georgeandrout13@gmail.com>
In-Reply-To: <20261222032316.2324296-1-georgeandrout13@gmail.com>
X-ClientProxiedBy: TYCP286CA0103.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b4::16) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|IA1PR12MB6017:EE_
X-MS-Office365-Filtering-Correlation-Id: dc438e9d-5b29-45a9-400d-08df60034bd9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|10070799003|56012099006|11063799006|18002099003|22082099003|261102123227099003|261021121427099003|261026140227099003|261009223027099003|261022105027099003|261028144727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	rMxXatksyliXj9S8NQmtoHUVe8SyyJlaKVs2q2MRFjLCL9wXyopLDHqKH8ArhuwFLgGGB661hkR5RQiHNpvXwr3bJVokCUuRcTd9gjSG6bsthQMCW/vhPMoOfSL4cGSZa1a3ilpDOclageckt1P+ql3tK1FgztFkyGe0J08AusdSoammZ/GfB0HxnU6JeN0dilfqtJGAnQfV21hflgSLEUdJziI5Z37aVBLAc+2XmnU71P0ZsTgwtAtsR7/ll7tI0ll/6V4N76ogaSwpheTAJ1Xdq+hZO6plhiV4vsXmzfV+olSdHUiZexciSpqiJG3WKX5qPYZFnEC0CMcY99gql3c2TvbJQLojZ5KqAO/imy1bSnO4aidjxvi6H8RYf0sMMdJGGWGVi4w+PeGdPsCpQ/1JY0lhpO3ypksMwCJ68XZopT8hpOtsAaD4xzhsiEDHl/YE8yYSqiLy0JM/ki7j5kfd0xsI3RwTQpLmxDq1h9+Jsr9bcaQAPpI5Xi9zrasUuDzGn98sKYNG0Hq4XRKlKVRNf/PUCOJh/EenSc61GN/YOWH9D63/keJR8IywJuXIJU7xCMHiedmBKvpK+cDv2SCWJXdmHJb1V4IPpWzDHwn7Lpvyx9pWRVt8IA3mxLURBHfdubf60yqbYkU70LxJvnQ5iTNfzUiGYHTHwXKhkXA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(10070799003)(56012099006)(11063799006)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(261026140227099003)(261009223027099003)(261022105027099003)(261028144727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RmVzMzlydjJJZ1ZoY2VVRlpSV0IrT0lVUHQrT2hiQ0VGamMzd1dXRjk5eFpC?=
 =?utf-8?B?RkVvc3B6SWRWVDMyY3drL3Q5YUVFSitPanI0bjN6L0xzODBJMWRWVDQxeFdo?=
 =?utf-8?B?enlDNmJwK2Y3REkwL3hMQ2prUjFIWm9iQVFqOEkrS3BSajJ6WlBlNzkzTElB?=
 =?utf-8?B?UldQbjVZVlY4clZ1RnMvanlvYnRzcEhhVWxDajc5SmFBcWR0ZndRSEtkQ1Av?=
 =?utf-8?B?Tk5VZDFacnlxVnlyK3BsYmhDUGloR2NsdU95eUdxWmtUaUlKblQ1MG5kNW5C?=
 =?utf-8?B?cE9oSkI2WG1Gd2RLbzRFRmtvbzFzR2VuTVcwVUtYV0ZoMk0yOEZQVG43N3dS?=
 =?utf-8?B?UFNETFRFZFBzMVNIZHJaYXAzSDF5U0s1Q2Nqc013RHhTSkl4ZzIzU0kwRUFW?=
 =?utf-8?B?M2ZPa0k1THdXblZLdjF4blBRK1c3VHVVRG81alY3RzAvbmx4c1FiRHd0RDVE?=
 =?utf-8?B?UGJPd3FlZk9oZUQ5cnZLWjFRaDA1NXo4WStTSzdVazcrOXZjMG55QXRnTjZQ?=
 =?utf-8?B?L2xxc0k3QTZYZ0xUSzVPTGhWTnJ1cW5oMlYxWmo5SFpHU3NVb1Z1MEIreExO?=
 =?utf-8?B?dUthZVNPNktUUXRGb2MzSGs4SGs5d3hNZWo2enZzNm5rSXZ4U3VkS1JDZU9E?=
 =?utf-8?B?TGVHVjlObExyZ0dIWTVMd3VCaFQvNXl6bWdGc3QvRWQ2dEpEMGFjUkhmZEdu?=
 =?utf-8?B?azVzUHVkN0hneWxMVm5Wa1Y4aFdnZjNoWUdBb1pIYXhjM3ZzWi9meHF0V3Fq?=
 =?utf-8?B?dnR4d1NQQThXNW8zVVZCc1J4aGVYNDNkUUZqRlY2YjY3Ym5zWVFiUzdOcUM5?=
 =?utf-8?B?WU1tdHBKWVF3ZS82UDg4TFFmbkcwVm9takdyUDVyTUowc3ptRks5ZG1UaEpr?=
 =?utf-8?B?dFl2NnhLVHE1c0ZiMHpkZ0JzRkVYemtwTkV6WWpTbkVSeEF5TFpZQjMwK09m?=
 =?utf-8?B?ZWRrWkRJemxEbXdRQXdkdTRMYmwyV2VHVVJZSXhCNDVqRlM5QklUWndsK1VQ?=
 =?utf-8?B?dGMwbStOQTY5emNlSlV2bUVQc0hyRUdHQ21Cb3NnZzM5ZXN5V3RlSVZpU1Fz?=
 =?utf-8?B?QmZpS0oxUllNNjkvaksxZlM4eklJTVNDazV5ZFBJUFd4b2grVFkxWldSWWxG?=
 =?utf-8?B?Q05oVy9DZWExZFE0dGRoeVZRY2VzZUNuOSt2MkgreGRYNFYwRlBkbWd2bmt0?=
 =?utf-8?B?QkY5WnpIcGY3aWVYVytQT2pSM2VocDlrUXlZcEpINWtHekxRdGg5VVJYaSt3?=
 =?utf-8?B?dThJS0N6UXF5Nlo4Y2QxRXpweERqRy9FK1BKdHhjNTMvTzZXSEdDR042TnRX?=
 =?utf-8?B?QzBYVHd0OUI1NnNrU2laZk5wMDFNM0lTMTQveHpDWmZLRDJ0RjhCTHFOSG1i?=
 =?utf-8?B?dTZIZGVLdjRTQ1dXTUFhdFhFSmVmNnBLaWdKYzJOVzRJWGU2UnluRE5rR3J5?=
 =?utf-8?B?YnBTSnJ0VTFHT0tmak1QWnVScDRuY3FMRUNVTmxQa01LcXBINk5XMDNVOUJF?=
 =?utf-8?B?OVRxUkNPdGxUZHdQaTgyMDVRWkpnVUdYYUJHeGFlN3JUYVVqVkR6Z2JIOCta?=
 =?utf-8?B?SWZZeDFYSmNFdmdaOXRmOFZDNmRrR29lTExhZjNSeDdQNlBlSWdjREhzZGM0?=
 =?utf-8?B?VUo4ekthQWNVcnhhTEkwZVc0TjA5ZTFJalNYcGZXZEYrTVBJQmhaNHBMVHAw?=
 =?utf-8?B?YTFoUjlEY3UycVVHUWtxSnZJRUxrYU9Kc20wMTUzcU1hVEdaaE9obzZ3OXFp?=
 =?utf-8?B?QlhSZUVZcHp3RCtpRjJPTzlCWldaNXpiYmlzNUtheTFpRkV0SDJkYTVBcFNM?=
 =?utf-8?B?c25LTGt3R2k2Sy9laExKWEFQSEgzRHR0NFZ0UEhjdlVqQml0QTZkLzk0OHpt?=
 =?utf-8?B?VGdCNFZ6M3NnYUlaaG5tRm10L0xGL2VDUjRQSmdpdndmMkhFdW54d251OWdl?=
 =?utf-8?B?SStqeURZVEtTT1B6eCtIOXFsV3ZTbmJzcENhREU4NWdDVk0vNGduNW1KblBI?=
 =?utf-8?B?MDlNQ25SSEdGR1FTaXB3VzdjQVVlQ2dLTmJDODNRM0J3dzJsMG1Jc1R5RHZ5?=
 =?utf-8?B?NHVYQlVlbXhrenJZWVFEWVRKOUJZTDFEMitxbURXd0tRenlTWm9FL1JSS2xT?=
 =?utf-8?B?ODBnbVo0RTMxbUsrYlNrVFVPM0J1VElvLzFNeDQ5bDRMOHhGTWlYZzIwUDRM?=
 =?utf-8?B?NThPb3VoMDhZNmRKQXdkMy9Yai9GUXp0V3lvaVJFUml2TEJQZDZHNHZENVlN?=
 =?utf-8?B?ZjZGZkIrNzlMZ0djTWo1RGhRaGVESWZZMDM3UldIL3NWaFFYVzdBemx2bmhr?=
 =?utf-8?B?S04wR1dZYjRldGJJU1BBT0VDcDlVTjAwZUVXLzBIRDdXd2wvTFhpV1g5eVBZ?=
 =?utf-8?Q?5mNe75nUgsEOEsd+VS7FpcWX8kdanx/KaHii+7XR7sHsi?=
X-MS-Exchange-AntiSpam-MessageData-1: HyMqhdVdz8gC6w==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dc438e9d-5b29-45a9-400d-08df60034bd9
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 08:12:18.6723
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6c69LRoT6UthFxKgEZBs2Gzwi8wCR4k1crfsC5bMu2h2UVPFysmmUF3sY00iOx7piddF7RvicVPs3npWeHlxoQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6017

On Tue Dec 22, 2026 at 12:23 PM JST, Georgios Androutsopoulos wrote:
> pci_iomap() can return a port I/O cookie rather than a memory-mapped
> I/O address. Bar::new() unconditionally wraps the returned value in
> MmioRaw, violating its invariant for port I/O BARs.
>
> This issue was previously identified in the proposed port I/O support
> series and remains unresolved. On x86, accessing such a BAR through
> safe Rust can cause a kernel page fault in rust_helper_readl().
>
> Reject non-MMIO BARs before requesting and mapping them.
>
> Verified using QEMU's pci-testdev on 7.4 (c912c0c963de). With this
> change, MMIO accesses continue to succeed while mapping a port I/O
> BAR returns EINVAL.
>
> Fixes: bf9651f84b4e ("rust: pci: implement I/O mappable `pci::Bar`")
> Reported-by: Andrew Ballance <andrewjballance@gmail.com>
> Link: https://lore.kernel.org/rust-for-linux/20250509031524.2604087-1-and=
rewjballance@gmail.com/
> Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>

Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>

Nit below.

<...>
> @@ -294,8 +299,9 @@ fn as_view(self) -> Mmio<'a, Self::Target> {
>  }
> =20
>  impl Device<device::Bound> {
> -    /// Maps an entire PCI BAR after performing a region-request on it. =
I/O operation bound checks
> -    /// can be performed on compile time for offsets (plus the requested=
 type size) < SIZE.
> +    /// Maps an entire memory-mapped PCI BAR after performing a region-r=
equest on it.
> +    /// I/O operation bound checks can be performed at compile time for =
offsets
> +    /// (plus the requested type size) < SIZE.
>      pub fn iomap_region_sized<'a, const SIZE: usize>(
>          &'a self,
>          bar: u32,
> @@ -304,7 +310,7 @@ pub fn iomap_region_sized<'a, const SIZE: usize>(
>          Bar::new(self, bar, name)
>      }
> =20
> -    /// Maps an entire PCI BAR after performing a region-request on it.
> +    /// Maps an entire memory-mapped PCI BAR after performing a region-r=
equest on it.

I don't think there is much value in updating these comments 100 lines
away from the fix. If we can map, then it goes without saying that this
is a memory-mapped BAR.
