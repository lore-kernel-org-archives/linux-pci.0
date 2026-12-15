Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797351975;
	b=XD4BkHNz+zsmQTJcP2D4BxeVsVxPXjy2ByDQ3LY/3E3R6Ih8JGi8FJI5jM1Z84DJfqEs
	 w0YDRT82z3lPIr1EURwGKHzp51iecp0t3d+MdXpW7DlhoIV+xkQhQS7Tz1ekaA+e/vz25
	 eQlctBDcwtYGwZ8xSJDjVWY32JuHm/f6VOucPolL+LGRcraKtBTZG7OZVRLM8d0DjE/Wg
	 OuVUIk/La+VaIb3xl7Z4n4ofc/rrI7L2tbNzp3xISJxdT+8j8rBqcfgBNhFukR3JJsnSc
	 G8UWKggrV4G45ECIKY4VNaMiDT0FqyeEXKHvK/6fiAv7bYPpVBqK4rBV3JIiqRLTyvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351975;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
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
	bh=Y17aRB6FSV5fN/EeezOK7XS/6UQiwzyVUO4+j4skGcA=;
	b=l4niZzBsAQPAcOQUldPyILQ45CRSDhezcjQ0R4+16jss00oQfLm/Stc9Q+gF4uiJFht/
	 8LIAZD8EH+SGLsfdlVsYX7gQ6OFOARjMzCFGEx3ArJii2b+TKroGoeS96+Z8JzuzW+5Ws
	 4rJ1vo5aiCGz72wHkv+oQTCLVqrCrXUXejZvtvC9NrY1LrHk9MCOIiNya4tvDMB8ySPYF
	 7qF0Zkl7b59JeLwrLO3ftfDWHi5xAvkBH06Nb1e5eMK6u5iPgBOI9p6zbjonP2cGcPC5x
	 nqkBpgB4D8Ck5qHVYVJqujs98qCku4E8uc0eNr7bf67E4h+yl2ZaHd0nPfUqlmp9Zmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=OHtkBS49;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.54
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010054.outbound.protection.outlook.com [52.101.84.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA076606A31F;
	Tue, 15 Dec 2026 16:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA076606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=OHtkBS49
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wp4E/kfpO/3zinPMYBeWTPvvJ4aVLbu+vXDDG6m6Dk23m0xYtxL/vhGhCnop5A5GX0eK3ODrON4gwZ7gCx+6VgAopchak+DvaI7+6jHmmc5z2z598NpWwsNHn7Xp+tOmcBRePvRqvwTRygdUyiFrPB94+EUycqPj6zoXOKgKgHifrUBLbfTraE+/bNn6HcvytkuvhAfl4oKROfrlHPNSJW7wpY+ZOyEfLwcTZ0xvPGLwrju1Xq8Fbv/u4E0I79nx/VHuyZ8+4v2GDqf0oWHwEyNq20h4AAcY5hZyfY7xTADLjFDyU2V85r8FLww0/VYCie3x7ArVksLVk0CiNcmTBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y17aRB6FSV5fN/EeezOK7XS/6UQiwzyVUO4+j4skGcA=;
 b=LnBzg5hKb8RDGFXrjs8YYqdi7vSkXr+MKc3wga1p9rqFeOFTh05NwgleNwOiHCpGOt/6dJVK4kXJ2Bds4nnJeXJvrYZu63DkxHMGbwUYA0veb7kEqkO3YuT16AQFucaZ6vdUhRm4tkNHyNsCwG92WCmbB30YEsURgt6e71dekUTK8vvqotBtVW7YfDotd2Tdoou7pwS22TI6L2jYdwdqXgK0iOcfznkCMg5EGmJRWHLnziXjp+UytxZYXFb2Txd4CH5jOdOp/RAnOjNPWRsB2TwO9YuIpkfAXCvI10hNN3HK9kOV0hngebznqa2ZG6kkMWqha+UYPzaDOsEheVUnow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y17aRB6FSV5fN/EeezOK7XS/6UQiwzyVUO4+j4skGcA=;
 b=OHtkBS49ibjNBLKtO5ws+OHDQ0nya1lXriAakBWGEEYTZHYaKQpP9ybFah5y22JPdW/obV7F48a0cPxbqq8CtXir6IXk0ccSXKI4DXBdKZDjwo+/g0D2TewLp1Q9JZNPa3ZWSMtSIWPboQS+KPd5ZFSfVK6ilVbi4+5MSoFL1oO1WRTIny9YSqiyNc4M/G1VRrTlwxya4oXgWnoOBEXsIYSsbFNQdWbbMplIsPpsJQG/hOfWDIgwWT5oMJ9buEnmFus8rARNZW7dF4lZ+XtkJpSMkZQWk7BfxUZgs5df9Hqz9BSPMzfaryroPo7RDFGXSukmVbGWrlWBDxGLuFaqmg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM8PR04MB7457.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 16:26:12 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 16:26:11 +0000
Date: Tue, 15 Dec 2026 11:26:00 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Wei Huang <wei.huang2@amd.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org,
	shuah@kernel.org, nathan.lynch@amd.com, mario.limonciello@amd.com,
	Stephen.Bates@amd.com, tycho@kernel.org,
	suravee.suthikulpanit@amd.com, rientjes@google.com,
	John.Kariuki@amd.com, jic23@kernel.org, weixugc@google.com,
	bhelgaas@google.com, Shyam.Iyer@dell.com,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-pci@vger.kernel.org
Subject: Re: [PATCH v1 00/44] dmaengine: sdxi: add userspace control and
 management support
Message-ID: <ayFqGOqR_CsUc9dW@lizhi-Precision-Tower-5810>
References: <20261119202321.1734355-1-wei.huang2@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119202321.1734355-1-wei.huang2@amd.com>
X-ClientProxiedBy: SJ0PR13CA0148.namprd13.prod.outlook.com
 (2603:10b6:a03:2c6::33) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM8PR04MB7457:EE_
X-MS-PublicTrafficType: Email
client-request-id: a9c4dee5-2c4f-4ecf-8bc8-d66292e91170
request-id: 8b2646de-d34e-438e-b1af-08df5ac82187
X-MS-Office365-Filtering-Correlation-Id: 8b2646de-d34e-438e-b1af-08df5ac82187
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|7416014|376014|1800799024|23010399003|366016|11063799006|56012099006|261009223027099003|6133799003|3023799007|22082099003|18002099003|261028144727099003|261021121427099003|261102124527099003|261102123227099003|261021123027099003|261022113327099003|261022075727099003|261026140227099003|261026121527099003|10067099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	XhjhmtuNSikfehODvKIAk9PsRUsCHhw33Cy4KxjtEL1tRKnyDi1qM9zYynYaEbXOJA0oEsj7v1YAh3VxU1ZftfAp3j+zR7380bHT2T7p5KaJ/S8+FkQUZplyuE3ugJz5Cmov0rKYRU28aIOjJkQuA9J4n8dkWJ2G3o6Ybb1Va4wk1kpb1zTsHC4lFrlxy4IViVmO9w7v432NIIlwRToDSpytl+cTUzEemTHFXLxgZ1vqkoveUFO8PRutb/9y8IS4gFj6F2dk0WUP9bImZ2vYQLDP17y1/iFq0JoJK7wIkR9VGSJy14LawoRJJHR1qJ/aV6Buhg1kXTxXNZuzO2VeVRgXkMy5uot437fYpg5NVaIxMusOAPIDfGmFIeMHpt/oB5AmCYe46fDDsrXM9pMomonAv6RbvOl2x4I+CP/6HvFIKJ8nEnfERYTRFewGc29luLzZcjDNpUf1ZUKX1EDFBQ9nXZLYFLHn8Z6s8tSO1GjDMbHzCk9uLx9OoNtbsdDPSbYCjDhAXQ5zR/CXK6Lj50nJXacTuoQ5Kk5KTCD0FT9vVkL+BllTke0ES+Q9GZpyuaAvA4tgAmVM+Foll4U1GPTrL7Hwj1G/Vvz6qHAJMu2VZb7VCD9ha7keG2AjXmZb
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(22082099003)(18002099003)(261028144727099003)(261021121427099003)(261102124527099003)(261102123227099003)(261021123027099003)(261022113327099003)(261022075727099003)(261026140227099003)(261026121527099003)(10067099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Qnws+ysEavOe0xKGrWlKoY/DGZskvOu15yoV5sbR8CrZHGc5DS/F9Bg/9hV3?=
 =?us-ascii?Q?L0hSAPa1HX0jCT5iyIlbvXKKK80/HAsISJUJ0xuD09wykiz3murDtPWqKZS4?=
 =?us-ascii?Q?NOoiNaEuiBXLft9kI7ZMGvKSque2X3xmZnmTyPIZqb9TpkPBwHBHNjm5WAv9?=
 =?us-ascii?Q?YVeK56o14Q11Rk1sHG9bH7PnTz5SRUeOpjXHT6Kl9EPZxMuSfCh/MMmE7+Z+?=
 =?us-ascii?Q?xsU/qu0lmrXPHry4gPguUC7969cnrHYIXvcoBqGHaJfxRfU3K8mNmuRHSfk7?=
 =?us-ascii?Q?lZTuHNFvY/rZmaePViVAti5Bjm5qwQS6Xt3Ihl51EJ6zH3uz45ORCg95yqqr?=
 =?us-ascii?Q?t4DQtK8l+E7xF5830sB6bYZPb2BIIEBxujsFWEi7P7h1hEPFsmcQaUd1pjvQ?=
 =?us-ascii?Q?N6jH76dvRpgKg/g4+KQHhHJBhgf6hbV7WWTP7x9OC0Bvw1A7F4uV/1AF4Bbn?=
 =?us-ascii?Q?CNmwaAD1wGaPTuP0jwQHWVibqTG0MESG65iP8+ngOBnXA+1Eurw9yMRuTzhc?=
 =?us-ascii?Q?pXXDlfJG+GeHeOQZwy0aJByntz+CVWLQFrVem8ziJQnCZ6D1qK3JNdPlDQm1?=
 =?us-ascii?Q?fYpBOSDwyIxBYZZZuL8r5glMoLO1NPboqwPXJll76f11YkYfj1NvpKyFMYlX?=
 =?us-ascii?Q?MU6PRn6CNgzrHvNg6M5+CGts8vuKldm9+Cr/sybcNubT5Ix5U6dAVJYZalJu?=
 =?us-ascii?Q?Ro+OLLiHHuQpLvw3h9XiO1S+hJyt4sxZQH31TJ/k1yMHjAfvkhi2ItaS0Af6?=
 =?us-ascii?Q?ao1DtKJcegBbZozMpNaFtP1yVFUGaaS4S2b5W85Lw77IkICBmI1O/lBY38Aa?=
 =?us-ascii?Q?cqx4NFqJDy/57xKmz51+VjbDXHMDE0S+APia0vi/XIGh0dGiOT5OvPzvUFtj?=
 =?us-ascii?Q?I+9f3t5XNFvOQmviNlepBLPRT63uarSJTJaKP9Y2Ug5IjqTlItOpo9MsszGE?=
 =?us-ascii?Q?s3pW9Om7irEiHZVLRtzyNY/1JjPEWoMySIs/FoD9xuV76VY/6WDXCr8OTVGD?=
 =?us-ascii?Q?V5HgVRqpZfemyxxoL5dd/wvW/WCccokFHbtOtsYrUUTcoaAsjWDNOPjEPTQk?=
 =?us-ascii?Q?1/THrh8SjqG95iJnEttHtLJ3HN9lqy0wI2qRoMSrJWhqCdadxUJktkQOgh+w?=
 =?us-ascii?Q?oNd1WQRqaR+DiNZbIhcvTko0zmmRu2NxO7E0SQN3K1jqHRtmnqxlx3cgyyIA?=
 =?us-ascii?Q?02B0pcPJam4yJcDknHf4TekQ3xpgQ87kXYmmy9yUjqeUSpAjaIY+Sba5FJ/W?=
 =?us-ascii?Q?FS/52CtWJ6IOwSg4r8JuXih1ooBHlISzwASc0J3+a1NOU2YoBdklZfwWeMAl?=
 =?us-ascii?Q?KQi0So4HgTHjgTxR3i4Q20ekQh+HpfsK5JfLOUse0vYB5zBtP0JoIQgP+UVD?=
 =?us-ascii?Q?KcwCICQUkU3GjGHInb6IeaftpZwilBHCnmiFy102+0E5loZgFq6IKiycJTmK?=
 =?us-ascii?Q?uCdzd6knBci03zftnyX5ZbW7/S3lUB/r/ccaH4P6YFyiThebB09LfdETXX3+?=
 =?us-ascii?Q?xjwWNWq1I8HLM/u9uMVChUc80e9bbmokvJwE6Dkghp/aFK74SOUAPNq8XwaF?=
 =?us-ascii?Q?qD1qeZn8FXof5MTirIUV2MJw6ga62yhSs6DX3Fgn/Ix0bCgi38aZDZIubUzJ?=
 =?us-ascii?Q?sBvlp7D5oFf066mYtN+/2DHekIYiePvOsNlBPboTfM46guVcmJV5bBvgridE?=
 =?us-ascii?Q?kogDRkkDE3eMM3tyqorJ0zxQJPAKVgH6L63gzZz6qSpS6iqTHfd0HpEFlQg1?=
 =?us-ascii?Q?FKotOTx40CKniVwFQVacfmPC2qGhQ6L4VJxz9zEUiJIiGlg/PzYd?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b2646de-d34e-438e-b1af-08df5ac82187
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:26:11.4943
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XkNnTe4iPJpWr6KoE8feWYuzGiDN6xJxZYnzMmnsKTWJ13r0REDxOPIN2wUS6nGZ6q6NpetGuL4Q01uPQS6nrMLUnNnapguvEEKMTfqsk3C5V/t1J4Yfk+L1MlnTRVEB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7457

On Thu, Nov 19, 2026 at 02:22:36PM -0600, Wei Huang wrote:
> This series extends the existing SDXI phase 1 "base" driver with versioned
> userspace-facing interfaces for the native SDXI software stack: device
> discovery and management, process-owned execution contexts, and a
> constrained vendor-extension framework.
>
> This series applies on top of Nathan Lynch's phase 1 "base" v4 patchset,
> ending at commit b8b01d7ab1e5 ("dmaengine: sdxi: Add DMA engine provider").
> This series is available at:
>
>     https://github.com/AMDESE/linux-sdxi/tree/sdxi-phase2-upstream-v1
>
> At a high level, this new series adds:
>
>   - A versioned ioctl UAPI and character-device interface for discovery
>     and management.
>   - Userspace contexts with process-bound context fds, SVA-backed rings,
>     per-context doorbell mappings, and eventfd interrupt delivery.
>   - A typed vendor-extension path that accepts structured requests rather
>     than raw descriptors, plus an AMD QoS implementation.
>   - Test coverage (KUnit + kselftests) and MAINTAINERS updates.
>
> Patch map:
>
>   - Patches 1-9: hardware and admin groundwork (feature gating, hardware
>     layouts, admin operations, context hierarchy, RKey setup, error logs).

This is huge patch set. can you split to some patches sets, each set below
10 patches.

Let me review 1-9 firstly.

Frank

>   - Patches 10-13: userspace-context foundations (resource separation,
>     process/SVA and context lifetimes, eventfd delivery, and fatal-error
>     cleanup).
>   - Patches 14-27: versioned ioctl UAPI + character device (discovery and
>     management, context-fd operations, vendor plumbing, tracing,
>     suspend/resume).
>   - Patches 28-34: AMD QoS vendor feature (capabilities, configuration,
>     assignment, telemetry), with KUnit coverage.
>   - Patches 35-44: kselftests (context creation, dataplane basics, error
>     paths, ioctls), plus MAINTAINERS updates.
>
> The interface is structured to separate management from the dataplane. A
> device fd represents one SDXI function and is used for discovery and
> function-wide management. SDXI_CREATE_CXT binds the caller's mm through
> IOMMU SVA, programs userspace-owned ring state, and returns a process-bound
> context fd for context-scoped control and mapping only that context's
> doorbell. Userspace submits native descriptors through the SVA-backed ring
> and mapped doorbell; context interrupts are delivered through a bound
> eventfd. The kernel owns and validates context and key tables and issues
> administrative operations for lifecycle and management requests.
>
> Function-wide mutation and RKey management require CAP_SYS_ADMIN. Context
> ioctls and doorbell mappings are restricted to the creating thread group
> and mm. AKeys written by non-admin callers are limited to the local
> function and bound PASID. Vendor handlers authorize typed requests. AMD
> QoS composes descriptors on the kernel-owned admin context and is PF-only
> and CAP_SYS_ADMIN-gated.
>
> Companion userspace projects are available at:
>
>   - libsdxi: userspace library
>     https://github.com/AMDESE/libsdxi/tree/sdxi-phase2-upstream-v1
>
>   - sdxi-cli: command-line tool
>     https://github.com/AMDESE/sdxi-cli/tree/sdxi-phase2-upstream-v1
>
> libsdxi wraps the UAPI and provides device discovery, context lifecycle,
> key management, event handling, and vendor helpers. Sample programs
> provide quick tests:
>
>   $ ./samples/memcopy --dev /dev/sdxi0
>   $ ./samples/cxt_intr --dev sdxi1
>
> sdxi-cli is an SDXI management tool built on libsdxi. Representative
> device inspection commands are:
>
>   $ sdxi devices
>   $ sdxi show sdxi0 --verbose
>   $ sdxi attrs sdxi0
>
> SDXI supports vendor-specific extensions. This patchset adds AMD QoS
> management through a separate vendor handler (sdxi-amd-qos when built as
> a module). AMD QoS userspace management is provided in sdxi-cli under a
> vendor namespace:
>
>   $ sdxi amd qos cap sdxi0
>   $ sdxi amd qos status sdxi0
>   $ sdxi amd qos assign sdxi0 --pool 1 --cxt 1
>
> This patchset has been tested on both bare metal and virtual machines with
> a passed-through VF, with the SDXI core, PCI driver, and KUnit tests built
> as modules.
>
> SDXI (Smart Data Accelerator Interface) is a SNIA standard for a
> memory-to-memory data mover and acceleration interface, developed by
> industry contributors including Dell, AMD, VMware, etc. The SDXI
> specifications and related material are available at:
>
>   - SDXI v1.0a and v1.1 specifications: https://www.snia.org/sdxi
>
> Thanks,
> -Wei
>
> Wei Huang (44):
>   dmaengine: sdxi: cache hardware version for feature gating
>   dmaengine: sdxi: define key and error MMIO registers
>   dmaengine: sdxi: define SDXI hardware layouts
>   dmaengine: sdxi: encode admin descriptors
>   dmaengine: sdxi: support timeout-aware completion waits
>   dmaengine: sdxi: support the full context table hierarchy
>   dmaengine: sdxi: implement synchronous admin operations
>   dmaengine: sdxi: add core RKey table management
>   dmaengine: sdxi: handle hardware error logs
>   dmaengine: sdxi: separate context and submission resources
>   dmaengine: sdxi: support userspace context lifetimes
>   dmaengine: sdxi: route context interrupts to eventfd
>   dmaengine: sdxi: kill user contexts on fatal errors
>   dmaengine: sdxi: define the ioctl UAPI surface
>   dmaengine: sdxi: add internal ioctl definitions
>   dmaengine: sdxi: register core character devices
>   dmaengine: sdxi: implement fixed-size ioctl dispatch
>   dmaengine: sdxi: implement userspace context file operations
>   dmaengine: sdxi: validate and copy key ioctl payloads
>   dmaengine: sdxi: implement RKey management ioctls
>   dmaengine: sdxi: implement AKey management ioctls
>   dmaengine: sdxi: expose operation-group discovery
>   dmaengine: sdxi: implement typed vendor admin transport
>   dmaengine: sdxi: expose character device attributes
>   dmaengine: sdxi: add PF and VF device naming
>   dmaengine: sdxi: add SDXI trace events
>   dmaengine: sdxi: support suspend and resume
>   dmaengine: sdxi: amd: define QoS request formats
>   dmaengine: sdxi: amd: add QoS validation scaffolding
>   dmaengine: sdxi: amd: build QoS admin descriptors
>   dmaengine: sdxi: amd: prevalidate QoS operations
>   dmaengine: sdxi: amd: execute QoS vendor operations
>   dmaengine: sdxi: amd: register QoS vendor handler
>   dmaengine: sdxi: amd: test QoS validation with KUnit
>   selftests: sdxi: add build scaffold
>   selftests: sdxi: add shared descriptor and context helpers
>   selftests: sdxi: test context creation
>   selftests: sdxi: test NOP descriptor submission
>   selftests: sdxi: test copy submission and ring wrap
>   selftests: sdxi: exercise dataplane error paths
>   selftests: sdxi: test device ioctls
>   selftests: sdxi: test vendor admin ioctls
>   selftests: sdxi: test RKey ioctls
>   MAINTAINERS: cover SDXI UAPI, vendor files, and selftests
>
>  MAINTAINERS                                   |    3 +
>  drivers/dma/sdxi/.kunitconfig                 |    1 +
>  drivers/dma/sdxi/Kconfig                      |   25 +-
>  drivers/dma/sdxi/Makefile                     |   13 +-
>  drivers/dma/sdxi/admin.c                      |  290 ++++
>  drivers/dma/sdxi/admin.h                      |   45 +
>  drivers/dma/sdxi/amd/Makefile                 |    6 +
>  drivers/dma/sdxi/amd/qos.c                    | 1135 ++++++++++++++
>  drivers/dma/sdxi/amd/qos.h                    |   95 ++
>  drivers/dma/sdxi/amd/qos_kunit.c              |  180 +++
>  drivers/dma/sdxi/completion.c                 |   37 +-
>  drivers/dma/sdxi/completion.h                 |    4 +
>  drivers/dma/sdxi/context.c                    |  980 ++++++++++--
>  drivers/dma/sdxi/context.h                    |   74 +-
>  drivers/dma/sdxi/descriptor.c                 |   89 ++
>  drivers/dma/sdxi/descriptor.h                 |   27 +
>  drivers/dma/sdxi/descriptor_kunit.c           |  150 ++
>  drivers/dma/sdxi/device.c                     |  423 +++++-
>  drivers/dma/sdxi/dma.c                        |   22 +-
>  drivers/dma/sdxi/error.c                      |  371 +++++
>  drivers/dma/sdxi/error.h                      |   18 +
>  drivers/dma/sdxi/hw.h                         |   80 +
>  drivers/dma/sdxi/intr.c                       |  320 ++++
>  drivers/dma/sdxi/intr.h                       |   21 +
>  drivers/dma/sdxi/ioctl.c                      | 1331 +++++++++++++++++
>  drivers/dma/sdxi/ioctl.h                      |   78 +
>  drivers/dma/sdxi/keys.c                       |  577 +++++++
>  drivers/dma/sdxi/keys.h                       |   29 +
>  drivers/dma/sdxi/mmio.h                       |   27 +-
>  drivers/dma/sdxi/pci.c                        |   91 +-
>  drivers/dma/sdxi/process.c                    |  200 +++
>  drivers/dma/sdxi/process.h                    |   43 +
>  drivers/dma/sdxi/sdxi.h                       |   96 +-
>  drivers/dma/sdxi/sysfs.c                      |   70 +
>  drivers/dma/sdxi/sysfs.h                      |   13 +
>  drivers/dma/sdxi/trace.c                      |    9 +
>  drivers/dma/sdxi/trace.h                      |  137 ++
>  drivers/dma/sdxi/vendor.c                     |  138 ++
>  drivers/dma/sdxi/vendor.h                     |   42 +
>  drivers/dma/sdxi/version.h                    |   32 +
>  include/uapi/linux/sdxi.h                     |  569 +++++++
>  tools/testing/selftests/Makefile              |    1 +
>  tools/testing/selftests/sdxi/.gitignore       |    7 +
>  tools/testing/selftests/sdxi/Makefile         |   35 +
>  tools/testing/selftests/sdxi/admin_cmd.c      |  104 ++
>  tools/testing/selftests/sdxi/config           |    2 +
>  tools/testing/selftests/sdxi/context.c        |  343 +++++
>  tools/testing/selftests/sdxi/copy.c           |   40 +
>  tools/testing/selftests/sdxi/device.c         |  245 +++
>  tools/testing/selftests/sdxi/error.c          |   24 +
>  tools/testing/selftests/sdxi/lib/context.c    |  195 +++
>  tools/testing/selftests/sdxi/lib/descriptor.h |   55 +
>  .../selftests/sdxi/lib/fixture-context.h      |  126 ++
>  .../selftests/sdxi/lib/fixture-device.h       |   44 +
>  tools/testing/selftests/sdxi/lib/lib.c        |  206 +++
>  tools/testing/selftests/sdxi/lib/lib.h        |   61 +
>  tools/testing/selftests/sdxi/nop.c            |   30 +
>  tools/testing/selftests/sdxi/rkey.c           |  413 +++++
>  58 files changed, 9603 insertions(+), 219 deletions(-)
>  create mode 100644 drivers/dma/sdxi/admin.c
>  create mode 100644 drivers/dma/sdxi/admin.h
>  create mode 100644 drivers/dma/sdxi/amd/Makefile
>  create mode 100644 drivers/dma/sdxi/amd/qos.c
>  create mode 100644 drivers/dma/sdxi/amd/qos.h
>  create mode 100644 drivers/dma/sdxi/amd/qos_kunit.c
>  create mode 100644 drivers/dma/sdxi/error.c
>  create mode 100644 drivers/dma/sdxi/error.h
>  create mode 100644 drivers/dma/sdxi/intr.c
>  create mode 100644 drivers/dma/sdxi/intr.h
>  create mode 100644 drivers/dma/sdxi/ioctl.c
>  create mode 100644 drivers/dma/sdxi/ioctl.h
>  create mode 100644 drivers/dma/sdxi/keys.c
>  create mode 100644 drivers/dma/sdxi/keys.h
>  create mode 100644 drivers/dma/sdxi/process.c
>  create mode 100644 drivers/dma/sdxi/process.h
>  create mode 100644 drivers/dma/sdxi/sysfs.c
>  create mode 100644 drivers/dma/sdxi/sysfs.h
>  create mode 100644 drivers/dma/sdxi/trace.c
>  create mode 100644 drivers/dma/sdxi/trace.h
>  create mode 100644 drivers/dma/sdxi/vendor.c
>  create mode 100644 drivers/dma/sdxi/vendor.h
>  create mode 100644 drivers/dma/sdxi/version.h
>  create mode 100644 include/uapi/linux/sdxi.h
>  create mode 100644 tools/testing/selftests/sdxi/.gitignore
>  create mode 100644 tools/testing/selftests/sdxi/Makefile
>  create mode 100644 tools/testing/selftests/sdxi/admin_cmd.c
>  create mode 100644 tools/testing/selftests/sdxi/config
>  create mode 100644 tools/testing/selftests/sdxi/context.c
>  create mode 100644 tools/testing/selftests/sdxi/copy.c
>  create mode 100644 tools/testing/selftests/sdxi/device.c
>  create mode 100644 tools/testing/selftests/sdxi/error.c
>  create mode 100644 tools/testing/selftests/sdxi/lib/context.c
>  create mode 100644 tools/testing/selftests/sdxi/lib/descriptor.h
>  create mode 100644 tools/testing/selftests/sdxi/lib/fixture-context.h
>  create mode 100644 tools/testing/selftests/sdxi/lib/fixture-device.h
>  create mode 100644 tools/testing/selftests/sdxi/lib/lib.c
>  create mode 100644 tools/testing/selftests/sdxi/lib/lib.h
>  create mode 100644 tools/testing/selftests/sdxi/nop.c
>  create mode 100644 tools/testing/selftests/sdxi/rkey.c
>
> --
> 2.56.1
