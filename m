Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797353318;
	b=ykyN81k86md0FbpBHN5g1IHt5u3WTdtHh8laCbBArtbmDVfJJUUtCanUcT8nXk5g0qKH
	 i9dsGBcNNkWDNou9XrlOhY2/JL6JWHiPAqXJCHUevYpk4lzilOUSvD/ZDawjFWYD7vb1F
	 rMUbIO9uZq6v+mulIyo2QaBtKZ0NjdQsWLzmewPEX4lxL1i7rofEsnnIaTBHtiN8ug8XD
	 xr5nwLfSB7EAgVcfYJvaw2CmgcJUb+PGrDaUkP8cnn6lug4xj00SrOCAmcNjeJabhuxYK
	 gObgwlBQ99QeCob7fa6LwlIcjMMa3ONtS5Wyu7L6vR1me2KRD/cH+9gVwtLJS/S0Nbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353318;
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
	bh=AB7gJTOuHKsmhH8Qxd92sQ6jBIRL4HlJgUbvGSzDbIM=;
	b=jgPK4LjA3DE86vk9toiSD3Tt3afO3JXGEe2d3fBMJkHWBlDq88lHb/LTRZzR06sbty6T
	 hj/ivIsECbUmlXTH9O9VLjwBzlt/erePfWIBgjkS0bEmNjSbZE2ctJyCA0Mj89f7m0OvS
	 BNeSLy/jWD5XXvMgkx6BYKcCTsL3ENLvTXKQ6184qknYMRysrMagBbG3KzhyFc2hJdaSA
	 I46O8Dt1muRT+73P0x5R8XDB42S1pJnbb72EyiWWk+UuBY1A/CsAV4X6i8+aacvo1Zk4/
	 23MS4oVVtsQmznU2DnujOrZ0ahz2hEwfhPsA74UhnkMzdSZhUHu9RwxbEbuqIXICg6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="C/8SzTte";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.23
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013023.outbound.protection.outlook.com [52.101.83.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2032D606A31D;
	Tue, 15 Dec 2026 16:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2032D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=C/8SzTte
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hr5Ba/ttuuw9BXANzfdKzDm62x9hmREpxWPHpOOlYWHcjiWPDzGIleBIak0zkOe3dMRcNOcT2XK9UY6Gwllpl1sOG4NzJzNS3sGZEltLGqAP3OhrVd2AB8GGdtmuJh9AcDe1x5evxWsQwNcarKkyJ4OamrgjfvNc+L6QsMRcs6Pi9LUN8aJDRNUxCT/ZCqUJq09YrH8vrDC2QXYdw6ZODqP/lwW5R0dsxmK1ZuLGAUG1ypgnZQrbjB8HLnJcmcNQGtI84ypYNOES+CQ2DxhmbsBp166jf6EzubXDHtBvO4YEgpIBOhUKg5Up0/wxjjdlOq6tTM+9jLw2QvR2bkqJTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AB7gJTOuHKsmhH8Qxd92sQ6jBIRL4HlJgUbvGSzDbIM=;
 b=VQOeUgPeFzEHx0xNNIiecVFg3vkrqezu3E+mB4I3rXaWnX0CNC7dRA+8vgBHQEeOk9Gqm8c8nXFz+eJ+14DRe0gWCc6xbDzKzqNMQRH5CSDQ7dnonPuPnhD4vjbEu8AT7j0jM0xIa40fwulI1o/JwkAy48gCbRwlrTYhg2SDJd9Z8yM592w/JcvOKBfNKosG5P8BFlnVb1JAdvkEtdltgmAumM/xM1Eix/zod9eBNtCmq87R1tE9nRmxYbdxyP5bfq+v5LkGuZyQNVh7BIv0mcdDFNQsJV4d7egUxcqm5DxEXORE+K/2W6Od1kiWUhWz6M4tPxzl87p7uvHXkogwLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AB7gJTOuHKsmhH8Qxd92sQ6jBIRL4HlJgUbvGSzDbIM=;
 b=C/8SzTtemOU6Smd5bxDS6f5mjsAnYND5crAphbDxhNYOls6B8uAvqCPvvKF/pHmkE7JeLVR2BrfZKeGwLdVFXvgN3a/IRXkKKi52oxRvfwpVSxmKyXIRT/pKvSj0BmJNwUlW2bx5mlDoduvCaShUVegxrvC/hbfF1u3FZnZG28WjwVODX8Aspu3VAzHJIP8CWG5jtA/fotLSz3eQ+K6HNU57cdWSTbSzgZbGHkp5U9jhg7/2JMYumVlXbIMUuhTlfJ9uFfo2b257IL6FQmPpwwpUudhI7HnJPmJ4+VxFqlmf34UQtSo5U0BPj5V1vqeqcnyrshpshl2aWXUx9JNXmA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM0PR04MB6834.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 16:48:33 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 16:48:33 +0000
Date: Tue, 15 Dec 2026 11:48:23 -0500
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
Subject: Re: [PATCH v1 07/44] dmaengine: sdxi: implement synchronous admin
 operations
Message-ID: <ayFvV_7U_00k8z5F@lizhi-Precision-Tower-5810>
References: <20261119202321.1734355-1-wei.huang2@amd.com>
 <20261119202321.1734355-8-wei.huang2@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119202321.1734355-8-wei.huang2@amd.com>
X-ClientProxiedBy: SJ0P220CA0030.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:41b::6) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM0PR04MB6834:EE_
X-MS-PublicTrafficType: Email
client-request-id: b85751fd-154a-4c60-aa6f-71e204b8b38f
request-id: 4d4bae44-f37c-42b8-9322-08df5acb415c
X-MS-Office365-Filtering-Correlation-Id: 4d4bae44-f37c-42b8-9322-08df5acb415c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|7416014|1800799024|366016|23010399003|56012099006|4143699003|11063799006|6133799003|261009223027099003|22082099003|18002099003|261102123227099003|261022075727099003|261022105027099003|261028144727099003|261021123027099003|261102130727099003|261021121427099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	a9KpMkp/VyWNMruHtR2i0Dj9Mq9OTckVY9L7ZolsFEeuy3Ij2FzZYiVgxwYqUjwRE2xTMry8MS7ibADbmYhZMJVGxqmcGyEhPjhoE742JvtEypg+hlrKa9tsQe+a+umufb1Zx9CVlimkpy9FhfLaHM7BrVnehTU4Yn7ahR/E5KzWYmBBJ+drj+BqsxIb/W3weD+eLt5pST8IGNw/k6DcGvr4UlXO/ytMPrTOVowx9u7RhY3bMffAwCrOEzOs3xm0Vf3b0A0dOmjL1SYK1EDT0gSbPLCnLf5WuOuewBYY0o4brv8HgvBQkCVBN389rTJPUzD7l3EnMGjTnwjDl4pkFv2i6M2Wn1l9ALtAR28wFRqjrjvQsPFeLalSt1Amb8BRxnoD9Sre222iePikYIShXxVPZlsiXP6Sns2wkAugzG3/kp0FMVt1vIv24ucGjkJkH+RiaoQaYxaSbvzvjezcOkWmvJx6/mFqyifn9b4DMBJrWbFNpmkp2vUKW1xO8AkcgNzBHgxjN+GX9Adx2xWof2TxMmgSd8+2sqmY/83ClAe//8aeDOsy91mmzpgQQ59cb0xth1CSiB0d6FB+i7cx9xCOOzeoSjQ6QFvPkeAZVTDS01FR5P1Ox8kXqIsRsyUbUCSw0G/tDLL7/uaIdaMo43U2L7sAf5ffb7Dcxdb5Ybc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(1800799024)(366016)(23010399003)(56012099006)(4143699003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021123027099003)(261102130727099003)(261021121427099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?KUqROC0Oqnpch7IHSWMvL8Mv6ZxDw14LpU/Yz8mxgpTBrDFLBMu6xzcceZTh?=
 =?us-ascii?Q?E9Aae4csANrBpAWFBQjfgROfRnyR0094uooFki1bCsFyRXpEyzZzrSp5w4xu?=
 =?us-ascii?Q?pHzTL5K5NLGbEdbdiVZbZQp8S2zc1FxlZZHhepTlUl9/DAYhSbT/cmW2MXiR?=
 =?us-ascii?Q?WKzNXuzXIsMSpVbkUUMZkH+u57A+1B/BSZZQV0Jec5rkMk3hhGQcwOSlHrpU?=
 =?us-ascii?Q?yGnwXssorJRMlaCrMb5qf9z+7/ieB9KXM9trenEPhN1Ns4wCMjTMdEvFoZsB?=
 =?us-ascii?Q?xG+sXAK8Yori2x9nubfjC+sw96dmzahg1kgIvg3PwHW2yZADWw8UQXuN03jQ?=
 =?us-ascii?Q?58eyccdyJMjJoqoN+UtH2b7SgQ0s1ruyhbfHtUiMsPtTS9of+L7sn8hBeljq?=
 =?us-ascii?Q?LCJ+XMduvGaUAFtDsV2xB10OmE0YMvYAeYMUKfw02mZtYBZrLcfPielgbYnN?=
 =?us-ascii?Q?BdYmoKWemmdycL0emULVzqMWxOVahaKhBX5tvJC6V+h4j/eBQh7kDIrSsQpm?=
 =?us-ascii?Q?WPNLuOhaMEYXvA+Hf/D2q85arQH1ZDvoaigDUMtYOe7W0b7nEUpepmZ+S3Wu?=
 =?us-ascii?Q?DZt1ftv2KzohQC4FitEKlbVF+cCbI66VTjQCYooUp6D+SYm9za9V/XxZ86Mo?=
 =?us-ascii?Q?2B8E8z4vjJhX8EoTMEwBQQDoKpk1giPqZG1Ue/qqDS6jdPoKWdPXYQ+dBbEx?=
 =?us-ascii?Q?aoD84tXoWSEYIc2ym/IzOqJ4Uq+SIFUrxbA66vExHnPnHwjU+DhkSaA0J8Bn?=
 =?us-ascii?Q?YNLa6C5BEcK1gduQLp9cezejd+/5bq7TnTz6lKC4lfXUoAIknqWeVda62Bt3?=
 =?us-ascii?Q?s8LzC2Y+N32Hj7EpgfCgCd4lI+ipL0AIumP9Ls/KWaHqc8DB8Ek5WQRHkc/P?=
 =?us-ascii?Q?qjQyJuvMDs4w19WbAxD/soJU9vGEYpRHPAqy5cJy7EF6igby1Yf+yE69zhtM?=
 =?us-ascii?Q?2spgOJuHLtG7JAKQuuzyCxUj9DEmMpJCb4jVa5j8Lm9o8bouCpzKo+CZoexp?=
 =?us-ascii?Q?YFTsqziEqIXy4NMvO7MfPFBCcwz2uTf81YfQwZapJ5zCH4IO5DYMPo8QeMbo?=
 =?us-ascii?Q?DWrBMhkC+MA/2GEZ1bD6QGhlLBezyQRvcY5iiIh3xHwKiAsWNQ4YOUBIMAJ7?=
 =?us-ascii?Q?5kM2gxBwIJZTawvjqDRNfn3EkmF3p5K7mT2tALUHptKkkgmhoRlCOfLob3Es?=
 =?us-ascii?Q?4h9DbAIl2lUoZwIi6Lt2aDqll9jYebLTxRPBW4PQMJ3bqDyKc/9DgM3yfCkP?=
 =?us-ascii?Q?qevv6MNo2rHO23xpRm4iSXoZKCX+L9docuY3JkPwCR83De3ydZIJu73yZgzj?=
 =?us-ascii?Q?aFTn99q7O5fManODoyPr3vDkJ9I157AgQKFIpEL7JSpcfVb/hTXXamL8Zwwd?=
 =?us-ascii?Q?1hySajQnNoIJik9uwOyA/re3ni+lJy+LrSDoVjZTnhTvqv8t1dO64nxTL6L6?=
 =?us-ascii?Q?MUIJcPD+gmibQvRRRnmwq4ol3wKuXWx0t5abHO2lP44GlXCWCKJvMA0WdZiO?=
 =?us-ascii?Q?WV8oxNKOzRxYPJ2sFEJWH8eY9IS1q5tTrQf9EHR+oPm2zYj6vkTfgwzWEFBa?=
 =?us-ascii?Q?lHoWmUrAkYS8tyzBwHCD5wsBtMgCPgeXda6vSO6snSlzU8y9jEHYWyj7mgjA?=
 =?us-ascii?Q?2VBKZfhSMc8eADvPJvRLkMhYNIqlXW1vzBY3kzaFgjQtlI0xDr6AAEotxnv0?=
 =?us-ascii?Q?4xFhdbo36k2F5WMvT1egJwuovf0suR6ydwhvwQu202rxgNIWt6239CjmFgvF?=
 =?us-ascii?Q?LKnHpeJyEMIDVsRMN+cCOuyllPhwzAlPAI+iV/vXtm0YbQlivrj3?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d4bae44-f37c-42b8-9322-08df5acb415c
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:48:33.3375
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xC3ZP+HOee/0mojKBpZF2OiM3MszAW0JQBuLvjHRmAI6PakOaK3VFfaO23AchfZAjLEI5PxSRCkmPemL2h3EEj1ycQt0BBLJWjVYezuXNt6ACbIo2muhxUMbRbEgC+3k
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB6834

On Thu, Nov 19, 2026 at 02:22:43PM -0600, Wei Huang wrote:
> Move context start and stop submission out of existing context
> management code into new admin management files,

Use seperate patch for such movement and use -M -C to create patch

Frank

> and build the final
> AdminGrp helper layer on the existing submission queue and completion
> queue. Implement AKey and RKey sync helpers as part of AdminGrp. To
> support vendor modules that will be introduced later, a discovery
> operations plus a generic exported descriptor path are also added.
>
> Co-developed-by: Nathan Lynch <nathan.lynch@amd.com>
> Signed-off-by: Nathan Lynch <nathan.lynch@amd.com>
> Signed-off-by: Wei Huang <wei.huang2@amd.com>
> ---
>  drivers/dma/sdxi/Makefile  |   1 +
>  drivers/dma/sdxi/admin.c   | 281 +++++++++++++++++++++++++++++++++++++
>  drivers/dma/sdxi/admin.h   |  45 ++++++
>  drivers/dma/sdxi/context.c | 136 +-----------------
>  drivers/dma/sdxi/context.h |  13 --
>  drivers/dma/sdxi/device.c  |  33 +++++
>  drivers/dma/sdxi/dma.c     |  22 ++-
>  drivers/dma/sdxi/pci.c     |  16 +++
>  drivers/dma/sdxi/sdxi.h    |   8 ++
>  9 files changed, 402 insertions(+), 153 deletions(-)
>  create mode 100644 drivers/dma/sdxi/admin.c
>  create mode 100644 drivers/dma/sdxi/admin.h
>
> diff --git a/drivers/dma/sdxi/Makefile b/drivers/dma/sdxi/Makefile
> index 3a1d36997b44..bddd1278096c 100644
> --- a/drivers/dma/sdxi/Makefile
> +++ b/drivers/dma/sdxi/Makefile
> @@ -1,6 +1,7 @@
>  # SPDX-License-Identifier: GPL-2.0
>  obj-$(CONFIG_SDXI_CORE) += sdxi-core.o
>  sdxi-core-y := \
> +	admin.o       \
>  	completion.o  \
>  	context.o     \
>  	descriptor.o  \
> diff --git a/drivers/dma/sdxi/admin.c b/drivers/dma/sdxi/admin.c
> new file mode 100644
> index 000000000000..ed3890de8cc1
> --- /dev/null
> +++ b/drivers/dma/sdxi/admin.c
> @@ -0,0 +1,281 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * SDXI administrative command submission.
> + *
> + * Copyright Advanced Micro Devices, Inc.
> + */
> +
> +#include <linux/export.h>
> +#include <linux/kernel.h>
> +#include <linux/types.h>
> +
> +#include "admin.h"
> +#include "completion.h"
> +#include "descriptor.h"
> +#include "ring.h"
> +
> +#define SDXI_ADMIN_DEFAULT_TIMEOUT_MS	5000U
> +#define SDXI_ADMIN_DRAIN_TIMEOUT_MS	1000U
> +
> +static int sdxi_adm_submit(struct sdxi_cxt *adm,
> +			   const struct sdxi_desc *descs, size_t nr_descs,
> +			   unsigned int timeout_ms, u32 *cst_flags,
> +			   bool interruptible)
> +{
> +	struct sdxi_ring_resv resv;
> +	struct sdxi_completion comp;
> +	struct sdxi_slot slot;
> +	bool completed = false;
> +	int wait_ret;
> +	size_t i;
> +	int ret;
> +
> +	if (!adm || !sdxi_cxt_is_admin(adm) || !adm->ring_state)
> +		return -ENODEV;
> +	if (!nr_descs)
> +		return -EINVAL;
> +
> +	/* Keep reservations from becoming visible before they are populated. */
> +	mutex_lock(&adm->sdxi->admin_lock);

use guard()

> +	if (adm->sdxi->admin_dead) {
> +		ret = -EIO;
> +		goto out_unlock;
> +	}
> +	ret = sdxi_cst_pool_get_wait(adm->cst_pool, &comp);
> +	if (ret)
> +		goto out_unlock;
> +	ret = sdxi_ring_reserve(adm->ring_state, nr_descs, &resv);
> +	if (ret) {
> +		sdxi_cst_pool_put(adm->cst_pool, comp.cst_blk);
> +		goto out_unlock;
> +	}
> +
> +	for (i = 0; i < nr_descs; i++) {
> +		slot = sdxi_ring_resv_slot(&resv, i);
> +		*sdxi_slot_desc(slot) = descs[i];
> +		if (i + 1 == nr_descs)
> +			sdxi_cxt_submit(adm, slot, &comp, SDXI_CXT_SUBMIT_KICK);
> +		else
> +			sdxi_cxt_submit(adm, slot, NULL, 0);
> +	}
> +
> +	ret = sdxi_cst_blk_wait_timeout(comp.cst_blk, timeout_ms, interruptible);
> +	if (ret == -ETIMEDOUT || ret == -ERESTARTSYS) {
> +		/*
> +		 * The descriptor can still access caller-owned DMA memory after
> +		 * a timed or interrupted wait. Drain it before returning so the
> +		 * caller can safely release any associated mappings.
> +		 */
> +		wait_ret = sdxi_cst_blk_wait_timeout(comp.cst_blk,
> +						 SDXI_ADMIN_DRAIN_TIMEOUT_MS,
> +						 false);
> +		if (wait_ret == 0 || wait_ret == -EIO) {
> +			completed = true;
> +			if (cst_flags)
> +				*cst_flags = sdxi_cst_blk_flags(comp.cst_blk);
> +		}
> +		if (wait_ret == -ETIMEDOUT) {
> +			adm->sdxi->admin_dead = true;
> +			dev_err(adm->sdxi->dev,
> +				"admin command did not drain; quiescing function\n");
> +			sdxi_dev_force_quiesce(adm->sdxi);
> +		}
> +	}
> +	if (!ret || ret == -EIO) {
> +		completed = true;
> +		if (cst_flags)
> +			*cst_flags = sdxi_cst_blk_flags(comp.cst_blk);
> +	}
> +	if (completed)
> +		sdxi_cst_pool_put(adm->cst_pool, comp.cst_blk);
> +	sdxi_ring_wake_up(adm->ring_state);
> +
> +out_unlock:
> +	mutex_unlock(&adm->sdxi->admin_lock);
> +	return ret;
> +}
> +
> +int sdxi_adm_update_cxt(struct sdxi_cxt *cxt)
> +{
> +	struct sdxi_desc descs[2] = {};
> +	int ret;
> +
> +	if (!cxt || sdxi_cxt_is_admin(cxt))
> +		return -EINVAL;
> +
> +	ret = sdxi_encode_cxt_upd(&descs[0], &(const struct sdxi_cxt_upd) {
> +			.level = SDXI_CXT_UPD_LVL_L1,
> +			.range = sdxi_cxt_range_single(cxt->id),
> +		});
> +	if (ret)
> +		return ret;
> +
> +	ret = sdxi_encode_sync(&descs[1], &(const struct sdxi_sync) {
> +			.filter = SDXI_SYNC_FLT_CXT,
> +			.range = sdxi_cxt_range_single(cxt->id),
> +		});
> +	if (ret)
> +		return ret;
> +
> +	return sdxi_adm_submit(to_admin_cxt(cxt), descs, ARRAY_SIZE(descs),
> +			       SDXI_ADMIN_DEFAULT_TIMEOUT_MS, NULL, false);
> +}
> +
> +int sdxi_adm_start_cxt_sync(struct sdxi_cxt *cxt, unsigned int timeout_ms,
> +			    u32 *cst_flags, bool interruptible)
> +{
> +	struct sdxi_desc descs[2] = {};
> +	int ret;
> +
> +	if (!cxt || sdxi_cxt_is_admin(cxt))
> +		return -EINVAL;
> +
> +	ret = sdxi_encode_cxt_start(&descs[0], &(const struct sdxi_cxt_start) {
> +			.range = sdxi_cxt_range_single(cxt->id),
> +		});
> +	if (ret)
> +		return ret;
> +
> +	ret = sdxi_encode_sync(&descs[1], &(const struct sdxi_sync) {
> +			.filter = SDXI_SYNC_FLT_CXT,
> +			.range = sdxi_cxt_range_single(cxt->id),
> +		});
> +	if (ret)
> +		return ret;
> +
> +	return sdxi_adm_submit(to_admin_cxt(cxt), descs, ARRAY_SIZE(descs),
> +			       timeout_ms, cst_flags, interruptible);
> +}
> +
> +int sdxi_adm_stop_cxt_sync(struct sdxi_cxt *cxt, unsigned int timeout_ms,
> +			   u32 *cst_flags, bool interruptible)
> +{
> +	struct sdxi_desc descs[2] = {};
> +	int ret;
> +
> +	if (!cxt || sdxi_cxt_is_admin(cxt))
> +		return -EINVAL;
> +
> +	ret = sdxi_encode_cxt_stop(&descs[0], &(const struct sdxi_cxt_stop) {
> +			.range = sdxi_cxt_range_single(cxt->id),
> +		});
> +	if (ret)
> +		return ret;
> +
> +	ret = sdxi_encode_sync(&descs[1], &(const struct sdxi_sync) {
> +			.filter = SDXI_SYNC_FLT_STOP,
> +			.range = sdxi_cxt_range_single(cxt->id),
> +		});
> +	if (ret)
> +		return ret;
> +
> +	return sdxi_adm_submit(to_admin_cxt(cxt), descs, ARRAY_SIZE(descs),
> +			       timeout_ms, cst_flags, interruptible);
> +}
> +
> +int sdxi_adm_rkey_update_sync(struct sdxi_dev *sdxi, u16 rkey_start,
> +			      u16 rkey_end, unsigned int timeout_ms,
> +			      u32 *cst_flags)
> +{
> +	struct sdxi_desc descs[2] = {};
> +	int ret;
> +
> +	if (!sdxi)
> +		return -ENODEV;
> +
> +	ret = sdxi_encode_rkey_upd(&descs[0], &(const struct sdxi_rkey_upd) {
> +			.rkey_start = rkey_start,
> +			.rkey_end = rkey_end,
> +		});
> +	if (ret)
> +		return ret;
> +
> +	ret = sdxi_encode_sync(&descs[1], &(const struct sdxi_sync) {
> +			.filter = SDXI_SYNC_FLT_RKEY,
> +			.key_start = rkey_start,
> +			.key_end = rkey_end,
> +		});
> +	if (ret)
> +		return ret;
> +
> +	return sdxi_adm_submit(sdxi->admin_cxt, descs, ARRAY_SIZE(descs),
> +			       timeout_ms, cst_flags, false);
> +}
> +
> +int sdxi_adm_akey_update_sync(struct sdxi_dev *sdxi, u16 cxt_start,
> +			      u16 cxt_end, u16 akey_start, u16 akey_end,
> +			      unsigned int timeout_ms, u32 *cst_flags)
> +{
> +	struct sdxi_cxt_range range = {
> +		.cxt_start = cxt_start,
> +		.cxt_end = cxt_end,
> +	};
> +	struct sdxi_desc descs[2] = {};
> +	int ret;
> +
> +	if (!sdxi)
> +		return -ENODEV;
> +
> +	ret = sdxi_encode_akey_upd(&descs[0], &(const struct sdxi_akey_upd) {
> +			.range = range,
> +			.akey_start = akey_start,
> +			.akey_end = akey_end,
> +		});
> +	if (ret)
> +		return ret;
> +
> +	ret = sdxi_encode_sync(&descs[1], &(const struct sdxi_sync) {
> +			.filter = SDXI_SYNC_FLT_AKEY,
> +			.range = range,
> +			.key_start = akey_start,
> +			.key_end = akey_end,
> +		});
> +	if (ret)
> +		return ret;
> +
> +	return sdxi_adm_submit(sdxi->admin_cxt, descs, ARRAY_SIZE(descs),
> +			       timeout_ms, cst_flags, false);
> +}
> +
> +int sdxi_adm_disc(struct sdxi_dev *sdxi, u16 index_start, u16 index_end,
> +		  dma_addr_t addr, unsigned int timeout_ms, u32 *cst_flags)
> +{
> +	struct sdxi_desc desc = {};
> +	int ret;
> +
> +	if (!sdxi)
> +		return -ENODEV;
> +
> +	ret = sdxi_encode_disc(&desc, &(const struct sdxi_disc) {
> +			.index_start = index_start,
> +			.index_end = index_end,
> +			.addr = addr,
> +		});
> +	if (ret)
> +		return ret;
> +
> +	return sdxi_adm_submit(sdxi->admin_cxt, &desc, 1, timeout_ms,
> +			       cst_flags, false);
> +}
> +
> +int sdxi_adm_submit_desc(struct sdxi_cxt *adm, const struct sdxi_desc *desc,
> +			 unsigned int timeout_ms, u32 *cst_flags)
> +{
> +	if (!desc)
> +		return -EINVAL;
> +
> +	return sdxi_adm_submit(adm, desc, 1, timeout_ms, cst_flags, false);
> +}
> +EXPORT_SYMBOL_NS_GPL(sdxi_adm_submit_desc, "SDXI");
> +
> +int sdxi_adm_start_cxt(struct sdxi_cxt *cxt)
> +{
> +	return sdxi_adm_start_cxt_sync(cxt, SDXI_ADMIN_DEFAULT_TIMEOUT_MS,
> +				       NULL, false);
> +}
> +
> +int sdxi_adm_stop_cxt(struct sdxi_cxt *cxt)
> +{
> +	return sdxi_adm_stop_cxt_sync(cxt, SDXI_ADMIN_DEFAULT_TIMEOUT_MS,
> +				      NULL, false);
> +}
> diff --git a/drivers/dma/sdxi/admin.h b/drivers/dma/sdxi/admin.h
> new file mode 100644
> index 000000000000..175f8c28c757
> --- /dev/null
> +++ b/drivers/dma/sdxi/admin.h
> @@ -0,0 +1,45 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * SDXI administrative command helpers.
> + *
> + * Copyright Advanced Micro Devices, Inc.
> + */
> +
> +#ifndef DMA_SDXI_ADMIN_H
> +#define DMA_SDXI_ADMIN_H
> +
> +#include <linux/dma-mapping.h>
> +#include <linux/types.h>
> +
> +#include "context.h"
> +
> +static inline struct sdxi_cxt *to_admin_cxt(const struct sdxi_cxt *cxt)
> +{
> +	return cxt->sdxi->admin_cxt;
> +}
> +
> +static inline bool sdxi_cxt_is_admin(const struct sdxi_cxt *cxt)
> +{
> +	return cxt == to_admin_cxt(cxt);
> +}
> +
> +int sdxi_adm_update_cxt(struct sdxi_cxt *cxt);
> +int sdxi_adm_start_cxt_sync(struct sdxi_cxt *cxt, unsigned int timeout_ms,
> +			    u32 *cst_flags, bool interruptible);
> +int sdxi_adm_stop_cxt_sync(struct sdxi_cxt *cxt, unsigned int timeout_ms,
> +			   u32 *cst_flags, bool interruptible);
> +int sdxi_adm_rkey_update_sync(struct sdxi_dev *sdxi, u16 rkey_start,
> +			      u16 rkey_end, unsigned int timeout_ms,
> +			      u32 *cst_flags);
> +int sdxi_adm_akey_update_sync(struct sdxi_dev *sdxi, u16 cxt_start,
> +			      u16 cxt_end, u16 akey_start, u16 akey_end,
> +			      unsigned int timeout_ms, u32 *cst_flags);
> +int sdxi_adm_disc(struct sdxi_dev *sdxi, u16 index_start, u16 index_end,
> +		  dma_addr_t addr, unsigned int timeout_ms, u32 *cst_flags);
> +int sdxi_adm_submit_desc(struct sdxi_cxt *adm, const struct sdxi_desc *desc,
> +			 unsigned int timeout_ms, u32 *cst_flags);
> +
> +int sdxi_adm_start_cxt(struct sdxi_cxt *cxt);
> +int sdxi_adm_stop_cxt(struct sdxi_cxt *cxt);
> +
> +#endif /* DMA_SDXI_ADMIN_H */
> diff --git a/drivers/dma/sdxi/context.c b/drivers/dma/sdxi/context.c
> index d75668e89e61..a8d065b57bac 100644
> --- a/drivers/dma/sdxi/context.c
> +++ b/drivers/dma/sdxi/context.c
> @@ -22,6 +22,7 @@
>  #include <asm/barrier.h>
>  #include <asm/rwonce.h>
>
> +#include "admin.h"
>  #include "completion.h"
>  #include "context.h"
>  #include "descriptor.h"
> @@ -106,78 +107,6 @@ static struct sdxi_cxt *sdxi_alloc_cxt(struct sdxi_dev *sdxi)
>  	return_ptr(cxt);
>  }
>
> -/* Claim completion storage before making a ring reservation irrevocable. */
> -static int sdxi_cxt_reserve(struct sdxi_cxt *cxt, size_t nr,
> -			    struct sdxi_ring_resv *resv,
> -			    struct sdxi_completion *comp)
> -{
> -	int err;
> -
> -	err = sdxi_cst_pool_get_wait(cxt->cst_pool, comp);
> -	if (err)
> -		return err;
> -
> -	err = sdxi_ring_reserve(cxt->ring_state, nr, resv);
> -	if (err)
> -		sdxi_cst_pool_put(cxt->cst_pool, comp->cst_blk);
> -
> -	return err;
> -}
> -
> -static int sdxi_cxt_poll_completion(struct sdxi_cxt *cxt,
> -				    const struct sdxi_completion *comp)
> -{
> -	int err = sdxi_cst_blk_poll(comp->cst_blk);
> -
> -	/*
> -	 * A timeout does not end hardware ownership. Keep these administrative
> -	 * blocks claimed until context teardown, even if they complete later.
> -	 * Repeated timeouts can exhaust the pool; allocation then times out too.
> -	 */
> -	if (err != -ETIMEDOUT)
> -		sdxi_cst_pool_put(cxt->cst_pool, comp->cst_blk);
> -	sdxi_ring_wake_up(cxt->ring_state);
> -
> -	return err;
> -}
> -
> -/*
> - * Signal the function that a client context's control structures have
> - * been modified so it discards any privately cached copies of them.
> - * DSC_SYNC.CXT is required before the operation can be considered
> - * complete.
> - */
> -static int sdxi_cxt_update(const struct sdxi_cxt *cxt)
> -{
> -	struct sdxi_cxt *adm = to_admin_cxt(cxt);
> -	struct sdxi_slot upd, sync;
> -	struct sdxi_ring_resv resv;
> -	struct sdxi_completion comp;
> -	int err;
> -
> -	might_sleep();
> -
> -	err = sdxi_cxt_reserve(adm, 2, &resv, &comp);
> -	if (err)
> -		return err;
> -
> -	upd = sdxi_ring_resv_slot(&resv, 0);
> -	sync = sdxi_ring_resv_slot(&resv, 1);
> -
> -	sdxi_encode_cxt_upd(sdxi_slot_desc(upd), &(const struct sdxi_cxt_upd) {
> -			.level = SDXI_CXT_UPD_LVL_L1,
> -			.range = sdxi_cxt_range_single(cxt->id),
> -		});
> -	sdxi_encode_sync(sdxi_slot_desc(sync), &(const struct sdxi_sync) {
> -			.filter = SDXI_SYNC_FLT_CXT,
> -			.range = sdxi_cxt_range_single(cxt->id),
> -		});
> -	sdxi_cxt_submit(adm, upd, NULL, 0);
> -	sdxi_cxt_submit(adm, sync, &comp, SDXI_CXT_SUBMIT_KICK);
> -
> -	return sdxi_cxt_poll_completion(adm, &comp);
> -}
> -
>  struct sdxi_cxt_ctl_cfg {
>  	dma_addr_t ds_ring_ptr;
>  	dma_addr_t cxt_sts_ptr;
> @@ -417,67 +346,6 @@ int sdxi_admin_cxt_init(struct sdxi_dev *sdxi)
>  	return devm_add_action_or_reset(sdxi->dev, free_admin_cxt, sdxi);
>  }
>
> -int sdxi_start_cxt(struct sdxi_cxt *cxt)
> -{
> -	struct sdxi_cxt *adm = to_admin_cxt(cxt);
> -	struct sdxi_ring_resv resv;
> -	struct sdxi_completion comp;
> -	struct sdxi_slot start;
> -	int err;
> -
> -	might_sleep();
> -
> -	/* Administrative context activation is controlled by the function state. */
> -	if (WARN_ON(adm == cxt))
> -		return -EINVAL;
> -
> -	err = sdxi_cxt_reserve(adm, 1, &resv, &comp);
> -	if (err)
> -		return err;
> -
> -	start = sdxi_ring_resv_slot(&resv, 0);
> -	sdxi_encode_cxt_start(sdxi_slot_desc(start), &(const struct sdxi_cxt_start) {
> -			.range = sdxi_cxt_range_single(cxt->id),
> -		});
> -	sdxi_cxt_submit(adm, start, &comp, SDXI_CXT_SUBMIT_KICK);
> -
> -	return sdxi_cxt_poll_completion(adm, &comp);
> -}
> -
> -void sdxi_stop_cxt(struct sdxi_cxt *cxt)
> -{
> -	struct sdxi_cxt *adm = to_admin_cxt(cxt);
> -	struct sdxi_slot stop, sync;
> -	struct sdxi_ring_resv resv;
> -	struct sdxi_completion comp;
> -	int err;
> -
> -	might_sleep();
> -
> -	/* Administrative context stopping is controlled by the function state. */
> -	if (WARN_ON(adm == cxt))
> -		return;
> -
> -	err = sdxi_cxt_reserve(adm, 2, &resv, &comp);
> -	if (WARN_ON_ONCE(err))
> -		return;
> -
> -	stop = sdxi_ring_resv_slot(&resv, 0);
> -	sync = sdxi_ring_resv_slot(&resv, 1);
> -
> -	sdxi_encode_cxt_stop(sdxi_slot_desc(stop), &(const struct sdxi_cxt_stop) {
> -			.range = sdxi_cxt_range_single(cxt->id),
> -		});
> -	sdxi_encode_sync(sdxi_slot_desc(sync), &(const struct sdxi_sync) {
> -			.filter = SDXI_SYNC_FLT_STOP,
> -			.range = sdxi_cxt_range_single(cxt->id),
> -		});
> -	sdxi_cxt_submit(adm, stop, NULL, 0);
> -	sdxi_cxt_submit(adm, sync, &comp, SDXI_CXT_SUBMIT_KICK);
> -
> -	WARN_ON(sdxi_cxt_poll_completion(adm, &comp));
> -}
> -
>  /*
>   * Temporary owner for context id until it can be assigned to a
>   * context object; enables scope-based cleanup.
> @@ -637,7 +505,7 @@ int sdxi_cxt_exit(struct sdxi_cxt *cxt)
>  	invalidate_cxt_ctl(cxt->cxt_ctl);
>  	mutex_unlock(&sdxi->cxt_lock);
>
> -	err = sdxi_cxt_update(cxt);
> +	err = sdxi_adm_update_cxt(cxt);
>  	if (err) {
>  		dev_err(sdxi->dev,
>  			"context %u release failed (%d), retaining resources until function shutdown\n",
> diff --git a/drivers/dma/sdxi/context.h b/drivers/dma/sdxi/context.h
> index acf41709c4de..196207cbca94 100644
> --- a/drivers/dma/sdxi/context.h
> +++ b/drivers/dma/sdxi/context.h
> @@ -60,9 +60,6 @@ struct sdxi_cxt *sdxi_cxt_new(struct sdxi_dev *sdxi);
>  int sdxi_cxt_exit(struct sdxi_cxt *cxt);
>  void sdxi_client_cxts_exit(struct sdxi_dev *sdxi);
>
> -int sdxi_start_cxt(struct sdxi_cxt *cxt);
> -void sdxi_stop_cxt(struct sdxi_cxt *cxt);
> -
>  enum sdxi_submit_flags {
>  	SDXI_CXT_SUBMIT_KICK  = BIT(0),
>  	SDXI_CXT_SUBMIT_FENCE = BIT(1),
> @@ -73,16 +70,6 @@ void sdxi_cxt_attach_cst(struct sdxi_slot slot,
>  void sdxi_cxt_submit(struct sdxi_cxt *cxt, struct sdxi_slot slot,
>  		     const struct sdxi_completion *comp, enum sdxi_submit_flags flags);
>
> -static inline struct sdxi_cxt *to_admin_cxt(const struct sdxi_cxt *cxt)
> -{
> -	return cxt->sdxi->admin_cxt;
> -}
> -
> -static inline bool sdxi_cxt_is_admin(const struct sdxi_cxt *cxt)
> -{
> -	return cxt == to_admin_cxt(cxt);
> -}
> -
>  static inline void sdxi_cxt_kick(struct sdxi_cxt *cxt)
>  {
>  	/*
> diff --git a/drivers/dma/sdxi/device.c b/drivers/dma/sdxi/device.c
> index c5b5b39a7fe5..9b6a89e469ad 100644
> --- a/drivers/dma/sdxi/device.c
> +++ b/drivers/dma/sdxi/device.c
> @@ -245,6 +245,38 @@ static int sdxi_dev_start(struct sdxi_dev *sdxi)
>  	return 0;
>  }
>
> +void sdxi_dev_force_quiesce(struct sdxi_dev *sdxi)
> +{
> +	enum sdxi_fn_gsv status = sdxi_dev_gsv(sdxi);
> +	int ret;
> +
> +	if (status == SDXI_GSV_STOP)
> +		return;
> +
> +	if (status != SDXI_GSV_ERROR) {
> +		sdxi_write_fn_gsr(sdxi, SDXI_GSRV_STOP_HD);
> +		ret = sdxi_dev_gsv_poll(sdxi, status,
> +					status == SDXI_GSV_STOP ||
> +					status == SDXI_GSV_ERROR);
> +		if (!ret && status == SDXI_GSV_STOP)
> +			return;
> +	} else {
> +		ret = 0;
> +	}
> +
> +	if (!ret && status == SDXI_GSV_ERROR) {
> +		sdxi_write_fn_gsr(sdxi, SDXI_GSRV_RESET);
> +		ret = sdxi_dev_gsv_poll(sdxi, status,
> +					status == SDXI_GSV_STOP);
> +		if (!ret)
> +			return;
> +	}
> +
> +	dev_err(sdxi->dev, "failed to quiesce function; disabling bus DMA\n");
> +	if (sdxi->bus_ops->force_quiesce)
> +		sdxi->bus_ops->force_quiesce(sdxi);
> +}
> +
>  /* Stop the function and discard inherited MMIO configuration. */
>  static int sdxi_fn_prepare(struct sdxi_dev *sdxi)
>  {
> @@ -425,6 +457,7 @@ int sdxi_register(struct device *dev, const struct sdxi_bus_ops *ops)
>  	ida_init(&sdxi->vectors);
>  	xa_init_flags(&sdxi->client_cxts, XA_FLAGS_ALLOC1);
>  	mutex_init(&sdxi->cxt_lock);
> +	mutex_init(&sdxi->admin_lock);
>  	dev_set_drvdata(dev, sdxi);
>
>  	err = sdxi->bus_ops->init(sdxi);
> diff --git a/drivers/dma/sdxi/dma.c b/drivers/dma/sdxi/dma.c
> index 512855c83da2..a4b254a3080d 100644
> --- a/drivers/dma/sdxi/dma.c
> +++ b/drivers/dma/sdxi/dma.c
> @@ -20,6 +20,7 @@
>
>  #include "../dmaengine.h"
>  #include "../virt-dma.h"
> +#include "admin.h"
>  #include "completion.h"
>  #include "context.h"
>  #include "descriptor.h"
> @@ -416,9 +417,12 @@ static int sdxi_dma_alloc_chan_resources(struct dma_chan *dma_chan)
>  	if (err)
>  		goto free_akey;
>
> -	err = sdxi_start_cxt(sdchan->cxt);
> -	if (err)
> +	err = sdxi_adm_start_cxt(sdchan->cxt);
> +	if (err) {
> +		sdxi->admin_dead = true;
> +		sdxi_dev_force_quiesce(sdxi);
>  		goto free_irq;
> +	}
>
>  	return 0;
>  free_irq:
> @@ -428,25 +432,31 @@ static int sdxi_dma_alloc_chan_resources(struct dma_chan *dma_chan)
>  free_vector:
>  	sdxi_free_vector(sdxi, vector);
>  exit_cxt:
> -	sdxi_cxt_exit(sdchan->cxt);
> +	WARN_ON(sdxi_cxt_exit(sdchan->cxt));
>  	return err;
>  }
>
>  static void sdxi_dma_free_chan_resources(struct dma_chan *dma_chan)
>  {
>  	struct sdxi_dma_chan *sdchan = to_sdxi_dma_chan(dma_chan);
> +	struct sdxi_dev *sdxi = sdchan->cxt->sdxi;
>  	LIST_HEAD(head);
> +	int err;
>
> -	sdxi_stop_cxt(sdchan->cxt);
> +	err = sdxi_adm_stop_cxt(sdchan->cxt);
> +	if (WARN_ON(err)) {
> +		sdxi->admin_dead = true;
> +		sdxi_dev_force_quiesce(sdxi);
> +	}
>  	free_irq(sdchan->irq, sdchan);
> -	sdxi_free_vector(sdchan->cxt->sdxi, sdchan->vector);
> +	sdxi_free_vector(sdxi, sdchan->vector);
>  	sdxi_free_akey(sdchan->cxt, sdchan->akey);
>  	/* virt-dma does not know about the driver's pending list. */
>  	scoped_guard(spinlock_irqsave, &sdchan->vchan.lock)
>  		list_splice_tail_init(&sdchan->pending, &head);
>  	vchan_dma_desc_free_list(&sdchan->vchan, &head);
>  	vchan_free_chan_resources(to_virt_chan(dma_chan));
> -	sdxi_cxt_exit(sdchan->cxt);
> +	WARN_ON(sdxi_cxt_exit(sdchan->cxt));
>  }
>
>  int sdxi_dma_register(struct sdxi_dev *sdxi)
> diff --git a/drivers/dma/sdxi/pci.c b/drivers/dma/sdxi/pci.c
> index ef978ca22db1..f9f75ff5e179 100644
> --- a/drivers/dma/sdxi/pci.c
> +++ b/drivers/dma/sdxi/pci.c
> @@ -113,10 +113,26 @@ static int sdxi_pci_get_irq(struct sdxi_dev *sdxi, unsigned int nr)
>  	return pci_irq_vector(sdxi_to_pci_dev(sdxi), nr);
>  }
>
> +static void sdxi_pci_force_quiesce(struct sdxi_dev *sdxi)
> +{
> +	struct pci_dev *pdev = sdxi_to_pci_dev(sdxi);
> +	int ret;
> +
> +	pci_clear_master(pdev);
> +	ret = pci_try_reset_function(pdev);
> +	if (!ret)
> +		return;
> +
> +	dev_err(&pdev->dev, "function reset failed: %d\n", ret);
> +	if (!pci_wait_for_pending_transaction(pdev))
> +		dev_err(&pdev->dev, "pending PCI transactions did not drain\n");
> +}
> +
>  static const struct sdxi_bus_ops sdxi_pci_ops = {
>  	.init = sdxi_pci_init,
>  	.reset = sdxi_pci_reset,
>  	.get_irq = sdxi_pci_get_irq,
> +	.force_quiesce = sdxi_pci_force_quiesce,
>  };
>
>  static int sdxi_pci_probe(struct pci_dev *pdev,
> diff --git a/drivers/dma/sdxi/sdxi.h b/drivers/dma/sdxi/sdxi.h
> index 6d2b9ba88182..7b3cad785442 100644
> --- a/drivers/dma/sdxi/sdxi.h
> +++ b/drivers/dma/sdxi/sdxi.h
> @@ -63,6 +63,11 @@ struct sdxi_bus_ops {
>  	 * @get_irq: Map device interrupt index to Linux IRQ number.
>  	 */
>  	int (*get_irq)(struct sdxi_dev *sdxi, unsigned int index);
> +	/**
> +	 * @force_quiesce: Permanently prevent further bus-mastering DMA after
> +	 *                  device recovery fails.
> +	 */
> +	void (*force_quiesce)(struct sdxi_dev *sdxi);
>  };
>
>  struct sdxi_dev {
> @@ -91,6 +96,8 @@ struct sdxi_dev {
>  	struct ida vectors;
>
>  	struct sdxi_cxt *admin_cxt;
> +	struct mutex admin_lock;		/* admin submission serialization */
> +	bool admin_dead;
>  	struct xarray client_cxts; /* context id -> (struct sdxi_cxt *) */
>
>  	bool has_mailbox;
> @@ -138,6 +145,7 @@ static inline int sdxi_vector_to_irq(struct sdxi_dev *sdxi, unsigned int nr)
>
>  int sdxi_register(struct device *dev, const struct sdxi_bus_ops *ops);
>  void sdxi_unregister(struct device *dev);
> +void sdxi_dev_force_quiesce(struct sdxi_dev *sdxi);
>
>  static inline u64 sdxi_read64(const struct sdxi_dev *sdxi, enum sdxi_reg reg)
>  {
> --
> 2.56.1
>
