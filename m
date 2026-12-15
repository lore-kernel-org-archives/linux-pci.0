Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797352107;
	b=3UqN4FACBECzvF2v/EhUflTxoON2Z71PZTlbwk+a05iYq8C5zjwmZBuiyexJQnzlw+2s
	 mnYykDf3iI3YB9e3imA/uqvyWMc+oOg4XAh4rylKStdNyR/rTx7BtJKeNB2qVUscYxqtm
	 Q7KpYtQqpJi1IVtxJIERgXbuNUMwEp2wuIpTtOInC5mQwG0VMGPgcWrh8fHWGIKnRG66u
	 skLoobGyvQmAzYYcUcx2NHZf1pL73xGwEIIAO9VIFWaOpPKICrKmWtt/fCSyo36bkYtMn
	 XSG5gBeOFFranlVOWiDp1GFPIH2OHofHqy521z1WgrFufUtRZkUZE39tS/Yhr5TT1Lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352107;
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
	bh=Z4KnETVBBwL1WXSKFETbrL+vQmmzw46ewVOfhDY1LTo=;
	b=1z+sMGq8G9UaN0LZmvElN+X/pelK054v67mvLgOFbmahwTuTEGUyvtf4e8smVRsjr1Fy
	 1IoQyCen+d9UaK7Lex8bFbtjGF5cHuAGM9+Y8+/1Niq2Cmce2nAZP2moGI+K6Yq2Bgf7t
	 zCuyEMDMyyCZTAT6CK4vet0l5Cw6yV9IWU8C+SqXMpXJht+TNMOvql3wyGrUIGdLc0KWd
	 x5o1vmLcH0S6Awbtm6Bv323Ii+iKo6BxIBB2zHSV/VAeAIzpIfL5HOhHUtxJbEK0rhl7U
	 O7Gk/cv4wwJzJEYEnHFbMmTdwLP4XHJ2dEYRxMOwbPZSDs85497AE45IjcX6RREnuQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aNbPwtSt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.39
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013039.outbound.protection.outlook.com [40.107.159.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED16606A31D;
	Tue, 15 Dec 2026 16:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ED16606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aNbPwtSt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KTs8Ikh1gIIiNY1nwSwNix6YtAwoTdEdmQa51oUdGGeG3YrZvkUmCtsczcUFdfj3NykJurzuumqkkEzVDoQ4uFk6rQ0+ck6A0tjrVoKodZk5zuAuz6pafoJvW378WBj5UkbIUUvQwg0f7Ome3vgx18P81GawbQUFHKfVbqeYqaDK+YrMqJtq1h9GLElP2qQt+eS24IjkBPQbcuaLuy41wuixe7V+Mimxpo+4K4JsdXhuvr9OqxMGpF/HpyxFprk7JVkR33ru67LZR9FgJrJIjtEQypEgazH3+Tt73oIJgKTvdLGqtL0HU/QcCdve2yrvmF7dgs6vSSBVyrFne8ACjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z4KnETVBBwL1WXSKFETbrL+vQmmzw46ewVOfhDY1LTo=;
 b=tUVYJoeVJcskXQynUQ3dRl8TTc7EMH3GAAJ5c0dRgek0iSESutN3v1OrxPcACplu45cSSiCuqyTXSLHU9HOvJ4YnJ9P71FE1BVsi1WZ84LWNd7ekQbWJO5l9TO17b5t1aT6dX8oftzfyUobKqI/LKspJgC+AKbIqoQ6YADznfznNIlQpF4KSEYXJ6MRZX1hEqonGvW643RcTjyLv5lCEYGl1HCHGs779yhJ0anJKn0UOIIel7pkIpCeUDhdyOEPLHtKBKNnlB9nbDBh0eSntpjEpVc996+bAUVWuh9nqDzxBqyTL1cEF2Ml5v57Yaq7vTj5AxD0ZbHEKw+AGhR5YcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z4KnETVBBwL1WXSKFETbrL+vQmmzw46ewVOfhDY1LTo=;
 b=aNbPwtStoo5l/f5XzUZPzbtf7b/eTufHfaNDbnsUnvG1zi7+Vx3DmwcujU9T4RStMZeGTTLmPwDYKdnJSllQP7rnMu9HZrrpTsBSNQu6ZQhW80drihFhaUDv00U0b6BQXwhUKNrhN0I1H4na5awFfRGkFSWa+W28IT/0+zdigBjb/HLnfGpznqK39o010PD27I9WA8jkdgW7ZVgcyiYwKqGGEPm7TwypqlrHBdyYS8K4UOubDO0yVenWHnJSj1D0odGSXCl1T2Sg35Of1HrggklYKczQLNgSb/t1eD590BrhBMdbm1fxAK70+hWCuq8AiGf+9p/NNjMHtqzcI6yuKA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DU2PR04MB8709.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 16:28:22 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 16:28:22 +0000
Date: Tue, 15 Dec 2026 11:28:11 -0500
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
Subject: Re: [PATCH v1 01/44] dmaengine: sdxi: cache hardware version for
 feature gating
Message-ID: <ayFqm1uRpZ_v_AYR@lizhi-Precision-Tower-5810>
References: <20261119202321.1734355-1-wei.huang2@amd.com>
 <20261119202321.1734355-2-wei.huang2@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119202321.1734355-2-wei.huang2@amd.com>
X-ClientProxiedBy: BYAPR01CA0043.prod.exchangelabs.com (2603:10b6:a03:94::19)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DU2PR04MB8709:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6f9cbd0a-d8cf-4453-b057-56968cdd50ab
request-id: 74c6dd15-d9a4-4048-251b-08df5ac86f91
X-MS-Office365-Filtering-Correlation-Id: 74c6dd15-d9a4-4048-251b-08df5ac86f91
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|19092799006|376014|7416014|1800799024|11063799006|4143699003|56012099006|261009223027099003|18002099003|22082099003|261102123227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	PT9sSIxGfWkIkssEisriqRZpn7/PllogRH0UUsLM6glaT/rdD60J2FNlhKyzPge2xnzrpOnVL8zA4dheMcsEOKik4JHsgOI2OXgz7m9dBk9PcotK2vN6l4uPvaXft5ARuDf8dVjF+7w3leZCQkbDei/sMrTdqTaoIZMz/xcHnLWesAG/5O+WCz9R2za45HqRlUhQrmPkbOlfsZ71Bv3fo0Py6SAJalbYHXwNsA2DXFZP673Wo/GkCB+Lr4qAwMkgy0NXvELqiRdRbVN1AybD5534szE2u3nAykjhpaZtu7K3cLHIGZNqseewTiVVn+W18GaA3VH/qqXlaik379MHNcnN54IGNnY8dBbEt1U3zB0gmXLQZ4zl7hx+/rCuM6IeqMAEWTC68lhiWg6xnah2m2CWQ17PosWh7E8psiBN0Sj5Adjmc66RarkrNr7NGhKkjxHVXCLbB1iqNAIcQ9wDbNwaYT5BCFMrjHdtv3Dgi9Ml05GyxWDDA5TxKV31eVAZknujBpxyIec5tQUHoXDdDFIflbG4aGwfwglenBSpKtpYAMyS+dDvLXbaqKHUP9NpjSHPmNv3A5XIE13N0tybm6xFPihnM9xNpJG2qJdz4URys1D3/Hx1bzyoGk1ULJx+/WoPpbFdSFyQ/Tk4T+k8ZhPCmr8cCQFFXwg2H7mGzy8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(19092799006)(376014)(7416014)(1800799024)(11063799006)(4143699003)(56012099006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?oufa1M+hjEPf2HVRVkkuIzWlCUcsthcTI9d4lIdEu2SZ1iLbcmog0kk4ms6d?=
 =?us-ascii?Q?FZGGLx5ayZI77UUpBnsggmQORdLgZTbDBfw8dpr5G+Tiqt+Hye+0Ng0OqKup?=
 =?us-ascii?Q?pEgMok8aliDClb7ET/zqHa7g4shFxs3jTRyjqXJpzKmIM2r/YCjAzoJ1WyoI?=
 =?us-ascii?Q?mSFqusQljzgFVMPho9vr1CbT0v1Piod9ON/NWvjCtvGFYR84XBwzu3QM8lJq?=
 =?us-ascii?Q?bOedU/ahWkhQfi707NViCbV0IaCY2GFOlqLUheUNs4kuW73dXTOfMOv4PB73?=
 =?us-ascii?Q?rZGRbCpF0vssD/OU/Ukq2STnMMa46igf06SdswGDUAJS2iij7ryHd2S2WvET?=
 =?us-ascii?Q?NtWBvJIh6Npj1CNghSeoK6DQPzZsDAbeUviMiBNt3Lf6eIptDXFOsr9kluQZ?=
 =?us-ascii?Q?kJUzBBwab2GsWeUVkmHACkSwAmCtm8lqcbGkm8tduKDM09RGu0ac6ie6DnlJ?=
 =?us-ascii?Q?04EAl4n5FXVjHLRGWLgD/ISAsXLmisYnu2ln1ldkbZDOqMY8wWCLjIS+4g0v?=
 =?us-ascii?Q?b0ePfDE32lijqdud5aPOAbrEI4niw/KqnH3URxya4ZI0WFK51haHmWqbuF/w?=
 =?us-ascii?Q?ML/NHbVxLBWrX3ZIlbSczTcS7LNSc2CU0oVLy29+UFBEZYeuMA75h6Hp08oV?=
 =?us-ascii?Q?i9FYqLw9KlY0C05euTUqpVXOhkzGcehnAvkqvpJRcm1NxcNrGqpqYrM6Fwmh?=
 =?us-ascii?Q?N54VHwlEdzEjcbsCYY6aXnwZNPhRMOup/yF+x5L5klXpq8GxO+uDDR+X8mxg?=
 =?us-ascii?Q?pMBStMUJ8Xez569n6l3D0s81Wq9ULbwclATrSIluGeaFLGW+kdVCIHEu33XU?=
 =?us-ascii?Q?nI9oiCV0dP67SkZqsOS0AiPCHRk8Dv+Z9WzAVQDFhO1HuAoV4P0tlgstg6rv?=
 =?us-ascii?Q?p32a9fzQ4kXNFzDFVfIpTltWTAnYGLOnnCOKwMy2yTkpyTeDlRtHO/SSGa4W?=
 =?us-ascii?Q?UgnM7jqiVPoAUjVVBeRt1e31fS0UhO7hY/A8J7NsfBm4ZADJjkXH39apjHvY?=
 =?us-ascii?Q?Jvaz3vVessLr8BmT1wRQ5o3yukiqFnkAGWSHbafrFLZ0Ve6xofpViUCZjON9?=
 =?us-ascii?Q?4G/c6pYrE0nCMBjWLXedsVbaqZQAQgf700ZRfo6F1HCuYuyXTYtsL6oKi6CY?=
 =?us-ascii?Q?omu5n69WpB4+O93Ov1QIce57BM/3rpGqeCNaHZ2ufr1xgB/1fmLAzuZhLvnR?=
 =?us-ascii?Q?7anZTSFUX3Dpj5m3dpxvAxLUz9qa4F7x5i7S+UTWr4q/bYWoQPR/iCJTZwCA?=
 =?us-ascii?Q?DiWYUInVMfyHKHI0i3MJZoH1EN0+HR7H5v9iY1uGclZT9Pqu7OpHB4PQPTkM?=
 =?us-ascii?Q?9TckhEBZE2DlzymsBy87gqFJl4D8UTrluisGFHPGFFuvKyAZ6/yvFc4mVdda?=
 =?us-ascii?Q?PBPtMCFU/ZAIIWHZ1SmUXRZhxR2xjNbeSMMa1hFM8Y9tumotOODOUj54gVf6?=
 =?us-ascii?Q?k+MoMZN1X2n/GfEIBLSY+gtEAKX08HMDE3Lev/Lby1pAyXbE8vlxi7B5X0jz?=
 =?us-ascii?Q?A8plY8amjEWNfecLD4fEkycx6sX7e54+9AmkZZoBz2cD0aetj41QkurVJmwZ?=
 =?us-ascii?Q?qPh9Rm+TOET7qv1yUhKMUxs93PvHyCXYn126KFRtokzsN6TZZHn5JWOKk07j?=
 =?us-ascii?Q?jQuBJraRg+ezkSWzCG9Ly0UyCgfufWY79eyj251oJERSdLXEg/WZXF9XXNpl?=
 =?us-ascii?Q?QpL3WhBO29FkkNscgDlPQK8H/0clZ30ViYu4qNK6Pi3Hy7p71lLY0WKximjg?=
 =?us-ascii?Q?P9VDd41ipPoBV83fcpPlBXa6slu9QPoMLrSo07nBnx/z5wUWHS0Q?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 74c6dd15-d9a4-4048-251b-08df5ac86f91
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:28:22.2238
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8jh9V+5f7lEh32oBTK+1av8LHo3qqpcgoHVI0c+9MyCXQxSLgDjVogc0XzGE24tGN8+DILr83M5Pvkj2hvqeAZ1mylu9rVhkRZKL6T/up4+uYFgpevAKjXDKHomyef5+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8709

On Thu, Nov 19, 2026 at 02:22:37PM -0600, Wei Huang wrote:
> Cache the SDXI version reported by MMIO_VERSION and add a small
> comparison helper for later feature gating. This prepares the core
> for SDXI HW discovery without changing existing behavior.
>
> Co-developed-by: Nathan Lynch <nathan.lynch@amd.com>
> Signed-off-by: Nathan Lynch <nathan.lynch@amd.com>
> Signed-off-by: Wei Huang <wei.huang2@amd.com>
> ---
>  drivers/dma/sdxi/device.c  |  9 ++++++---
>  drivers/dma/sdxi/sdxi.h    |  9 +++++++++
>  drivers/dma/sdxi/version.h | 32 ++++++++++++++++++++++++++++++++
>  3 files changed, 47 insertions(+), 3 deletions(-)
>  create mode 100644 drivers/dma/sdxi/version.h
>
> diff --git a/drivers/dma/sdxi/device.c b/drivers/dma/sdxi/device.c
> index 265ebea1e350..e3fa39ee9988 100644
> --- a/drivers/dma/sdxi/device.c
> +++ b/drivers/dma/sdxi/device.c
> @@ -326,9 +326,12 @@ static int sdxi_fn_activate(struct sdxi_dev *sdxi)
>  	int err;
>
>  	version = sdxi_read64(sdxi, SDXI_MMIO_VERSION);
> -	dev_info(sdxi->dev, "SDXI %llu.%llu device found\n",
> -		  FIELD_GET(SDXI_MMIO_VERSION_MAJOR, version),
> -		  FIELD_GET(SDXI_MMIO_VERSION_MINOR, version));
> +	sdxi->sdxi_version = (struct sdxi_version) {
> +		.major = FIELD_GET(SDXI_MMIO_VERSION_MAJOR, version),
> +		.minor = FIELD_GET(SDXI_MMIO_VERSION_MINOR, version),
> +	};

why not direct use u16 as version number. especially have
sdxi_version_ge()

Frank
