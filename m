Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797352433;
	b=xm+7eVDih+cE3nqSEveZlNKPa/pMgBLdd2MuZrydXzyuzynJwRrN7YnCsexbqnYBvikt
	 Tet4sACtyqR3cbClC1X+jllzdW/SrGY7WbzOLZCVF5E7c4h3MNOVV9TWipo1QQaXFMMXD
	 xpPT5OJNgI7IF7+wV+BPLGSFCVjQ4Vyb4CjWELjaxOA/OoEAP4MfA7JPzlDsNyyXnkf7L
	 hy/CDuEB4oYgjJfPRzpcIZPL3QXJ0OuA66MXiO9DS1xgGPeS4JdxonfbFK2tQuTPVRiwN
	 ppa8wWhelm9C54656qvUYl+839tPzOtCRQ5EVFUNWVi5yWKKEVsoutaUXG7UfhY4lQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352433;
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
	bh=W/7+coRTezPuwbzmXAoliMqwm8woOgg5J1TBbhkLSPM=;
	b=S/HIFbxVHhYArgRgf6bOYvX3iHnObDyitukYJquvCwbL23uoyK9KdYKlWEkXlEHJlp1R
	 A5CBWlvqpDxvA8AY2TIwu6vMCgfi7X2WBv/R0bSA/zlD5Svk8bU7dolDOKMeCFAo298SS
	 XH2R38qWDcPgxF2C/3n1v166cjQYAJMtaTnG5eIUXPMHz5kscTcGDHAYVGTbVtTeT42P/
	 EYg3uduXJygomc6Da+f9EhyVHv3HFPtHWa5kV5VaX7pgRJVXmesoCzdkziO3qHsb2XYGk
	 23/Htr0VrTkT2Vy/CyM9QlmPOdk9/KdeFfK2mvMZ1sQWGvUSf2eXDLli602tedsJW4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Xq9Om1rE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.22
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010022.outbound.protection.outlook.com [52.101.84.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F4DE606A31D;
	Tue, 15 Dec 2026 16:33:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F4DE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Xq9Om1rE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dT3wfcp5pX0ns4rmlapdHewCZ8kJOWaajp51d+PYTfDNMYOivry0Sbxq0+XJMx2BWHZYm7SmEH9Dm8xfiR2V+tpBO/kA/lXraYktKnLomWwM0/8GBeqRUIpxDimj/hv1QVPOe9T6D20e3JRyo4BNzxQrb5MaBxyBcuyreGNGHWLVcOORhqdwDtXHQPgnZP4vBMYUxFuVhSA2HQ5vKcwTBTC142LvZZrXHuFvIhTwnb429c7yIFuCpp3FMT9OlwkFHkrBj+xhEQDIlvTMQQhCWWHJt0kgU8q7rPKHar1cTW4Jgy9uw/PEkrOVgrSxMEV9/m4yGDVWvQpFETq5PVmYhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W/7+coRTezPuwbzmXAoliMqwm8woOgg5J1TBbhkLSPM=;
 b=q1L733DInzJ0FldhzbAcMaVDHgRAghUgvl5VIQhB1sE3cCxiDhGQwjxkQpRH4g2RQYX2yQs86Ou17yl+0KybI3s75TEKZ2aRLb+nZKElVRuDk63N1Uym0+eLA83ig7VX4/AqyhTw9iIjsgPXOGm1+nUlZQpzj6l67eMlup87PQwAY7kvi6yi/jNSE+9Q7VBdxq+HcPsGuvq8GynTmZ41f5lzZxx5CeoRQDcUgG+SNmv9VAUcmGbMIFsoNw8dIfih/8r/sD6GqaooHzSfvWrLNdIa8GUgOCo/0eMYpEaDminw9H5tDFiOBnkQgH3YVQ2p/6n4QwvM7UV7I05eUGK/Rw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W/7+coRTezPuwbzmXAoliMqwm8woOgg5J1TBbhkLSPM=;
 b=Xq9Om1rEbmdKXKqfPYnDgdrI/qXnEME1pJ2OQ9JBl96coAYuj5zqA6qOGZSUxqnNbEL0yPblcubiEg96s3fKEuIag9tCR1X9MrERoQJIHeFfhrdCITs6h2a13fEnhCFaGIQCbJxoI3WKy0lL2p56AmZf0iVwtNm5/iCYxEtVraThNKZQQ7YA56KYPsPYtlQUSAOwtvCTIwVKvfhctUwUyhYNysnRvLbx8BTGzfB/2tfYsW6JBLHxvkwsp7bZx4wyjA4S1CQHJeKh2y+WhOkdp5OnBSub6KSWInAJR3Ks44eK/u9a/HyxKPcafMJ7pWuA/dEFKPWT0l/RiBiDWmp7dw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MA9PR04MB492009.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 16:33:50 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 16:33:49 +0000
Date: Tue, 15 Dec 2026 11:33:40 -0500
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
Subject: Re: [PATCH v1 03/44] dmaengine: sdxi: define SDXI hardware layouts
Message-ID: <ayFr5LX6WGPd-DlD@lizhi-Precision-Tower-5810>
References: <20261119202321.1734355-1-wei.huang2@amd.com>
 <20261119202321.1734355-4-wei.huang2@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119202321.1734355-4-wei.huang2@amd.com>
X-ClientProxiedBy: PH2PEPF00003852.namprd17.prod.outlook.com
 (2603:10b6:518:1::77) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MA9PR04MB492009:EE_
X-MS-PublicTrafficType: Email
client-request-id: a35ec55b-2ff1-4a90-af5c-9091eb716d18
request-id: 86e34dae-0dc9-4ed0-52ba-08df5ac932d6
X-MS-Office365-Filtering-Correlation-Id: 86e34dae-0dc9-4ed0-52ba-08df5ac932d6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|23010399003|376014|366016|19092799006|18002099003|22082099003|10067099003|261026121527099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	TMalKUCXtkxWLGawqBMWe1rdGUWzCcPcIoxwjcyVSZB5ri8WU7FXZaEP2sTToZpwEWl93hRdENi3i6iaLyn8goO5OGe+TQkxxz39j6g0BJMVYNQ+lt/hfvoaPP5YavnkiF6UPQ83VSeTfrIpwS/ZPxYSb5X00btKR00m9pvl5AucLOeVWHLyxHuYHfv9dpqZ8BS/hvqhtfAh0LBu51OGEq9OZNhDBpbSBxUv5k48gcoJQW5xitvCw7Asi7cW9wqwafy6L51uJ/5kHPzqub4MiCL55DYOOgBJIHDmBDEcgA+tg4Io2NldKITpsdQJ1OP3rtoHLA7Fe4AjOSsV+y0CedIzRwvtjQq5pK8CSISQ5QlEsNND4WyV+qBIIxN11m1112sbCCfMDoyhwwYW/S780RN9nXQYf/kAKvcKDO1gZCOCvkp4N8YAm2uEAYN2z1lIGeMY92JUqbVCaPEFI8k4Rt1XsU2uHK+ZHXh1pRsFDwGD5ArcwPi7AQFXmzEecKaWvT6TdJznc43cU9vO9UP95FR3u4F4Y1TchzzyeRCeC0Wi0s2jP660qBetmSgl+e3w5Rwlg+GAxPRJK/MjkF7+CpbztXomMMPH95GDB4sKFR2NvqNeVHMW+v+QcmCwTMZ1pVMowiZN4fV9tTVZitQNyPPjsxLyTVfmCvYQWI1Wprc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(23010399003)(376014)(366016)(19092799006)(18002099003)(22082099003)(10067099003)(261026121527099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?EANnZ0gCZmlBzNHDRNWhwihnaMd0ygZLzxpIUc/PXymLQwzqgqwNgKOR86Jl?=
 =?us-ascii?Q?R8Hh1FQwyViLB85KZ0wq973g0N5LT5duldZf3k9JEi3zHuQL5lvsizd6CY+9?=
 =?us-ascii?Q?0Ze6NugzwozIq4+kU4gFNV13k7E2anP23v3lxUs42lgi2LTIjataOvNFDkci?=
 =?us-ascii?Q?6geytxbhu1ZNlKPkevSm98te8L9KgPLy+9i/4B5Zf1VPlQlWEogdKKxr/bCb?=
 =?us-ascii?Q?5r8SasmcYzSTnH52xyEDRoWuHO9nhT1EuW7w5ybJVEUwwPPNQhbVOHCtxKW2?=
 =?us-ascii?Q?ue7BK8lqgJ7RWi7RrfxNUCuHy0jIBYlJ2n0vnpZ72glFuGpqslneFDdp8nAJ?=
 =?us-ascii?Q?nquCAOm6R+Xp1NskL2UyFBiVSHJMoDCERIUFzWYB2P64ULtat2Lybpa6/xY2?=
 =?us-ascii?Q?TlmW4owrC5Ly/sUuJ6gArePeobgB9AS+wmiBpleskBfWWs6XMngun5g14kh5?=
 =?us-ascii?Q?Cu2g6KQ1Lh/AHAFCjht89C66CpRFbaQF2nhOPih9JiXF9lYb7lvx5R7eaVwC?=
 =?us-ascii?Q?1qr27Stxb0dlvThPmPd2lOTsKQOU6bBTN6SvlpLJchyhfDRE8oR7IsVzamb3?=
 =?us-ascii?Q?/LnKe9vsESxye1ocMZJuLgzThn6nue9BQdMqCELLl9dtPy+GTF0o5UGEzMwv?=
 =?us-ascii?Q?PcnO3gR2oNjryNsXSu8weTZGJUWFp2awFSM7TOEf2qNAa3xdfayxEQxKRKct?=
 =?us-ascii?Q?QcAu0codA/DHMvqQvv5Nqd7JGPiDfy7mJz0Qfr7vqYpM5Djwv8AUgO68Biun?=
 =?us-ascii?Q?20a7TrBQIXW/kOf7hGmwszxxOjNRBSpjEUaUYRwA8crgBCDdrp+aUh/rpU+U?=
 =?us-ascii?Q?S3CQPc0M1X7P2bqu771U6f8gqdygHAeshoLP/8ySBgCgZ0nGcH2d/cfgY9D9?=
 =?us-ascii?Q?rClRUMYe6AkjqMB1IBl+9F/j2vyvhLO0JWIwtXaoUVKc7V1WUZOg8GLFQB25?=
 =?us-ascii?Q?f6g0dbAgLpqrsXZ1HrS6O/ah3J7QIf0q6meXAphpRFI9P4wNGInL+HrMVeK1?=
 =?us-ascii?Q?bc1t4O9Ac7QS0iaofEbESvxHulK7H1z9+VOnALCqx5g7btBYJvk0pBnigavH?=
 =?us-ascii?Q?BINoNFCd6+KF/XM9bnm4fNK6YH5Wx1nZbjUQaTvOjeiYSlORqlfu/rvNovsv?=
 =?us-ascii?Q?hdqjzVpIJGbxEx+Uqc2/84vAiJPL0ndTCRh8bbATc6hfV4tloZKLwVWP4f47?=
 =?us-ascii?Q?Q7F102N5EqTlI2zGO6UgucjKnmbT2EmAqqkXoyCCHEv//hGC5QH5f6Ld0c2l?=
 =?us-ascii?Q?0ii2072PT6306SYr1V6AOfbwtTh+p1Gn5MOBKOp+oKmjzqBOsA+hTu2OPQ93?=
 =?us-ascii?Q?kSZhuZHA1lNSvMNHRlIgEV4omrAYltOjnPUfhZOmEdQts1kcunQg+U5totcl?=
 =?us-ascii?Q?PIoAw1kC88SU46A1IPtVBEcfq59c697HSOGmZfSAoCbN0cteQKp2JhwRu6rf?=
 =?us-ascii?Q?JSUGc0IphknSG6zgLEw7CSubZNhSvo97kCeWqiENZiixjnU2JAI8UNEv9Mk+?=
 =?us-ascii?Q?v5Y7JQxemT2DSWxpJ98mRBrmc0EpluAAak4gqAS1oQ79zI2ahzXujkwYMbVp?=
 =?us-ascii?Q?lwS6SvMchLOpfZYcdG2QNiBdJ2Q1qZtF6ly1O5Xe4R1zK+My/XT+JkTMz2YN?=
 =?us-ascii?Q?TZkTWV48Hx+jeL5QtIFdLDCD+SI6j6kfFg6xn9yuWHNU449abbEmC2hBQ6/X?=
 =?us-ascii?Q?TVueuhGkUkr/Fu5Giia1oea5tCr3rv/ZYfM2ZFyWdonrOMddP8Wl7OprTv1B?=
 =?us-ascii?Q?uXId+f+nY9mUlKJw7qCZe5suYFSW+4zjeqvF9OmlMm1tzw4JIZtn?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 86e34dae-0dc9-4ed0-52ba-08df5ac932d6
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:33:49.8873
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kEOQoV/jEnmnGkaL+jYfQsDBB3Xc+9e/Z7eDl7oc9R7g9FxB8DSSpukocV6rJI8D0wRbsn0mWszw1OHkcEBRdKiQdW30rQl+5oi9JoGTS6Bd8rG1gPw893+XtkhHjVN8
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA9PR04MB492009

On Thu, Nov 19, 2026 at 02:22:39PM -0600, Wei Huang wrote:
> Add the RKey and error-log entry formats, AKey fields, operation-group
> masks, and AdminGrp descriptor layouts needed by the native SDXI
> interface. Preserve the existing type names, alignment, and completion
> definitions. No functional change is introduced.
>
> Co-developed-by: Nathan Lynch <nathan.lynch@amd.com>
> Signed-off-by: Nathan Lynch <nathan.lynch@amd.com>
> Signed-off-by: Wei Huang <wei.huang2@amd.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/sdxi/hw.h | 80 +++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 80 insertions(+)
>
> diff --git a/drivers/dma/sdxi/hw.h b/drivers/dma/sdxi/hw.h
> index 71579eb3ac26..6f294f9b6637 100644
> --- a/drivers/dma/sdxi/hw.h
> +++ b/drivers/dma/sdxi/hw.h
> @@ -45,6 +45,13 @@ struct sdxi_cxt_L1_ent {
>  #define SDXI_CXT_L1_ENT_PASID          GENMASK(19, 0)
>  #define SDXI_CXT_L1_ENT_MAX_BUFFER     GENMASK(23, 20)
>  	__le32 opb_000_enb;
> +#define SDXI_OPB_000_ADMIN             BIT(2)
> +#define SDXI_OPB_000_ATOMIC_FULL       BIT(3)
> +#define SDXI_OPB_000_INTR              BIT(4)
> +#define SDXI_OPB_000_ATOMIC_MIN        BIT(5)
> +#define SDXI_OPB_000_ATOMIC            (SDXI_OPB_000_ATOMIC_FULL | \
> +					SDXI_OPB_000_ATOMIC_MIN)
> +#define SDXI_OPB_000_DISC_MASK         GENMASK(31, 6)
>  	__u8 rsvd_0[8];
>  } __packed __aligned(32);
>  static_assert(sizeof(struct sdxi_cxt_L1_ent) == 32);
> @@ -100,9 +107,14 @@ struct sdxi_akey_ent {
>  	__le16 intr_num;
>  #define SDXI_AKEY_ENT_VL BIT(0)
>  #define SDXI_AKEY_ENT_IV BIT(1)
> +#define SDXI_AKEY_ENT_PV BIT(2)
> +#define SDXI_AKEY_ENT_STE BIT(3)
>  #define SDXI_AKEY_ENT_INTR_NUM GENMASK(14, 4)
>  	__le16 tgt_sfunc;
>  	__le32 pasid;
> +#define SDXI_AKEY_ENT_PASID GENMASK(19, 0)
> +#define SDXI_AKEY_ENT_PR    BIT(29)
> +#define SDXI_AKEY_ENT_PH    GENMASK(31, 30)
>  	__le16 stag;
>  	__u8   rsvd_0[2];
>  	__le16 rkey;
> @@ -110,6 +122,37 @@ struct sdxi_akey_ent {
>  } __packed __aligned(16);
>  static_assert(sizeof(struct sdxi_akey_ent) == 16);
>
> +/* SDXI 1.0 Table 3-8: RKey Table Entry (RKEY_ENT) */
> +struct sdxi_rkey_ent {
> +	__le16 intr_num;
> +#define SDXI_RKEY_ENT_VL BIT(0)
> +#define SDXI_RKEY_ENT_IV BIT(1)
> +#define SDXI_RKEY_ENT_PV BIT(2)
> +#define SDXI_RKEY_ENT_STE BIT(3)
> +#define SDXI_RKEY_ENT_INTR_NUM GENMASK(14, 4)
> +	__le16 req_sfunc;
> +	__le32 pasid;
> +#define SDXI_RKEY_ENT_PASID GENMASK(19, 0)
> +#define SDXI_RKEY_ENT_PR    BIT(29)
> +#define SDXI_RKEY_ENT_PH    GENMASK(31, 30)
> +	__le16 stag;
> +	__u8 rsvd_0[6];
> +} __packed __aligned(16);
> +static_assert(sizeof(struct sdxi_rkey_ent) == 16);
> +
> +/* SDXI 1.0 Table 3-9: Error Log Header Entry (ERRLOG_HD_ENT) */
> +struct sdxi_errlog_hd_ent {
> +	__le32 opcode;
> +	__le16 misc0;
> +	__le16 cxt_num;
> +	__le64 dsc_index;
> +	__u8 rsvd_0[28];
> +	__le16 err_class;
> +	__u8 rsvd_1[2];
> +	__le32 vendor[4];
> +} __packed __aligned(64);
> +static_assert(sizeof(struct sdxi_errlog_hd_ent) == 64);
> +
>  /* SDXI 1.0 Table 6-4: CST_BLK (Completion Status Block) */
>  struct sdxi_cst_blk {
>  	__le64 signal;
> @@ -141,7 +184,9 @@ struct sdxi_desc {
>  #define SDXI_DSC_VL  BIT(0)
>  #define SDXI_DSC_SE  BIT(1)
>  #define SDXI_DSC_FE  BIT(2)
> +#define SDXI_DSC_CH  BIT(3)
>  #define SDXI_DSC_CSR BIT(4)
> +#define SDXI_DSC_RB  BIT(5)
>  #define SDXI_DSC_SUBTYPE GENMASK(15, 8)
>  #define SDXI_DSC_TYPE    GENMASK(26, 16)
>
> @@ -227,6 +272,38 @@ struct sdxi_desc {
>  /* For use with sync.cflags */
>  #define SDXI_DSC_SYNC_FLT GENMASK(2, 0)
>
> +		/* SDXI 1.0 Table 6-19: DSC_AKEY_UPD Descriptor Format */
> +		define_sdxi_dsc(sdxi_dsc_akey_upd, akey_upd,
> +				__u8 rsvd_0;
> +				__u8 vflags;
> +				__le16 vf_num;
> +				__le16 cxt_start;
> +				__le16 cxt_end;
> +				__le16 akey_start;
> +				__le16 akey_end;
> +				__u8 rsvd_1[40];
> +		);
> +
> +		/* SDXI 1.0 Table 6-23: DSC_RKEY_UPD Descriptor Format */
> +		define_sdxi_dsc(sdxi_dsc_rkey_upd, rkey_upd,
> +				__u8 rsvd_0;
> +				__u8 vflags;
> +				__le16 vf_num;
> +				__u8 rsvd_1[4];
> +				__le16 rkey_start;
> +				__le16 rkey_end;
> +				__u8 rsvd_2[40];
> +		);
> +
> +		/* SDXI 1.1 Table 6-27: DSC_DISC Descriptor Format */
> +		define_sdxi_dsc(sdxi_dsc_disc, disc,
> +				__le16 index_start;
> +				__le16 index_end;
> +				__u8 rsvd_0[8];
> +				__le64 addr;
> +				__u8 rsvd_1[32];
> +		);
> +
>  #undef define_sdxi_dsc
>  	};
>  } __packed __aligned(64);
> @@ -249,9 +326,12 @@ enum sdxi_dsc_subtype {
>
>  	/* Administrative */
>  	SDXI_DSC_OP_SUBTYPE_CXT_UPD      = 0x01,
> +	SDXI_DSC_OP_SUBTYPE_AKEY_UPD     = 0x02,
>  	SDXI_DSC_OP_SUBTYPE_CXT_START_NM = 0x03,
>  	SDXI_DSC_OP_SUBTYPE_CXT_STOP     = 0x04,
>  	SDXI_DSC_OP_SUBTYPE_SYNC         = 0x06,
> +	SDXI_DSC_OP_SUBTYPE_RKEY_UPD     = 0x07,
> +	SDXI_DSC_OP_SUBTYPE_DISC         = 0x09,
>  };
>
>  #endif /* DMA_SDXI_HW_H */
> --
> 2.56.1
>
