Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796690079;
	b=ei/lGWfKGj7VgAxUMsHMn0xxBufppyNZxO66jeDt2wqOsrfLcGxAH/9M0ZhDzUaSbzgH
	 5crE7x+h1w0EldgGUVMD/mc4TmRHRKlt2dPps1IWTk9Hr3Q8vkrHyaStW+bWJgoT1R0zq
	 Zgpq3ms14k/X/7iX+TTkSY+9x80vaOij+BJjB1ofeDHH5MopKTgWissZURdhABNE7zP8H
	 3BBhpYI4ocFVX9sGdqVFZUORQlGfNMh5hztXPIkVY6o0hIRAKDMGnXbji42nTFNjRNFyM
	 6A1HGwU2F2Mw+4GE58Aw7C6yQTNHe80sFK20zR9joYbJxacAW8PZdE0MakRH0HKByCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690079;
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
	bh=meeZgtasnE8HKLTZolfyF5u+YbjmFifjSGd83cI6IgM=;
	b=MvLEiWXTWlJORYYL8B/epWFHdWw4JYWg12SBxrJOP7lppCbVyKfss6f38fV24MZO+Jcq
	 znRtR2gxFgIRyjTo+F/gjTebZO8w3e1w7FhhGEe9M244fKH0F/3bJHkMZbJJNDnu7Su1t
	 BzK0ceieIJdMGC0T4RtOljLBIg7816oy7V7/EdGgKKmLLGVngkpWopfoodqzwnTXtjw53
	 CNAiHpCPp+TJ7sACIYqUUHdbNtpz8blM5MoznREo3dk8+fWNQ/SWyzFJWmp6Vq/I8Ub+w
	 ACI5LXtsCxzbkMJIaXRJh4lbOC0xm0rvGB9J0KB/gwPqKATek5HwDZSSIL5oRaf4xyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tvFV0gdM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.21
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012021.outbound.protection.outlook.com [40.107.209.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D87606A693;
	Tue,  8 Dec 2026 00:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91D87606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tvFV0gdM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XtR+ejJWtUV/1rlcCR+zpIJJsk2ZEIiVwpIywtRkelAr62AF5J+b2EIKYHqu29yo7SVW5M/W9FrhSn++NuRnmTDVTIf1pRk40SWp2J2eEhs7p2j/HO8GseUjsITJesJC4K4xfPXPugUKO4/XmDVtNRCtJ0gQNMox6SM7CmuQlZMH38UA0L5pkrWwJEx0M3GOmINBMQi9nMIaynj0yL8Z5i5KRBJRWxZ7pLK2JEgu4fnt7o1omspcz0a1k0ccQU+NezkO0w74cj6aWkLIW9Nfx11JsMcxJw3p+pFwonSDmSw8eSRZPaBdSQqp56Ms3Mp5u+dpxaIK5zWvK9F67EbXNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=meeZgtasnE8HKLTZolfyF5u+YbjmFifjSGd83cI6IgM=;
 b=xu44ANkEoyJq4ijZnAxXlslzpBA5ttCF3ai/Cw5DVt0qIzX146mwQTdhWFdCYrKGUvrDJFRS9D+uyb7ujIZlGfCn2r6pMDKRpmHg+4FajEQFc7N6gRbwjMqhGR+v0MHAqKC7BIemCfP4Ms5Hd5aDYHEc/EmZiJQ8tUGDXEuCNu0SU9RJBr8sig01lwjwUl4lGtxqMNIdJA8JNAtQREt8Y2lKctnXv2D3y4trj9cXWJjlByEztdO3AIt4wU8NT9q7TAJZvt9MbbN5J8m88fNG8QlkSkoWLTCgcF5VQRSxZhW4XT18wjkA6GWVZ2zW8oSFocIixvrxqD2buTW/2ndbIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=meeZgtasnE8HKLTZolfyF5u+YbjmFifjSGd83cI6IgM=;
 b=tvFV0gdMuECTuVcRpwBUdWwwGYfIIufE2AnE+xGiVvDfRr8Gnji6rjIid+BUv8c/ANzeTguzzB67XwSP0qeEy6Rn68Xw6xoyTLsHi9xuGrSN47RDcFduHBLfF0x801zZ9jAtKkM91FGH4IdDx2kaJMB0DVoCQgru82CbARulLNA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by SA1PR12MB8841.namprd12.prod.outlook.com
 (2603:10b6:806:376::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 00:34:34 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 00:34:34 +0000
Message-ID: <9d8ad324-7119-4f11-8199-b6cc99650432@amd.com>
Date: Tue, 8 Dec 2026 11:34:27 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC] CoCo: Use MMIO-based protocols (instead of vmcalls) for
 guest-host talk
To: Xu Yilun <yilun.xu@linux.intel.com>, kvm@vger.kernel.org,
 linux-coco@lists.linux.dev
Cc: yilun.xu@intel.com, seanjc@google.com, pbonzini@redhat.com,
 jgg@nvidia.com, kevin.tian@intel.com, rick.p.edgecombe@intel.com,
 linux-pci@vger.kernel.org, kas@kernel.org, aneesh.kumar@kernel.org,
 x86@kernel.org, zhenzhong.duan@intel.com, peter.fang@intel.com,
 chao.gao@intel.com, xiaoyao.li@intel.com, jiewen.yao@intel.com,
 elena.reshetova@intel.com
References: <axJscptf4J1BxIF7@yilunxu-OptiPlex-7050>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <axJscptf4J1BxIF7@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5P300CA0032.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:1fd::6) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|SA1PR12MB8841:EE_
X-MS-Office365-Filtering-Correlation-Id: 5ecf808d-66b6-425b-aa20-08df54c30864
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|5023799004|11063799006|6133799003|261009223027099003|3023799007|18002099003|22082099003|56012099006|261022075727099003|261022105027099003|261021123027099003|261102123227099003|261021135927099003|261028144727099003|261021121427099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	egJ3+116LddQuJHQTQD1CbUcFpG3WVzbbAzfOweL6OUewI5kuHYYk21+JM0E7V2AqdKkpxP2FW3DN0SjOAWyITYtV9WbQcDfIM8SNlvGK0MHkuUPK1QURSz2NxFf2Dgw+LVN8DsSyVSw8wM+LR1ykmjqYSrJKEh5CRuoEqw+RB96a4D3lJLcrOV8vgXj2cWJDx0Kh6DcNryuNP0cC11/q0JBalfxFSvD5aVtl/RVRtVD5lR0bFkcITD/Kc27NnMXXI4WND6U+niWoXbQqGgqcGrztzd0O4blqVMC27zBvMmcX7slAFcyw6YpQaKdU+axdUpGPMmql+JgBv8xpNXoJwZIvPZGtvRAfLEH2zWH0/jDRpfw63dS5EkWxxmWm3T/Wj9JMQ0/x1fyFfc9AvSs5L6mscNKxHGVoQs/5QQHCriYE9jByO3AkgRn47+qLYmuvGUATwYv1Ttbw6q+ZNqagSZUX9PocdCbZpPVCiJpC8a8gRYaAU+R7aidrFy9UF1lVHyeEPwLqylBLTkkMVlPj0JWadwd1lXT0CuKquOHdMTDey3kkfRpzUzlTpZJ4B27LwhEqzqMdihgd+T2GuylwKd+g9+TmdURaXSMpKleSio=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(5023799004)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(261022075727099003)(261022105027099003)(261021123027099003)(261102123227099003)(261021135927099003)(261028144727099003)(261021121427099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VnZVTXZwa29CbDNEZGJQdW9VNTJqb2Q0dEIyRDQ0c1B1NCtyTVd6Mzk0dFU0?=
 =?utf-8?B?K3lZQW0yeVVUOEtrUDl1Tm51Ni84dTRjSk5GZVhjQTk1b20vZGV2dGJRVC94?=
 =?utf-8?B?S0V0L3BvQkIwQU9JaVM5ZGRTWG5KWkhyR1BKUFU1MURJbTVpenJmZGg0Z0pa?=
 =?utf-8?B?NW1OVTRqWkt4VmFKaTRzR0dJVnRkd2ppMWNJMnp5czhGWXBjWllYQnVRWko5?=
 =?utf-8?B?a3NMS24xVGJ3ZHBVZE5ON21FYVFHaDVZOUt5UmdqVUdMZ0ViTHlRWFJ6RUFH?=
 =?utf-8?B?cXc3ek9ZdmpTRWxaVGdMUWpnVzlIbFE3RGxZV1M3Zy9NWHNBempFT0gyZEs0?=
 =?utf-8?B?d1pKYi9oSHJ1Sm9wMHB4cDFJUVd6bTFsRHpDRXZWYmQrbi94MjRnU3JoYTJt?=
 =?utf-8?B?a05kZzh2ZTY0NWoyUmVnUzh0cm5vclBTSHpHRGJPdktGTnFRcnZZZXJ0U1pT?=
 =?utf-8?B?czhtOXpxNitQRU9OZVBlOW5UME5RdUFaOWgyS2l6N0Q5Z2s1a3JDVHVkRWgx?=
 =?utf-8?B?M25NaG83WDduT0R2K1dLeVhGZnpsS045OHdBRXY5ekgwN1kxa3p5V3VTZU94?=
 =?utf-8?B?RlBzS2dub0RiV2ZaNStsdHAxNEVPQUxWVUl4SlhXREppN3hYUitNUmhaYWJx?=
 =?utf-8?B?UnFZTTRUa1VQMXZBbXoycDY3ZmRvSDNKWWRCKzVUVVZZeWoySGN6VkZXZU1H?=
 =?utf-8?B?ZVFidVN5ZXZrb3d5N1hsWGhSZGpFc0kzSE94Mm9wU1VCWnhTOW5ZTHBvYWRk?=
 =?utf-8?B?c1N6d21vMXNWRnhUcE54OXl5MGZtd0tvcE91OGN1WHFQMEFRSkFrMUR6SkVt?=
 =?utf-8?B?LzA1RW5yRDJRSVo2YzhYRTNseWVEZGFHdmFDRXEwaXRPa0RSZ2kxQm05cGNj?=
 =?utf-8?B?M29KMGZoVkVYc0lZN3FOQ2xmdDdZa21LL1ZMWmttWFVpMWU5OGVENCt6NE4w?=
 =?utf-8?B?em5nM2xCUlphVFFzUjdmL0JyVjhqZk9kV0hQVUlrd1FCTGViVmNzSHBZeE9E?=
 =?utf-8?B?QXJTcEV4a1ZkaCttU3BoNFBldUNuOXlQb3JJdHg2VkZ6MFMvZVBZUTBmejQ4?=
 =?utf-8?B?MGFGeGJBSzlZbG1sMWZuM3d5Sms4emwweGJkbnkwbkJ5dk5aZ0pJZ0NiQWVH?=
 =?utf-8?B?cmR4a2JlS1FWWkZ4c0RRNC92eHA2YkFuSWNvREhPUkt6b0Y0VHF0L0F0WS9I?=
 =?utf-8?B?ZVl0V0JKNUh0VUtrODJHK2MzK3U0TWJsRUo1SGpKRitsbzdxSEQyRHpQcmdQ?=
 =?utf-8?B?R3ZNaHE1ZklzNUN0NEc4VHUwUXlKRnpYWHYwUlBYeCtjWGswSWNuQ2NpTzNh?=
 =?utf-8?B?NXh2dDU4K21BejJTeXdjeE5lQUNJVzRFUnNXNjU4KzB4WlZCWFIzSExra1dR?=
 =?utf-8?B?Vm1ySmc5OS9EYVIvWVdycmFNcVJPZEMrckovN1RlNGpqNEg5dmN4aFFVRmVq?=
 =?utf-8?B?OFhscFlSOTVsOERGV2hPZXNtbGN0THgwb2xvNHZHUU5ZN0c2dWswSnNVc1FM?=
 =?utf-8?B?T0dEeEdMcDUwUitOYjNWL2ZXU2tyY0t5WEpGaUszNUZTQ0NHcUNKejFNaDc1?=
 =?utf-8?B?N3luWG5yM1hMbkFrdm9WcjU4ck1uZDZQS2FKeEhaWjFqNGJYVWFpUnlXTnJo?=
 =?utf-8?B?UVA3cllnRFJzOC9MTVprcmNDdHpoaHpFY2pncjJEQTVOR0NqdjFpNCtHaW9Y?=
 =?utf-8?B?WmFYUzVxNVNjbDZjQ2IvODYxMVR5Z1RzVkJnbXBPdXVXTS9CUmlHQ0JQT3pw?=
 =?utf-8?B?eGxoaUJmKzJ1REFGeHk0Z01wMzJvQk0yL3hrY0svTkpJSy9vckd2cnBkak1u?=
 =?utf-8?B?ZTM5SWRSN3BqUk5wYXJZUTRHR0I1NWh5ZU9DN2ZjNmQzRGJsN3VJYTNweXoy?=
 =?utf-8?B?dkFnZVN4ZzR4amloNXBCaU1TOXIyVWE1S3F6d3A0aVJwTE5RanpDMHU5VFBF?=
 =?utf-8?B?MmI2Y1Q2SGM4ck8zUEdwbWxFWDZGUUpDeVVyR0xZZDRPRmUxOWZQZlQrRDNj?=
 =?utf-8?B?OTJSenlpNmZLRE1kYmgrR3NOV3BTeDlCTkMvWXZHWThTN0VkekxHWUEwaEp1?=
 =?utf-8?B?Z1cwRGNqcmludHpmM0pxYVRKNHJ0WlFBSm0vZDNaTGlmL1ZXVXJHUXU2Vyt1?=
 =?utf-8?B?VmgyWktPUm5NRVhQNkpBM0JOS3ZXdnpIaW9HTExJc3VTbEZSdklnSWF5UUhS?=
 =?utf-8?B?UjhwMDJNZFdXayt5R3JxKzFLWjNwZ2FaSWRPekxLakY3TDI1RHptQUUxckVu?=
 =?utf-8?B?b0ErS0pNdTRaVnhuTFVuYW9tbzZYT3pONWdPTllhcEVzTlE0eURla2kzSlRk?=
 =?utf-8?Q?i42ayCxq4SrGMergg3?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ecf808d-66b6-425b-aa20-08df54c30864
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 00:34:34.7420
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: O2IEkJH1gpeMTjOu4xfxRifpl9MJdvyZ8qr3LoUsZCAafQF4w+OY7B4w92P316rybk2HzU3zOAjWkGyRTfMeNw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8841



On 4/12/26 18:32, Xu Yilun wrote:
> Hi all,
> 
> This is to discuss the use of MMIO-based protocols for generic guest-host
> communication, e.g., getting a TSM report, delivering TDISP requests...
> 
> Note this is not formal proposals that have been agreed internally, just
> to start the conversation and gather feedback.
> 
> 
> Background & Problem
> ====================
> In CoCo world, many vCPU operations are handled by VMM via firmware-based
> vmcalls(GHCI/GHCB). The scope also extends to system operations like page
> attribute conversion & system event reporting. KVM handles these requests.
> 
> Later, people tend to use this vmcall mechanism as a generic communication
> channel: guest exchanges some requests with userspace VMM/firmware on the
> channel. KVM doesn't actually handle these requests.
> 
> So KVM needs to interpret each vendor's vmcall opcode to find out which
> request needs to be parsed by KVM, which passes through to userspace/firmware.
> KVM also would like to define every request exiting to userspace via KVM uAPI
> instead of punting all vendor defined register states to userspace [1]. It is a
> maintenance burden that KVM doesn't act on these pass-through requests but
> needs continuous changes to relay them according to vendor SPEC.
> 
> TSM report(Quote) are the existing ones that use vmcalls to exchange
> attestation blobs with the firmware, see SVM_VMGEXIT_(EXT)_GUEST_REQUEST for
> AMD and TDVMCALL_GET_QUOTE for Intel. Trusted I/O are the upcoming ones,
> SVM_VMGEXIT_SEV_TIO_OP for AMD [2] and TDVMCALL_TDCM for Intel [3].
> 
> [1]: https://lore.kernel.org/kvm/Zg18ul8Q4PGQMWam@google.com/
> [2]: https://lore.kernel.org/all/20260916115159.1938195-15-aik@amd.com/
> [3]: https://lore.kernel.org/all/20260924041032.1096569-3-zhenzhong.duan@intel.com/
> 
> BTW, more background for Trusted I/O requests: A guest exchanges TDISP-related
> requests/responses with the host to move an untrusted assigned device(TDI) into
> a trusted state. These requests include: TDI state transition (LOCK -> RUN ->
> UNLOCK); getting TDI attestation blobs; even some platform-specific requests,
> e.g., AMD has some requests to let the firmware verify that the MMIO/DMA mapping
> are set up as required and finally enable Trusted DMA. These Trusted I/O requests
> don't require KVM action, but need host driver (vendor TSM driver) mediation.
> For example, TDISP messages go through PCIe DOE mailbox, but the firmware can't
> control the device directly, the TSM driver relays the message.
> 
> 
> New Direction
> =============
> Actually KVM doesn't need to be involved.
> 
> In last KVM forum, Sean mentions if we could use emulated MMIO to exit to
> userspace VMM and carry these request blobs ([1] also mentioned this approach).
> It seems we would need to define some virtual device. The guest writes the
> request into a shared buffer and triggers the VMM handler by an MMIO access.
> 
> Some research has been done before, mainly leveraging the virtio-vsock. The
> main concern was that virtio is too complex, and some VMMs, guests and guest
> boot phases can't support it. So we are looking for a lightweight MMIO-based
> protocol.
> 
> Some ideas:
> ==========
> - Option 1:
> 
>   - An lightweight virtio-mmio like device, enumerated by ACPI or Device tree.
>     It supports all "guest requests" that GHCI/GHCB now has: Each vCPU can issue
>     guest requests in parallel via its shared page.
>   - Concerns:
>     - The definition of the device is vague, the architectures decides which
>       requests go through it. No clear definition.
>     - To mimic the nature of vmcalls which executes on per vCPU basis. A
>       device should have per vCPU interfaces, seems weird.

I do not like this one very much as it adds a requirement to have more PCI drivers and this one is untrusted by its nature which in unwanted in TDISP-unaware guest OS.


> - Option 2:
> 
>   - Narrow the scope to Trusted-I/O. A virtual PCIe capability (a DVSEC) for
>     TDISP capable devices which forwards the TDISP state transition/attestation
>     request to the userspace VMM/firmware, so the scope of carried requests are
>     naturally affined to the device
>   - One PCI config register receives a shared communication page (GPA).
>   - Another config register for the doorbell.
>    -  Concerns:
>        - No support to other features like TSM report. Keep on using vmcall or
>       make a dedicated MMIO device for it?

This will need to be standardized in the PCIe spec to not clash with upcoming capabilities though. May be QEMU could simulate some DOE objects...

OTOH there is not that much to do in KVM (at least for AMD SEV), most of the work happens in QEMU anyway and this context switching is a relatively small part (and is expected to shrink more in my case). Other hypervisors use a different interface anyway.


> Thanks for your time.

thank you for bringing this up!

-- 
Alexey

