Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797353585;
	b=kx69mIpOpcLBiqvTPhtxQH8fQk2fOtSqdKRrUgsenDIlxEjsZ6GEUR9flYkKpnx2GbRm
	 D051FSZQTYCbAP6qq5Xw7tB6XStFkfNFmaNtsKuYs4sAXuiF9WGgVlLxbnsksuR2geXCc
	 KjaKQYrkLSMRY+pJTt0ItxxXL3Nz144qAj+F4wh/VQnCYS/XsLO6bzlcC0GRCIef3z1Gl
	 ETEB4If7eOn4NdsCMa6wjfECNJb6glxgV5z3aHZ9cMso6uOVsKinxU/U+Yo3k51jdJ9TF
	 dVOGZW1iSPcKugnl89kLkClB3WIIXQYblBIRaKDLHEqPP+u4YYY6NupmOLv0CHRlrkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353585;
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
	bh=UhyzupkOq4dNX77ENoEY9NYsu03IlhBj6fJNPenN6BM=;
	b=GRyKlXz2zQXvKljZnELnQ0Qc1GLm9S3F9+byPrGCK0gqVY2NzbI31ykSVsOZV/JE9+Ii
	 KZYi+N+WXWCd4DUP6bsc6i6WtsAAu3JZqVULciOC82gsgCm92nHHEi+eLMwCiuDN+iR8g
	 RJPd36zDGnE2osLRu0oBT04Ws+wP1Mg7dpPPgCLQg8kvkD6YFVmuYXYv6wRlm5topGPBy
	 77zT47QEoSlT+nwtFBLzR/zO80Gozi33znLVwg7HJklStR54fNhlJ6PpIAwwEJrK3bmHo
	 JqQ4CQXghVjVYBAp9DOJgoBMDid0YxpTMwaCJ+pevSO2RjdD4qnyTGgHDWMaomLSkjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="Q/qPMBjE";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.44
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013044.outbound.protection.outlook.com [52.101.72.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF59606A31D;
	Tue, 15 Dec 2026 16:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CF59606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Q/qPMBjE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DxuT0/Hz3OJHsSyDHgbvEhXZF1oABRG4OSenHosGGvJt1E61eR4CN2xYaHOqlm1qnSVdQs9tJfeYj45UybXtxTJbLVSzELZA5bHvhStIcGCEAlVdj2vHFoFSA4HyoBJMXbo2xPKk0AtLRT3bsZRKZVeX9oC6Utdf8imnvXc4lpP3Vg3UjiSLLfI0zORhY0OgXnO6/yEPQz/YEC+BjnqcSZCjMjHOxV91lPcpUk9IHS/S1hStVcLYtcM5oQByKPdG+JkNYybo8Cy80DurHqKA6UyaIhIe6pHTcyDZNYE86yUvDw1xuueEtHUHM1rsnaNNpB6NkXR52/jCO7ajjN/QBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UhyzupkOq4dNX77ENoEY9NYsu03IlhBj6fJNPenN6BM=;
 b=aa05LoRgIwcxghSjBUwoDVUnYZz2BMgoU/ZeAGbTquXM8BJo9VMLnMvsEAEyU3heOx6taXWy9EYnBEKDBcQw2RAtqkmCPPulwhuyxRqNWOCKKJQnH/zmidyuu/ov16erh9Bb1IRlZUgOpURuJANML//XdhGXC2+3LExkvSfEwvkjhyGCYG3y8APRVPFKiEuqdS4QIel7v8yarlW+3HjEThiPRygN3hlNksfNs9Vvt4J4XSpfQMXCUz7ZwByal2pXeiut4Wp68FsJrWjrO3017wlKZvfR0KyERPVjlQ70ZYUuTl/ic42Zr1YIcOG24UzFCv9DAJIE3KvnZmOLA2GuVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UhyzupkOq4dNX77ENoEY9NYsu03IlhBj6fJNPenN6BM=;
 b=Q/qPMBjE0f/nWatXLHQx4gL+buKpRda+5sqkyamOCa/5/a6nMKniPvW3deaFHGLc6fOhXOxPevVkBZB9lgpcKCJXhD6J19hMAJmyH9M1nxL8rRgPvoyIjDBbEgplPeM/fLa4zxIl+2bPD3kV52pB9tj31CtK4k8GddKud8yj1DRQWLf0kTNkclMPIVIY7nC4klWvcBWvLPv/iZuUyYNoWmKNRH0ycB49UKbUWlsiJ6IyZ/zQEunAz4adK//7vdl9KUgXlR6ISniaf980DE7M7m/l00oP1ObX0wjNVzRyrYzH6v1UGVdPG6akbmdj1urjFnxhjTCvsBMWsY0k6bQvBA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI1PR04MB7022.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 16:53:00 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 16:53:00 +0000
Date: Tue, 15 Dec 2026 11:52:53 -0500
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
Subject: Re: [PATCH v1 08/44] dmaengine: sdxi: add core RKey table management
Message-ID: <ayFwZTLTjGNcMrlA@lizhi-Precision-Tower-5810>
References: <20261119202321.1734355-1-wei.huang2@amd.com>
 <20261119202321.1734355-9-wei.huang2@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119202321.1734355-9-wei.huang2@amd.com>
X-ClientProxiedBy: CPBP307CA0001.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::11) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI1PR04MB7022:EE_
X-MS-PublicTrafficType: Email
client-request-id: ec934d82-8019-487a-b44e-bd0acc19ea57
request-id: 2c7e9218-18ca-4cea-4ab9-08df5acbe083
X-MS-Office365-Filtering-Correlation-Id: 2c7e9218-18ca-4cea-4ab9-08df5acbe083
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|19092799006|7416014|1800799024|56012099006|11063799006|4143699003|261009223027099003|22082099003|18002099003|261022105027099003|261022075727099003|261102130727099003|261102123227099003|261021121427099003|261026121527099003|261021123027099003|261026140227099003|10067099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	7ICrrgJzpZIPe9gXwFlh7GYD1FERiagNZTj6IqngoElk6eWWpit+/M2Sj0X7/+IlHkcuLiUIPvXq8Wm/dg27HVSb0RB0npyWMtuqx2gHF2y51J+2aDwm2lni/Hc61VyoVX8x1SjcgUe4NVq0jHdQDuelerk7c32BLOmY2YZzxwXheDIn24tI63osEhzVYogd+pkzpDU2pfA79qjnaLA4YK1SMH6OQ4nu27ttuCMAK80YspytZhlpL0HZJydpOdAo5VRaKAJAt7CyAhHCr5l4YiXxK7WFGwKbhgFD7b2oUspdB6H8er94SrZSynY6DlnBAAnaYUiRVlX9xstT8yXCPewqki1G5dJOaqD7bkB6poWlVaOJC6tJ9T6KVwrHeSvsqrZMubdfcKYpJ7Vbq51AUcMlq7ybe8slmLuKUaHqqHLcz0uyHapg/2K5o/eF5Xy75t2IZkWeeFAh7EHWUnNpr6qzm51LLqk8umeuAvq1JSI7BRJMje+S+kL7RfYjWb8EooGJ/Ar5TDUXYsLIrgLX4IpsnlA9EHgD1Gq2CGla2LJgOIH494zvhvDDyEzcNivkyfie5yrg+pokGMaN4zD+aei4xbEZAy3pGKv1Kvu6mslrha5JGsTagKvVbFgp/A+twc1KibjNMi1G+JKnOd95o243KaL6tNTQpHOr3AZY5xM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(19092799006)(7416014)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261022075727099003)(261102130727099003)(261102123227099003)(261021121427099003)(261026121527099003)(261021123027099003)(261026140227099003)(10067099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?48zeurlF2wykh/SwYBcFsoOiPK6cFxp1gFB7ZoLeXdRGP2HKw/3xdx8PGhGM?=
 =?us-ascii?Q?gisWQy+JnijweMTrhT9JYUOqET4a2BX8Upl8XY4xkrnyfEZ3Tz+lKBoZa9YU?=
 =?us-ascii?Q?2xFCHUW8OcsgHe/4VlxV1uLAYEhzaOImhIARhKVJmMiZRPMuuHwfbSokjgS9?=
 =?us-ascii?Q?9rUF7ZfXfQNEr1jMQRvqaPVxnztQ5uMc3w5kLl96+DgaQTLHrat7Q/MYKRC+?=
 =?us-ascii?Q?7vp2iC+Ey3Z+xTMuXW/oh+6dLtAqVqiB2/uEOoW5a0Q3haQMV3zPXbMUxSCP?=
 =?us-ascii?Q?AWgVF9fcEKLGqQ2AaAoquytz3dMbbuKGx/Z8+/gcbKoCs79nTawz871XDN9j?=
 =?us-ascii?Q?2TqH3XgG4RU0CXlg7pQwV0kImGgehH9nnroy9l21aWnrKmRvspoUG9CxK+3X?=
 =?us-ascii?Q?A9wuDjZ5JuRIZRtwDEvAbSrsiISF6qkB9eebApO49ssg9u9LMmkdbFWpvn2x?=
 =?us-ascii?Q?4jf6lheoSIDKfBnorSBLkznDlm843ms3P8EIi/BClLahuYq4BlooGxtbar4m?=
 =?us-ascii?Q?/80hBKy8jYPOpnUrfPvfnxV5HGUh9TsUeWRcIu4hUT/Kxl0SMt9GmHpeJJeT?=
 =?us-ascii?Q?0+tJLpQN3XUyDFL/84KXe9nH9LcRPf1PWZ9vcemCVmzYu7ykjGbOYn9oXsM8?=
 =?us-ascii?Q?P5rxFWBkEce1jQJzlXF2Qsx3vwUTVEh3AOpzWsK4XMfyni22rtUXTN4MWuW+?=
 =?us-ascii?Q?N2gufq3xTXxCAfEGBa8dGRmrfm9iomkxoUJ3mJJRW5tSd6i9PeqG+rt9I2qJ?=
 =?us-ascii?Q?EJ1ElN6Cvpc0SpFnEXmCRNaEAKduMhl2u0LzvuzAjCGG+Fu0cgmftbI7qY7m?=
 =?us-ascii?Q?plAiU1IKWFCYHZlT/XpPezwGeiKe2/0oogCnc0gLLwIMHIEAA+7fycamWgwv?=
 =?us-ascii?Q?bfFrxd5lUsz4QOBEe8+KlXsgvU6vhBANF6Pli3gzl/e8cAn/7A4/djDZowjG?=
 =?us-ascii?Q?wlgnXGEVMsHtLfzmlMJSrNbPxext3EarjtGpx5H0Fb/FHPhJojZC5GNBYaWd?=
 =?us-ascii?Q?Ibs2Al9utIbvtD7c6pMqnKzC4K3TNVBqctDjoopxY3jWL7fcUMv1f+ZMEkzb?=
 =?us-ascii?Q?McvNapUTdzIuKqGejuU5cCxbTGU235AntXRKgcyuiKkAcESai6yi433TZao+?=
 =?us-ascii?Q?L2Xj2Q8f9nATtfLMHhNw7vAEkz0vLqNDP/m5z4ZgWN7tgWRU9l1nX3Y4wqtG?=
 =?us-ascii?Q?CGOjHP+0mpS5jg5dTEuo3hddwtR4U0Oq/LN7LaBzHeTHsggTXW4u8CAjh8/s?=
 =?us-ascii?Q?wXHEAXWrjWN1I0w/69qhHx3ljVzjmCD5+B2RfFTcb3O5M8n/K4rAa2pTUEwG?=
 =?us-ascii?Q?E+Bl0BRZKQ1e90/lmtUNZwEmF+LOn2THGO1y5vQJS7N9CfwxTHO1BUfZrokx?=
 =?us-ascii?Q?izvNU4ppLIiAp22tI3nKsYtljzf/Jx8i1nH1/gZM23Lp9KoQZQY7x6hbCjwt?=
 =?us-ascii?Q?I5VRmEjW8koQo5tXy+0vexRYYICNkadqfUc+Q84svJLrZEA0FG32XUymV+n6?=
 =?us-ascii?Q?V0mOaQgBjE+UYuSGPHbWVW8PvtUDBlC0cNOTCNByWmSV3bglIivOyyjuLGjX?=
 =?us-ascii?Q?RhbWyZhgPUF6zO23Ks+Sv55Lj09iOE5yBWYdxtkVtGJ9KTbhfopSg0imIbH4?=
 =?us-ascii?Q?Q8xSnEoaNdWTQi9aGLhnKxE6F1Wc8FT2MgwdowOqOmW4EQuJKqxU/PRRWVUW?=
 =?us-ascii?Q?SqxynX6my2FRHC1W57Eph/SP+smYZHyWT/xiLeRzdS6gwvida+gau+1CxWyR?=
 =?us-ascii?Q?KuzgVXvxa36Y709rEW2fKeCCl0z4jjTGe8LLJtSVfZGMhsZbIp+U?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c7e9218-18ca-4cea-4ab9-08df5acbe083
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:53:00.2489
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kSYHnYPbwJNKbOArikkYpwY9bvIvOU5cImgnFv6K701fuIGQiQYQnsPePvXhxFYBP4F5jR+3uDyQJFoaLb3D9zxDGrVUSGCrSUilkfEb/kdQ81blZUs0oe/G5b3sYJV6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB7022

On Thu, Nov 19, 2026 at 02:22:44PM -0600, Wei Huang wrote:
> Allocate the minimum supported function RKey table when the
> capability is present, program MMIO_RKEY, and disable the table during
> teardown. Keep userspace key operations for a later UAPI patch.
>
> Signed-off-by: Wei Huang <wei.huang2@amd.com>
> ---
>  drivers/dma/sdxi/Makefile |  1 +
>  drivers/dma/sdxi/device.c | 11 ++++--
>  drivers/dma/sdxi/keys.c   | 70 +++++++++++++++++++++++++++++++++++++++
>  drivers/dma/sdxi/keys.h   | 18 ++++++++++
>  drivers/dma/sdxi/sdxi.h   |  8 +++++
>  5 files changed, 106 insertions(+), 2 deletions(-)
>  create mode 100644 drivers/dma/sdxi/keys.c
>  create mode 100644 drivers/dma/sdxi/keys.h
>
> diff --git a/drivers/dma/sdxi/Makefile b/drivers/dma/sdxi/Makefile
> index bddd1278096c..96d013dcbefd 100644
> --- a/drivers/dma/sdxi/Makefile
> +++ b/drivers/dma/sdxi/Makefile
> @@ -7,6 +7,7 @@ sdxi-core-y := \
>  	descriptor.o  \
>  	device.o      \
>  	dma.o         \
> +	keys.o        \
>  	ring.o
>
>  obj-$(CONFIG_SDXI_PCI) += sdxi-pci.o
> diff --git a/drivers/dma/sdxi/device.c b/drivers/dma/sdxi/device.c
> index 9b6a89e469ad..0e7d3711ba88 100644
> --- a/drivers/dma/sdxi/device.c
> +++ b/drivers/dma/sdxi/device.c
> @@ -25,6 +25,7 @@
>  #include "context.h"
>  #include "dma.h"
>  #include "hw.h"
> +#include "keys.h"
>  #include "mmio.h"
>  #include "sdxi.h"
>
> @@ -387,6 +388,10 @@ static int sdxi_fn_activate(struct sdxi_dev *sdxi)
>  			   FIELD_GET(SDXI_MMIO_CAP1_OPB_000_CAP, cap1));
>  	sdxi_write64(sdxi, SDXI_MMIO_CTL2, ctl2);
>
> +	err = sdxi_keys_init(sdxi, cap1);
> +	if (err)
> +		return err;
> +
>  	/* SDXI 1.0 4.1.8.2 Context Level 2 Table Setup */
>  	sdxi->L2_table = dmam_alloc_coherent(sdxi->dev,
>  					     sizeof(*sdxi->L2_table),
> @@ -458,6 +463,7 @@ int sdxi_register(struct device *dev, const struct sdxi_bus_ops *ops)
>  	xa_init_flags(&sdxi->client_cxts, XA_FLAGS_ALLOC1);
>  	mutex_init(&sdxi->cxt_lock);
>  	mutex_init(&sdxi->admin_lock);
> +	mutex_init(&sdxi->rkey_lock);

not sure if sdxi_register() call from probe(), devm_mutex_init() or
mutex_destroy(), which only use when enable debug. but anyway, need paired.

Frank
>  	dev_set_drvdata(dev, sdxi);
>
>  	err = sdxi->bus_ops->init(sdxi);
> @@ -476,9 +482,10 @@ void sdxi_unregister(struct device *dev)
>  {
>  	struct sdxi_dev *sdxi = dev_get_drvdata(dev);
>
> -	/* Stop/reset is best effort if the hardware cannot be quiesced. */
> -	sdxi_dev_stop(sdxi);
> +	if (sdxi_dev_stop(sdxi))
> +		sdxi_dev_force_quiesce(sdxi);
>  	sdxi_client_cxts_exit(sdxi);
> +	sdxi_keys_exit(sdxi);
>  	ida_destroy(&sdxi->vectors);
>  }
>  EXPORT_SYMBOL_NS_GPL(sdxi_unregister, "SDXI");
> diff --git a/drivers/dma/sdxi/keys.c b/drivers/dma/sdxi/keys.c
> new file mode 100644
> index 000000000000..2e25a9b806e6
> --- /dev/null
> +++ b/drivers/dma/sdxi/keys.c
> @@ -0,0 +1,70 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * SDXI key table management.
> + *
> + * Copyright Advanced Micro Devices, Inc.
> + */
> +
> +#include <linux/bitfield.h>
> +#include <linux/device/devres.h>
> +#include <linux/dma-mapping.h>
> +#include <linux/log2.h>
> +#include <linux/sizes.h>
> +#include <linux/string.h>
> +
> +#include "hw.h"
> +#include "keys.h"
> +#include "mmio.h"
> +#include "sdxi.h"
> +
> +static void sdxi_keys_release(void *data)
> +{
> +	sdxi_keys_exit(data);
> +}
> +
> +int sdxi_keys_init(struct sdxi_dev *sdxi, u64 cap1)
> +{
> +	size_t table_size;
> +	u64 reg;
> +	int ret;
> +
> +	sdxi->rkey_cap = FIELD_GET(SDXI_MMIO_CAP1_RKEY_CAP, cap1);
> +	if (!sdxi->rkey_cap)
> +		return 0;
> +
> +	sdxi->rkey_order = 0;
> +	table_size = SZ_4K << sdxi->rkey_order;
> +	sdxi->rkey_entries = table_size / sizeof(*sdxi->rkey_table);
> +
> +	sdxi->rkey_table = dmam_alloc_coherent(sdxi->dev, table_size,
> +					       &sdxi->rkey_table_dma,
> +					       GFP_KERNEL);
> +	if (!sdxi->rkey_table)
> +		return -ENOMEM;
> +	memset(sdxi->rkey_table, 0, table_size);
> +
> +	reg = FIELD_PREP(SDXI_MMIO_RKEY_PTR,
> +			 sdxi->rkey_table_dma >> ilog2(SZ_4K)) |
> +	      FIELD_PREP(SDXI_MMIO_RKEY_SZ, sdxi->rkey_order) |
> +	      SDXI_MMIO_RKEY_EN;
> +	sdxi_write64(sdxi, SDXI_MMIO_RKEY, reg);
> +
> +	ret = devm_add_action_or_reset(sdxi->dev, sdxi_keys_release, sdxi);
> +	if (ret)
> +		return ret;
> +
> +	return 0;
> +}
> +
> +void sdxi_keys_exit(struct sdxi_dev *sdxi)
> +{
> +	if (!sdxi->rkey_cap)
> +		return;
> +
> +	sdxi_write64(sdxi, SDXI_MMIO_RKEY, 0);
> +	sdxi->rkey_table = NULL;
> +	sdxi->rkey_table_dma = 0;
> +	sdxi->rkey_entries = 0;
> +	sdxi->rkey_order = 0;
> +	sdxi->rkey_cap = false;
> +}
> diff --git a/drivers/dma/sdxi/keys.h b/drivers/dma/sdxi/keys.h
> new file mode 100644
> index 000000000000..c479da651526
> --- /dev/null
> +++ b/drivers/dma/sdxi/keys.h
> @@ -0,0 +1,18 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * SDXI key table management.
> + *
> + * Copyright Advanced Micro Devices, Inc.
> + */
> +
> +#ifndef DMA_SDXI_KEYS_H
> +#define DMA_SDXI_KEYS_H
> +
> +#include <linux/types.h>
> +
> +struct sdxi_dev;
> +
> +int sdxi_keys_init(struct sdxi_dev *sdxi, u64 cap1);
> +void sdxi_keys_exit(struct sdxi_dev *sdxi);
> +
> +#endif /* DMA_SDXI_KEYS_H */
> diff --git a/drivers/dma/sdxi/sdxi.h b/drivers/dma/sdxi/sdxi.h
> index 7b3cad785442..48e4631c621c 100644
> --- a/drivers/dma/sdxi/sdxi.h
> +++ b/drivers/dma/sdxi/sdxi.h
> @@ -90,6 +90,14 @@ struct sdxi_dev {
>  	u16 L1_users[SDXI_L2_TABLE_ENTRIES];
>  	struct mutex cxt_lock;		/* context table serialization */
>
> +	/* RKey table */
> +	struct mutex rkey_lock;
> +	struct sdxi_rkey_ent *rkey_table;
> +	dma_addr_t rkey_table_dma;
> +	u32 rkey_entries;
> +	u8 rkey_order;
> +	bool rkey_cap;
> +
>  	struct dma_pool *cxt_ctl_pool;
>
>  	unsigned int nr_vectors;
> --
> 2.56.1
>
