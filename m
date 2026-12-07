Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796657567;
	b=PzmJNHUkTR3sVPyKlr6QU58pMJW+QT4f+4dYrEAAFz6Xzy5dcOH4qGiZxcZlDMvQ4TvY
	 BwEcYzmt6tX2DKTumYxL4ef+ZteqdcbAP/DK4i91a0R6lgBBUJdD6qV/33rSH1zvC0+US
	 /Qffr3zfBAGua7yU0SFrlHw/zzipsmf/ENc9o4Vi4nMp90zSu+wpI+r8qlZcWEmjxy0UB
	 wJ961CG/vvsgnxHnlZWGpnPG9+0pxvwsjzxcFVXfAZsenwF5G0B46SDG3RPGMmDUVuUAG
	 gU1zxMh1zX4Qr9Y+x1HQpB+/1oPKI+k8cp9m2fpx2e37ElQdfPszomDjVfiYlwZLoRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657567;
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
	bh=hat0zR6byxVj8IDjnQeA4zF0JoL7+blYhSC1wHumSZY=;
	b=uf09aDiRHjF+mFkh5LxFh1gykQz3BOOmVkqb5UcfYzvNPs7oao5bvbNzGMG4lH+1X3sp
	 NrJ8leLW5FUUYUDtCHX64wyZE3C284WZq0mRgchc/JUHJDxWpFElRLCjNSNmTTZLyGkSz
	 y1xUNXwGl9uohx36w7SyR3OWIMTqazRATh9nL5K0H+GjuGIb7tpmjjSOlI64KQsnKHNzd
	 AuTwg9gBUkoGTHjDDcGwQmJm46DTLsfe14zv5Jum8f6luP6HzMSDhxc6RiBnVcz48TXxf
	 Feef92GXW3KhrbYzGI7D6k3/bwylWn48I/pu+CTyR/p7LF6Jos4ZgkUkQmVCZiZGgGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=tyUMJ9M9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.28
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010028.outbound.protection.outlook.com [52.101.84.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B828E606A680;
	Mon,  7 Dec 2026 15:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B828E606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=tyUMJ9M9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ndf0428RDN9va7LFZ6HC1p1x4/Cx294Exrl5jfcbsz183a2+1G3dGfT+CEjI9z6KRJ/xWd6D4DXxEDrVHRvbHbCW2OrAjTHLKT77R0ppsY4VYsjuogcHH+X5oWqlgrjiQw4obKqOsToxP6CWmMMiNeq4X0mDTZQ9iaBuu3MTYEJIAbKATJEJxJ5fDjvyKAdKVVWNitnjHsB1n/obRKNxvfoyNjatVf+6YzEBr598890BEW7zTAnzVcY8c33AHkHzo5SwBSWJtkkNlHCKCVjgzBZYIhU8lRI7TVMy16Ez3Z8ZwFWepkomvLy9ZDHSUCdlKBOfagg1rMDV/Csshvpk1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hat0zR6byxVj8IDjnQeA4zF0JoL7+blYhSC1wHumSZY=;
 b=o5/j0h7S3IVi6cAPbWgjP0IthTyMAvFUR+92bHhsie9J3tXwBwJUeOY4nVwgWu5sKqteQMov0VpSiwdM+WbkCkHlWjrYb7ngGxm0J/7BfSng6DwP0BtpZX0jJyt3jCvyMgmphtKKjHJB5zyl6EhuS9flYIRK+40E1uuBUq0qAkdiU8iDCL4W4mzPwQBz4R2pAlvlnmrz3+ZWgMt20b96IsCdy3DnF6zCQfrav/FKSHzrfw4fmEDcTM8GxC+dMm+ZWX1AXwuHSVXDtQsUyhuwdZisZLEGdrzFZuOxjIBGcvTWNayU+CNrrR6GnM6hl/0Yqx7UxOw8zsgupmdye5qLkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hat0zR6byxVj8IDjnQeA4zF0JoL7+blYhSC1wHumSZY=;
 b=tyUMJ9M99/qVqQBC31zW3d9nC/tjnErYfHAKiuD8LG/lyndL9wExScVaXPjwyTCuWj81zPcegxsSNucWV0M55vROep9t22+czR6Nrx/nIFcTErd3YhA6HNThVJlMVTKVFM1sLUONWLhkfWs6ehdXaLJK652c97Rzhx3Zcpil5OzhTDCub/lzGl2FALJTsF3KxYB6JUMAww60f578kn0bvt/zGgGtRAcwT6rKNgpTGE3Gf5ZxvTpIlgb2QW4WPNdkZ061+u7o/fZoo59hScqW2wEkjwdcArvMhr8gl1ayGcan8K4Da0ltEEy84IFFy9Qd5jikSQpChnyad13OhckYUg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV1PR04MB10941.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 15:32:39 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:32:39 +0000
Date: Mon, 7 Dec 2026 09:32:29 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: Richard Zhu <hongxing.zhu@nxp.com>,
	Lucas Stach <l.stach@pengutronix.de>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Frank Li <Frank.Li@nxp.com>,
	Rob Herring <robh@kernel.org>, Shawn Guo <shawnguo@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, LnxRevLi@nxp.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 1/1] PCI: imx6: Add default max link speed to i.MX95
 driver data
Message-ID: <axbRjc-OFib2RkrX@SMW015318>
References: <20261207150040.2949859-1-stefan.ghetu@nxp.com>
 <20261207150040.2949859-2-stefan.ghetu@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207150040.2949859-2-stefan.ghetu@nxp.com>
X-ClientProxiedBy: CPAP307CA0011.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:3::8)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV1PR04MB10941:EE_
X-MS-PublicTrafficType: Email
client-request-id: 18dd7ad6-51a5-44be-9d56-6711d1d54e17
request-id: b2d3f8a4-ada2-4071-8d58-08df54775369
X-MS-Office365-Filtering-Correlation-Id: b2d3f8a4-ada2-4071-8d58-08df54775369
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|7416014|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022075727099003|261021123027099003|261026121527099003|261021121427099003|261009223027099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	mi8xZGocT1pYq9bvXtgUOzoBsb8sMdfbx4dUMGLomF0faeebRIkyIHvO1dVpmlYh6l+GS7jNB3/xMSQP8MUoG9l680Zlrw2fp4in+g8OMhKTl/sDP/CzUD+IrMGk6mWetXNFDdmo7N13nU5nakNRoqOxvL431/LbSr/KXxWuUutfr0CMH6k/w3IXhaQaABkwpFmMQX6tbo7Zs6awl7p8Z0sgGhMuNO7DqWfyCLr3YTnS1q2QIWnpqEMt/DG9t50J44QHM4R2mPMVZ2HPlq2qNDCotznKBzMya3orX4dyeyKgb2hLSefytYAoah46SdCBRM2aIBVd8iUjUx+pFn+uJMpLHQXPwEclg4y3ceDNGrgT1nHRcraDn34iVfD3x7IEtmUtGildEz7fdW4NySvSUd0nzilP+voDFOjZor+N+J4qPdzLSS73HEymZRN4DQGPG8rGku2VLaIqEa8VIc2xE/lq+5xECGjtzdcMztC+x7D//QiEBmksgv10by+gVzDfQ1Qb+CY6xw15nDwJMaar7pVw0aNZJPRnFDl6JsrenYC/qs/KHd/eqKxytCwI56xI2GriN1QzJmyKIkN4Gd2Ds9BpjzDYfzcwpscRo8j90+SCmest7yKqFJZa0tuu/UdVjRQtIAjViKi5HsKau5EB7cnQRLspGILpGHGgK+LLOaI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(7416014)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261021123027099003)(261026121527099003)(261021121427099003)(261009223027099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?jk1vL81inY0fWCviBnT3VlDjqi53yyYSHAgkv2Ol5eGYG9KITRYTKh3z9dtE?=
 =?us-ascii?Q?XpXj0t572ZtrsSf07WjybhpOKcuv6CBAGl1jOi8pdxxB6bf5BF0RV8YkiABR?=
 =?us-ascii?Q?EqgeVG4X4fOiR2EP17Qm+Bum1tXBebcgdQciew8ombjnlMJzUJ276JI4SZD4?=
 =?us-ascii?Q?R7IAstqv5mUPLqVhls+JmFlqwz5hi5JJLOAahYig2fAcrCxjQE5UcutQCj9a?=
 =?us-ascii?Q?f0ipDfrprYzMc1fyv5TpuYTX8snTBfQq+2P8CnCO1dZCeJZkeXV6Pk6QUCRC?=
 =?us-ascii?Q?MZko5a5F+78X9PknJkShN0hIejQP9uTi5FZI8VyUAw3nHdKuTb5N9I1HOjhU?=
 =?us-ascii?Q?LtqAQc5GfNigOlWm8Eg83WgGUl5Tqyy8mpaQxoziNLASYN9yVBhBXsKDXrq7?=
 =?us-ascii?Q?jSYlCmikAMkjwaFC04iB4kiw+kHhtR5qVTPvehiHYOu+5PrMMsDwW3tqG29B?=
 =?us-ascii?Q?E+K5AjZro/WI4Lc30IPM4MtbRyfN5sF+2WuYeNq3qw7kh2TOUDK8Vyc/JYy3?=
 =?us-ascii?Q?vL8MhvdP1UesouqpCuVrR78ZTkX05B/0SdhAv7QjL6Qjo3lUKh7kS4KM6whU?=
 =?us-ascii?Q?lohwKRl/eBbc2PD4/aNXCC7Mmrw0SOXwugRO/dUsBIYXmUMVd9HNaCohMn6Y?=
 =?us-ascii?Q?MFzTKaZJ1WYo1tXLyu+EpZyf4YfLZtAuawA8PNHjcZYW9wAJf6kK7iqXGO8N?=
 =?us-ascii?Q?0H5InT/vJ6QXXl0iYFRHxiSHJpZnRi9Xe3TOgqM/9Fp61j3dxU1qo9EL4C/H?=
 =?us-ascii?Q?iAamB3hWnL3VDMdCGze5G5wIw8T3raoRnpMDjEqOvFimRO5c4nwnZSzWUPG1?=
 =?us-ascii?Q?BrtmvIP96rCjKiJITA3YqFdk6QABHEE3jWoZEBlFCbCEREn6cqE/s8B7wDsO?=
 =?us-ascii?Q?GAyqin17lbpok9SsTK2QPHuJL3tzEnQAmMHEZmm2EVd/IsJFgrrpePHs39S5?=
 =?us-ascii?Q?LjsorccunFmqGjO9gGvuXzEJyGlMlk7TNFhekyVgipcEw+xMzhGy+AffJbMN?=
 =?us-ascii?Q?8xCWWZIEpLFFh081t5SL6/SOtm4W0cyW6PZkpL4v+J9CpiEVynm0F/sphCwE?=
 =?us-ascii?Q?ds2UYaRsKXBZBjkvbcHg+R3ADXB6+RsHrYQaOwbq3/R2066xjD1JRIDsB5df?=
 =?us-ascii?Q?3YX28i3DM6Bfa/46nxG3Zw3pYW00poK42FCHkSL8jFteeFK0J5ATyl3W2iXH?=
 =?us-ascii?Q?/SkGktwxMfb6CTtaAWzo5PQ+sJb0KlJVv/FzMWpfwj8NbCgXkg7WFKn3Wr8d?=
 =?us-ascii?Q?4Pf77/TXhMJTTKnEe/xii7U+udYaj1N4iiEj0Oub5Lxiw7Aqr12VodIqSrj2?=
 =?us-ascii?Q?pYJZMKzI0mS3bZA0CKPzDZcZGb3jL9/mCXLbGs2vT/YwivoOsL5vu0/kZips?=
 =?us-ascii?Q?W/JYUICfHzcXgyovzsbRbvD3a8eyMzj1qTN8G3FyeJN567dH2qaQ4LZjQywy?=
 =?us-ascii?Q?qYW9p5bklhO3WvBvQJe47Ovb17PHi5OyujXWpjw0JiBXlB8IFrCbsQZ2rv0v?=
 =?us-ascii?Q?p0kl4wmabZtpfqatSyX+ICleZy25I1XTeb0wcHYwekXL+Q3cEwmVkmq7e9Y4?=
 =?us-ascii?Q?aJhSohitiF7cFyN9PqsuIOX3jfd57oHdiyR0XI8FSa1F58CiBdVJrBfbZtYv?=
 =?us-ascii?Q?SEn0J22UkajEF3wn8JOZXaF1G9CZSUvPUSquRkjDOFDWMUKnTUfmCPOBagXN?=
 =?us-ascii?Q?tMDQYE8ZMqq91HCwb2f4MmevcQV1p2vX7NhIrqOxp6mXZMq291Gk9bSJC7jK?=
 =?us-ascii?Q?mnjO1RNSaS0HX6uYC33qXWkLRXxd0yfb+N1sjmZErYrQMGTxet+l?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b2d3f8a4-ada2-4071-8d58-08df54775369
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:32:39.0072
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gbpX5tZokgqeAeeA9bKMRnRaHl6mtd+a0BFdMgo4/juZxLfeB8wch5xhNc/32eSUNjqRgqak3SmEdLE6HQEoUy5OmoBtpfw+gHhScuyqFK1X3JWvxckHNg+ZYGbzJMX1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB10941

On Mon, Dec 07, 2026 at 05:00:40PM +0200, Stefan Ghetu wrote:
> The driver initializes pci->max_link_speed to 1 and only overrides it
> from the optional fsl,max-link-speed property. The i.MX94/i.MX95 PCIe
> EP nodes do not set this property, so dw_pcie_link_set_max_speed()
> limits the endpoint to 2.5 GT/s (Gen1) even though the controller
> supports 8 GT/s.
>
> Rather than duplicating fsl,max-link-speed in every DT node, add a
> max_link_speed field to struct imx_pcie_drvdata and use it as the
> default. Set it to 3 (8 GT/s) for IMX95 and IMX95_EP. Variants that do
> not set it keep the Gen1 default, and fsl,max-link-speed still
> overrides the value.
>
> Fixes: b7d67c6130ee0 ("PCI: imx6: Add iMX95 Endpoint (EP) support")
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
> ---
> Changes in v3:
> - None
>
> Changes in v2:
> - New patch
>
>  drivers/pci/controller/dwc/pci-imx6.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pci/controller/dwc/pci-imx6.c b/drivers/pci/controller/dwc/pci-imx6.c
> index 38a59795f98f1..149c1c3a4c155 100644
> --- a/drivers/pci/controller/dwc/pci-imx6.c
> +++ b/drivers/pci/controller/dwc/pci-imx6.c
> @@ -146,6 +146,7 @@ struct imx_pcie_drvdata {
>  	enum dw_pcie_device_mode mode;
>  	u32 flags;
>  	int dbi_length;
> +	u32 max_link_speed;
>  	const char *gpr;
>  	const u32 ltssm_off;
>  	const u32 ltssm_mask;
> @@ -1973,8 +1974,11 @@ static int imx_pcie_probe(struct platform_device *pdev)
>  				 &imx_pcie->tx_swing_low))
>  		imx_pcie->tx_swing_low = 127;
>
> -	/* Limit link speed */
> -	pci->max_link_speed = 1;
> +	/*
> +	 * Use the SoC default link speed, falling back to Gen1 if none is
> +	 * provided. The fsl,max-link-speed property can still override it.
> +	 */
> +	pci->max_link_speed = imx_pcie->drvdata->max_link_speed ?: 1;

Can you update all drvdata's .max_link_speed? I suppose only imx6 and imx7
is Gen1. You can check related dts.

Frank

>  	of_property_read_u32(node, "fsl,max-link-speed", &pci->max_link_speed);
>  	imx_pcie->supports_clkreq = of_property_read_bool(node, "supports-clkreq");
>
> @@ -2183,6 +2187,7 @@ static const struct imx_pcie_drvdata drvdata[] = {
>  	},
>  	[IMX95] = {
>  		.variant = IMX95,
> +		.max_link_speed = 3,
>  		.flags = IMX_PCIE_FLAG_HAS_SERDES |
>  			 IMX_PCIE_FLAG_HAS_LUT |
>  			 IMX_PCIE_FLAG_8GT_ECN_ERR051586 |
> @@ -2243,6 +2248,7 @@ static const struct imx_pcie_drvdata drvdata[] = {
>  	},
>  	[IMX95_EP] = {
>  		.variant = IMX95_EP,
> +		.max_link_speed = 3,
>  		.flags = IMX_PCIE_FLAG_HAS_SERDES |
>  			 IMX_PCIE_FLAG_8GT_ECN_ERR051586 |
>  			 IMX_PCIE_FLAG_SUPPORT_64BIT,
> --
> 2.53.0
>
>
