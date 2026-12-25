Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798197510;
	b=1Sr3hApKqlp+YM+RGnOqFPc1h1rwVFztLqRxBUqIbTujrXHIUrrPjUmx66U2pfXh1Bch
	 MDrkLGYcmwpVhWHpX+kGWGXaA2WBYx8NcnP1LDKB/Qnpicpb4wLYXmF1ymt4zyFyehdc9
	 xopG9o5bKXut6M452C5u+EbAKHNLXufWW/ffanfwpU48B1ukO6I5M2LWXX+FTLr0A2sme
	 Sj4fXvjT9MKtFfBI5XlS+Odme+qck0eaxan85MbcLfwmMEodoraDL8i6nCY6DyIHzoYsV
	 8lAmD9qsG7Hv2WkaQjjQek/Xethjd+1UelcX4Uf+jlRFvK1GBDjzFyelgTcbB9eY64w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798197510;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=rLjqQzSZkytOcfMzupnhJ4hk1WSwPg0aYTSKazcqp3A=;
	b=FzAN0LI2O8n0fnuUInJAzMr3gliTw5IAitoHq4LjYLnq2b+3a3IZTOmUwz/H5TgASARP
	 k1ffhAEYllDWF7ZcFL51NibtXpOrh9qDbcCJEfdg4Qm6S2IGU8KzyRevdU9JHa3cYfk6f
	 Z78ZyCZs+bEtYOdEK0P8z9TNiTsmNruklD44otxF+dfFdVuX6stQKSNo3vTiGwNsus63D
	 PFaf7sRXi4oNCmAAeIzVHFPxsUawyTETFcSsXmp0A1xlUnAXSFVkkDF/0sQzVtOYWpWFn
	 LEvkYna8Z/b0TlRtmp9ZtAZDZOivTPaSNrgsWD0tovOpDpRagM+1eCOTOdiUD5HXN5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="seyj/SFC";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.15
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012015.outbound.protection.outlook.com [52.101.53.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72882606A31A;
	Fri, 25 Dec 2026 11:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72882606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=seyj/SFC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GM34/9Ex8YUhyisQoznmXpbwnqMs02y/KpNiDB1yqLYan2T1fO+IhPdlyDUMsfNQAo1LOMIeWrUtgpO5Gj8ucZ2qJgtwgkwzUjBCVxPAgLSUzB6kcG1gPxQJ/oqWB/E+vXge3rR4zga9uBxz6Gx0kD3no9aq0hY+aYwf8EvBnig89uU0cPnMUMaETMGcoQbVGe+Cv1EDSgDjlHQeUqBRqLu9TQ1fF+PxgRfWtGqPEHukx0fIHoFoq5C30KwK4CDRXTWnMGjJBU+xjxoe1oglQnWOcGp8kvzJbzB9G1viEJ0bySSiNBG0r9wlmG7mkQhrOyiFNoFr2xQw+RF77UcIVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rLjqQzSZkytOcfMzupnhJ4hk1WSwPg0aYTSKazcqp3A=;
 b=x7hodj/KDcrmyRrjDiTaoNShdZFIlqhYxBSGIuB8qOvC5WLICBDV1vnWTnMhLe0aLfy2T/dEvvPRWzPXuJ8d6TziPCBV/Kn6BUljwIP+xm5mpUkB2ND4PBvfleIwMVKLnwK1lGI/pkYXhQzs+Up5jWNzwEqqLrd4yexZ1oOTxEOvc80ofx/exWjpLg+a/CBQPEUGfwdbrFJ/Ct5gqPkxC1C9E0y3Vc9uDAHbYfP9/eDIYutrUICph5zTZzotu1+HhuxMEvuPmrCJAtmomGBZswvDeIqxmSxZWwrPrksO76vKGnHKYQMCHtBBxXSTiEyufuET0wliL7Sp57Gfq86UYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rLjqQzSZkytOcfMzupnhJ4hk1WSwPg0aYTSKazcqp3A=;
 b=seyj/SFC2rcrZwwhIm4KwmLRitQ9QlNOQRCtWobftfASu4wbNH8sIW9HLK6h0iEdlqugUjAhVACrCjOGPa6FPjgXiWfrVr+yDNR06w2UrMbVGjzEH1WT2f5+RD8T3ojV0HKpDWzKnkMkvWegYPUCoGVaZeeLUYKXMASWeZD7D/A=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by CYXPR12MB9319.namprd12.prod.outlook.com
 (2603:10b6:930:e8::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Fri, 25 Dec
 2026 11:18:25 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0755.011; Fri, 25 Dec 2026
 11:18:25 +0000
Message-ID: <db739517-7a2c-4cc6-a4cb-9b1402381f5c@amd.com>
Date: Fri, 25 Dec 2026 22:18:17 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC] CoCo: Use MMIO-based protocols (instead of vmcalls) for
 guest-host talk
To: Xu Yilun <yilun.xu@linux.intel.com>
Cc: "Tian, Kevin" <kevin.tian@intel.com>,
 "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
 "linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
 "Li, Xiaoyao" <xiaoyao.li@intel.com>, "Yao, Jiewen" <jiewen.yao@intel.com>,
 "Reshetova, Elena" <elena.reshetova@intel.com>,
 "kas@kernel.org" <kas@kernel.org>, "seanjc@google.com" <seanjc@google.com>,
 "Xu, Yilun" <yilun.xu@intel.com>, "pbonzini@redhat.com"
 <pbonzini@redhat.com>, "jgg@nvidia.com" <jgg@nvidia.com>,
 "aneesh.kumar@kernel.org" <aneesh.kumar@kernel.org>,
 "Fang, Peter" <peter.fang@intel.com>,
 "Duan, Zhenzhong" <zhenzhong.duan@intel.com>, "Gao, Chao"
 <chao.gao@intel.com>, "linux-pci@vger.kernel.org"
 <linux-pci@vger.kernel.org>, "x86@kernel.org" <x86@kernel.org>
References: <axJscptf4J1BxIF7@yilunxu-OptiPlex-7050>
 <9bcbfbf77489cfc06976decf7abf8d12f592ae57.camel@intel.com>
 <CO1PR11MB4835CF246F3958A6B5AE7A1E8C532@CO1PR11MB4835.namprd11.prod.outlook.com>
 <axv0NUofjLHxR8Bj@yilunxu-OptiPlex-7050>
 <85ec21de-0f06-4170-806e-cfd8c556b0ef@amd.com>
 <ay4OYLjMjvpxiO8B@yilunxu-OptiPlex-7050>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <ay4OYLjMjvpxiO8B@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5P282CA0170.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:24a::25) To SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10)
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|CYXPR12MB9319:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a30660c-3348-49f8-9597-08df6278cb04
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|261223233116899003|376014|7416014|366016|23010399003|6133799003|10067099003|22082099003|261009223027099003|18002099003|3023799007|261022105027099003|261026121527099003|261022075727099003|261021123027099003|261021121427099003|261021135927099003|261026140227099003|261028144727099003|56012099006|4143699003|11063799006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	PD6g1lfpri9xuXtGfv7/l9/rWqgGX9cGHUVsyDM0vycbAvRGr1Nu0cLWpKkZXl40yIR2f8SvC5UX/cSPOrAvGwm0A19qyDtSGR+Sni0oJPBOLaaj2WzQsdY75YmUNZpz8e+dXmU5xAL88gsx011Xr+eohtMMXyQJd9FOhnbwkW1U86lrBgINO/wHnY7BzfF+KwtaLEiON08LDhQW3fGoolsKS8Ahe/F0M27/MJ2m/1VQ5eaoAsOA3sIprkt4cst3IX9ZHwacqqzo9POI3LkhDiqTjiOUDzbQBSQ2KywaHUuiTcLKh4rCjkAJAI0EuvPAqzIhpWTvORwCtG52A9Y9q51cnfi3Acgdib+iM7T5q+tMhFRui8OcAA1rjfIMZONYayKyzHSNBFn7cgQuI4kl7meo7sGLw2ygdzVKb2XD/4fM4AoZcFDWvEx5U/5arhakXq+4DdUgGMhCqM2QolfTP6bKqLlfVlgi+w6xQWCapKnIROMne3HsSMSlfiD/FrZoKPcJTv7C5ZNDwhT/A6LTIVU/Oa59WJvAJwCVy3i4jO7I3D2uUOz05tSu4wV4K28EZSrwO9mnCNAiUSLBYd1vw2deYYGauoWdtG+MKmro/IlXJsv+8hVkC7wA7CiOC/Bg
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(261223233116899003)(376014)(7416014)(366016)(23010399003)(6133799003)(10067099003)(22082099003)(261009223027099003)(18002099003)(3023799007)(261022105027099003)(261026121527099003)(261022075727099003)(261021123027099003)(261021121427099003)(261021135927099003)(261026140227099003)(261028144727099003)(56012099006)(4143699003)(11063799006)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QkFlNGt3ejMyYzZrVjFvU0FjYlozQXd0WmcyMjd5b0NSSDNMZUdvKzQxVktS?=
 =?utf-8?B?dVQ4c1dDemxCUVNIUkd2Qno2SGpHWlE0WVRMWGxKTTZJS0Uzc29XdDZMK2to?=
 =?utf-8?B?NUlwNXRHMGQvcEJWNm9pQ29ZSTYzQWszNTEwUEdzZHUxNGJuK0plRVZBMlA4?=
 =?utf-8?B?OWFBTkxFTTBTMTRjMFFpamNFazBHSlZuSWVjTEN6cWx3YnFkaG1FTUhFbjdU?=
 =?utf-8?B?c1h3eVZ5WXN6SHhJalZEVEpPWlh0NHBpdlRpQ1RBNlB3VFBoRzJ3WExGRnN1?=
 =?utf-8?B?QlRSYjU5NjlEbGxiYk1VUG0ya3NVY0d2TVZyUHU5VzFoSGJOd29CcVZqeldl?=
 =?utf-8?B?UVlLRUlnVzNvUlQwR2lYRFMxR3ZzTWx0bzZGeEFaVG93NXhEQm94ZlgrSk9P?=
 =?utf-8?B?UWVScUw5SWVtRlJYZzlIek9aS05xdWdPWFNzQiswSmdMa0dDVnYxSGZQRFc0?=
 =?utf-8?B?S3hJK1c0anpsMnZob1ZUNHVDUk45QmpXL0ZQaDdySittQ2NkQkdsTDBnazhy?=
 =?utf-8?B?YzRyNk12MmdtNDQ1ZXFmRXdZYm9DWVREeGVLWUh1RzRYdmNNZTJQbzhJa0Rx?=
 =?utf-8?B?eDNpa0VmU21kRkVxRThreHdmZ2wxODZ5YlRDRC9IdjFOOWZNcko0dktjekFy?=
 =?utf-8?B?bmJXVk4wLzUrNWxxbEFJT2grcHhhaXlDVlllRFYrOE9xYVNhU2FtZndiL1BZ?=
 =?utf-8?B?a1FPMG5vRStrYnhSUWFIclZBNWJyeDdpRTJqcWc1RFExdmhrOVQxdjR6MTVD?=
 =?utf-8?B?NVpSQmcrK3NJTjM5RmRqQW5Fcnl6bHFEeXVVM3pNUGxURmx6Q3Vadno0d0FY?=
 =?utf-8?B?K005T0V4OStrRWlzWTlwVGc3Q3diNmlBWE43UEZDK1kwRDNQZGxvUER6VWc0?=
 =?utf-8?B?NGV4Uk9MWDZxOFBPd2hqK3FQdEJiQVRlb3dGbUI0cTVVZzBVOGV3NnkyS0NZ?=
 =?utf-8?B?V1RRUDZPcFJIOUsydjQ0ampwUXV5NlpKR09PYUJLd252c2hjWXdkaUVCakgv?=
 =?utf-8?B?ZjB4VlhXZ2J6V3R6Q1QrRkd1eFVqb3VBYzJtT3R0eEorWnhKOFpzNjBTM2xX?=
 =?utf-8?B?R1B6NUprVzRqaDdHNnFPcXlsdll1ZTk4VkMzQXRVcUdKTzkzTHp4ZWNoQ3Ur?=
 =?utf-8?B?cHY1eVN1MmpObFArajZPVHFqRHVudGloYmJ1MmJFN0dFNFdBSFg5L2dML0Y4?=
 =?utf-8?B?MEFqVHRkMmdkRWtDT01zQkwvQ2Npa2x4WlROakpZeGRNQ05XaVpiditMNTB6?=
 =?utf-8?B?Njk1L3ZlSktIaGkrRGZWdzBuQW8rR2xaQUNiWko3N0RoakppL2MySlcwTGJB?=
 =?utf-8?B?QUthQURuQ3VtR1BhOUtVQTlyMnI2NkZkb2hPeEtNZHMwWmwwVkdOVkxsM1pl?=
 =?utf-8?B?RmNJMmpLUXp2anB4MW5KOHZtTHNlY0tkV3BuTWRLUGdWRC9rOElpNGpCVFNS?=
 =?utf-8?B?ZjVUamp6eVdGN1hJYy9RYTFScmV3bDFZMTlES1VsZHRIOXdUanBaaTR2bm1l?=
 =?utf-8?B?UFBEcHBudXFIUHRpZWJTUG1vK2lzL3o5QS8zWlJwSXAvODIydnZmL1J5OFNO?=
 =?utf-8?B?S1dOUERQZWhkSkVPa0FiVzJEeG4wUkZ0bWRXNitEYldoTEZuQmV2ZHU1YnZ1?=
 =?utf-8?B?cTJTcEc2ZXBWTDZ3Mks4VzFzQ1FXaVJzRHZaZE1lV0FXbVIwMi9yRCsyd0RH?=
 =?utf-8?B?bzBNYWo3eGd4S2RZcGdRaGdnNWIvWUxEeUs2TWR2L2xZa3RNUkRzM1c5NEox?=
 =?utf-8?B?T0RSbjZZTXV5U28ram5JTC9taUlDcHF5UEI0b1JWbkY2a3pkRmFaUExUSVQ2?=
 =?utf-8?B?a0Z4TkV4QmtXRFU4QmxyMGVnMVI3eCs2U2F3anRab2dtZFI5SkRTR1VydGdo?=
 =?utf-8?B?WjNQS0J1RGx2MGFBcnVucVlKVWpuYTl3NmdCYVhDa1JnYTdwdmdEZldabkZx?=
 =?utf-8?B?alEyZy9nU2dGbW9XSmF3Q1E4YTZ6Q2VZWjA3YU5iM3p4SnVkK3MrUjc2ZHIz?=
 =?utf-8?B?RVorYWFHMWV3ZWNmMmU3NG95NkhhbExQektsdEM0Z1VPQ2hRbE5vRXU2T0Jj?=
 =?utf-8?B?dGN1eHpqYXhlNnA4Ym1FSUExSjErME80elNHVlFzTGthYVFkR2VCSHlKZXQ0?=
 =?utf-8?B?c240b3FhaTM4UVcwZU5EalYzd25YdzFKam56S1VJZklpYmxGVmFqOWpTcSts?=
 =?utf-8?B?dmpkTityQmdLblozVzlBWjA2MTZNQ2toNEJQNXQ5b2pQcmhaUWpxZzdqK2h4?=
 =?utf-8?B?VmNIZkRndmY1cGRxZitIMHREYThLZ3dhcEEzWXJpWFdpamxOMkY3MmFlb2d6?=
 =?utf-8?B?ZEZCcWV0UVlHNy9RaUpsZnFOVStGS3pjaFoxbGVhNTZVaVRvcUc4QT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a30660c-3348-49f8-9597-08df6278cb04
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 11:18:25.4121
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MkU5lf/8/GRQnkRb3EGlWsYT9eFDqSfGSozySqjwo+DPIdylkn1lw4v6A+dJssUQ3OOH27kkxoJiY834X/FYHw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR12MB9319

On 25/12/26 17:34, Xu Yilun wrote:
> On Thu, Dec 24, 2026 at 01:41:27PM +1100, Alexey Kardashevskiy wrote:
>> On 12/12/26 00:01, Xu Yilun wrote:
>>> On Fri, Dec 11, 2026 at 02:33:33AM +0000, Tian, Kevin wrote:
>>>>> From: Edgecombe, Rick P <rick.p.edgecombe@intel.com>
>>>>> Sent: Thursday, December 10, 2026 1:46 AM
>>>>>
>>>>> On Fri, 2026-12-04 at 15:32 +0800, Xu Yilun wrote:
>>>>>> Hi all,
>>>>>>
>>>>>> This is to discuss the use of MMIO-based protocols for generic guest-host
>>>>>> communication, e.g., getting a TSM report, delivering TDISP requests...
>>>>>>
>>>>>> Note this is not formal proposals that have been agreed internally, just
>>>>>> to start the conversation and gather feedback.
>>>>>
>>>>> We briefly discussed this thread at PUCK. I suggested that we investigated
>>>>> this
>>>>> and I was surprised but didn't see an advantage. Sean said he was "resigned".
>>>>> So
>>>>> I think we can close this if we all agree on this thread.
>>>>>
>>>>> But one lingering doubt I have is, should we expect the SNP exits to be like we
>>>>> expect? If there is going to be some SNP userspace exit already we can share,
>>>>> changing to MMIO may be worse. And given that it is mostly GPA based
>>>>> already
>>>>> there is not much left to tweak. But I wonder if we could get some idea from
>>>>> the
>>>>> SNP folks what they expect.
>>>>>
>>>>> What do you all think?
>>>>
>>>> [1] says SNP defines two exit reasons in current implementation:
>>>>
>>>> "
>>>> 1) TDI operation: the host executes on the guest behalf:
>>>> - TDI bind/unbind to/from the SNP VM in the PSP;
>>>> - TDI start/stop which translates to TDISP interface start/stop.
>>>>
>>>> 2) TIO guest request for an encrypted communication channel between
>>>> the SNP VM and the PSP, it follows the existing Extended Guest Request
>>>> pattern to read device evidence:
>>>> - get TDI status;
>>>> - validate MMIO ranges (a variant of the PVALIDATE instruction for
>>>>     MMIO RMPs);
>>>> - configure sDTE (a secure IOMMU descriptor).
>>>> "
>>>>
>>>> I'm not sure why the two have to been separated. 1) has exact same match
>>>> to TDX as it's all about the tdisp state machine. some of 2) e.g. get TDI status
>>>> is general too.
>>>>
>>>> Not sure whether any specific trick in 2) prevents it from sharing with TDX
>>>> (plus some vendor extended ops)
>>>>
>>>> [1] https://lore.kernel.org/all/20260916115159.1938195-15-aik@amd.com/
>>>
>>> Previously there are already SVM_VMGEXIT_GUEST_REQUEST &
>>> SVM_VMGEXIT_EXT_GUEST_REQUEST, but most of the commands of these kinds
>>> are directly passed to firmware driver, no generic GUEST_REQUEST KVM
>>> exit ABI.
>>
>> I am pretty sure SVM_VMGEXIT_EXT_GUEST_REQUEST will end up exiting to QEMU too to handle the certificates/etc.
> 
> Yes, it sorts out the certificate request and made a *dedicated* KVM
> exit ABI, it is listed right below.
> 
> I mean we now don't have something like a generic GUEST_REQUEST KVM exit
> ABI, which could serve similar as the emulated MMIO approach - pass
> through requests.
> 
>>
>>> Only the tsm report request (SNP_MSG_REPORT_REQ) has a dedicated exit
>>> ABI:
>>>
>>>     /* KVM_EXIT_SNP_REQ_CERTS */
>>>     struct kvm_exit_snp_req_certs {
>>> 	__u64 gpa;
>>> 	__u64 npages;
>>> 	__u64 ret;
>>>     };
>>>
>>> [2] shows SNP TIO is trying to add a new ABI to shuttle vmgexit to
>>> userspace. Note this is not on recent public mail list yet, may not be
>>> the finally intent.
>>
>> but it is.
>>
>>> TIO_OP_BIND/UNBIND/RUN/STOP implements the TDISP state transition,
>>
>> These are handled by the HV (which will go to the PSP to execute them).
>>
>>> TIO_REQ_XXX_/CERTS/MEAS/REPORT implements the evidence collection.
>>> These are the common needs for Trusted I/O.
>>
>> These are supposed to go straight to the PSP. The evidence things are attached on the return path to mimic the existing behavior of SVM_VMGEXIT_EXT_GUEST_REQUEST. I could move the evidence to the TIO_OP_BIND but TDI_INFO (the one with all the digests) is a TIO Guest Request and I want to keep the digests and the evidence together.
>>
>>
>>> TDISP state transition ABIs have no shared data pages to exchange.
>>> Evidence collection has data pages.
>>
>> Right. What you see now is the result of evolution :) At the beginning there was no tio_op and bind/unbind/start/stop were implicitly attached to the guest requests which did not work well.
> 
> Sorry, I can't remember why embed tio_ops in data pages is not a good
> idea.

It is not bad. For the TIO Guest Request, the request and response are encrypted, 1 page each. The data pages though are filled by the HV in the plain (certificates/etc). I can make data pages 2 pages longer and make this work. I'll think about it. But... see below.

>>
>>> I think if we want a unified passthrough mechanism same as MMIO, we
>>> should not have so many exit reasons/op_code/types/flags. We should
>>> embed all these bifurcations in data pages.
>>
>> Data pages are for the evidence only, I may just add another exit code just for that.
>>
>> How many exits do you want here? Happy to move towards generalization. Thanks,
> 
> Not a internal decision, I'm just thinking Trusted I/O is exactly the
> kind of requests that KVM wants to pass-through, so only one
> exit_reasion (such as KVM_EXIT_TRUSTED_IO), an device ID and a payload
> are good enough. No need to specify sub op_codes, they are all
> meaningless to KVM.

Mostly true.

But every time when there is a new thing to guest<->psp/hv protocol, I feel urge to piggyback on already existing calls, hence the current ABI.

Say, in order to validate MMIO, the HV has to:
1) call RMPUPDATE
2) call the PSP to set RMP.validated (which the guest would normally do but not for MMIO RMP).

I do 1) right there in KVM as it is the easiest - KVM has all the bits to execute it.
Then, I do 2) by exiting to QEMU which calls IOMMUFD to talk to the PSP (as KVM is not equipped to make such call).

If I do 1) the same way (== via QEMU), then KVM (well, gmemfd but it is still KVM) needs another ioctl to call RMPUPDATE, from the userspace. I am not convinced this is a better way than just letting SVM KVM to call RMPUPDATE in the first place.


This is the guest request to the PSP though. The TIO OP (bind/unbind/start/stop) is plain forward to QEMU. Thanks,


> 
>>
>>>
>>>
>>> struct kvm_user_vmgexit {
>>> #define KVM_USER_VMGEXIT_TIO_REQ	4
>>> #define KVM_USER_VMGEXIT_TIO_OP	5
>>> 	__u32 type; /* KVM_USER_VMGEXIT_* type */
>>> 	union {
>>> 		struct {
>>> 			__u32 guest_rid;	/* in */
>>> 			__u16 ret;		/* out */
>>> #define KVM_USER_VMGEXIT_TIO_REQ_FLAG_PARAM_STATE	BIT(0)
>>> #define KVM_USER_VMGEXIT_TIO_REQ_FLAG_PARAM_CERTS	BIT(1)
>>> #define KVM_USER_VMGEXIT_TIO_REQ_FLAG_PARAM_MEAS	BIT(2)
>>> #define KVM_USER_VMGEXIT_TIO_REQ_FLAG_PARAM_REPORT	BIT(3)
>>> #define KVM_USER_VMGEXIT_TIO_REQ_FLAG_MMIO_VALIDATE	BIT(4)
>>> #define KVM_USER_VMGEXIT_TIO_REQ_FLAG_MMIO_CONFIG	BIT(5)
>>> #define KVM_USER_VMGEXIT_TIO_REQ_FLAG_SDTE_VALIDATE	BIT(6)
>>> 			__u8  flags;		/* in */
>>> 			__u8  tdi_status;	/* out */
>>> 			__u64 data_gpa;		/* in */
>>> 			__u64 data_npages;	/* in/out */
>>> 			__u64 req_spa;		/* in */
>>> 			__u64 rsp_spa;		/* in */
>>> 			__u64 gpa;		/* MMIO or vTOM */
>>> 			__s32 fw_err;		/* out */
>>> 		} tio_req;
>>>
>>> #define KVM_USER_SVM_VMGEXIT_SEV_TIO_OP_BIND	0
>>> #define KVM_USER_SVM_VMGEXIT_SEV_TIO_OP_UNBIND	1
>>> #define KVM_USER_SVM_VMGEXIT_SEV_TIO_OP_RUN	2
>>> #define KVM_USER_SVM_VMGEXIT_SEV_TIO_OP_STOP	3
>>> 		struct {
>>> 			__u32 guest_rid;	/* in */
>>> 			__u8 op;		/* in: SEV_TIO_OP_ */
>>> 			__u8 reserved[3];
>>> 			__s32 fw_err;		/* out */
>>> 			__s32 reserved2;
>>> 			__u64 fw_tdi_id;	/* out */
>>> 		} tio_op;
>>> 	};
>>> } __packed;
>>>
>>> [2] https://github.com/AMDESE/linux-kvm/commit/07fb82367304fdfa438171aa18fc33bcc1d04d1b
>>>
>>
>> -- 
>> Alexey
>>

-- 
Alexey

