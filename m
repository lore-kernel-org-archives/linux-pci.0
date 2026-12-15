Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797352335;
	b=FL8vAGRz0kCccvzZar1RDDRPBO0PhckMDgZNDyWzMYa2U7S6jryVXupZjERGYR6e+zym
	 Wzeu6aWymFXfkzkAFaRXQmAhd5EkVteZApXM5K6lcVlMxIIRSDyj6AbUeaVUuk0LxPm1h
	 n7JV8WD7XrJW1RA5FB5ofI0dwoSAEi7bUCRNePOtrBJJ5tLO5NhyV9MrXOBtZeSp95s3r
	 QiYU61PexT4XKFojOl+qp/hLWBl3DUrE+O77/jLEcQX2WnCxrX/mVHTqUkkxpUsPfpleY
	 0dhzdnlLS1YKOTMQLJbaNx1cIfVKVVC0JMAcbCK2Y4F6WLTlS0j1uhanul1XAznscoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352335;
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
	bh=SW09mJK13xNYa7liJ5hFWMNE/ASLAnJW5w36LpTiUJ4=;
	b=MhVLQm5e9/myGrj/fhmNRrp64SLjjzMIUOhU61+I0y81D+qvOl0CobDiLxm75t72S9Ic
	 EOuCNSmjHJ82d1rwQJce3jmeEoTPHPsg2/EAHMJLew5M8LesWBXUzYtHqWbnobN1nVhBA
	 n2IAW3+FGW/gxnUVH3C/hhWYZ8koRm+4AoXb+FtkWYInq5GTxssGsfeQMoqot5GKQpupa
	 vYKIuFo676ZY+SIhGVouOMVrXDg80lDxH95DcHYD+wUE4Jk3YKrJRf3S33BvVbkvF+8Io
	 DJCp5TDS9AMfdUEfLFVxmMN6ynNzsL3bvX1xZuqTiE6GM41WkiLhBzQxLoxVfr5eSLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=A6nNeBsd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.70
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011070.outbound.protection.outlook.com [52.101.65.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB5C606A322;
	Tue, 15 Dec 2026 16:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB5C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=A6nNeBsd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UxMZQhfDfmJH7fDlA8dmPFofRdFhcilM4GBlQkonWklLh75gicozFbDy7CdtcmZ8pLHxy1S69AskeB66Rw1UihSdbBeIARm0Hc2Vrf6im1wgpjTVdBTRG4Wlnh0SiBvyLKeBwF9d41NPWIhmtJlrJ4gP1NMF48LdpIrHS3P/FB7i3+bozauECGVrnf9+xLmS5wk5EbdWbGgvIcHrIQnPYuT8jaXCJ7lxRn8dMqt0QvXv9V8zjWMTL1zpG6lhP55NxtTegyEZokUc6V7dknZEJy5p+TIVcP24/Q2k5eZgrQKlngltiZ133HJQqKTCTlN0knZPqi+i7crQVPiE7rpfwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SW09mJK13xNYa7liJ5hFWMNE/ASLAnJW5w36LpTiUJ4=;
 b=R+8edVX2na8VLURQ1y7dstl3XgFjQAUkO0nkeNTrIlUNugWWkGBpaIYsafx+kxlE19dXxz9CrOyUpP9f1x5qlm8mXvccHgbPF25blpwDdeQJpQzng3vqUr/jIXuT2UOnkYsijNusE284W5tdKV/rWlRHT7Ez+p/aWHHAqhkQcJVAnlXHeVPawBEjZjtNmrLDDFWL2qK1BnPkt8QjSEBWnhx4Gr3ZQGENcspjdHPjBhZQ33vbKLDpZqfgeT75Jg7OqTk5pRCEE6xzVDixqvAPFGpe5OUvhIpwgjyE0numIgYYd5KY+ldpRi912OFQQnkrvWcmmVRH9YIr4p2VlS58rw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SW09mJK13xNYa7liJ5hFWMNE/ASLAnJW5w36LpTiUJ4=;
 b=A6nNeBsdQsTTOS2zsmEE3zU+SkrZIOYBryQXk01HBpx+cKm+IXaz+vbHW6ROb16BQl4WC324DXgJrEEmVQ9PKkZXXaC+njyhgiNn6FKkFcWte7JJpfQVfNqz2p/vfxoO9Ps68uoEgwErDsgmFTokWluBCkBk07HMNeHaG+L605COB2489i4Re+EnNgv6GhVs44MnJYGq7dBMSn6Xo4pq68EEIuNuqqIYo14uDWa4lMMQd89C2u7kYMQcNo/KluOVyWCnJEMHDBqdBBeQhxyQxyB7hlAHIOolA8EDhLqAaHWtGJ0SCSZhhAOCaoawd/jO7TUklf2QVaLjr2HzjqJqWw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAXPR04MB8126.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 16:32:02 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 16:31:37 +0000
Date: Tue, 15 Dec 2026 11:31:27 -0500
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
Subject: Re: [PATCH v1 02/44] dmaengine: sdxi: define key and error MMIO
 registers
Message-ID: <ayFrX_uBeT8OZ1JO@lizhi-Precision-Tower-5810>
References: <20261119202321.1734355-1-wei.huang2@amd.com>
 <20261119202321.1734355-3-wei.huang2@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119202321.1734355-3-wei.huang2@amd.com>
X-ClientProxiedBy: PH7P221CA0057.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:33c::20) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAXPR04MB8126:EE_
X-MS-PublicTrafficType: Email
client-request-id: 168afc9e-333d-458b-a117-3a51b86e1231
request-id: ff72cdac-d88d-48e7-8178-08df5ac8e3c7
X-MS-Office365-Filtering-Correlation-Id: ff72cdac-d88d-48e7-8178-08df5ac8e3c7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|23010399003|376014|366016|19092799006|18002099003|22082099003|10067099003|261022113327099003|261026121527099003|261021123027099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	5DU3fzYmIsh2hGe2iVvPi2OeDkARzpft2NNKmNQtmqySArBfzF5LGrmc4uzWxY91YNcXGGKLQzZqUOfG88d5O08wdbyrKZBbkw/2nSuHmUomXwmBShoM2ZbmEDWLo/eWo7mDom6vFVCRtFxVeBRARRGZd3k5gPO6XaC4/T2HvkMOEUBQn8tYSBnLmMyM2TRRmK9+o97WCDaXFpLk5FSWeOnQ9M5JaX3GSJfrt62fhBbFyG/nE6DxgJCicpxg0FHwnpjS8F67QC8ysRq1LuCLkUPf6Evr4/yey/fswCMI+xE48Dw1wWKj408g0NdqbNEghFI/sEMMOwOUu6W7Ri26VlJ9TTHsw9D/W3lmp9jHNpQZiGGSJiubh+J8/hmFyvuqzRpjwBn9s4wh0Gt7TMmvJYXjVQjNs7F8N4/Z5Jetj9KZK+Ekhbesb3PukmH5CSNflbEmzZWFRuwdZUtUDox4LYM0B1zk1tLZyu2K3vFgWvQ7YgPEuTlrULMzk1wU3CpNCS1vUf1jHzr37KDaV++BueF/GuF44K3DQS811t2K22MVNnqczd2uGnrq4XhOK3gnhm/mUiuslRlcCLP9FN0j0LPiSF2eSR+EejB8ggkTOb5f9YfyoefeammCYLs5Ghx4uwtPUdcocXaeRqgbNSVg2alv6vGSnqqI6aP0MDmKRd4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(23010399003)(376014)(366016)(19092799006)(18002099003)(22082099003)(10067099003)(261022113327099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?yrwB5smbqeS55857//dDUxJgpxuCtsHQfrlOMss0XTBbLzkKRzbCfFQp/RpO?=
 =?us-ascii?Q?A3caM9MFoKpPLsM9Pd8SV+EDNJnIss7NLQ1jDXh/EXVVXNtdxd69qyLiWsml?=
 =?us-ascii?Q?iFgEcE8bdNJK7KKOFpmiDmOavdTfiJFzmFgZwrOD90z9HibmAC/Dl/n+FRvp?=
 =?us-ascii?Q?ZOGeQtbDZvFTUo644lFpmSYEUmNL4w/opBzdBl6Iu6udqeQIXZ0BCfWpHhb2?=
 =?us-ascii?Q?lflEKIHCVkyOus9opiMfefrzlpg3GhNVBxNMDBv1mcUAVBwXNG/XZOL+HdrZ?=
 =?us-ascii?Q?r+OFAmgNVG1InJD3fP/SHWRI0B0AcEVfdlZdES8WUnBeiy4YvjFuF9bdFOBh?=
 =?us-ascii?Q?LAVfSswhuMk19L4cq8Zcfej1ft62dUVQn0oUrd8U0Q/JyH844zt0+edv3obl?=
 =?us-ascii?Q?ME1KNnK7PedxdNnQoioKN1EgCFtEeiNsMHOBgEGXvRaAFWX19Gtbe7UJxS2l?=
 =?us-ascii?Q?0gYWeTm+S/RU5wHDb/V/e8dD6iJ6gjjmVpwkaU7k2T6g0PgS4N9eeDbciObj?=
 =?us-ascii?Q?p3cxzzguLc7hZzHpbU6kFsyf+eGM9VveR4P6N7RWX4+DRwA2Eig3RVVzqMfo?=
 =?us-ascii?Q?ltlZVww5g0bwKXAeKwLhx9hM5Uq5DDDRyX8WjfU1b3Unim76zHzgJ8HLXWH+?=
 =?us-ascii?Q?BU5wfzKt3CoWY+VO37GAkZaRzwsfaIihOYGYZ3yAZ2ulbb8XhdUwHiW3yKxs?=
 =?us-ascii?Q?p/TTfM2M/O6ZqKT9uuW1HhpUPFb4NkjfYXHnCInemXvEBun+gj73zBLlTeFT?=
 =?us-ascii?Q?shvPX6h6NH0cDlOrrUlfCERfmSDFo83KfABWl4CrdXGZt1sqw61svtycexSh?=
 =?us-ascii?Q?H0dMmvQ3ynxZOtrZFfZBOew0ayKq4zGtlkfZAT3DJhZKp093OS0De0TXMt6+?=
 =?us-ascii?Q?A9Hf4VC7RsgBtsAKcx70ffFEuudOTyNTZxOjO1bKus9Xq8yCcqcXP0nVRCkY?=
 =?us-ascii?Q?Vw92RQfQNRABCT3kJV6U05p02Ka8paKT/iI2LN4qFOCg+xwr7K29yTlsr2ap?=
 =?us-ascii?Q?9w/HH8VEohs17wZt0vVxBz+9RXYVHXMe1rGzV3EMGczHtHi35913PIpwWn3Q?=
 =?us-ascii?Q?lQdnolbgtoioUb8DOVi+oyGG312C6GBGFQIKsykLT+jN0fCexzz1dvTtwJHo?=
 =?us-ascii?Q?a6VnFaiVMWXJnSa8v/qaP/N+NdVy+K+SuTyT8qUjjb8tgfPLr4qIB5xSt4+X?=
 =?us-ascii?Q?0LivpMPKuowLe4VjDi+0Ew9MImXg3JvAfODJBQK6GqqVjcu/LyC0D7lKcua/?=
 =?us-ascii?Q?+2wQWkcrsuXpXTCvRviCr0vKO8kkfmGttjPdNm3zFVx+B6sQBpFFytes8JKW?=
 =?us-ascii?Q?QwB/3LykevvNP1sRPmCUwRxWb8GGtFaYP9vmwmUFK8PhghOboeVj1aehOMXU?=
 =?us-ascii?Q?6cQ7xX18RxGqrtuRtm03TTxyZUvYt11Q18yYjx+3i+jp9+XmexzS+W1CFFUM?=
 =?us-ascii?Q?e7Z+A7D82OobPBggMjUCZj98iOfuw7wqOo1hyAFBsX+KO0N76AMZcDD+fvwz?=
 =?us-ascii?Q?b1aG6fRNqvP7ZgwFXN2uA12vd5RfuTNWEvd3SVIozVdBRnoeeqmXp84HXO1R?=
 =?us-ascii?Q?7jaKXI7Y9jYFJXfIEzAKv9Ml4SfKZKkh0uiwoNOzbhCaKBoYXE9GZ2Uhl1S2?=
 =?us-ascii?Q?MFvo2tspGWdU4lUlVOGrVxYcwKD0WX5jM+/iY5oVjPvnbLY7LS1JTo2MhyL9?=
 =?us-ascii?Q?q4VnaDeDTEUODC46hxciXeknEVVRt9IrwevC40ChND3ZZ+y1F3hJYwMjtXtZ?=
 =?us-ascii?Q?5ZNHdoHm7Hu4IpuCzJRJmXgrfYZjm2mHFSVQiJ0guGngXg/Y/99a?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ff72cdac-d88d-48e7-8178-08df5ac8e3c7
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:31:37.2226
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: e+3uKCkmfeSj2Wav9Mhq1NvF1+9yAyFdtuqyTipoMDsiTqExR6CwPK7sC75KwCno1JSLfmAUUOq4QiYoLf1Pw4MSXkVNVqUCv2sDTDNL8dIEOEzbWJDv3MOSgCYKo+XX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8126

On Thu, Nov 19, 2026 at 02:22:38PM -0600, Wei Huang wrote:
> Add the MMIO offsets and fields required for SDXI RKey management,
> error logging, function identity, and VF reporting. Keep the
> definitions limited to registers consumed by subsequent driver patches.
>
> Co-developed-by: Nathan Lynch <nathan.lynch@amd.com>
> Signed-off-by: Nathan Lynch <nathan.lynch@amd.com>
> Signed-off-by: Wei Huang <wei.huang2@amd.com>
> ---
>  drivers/dma/sdxi/mmio.h | 27 ++++++++++++++++++---------
>  1 file changed, 18 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/dma/sdxi/mmio.h b/drivers/dma/sdxi/mmio.h
> index b040d2283fb2..d1d0c9ff1058 100644
> --- a/drivers/dma/sdxi/mmio.h
> +++ b/drivers/dma/sdxi/mmio.h
> @@ -40,6 +40,7 @@ enum sdxi_reg {
>  #define SDXI_MMIO_CTL0_FN_PASID_VL    BIT_ULL(2)
>  #define SDXI_MMIO_CTL0_FN_ERR_INTR_EN BIT_ULL(4)
>  #define SDXI_MMIO_CTL0_FN_PASID       GENMASK_ULL(27, 8)
> +#define SDXI_MMIO_CTL0_FN_GRP_ID      GENMASK_ULL(63, 32)
>
>  /* SDXI 1.0 Table 9-4: MMIO_CTL2 */
>  #define SDXI_MMIO_CTL2_MAX_BUFFER  GENMASK_ULL(3, 0)
> @@ -52,17 +53,18 @@ enum sdxi_reg {
>
>  /* SDXI 1.0 Table 9-6: MMIO_CAP0 */
>  #define SDXI_MMIO_CAP0_SFUNC          GENMASK_ULL(15, 0)
> +#define SDXI_MMIO_CAP0_VF             BIT_ULL(16)
>  #define SDXI_MMIO_CAP0_DB_STRIDE      GENMASK_ULL(22, 20)
>  #define SDXI_MMIO_CAP0_MAX_DS_RING_SZ GENMASK_ULL(28, 24)
>
>  /* SDXI 1.0 Table 9-7: MMIO_CAP1 */
> -#define SDXI_MMIO_CAP1_MAX_BUFFER  GENMASK_ULL(3, 0)
> -#define SDXI_MMIO_CAP1_RKEY_CAP    BIT_ULL(4)
> -#define SDXI_MMIO_CAP1_MMIO64      BIT_ULL(6)
> -#define SDXI_MMIO_CAP1_MAX_AKEY_SZ GENMASK_ULL(15, 12)
> -#define SDXI_MMIO_CAP1_MAX_CXT     GENMASK_ULL(31, 16)
> -
> -#define SDXI_MMIO_CAP1_OPB_000_CAP GENMASK_ULL(63, 32)
> +#define SDXI_MMIO_CAP1_MAX_BUFFER    GENMASK_ULL(3, 0)
> +#define SDXI_MMIO_CAP1_RKEY_CAP      BIT_ULL(4)
> +#define SDXI_MMIO_CAP1_MMIO64        BIT_ULL(6)
> +#define SDXI_MMIO_CAP1_MAX_ERRLOG_SZ GENMASK_ULL(11, 8)
> +#define SDXI_MMIO_CAP1_MAX_AKEY_SZ   GENMASK_ULL(15, 12)
> +#define SDXI_MMIO_CAP1_MAX_CXT       GENMASK_ULL(31, 16)

Don't mix code style change in this patch

Frank
