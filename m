Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797352753;
	b=obqnnZ2Pf+203s5zrfkK+B/gFnjYnGQDxWLlY6bJh+Kvb3TVZbpeN4Z5KlHSL+1cfcUY
	 hKNQUN7W3D1kbJ0xc+XacH/YQmiV7Nx8nvmz3ccdV5WFA0XzGrQWsA5WzgMHnpT7Gg0QX
	 b3U6muhdYQBDKWNhhVs84x9O6on3O5ac0fFr5ZavvDfLroXVF1skXEAzwd1aF1LaVCZu1
	 Zyj3e1twV9qqfoeTuCTCQnn3sPpDf2xGSITuPxnsVyCyHhjRuZ/uEPBBbsz6YV1gw3aMO
	 6kFfDjql9w4Xt5UQZHF1zvadnx0mJJfZQWOgCY5eXqxzfTiJOO8Uai7N3g5yvRt3LRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352753;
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
	bh=SnMKLbwBBCFcc6c1O+6V4YQcSZVdVDDh/8AEEX+m+ZU=;
	b=Tx3OMn10fF5NgZC2NJOAR3LppSYEmJoWeatLqN0q8nd+LLYAKV5P7T9DAmqEyVfZiR9d
	 QImFWnfE8fjiebpmORmEAb+MuIuhj1GrljyP3v8QDlIZxEMynlk/uFf4W6u5FALZaisA4
	 lz7nJoCHjBnupVsjSNFJmFlWtkNaUTDpVrRVnL3IToGGQS6NWNLDmERbj8GdRz/d2p5pa
	 9PQN5AgChPtZQ5WyD2c/Wm7zVp5qr7WU0cv1hx/vJ9+EpdBcLdhJCzvKc6f3R3uhvDj/y
	 A7XTjM3eTdgsXwCw17DiHVCw9as7YmqTSQv6hBGmapFpgxsUl2Q7+0NHnEYglzlfAgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jxgRIN48;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.4
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013004.outbound.protection.outlook.com [40.107.162.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13529606A31D;
	Tue, 15 Dec 2026 16:39:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13529606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jxgRIN48
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZjbL34+rH5kleuy3cP6onPrq4L1P3O8ydelcGcVooFKYOywB5afjjgH7ulxEdx1vjtg6opiTB5ReG4FbZx2nQxjKIdNLZIxnmUZtg3F6WnTFVfoP7CL7imGiUIiRtI1lGVG41pnBlefO/puZmyjpPUlo4hCln+xqH1Vz+tyLkMM2Nsr5CKGzpUzXByMj9CG5aeV+1o5QQIDDhCzkVcdLgF+S2uHgAwvo1EbzDlUsdQlF8wdyARqGNy0vzHtruLP/EUK03AV5YTzCtkjSuYfSFw8jcev7L6v4gDbEHcRWIuSrVdB23TKN8nnsW9JYVGH//cgxeFVfh3rX1tDzdl3Gvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SnMKLbwBBCFcc6c1O+6V4YQcSZVdVDDh/8AEEX+m+ZU=;
 b=wFVnQsC49HJbZV7vil+hcA2TcbksJVi2aL9k2ly3wQkVlKI6pCnaxlAy6mLggfKF4erhpcPr3YW+gJzbtjIcVc2cPqzIhk2EpAUhc1q6PSumoGYDiS7C+2zlHFVafczPfqURrY7pLk07ELlyg/SWnYDE52SavMF04EWHvuqnK1tRo1XDt9n+qoc83JCqyk2NuzSaIYP5xETtOgiyxfwlF6bvxo3Pa3JqUmK3kjI5hLs/zGGRMNRAQloR5tpdpZGD6BHpp95BQ5tolp44NtnuVL04aWOSPaupsHu/I6TwPZGpO3KOGB+2pZUJj6/OobZeHnLwzjtF1eWDMCurzuG+dA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SnMKLbwBBCFcc6c1O+6V4YQcSZVdVDDh/8AEEX+m+ZU=;
 b=jxgRIN48VhlNiab2q/cX6ybx3KK/b9UfdzKgoAK4chUa8FGSMZxOeEkn0qji6w6KWa3FTIIRrpB3vdMZK0McZdzVYCIXEJ32gS1xXyZC7H2pj4AEVn4oeSqovQlfn2ROjWUKBwt1ATTdn5p8NmYfcgDTSjjy/FMan1wrZd9q5YlGUFyvZd9zdL555b2nex1/7OBiXGx/iew6qZbguquj4EE0n97PiZ13jyr1/4n7hkMGq+wAwVLJ9ieIq8ENdhyu+LnZkzdb6bLF+lHJGkEmO2d8hIU5Jq68vk0bGFdcpmcbMn6csRu+oetkjZb/B4pHYtnXpoVlBKvGPqzVxNDG7w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by ZR6PR04MB534254.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 16:39:08 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 16:39:08 +0000
Date: Tue, 15 Dec 2026 11:38:58 -0500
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
Subject: Re: [PATCH v1 05/44] dmaengine: sdxi: support timeout-aware
 completion waits
Message-ID: <ayFtIh32NQiwBrdq@lizhi-Precision-Tower-5810>
References: <20261119202321.1734355-1-wei.huang2@amd.com>
 <20261119202321.1734355-6-wei.huang2@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119202321.1734355-6-wei.huang2@amd.com>
X-ClientProxiedBy: PH7P220CA0125.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:327::18) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|ZR6PR04MB534254:EE_
X-MS-PublicTrafficType: Email
client-request-id: bf86c640-065e-468c-8726-5b8eb51d419f
request-id: 053fd5b0-1740-4db3-bd40-08df5ac9f0ce
X-MS-Office365-Filtering-Correlation-Id: 053fd5b0-1740-4db3-bd40-08df5ac9f0ce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|19092799006|1800799024|23010399003|376014|366016|4143699003|11063799006|56012099006|18002099003|22082099003|10067099003|261022075727099003|261022105027099003|261028144727099003|261102124527099003|261021121427099003|261026121527099003|261009223027099003|261026140227099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	ODMF10dLBABlPH0CfY5EfRj5NE8a8l5aXcELrQrOdZLAApHRJvpww9GYRwrOprsh1pCIU4BIwU+pNF7yKxKyCf18SzLkzo44U0brE+GJaD5LStMZleYpcfCrPmVo0Xg7Ja6iaQAn3IG4v067zWBdeBqEy3ACh8tc0b0RayaxnGwrm7zfIfBjf4r1Ual/JBqli4la2vq8yKigOHUofBj7TSDRcjNe+pyGm0Wpq5WbV41A5mx3daYd8X2vl+6rwOeuTmtB4gO0BzgQBwtX/MimkOtTuknVEUyzL5yRom+vzlNWa1QCOhC2RYTF/shggjaP8XNQHJ0zgYxRL9X2w3WS7MQpfydZF0m5gYT3DoNBqewDPRxjeWmRBf726Jkb00Li6+cOsSORg0foEQvmYMN4d5p6kU9Ycj27iqEmGVVXkXTFnyr1R8/WX1/1Wlt02s5eGLLvENB1fnkElin6m0sBNxhK34+CxVVvsLveXbFuxPclWv6WObz6Pl9vmaoomK0v0Os3wfFq4b+hwjFXnrH9l9EcDrT4PRH03dj3GGIjaX20V/QuoBnaCAJlCgIzJW4G43TPv6EGRPZm06e/T4fhBLkj3eNlr1MOHYNahvw6L6M8vEulefRt9DQv52tunAR4cIPhArOU50y6bbcmZcrFBO5Mdh9npBqgbrldS/SoE2U=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(19092799006)(1800799024)(23010399003)(376014)(366016)(4143699003)(11063799006)(56012099006)(18002099003)(22082099003)(10067099003)(261022075727099003)(261022105027099003)(261028144727099003)(261102124527099003)(261021121427099003)(261026121527099003)(261009223027099003)(261026140227099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?uRgZj5ZOxl6Zxyuc6jvQl3lMsFT12+I2kIHmKMynlm2xgwk98/JDCfkJ1tSN?=
 =?us-ascii?Q?FvtEU/16iIYoYaqFyP+M5NriP7V1i4Xf3mfCRgHxvpXgLHNibTHkfe/j+pR2?=
 =?us-ascii?Q?7lZuYLrg7CnipCCDWzAOFoEjBmMtNcN7y7NFSktJGTgw7+WR3IKOf7FolR2W?=
 =?us-ascii?Q?Fn74tlEUDAXUekBG4M5VI4Fv8uPyXqOjBXYb2PcaKi5Y/8W80fUqTthWBC98?=
 =?us-ascii?Q?RIZ2/hc/OObtGxpZLzoTXjymBmmSQufls7tf/+eQoNAHPk25sFVCau1hLco6?=
 =?us-ascii?Q?Ldl8DyAkkpI485W9Tj1xPVGU0B4DpZs8oxj+wvQ8PAEJweXMW7zkYY/GLvcE?=
 =?us-ascii?Q?GQ5xhw3U8oguxmc9ktGOpdMZYQWli3A+xperUTt2szeVxNOt7u1cIxYSYUHY?=
 =?us-ascii?Q?/WsRHCjpNBFBaeOsv2Ypx/I7LyPswJK2zHPUu8UUIvZTWf/71wq9FojYeFr1?=
 =?us-ascii?Q?BtH/NvOvtJNlG1/v//9xSGY6rleTAlqSxYfFHrOKuTNk6oLlyElQpLXj4Wko?=
 =?us-ascii?Q?8aNUBJDsRo7VWOcK3ab4RzTiP2XoFL2GODGFbEUvyp/Ss0csX4OpSI9MNAlw?=
 =?us-ascii?Q?hS5Nn6DXilk6eFXkbZAdfOQ0ceXnRuBy5kiHNFwozljP61r+YVShoQsm8u7h?=
 =?us-ascii?Q?NZQ4/eF8ZMiGrX6Npm1S61B8YET4gKMB0JhvW6PvA6Dp6udpF10gZeAmrxzS?=
 =?us-ascii?Q?Nh8ZcmDIKYRXsfPsyb5SEgeEabbLUDlNLfY9vyPs4l6b7lrQFrbD1MatBN/b?=
 =?us-ascii?Q?xpA6GsqdizSgmqNEsYDRGroIIDwSdi6OUYswJxYiQTGqW4++NSJX7vFMbn5Z?=
 =?us-ascii?Q?Eo1uVhbDvSwRZVyCEjTyo082xmgw/jg0TsKBUusb4jNLy0iZImB0AMY88zB+?=
 =?us-ascii?Q?pY1XyF+m6QXq/yMRrkR50fwMUaikJMCKR2nybkevSQFNamlJbk72bOjj8tir?=
 =?us-ascii?Q?fhpH/bWl9hMt6CVVrch+N4uJShOM1rMvw6kXrQB7iKV2mHZJXJ6L5GB5XalF?=
 =?us-ascii?Q?PX730+wahBsnXTQ8cgQDL2ayVvjKU+81/u33/xa+lL64pE0he13cRgU1kyLc?=
 =?us-ascii?Q?qxgPkJvL7h1OP4cDstq7m5H4YPWgbXZACM7Hq0tjGu/DpJrW3dk8IqnBLrCh?=
 =?us-ascii?Q?BpfJssTdoibfgb4DHbzpA4OYE/hRh81pueV6hiItzcMds6c9xBk7jms3SM8T?=
 =?us-ascii?Q?9K6hymEszmFbaCW+b5MINuOx4iisEwj0/VcpDIc7uVlmIxhTXGBQXACl2UzI?=
 =?us-ascii?Q?168Qd4DPBxDzZmyZJAqZdAWqw0n/FUbz1oEaMkRIhXkX+ZDa3Z55gWZ1U3Pe?=
 =?us-ascii?Q?tDiwnO3bfqe3Ix0oWYgoHIO1+kIwI15uCYVbvQGOM93VIk+fzeQ5VPsj9e6l?=
 =?us-ascii?Q?MvFil5u7nTkeNFcAKK4iYNlX9q0uSRDY/ig7aIMiVWY0KFvg5XspSOhRNFoB?=
 =?us-ascii?Q?Gh3ea3dx+sOZ8gY7ChVlRNIUBa8IviysGvNgnPxAsiQV4J9RHHmnryRnvx0C?=
 =?us-ascii?Q?/2XjsiLAQOceoC+KF4Jljzni0BsDgA9hORxTfrIKEnfUc/VAXjiyDfN+RZlh?=
 =?us-ascii?Q?pRHVEBubgAKCpD1mFYnh0D0kLw701OCrNCNTczAKS+y5JQ3wTsX9cLRfO+y9?=
 =?us-ascii?Q?TuiBN7Ajrl7rlcP66xetCpyMdklbSoTCuH6+zwoivj/1Gdydi7Raiztxoyga?=
 =?us-ascii?Q?feVYQtHocJGOEzRbcn2jx0Yc9HQefroFk1IgTl8fse/6CeQtuuoGOCgEqedL?=
 =?us-ascii?Q?5z7KOycQOgV5hrjqXFo/nvc0p5ZwDXiPXuO716VsU/7KE0VAAUhe?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 053fd5b0-1740-4db3-bd40-08df5ac9f0ce
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:39:08.5594
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tbnUQTfEm37NV/ZjOqr4sx5R8y6FEYHzVjZNo7yy0AD4tjBGY8vsTwDw50BFIREDfTbrGWpYhY0cnYk2P66+qOD03Cby2gBk8RCmdZUJ34Ghm1QWNb6Hjgpdrq2EAUPa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR6PR04MB534254

On Thu, Nov 19, 2026 at 02:22:41PM -0600, Wei Huang wrote:
> Extend the completion status block API with interruptible and
> non-interruptible timeout waits and raw flag access. These extensions
> will be used by the descriptor submission code added later. In the
> meanhile, keep existing CQ ownership and simple completion mode
> unchanged.
>
> Co-developed-by: Nathan Lynch <nathan.lynch@amd.com>
> Signed-off-by: Nathan Lynch <nathan.lynch@amd.com>
> Signed-off-by: Wei Huang <wei.huang2@amd.com>
> ---
>  drivers/dma/sdxi/completion.c | 37 ++++++++++++++++++++++++++++-------
>  drivers/dma/sdxi/completion.h |  4 ++++
>  2 files changed, 34 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/dma/sdxi/completion.c b/drivers/dma/sdxi/completion.c
> index dacd1cac6303..555a24c31341 100644
> --- a/drivers/dma/sdxi/completion.c
> +++ b/drivers/dma/sdxi/completion.c
> @@ -7,8 +7,10 @@
>  #include <kunit/visibility.h>
>  #include <linux/bitfield.h>
>  #include <linux/bitmap.h>
> +#include <linux/delay.h>
>  #include <linux/dma-mapping.h>
> -#include <linux/iopoll.h>
> +#include <linux/jiffies.h>
> +#include <linux/sched/signal.h>
>  #include <linux/slab.h>
>  #include <linux/spinlock.h>
>  #include <linux/wait.h>
> @@ -176,14 +178,35 @@ enum sdxi_completion_state sdxi_cst_blk_check(const struct sdxi_cst_blk *cst)
>
>  int sdxi_cst_blk_poll(const struct sdxi_cst_blk *cst)
>  {
> +	return sdxi_cst_blk_wait_timeout(cst, USEC_PER_SEC / USEC_PER_MSEC,
> +					 false);
> +}
> +
> +int sdxi_cst_blk_wait_timeout(const struct sdxi_cst_blk *cst,
> +			      unsigned int timeout_ms, bool interruptible)
> +{
> +	unsigned long deadline = 0;
>  	enum sdxi_completion_state state;
> -	int ret;
>
> -	ret = read_poll_timeout(sdxi_cst_blk_check, state,
> -				state != SDXI_COMPLETION_PENDING,
> -				10, USEC_PER_SEC, false, cst);
> -	if (ret)
> -		return ret;		/* -ETIMEDOUT */
> +	if (timeout_ms)
> +		deadline = jiffies + msecs_to_jiffies(timeout_ms);
> +
> +	for (;;) {
> +		state = sdxi_cst_blk_check(cst);
> +		if (state != SDXI_COMPLETION_PENDING)
> +			break;
> +		if (interruptible && signal_pending(current))
> +			return -ERESTARTSYS;

why not add signal_pending(current) check in above read_poll_timeout()

Frank
