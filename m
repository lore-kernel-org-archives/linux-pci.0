Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796636778;
	b=U5IuQBAmwNJVgBNYTkDedf1ZONplSTS9bxeL6wfHrJmViGVUkXFYz7D2Hm4Y/JVCQEW9
	 qQD5MSl4XeZyV9Tq/UuYVQokxbaNWRzRYyHBAA1xU0kvw6T3D3JGHx3lSMNf8jFBt0ghz
	 tNulFkCD4I5C9NoudRXEdzTk/rYQ612lwsdVxAOCGDyCuzM6RNUxvsj6SXxg1JJEZ/1Tk
	 jrm12t/vhlGFrinAdEKkIdkzUDvVOZD5nlBNJS8OfVthqiLgWfSkk3pvHuctYdblcmkfq
	 9bu2yTHhYXctjM0MnjqnWsoM2ctRkOPq2twJ5ni3P02trn52h0FvpB9AhAhwZrWFhVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636778;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=BZd45YfJsOCeSkGi4x5zP6wayrpAEFlUdrnubOoFItw=;
	b=XE7Girc19bW/AETPu/wM4Hz2bZ7oEQsYZ86ID5DEEN9xGpfuW73BqCdj1+EwUkhN7xe4
	 LqF8dWHpgpEY8z4u7q25FAkMhgY8YNdxFGJe4ZPIepGoEP8SV82vgH3KobH4uP6Wtczxl
	 hkcVmBYmBaOI/lIW2NVMnwm6hGQBYiwuFa1KuvIrPWlhO36LZdacJVI2pubf3MEtrkmrO
	 31Jr6qJQsM6blIO3A973X4aYoaE45CP1RCMs8cbf7WC9orVoyIb2AOASVcFKrL596ehSy
	 e8POf4wWbZtUi5gj7L0P2wmV40zxJcRgHr11wSNmYN60QtowuakvKQVEybS6xoIxLKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=IwRphvGD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.34
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010034.outbound.protection.outlook.com [52.101.84.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F6D7606A338;
	Mon,  7 Dec 2026 09:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F6D7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=IwRphvGD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vtSSkghV6aKsIMaxD55oZZEwRMQJts1yQNW/TExfT283jMXrvI/nXgN/UdswAy4Tto+9xcGRlMY6Md/e/BHEJ1tFa170Gu6leuLQrcOVzR4LWzoB0jNhmFYrJKU0t5cyqV4qmQqoWj8bVTJ5ujsJKAOyV6tpWJKgpoB9cQa1sPUHpQwMNLPbctqoHpJOxkrLjpOHRmk9mhXm5ZhscfLvx2tfpguc7nRgeGoNZ+IEpRuvuMrZi07KK+nhTmlT8s0BSzM1of89s9YeRugiB9aSuxoBl5E8X/PGR7p3XXKMGOhXAtxl06hfpxcgvZmbPwFaBf9dF6U2oGK0r4IP+dw2Sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BZd45YfJsOCeSkGi4x5zP6wayrpAEFlUdrnubOoFItw=;
 b=g6f2N661uM3zmX2TW9D7olhIYoJHEhHVHWkNGE8VlbODNjOpQMfNqMAIAGcdwsI0uycvLO/++2ZdECZsZUuLP6l/r4DsjUeuXhws29vmUgYLY+MohL/5XDWhpTlxLjeiWBBa0lacbDpXlStSb4f1o6ZOEoL5KVEy8loefMA1EJNGQ5V/YCEf4gpLATZJdvgT3NWYL0wUdpTjxLcY8sCa5IuuubU/9cqwHxTRGEfU91RlKBFhDU7GoZKolGyS3J3rHECslZbfieSEpMt/GIql8Lc+tC89jXY/VHmGIoHNZUUlaBruKcYJceEqdztWTON/rHevE/y746sgJPmJh0ZbnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BZd45YfJsOCeSkGi4x5zP6wayrpAEFlUdrnubOoFItw=;
 b=IwRphvGDXxeipPC3wM2f5ip/tpz1dXL7ZkB4Gho7dCisEvAhsJN0O5MVgwzwMPdgSVmiNdkYcYqzSwy7Q0bWkibQuoUiXhKVOBj0RjXVQ5/up/jY9mm9TwyLPoAbD3nC5aDTRt3SvgK4fgGFFFZNM3cJmtctzkvV0AESr+pI+BezP7xdduNSg5mXJHWM50Ji80m/5CE5aCCT58CV+UnVZ+wL1x96ynmck0jp8IE6rWU0bcqcwar0VOj2ykNlPuaW4jx8B939VodVDaMGR0imKobBG3ffdgqOs/VV83RIRiRS6ii6D9TGgv9isorQx5Pq1SIt61fuQm6CUT8vj09EUw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by VI1PR04MB10028.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 09:46:09 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 09:46:09 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Richard Zhu <hongxing.zhu@nxp.com>,
	Lucas Stach <l.stach@pengutronix.de>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Frank Li <Frank.Li@nxp.com>
Cc: Rob Herring <robh@kernel.org>,
	Shawn Guo <shawnguo@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	LnxRevLi@nxp.com,
	stable@vger.kernel.org,
	Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: [PATCH v2 2/4] arm64: dts: imx95: Add fsl,max-link-speed to PCIe EP nodes
Date: Mon,  7 Dec 2026 11:45:56 +0200
Message-ID: <20261207094559.2858121-3-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207094559.2858121-1-stefan.ghetu@nxp.com>
References: <20261207094559.2858121-1-stefan.ghetu@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0123.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9d::16) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|VI1PR04MB10028:EE_
X-MS-PublicTrafficType: Email
client-request-id: 46267748-bc65-47ff-96ff-0a192da99ada
request-id: 27e994e9-a1d8-4b84-7b14-08df5446ebe3
X-MS-Office365-Filtering-Correlation-Id: 27e994e9-a1d8-4b84-7b14-08df5446ebe3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|7416014|376014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|3023799007|22082099003|18002099003|261028144727099003|10067099003|56012099006|261102123227099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261022113327099003;
X-Microsoft-Antispam-Message-Info:
	yHdNKzLQCDHL8htskjb/qOTmisxJ8Vo1Pkl7wCtw5AcjNH6CHsUQ+82PzeovTFxmgN/AeK6Ssom3UvBxq+MUD7Lf7Z2K9QsgFDC6NsVYgV1/SPBCfDuhWeAYEnCK1yzhXZsA/Z8sSBdZTBAZMZ0AxW7bl2JPmREO1epTXqyF3y50K1T0E4bpeRx8wVB/aOao8iDQbNwNWdTS0m99nJDIGuyvlDLcsYddGb08/I2QTYRPb6DqWLt2BrjgUfpOd9CFN8fC/3kdO2sfcfcsYn7otQMWrd3tnKq5j2xI7Dd6/xAjXBzuH7OEELFQS0nWk0GwfavOMH2cN+Bf7f0IwqEVh/MlA9wx8cD1JV1DdAmS9cd8JTIo0Yr0hkkjXtTb2EqUzUwVRglbDDq33PCXb7+wS81o/fhpf7vw6c8BY3UprpjsmeJ/0RukR0+AWIExzDi9Wdr5yimHVGyIFtyZ5AcjvgtdFMtU5HPSD7JOPQxUHrZfOblOpnkXwtk5puMkcSlAq/GrH+KMzSVyPyf90afe7FObP66+2y7JCwUDYEywf+YYI71XzYMEU/wpsMfeL6cMgUN5DmTHsIUgZjToOieML/JYuebv0KPT/hmrStsfawNBn8GSyzZ7YoTwsRZNJW1pnKldChqIdKxqJHo8CLFp79apg4k+tgOLmFMc3j7oz4Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261022113327099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?PtBss7Okyk+YoP9aXsuRZcJeRob0iw24HiYtVoG/Gtde5IuhVyDAQFP3XA8f?=
 =?us-ascii?Q?nNSHvb/nGDGWJNkFGj5fbJLERkcQgg6IEyndfN9xeSHx8nGnR6o7QsmAmIQ4?=
 =?us-ascii?Q?QwLnQsCLtblxglynVCC1JwDNSci/7KqJYbMz0ZQeK1ku4qwAlT8BOKQ6bNzV?=
 =?us-ascii?Q?sSxWA4cPk3pFr47oPjvf/7DfZ9tqTlUnnTmYUSGbRRNQVOTbEADTckKiCz+P?=
 =?us-ascii?Q?xvpghv1qwOFPJ71hgIybNr4JbPGi1016ZjJu/+/47en8cvREaNmNA5dFS4n+?=
 =?us-ascii?Q?6lwxcr8Ai6EYlNUWiodTo604DSAUwZjWKjHuVVjQ9jM5UTHQHvRyVSgGcrBY?=
 =?us-ascii?Q?+9YT26ADlWYb8VQWgL0EwRhckLW80qWVkXv3BMrq9L0ruBvMDJcyQPWoXJn1?=
 =?us-ascii?Q?dTm29/mrx+DenuwksEZLKSmcaki7XUbmK95bsdapNgaDvkf55WjvKslbL/uK?=
 =?us-ascii?Q?nw41VDTBsg6wjKRDy2ms6jlazdIunDS1+Fo1SrvfNTA84z06km6JNk0ooQ5Y?=
 =?us-ascii?Q?sNT7ookvIQQV6FGKpRIdzmEMAj0l8pliVvKddmV0PdF7j2+BDhj2B9gtN1Qo?=
 =?us-ascii?Q?L7T8OSGxzZRcj6oI0pUemyOIOa8B0J6V4oUrB1C78902X//T0mA/g93PQyVD?=
 =?us-ascii?Q?d+8WpQ96nxIkiOAEjb8W6LXhiS7fMivBMn+1+msXWhDq651GfJzGqfc69/in?=
 =?us-ascii?Q?p4QpBUU1OU4M8F7zZzqdNtWRQviIAEE+ngkzprQA2b4BJNO1iB7h1KMejTv2?=
 =?us-ascii?Q?y2BdHAHxkKAEx9GJ1H72YaQo0kk85FfeKp2fxqvTe6T8IbL/Bfu/UnNkkRDu?=
 =?us-ascii?Q?uhXy+C9AqJfcdOOsB0vIBHIfElKUoWGRPxujvQGf7jc4l308XissdBxOhLJv?=
 =?us-ascii?Q?H7fERQizQUGwy366Mjq5RCpnKj7VWlCXMGNTgmfZamqzyOy44OR7tjUFJ0/C?=
 =?us-ascii?Q?AXrLW2Ac3y2iavP/K1T5c9odtfvYfsWKD/xLxKQ1/78fxK17XVdgcx2yiUiM?=
 =?us-ascii?Q?69/cC0OLnUOLskJD3lI0BOWaAWv7X4T9bhCHpBho4SIKlpq/Xk1k0o8pik60?=
 =?us-ascii?Q?QeIeuEAv5pdfhvbeZRurXO+mFlSGr6udJBRUr5bpfi1U3uREiEyUFkurQR8k?=
 =?us-ascii?Q?uPdIdXVnc4OWLFGmXs5Zqa0veMff9nWWzD2RgOAE4RJMIZrHm2SjHfXhcvIK?=
 =?us-ascii?Q?JW5vWQxUeHjgPyGD5jWukIU3ObEFi3waaJUqfENdJg79bPAguyOv6NKYWJoc?=
 =?us-ascii?Q?izWEsbSAj7I1z9qPdxuU8EGAgB1Qy6Rn/iMhU++4K3s1aXVf2ulTPjlS8ox0?=
 =?us-ascii?Q?E7XwpHjRZM/kFzSPXkUimZK9BEr2e5Wnfwy78vSsSzYMYfYXjPisMAvQn8x+?=
 =?us-ascii?Q?w80/s5zuCZHExXiQmmQNwjRaSZlZUG1jck1P6OyevBuedmW5qCRNdNIq3tfW?=
 =?us-ascii?Q?nh8CySZ6BSOFMzXPI3vo4k/cYyvStV/Ftj5T2al7IMmRgCf+Le9UZIROVIQ0?=
 =?us-ascii?Q?flfmrmcBIfRO1PWqNWB+2BXEBee176CzEwQtNK+/KSY4rDv9Th81jIImM2aG?=
 =?us-ascii?Q?FpDJNL8mPbBAOVN3FgTufOh4qlDq0MaV4Bp1YmtOyYa1AGuzITyV1HozEO/u?=
 =?us-ascii?Q?5J+EXUnsSDNiMsZPOROh8hE9JAIkgUV7tg2KZi3pGitni+TfvGS6m8YtJDmH?=
 =?us-ascii?Q?6VDZG0PxHOb6HZ2e0YLF68wcrmk8H9Yh2mVoef2Bkp9Bejm/?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 27e994e9-a1d8-4b84-7b14-08df5446ebe3
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:46:09.3351
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Js3R3e604vJcvVAVPfy6lX1sf9vJ9vcMZt1vkb7eihg2RZgJ6nNJnfnKhdLtF/aCJyhcBtCojJ+MaOK5yWxP4A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB10028

From: Richard Zhu <hongxing.zhu@nxp.com>

The pci-imx6 driver initializes pci->max_link_speed to 1 and only
overrides it from the fsl,max-link-speed property. The i.MX95 PCIe EP
nodes do not set this property.

During endpoint initialization, dw_pcie_ep_init_registers() calls
dw_pcie_setup() through dw_pcie_ep_init_non_sticky_registers(), and
dw_pcie_link_set_max_speed() then programs PCI_EXP_LNKCTL2_TLS and
PCI_EXP_LNKCAP_SLS to 2.5 GT/s. As a result, the endpoint is limited
to Gen1.

The RC nodes of the same controllers already set
fsl,max-link-speed = <3>. Add the same setting to the pcie0_ep and
pcie1_ep nodes.

Fixes: 3b1d5deb29ffd ("arm64: dts: imx95: add pcie[0,1] and pcie-ep[0,1] support")
Signed-off-by: Richard Zhu <hongxing.zhu@nxp.com>
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
Changes in v2:
- None

 arch/arm64/boot/dts/freescale/imx95.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx95.dtsi b/arch/arm64/boot/dts/freescale/imx95.dtsi
index ed5f4759f05ea..5e039f8d8191d 100644
--- a/arch/arm64/boot/dts/freescale/imx95.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx95.dtsi
@@ -2024,6 +2024,7 @@ pcie0_ep: pcie-ep@4c300000 {
 						 <&scmi_clk IMX95_CLK_SYSPLL1_PFD1_DIV2>;
 			msi-map = <0x0 &its 0x10 0x1>;
 			power-domains = <&scmi_devpd IMX95_PD_HSIO_TOP>;
+			fsl,max-link-speed = <3>;
 			status = "disabled";
 		};
 
@@ -2117,6 +2118,7 @@ pcie1_ep: pcie-ep@4c380000 {
 						 <&scmi_clk IMX95_CLK_SYSPLL1_PFD1_DIV2>;
 			msi-map = <0x0 &its 0x98 0x1>;
 			power-domains = <&scmi_devpd IMX95_PD_HSIO_TOP>;
+			fsl,max-link-speed = <3>;
 			status = "disabled";
 		};
 
-- 
2.53.0

