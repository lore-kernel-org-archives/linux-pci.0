Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796715280;
	b=HSkUXPdmi88tpncZwuLW2+vCjZ331yMUbM0dhrEOpvpHLO+eoW8523/Q+7uWbrY43jRH
	 pTXkjiEGMUsxJCnzpsCiw2wFitTBXkPN90eZtp7qzH9sKEmpp8+3b/et+Nrf0Q+6f4apO
	 V6T6MgAturXQlNTQ/fvt75W35zpEd1bF0MLMm4G3ih+E3Cq34tT9r0zu+AYvWcpzFKrMa
	 +KNfXOsUdOK895iizkXuihO1D+6C2FXYeTAW4zAnlpPc14CA+uzB0jXdNAjTFq/nkNjE8
	 L5Tn5W8PQrTNA82HObXb5i+7t0P9VuZ0wVMVLmkaqi72oYFCVGWiVGraBQu9sYnXFUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715280;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=vuJAiD6jLHYjZPXcti9WTCylKaIb9RaWUdrK7/HlaR8=;
	b=d1cRt79LZrcgA51jojEiHP7fdSMHIlkslAJ2ulaKQXx2hHGixqFgQaw3CH+agAKpR/iC
	 eYN1jVkcpmU6FIh7kFDv7dNH8hIG5FvtXzoZfnSniQD0H2AlfPciwhdCoGFyp6VbtFrg8
	 VRRfOPIGG38af7C7ikMG2/PO2koyYFJnvO7J86xEVoHi0FhOQNqFyG3i/YXcXMXMXiwzN
	 ygdhQWpW0dsa4sh6q/qSthyUldWhNP2LVOhnoDgrUkTdVk19GzrntGk8j/dR29JFxWDb0
	 PpSxfrGmMQrKTLxV/VjRlThEdoIwmHxlTag+Ix3OOm/CBrfhaL+YO+TPztxrDpcFwtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PyeKnq1G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.34
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012034.outbound.protection.outlook.com [52.101.53.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA391606A31D;
	Tue,  8 Dec 2026 07:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA391606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PyeKnq1G
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ghf+me8ynQcDF/h81hrJTO8MRQZoBdqcmH+7JPL86vJOhW8GhHirVozHNHLHSgrkymIYNIETJO7JS3JLJZqUKF2p4+lsgPhD0Yi2kX7Q38UaTfjXrPr568toifpKEIhy2aWsH02m9I1ml2hW3ZPsu+pxnX3xVc4lH2c+NYEwQkB7mWb/dIXrH7V+9j1SPDRLhTgWlV3V47/n6pMpGUUghTBtr0CSJM6yK9Uk3D8sROVhmiRUcbrvGTR3pexAB7zb5ZgyZXUDBXVTXjmaBdwkJySle0vpHWOgkC+OoHz67IdPlFBeWyPaqsDhTvFyd3ud2ElCW7zBKTUO2RVgVPYseA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vuJAiD6jLHYjZPXcti9WTCylKaIb9RaWUdrK7/HlaR8=;
 b=BOaLnyLwfBQr7zhLkJ2j2iEqv2yzyLoZwgqMDduD9Vl2IKYj00wBBvywM9XKAAWnqhC2Me6wSBKo4yYvNlQ7aOYwDjoIFUoNSym9DUwB+pk3OZYE4adpSNG/yynoOpXCxq1Ol85EKEXMLUM5LrNz9XIuUXFX3pxyCaxGRJ5CYTKYp3ZGaGganLWBl5vMZR7v818Y0A+1EoeR6i2KEguA1YukhmY83Mn+WhoUxPis5aX1YtyH91MKjLbxJdSNrLcucIQSX2qejmgvFp1th73hxa8MyXt/KHojpEmX0h008BpEVcTnLS+vIWvK0dpdh11AybX0Zt7vjZIegO6SbWMOiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vuJAiD6jLHYjZPXcti9WTCylKaIb9RaWUdrK7/HlaR8=;
 b=PyeKnq1Gd0vHrmvE7k6XFz4NnKmLvTmkP3ds4LrzVGq5dV/9Tn+3u8jSRTFcvjzQhudo9PlKAEtRubwy5d1xXDzC/JC5gOxokfoZ0X5Qf5B0BXmZd8WQRishWFWtXFtLsPQp1zMm2RI/qzpVqGg629LtQ2DokWp5fYIa+n9hho9pwsH1gSAxw8kVB4lx0+djjdHVym2DAwqW79FAvzXbfTqYWvhMlMOwJZ8ug85UwaMwHyhUOgQB0LUrxTwl16y2T+M+1Ts7gLXSCwT3YB+o104ml7w+kbDrqmwcrZgcR3dxuFFP219YTVYa7x0vYZMvURptHVo3Y77IlJH153UMtQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by DS7PR12MB6023.namprd12.prod.outlook.com
 (2603:10b6:8:85::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 07:34:32 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 07:34:32 +0000
Date: Tue, 8 Dec 2026 15:34:26 +0800
From: Richard Cheng <icheng@nvidia.com>
To: Srirangan Madhavan <smadhavan@nvidia.com>
Cc: Alison Schofield <alison.schofield@intel.com>, 
	Bjorn Helgaas <bhelgaas@google.com>, Dave Jiang <dave.jiang@intel.com>, 
	Davidlohr Bueso <dave@stgolabs.net>, Ira Weiny <iweiny@kernel.org>, 
	Jonathan Cameron <jic23@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, 
	linux-cxl@vger.kernel.org, linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Li Ming <ming.li@zohomail.com>, Joshua Machauer <machaujo@amazon.de>, 
	Alex Williamson <alex.williamson@redhat.com>, vsethi@nvidia.com, alwilliamson@nvidia.com, 
	Sai Yashwanth Reddy Kancherla <skancherla@nvidia.com>, Vishal Aslot <vaslot@nvidia.com>, 
	Manish Honap <mhonap@nvidia.com>, Jiandi An <jan@nvidia.com>, linux-tegra@vger.kernel.org, 
	Alejandro Lucero Palau <alejandro.lucero-palau@amd.com>
Subject: Re: [PATCH v18 18/19] PCI/CXL: Flush host and device caches for CXL
 bus reset
Message-ID: <axeyi_EyXL2K3SRv@MWDK4CY14F>
References: <20261205041453.3946529-1-smadhavan@nvidia.com>
 <20261205041453.3946529-19-smadhavan@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205041453.3946529-19-smadhavan@nvidia.com>
X-ClientProxiedBy: SIAPR04CA0027.apcprd04.prod.outlook.com
 (2603:1096:4:28a::20) To LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22)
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
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|DS7PR12MB6023:EE_
X-MS-Office365-Filtering-Correlation-Id: eb48e33b-92ec-41fc-715b-08df54fdb386
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|7416014|1800799024|5023799004|4143699003|11063799006|6133799003|261009223027099003|261021123027099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	xOCAEU46odI0Ww4i+mvvDY/Y9MU4t65B2lgM3KwvsCbt1GkrWECFs2PnMDIc9e+5LLA9RoZqQVUZGHwofQoqo4W5zSpDGR/QJSf1iCdqjNYTOUrtPVLcrzmAPxRNIq/+dJ+EYeUbt/cC6i1u2eAMElxhXtpVPatKx9Upbh5swiudXQ8MhukbOrynhK/9WBPBSs1AlUytquIRBH8DIQ4/K+2YF5z/CCSkV3RzXzlAhUKgR5aYtZ89e+gB/zAqyoROQSeBvX3McCKkOE6+yazLAxwsb4zq8PBiD99DxjaFjDIJUrya4ESnCxRTowrGhWutY4vLNiylD+WBSEWtVJb8ql/sGczYE0fxX1/Ut6w0ReHff8oLiXl6t7zOM4iXDvobBFcSQ1+Da5yQhlxlmqBIgmWwrI+hJsf+cBM+FwmhA63EpNC85280itRq42MWYykZ1IAXyB9sElzdb5cni3T/D8HhS7+movdWkary7Olw4rzHKok3OJyWKdHUXFA+SIVsyAquXg80z3AAan4JhwGpt+f5prKuLrvEW9Cronu6ZspnW1lzOQ6dVFPggIKey8c0qds6LOlhsjX5sqblhP21xTfPSWksYCCLrEjEH4BJZHao9gFTI6wBrdR/+kb5ulgT3BDLPn4WJ++3avDrvJz0uzZ+qmaPYa4Nw0eDY1uC+Kk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(5023799004)(4143699003)(11063799006)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?abgt1n3CylYN8F1wAmaBHMYOPlnsLnAyii6pBHzTpkMBebPBW23V94s2nNzM?=
 =?us-ascii?Q?3o6jx8cjZhOurDIiwZZVn8xn0ol5fUghF4KSwXSBVne58yIWe4Kl/GaM3RX5?=
 =?us-ascii?Q?JiFguuv6/VnHv0H7FK1IMidzQbetju++PBI1No8cCoqQvbteiu+LGKBuKsZX?=
 =?us-ascii?Q?mGJzWCNmznl37MICo5SM9z71l0YyHCOvjazeAK0smzopkrqDJT/f+bkUZTMi?=
 =?us-ascii?Q?xkKCX1Fkqu/9xOTRy8hUGjc10UaVC7ZxzkEnUiHlzxmNspHRFrGUKr2z+ryl?=
 =?us-ascii?Q?JkwPs3KbFn5L1chKGEQ8S60Ue86VVn/2akjsWZoKVATIp8J74f/RupVRy5Zx?=
 =?us-ascii?Q?2E7vt5+aBR3GrDJs0Jyn3YiaOGMCqGCUel9dDdQKX5R23uBXJvC9oqZN+146?=
 =?us-ascii?Q?1VKLsM9ORokO3/XKO6dcaoI48MiJQMkcHUh30ohFRBU06TPKqmmUrBQJRYm/?=
 =?us-ascii?Q?5BQzGZ3n3J08cL78y0XMo9sWvvLFGgHYKNw1nukqptHLoB1uOVlLfDoB3M7k?=
 =?us-ascii?Q?N0/pANE2Y0Xw7RRfEynGP4ooI/ng5lBYHZE7tDAmwhCOS/hC5My97pMgQ2Gq?=
 =?us-ascii?Q?3qGJKWfiK1q0NRxVnKRQs3LwjKSDS72//jpEujxLlN3xmhqrv4glt5gbLcR8?=
 =?us-ascii?Q?Ps1AY9u4f9yr4zlJxgrTHhRCJYLnMjMnOFBMOwHp6uyGYwf3xwWalSlmiCYa?=
 =?us-ascii?Q?8CsDKpiJvdQ3h/7TwDmOXE1QgpcTGLcI1PcNpq93w4XgJNE/lZbgY4w1O614?=
 =?us-ascii?Q?8UDaAPaACblFiuQoS29Z+4Vcur0XWccBgKOiZJTA8WHC5Y8UtaGnJnPsA+lZ?=
 =?us-ascii?Q?oJKbpjWB0/0YcMSPJ/3n8osW4JUL3OZ0HyxmolAF3AV6vygLTGOq9XbMowt9?=
 =?us-ascii?Q?SkhBg+C3KW7D/UKQprLhb7jFHfAy/RloMublAwtLhuS113Q4Q+nvQsljeikn?=
 =?us-ascii?Q?v44eEJV8w08HqsFFN0IkPJZdMTsjfPwO43JQcdKy5NBHK6bHMLKDfoBTN5wM?=
 =?us-ascii?Q?MG76sCtO8h+mn2hAN9kLmhPBj/CUb6C01a8C4K783u8tMAg6OkmxyUgxnsrK?=
 =?us-ascii?Q?XyCjhr9PTKSNKlor4nMO3vkBhpKLi3pmD63uqdo813hPX3JmklJSp+Eq+qCm?=
 =?us-ascii?Q?VpVxzUGORYeDXarZuGIDSiY1qHR1+gYrhD7OULaCQ2b51XGnlndNyFi4ywGj?=
 =?us-ascii?Q?sYqpWzDAdJ7TGZVIUeKnmqZNDORouFaJCEf/a1UVuCCjQU2FIAEj+vBtJHgV?=
 =?us-ascii?Q?o81BGTIlbOMINjbWXtmD0wFobkmummgy8Uic9Ed6wojejRbHYyzXnCOjBEM3?=
 =?us-ascii?Q?XaRStIVkfjSgPOjGSGghfeKkVTLGYTjDjmRV9PKwsmvH15ka71KUd2JLdcCB?=
 =?us-ascii?Q?sl0BnCYL63di24Y5FeMaK6sPCDVPoJVIpmKZG7si+80K+12JrDPXbPzE5ZhU?=
 =?us-ascii?Q?pxuJJ8t4a+dL/O7zoCXoAbtHkvWoIXqxPO4On4bbopYS81m43ZdOoItHNmZm?=
 =?us-ascii?Q?0KOAATH/5mC7ocDsV5ubT8x5/C9J+c+mpQ79hfy5KSGFPaSkiRzSwTxiPQ/Y?=
 =?us-ascii?Q?zbxUil5TAVIIhaW3wL1na8j2ORCXm8wRohberHeOhKh7usWTaXlYh2Fxlzi0?=
 =?us-ascii?Q?OT786i9faKoCKhsX6ceNsdmANUdW6apIjUisRFX473J6mkfZxAYF3CWFkvsB?=
 =?us-ascii?Q?fjRzB6ZkASn4Mbcw32VvpEawqYxMLvDxWO4F3k+2yIz623al9mOb58+lB2dV?=
 =?us-ascii?Q?oF6h+6NnCQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eb48e33b-92ec-41fc-715b-08df54fdb386
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 07:34:32.7292
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2Wb9DMZU/J2+wHgx3SZfDguHMSY/jRiA0N2e1WdvZZbka0tUcjIUzTO8KiesQnCnAhd1iPjkZ0B8DuAH2XIE3A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6023

On Sat, Dec 05, 2026 at 04:14:52AM +0800, Srirangan Madhavan wrote:
> CXL bus reset can reset a Type 2 device while its host and device caches
> still contain data for the device's HDM ranges. Flush the host caches,
> disable device caching, and trigger device cache writeback and
> invalidation when supported before reset. Invalidate the host caches
> again before ending IOMMU exclusion.
> 
> Hold the CXL region lock only to take the snapshot and reserve the
> affected HPA ranges, to mark the HDM registers offline right before the
> reset, to restore the state after the reset, and to clear the marks once
> the second invalidation is done. Do the host cache flushes and the bus
> reset without the lock. The reserved ranges and the pending mark keep new
> decode from coming online in between, and a region torn down during the
> reset does not access the device's registers. Preserve the device's cache
> policy across the operation.
> 
> If reset was not attempted, undo preparation without changing the saved
> PCI command unless cleanup fails. After an attempted reset, keep the
> device disabled on recovery failure and do not re-enable caching against
> unrestored HDM state. Enable bus mastering only after the IOMMU is
> restored, so that no DMA request reaches the blocking domain.
> 
> If no cached HDM state exists, retain the existing CXL bus reset path.
> For a device with cached state, reject the reset if its cache-maintenance
> state cannot be safely prepared or restored. An invalidation provider is
> required unless the existing test-only CXL_REGION_INVALIDATION_TEST bypass
> is enabled.
> 
> Signed-off-by: Srirangan Madhavan <smadhavan@nvidia.com>
> 
> ---
> Changes in v18:
> - Do not hold the region lock across the bus reset. Share the prepare,
>   offline, restore and unmark windows of the CXL Reset path, and do the
>   host cache flushes and the bus reset without the lock (Dave)
>   https://lore.kernel.org/linux-cxl/5616c825-454e-4eba-9352-b06d98dc123a@intel.com/
> - Check that a slot or parent bus reset can run before touching the
>   device, and that the SBR unmask took effect before resetting, so a bus
>   reset that cannot run no longer leaves the device disabled with caching
>   off. Any result from the bus reset itself still counts as an attempted
>   reset (Sashiko)
>   https://sashiko.dev/#/patchset/20261105185917.2667656-1-smadhavan@nvidia.com?part=18
> ---
>  drivers/pci/cxl.c | 164 ++++++++++++++++++++++++++++++++++++----------
>  drivers/pci/pci.c |  35 ++++++++--
>  drivers/pci/pci.h |  20 ++++--
>  3 files changed, 173 insertions(+), 46 deletions(-)
> 
> diff --git a/drivers/pci/cxl.c b/drivers/pci/cxl.c
> index 0d5225e8141b..a86d56b5879b 100644
> --- a/drivers/pci/cxl.c
> +++ b/drivers/pci/cxl.c
> @@ -415,6 +415,11 @@ static int pci_cxl_restore_state(struct pci_dev *pdev,
>  	return cxl_restore_state(pdev, snapshot);
>  }
>  
> +static int cxl_reset_restore_cache_policy(struct pci_dev *pdev, int dvsec,
> +					  u16 saved_ctrl2);
> +static int cxl_reset_cache_prepare(struct pci_dev *pdev, int dvsec, u16 cap,
> +				   struct cxl_pci_cache *cache);
> +
>  /*
>   * Prepare window. Hold the region lock only long enough to capture the HDM
>   * state, reserve its ranges and mark the device as resetting. The caller does
> @@ -430,10 +435,12 @@ static struct cxl_hdm_info *cxl_reset_hdm_prepare(struct pci_dev *pdev,
>  	struct cxl_hdm_info *snapshot;
>  	int rc;
>  
> -	rc = cxl_pci_read_config_word(pdev, dvsec + PCI_DVSEC_CXL_CTRL2,
> -				      &cache->saved_ctrl2);
> -	if (rc)
> -		return ERR_PTR(rc);
> +	if (cap & PCI_DVSEC_CXL_CACHE_CAPABLE) {
> +		rc = cxl_pci_read_config_word(pdev, dvsec + PCI_DVSEC_CXL_CTRL2,
> +					      &cache->saved_ctrl2);
> +		if (rc)
> +			return ERR_PTR(rc);
> +	}
>  
>  	cxl_region_quiesce_lock();
>  	snapshot = cxl_hdm_cache_snapshot(&pdev->hdm);
> @@ -443,6 +450,10 @@ static struct cxl_hdm_info *cxl_reset_hdm_prepare(struct pci_dev *pdev,
>  		cxl_region_quiesce_unlock();
>  		return snapshot;
>  	}
> +	if (!snapshot->dvsec_ctrl_valid) {
> +		rc = -ENXIO;
> +		goto free_snapshot;
> +	}
>  	/* Judge the snapshot: the live cache can change after it was taken. */
>  	if (cxl_hdm_snapshot_is_dvsec_decoded(snapshot)) {
>  		rc = -EOPNOTSUPP;
> @@ -479,14 +490,13 @@ static struct cxl_hdm_info *cxl_reset_hdm_prepare(struct pci_dev *pdev,
>  }
>  
>  /*
> - * Restore window. Take the region lock to refresh the decoder settings in
> - * @snapshot from the cache and write the HDM state back. Leave @pdev disabled
> - * on failure.
> + * Restore window. Take the region lock again to bring the cached decoders up
> + * to date and write the HDM state back. The pending mark stays set: the caller
> + * does the host cache flush without the lock and then calls
> + * cxl_reset_hdm_unmark().
>   *
> - * Refresh the decoders now rather than rely on the copy taken before the
> - * reset: a region commit or teardown during the reset has updated the cache,
> - * and restoring older decoders would leave the device decoding ranges the
> - * CXL core considers free.
> + * A region torn down during the reset has already refreshed the cache, so the
> + * decoders are re-read here instead of restoring the snapshot's stale copy.
>   */
>  static int cxl_reset_hdm_restore(struct pci_dev *pdev,
>  				 struct cxl_hdm_info *snapshot, u16 *command)
> @@ -495,7 +505,9 @@ static int cxl_reset_hdm_restore(struct pci_dev *pdev,
>  
>  	cxl_region_quiesce_lock();
>  	rc = cxl_hdm_cache_copy_decoders(&pdev->hdm, snapshot);
> -	if (!rc)
> +	if (rc)
> +		pci_err(pdev, "failed to refresh cached HDM decoders: %d\n", rc);
> +	else
>  		rc = pci_cxl_restore_state(pdev, snapshot, command);
>  	/* The registers are usable again; later teardowns write them. */
>  	cxl_hdm_cache_set_regs_offline(pdev, false);
> @@ -509,7 +521,7 @@ static int cxl_reset_hdm_restore(struct pci_dev *pdev,
>   * teardown from here on does not access the registers of a device in reset. A
>   * teardown before this point still writes them.
>   */
> -static void cxl_reset_regs_offline(struct pci_dev *pdev)
> +void cxl_reset_regs_offline(struct pci_dev *pdev)
>  {
>  	cxl_region_quiesce_lock();
>  	cxl_hdm_cache_set_regs_offline(pdev, true);
> @@ -529,63 +541,143 @@ static void cxl_reset_hdm_unmark(struct pci_dev *pdev)
>  }
>  
>  /**
> - * pci_cxl_reset_prepare() - allocate HDM state storage ahead of a bus reset
> + * pci_cxl_reset_prepare() - prepare HDM state and caches before a bus reset
>   * @pdev: device about to be reset
> + * @cachep: receives the cache state to pass to
> + *	    cxl_restore_state_after_pci_reset()
>   *
> - * Copy the cached HDM state before the reset, so that restoring cannot fail
> - * for lack of memory. The decoder settings are refreshed when the state is
> - * restored.
> + * Capture HDM state and reserve its ranges under the region lock, then drop
> + * the lock and complete host and device cache maintenance. No region lock is
> + * held across the reset: the device's decoders cannot commit until
> + * cxl_restore_state_after_pci_reset() clears the pending mark.
>   *
> - * Return: storage for cxl_restore_state_after_pci_reset(), to be freed with
> - * kfree(); NULL when @pdev has no cached HDM state; or an ERR_PTR() on
> - * failure.
> + * Return: snapshot to be freed with kfree(), NULL when no cached HDM state is
> + * present, or an ERR_PTR() on failure. A cached device without a valid DVSEC
> + * snapshot is rejected because its cache-maintenance scope is unknown.
> + * Only a successful non-NULL snapshot returns with *@cachep set. The caller
> + * must pass both to cxl_restore_state_after_pci_reset() even if reset is never
> + * attempted. The snapshot remains caller-owned. All other returns leave
> + * *@cachep NULL and nothing reserved or marked.
>   */
> -struct cxl_hdm_info *pci_cxl_reset_prepare(struct pci_dev *pdev)
> +struct cxl_hdm_info *pci_cxl_reset_prepare(struct pci_dev *pdev,
> +					struct cxl_pci_cache **cachep)
>  {
>  	struct cxl_hdm_info *snapshot;
> +	struct cxl_pci_cache *cache;
> +	u16 dvsec, cap, command;
> +	int rc;
>  
>  	device_lock_assert(&pdev->dev);
> -	snapshot = cxl_hdm_cache_snapshot(&pdev->hdm);
> -	if (IS_ERR(snapshot))
> -		return PTR_ERR(snapshot) == -ENXIO ? NULL : snapshot;
> +	*cachep = NULL;
> +	if (!pdev->hdm)
> +		return NULL;
>  
> +	rc = cxl_pci_device_dvsec(pdev, &dvsec, &cap);
> +	if (rc == -ENOTTY)
> +		return ERR_PTR(-ENODEV);
> +	if (rc)
> +		return ERR_PTR(rc);
>  	/* Raw reset callers may not have saved the PCI state needed for restore. */
>  	if (!pdev->state_saved) {
>  		pci_err(pdev, "CXL bus reset requires saved PCI state\n");
> -		kfree(snapshot);
>  		return ERR_PTR(-EINVAL);
>  	}
>  
> +	cache = kzalloc_obj(*cache);
> +	if (!cache)
> +		return ERR_PTR(-ENOMEM);
> +
> +	snapshot = cxl_reset_hdm_prepare(pdev, dvsec, cap, cache);
> +	if (IS_ERR(snapshot)) {
> +		kfree(cache);
> +		return snapshot;
> +	}
> +
> +	rc = cxl_reset_cache_prepare(pdev, dvsec, cap, cache);
> +	if (!rc && !pci_wait_for_pending_transaction(pdev))
> +		rc = -ETIMEDOUT;
> +	if (rc) {
> +		rc = cxl_restore_state_after_pci_reset(pdev, snapshot, cache, false,
> +						       rc, &command);
> +		kfree(snapshot);
> +		return ERR_PTR(rc);
> +	}
> +
> +	*cachep = cache;
>  	return snapshot;
>  }
>  
>  /**
> - * cxl_restore_state_after_pci_reset() - restore CXL state after a bus reset
> + * cxl_restore_state_after_pci_reset() - finish a prepared reset and release its quiesce
>   * @pdev: device that was reset
>   * @snapshot: storage from pci_cxl_reset_prepare()
> + * @cache: quiesce state from pci_cxl_reset_prepare()
> + * @reset_attempted: reset helper was invoked and may have affected hardware
> + * @rc: preparation or PCI reset result
>   * @command: returns the saved PCI_COMMAND value to apply once the IOMMU is
>   *	     restored
>   *
> - * Under the region quiesce, refresh the decoder settings in @snapshot from the
> - * cache and restore: first the PCI configuration needed to reach HDM MMIO,
> - * then the HDM decoder and CXL Device DVSEC state. Leave @pdev disabled on
> - * failure.
> + * Restore state through pci_cxl_restore_state(), complete host invalidation,
> + * and restore the cache policy changed by planned-reset preparation. When
> + * @reset_attempted is false, undo preparation without changing the saved PCI
> + * command, unless cleanup itself fails. After an attempted reset, keep caching
> + * and the device disabled if state restoration or host invalidation fails.
> + * A reset-helper error does not prove that hardware was untouched.
> + * Unplanned recovery uses pci_cxl_restore_state() directly and owns its own
> + * quiesce and cache-maintenance sequencing.

Hi Srirangan,

Just a small nit, I can't find the unplanned recovery caller you describe
here. Wonder what that is ?

Best regards,
Richard Cheng.


>   *
>   * Bus mastering stays off, because the caller has not yet restored IOMMU
>   * translation and a DMA request now would hit the blocking domain. The caller
>   * calls cxl_restore_command_after_pci_reset() once the IOMMU is restored.
> + *
> + * The region lock is taken only to restore the HDM state and, after the host
> + * cache invalidation, to clear the pending mark that blocks decoder commits.
> + * Complete host cache invalidation before PCI operation resumes, then release
> + * the reserved ranges and free @cache on every exit. @snapshot remains
> + * caller-owned.
>   */
>  int cxl_restore_state_after_pci_reset(struct pci_dev *pdev,
>  				      struct cxl_hdm_info *snapshot,
> -				      u16 *command)
> +				      struct cxl_pci_cache *cache,
> +				      bool reset_attempted, int rc, u16 *command)
>  {
> -	int rc;
> +	int rc2 = 0, policy_rc = 0;
>  
> +	*command = 0;
> +	if (!cache)
> +		return rc;
>  	device_lock_assert(&pdev->dev);
> -	rc = cxl_reset_hdm_restore(pdev, snapshot, command);
> -	if (rc)
> -		cxl_reset_save_disabled_state(pdev);
>  
> +	/* The restore result matters only after an attempted, uncorrupted reset. */
> +	if (reset_attempted && !rc)
> +		rc = cxl_reset_hdm_restore(pdev, snapshot, command);
> +
> +	/* Complete host invalidation before ending IOMMU exclusion. */
> +	if (reset_attempted || cache->cache_disabled) {
> +		rc2 = cxl_hdm_quiesce_flush(&cache->quiesce);
> +		if (rc2)
> +			pci_err(pdev,
> +				"failed to invalidate CPU cache after CXL bus reset: %d\n",
> +				rc2);
> +	}
> +	cxl_reset_hdm_unmark(pdev);
> +	/* Undo preparation on abort; enable caching after reset only if safe. */
> +	if (cache->cache_disabled && (!reset_attempted || (!rc && !rc2)))
> +		policy_rc = cxl_reset_restore_cache_policy(pdev, snapshot->dvsec,
> +							  cache->saved_ctrl2);
> +	if (reset_attempted) {
> +		rc = rc ?: rc2 ?: policy_rc;
> +		if (rc)
> +			cxl_reset_save_disabled_state(pdev);
> +	} else {
> +		/* An aborted reset alone must not poison the saved PCI command. */
> +		if (rc2 || policy_rc)
> +			cxl_reset_save_disabled_state(pdev);
> +		rc = rc ?: rc2 ?: policy_rc;
> +	}
> +
> +	cxl_hdm_quiesce_destroy(&cache->quiesce);
> +	kfree(cache);
>  	return rc;
>  }
>  
> @@ -728,7 +820,7 @@ static int cxl_reset_cache_prepare(struct pci_dev *pdev, int dvsec, u16 cap,
>  	int rc;
>  
>  	rc = cxl_hdm_quiesce_flush(&cache->quiesce);
> -	if (rc)
> +	if (rc || !(cap & PCI_DVSEC_CXL_CACHE_CAPABLE))
>  		return rc;
>  
>  	/* Track an attempted change so partial failures still restore policy. */
> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index 3d9647c110dd..9fd15fdb3872 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -5060,9 +5060,11 @@ static int pci_reset_bus_function(struct pci_dev *dev, bool probe)
>  
>  static int cxl_reset_bus_function(struct pci_dev *dev, bool probe)
>  {
> +	struct cxl_pci_cache *cache;
>  	struct pci_dev *bridge;
>  	u16 dvsec, reg, val;
>  	u16 command;
> +	bool attempted = false;
>  	int rc;
>  
>  	/*
> @@ -5089,19 +5091,30 @@ static int cxl_reset_bus_function(struct pci_dev *dev, bool probe)
>  	if (probe)
>  		return 0;
>  
> +	/*
> +	 * Check that a bus reset can run before touching device state, so that
> +	 * a later -ENOTTY cannot mean "nothing was reset".
> +	 */
> +	rc = pci_dev_reset_slot_function(dev, PCI_RESET_PROBE);
> +	if (rc == -ENOTTY)
> +		rc = pci_parent_bus_reset(dev, PCI_RESET_PROBE);
> +	if (rc)
> +		return rc;
> +
>  	rc = pci_read_config_word(bridge, dvsec + PCI_DVSEC_CXL_PORT_CTL, &reg);
>  	if (rc)
>  		return -ENOTTY;
>  
>  	struct cxl_hdm_info *snapshot __free(kfree) =
> -		pci_cxl_reset_prepare(dev);
> +		pci_cxl_reset_prepare(dev, &cache);
>  	if (IS_ERR(snapshot))
>  		return PTR_ERR(snapshot);
>  
>  	rc = pci_dev_reset_iommu_prepare(dev);
>  	if (rc) {
>  		pci_err(dev, "failed to stop IOMMU for a PCI reset: %d\n", rc);
> -		return rc;
> +		return cxl_restore_state_after_pci_reset(dev, snapshot, cache,
> +							 false, rc, &command);
>  	}
>  
>  	if (reg & PCI_DVSEC_CXL_PORT_CTL_UNMASK_SBR) {
> @@ -5112,14 +5125,26 @@ static int cxl_reset_bus_function(struct pci_dev *dev, bool probe)
>  				      val);
>  	}
>  
> -	rc = pci_reset_bus_function(dev, probe);
> +	if (cxl_sbr_masked(bridge)) {
> +		/* The unmask did not take effect, so SBR would do nothing. */
> +		rc = -ENOTTY;
> +	} else {
> +		if (snapshot)
> +			cxl_reset_regs_offline(dev);
> +		rc = pci_reset_bus_function(dev, probe);
> +		/*
> +		 * A bus reset method was verified above, so any result, even
> +		 * -ENOTTY from the wait for the bus, may follow a reset.
> +		 */
> +		attempted = true;
> +	}
>  
>  	if (reg != val)
>  		pci_write_config_word(bridge, dvsec + PCI_DVSEC_CXL_PORT_CTL,
>  				      reg);
>  
> -	if (!rc && snapshot)
> -		rc = cxl_restore_state_after_pci_reset(dev, snapshot, &command);
> +	rc = cxl_restore_state_after_pci_reset(dev, snapshot, cache, attempted,
> +					       rc, &command);
>  
>  	pci_dev_reset_iommu_done(dev);
>  
> diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
> index cdbe4a8b4050..546911ad8af4 100644
> --- a/drivers/pci/pci.h
> +++ b/drivers/pci/pci.h
> @@ -737,14 +737,18 @@ static inline void pci_doe_disconnected(struct pci_dev *pdev) { }
>  #endif
>  
>  struct cxl_hdm_info;
> +struct cxl_pci_cache;
>  #ifdef CONFIG_CXL_RESET
>  void pci_cxl_hdm_cache_init(struct pci_dev *pdev);
>  void pci_cxl_hdm_cache_release(struct pci_dev *pdev);
>  int cxl_reset_function(struct pci_dev *pdev, bool probe);
> -struct cxl_hdm_info *pci_cxl_reset_prepare(struct pci_dev *pdev);
> +struct cxl_hdm_info *pci_cxl_reset_prepare(struct pci_dev *pdev,
> +					struct cxl_pci_cache **cachep);
> +void cxl_reset_regs_offline(struct pci_dev *pdev);
>  int cxl_restore_state_after_pci_reset(struct pci_dev *pdev,
>  				      struct cxl_hdm_info *snapshot,
> -				      u16 *command);
> +				      struct cxl_pci_cache *cache,
> +				      bool reset_attempted, int rc, u16 *command);
>  int cxl_restore_command_after_pci_reset(struct pci_dev *pdev,
>  					const struct cxl_hdm_info *snapshot,
>  					u16 command);
> @@ -756,16 +760,22 @@ static inline int cxl_reset_function(struct pci_dev *pdev, bool probe)
>  	return -ENOTTY;
>  }
>  
> -static inline struct cxl_hdm_info *pci_cxl_reset_prepare(struct pci_dev *pdev)
> +static inline struct cxl_hdm_info *
> +pci_cxl_reset_prepare(struct pci_dev *pdev, struct cxl_pci_cache **cachep)
>  {
> +	*cachep = NULL;
>  	return NULL;
>  }
>  
> +static inline void cxl_reset_regs_offline(struct pci_dev *pdev) { }
> +
>  static inline int
>  cxl_restore_state_after_pci_reset(struct pci_dev *pdev,
> -				  struct cxl_hdm_info *snapshot, u16 *command)
> +				  struct cxl_hdm_info *snapshot,
> +				  struct cxl_pci_cache *cache,
> +				  bool reset_attempted, int rc, u16 *command)
>  {
> -	return 0;
> +	return rc;
>  }
>  
>  static inline int
> -- 
> 2.43.0
> 
