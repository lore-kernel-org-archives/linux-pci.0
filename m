Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797352593;
	b=WQIHbNXZobklP74ewM20Nkgg/+7utCKnURGg86HWQZgCy7z9mZC3RGiOfmsLC8la/X2K
	 3CHaLxrcvN8GoT6hh6ftTeYEbITX0nXIK276WGbLF0S46gMyX73vhNbWf3H+jo/HOhJXQ
	 /ApqpoJEOo3w3Ye5lSswG/s/d4l/TgNyJJrY22ZLKMbW3/12en1SQ5MnkmG72P+nfZnhf
	 JF4O+C6ezKk4La1F0SjAgVjJDpzI2ZSDqV2aFXZ86BUcsdq1raGFn3iremDlB9vU1hHDd
	 XHeoU+9ifsuofUbWX5QAATLF+okca4nzTbQQnJivG2rkU0QOSH0ArOn5jiudzoHNqqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352593;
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
	bh=xAZb6BBNkcEJJaZgM/BffunHRYGjEksfcdzvbRc1rQY=;
	b=OlOMkMPkVmzfIU3BkwTCw34wbgDwotVmKoeT7L/vJ1af9qhGxGTVuqV0qYU4zZbUVi2z
	 0RYRCvQf1lslypBGy+mNtiI4IQyH+NjcUiZpQK3wp0AVzdwmCjh4Upj9rPiiqzMVFQK5J
	 8JUvNXuausIxrj85Uiqocbk+qhGRZb8/p3mQL62O+N/2++kgoIu5xzFQVlyfcm74Coef2
	 9//BMzJkBnv2lmzIMROgxycL9Tb6fgJKxeBrs8I9L9IAjfmFWPOyPp7blSwwWmu9CJ6UQ
	 nxPTbbKd2IpzS/Rwvk8rRakJ+ZIP+N/iOGOV9ohqxJVgPZqazjJfjmPF+rsEgO3/ATQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=RbForxB5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.55
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011055.outbound.protection.outlook.com [52.101.70.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0425D606A321;
	Tue, 15 Dec 2026 16:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0425D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=RbForxB5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vOo9lcdFQGdceXMZ8N94DKc/OruHIIOHwPwQV6wb/M7X7gIb6nsQWDoO+GH+8OsQ8UGHcT4oWUuhtLNBghle5sS88XdzMeTf90yW0n9c7SjPIZjY5O9UP/f46gKT5ztrAKnaMSuKQ1Nc0KjyP63PGPzuIjXbggxaOWNzEGYnoBSNUwLmuhMphgSQbFGKs971ewV+ImripFVDJOMBE39uOspKpaOw/v6+WVm3g8rLXIJy7S3SD3/aHH/CiWADGl+UkVoYX/8TUYyrBuUv3OPDxoYWlFc/I2jFTlj7AxKo96xQ0EeWprFX7DtBUd7QHyu7r19E5IW2U2VygB/XQiZ0ZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xAZb6BBNkcEJJaZgM/BffunHRYGjEksfcdzvbRc1rQY=;
 b=IHd9+hbhhWPtdkPTF7ULYTeRQe4BnLDF02KDJdSkcZvKVcNHoxMKkFsGjvbikC0KFraJpo2VCfAJfDhTmaJmRLzmoRwhTTpRWg/NdEQWUU08nC0LP1wFERdYsj83XGqNuDaqMq5K4dxGUt/cfxe7kt5Xb9i3EIUK/JJKlx6s7jIMPkGxfrdKL6j7Z79LG9h1RMqoqzJpu9PyStqh3l3NH3gPpCHusPMdqmX1ePW2utRgInlQ8wQmtzKu16l7MTH/rIpcL0X2xl8B8+DhjL/kwwLrw+erXbIkqEj9uxkOm/wX0PnBeN83O/TgjxSaB5S9S7vyUkQtnvKAj5lSSaZNJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xAZb6BBNkcEJJaZgM/BffunHRYGjEksfcdzvbRc1rQY=;
 b=RbForxB5M2EMiwn892BzMrQQlklPCSP1YMs71j/oMK7hur4EyXo+/BLQ3IHJFqdoLjz0zGQWjzTl1SWJlSGbajjKrfNIkcNOYYHpRGnmWAAEn7ngL4L7KlR70UnVkoge07CGRL8G+Z1K+Qj0XIghV+K5eQw1tuSrrUWlgly7IusTUmbl8xSGlHSlEx6qCTgUCGNrU6MeJaWdMRW1CMLbQax8uZ8FBLmmlTlroK7cf05nBTZ9MjiXU60nGrqopVsmaedF9WjGJ+ZqFG1JCfjFRA/tsmcI7ojfNcUtmn22tkkzk6rpcyf1KtXy62iugzHZfHjUUkFXwOpZ0fFLAchKUg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA2PR04MB10347.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 16:36:28 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 16:36:28 +0000
Date: Tue, 15 Dec 2026 11:36:21 -0500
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
Subject: Re: [PATCH v1 04/44] dmaengine: sdxi: encode admin descriptors
Message-ID: <ayFshdqbgBTIMLaZ@lizhi-Precision-Tower-5810>
References: <20261119202321.1734355-1-wei.huang2@amd.com>
 <20261119202321.1734355-5-wei.huang2@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119202321.1734355-5-wei.huang2@amd.com>
X-ClientProxiedBy: CPBP307CA0004.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::13) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA2PR04MB10347:EE_
X-MS-PublicTrafficType: Email
client-request-id: 259dbd24-8615-4a40-bbb6-567ecd905fdf
request-id: 206e8121-647d-4f8f-fe91-08df5ac99182
X-MS-Office365-Filtering-Correlation-Id: 206e8121-647d-4f8f-fe91-08df5ac99182
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|19092799006|7416014|18002099003|22082099003|261102123227099003|10067099003|261021121427099003|261022075727099003|261026121527099003|261009223027099003|261102130727099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	EffhqPTwnXu60twJC48MmmhWl9ZjK2RJGS9+a73je7bd3EsEITa9StHuMlzohuLvuCv0fxCjEg5iMJ9NY60hBEfCzDlwFmEYUXqBnJK1x0iYBWJ16V8wmaylYiCOeQE12YtoWecD1V/bXmn1aqJqjvTjBNAV2wICdM8d0UlTMCWuv6pL7xLwIc7AXMc36ZKDYhY9PfABWBz/TJUCq7Eq05L9UY3omPdnGFEdGm1Hze8fxOWL/yd80x3L411ejQbtxnygCm06Bgw2osxix8R2NHYhpr+RI3JtDiVt0Gi9eIDVZCOL6LGOifXWxrBTwqqN7tHZLKwFyc4nZp8STCpr7MC24F4Ps/aMRBSVai3fvlaVg2O+UrTcCB6O7uOrVdYzWGsYoQyn1U8SiKDDxq8Ei3SR+GXUxslLf/+tYWhl/nxJ+TI5SuLfZY6pk4CsvsraBYkkOhxVTBx9zCLE7tD+7YvxNa67a9XP0QN20XRBbEsEc5ITu5aHeXeaJeQOlGyf+zd8/ODXh0B+53RPsSRGfFRflHlWxnMc+N+i1RCKs/EnmlvuzqxtVR0iNpUf0ClCGQfF8ZipaYw/GA4oqoPB88GutV6NBlnD6LUjSi6mIROgeLzJshFzHO3L+pS1J9MUTSbTaLCLmH83is8p9XcCXbYq/ftZE9m/w9EMrjRp/ZQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(19092799006)(7416014)(18002099003)(22082099003)(261102123227099003)(10067099003)(261021121427099003)(261022075727099003)(261026121527099003)(261009223027099003)(261102130727099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?YnHetat8kbI1J+ELmXFFFPh7143m9O6D/mf3b48i5DumWwDwWy7LnxAVFATB?=
 =?us-ascii?Q?Yz3BW6170/j9Kj5m2PShTBqTRoxrM8kwC3rs/4bNFbukcl3K6kADxv+kwIj8?=
 =?us-ascii?Q?+3xfVUIC51NvbaNkTL1OHSi16k+LPZKOawaqy6IFVViHJEfNdttphgzpCDpR?=
 =?us-ascii?Q?tOVRbWmKbFbJHb2tWRDls3SfDeWpFYdeLepyLMmcCAaB1B3J4m5pJrXKswgF?=
 =?us-ascii?Q?ywteVart5ygOC1WhicVDgJbTNowBfVSR22BlWWRBkxCGCplmTdet9Z37ZHXb?=
 =?us-ascii?Q?4XFxEOz5nzchB3aioqro77phpTXmdsuolJ96B0nQPrFau3hMRiXGQhUbjBo3?=
 =?us-ascii?Q?8sDvz8kyahBGdSTLUNsc1in30mHGtWIUyTlzzGXBC47bbA/ml09Z3zQ4/9F1?=
 =?us-ascii?Q?clreslK+QP3E5BHQgShG8zsZFg4htjiiUwbiOb9gM3DIn3m8JDGLQfil73Gb?=
 =?us-ascii?Q?rItzQU/lrMApcgrUdasnatn5g7yd8Qmr/iDJrXREcSZ86xAZV8pzjw1pFEpX?=
 =?us-ascii?Q?otL/PucmI75bb2yhWSSTd6AfoYKjwK8ulRKLRuFXXL/y3/z2r89QY5j5OvuU?=
 =?us-ascii?Q?H2OCi7YnTSpZs1xmVJXoDmIAaeY5kHbgcHjT+i7dRRwcx46REvidAHjInj/Z?=
 =?us-ascii?Q?R0UhyDV4WYIyHJhis8V5ocu8647EnFihO65C15t4jsyTT9GfbeO0XGN33+3I?=
 =?us-ascii?Q?kHLAVu6j34w5Qr5gD6e4HZ1/k0uyl/gmIbPqHlzRXYPFfK/jy5K07O8OHHQV?=
 =?us-ascii?Q?LvXierB0oM0Z03P40v0jSBTZJkosoc0c08Js4Stq5EU+fFRYlntW8Fki+sJa?=
 =?us-ascii?Q?iCdLNh80V6Z4nvedjawe0ipofJRS/dLIQ1Enj9q2BnZlj3Nkv4wDPQAWy1B4?=
 =?us-ascii?Q?oa1VJSlOn2DLjI1T3V5kAtxQyVd0ueMFf0U1wVykY0Dehs44Qxn9bl+it1Nc?=
 =?us-ascii?Q?0QQKkG5ggqbE1YLlEz4G3ytYjbdzOFFHkCJo/B+18dKjlGPJO3VrUQ+/bH2D?=
 =?us-ascii?Q?R1XqKXqu/E+SdLR97kfx7zCNDhkpLvVPulwxYnUzGkzdOHbmrDsSzafJz0mo?=
 =?us-ascii?Q?5qL1Jqu8b7nZgSA8bAMslSCrc820BANt7/w6x7UXdoW5TI6zPWloB3itbp8h?=
 =?us-ascii?Q?RrEKtrfxNlqJI/rB3aiUIbrXHVntpAV4XemT9ih5eC81b+mfWCctBTQcRUuF?=
 =?us-ascii?Q?38XOB5u2DiGIMmlfPPo9xjDFz+zsLrA/Ojoyn+jlj0NhHBcuzT9RwjqKwnYL?=
 =?us-ascii?Q?gxNjt1XIxhUt+vH+/1Sj8T1+y3aM+IxSDmVy9U01JBLATp+5ggIYEhOyxIgc?=
 =?us-ascii?Q?4d69EmjA16kpu5M8hL7gz/bE6lJkjnJJmvkI2Upf4ptehsueuxGJKKKlI+3W?=
 =?us-ascii?Q?F6m8jdccc2sdvFRf49i+uau3vgv/OMmheAnjpraH07QtPnC5kerjm7dwNPVL?=
 =?us-ascii?Q?CE8IwCUp3tXo62KFPIGCuiMNB/32huuaIJ+il6xhfPeJrhYxatyvQNbGCAZK?=
 =?us-ascii?Q?036qz4BZ4iJ6BLFgUiJ/doARztZix5YL9E/2WltnmZUlj7byiP9GidIcU7Mp?=
 =?us-ascii?Q?FHfa3FbV8kTwyU6E2kg8ToP3pgL/T+1xW5QK6QMwZq/7pU7JZXlCe0TyVbqA?=
 =?us-ascii?Q?n3Q2lt6+nICUR8IRXgJB0ZuOElTwSTdKRlrDwctcZCp3H4WopJkcouBw8RdX?=
 =?us-ascii?Q?9MBdzx2oHdNi8/+dFrLMENW2GkjlHaGstesJARikiw4lqQXo3xuavjAZDiuA?=
 =?us-ascii?Q?3zJPdo7DRmzKpylfEkhobfTWnOuFp9Svh0/yPRh8QN/sKEHHvlCl?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 206e8121-647d-4f8f-fe91-08df5ac99182
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:36:28.7140
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rT273rsLWGl5RSHdv1jOINBBMJ1o6xLq6Lf5b2xOxtMo2KKa+KcTHaCFDXc4C8ytCTAcVsCDYWrysxGKLxcNvEkfmgTiS2T7X2nx0UygP4uxFBk+OpIYs+WqV193ycbF
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR04MB10347

On Thu, Nov 19, 2026 at 02:22:40PM -0600, Wei Huang wrote:
> Extend the existing descriptor helpers with key-range synchronization,
> along with new AKey and RKey update operations. Also introduce a
> descriptor discovery helper based on SDXI 1.1 Spec. For each layout
> and validation path, add independent packing-based kunit tests.
>
> Co-developed-by: Nathan Lynch <nathan.lynch@amd.com>
> Signed-off-by: Nathan Lynch <nathan.lynch@amd.com>
> Signed-off-by: Wei Huang <wei.huang2@amd.com>
> ---
>  drivers/dma/sdxi/descriptor.c       |  89 +++++++++++++++++
>  drivers/dma/sdxi/descriptor.h       |  27 +++++
>  drivers/dma/sdxi/descriptor_kunit.c | 150 ++++++++++++++++++++++++++++
>  3 files changed, 266 insertions(+)
>
> diff --git a/drivers/dma/sdxi/descriptor.c b/drivers/dma/sdxi/descriptor.c
> index 25b5d2862e79..5aa1752b0222 100644
> --- a/drivers/dma/sdxi/descriptor.c
> +++ b/drivers/dma/sdxi/descriptor.c
> @@ -7,6 +7,7 @@
>
>  #include <kunit/test-bug.h>
>  #include <kunit/visibility.h>
> +#include <linux/align.h>
>  #include <linux/bitfield.h>
>  #include <linux/bug.h>
>  #include <linux/range.h>
> @@ -211,6 +212,8 @@ int sdxi_encode_sync(struct sdxi_desc *desc, const struct sdxi_sync *params)
>  			.cflags = cflags,
>  			.cxt_start = cpu_to_le16(params->range.cxt_start),
>  			.cxt_end = cpu_to_le16(params->range.cxt_end),
> +			.key_start = cpu_to_le16(params->key_start),
> +			.key_end = cpu_to_le16(params->key_end),
>  			.csb_ptr = cpu_to_le64(csb_ptr),
>  		},
>  	};
> @@ -218,3 +221,89 @@ int sdxi_encode_sync(struct sdxi_desc *desc, const struct sdxi_sync *params)
>  	return 0;
>  }
>  EXPORT_SYMBOL_IF_KUNIT(sdxi_encode_sync);
> +
> +int sdxi_encode_disc(struct sdxi_desc *desc, const struct sdxi_disc *params)
> +{
> +	u64 csb_ptr;
> +	u32 opcode;
> +
> +	if (params->index_start > params->index_end)
> +		return -EINVAL;
> +	if (params->index_end > 2047)
> +		return -EINVAL;
> +	if (!IS_ALIGNED(params->addr, 16))
> +		return -EINVAL;

where 2047 and 16 come from?

Frank

> +
> +	opcode = FIELD_PREP(SDXI_DSC_SUBTYPE, SDXI_DSC_OP_SUBTYPE_DISC) |
> +		 FIELD_PREP(SDXI_DSC_TYPE, SDXI_DSC_OP_TYPE_ADMIN);
> +	csb_ptr = FIELD_PREP(SDXI_DSC_NP, 1);
> +
> +	*desc = (typeof(*desc)) {
> +		.disc = (typeof(desc->disc)) {
> +			.opcode = cpu_to_le32(opcode),
> +			.index_start = cpu_to_le16(params->index_start),
> +			.index_end = cpu_to_le16(params->index_end),
> +			.addr = cpu_to_le64(params->addr),
> +			.csb_ptr = cpu_to_le64(csb_ptr),
> +		},
> +	};
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL_IF_KUNIT(sdxi_encode_disc);
> +
> +int sdxi_encode_akey_upd(struct sdxi_desc *desc,
> +			 const struct sdxi_akey_upd *params)
> +{
> +	u64 csb_ptr;
> +	u32 opcode;
> +
> +	if (params->range.cxt_start > params->range.cxt_end)
> +		return -EINVAL;
> +	if (params->akey_start > params->akey_end)
> +		return -EINVAL;
> +
> +	opcode = FIELD_PREP(SDXI_DSC_SUBTYPE, SDXI_DSC_OP_SUBTYPE_AKEY_UPD) |
> +		 FIELD_PREP(SDXI_DSC_TYPE, SDXI_DSC_OP_TYPE_ADMIN);
> +	csb_ptr = FIELD_PREP(SDXI_DSC_NP, 1);
> +
> +	*desc = (typeof(*desc)) {
> +		.akey_upd = (typeof(desc->akey_upd)) {
> +			.opcode = cpu_to_le32(opcode),
> +			.cxt_start = cpu_to_le16(params->range.cxt_start),
> +			.cxt_end = cpu_to_le16(params->range.cxt_end),
> +			.akey_start = cpu_to_le16(params->akey_start),
> +			.akey_end = cpu_to_le16(params->akey_end),
> +			.csb_ptr = cpu_to_le64(csb_ptr),
> +		},
> +	};
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL_IF_KUNIT(sdxi_encode_akey_upd);
> +
> +int sdxi_encode_rkey_upd(struct sdxi_desc *desc,
> +			 const struct sdxi_rkey_upd *params)
> +{
> +	u64 csb_ptr;
> +	u32 opcode;
> +
> +	if (params->rkey_start > params->rkey_end)
> +		return -EINVAL;
> +
> +	opcode = FIELD_PREP(SDXI_DSC_SUBTYPE, SDXI_DSC_OP_SUBTYPE_RKEY_UPD) |
> +		 FIELD_PREP(SDXI_DSC_TYPE, SDXI_DSC_OP_TYPE_ADMIN);
> +	csb_ptr = FIELD_PREP(SDXI_DSC_NP, 1);
> +
> +	*desc = (typeof(*desc)) {
> +		.rkey_upd = (typeof(desc->rkey_upd)) {
> +			.opcode = cpu_to_le32(opcode),
> +			.rkey_start = cpu_to_le16(params->rkey_start),
> +			.rkey_end = cpu_to_le16(params->rkey_end),
> +			.csb_ptr = cpu_to_le64(csb_ptr),
> +		},
> +	};
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL_IF_KUNIT(sdxi_encode_rkey_upd);
> diff --git a/drivers/dma/sdxi/descriptor.h b/drivers/dma/sdxi/descriptor.h
> index cf071a281941..a1c3b6cf243b 100644
> --- a/drivers/dma/sdxi/descriptor.h
> +++ b/drivers/dma/sdxi/descriptor.h
> @@ -138,8 +138,35 @@ struct sdxi_sync {
>  		SDXI_SYNC_FLT_FN   = 0x4,
>  	} filter;
>  	struct sdxi_cxt_range range;
> +	u16 key_start;
> +	u16 key_end;
>  };
>
>  int sdxi_encode_sync(struct sdxi_desc *desc, const struct sdxi_sync *params);
>
> +struct sdxi_disc {
> +	u16 index_start;
> +	u16 index_end;
> +	dma_addr_t addr;
> +};
> +
> +int sdxi_encode_disc(struct sdxi_desc *desc, const struct sdxi_disc *params);
> +
> +struct sdxi_akey_upd {
> +	struct sdxi_cxt_range range;
> +	u16 akey_start;
> +	u16 akey_end;
> +};
> +
> +int sdxi_encode_akey_upd(struct sdxi_desc *desc,
> +			 const struct sdxi_akey_upd *params);
> +
> +struct sdxi_rkey_upd {
> +	u16 rkey_start;
> +	u16 rkey_end;
> +};
> +
> +int sdxi_encode_rkey_upd(struct sdxi_desc *desc,
> +			 const struct sdxi_rkey_upd *params);
> +
>  #endif /* DMA_SDXI_DESCRIPTOR_H */
> diff --git a/drivers/dma/sdxi/descriptor_kunit.c b/drivers/dma/sdxi/descriptor_kunit.c
> index fdca024e3e31..c5f3c9eb6224 100644
> --- a/drivers/dma/sdxi/descriptor_kunit.c
> +++ b/drivers/dma/sdxi/descriptor_kunit.c
> @@ -163,6 +163,54 @@ static const struct packed_field_u16 cxt_upd_subfields[] = {
>  	cxt_upd_field(95, 80, cxt_end),
>  };
>
> +/* DSC_AKEY_UPD */
> +struct unpacked__akey_upd {
> +	u16 cxt_start;
> +	u16 cxt_end;
> +	u16 akey_start;
> +	u16 akey_end;
> +};
> +
> +#define akey_upd_field(_high, _low, _member) \
> +	desc_field(_high, _low, struct unpacked__akey_upd, _member)
> +
> +static const struct packed_field_u16 akey_upd_subfields[] = {
> +	akey_upd_field(79, 64, cxt_start),
> +	akey_upd_field(95, 80, cxt_end),
> +	akey_upd_field(111, 96, akey_start),
> +	akey_upd_field(127, 112, akey_end),
> +};
> +
> +/* DSC_RKEY_UPD */
> +struct unpacked__rkey_upd {
> +	u16 rkey_start;
> +	u16 rkey_end;
> +};
> +
> +#define rkey_upd_field(_high, _low, _member) \
> +	desc_field(_high, _low, struct unpacked__rkey_upd, _member)
> +
> +static const struct packed_field_u16 rkey_upd_subfields[] = {
> +	rkey_upd_field(111, 96, rkey_start),
> +	rkey_upd_field(127, 112, rkey_end),
> +};
> +
> +/* DSC_DISC */
> +struct unpacked__disc {
> +	u16 index_start;
> +	u16 index_end;
> +	u64 addr;
> +};
> +
> +#define disc_field(_high, _low, _member) \
> +	desc_field(_high, _low, struct unpacked__disc, _member)
> +
> +static const struct packed_field_u16 disc_subfields[] = {
> +	disc_field(42, 32, index_start),
> +	disc_field(58, 48, index_end),
> +	disc_field(191, 132, addr),
> +};
> +
>  /* DSC_GENERIC */
>  struct unpacked_desc {
>  	u64 csb_ptr;
> @@ -182,6 +230,9 @@ struct unpacked_desc {
>  		struct unpacked__cxt_start cxt_start;
>  		struct unpacked__cxt_stop cxt_stop;
>  		struct unpacked__cxt_upd cxt_upd;
> +		struct unpacked__akey_upd akey_upd;
> +		struct unpacked__rkey_upd rkey_upd;
> +		struct unpacked__disc disc;
>  	};
>  };
>
> @@ -234,6 +285,9 @@ define_unpack_fn(sync)
>  define_unpack_fn(cxt_start)
>  define_unpack_fn(cxt_stop)
>  define_unpack_fn(cxt_upd)
> +define_unpack_fn(akey_upd)
> +define_unpack_fn(rkey_upd)
> +define_unpack_fn(disc)
>
>  static void desc_poison(struct sdxi_desc *d)
>  {
> @@ -489,6 +543,8 @@ static void sync(struct kunit *t)
>  	struct sdxi_sync sync = {
>  		.filter = SDXI_SYNC_FLT_STOP,
>  		.range = sdxi_cxt_range(1, U16_MAX),
> +		.key_start = 2,
> +		.key_end = 3,
>  	};
>  	struct sdxi_desc desc;
>  	struct unpacked_desc unpacked;
> @@ -503,6 +559,97 @@ static void sync(struct kunit *t)
>  	KUNIT_EXPECT_EQ(t, unpacked.sync.flt, SDXI_SYNC_FLT_STOP);
>  	KUNIT_EXPECT_EQ(t, unpacked.sync.cxt_start, 1);
>  	KUNIT_EXPECT_EQ(t, unpacked.sync.cxt_end, U16_MAX);
> +	KUNIT_EXPECT_EQ(t, unpacked.sync.key_start, 2);
> +	KUNIT_EXPECT_EQ(t, unpacked.sync.key_end, 3);
> +}
> +
> +static void akey_upd(struct kunit *t)
> +{
> +	struct sdxi_akey_upd update = {
> +		.range = sdxi_cxt_range(3, 5),
> +		.akey_start = 7,
> +		.akey_end = 11,
> +	};
> +	struct unpacked_desc unpacked;
> +	struct sdxi_desc desc;
> +
> +	desc_poison(&desc);
> +	KUNIT_ASSERT_EQ(t, 0, sdxi_encode_akey_upd(&desc, &update));
> +	unpack_akey_upd(&unpacked, &desc);
> +
> +	KUNIT_EXPECT_EQ(t, unpacked.type, SDXI_DSC_OP_TYPE_ADMIN);
> +	KUNIT_EXPECT_EQ(t, unpacked.subtype, SDXI_DSC_OP_SUBTYPE_AKEY_UPD);
> +	KUNIT_EXPECT_EQ(t, unpacked.akey_upd.cxt_start, 3);
> +	KUNIT_EXPECT_EQ(t, unpacked.akey_upd.cxt_end, 5);
> +	KUNIT_EXPECT_EQ(t, unpacked.akey_upd.akey_start, 7);
> +	KUNIT_EXPECT_EQ(t, unpacked.akey_upd.akey_end, 11);
> +
> +	update.range = (struct sdxi_cxt_range) {
> +		.cxt_start = 2,
> +		.cxt_end = 1,
> +	};
> +	KUNIT_EXPECT_EQ(t, -EINVAL, sdxi_encode_akey_upd(&desc, &update));
> +
> +	update.range = sdxi_cxt_range_single(1);
> +	update.akey_start = 2;
> +	update.akey_end = 1;
> +	KUNIT_EXPECT_EQ(t, -EINVAL, sdxi_encode_akey_upd(&desc, &update));
> +}
> +
> +static void rkey_upd(struct kunit *t)
> +{
> +	struct sdxi_rkey_upd update = {
> +		.rkey_start = 13,
> +		.rkey_end = 17,
> +	};
> +	struct unpacked_desc unpacked;
> +	struct sdxi_desc desc;
> +
> +	desc_poison(&desc);
> +	KUNIT_ASSERT_EQ(t, 0, sdxi_encode_rkey_upd(&desc, &update));
> +	unpack_rkey_upd(&unpacked, &desc);
> +
> +	KUNIT_EXPECT_EQ(t, unpacked.type, SDXI_DSC_OP_TYPE_ADMIN);
> +	KUNIT_EXPECT_EQ(t, unpacked.subtype, SDXI_DSC_OP_SUBTYPE_RKEY_UPD);
> +	KUNIT_EXPECT_EQ(t, unpacked.rkey_upd.rkey_start, 13);
> +	KUNIT_EXPECT_EQ(t, unpacked.rkey_upd.rkey_end, 17);
> +
> +	update.rkey_start = 2;
> +	update.rkey_end = 1;
> +	KUNIT_EXPECT_EQ(t, -EINVAL, sdxi_encode_rkey_upd(&desc, &update));
> +}
> +
> +static void disc(struct kunit *t)
> +{
> +	struct sdxi_disc discovery = {
> +		.index_start = 1,
> +		.index_end = 31,
> +		.addr = 0x12340,
> +	};
> +	struct unpacked_desc unpacked;
> +	struct sdxi_desc desc;
> +
> +	desc_poison(&desc);
> +	KUNIT_ASSERT_EQ(t, 0, sdxi_encode_disc(&desc, &discovery));
> +	unpack_disc(&unpacked, &desc);
> +
> +	KUNIT_EXPECT_EQ(t, unpacked.type, SDXI_DSC_OP_TYPE_ADMIN);
> +	KUNIT_EXPECT_EQ(t, unpacked.subtype, SDXI_DSC_OP_SUBTYPE_DISC);
> +	KUNIT_EXPECT_EQ(t, unpacked.disc.index_start, 1);
> +	KUNIT_EXPECT_EQ(t, unpacked.disc.index_end, 31);
> +	KUNIT_EXPECT_EQ(t, unpacked.disc.addr, 0x1234);
> +
> +	discovery.index_start = 2;
> +	discovery.index_end = 1;
> +	KUNIT_EXPECT_EQ(t, -EINVAL, sdxi_encode_disc(&desc, &discovery));
> +
> +	discovery.index_start = 0;
> +	discovery.index_end = 2048;
> +	KUNIT_EXPECT_EQ(t, -EINVAL, sdxi_encode_disc(&desc, &discovery));
> +
> +	discovery.index_end = 1;
> +	discovery.addr = 0x12341;
> +	KUNIT_EXPECT_EQ(t, -EINVAL, sdxi_encode_disc(&desc, &discovery));
>  }
>
>  static struct kunit_case generic_desc_tcs[] = {
> @@ -513,6 +660,9 @@ static struct kunit_case generic_desc_tcs[] = {
>  	KUNIT_CASE(cxt_stop),
>  	KUNIT_CASE(cxt_upd),
>  	KUNIT_CASE(sync),
> +	KUNIT_CASE(akey_upd),
> +	KUNIT_CASE(rkey_upd),
> +	KUNIT_CASE(disc),
>  	{}
>  };
>
> --
> 2.56.1
>
