Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797352993;
	b=JDWnd64aquW9vrGBh2E7gDzmaf6313Wiz/3x1ZD8fJnaqEDxtwY0H2SbG003HCCgNTN3
	 gZ+DUg1kA6+OzsYZphVy82+oF6Pr1LTnrWgtmOtp44/OGSzP+5NxWBsJX/4y32hj2I3mO
	 KGaQ7F1p9m2dOiLqGfzHFlMn2S1lXOeH9I1jw37/3a9b2qgoUtw/3Z2LPpEko8dPEFS+W
	 c/3E4l5rEUwJkR6SSH04bkRX7s3OwdwTjXCyM90cLVxj9L7Hb/W0ad/kuT6imv/DKsB6z
	 WYsobGOVwewjB2rTOC067B6gCiMnyCyg3j7R/oMZYDdYgR0akua2dZY85HBW7pOiZGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352993;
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
	bh=4iTsdrPsBAHawkJvWdvENm3KFMQ1BwObbAaNxeAtm/Y=;
	b=wzfaYeq7I2LDeBfUxjMAsLpDXsIbiRaoF+fCtN+mpAHgR+qDgfFMaML5pHsjmSOTHWL4
	 H9X3U7jkfx8s8UeCtYwFBnRRQdLLTWp1YiGCCnv7kHEKI4181SjSZPVa6iZFc1ssY3CRn
	 s0MxRT+NrWIyqJOmYVLqC1wcfOPezR6DLXRgFORlRVDgtSw2AQbQrDRRMybETvk+qM7ps
	 X52x8Aci3E2HFU3Xk3mtzcyN/kjM6Vh80OWlL290ymPB6cVLCv+Tm3r4SBCj2xApC5WWA
	 m/NJ03P52w1NNYxeJ0oH9DLI9neVE1VPJklDYumUR0zxeeUKUMaJRIAxquQW/1Kr4CQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cs8czc0x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.30
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013030.outbound.protection.outlook.com [40.107.159.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70600606A31D;
	Tue, 15 Dec 2026 16:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70600606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cs8czc0x
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rIUgbLTod3x+PgRyhpmcfbn0HMM26XBD/SYGk2mnhXVVAzPJd1LgiefooDQRw/C4aSDYtwEtck0k0LMi6y6s7xOd3dwsg+KxvkPfOvzMm+noGjjvjH1VM6kbMsdTEkyszJomrP/8ZL6/X71CtTSXY/Sa/ch0oH7ieLA4U9dcbppoelif6WQAy6cv1zjVVferJdC0gyADkJ9S+UCYSwazUsjw9MxDaqZMigysRd1DS5rDXLIQ+T1lonzrY3OA54JZMfabMh+XgmB6o970IRuC29uw2pIsVYdVeSL8AvuBmEvJsTuiiESfhkTe8VghBJjVd8VyYaytsmfHIWuJqEsfTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4iTsdrPsBAHawkJvWdvENm3KFMQ1BwObbAaNxeAtm/Y=;
 b=b23Ys0Xg2IDwwhsT0XiOhgC9nDo8M6iFKxW2AAZ1IbdEPoPAyN4IU9rOXml6u7cem9yzgHWPmrjUZfeJGidgWy5RmrAOPi8dIg56oKrw4PNRVEYyY+5u9djvooHDXeWhRPoWuSaX/yHNfoLQVTctS65BHOu9C0dHwQlDa1WJkN2trTWiRNTaK1dOAq5gl3MYw/Av5YOQbaM4w2jC3qnu2Mj1UPXlg3uEe6GGjv3JnjiSrH8CAVLAgOJLrObeprozOqzLs8GQ/fVb0IEvk0O6LZiij5T1tFemm5cLo5/bjSpqeHXWa0sosPf8H5bvC52Dj150kbgnos6rkXJ2QDZhKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4iTsdrPsBAHawkJvWdvENm3KFMQ1BwObbAaNxeAtm/Y=;
 b=cs8czc0xdI6BrcPHNHOAPrKiqEgLATN29qjJVa5JlE5cG84krjxvRewHQoyWRyqofAc+HWWBZoTtf5PNd0n9I8p+btvOJVB2sn3lUK7boFUtTengXEcP+QI8SlCWAwWvZzmvTAdhoblru/4dmSvBkC2Gd7qUmOTAR/o35N/rTlv9cdHypuM3PlbMO9oZk3FH23fcRjMktV5sgIegGcBd5r0tdtMy/tRVYme71gRIHh+6e628MCXcx9Is9zHx5Q1gl2qPdf2uV30JjRO8fUn9v5LacXCWcJTFVhU6/QtIguBGwo1KrfqLPKT1SsRkRkLa5oSXxWgkDL61FC6PbfLBPg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by BR2PR04MB479963.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 16:43:09 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 16:43:09 +0000
Date: Tue, 15 Dec 2026 11:43:01 -0500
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
Subject: Re: [PATCH v1 06/44] dmaengine: sdxi: support the full context table
 hierarchy
Message-ID: <ayFuFZ2fHSHx8wdi@lizhi-Precision-Tower-5810>
References: <20261119202321.1734355-1-wei.huang2@amd.com>
 <20261119202321.1734355-7-wei.huang2@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119202321.1734355-7-wei.huang2@amd.com>
X-ClientProxiedBy: CPH2EPF0000012C.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::606) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|BR2PR04MB479963:EE_
X-MS-PublicTrafficType: Email
client-request-id: 987ca295-1fd3-4a9b-9885-b77ff7e15367
request-id: 4ff81fea-73a8-4c50-1dda-08df5aca8037
X-MS-Office365-Filtering-Correlation-Id: 4ff81fea-73a8-4c50-1dda-08df5aca8037
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|19092799006|23010399003|1800799024|366016|7416014|11063799006|4143699003|56012099006|261009223027099003|6133799003|18002099003|22082099003|261026140227099003|261102123227099003|261022105027099003|261026121527099003|261028144727099003|261022075727099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	0uHMySx2HMTmXbHxKhKm1VUQG9uSJPdhGinAYLmYN04u+q8T/KuF4fFQAVAp/SB8sfDKT7MCgI6zxGKEMCRInJ/U/xXhNRQ6FiSUyeSxjs0rXM0gIXAlNJ0QpdMfg8Wq7HE9UGoOojiybXtcTf/3D/J0cT0bS7QGx0cTcdNIyaUKSoouW2MwkMo7OuF+ygUelA3jcTj2hIFXzKe4qPfj38yCb3ng8q6mUd8YqwUaE5sW6ejm4xSwMD/cScVd2dbgrzkAwZdEvW9xdzxhASlm+8RyoQgie4LAF3xg4dyq/tWoLUsKtmUMxsn/+EfVJCPZ8BoW+u+eTclc8WNjPuRdQjjHeQl8NyYN9bL8iWg5Fa5Zr+dsn3CZQx8c6RnjAFssUpjJPD4z7E/PodDpRBM3ANSIMs67aRuBijTs07QXIXeM/vuk1YK28YoukugKfpU9ZNNutb0wXUnXxmR4AWnuTLHmkoL7rWdckyrRLqicfrW1//KF8404v3U/FjyX+4q+Gzjvz870MvtPaOsC8XGLNhH1s20JrmFLY2s0Wh5sFWFzJHBMqVNRCTwJzf58Jyu+ToA2tohTb04gCxs39hit3s34aBIf/TnwxaMbQX5OzQkam86aln6/UdR5IMAHWu9T3I3rG2H/USabU6wnbw43D15Um0yfMcBTZlkXBi/QKFU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(23010399003)(1800799024)(366016)(7416014)(11063799006)(4143699003)(56012099006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261026140227099003)(261102123227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?LrCpxCKWSQb09GQaVtVZJEPTD/qlmlQux3MAUhpnsJRCPW4zbhGBdDlFodvu?=
 =?us-ascii?Q?Y84OhMI/jpASFYzcTkO9wSIgHaGaxLkv33wXQl9n1mphzvhNGTdswBvM7HcW?=
 =?us-ascii?Q?gz6PP8AdMRtKTZNDJXR8GPtNsNrT5rlQt8wUjXScrE607Dd1EPtFl6/OumeO?=
 =?us-ascii?Q?fMKxF9rE/W3zbGoxmzL+Rh09r56fOEUdAC443tx3LGVZF/Otf686GP7w+yjJ?=
 =?us-ascii?Q?H6pAqybzLT0SS+qYIwH4dBAkE9Se8u5L6HJOSUcxm8TRwgZKUZYrru6VSdAB?=
 =?us-ascii?Q?3K75kVI1mVu1CKObpmme+IUvAc0HUxYFtxkbxjiL3zF27j9TxRq9kX8BhZgn?=
 =?us-ascii?Q?aOVDIapqNIQmA5eIzR4dLjLlLDXMGNubPpvunaq5C/kObU2Uul6VtcuZLCKb?=
 =?us-ascii?Q?sxCzRRF2dFGp1tss62bhbXuKQnXf2HrOr0XW1KER9vj5CP6+damztKAF8ihP?=
 =?us-ascii?Q?MX4LZkqjNk5Z2RReNydVlvPzGk4K+GXc+KPVyac/Jn4dc+TJXPkUjWl/wZZs?=
 =?us-ascii?Q?/wCuzNhp343A6uTp5DXWlqSVVMmllzwcWv6UAcLKUba15xesgR2HrW3AnC9N?=
 =?us-ascii?Q?ENMadP3+0MNF/j/MBSo+2WkhEPYvqCVY0vQL+2E63cN8+i1siwntmj7PiIRC?=
 =?us-ascii?Q?nbmPQiK4DyYULh8VzOEHCOjncWovox9P+scLCaZCY1313rjGOvoFZHT0Lb+U?=
 =?us-ascii?Q?k2maxdvHwePhCyITDRtR+yoKMeG0HZpTniKodTNLD2Mwjw5uLItDgumBtAeS?=
 =?us-ascii?Q?XLx9k3RTReBBBY3+478jJlhsNBMwJETQGWY0hz0ReBP08rGCyqCRW6ViC+JZ?=
 =?us-ascii?Q?ObDlChMlXgoAjMg4aEcABNu/JTQTV2nNrQXRIzD+uNqowGmwqUH6I/2hYN0R?=
 =?us-ascii?Q?3wswpPqDe0pkarH46FHxmCCxw6c3kiOFec6gjgG31HBRfrv95+PxAdNV8zW4?=
 =?us-ascii?Q?FGNTkw5598k+QkJjTPuqDJNATvUBgkhu+cU5yqpYAK1LUfQT7rFVUD+cItDA?=
 =?us-ascii?Q?+EWr6U0jvwWB/PSlzlQuMhvV+L3mT38K3BoK3m4QwNMBw/ZfEacR5AHtQ3dk?=
 =?us-ascii?Q?+IR4F1luMxpsrH74LDybVHUABclJdSIXVVZX9dhhxrDBLzNEX2/lfjiCmDQ6?=
 =?us-ascii?Q?S2s4Yw9sdjyZ6G0LjqWqwjj/Py5JNgKZlWBJmmvDNTqO+h3FDz0/Ju5SWi4f?=
 =?us-ascii?Q?7w6lnxjcBuPg7BJRjr3Q9+A8v1EdM3+altikQ/7/IFQBlqgAAiVAdSVJAc2F?=
 =?us-ascii?Q?7e3K9FQzCW6xyPkyg+ndRFlnKlQR2gM5uOn47ID/pXMbzzAtGaEqAupEFfS/?=
 =?us-ascii?Q?7AAvbsLziCmtixuXtwQtWIPUUpdcGkgs5cnpTK54f8AQtYfjCUzaQDikjp/S?=
 =?us-ascii?Q?wXx6QHNtFY+xQQ1kJ5vt6Al6qxQd3u1e/MMsCcCdxGzbMIW1HtOs85pnR6t5?=
 =?us-ascii?Q?ttgVgD5+uAvtOZSkYG4xTabtSHLGIbzD+mC5x+LhFH+mUBmUaH31WhwOMJsL?=
 =?us-ascii?Q?DGQah1+nkP+0pBnRHobgGm3ngDDujopg+j1Q8sG8uKCixRw0KvstGLaUvy1E?=
 =?us-ascii?Q?VyvUnRHsCXKi1Y3qBgUVGS4xfd2c5m22296RoAZW7GSlYkEF6qkP7ZW2Z3Pt?=
 =?us-ascii?Q?VlJklU1GwFrKRgjopmAJL+cG/BB2u/tqRdTG1t3LN868D1AUOnjyUlHyq07m?=
 =?us-ascii?Q?pbgyCFdWhHEx7JILE0o+MgTzLfYuJWH6kgcikNg/w0XhnwrJ7usap1GLDZVb?=
 =?us-ascii?Q?0zE/blZkQeTTNN3J+ejLBhFTaJ+jgXhLEeP45JeKA71lXY5Jp/En?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ff81fea-73a8-4c50-1dda-08df5aca8037
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:43:09.1713
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ats5fjHl9T2nS7w2LQATViF7tplegvgIc45rS/XRJdNUltKDbirAYkwZs0EilsdX7FbvmJ4cUJu6ieLR5KxgPw4OaMOugAeZIvithe1QyODD0VwCuMSNgYyObwTgbluZ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR2PR04MB479963

On Thu, Nov 19, 2026 at 02:22:42PM -0600, Wei Huang wrote:
> Remove the single-L1-table context limit and allocate hardware L1 tables
> on demand for the full context ID range reported by the function. Keep
> the existing xarray as the authoritative context registry, and serialize
> table publication and teardown separately.
>
> Co-developed-by: Nathan Lynch <nathan.lynch@amd.com>
> Signed-off-by: Nathan Lynch <nathan.lynch@amd.com>
> Signed-off-by: Wei Huang <wei.huang2@amd.com>
> ---
>  drivers/dma/sdxi/context.c | 78 +++++++++++++++++++++++++++++++++++---
>  drivers/dma/sdxi/device.c  | 28 ++------------
>  drivers/dma/sdxi/sdxi.h    | 11 ++++--
>  3 files changed, 84 insertions(+), 33 deletions(-)
>
> diff --git a/drivers/dma/sdxi/context.c b/drivers/dma/sdxi/context.c
> index 0979fa35346b..d75668e89e61 100644
> --- a/drivers/dma/sdxi/context.c
> +++ b/drivers/dma/sdxi/context.c
> @@ -286,13 +286,51 @@ static void invalidate_L1_entry(struct sdxi_cxt_L1_ent *ent)
>  	*ent = (typeof(*ent)) { 0 };
>  }
>
> +static struct sdxi_cxt_L1_table *
> +sdxi_get_L1_table(struct sdxi_dev *sdxi, u16 l2_idx)
> +{
> +	struct sdxi_cxt_L1_table *table;
> +	struct sdxi_cxt_L2_ent *L2_ent;
> +	dma_addr_t dma;
> +	u64 lv01_ptr;
> +
> +	lockdep_assert_held(&sdxi->cxt_lock);
> +
> +	table = sdxi->L1_tables[l2_idx];
> +	if (table)
> +		return table;
> +
> +	table = dmam_alloc_coherent(sdxi->dev, sizeof(*table), &dma, GFP_KERNEL);
> +	if (!table)
> +		return NULL;
> +	memset(table, 0, sizeof(*table));
> +
> +	L2_ent = &sdxi->L2_table->entry[l2_idx];
> +	lv01_ptr = FIELD_PREP(SDXI_CXT_L2_ENT_LV01_PTR,
> +			      dma >> ilog2(SZ_4K));
> +	L2_ent->lv01_ptr = cpu_to_le64(lv01_ptr);
> +	dma_wmb();

Need comments for all memory barrier

> +	FIELD_MODIFY(SDXI_CXT_L2_ENT_VL, &lv01_ptr, 1);
> +	WRITE_ONCE(L2_ent->lv01_ptr, cpu_to_le64(lv01_ptr));
> +
> +	sdxi->L1_tables[l2_idx] = table;
> +	sdxi->L1_dma[l2_idx] = dma;
> +
> +	return table;
> +}
>
> -/* Publish the context control block and L1 entry to hardware. */
> +/*
> + * Publish the context control structure hierarchy to the SDXI
> + * implementation. L1 pages remain allocated until device teardown so a
> + * cached L2 pointer can never refer to freed memory.
> + */
>  static int sdxi_publish_cxt(const struct sdxi_cxt *cxt)
>  {
>  	struct sdxi_cxt_ctl_cfg ctl_cfg;
>  	struct sdxi_cxt_L1_cfg L1_cfg;
> +	struct sdxi_cxt_L1_table *L1_table;
>  	struct sdxi_cxt_L1_ent *ent;
> +	u16 l2_idx;
>  	u8 l1_idx;
>  	int err;
>
> @@ -314,9 +352,16 @@ static int sdxi_publish_cxt(const struct sdxi_cxt *cxt)
>  	if (err)
>  		return err;
>
> +	l2_idx = ID_TO_L2_INDEX(cxt->id);
>  	l1_idx = ID_TO_L1_INDEX(cxt->id);
>
> -	ent = &cxt->sdxi->L1_table->entry[l1_idx];
> +	mutex_lock(&cxt->sdxi->cxt_lock);
> +	L1_table = sdxi_get_L1_table(cxt->sdxi, l2_idx);
> +	if (!L1_table) {
> +		err = -ENOMEM;
> +		goto out_unlock;
> +	}
> +	ent = &L1_table->entry[l1_idx];
>
>  	L1_cfg = (typeof(L1_cfg)) {
>  		.ka          = 1,
> @@ -329,7 +374,15 @@ static int sdxi_publish_cxt(const struct sdxi_cxt *cxt)
>  		.opb_000_enb = cxt->sdxi->op_grp_cap,
>  	};
>
> -	return configure_L1_entry(ent, &L1_cfg);
> +	err = configure_L1_entry(ent, &L1_cfg);
> +	if (!err)
> +		cxt->sdxi->L1_users[l2_idx]++;
> +
> +out_unlock:
> +	mutex_unlock(&cxt->sdxi->cxt_lock);

use guard()

> +	if (err)
> +		invalidate_cxt_ctl(cxt->cxt_ctl);
> +	return err;
>  }
>
>  static void free_admin_cxt(void *ptr)
> @@ -561,7 +614,9 @@ void sdxi_cxt_submit(struct sdxi_cxt *cxt, struct sdxi_slot slot,
>  int sdxi_cxt_exit(struct sdxi_cxt *cxt)
>  {
>  	struct sdxi_dev *sdxi = cxt->sdxi;
> -	struct sdxi_cxt_L1_ent *ent;
> +	struct sdxi_cxt_L1_table *L1_table;
> +	u16 l2_idx = ID_TO_L2_INDEX(cxt->id);
> +	u8 l1_idx = ID_TO_L1_INDEX(cxt->id);
>  	u8 state;
>  	int err;
>
> @@ -572,9 +627,15 @@ int sdxi_cxt_exit(struct sdxi_cxt *cxt)
>  	if (state != CXTV_STOP_SW && state != CXTV_STOP_FN && state != CXTV_ERR_FN)
>  		return -EBUSY;
>
> -	ent = &sdxi->L1_table->entry[ID_TO_L1_INDEX(cxt->id)];
> -	invalidate_L1_entry(ent);
> +	mutex_lock(&sdxi->cxt_lock);
> +	L1_table = sdxi->L1_tables[l2_idx];
> +	if (WARN_ON_ONCE(!L1_table)) {
> +		mutex_unlock(&sdxi->cxt_lock);
> +		return -EIO;

use cleanup guard()

> +	}
> +	invalidate_L1_entry(&L1_table->entry[l1_idx]);
>  	invalidate_cxt_ctl(cxt->cxt_ctl);
> +	mutex_unlock(&sdxi->cxt_lock);
>
>  	err = sdxi_cxt_update(cxt);
>  	if (err) {
> @@ -584,6 +645,11 @@ int sdxi_cxt_exit(struct sdxi_cxt *cxt)
>  		return err;
>  	}
>
> +	mutex_lock(&sdxi->cxt_lock);
> +	if (!WARN_ON_ONCE(!sdxi->L1_users[l2_idx]))
> +		sdxi->L1_users[l2_idx]--;
> +	mutex_unlock(&sdxi->cxt_lock);
> +
>  	sdxi_free_cxt(cxt);
>  	return 0;
>  }
> diff --git a/drivers/dma/sdxi/device.c b/drivers/dma/sdxi/device.c
> index e3fa39ee9988..c5b5b39a7fe5 100644
> --- a/drivers/dma/sdxi/device.c
> +++ b/drivers/dma/sdxi/device.c
> @@ -321,8 +321,7 @@ static int sdxi_fn_prepare(struct sdxi_dev *sdxi)
>   */
>  static int sdxi_fn_activate(struct sdxi_dev *sdxi)
>  {
> -	u64 version, cap0, cap1, ctl2, cxt_l2, lv01_ptr;
> -	struct sdxi_cxt_L2_ent *L2_ent;
> +	u64 version, cap0, cap1, ctl2, cxt_l2;
>  	int err;
>
>  	version = sdxi_read64(sdxi, SDXI_MMIO_VERSION);
> @@ -344,12 +343,7 @@ static int sdxi_fn_activate(struct sdxi_dev *sdxi)
>  	dma_set_max_seg_size(sdxi->dev,
>  			     min((u64)SZ_2M << sdxi->max_buffer, U32_MAX));
>
> -	/*
> -	 * Constrain the number of client contexts supported by the
> -	 * driver to what fits in a single L1 table.
> -	 */
> -	sdxi->max_cxtid = min(SDXI_L1_TABLE_ENTRIES - 1,
> -			      FIELD_GET(SDXI_MMIO_CAP1_MAX_CXT, cap1));
> +	sdxi->max_cxtid = FIELD_GET(SDXI_MMIO_CAP1_MAX_CXT, cap1);
>
>  	/* Apply our configuration. */
>  	ctl2 = FIELD_PREP(SDXI_MMIO_CTL2_MAX_CXT, sdxi->max_cxtid);
> @@ -367,26 +361,11 @@ static int sdxi_fn_activate(struct sdxi_dev *sdxi)
>  					     &sdxi->L2_dma, GFP_KERNEL);
>  	if (!sdxi->L2_table)
>  		return -ENOMEM;
> +	memset(sdxi->L2_table, 0, sizeof(*sdxi->L2_table));
>
>  	cxt_l2 = FIELD_PREP(SDXI_MMIO_CXT_L2_PTR, sdxi->L2_dma >> ilog2(SZ_4K));
>  	sdxi_write64(sdxi, SDXI_MMIO_CXT_L2, cxt_l2);
>
> -	/* SDXI 1.0 4.1.8.3 Context Level 1 Table Setup */
> -	sdxi->L1_table = dmam_alloc_coherent(sdxi->dev,
> -					     sizeof(*sdxi->L1_table),
> -					     &sdxi->L1_dma, GFP_KERNEL);
> -	if (!sdxi->L1_table)
> -		return -ENOMEM;
> -	/*
> -	 * SDXI 1.0 4.1.8.3.c: Initialize the Context level 2 table to
> -	 * point to the Context Level 1 [table].
> -	 */
> -	L2_ent = &sdxi->L2_table->entry[0];
> -	lv01_ptr = FIELD_PREP(SDXI_CXT_L2_ENT_VL, 1) |
> -		   FIELD_PREP(SDXI_CXT_L2_ENT_LV01_PTR,
> -			      sdxi->L1_dma >> ilog2(SZ_4K));
> -	L2_ent->lv01_ptr = cpu_to_le64(lv01_ptr);
> -
>  	/*
>  	 * SDXI 1.0 4.1.8.4 Administrative Context
>  	 *
> @@ -445,6 +424,7 @@ int sdxi_register(struct device *dev, const struct sdxi_bus_ops *ops)
>  	sdxi->bus_ops = ops;
>  	ida_init(&sdxi->vectors);
>  	xa_init_flags(&sdxi->client_cxts, XA_FLAGS_ALLOC1);
> +	mutex_init(&sdxi->cxt_lock);

devm_mutex_init()

>  	dev_set_drvdata(dev, sdxi);
>
>  	err = sdxi->bus_ops->init(sdxi);
> diff --git a/drivers/dma/sdxi/sdxi.h b/drivers/dma/sdxi/sdxi.h
> index 0bc08fc6ae75..6d2b9ba88182 100644
> --- a/drivers/dma/sdxi/sdxi.h
> +++ b/drivers/dma/sdxi/sdxi.h
> @@ -13,13 +13,16 @@
>  #include <linux/dev_printk.h>
>  #include <linux/idr.h>
>  #include <linux/io.h>
> +#include <linux/mutex.h>
>  #include <linux/types.h>
>  #include <linux/xarray.h>
>
> +#include "hw.h"
>  #include "mmio.h"
>  #include "version.h"
>
> -#define ID_TO_L1_INDEX(id)	((id) & 0x7F)
> +#define ID_TO_L2_INDEX(id)	(((id) >> 7) & 0x1ff)
> +#define ID_TO_L1_INDEX(id)	((id) & 0x7f)

FIELD_GET()

Frank
>
>  #define DESC_RING_BASE_PTR_SHIFT	6
>  #define CXT_STATUS_PTR_SHIFT		4
> @@ -77,8 +80,10 @@ struct sdxi_dev {
>
>  	struct sdxi_cxt_L2_table *L2_table;
>  	dma_addr_t L2_dma;
> -	struct sdxi_cxt_L1_table *L1_table;
> -	dma_addr_t L1_dma;
> +	struct sdxi_cxt_L1_table *L1_tables[SDXI_L2_TABLE_ENTRIES];
> +	dma_addr_t L1_dma[SDXI_L2_TABLE_ENTRIES];
> +	u16 L1_users[SDXI_L2_TABLE_ENTRIES];
> +	struct mutex cxt_lock;		/* context table serialization */
>
>  	struct dma_pool *cxt_ctl_pool;
>
> --
> 2.56.1
>
