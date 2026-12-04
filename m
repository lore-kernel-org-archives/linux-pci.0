Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796377976;
	b=iO/fONKbx8KPDgQKKTmH98kaIgyzBhj8KwTQ47o1WuFyXgb9E+dJJWueogPxtD8SJw1Z
	 9sVORO2STcpOf+sFKfi7GVLwd63+Hk5OlrS0Xy4zQd9Xg7ZsviVSssFEcrh5wjV2YdaTl
	 4KqxhCJNUKtl/JAvuwb6xOT2n6K1qqn50YP/ZFtzgijxqBdtb94+zfeWu1JHD+qeQWBfY
	 dOnQpAbcU5dI167tDkecbXXvtAMhIcffFVy/CXmey4ZAQGVw7wl+aNJLzxhSnwqwZfgcY
	 /ZnNPnmbYYDh8AA1Ckwmxi01NEKBqhyZbmmrwwtdFmFK6m4fc92FL3Sdl3FimPFW/iA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377976;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=QaFHL4I8a0RkpJ9nGmj786STb04GEBwxVYNV4qfp7H4=;
	b=o2fj2Sy1Yr7as68LCymWkJlc0JlK9elh7Mo9gorS0PQ/HsvLNnXlJBS8S+HFxMjoGZoI
	 MnT5pGGV0YAzfU1UVPv7xnT8Rlz7RMWXZ6YSuursExVAjFS6jOB9w0HgN4m1R0y2AT6Bv
	 IjQRqcUS+auiCLjSS9MR/752DUkPXU2Kbk49FXcSf7b6L2jGSMaeBN/8Jv3CM2pEPXlXU
	 Jqx6mlOhSNolSNZJwXP/WNcKkkJQyjcRuKAN5jO7ssuQQ05QxJReSj3ODAfFeJ0uyFE1m
	 nLPDxmcGBeFfoERsvjVvlDkT+Rl8Ln7L2VpCIcPrb5qamzwh9QVy7f7uwyO5e2iZcDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=c6y8R9Ow;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.71
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012071.outbound.protection.outlook.com [52.101.48.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B488A606A322;
	Fri,  4 Dec 2026 09:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B488A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=c6y8R9Ow
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dR/yNyepmRwuVx6WVX+/ZtRQtLZhVQF4QmknW+Tt4QXZPYnexrOLk4/FKbEld1CdcTpbyzZjlvN0aKiG0WpI42Q3YKSS++2Mo+TOmlF6acMYUJbNR7WbpzREKziff6Pgtzi5J33Tw653ROpv1lzMgN+HetZvvC7lzSE5OcQwN5/NikkCRSmhOEyHfEH85WoK7ruojpzh5DCq+6DNUKOvovmVr277phbivKyYZHCsIxTaibC+xB38YRcHHj2cHUvYiv5trUx7JFzUHezPMqaHLYmtQtB01MeUvY5HOc+kW+9bJHzaXCAs1ivwxcQBE1XdWtuLOJ0SIH43ujMhA00vzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QaFHL4I8a0RkpJ9nGmj786STb04GEBwxVYNV4qfp7H4=;
 b=hQj5KAh68tvBrCfcmLg+YEYuvsCRQk/qqZcFbv2+KTZtObV3Sem+xRub/mspqiYM6OYlcOrOx82xOZwzjxDohcWZgG6XlYl//yjhQZ+Rm+m4Kz/mah851rBlqFCPb/+5CTtE7ilHCldQfcgWxhYHkiBX1l7fka/J7r4AazLbTxDdLF/04xhGl4pfdkWSan50jnuFQbZmyqiVs6T5ncNwbPV4horZSyBJ8QVU6wT1NIS4hJtBGjW1obKRIXU8gHsK9ufSHo312Ka3mhtBnZBaNQIwEbAa5SSo1CSvr5eVdvnKO/fD4T56EyfWFuoOpcShla5gW2B1h0Tmm3g+ahnjHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QaFHL4I8a0RkpJ9nGmj786STb04GEBwxVYNV4qfp7H4=;
 b=c6y8R9OwxvUOz1yPj5OZwNbMkmsHr5LnpanKRJ8K8StIlKjv8r4Nel70YNE1HM4U+//gEZqNEqJCGiORvcAEbhErzLTCfOsJ7ZzEAIMjFntcFOSfRMXD7YlHZJM6f1zL5nG0oCYqB/PwqGptUKz9pkbwGO7foX4C6VgdAU3UqREdBROD2xN6tBKAeMcmUmgxfjAcScxcZCmWbSbDTu0ZA4kzlyoTpsveBLUanORf4oTfBl3F3ECqgx91w4E6XC2AMxN1PR5S3iMYu91IJ0v7Urffsk7EE93iqsDJvOtf9iasAsjHwan/NLaVAz4vyx3UeSH+lPDF9Gr8aZ2F/S85+w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4SPRMB0040.namprd12.prod.outlook.com (2603:10b6:303:186::22)
 by SAVPR12MB999169.namprd12.prod.outlook.com (2603:10b6:806:4e5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Fri, 4 Dec
 2026 09:52:52 +0000
Received: from MW4SPRMB0040.namprd12.prod.outlook.com
 ([fe80::c804:9fea:ed28:49ac]) by MW4SPRMB0040.namprd12.prod.outlook.com
 ([fe80::c804:9fea:ed28:49ac%4]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 09:52:52 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 18:52:49 +0900
Message-Id: <DNBUUEOL0DGA.1L1458F3FII5R@nvidia.com>
Cc: <dakr@kernel.org>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>, <alex@shazbot.org>, <jgg@nvidia.com>,
 <yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <markus.probst@posteo.de>,
 <jhubbard@nvidia.com>, <apopple@nvidia.com>, <joelagnelf@nvidia.com>,
 <ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
 <kjaju@nvidia.com>, <ankita@nvidia.com>, <aniketa@nvidia.com>,
 <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, <xinmengs@nvidia.com>
Subject: Re: [PATCH 1/1] gpu: nova-core: send GPU timeout defaults in
 GSP_INIT
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Alok Kumar" <alkumar@nvidia.com>
References: <20261117061053.915254-1-alkumar@nvidia.com>
 <20261117061053.915254-2-alkumar@nvidia.com>
In-Reply-To: <20261117061053.915254-2-alkumar@nvidia.com>
X-ClientProxiedBy: TYCP286CA0196.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:385::7) To MW4SPRMB0040.namprd12.prod.outlook.com
 (2603:10b6:303:186::22)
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
X-MS-TrafficTypeDiagnostic: MW4SPRMB0040:EE_|SAVPR12MB999169:EE_
X-MS-Office365-Filtering-Correlation-Id: 1d90d980-25ae-4f0f-eff7-08df51ec5cef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|7416014|1800799024|23010399003|10070799003|10067099003|261021121427099003|56012099006|261102123227099003|22082099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	Z5gLCAq6v0pTdGK19HxF+iZwO35RMrN4qDXESiEUEbKw/qaLj4kXx7n3Dsd5fp6uQLpn/0vEX3hGcqA8H4WkrNZ9NSjWI/7eoa5dCLm0ozVdOqQfwZKIeTkzzdpAmOd6O0gmyi+KFitqrkosCWG8mz+XpiSh9fVquc8Gylb5nznm3PFJEi5Huv5B/NxXalwSOF1MFT5tbyWJRynN97GgaEXUuCV7N52OR7cZTNkO5Y7lxYR1DwUfpgsfFtpUmt9vHxqqJ+4XIVnyd2o9lM+5TH52Ug+sdGCN67I6LgtRiSs+OrLpjrkanulChFjibc20Up8MmEb1T+Kc3DDphZ+e9ERM+hYyFtBSSh+vzqynjhVgvfuBvgd0YDhplEUQJhEr30yuh+TYCB+onC3ovIAQQBjxhPLRz6M5K/5n0bnvILMzOanRGwYJFU2+lOYLBMoioG7amYAEnaGMQ9VmzvxIZ2VcPBtDUcqHKNshvpP87R4nOZNjBm60TWxMtJGLG/YXzartRQMzWMfgVbINMNJyLVBw0NlsZ/LEGcqtXOkTe+8inqz1zk6THz5DJkq7oHEx7+G+1kXq+Jn1JIKHES7OFgjtAz/Wvl0Fw5CmxtOP7h7RZ+0K/bUfIzMv4bbKuGz+c/H63BUDGg16xZNwQzzKu9OJdXKDWw+F3ADihI/gTco=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4SPRMB0040.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(7416014)(1800799024)(23010399003)(10070799003)(10067099003)(261021121427099003)(56012099006)(261102123227099003)(22082099003)(18002099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WU1PZklUZUxUeGVmeWM4dTVpOTJDNStXdzV4bFR0Sms1SWsxblNJSjZjYlpz?=
 =?utf-8?B?bHpvUlZiVXQzNTBSaHBlUlkyUE5uU1ZjOWxVZ3VYM3dsRTd5bWxjd3ViVVBP?=
 =?utf-8?B?ZFcvZi8rWmZCdkN3NHVtVEJNUGs2QklIc2QvOGljTW0xRTIrVklzcW5aMGZx?=
 =?utf-8?B?TWxPK1AvMUJ1VmlQWjNXK04rUy95UXhkcXRwUEw2cXRkREZLU3dQV3VTR2ZQ?=
 =?utf-8?B?VStSRjNPblZMYXppWTVSYTlIWmU5V3NDdjErb2M2VCszVC92bWl5Zzk2dFRT?=
 =?utf-8?B?ZUZrUWFteTZQT2hBMEdmd25aOTVoajBnMzRqbmMxcVFvWW9oVFFrY0ZTL1RS?=
 =?utf-8?B?NHIyWlJWVEo1aDJIRUI2eW1EdXorUS9yeXc5ek1Va3Q1SzdWdzJOOTlqbXQ3?=
 =?utf-8?B?YjFnQnpObkwzUGQ1WDVFNlpjWG0vTW9zYlJGV05UUjJGVVdzZE5aNm8yUmY4?=
 =?utf-8?B?MDBsanJIZFN6eTI4UkJTd1JUV1RVSjVzYVQvYjhQR2txb2Z1TTVOUVB1TXI4?=
 =?utf-8?B?dWlKMkk0M1FLaDlnY3NLMndEZU9UYW43Q1dHMmlCbWYwcUQ3TUlacjhTaVFQ?=
 =?utf-8?B?TkR0Y2hKVWVNUkN3SG9tZXBsb0xQbW10NERiMmFSMXNsVlFHUWd3RVZGeU5j?=
 =?utf-8?B?a0RoQ1lMMEVKb3lIZVFzL0RmTCs5cU5PUGJaKzA0dkJ3b2crbFprU3VFZUVm?=
 =?utf-8?B?eWh0WllyTitlQkUybHQvTWZudmN1VmxTdGtYL2xSNjRZSjE1SVZ3RUdyZUdQ?=
 =?utf-8?B?aXRGQ092RWNSdW5mK3B1SnEvazFOdWFEYkNHNTFLL2JCUTNoL3BYSzdUektw?=
 =?utf-8?B?RnB5RUpneHlSNzNjVS81ZlVJWFBrMVUzWmgwVUpzKzVjalFLN2FReHMxckVY?=
 =?utf-8?B?b2s1cmRjTGU5ZGw0elo5VzdaZFpQTUg1bVhqb29vZjRGd2xIZ1VSTWFpVllj?=
 =?utf-8?B?WFFndEhSc2dZTXpjYy9DN0xSWmNOQVIxZWl1Qkdkcm9Nby9UTGMrVEdpWkFm?=
 =?utf-8?B?UmlhMGdwaHhyUDNiVGwvOWNEakNnNGNsYjByOGI1ZitaZDlBQW9HTU5LOVJ0?=
 =?utf-8?B?Sm5TTzU2czM2eEczcDJwNXZNMXkxWmhHM3hhd2NuellUelpOQjgySWh1TkNC?=
 =?utf-8?B?bFJjaUJBbGNEbkhUQndtUW1ZTkJZR0FzYTFaR3FoajF5WitsdzNaQ0hQZzlx?=
 =?utf-8?B?bmNIS1pzd3JwRXVpUk9ka2dieVNDVmtoNFNpQUh4Z1lIODZZV05icGdOSWt4?=
 =?utf-8?B?UXUzUjBtME82OHNyaDIwYjl5U2M2N3JVRlJZMlpFUXo4dGRpandHV3dmamxB?=
 =?utf-8?B?THlnT0lDNStjK3ZSTW5IeXNtT0ttd0xoN1hCUXJsdE5GNjJpY1VYMC9SN3NY?=
 =?utf-8?B?a0FuSDNzeE91Qy9YeHNxRi9NcGhMVGlmWmVTb254TFpTTmhvMTRRUklQQnJC?=
 =?utf-8?B?d1hSenk3SkZ0VFRMb0pYQkVaamowWHlpRWZaYms0VnM5Rll3RUpIcWQ3MGw0?=
 =?utf-8?B?WTdGY2UveGp6ellmckZmZ1ArOHRjRUhvNjY1TVNrVSsxRmZyNEhETDlGdkFB?=
 =?utf-8?B?OFR5b0IzRW1GbWlJYk1FUk9EMXEzamk5bnY1UTRvMWtrR2pTZGxoWmJkcy80?=
 =?utf-8?B?MGErOEl2YU1telpGclU4Z29OeVd5M0dOQzRMZnd3L2JTUGppQWowSVVhK0U3?=
 =?utf-8?B?Mjh1NjZRUG1sWk9ub2hDTzlhUTFicWV4RkdLQkpKOXh5Y0VoTGxCbGRnNTF4?=
 =?utf-8?B?ZTkwcnJzSG9yaUlzNWZKV0F4dlpHblBqVCtZYjYvWjhaL2l0eXdldXlTYWVV?=
 =?utf-8?B?Q2ltQzVtSGgxWmlEc1EvYm16UWt0ajFxSkt1TlNSZy9ZTTNRREZpWHBCZjlk?=
 =?utf-8?B?NWloQVJFUEd5Y3FxeG5iSUJqSFhhaVNlUE5QeFdtR29ZOWdBOFpCNWJKdmJn?=
 =?utf-8?B?Q0JFS1RqMis0WjBuejVTdWVPUVVqN1Q1YUtrMituOXlCVm5RUHpXZVJweFdu?=
 =?utf-8?B?dk1NSk5pQVB4V0dLUlhqblhUdmVMVlZ3YklTdXpMalBiaWlQcUNkUlRNWkhQ?=
 =?utf-8?B?anI1NnlheEhMWmY1WmZVbU1PaE9SNmJZNWxvMVZnNEJNR3FlTk1hOFNaaWZi?=
 =?utf-8?B?SDdFUVVUTVo2R203OTN5dG8vZkRmV0o1MnpjWXZtQUN0MGpFcFF4SHpGclB1?=
 =?utf-8?B?cHNoV3ZOTUEwQjkzUUtWb1QrcTMwaDhJdzZySEtZT2RHejlIMktwd2tzNy8r?=
 =?utf-8?B?UHpxS2pySy9nT3VVb3J2M1hweU5xZTZmOUVLVWhTYjlGdXd4WmNKWTg2WFEv?=
 =?utf-8?B?YS9pczZSbnVhS2luN1d5NXY4WFlUSnY0VWdvQW1aWTloT0pSZTVJVTJJaWVp?=
 =?utf-8?Q?uvv5mf2k6i7nKmdBxnFtSn5+bEFf22AiBHP0IifOWuKe+?=
X-MS-Exchange-AntiSpam-MessageData-1: nIYv4EPYuNh1iw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d90d980-25ae-4f0f-eff7-08df51ec5cef
X-MS-Exchange-CrossTenant-AuthSource: MW4SPRMB0040.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:52:52.5063
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: B2fUHlzV5QWP/iRQqMB44NbEUJ6K35YPiTZRFVfQuJj3q/UeskgANPVWJSRMf10iC01KfNjQpurbnqAS1gye/g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAVPR12MB999169

On Tue Nov 17, 2026 at 3:10 PM JST, Alok Kumar wrote:
> GSP firmware requires a nonzero vGPU timeout in GSP_INIT.
>
> Populate the NVKV keys as u32 values:
>
>   0xA0: vGPU timeout,          1,800,000 us
>   0xA1: graphics-mode timeout, 4,000,000 us
>   0xA2: compute-mode timeout,  30,000,000 us
>
> Signed-off-by: Alok Kumar <alkumar@nvidia.com>

Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>

Thanks, I'll take this as part of the r000 switch series to make sure it
lands before the switch takes place.
