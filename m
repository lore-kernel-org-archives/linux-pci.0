Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797354712;
	b=Ud7f38zVknFdekfsJawrdl2Q6vlhjxNlarpjVKmgwa0AInR4An1iUPYgZN/XpjVCIlVL
	 4NnBmRmybrCswF9aybwdf0gLMnU0NCHrPwnlWid0dYPLSdJo8RuJSJCnQ+6NFMRtEeOEo
	 hmzlVTST3iWUxU058VchTdhbA+0eWP+6NwhFRnnuAnNdUCiB+PfrdG+ccgyOHb8BF0GD0
	 um/+UzsIFE4mxDjF0Qfs/BmwqB3ipBVuHshy1zV/E3vNxY9bUnA/i9HO9StqDpMtbbaq1
	 2I6q9nIv84ou5F1KaHQpO0YVLc4b8WIoE+YzsxIKrfLt/fyqiQn+iH3QrK6qlLImO4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354712;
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
	bh=mY/VsPUKOIdslH0tNru2GnlYEzGmfwDOVtnC/y6VA6k=;
	b=KH9we/UxHbZiVgCiCJEOrcqB5SKMcYIxrOIDg0hXF8FXl2qacOBGsAk/0NUY+3DSsuGO
	 sox3g2Lmz9C8nLbLZAyJiaQAc6Zony5mCxrrj44yGQnAi9T9grMQEsSFDrLJhLGm4/mZ/
	 44dnCBanKjr1I882XeZlSpXJcYGh+72+om6iejopkpPusB8/V9i7TsMh6EKI4c6ePx0Zw
	 OsQVCNhEGa4q/qzs54ZGQvrRw/l7Ua3KTLJHBo+Oqz1O2hLJPCToFAA71DHKw118fjjyA
	 Ruv2troctpl7EnReaDYkbfv0K8ny24uxXCSmjrANUJHS7wd+YLG6Ek+jicYSBCNsoFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=DO1TtQw9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.55
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012055.outbound.protection.outlook.com [52.101.66.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C69606A31D;
	Tue, 15 Dec 2026 17:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30C69606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=DO1TtQw9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NyG6nWoMwMLx4T6xizP+jmVo8vM0SCmLIQs8zpjIb/5eNOlfdASQYUYQ/+elZ/SpU1PE64oGcNIalXoq8F44urqd1w99C0l/vbZfMTkUIHRzm8jJXibjmagMiBKT10R5kpEmP/yV/Z9I0vIA+kG6o7NJ/kAtwpGr4noawGuZeElZTJnmYpYKY9T3XNkoMW74YwFx+DqhfTL4q3a+WXgycBauvfaYM1DWd9YtDty/LZNnG/BnItSUkegMXyjyrIEAgx5iWt96ieVSrBumVXvuGWH/wsy0nDt2KDCtdLekPLYtoiehMPeRFhNlQU2+1yet7q1G8hWvsJT6kfN6nrEqWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mY/VsPUKOIdslH0tNru2GnlYEzGmfwDOVtnC/y6VA6k=;
 b=gmFYU9OQB47j1I4Kvp1hPU3WEvM4/mYcXwpTjMjGDaKiRntD91DRfuKmy4Fe1haozbsxK8wDDZfXOhQNvGWxs8Y/QoH7C0jdusY8dnDWPcn6yqFae9jBwF5wOH0M+OIo9E/BEsIUhas35IMAw1spIre5MdCiHNw+moSbQBycWObBtTJJ6XajLtsUjGrGpR8vahBNJ92a6mjolT7w+eGgo+LDdgqZ5Tv2MxT+6Tuq9h/I+fQY0O0wwknq6HBnwdTVB9tHOfbSuyb0/koMKZvBB0T9mexCM7KF9iJ58WQeZ1P6ybEH9AYA6gPJ2B564DsL98q5ZAsTtlimpESRxf38HA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mY/VsPUKOIdslH0tNru2GnlYEzGmfwDOVtnC/y6VA6k=;
 b=DO1TtQw9mhRhotcTlODZaumxE7JJNepNWqjYxemvydbO4DPI3GXuGWbh2nzoSUKxvKdO9nq1P3G/qiaGLCuajiMyFZiwLTLQNJ+u7TnO5kTyOcL+4SvHdZ11mFGuXDW/++GQuOnTstNlDQJL+TreANhov9IzgcnTDv9spyPoTnvibyCqWCAN0j1eAiV3t6o5zzGsOS+Fws+kEHsIi5agHYn7PsKoGXG4DotOIBJOWEIqDGJzYiIj6FjwLlNQNgwAHw5VpRt9c2RqjoPPW6rN5IW5aLDrOY+ipvrEcbzr3VvIYcFLd+hmzlU+FVhQjBIkgYisPDj+rvq09SzwHIVnLA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM9PR04MB7521.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 17:11:48 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 17:11:48 +0000
Date: Tue, 15 Dec 2026 12:11:38 -0500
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
Subject: Re: [PATCH v1 09/44] dmaengine: sdxi: handle hardware error logs
Message-ID: <ayF0yioh23rVKxes@lizhi-Precision-Tower-5810>
References: <20261119202321.1734355-1-wei.huang2@amd.com>
 <20261119202321.1734355-10-wei.huang2@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119202321.1734355-10-wei.huang2@amd.com>
X-ClientProxiedBy: SJ0P220CA0012.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:41b::24) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM9PR04MB7521:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4ad76910-476b-47ed-8997-32cced70735b
request-id: 15bb9a35-57e4-4b29-56b5-08df5ace8105
X-MS-Office365-Filtering-Correlation-Id: 15bb9a35-57e4-4b29-56b5-08df5ace8105
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|23010399003|376014|366016|19092799006|22082099003|18002099003|10067099003|261026135527099003|261026140227099003|261026121527099003|261021133027099003|261022075727099003|261021123027099003|261022113327099003|261021135927099003|261022105027099003|261026130827099003|261021130227099003|261021121427099003|261028144727099003|261022115727099003|261102123227099003|261009223027099003|6133799003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	bZCFbUjuOvdJU4BPpk5XTN+gxuiSgFhTqu4LRwGBTYDOuKhL3BckwHu5cMQnuO1juvVDXhPKTsbPqYWeACpOFdwCXrU3mRE+PLgvtZYhaJQh4y2x7P+mRBdSAWUOiurCLY9HTjQbrQ48WedB8aVchsQpNdfGZnzecpaU0BKknkNq5+mOYPkRwBX1axOSDSnii4FAo133iQnGpLZ0W7LuljjEfbyiRdG6tFoip/XW6LnRK2eAS7JiDFnVHFF5EE5EWj4pkNxVE+rRoVI63RldJ1mjtruo4Ev9nSq8D+MFaDtxICNxvom5w8Srcfrii8YOVGXfLdtM1mxzWoV1oXIEjRbFYW2FjWIUU6L6hnQ6Jqk/3wk/GDD8SLNJJL5c/gebVElPGZJT3xK/8Wm6zHiXU+3FKgF/McZfJ/weMdDl635vIYC5v6Mg1KuC4x21P59CG4HrL4QkYKLTueI2aoF0QLkq8T4HVRyDfpK+sgGZdU+J862q26MsedRyeV/J0J76Np/DvG2v6f66yn04EnHz9XY1wszBYW+nkbZ17cUA0AooAGfvqEa24h3o7tkWOkN1x1DMi74Q6t3/SsWSLA00LkUz6fSe4gWRuoxFZ5RTzBTluG1Kk/85+hVPU1qOeZb1YsDX6qgfNkqYqabKYtrAbh4NtHre6jY5QY1DD1O9UEk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(23010399003)(376014)(366016)(19092799006)(22082099003)(18002099003)(10067099003)(261026135527099003)(261026140227099003)(261026121527099003)(261021133027099003)(261022075727099003)(261021123027099003)(261022113327099003)(261021135927099003)(261022105027099003)(261026130827099003)(261021130227099003)(261021121427099003)(261028144727099003)(261022115727099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4NqKZBgzlxMzRAen/Z5ZNOFoVEhx2TVhBVVjxWs6BhDv3PJYQieAwqk6v2wo?=
 =?us-ascii?Q?A7tk1xiZMGVLYbt1BytjLh/hWoiB/u8TLvEqrbLkYfnoPV8FK4cb93OBxzjL?=
 =?us-ascii?Q?pMV5cRhCIUlFxH0LQe+6SWbsLkTB4XlQAkEO5A0lwZQeGGGpPp0Odjml5uNW?=
 =?us-ascii?Q?mAZElCTdC/EVfUQ+/FkQqYMH9yaPNC3K/a+iOp0ay+1OdgsttsfWaXMeGfGa?=
 =?us-ascii?Q?Jb5vvQU3PRkvlQZYwLmYBBnTxbxB8RV5jcCWItlB/3grPqopEudDKlk01EjQ?=
 =?us-ascii?Q?E5nRTIjp1Ok/7LX7/5IJP8TxnknU4L4YHk5Nx9W+InN4BZgFGtuW2WbkD4Qb?=
 =?us-ascii?Q?ktxSkU0GyE9Kcuqfm7MISb4SoihMeWMPgXCkUdz0m7gsq9tlnTF3IiV56Ple?=
 =?us-ascii?Q?Wuj60/XV91Eet9QX4wwKzfxdHCQ9kSuic0EAyOw6UHlRPUirBh7wVqsOD3bj?=
 =?us-ascii?Q?Ml9wJILUoco+OECEerSmm7HXvd78yLehrTTLu7rC5tFepbmAhPwW4Zh1+jGz?=
 =?us-ascii?Q?R50n6N1pX9cvSZFYWE+FrtAmyDc1cmoq5TF1W/XV0FJ827Eebb0ebpTwi+N0?=
 =?us-ascii?Q?EenwV5oAxX2kNUzpmcgN5x88UP7Y+m0gPd8HO8EFPZ4SgJ+kwRMYMn2eRMwz?=
 =?us-ascii?Q?XBJPaTRmGhLC2qDRBOWfaHGw3+JP+IS3hBXakVeoOHJ82tFdjyr3RVBD4IJR?=
 =?us-ascii?Q?20dU25SOU4fWcWryeW4PtzKYtPfxLBWiu4B92qlnbOT5807Y3gMghPA4NwAV?=
 =?us-ascii?Q?Fnnc/p2X0lBeXA1ongVTPeSxs6t1+O93TL+qt8NMChRWZ058q73o8nYt5aam?=
 =?us-ascii?Q?JiypNsEzv9yCv+nTVd9SqcWJQmS/ATEWfjYcGBN8FHFf36z58+5qKT6VBzSc?=
 =?us-ascii?Q?X8H1lUpIep5x3D9UP5wSzX5xrVGIhcoUsByWpuRriefuwwrBhPY0dyi/AOPB?=
 =?us-ascii?Q?rwjPN6EZe+7jw9LrZ3Pm1skqnvDg+fsk6UDYQSMU8UJKmXneVdLF6321z7O3?=
 =?us-ascii?Q?bubLt+wgAmqgRCTOk8FqGtkvkBSc3kIQ+4Sp7ZUvjGqKZ6BzC8Bq4rMEuwUP?=
 =?us-ascii?Q?HLPzaldQratG0Cg0ZC2juAfIunQLBmRzbl9XBAcRHXMJMnf7ILZ0JzZQJvh9?=
 =?us-ascii?Q?EYx2hdl7722lwPAwui/lldsTTSYIafqUpV/8+LCwEyX4F8gMcej16lLe31Zq?=
 =?us-ascii?Q?vNU+Rffel0mTPqMFzzE/u0ILzkMgjewF3FBsDB+BMsMn6vld1Wl1vhiOLG6O?=
 =?us-ascii?Q?xeEF/NN/g1e7pRMFKjNTkkfsF3AYvPBC69Tx6FZplhMzzRkjlLe4XMAPvXkt?=
 =?us-ascii?Q?M7MtmvEveVnvgDWmjZ8pdkuGhOOJKidfq2w8SOBvTrnAHC3q6YQK1+q21jte?=
 =?us-ascii?Q?ez/O8Zefz0HUchti27IDvUB5e9f0yO8a47TX6SP4HrSeQLhUpiOGIQ3l53+S?=
 =?us-ascii?Q?1BYsTlBR0mzDOVLD8zqtx1Yw+dUIo/TY7ez/Q2q65FbAjJCFRldywceiVDsz?=
 =?us-ascii?Q?DmUEDXO/6jWB8T/N3cpCnRp0Ie3/MSmnH0sES8+05GiQemGJmCcQZvTIb6ii?=
 =?us-ascii?Q?Y4GCDB+auQDhfYO3mHEPN9BFlVia+qTDY0rLlXW+FuG9JIbrODsHXwWUUNOK?=
 =?us-ascii?Q?mtTjLSbrMpIbHgpSkD+2PHedmO5d9vqCPwyDrK+LnK4kUsexdze/xnNdeJTU?=
 =?us-ascii?Q?q30tvrjwH812c72mSCpvYmndlawsn200IT6w/O5lVHz+JcKHnaObecO/s8+z?=
 =?us-ascii?Q?wR2nVI4b40Y0Bz2sLSG5h6HEHLDzR2Kv7pUstvFnqghlt7PZ8ZuD?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 15bb9a35-57e4-4b29-56b5-08df5ace8105
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:11:48.6591
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OMS6VQC6Y/JjFs4+L1JuibEXN0UUoXFDP4cMF21qShTC0RkyO2qwJ2JC5K9d1H7MzkjQppDFkNLZPQdIC8enBF51aIRI8Q8VrEJr8mXnVSFp//ihhNVxoNt7iKjb5C4p
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB7521

On Thu, Nov 19, 2026 at 02:22:45PM -0600, Wei Huang wrote:
> Configure the architected error log on vector zero, decode entries
> with the packing API, and report hardware failures from a threaded
> interrupt.
>
> Co-developed-by: Nathan Lynch <nathan.lynch@amd.com>
> Signed-off-by: Nathan Lynch <nathan.lynch@amd.com>
> Signed-off-by: Wei Huang <wei.huang2@amd.com>
> ---
...
> +static irqreturn_t sdxi_error_irq_thread(int irq, void *data)
> +{
> +	struct sdxi_dev *sdxi = data;
> +	u64 ack_mask = SDXI_MMIO_ERR_STS_STS_BIT |
> +		       SDXI_MMIO_ERR_STS_OVF_BIT |
> +		       SDXI_MMIO_ERR_STS_ERR_BIT;
> +	u64 write_index;
> +	u64 read_index;
> +	u64 status;
> +	u64 count;
> +
> +	status = sdxi_read64(sdxi, SDXI_MMIO_ERR_STS);
> +	if (!(status & ack_mask))
> +		return IRQ_NONE;
> +
> +	if (status & SDXI_MMIO_ERR_STS_ERR_BIT)
> +		dev_err(sdxi->dev, "hardware could not write the error log\n");
> +	if (status & SDXI_MMIO_ERR_STS_OVF_BIT)
> +		dev_err(sdxi->dev, "error log overflowed\n");
> +	if (!(status & SDXI_MMIO_ERR_STS_STS_BIT)) {
> +		sdxi_write64(sdxi, SDXI_MMIO_ERR_STS, status & ack_mask);
> +		return IRQ_HANDLED;
> +	}
> +
> +	read_index = sdxi_read64(sdxi, SDXI_MMIO_ERR_RD);
> +	sdxi_write64(sdxi, SDXI_MMIO_ERR_STS, status & ack_mask);
> +	write_index = sdxi_read64(sdxi, SDXI_MMIO_ERR_WRT);
> +	dma_rmb();

suppose sdxi_read64() already include rmb(), why need addtional one here

Anyway, all memory barrier need comments.

> +
> +	if (write_index < read_index) {
> +		dev_err(sdxi->dev,
> +			"error log index mismatch: read=%#llx write=%#llx\n",
> +			read_index, write_index);
> +		read_index = write_index;
> +	}
> +
> +	count = write_index - read_index;
> +	if (count > SDXI_ERRLOG_ENTRIES)
> +		read_index = write_index - SDXI_ERRLOG_ENTRIES;
> +
> +	while (read_index < write_index) {
> +		struct sdxi_errlog_entry entry = {};
> +		struct sdxi_errlog_hd_ent raw;
> +		size_t index = read_index % SDXI_ERRLOG_ENTRIES;
> +
> +		memcpy(&raw, &sdxi->err_log[index], sizeof(raw));
> +		if (sdxi_errlog_decode(sdxi, &raw, &entry))
> +			sdxi_errlog_report(sdxi, read_index, &entry);
> +		read_index++;
> +	}
> +
> +	sdxi_write64(sdxi, SDXI_MMIO_ERR_RD, read_index);
> +	return IRQ_HANDLED;
> +}
> +
> +int sdxi_error_init(struct sdxi_dev *sdxi)
> +{
> +	unsigned int size_order;
> +	u64 reg;
> +	int ret;
> +
> +	sdxi_write64(sdxi, SDXI_MMIO_ERR_CFG, 0);
> +	sdxi_write64(sdxi, SDXI_MMIO_ERR_STS,
> +		     SDXI_MMIO_ERR_STS_STS_BIT |
> +		     SDXI_MMIO_ERR_STS_OVF_BIT |
> +		     SDXI_MMIO_ERR_STS_ERR_BIT);
> +
> +	sdxi->err_log = dmam_alloc_coherent(sdxi->dev, SDXI_ERRLOG_SIZE,
> +					    &sdxi->err_log_dma, GFP_KERNEL);
> +	if (!sdxi->err_log)
> +		return -ENOMEM;
> +	memset(sdxi->err_log, 0, SDXI_ERRLOG_SIZE);
> +
> +	sdxi->error_irq = sdxi->bus_ops->get_irq(sdxi, SDXI_ERROR_VECTOR);
> +	if (sdxi->error_irq < 0)
> +		return sdxi->error_irq;
> +
> +	ret = devm_request_threaded_irq(sdxi->dev, sdxi->error_irq, NULL,
> +					sdxi_error_irq_thread,
> +					IRQF_TRIGGER_NONE, "sdxi-error", sdxi);
> +	if (ret)
> +		return ret;

Request irq handle should after clean hardware status.

Frank

> +
> +	sdxi_write64(sdxi, SDXI_MMIO_ERR_WRT, 0);
> +	sdxi_write64(sdxi, SDXI_MMIO_ERR_RD, 0);
> +
> +	reg = sdxi_read64(sdxi, SDXI_MMIO_ERR_CTL);
> +	FIELD_MODIFY(SDXI_MMIO_ERR_CTL_EN, &reg, 1);
> +	sdxi_write64(sdxi, SDXI_MMIO_ERR_CTL, reg);
> +
> +	size_order = ilog2(SDXI_ERRLOG_SIZE) - ilog2(SZ_4K);
> +	reg = FIELD_PREP(SDXI_MMIO_ERR_CFG_PTR,
> +			 sdxi->err_log_dma >> ilog2(SZ_4K)) |
> +	      FIELD_PREP(SDXI_MMIO_ERR_CFG_SZ, size_order) |
> +	      SDXI_MMIO_ERR_CFG_EN;
> +	sdxi_write64(sdxi, SDXI_MMIO_ERR_CFG, reg);
> +
> +	return 0;
> +}
> +
> +void sdxi_error_exit(struct sdxi_dev *sdxi)
> +{
> +	u64 reg;
> +
> +	if (!sdxi->err_log)
> +		return;
> +
> +	sdxi_write64(sdxi, SDXI_MMIO_ERR_CFG, 0);
> +
> +	reg = sdxi_read64(sdxi, SDXI_MMIO_ERR_CTL);
> +	FIELD_MODIFY(SDXI_MMIO_ERR_CTL_EN, &reg, 0);
> +	sdxi_write64(sdxi, SDXI_MMIO_ERR_CTL, reg);
> +
> +	if (sdxi->error_irq >= 0)
> +		devm_free_irq(sdxi->dev, sdxi->error_irq, sdxi);
> +
> +	sdxi->error_irq = -1;
> +	sdxi->err_log = NULL;
> +	sdxi->err_log_dma = 0;
> +}
> diff --git a/drivers/dma/sdxi/error.h b/drivers/dma/sdxi/error.h
> new file mode 100644
> index 000000000000..756a4fe45158
> --- /dev/null
> +++ b/drivers/dma/sdxi/error.h
> @@ -0,0 +1,16 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * SDXI error log handling.
> + *
> + * Copyright Advanced Micro Devices, Inc.
> + */
> +
> +#ifndef DMA_SDXI_ERROR_H
> +#define DMA_SDXI_ERROR_H
> +
> +struct sdxi_dev;
> +
> +int sdxi_error_init(struct sdxi_dev *sdxi);
> +void sdxi_error_exit(struct sdxi_dev *sdxi);
> +
> +#endif /* DMA_SDXI_ERROR_H */
> diff --git a/drivers/dma/sdxi/sdxi.h b/drivers/dma/sdxi/sdxi.h
> index 48e4631c621c..65e0191391db 100644
> --- a/drivers/dma/sdxi/sdxi.h
> +++ b/drivers/dma/sdxi/sdxi.h
> @@ -98,6 +98,11 @@ struct sdxi_dev {
>  	u8 rkey_order;
>  	bool rkey_cap;
>
> +	/* Error log */
> +	int error_irq;
> +	struct sdxi_errlog_hd_ent *err_log;
> +	dma_addr_t err_log_dma;
> +
>  	struct dma_pool *cxt_ctl_pool;
>
>  	unsigned int nr_vectors;
> --
> 2.56.1
>
