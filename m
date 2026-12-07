Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796636770;
	b=tSx3Ep362B0ncTUsij1J+IxoXz+bRz0wg+eEZ3PqduA+N1pCIYWBJEAEOV2udIu2svhC
	 iQdPTEAk9ckOihtJApJEysMzyUsS5pPh0qsY6egsW4j279XlhAJtDXvVic8UXp0SByafJ
	 Og6JEWC4zZPL16NFWI6dUjmvnD0eXIWz20V+3cexjEKxMIxnnKFt7mK+zLUcORWHxSPOa
	 vmMkRxJ30RQnIGOQAMfGin5y6Wa9z3dwShFHYFUE6Gmbb0i34EwUf8owNJsox5SwJNuJi
	 Zt95bWa24O8LZB/ZXQSpg3ET3ziv6pLQfdPn80FhJ/ZLV4afQZvup39wSnwuocIMIvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636770;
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
	bh=KkHxfHjcvpSzmq/ZQ4erOXPewdTz4x0wuclEtlydYbw=;
	b=aPuKqukgm3zUw7Nv0Wn9m7PDZ/bfO449t4VFj4UMJmhrpFH4oRD1TWlYlpmIiNdvvVp5
	 8UX81TY1RMtc4B5ma67EDYcKs1mM4aB/duJ9Blu8k035OXO7wAfBCZtfl/cUY+XftspFC
	 iyC9xzSBSHN7YuxSXnyQLNfCbun9HItsyNdODVCQ5eAPkfz0s2Caz0tc8CU8B/wWlfv3N
	 qd96hDzMPglJtAsJM81wmzHJU79SWL6WFq9vVYbHmvbCtMLRDf17VIQkbTo7gK7EbcvL7
	 5z640i8UuKE5NTxwOB8K5t/jP+E6BnKo0ujiVyM4gtU29aVL1wd8NM/hqAoXdzozPZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=MibvWFIo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.36
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010036.outbound.protection.outlook.com [52.101.69.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB939606A330;
	Mon,  7 Dec 2026 09:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB939606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=MibvWFIo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o85hE/JIMYsBgOgM3UUlaJoQURrxv0JXtc14szFD4or5krDQVuBrwjWsoNLX13mUYdRan7l26sQ6o8pZEMbyptV6yUUtzzW9MtuM877I+yRB/ALsn2xXOu0NSC3GfOfClv4N+VyMwgAzLTsJisyaUO/QNyuQKGvQ6/eepxq+KL7b1lNqD/9TM8edSM0LyAJJn3c2jda0+QvzSVrOLHC4jSSpN31SoCA6E5Fo/UO2JuaF8PiilKDayviDsE4YeqdJjxZgBYYhIMbcBpdeUzt1eowoJrriZFG4JCVDN0msRBm0dpK57o12sk3aaR3cd+cupJG8k9OnLE9ztDuO/IR9Yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KkHxfHjcvpSzmq/ZQ4erOXPewdTz4x0wuclEtlydYbw=;
 b=rDhJrngYarL61PxyGXTEryEq4TlENvS56LD0QpKw8rcDNKly7T/F/BdeeUNQahnpgPAlsa9JZ9gXhDMiuiHS/mfG7Q3PoYsBaKImzkdGfOIjXWGXd4mWU8YT7Lz1jUMvJ878iu+bKEq/KpYnih6LSYjbv+bwi8/otU677Mgq0iWhbNCDGuGfu4Ngopco0VqinETpckaoVCKA28CJY5ND9RJ4kbHL/Bq8ZLehsdFtRTjRFRJPiIQnCmo2E+B8bxGYVN9H6nR4VnLHocWhhqjZPg+7U1H9UVfo4at5Q1EeKcP5YdNcH2q1vSnJAkGCKBGnXNllD79uWeQIPRJGfy0xEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KkHxfHjcvpSzmq/ZQ4erOXPewdTz4x0wuclEtlydYbw=;
 b=MibvWFIoc/Gp3vFmOQDhUAk4B6c7D4yRJRmGekTPgp0AXmLmo3ysJkNTEEbIWCZXw1lSVofhGXZHPqz/QGET1Eia1sret84N5CQvT/iJ1z6VubyNfuh/UO9JWU/r+39EC+eqeWa9ZKvn+ZSrVcM/IHNyGxrM9G0CCALpY/AvnV9YS2DTn+1QbpYS7V/C83uNND4VDfZ0EaT/ycQxW/6D5jOqU7dD6/+toGnxHS3CQL6+GMAfxpctZBNd/fhzrfFvRz6QBHAxdvAl/gWkDTh7ntJcsh4B6p5k3bU6gKQ4o2E/otVwaHonjuIzWI4pi3QMFeHr1zEULjxoQA4ISVOrjg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by AS5PR04MB9769.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 09:46:06 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 09:46:06 +0000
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
Subject: [PATCH v2 1/4] PCI: imx6: Add default max link speed to i.MX95 driver data
Date: Mon,  7 Dec 2026 11:45:55 +0200
Message-ID: <20261207094559.2858121-2-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207094559.2858121-1-stefan.ghetu@nxp.com>
References: <20261207094559.2858121-1-stefan.ghetu@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0116.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9d::9) To AM6PR04MB4472.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|AS5PR04MB9769:EE_
X-MS-PublicTrafficType: Email
client-request-id: 731c2c48-1c00-4b09-af12-f8fc584b49da
request-id: d6cec438-1480-4781-2134-08df5446ea12
X-MS-Office365-Filtering-Correlation-Id: d6cec438-1480-4781-2134-08df5446ea12
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|366016|376014|7416014|23010399003|10067099003|261102123227099003|56012099006|261026121527099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	94APDbPJmYxRRj1RzXZl8AbtVyk8H4LHl/IiFk5SbL3ROEBXaoPjB1LOHGZ7hB8BlrUNg9lMx56Bo+fAa1x6aP71CnOwzf7Qaq6yV584h0D8Pfpi7OW/yg3G4E6pGr+Qh/YF5iTP4Eic2eF7Q35ewoFbcGL58BlFf+sy94Pl9oE3Et6R6c026T5VF1272b+0Jvr71kihfp7wChKb66hBoiawxCB16/JYfEqPJZ22l1KHeHh5hKndMbnFul1CxrZHG2Rmq4ZnerBhGDNU7t5iPEYdYKaLtZCu14htSuXPwGpGakZn7xS6KuG8r+8adUA7KzartUICeAywSMrYZUO47b/4Uo+m99ZQwxhUS592sTSyL7Fm0YqkoSUItM1T5mpkPaO1NtRAEE40O2j1ZPkpyEaf4/zXyYMY6DTTdemoYEnancCsOWYBKVjfggonEirza4wtkBnDoY4LRS0KlznXDK3m0m6xf7jBZukEWwlxaUI77xQFbjHM5xehymSXW0tgDE+GzkXuniOomZV+NJmKQqq7agQoYfywoC0797r+WYpRw5pFhwyuRzrHcBqz/n1fjlrdbB2arkVq8adEy02SJeiMJ3oJzoVWAdYKVqH5b30mdMUsDTrjxAceFMcIhVokqLtmStEkHsnsKA7KE8FT2KNE82kacKggTLaZGl1VFIo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(366016)(376014)(7416014)(23010399003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?UlvbhjWgYwfZ+4Ru+Br4tgPn56V4FXvIHpWWOUc1fHhttvTd/AYLWC93WD0Z?=
 =?us-ascii?Q?zuzbfNvlNIFFRQEJWkumo3WL1yU3xA7R175TLq6T3fuqq9wVPVPiMuYQ7AKb?=
 =?us-ascii?Q?pQ8NuJfwrwVFCD9EcZT+DvsQPPjdeZKWegrA0xsv/M/KX4D91UkTS85QEMpQ?=
 =?us-ascii?Q?Gi/LA0+NQBBJ3FVkn9qEjVBp2KTOr56l8ObO+jKM+ioYsLxeVwAjA1Lar5eY?=
 =?us-ascii?Q?ck9ma6n8CcbJ4fwbnb4NJ5ecoSBuURA564luPgN1utOOc2vmTmTVOpKksXAN?=
 =?us-ascii?Q?h+bB05ZZzj00nfWmArHXUrCKqy8DIvaufWG9iru0biNauD7LIDE41SDKCznx?=
 =?us-ascii?Q?QRFxlaY0Cd4MSRTHat+jhOJ0NvS4TKb2mf32Kg1WK7IP0stL3Pls2Dp5WahI?=
 =?us-ascii?Q?duxjcakcoByDi2b/cqOWOp63PiDSW9qq1/VUbgUFViv89qTHrgNDEj626yVl?=
 =?us-ascii?Q?e8t4js+NaEM6wSBIpKj3yUM9JEjxFfWRaUKtArbdTc6E/7eJ7VxbsBLblGVP?=
 =?us-ascii?Q?lKXsFgdWRksWWaTaICWs1RY5tK/74FKDuCBu6EXZJ6Zyz2sHHQR1Jy0UAXts?=
 =?us-ascii?Q?7UcM2sQO3Q6yIc1e1ghIYIw9CRloeULTlQ3ecwRpzR5u8e4ETrDuQ2nlgjFm?=
 =?us-ascii?Q?rh2hY9all4XBJUiUSyVnJtqycbnpyGZQa9tV8jwyEbzxt4YbkFBAgHKKBlKR?=
 =?us-ascii?Q?MBL+M2rcew7HzR6n7dz+kScBawhANOJIpt7KHVe4Oe6xOr7fWEFx7fMUdysM?=
 =?us-ascii?Q?24htw6KXK0NhY5a8mFJ2iI89rgw5ibGshsFgqLTK5069IR28TnA0BW8kSdOI?=
 =?us-ascii?Q?f6LANJ/a14aTiHBF3YFsnWVF1N3JS3oyLopdMyMGBKpw4DT4+UPE4smB74WB?=
 =?us-ascii?Q?fuAdSzs6IQbP7MtdveQu+Inf0bfPgnXJW1bZ0r0JZz9Uttw9CXT0WwxHClMK?=
 =?us-ascii?Q?ifqamaVldGDiUn2mI2X7J8mQ3dRzRw4woB4vk32LQFYqhhLw17ewZe+K3nnE?=
 =?us-ascii?Q?OycKU3Iu46UfeYRD7s43IDtZAyKRKkOKhPAwClKVSIkd/nti/6TFWVLG9cxd?=
 =?us-ascii?Q?NUfIeLOYCJQRJKhfSLoxK4DGJqo24A5tW8CmUP8yOykFX0qVwLRV1Au7q/0M?=
 =?us-ascii?Q?FO2Ln5VpvZ4qgNZJsT0xq8PiODZW/Xc6eKvzz9FBqLxijHBq0I4xBfkfuoN4?=
 =?us-ascii?Q?TWgEmLAyZU+JGHBVpvV/oYjTcrVGnBkrPtJcP5YQ+PByG5pDwZmWeAKVZ5/T?=
 =?us-ascii?Q?7t+C27dTHW/Y2U4esAw5mBXEUko5q11gBtaaEp3Oj++h4xjRhHMiMKyOW0ya?=
 =?us-ascii?Q?SCa9p7QXmpitN0KaWjNRWmemD4hUOxgm8rBDQXC93uxgPbmg/vYxtvnKm/yM?=
 =?us-ascii?Q?u6nQ7yIUc7e0biRF4IftJkpTgFEISGBi1/9G1S/on8xEfKkKe734nsDGBMGx?=
 =?us-ascii?Q?uY+doeYPCtLGGMMTtq4X+y5UWkPTKhady5jhUNqmKHAlcYvJBKnt0cNm8Orv?=
 =?us-ascii?Q?SttJxF62yftVK//zsn4Y5RUnwwUAVUEKsX+oEIcTum5jjdb7dZhT7Vj9VsV4?=
 =?us-ascii?Q?/H1tBnKTqJFQc3/XvDJ4OIE7yqWEr+VKMggVRQLBD9QxMr9E2tZUKuwklow4?=
 =?us-ascii?Q?hzRWVYZH3cfJIicVy1qGQ1ScuOWLbTxviIirzDVmjlZl8IqcGHeNAESRE+CX?=
 =?us-ascii?Q?9sZ6b10QIM/mgMcov22dQmdvN9MbB5fZH6mj8mX/dKptr672?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d6cec438-1480-4781-2134-08df5446ea12
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:46:06.2955
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KXb1SF8wKnY5CxV4FtMaL7Xjh6aZdsVhC8ZkrJrtZxlY86VAxxrp65GHjzsEIP8wZVlnUuDazbwXt4q0PWsH4Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS5PR04MB9769

The driver initializes pci->max_link_speed to 1 and only overrides it
from the optional fsl,max-link-speed property. The i.MX94/i.MX95 PCIe
EP nodes do not set this property, so dw_pcie_link_set_max_speed()
limits the endpoint to 2.5 GT/s (Gen1) even though the controller
supports 8 GT/s.

Rather than duplicating fsl,max-link-speed in every DT node, add a
max_link_speed field to struct imx_pcie_drvdata and use it as the
default. Set it to 3 (8 GT/s) for IMX95 and IMX95_EP. Variants that do
not set it keep the Gen1 default, and fsl,max-link-speed still
overrides the value.

Fixes: b7d67c6130ee0 ("PCI: imx6: Add iMX95 Endpoint (EP) support")
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
Changes in v2:
- New patch

 drivers/pci/controller/dwc/pci-imx6.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/controller/dwc/pci-imx6.c b/drivers/pci/controller/dwc/pci-imx6.c
index 38a59795f98f1..149c1c3a4c155 100644
--- a/drivers/pci/controller/dwc/pci-imx6.c
+++ b/drivers/pci/controller/dwc/pci-imx6.c
@@ -146,6 +146,7 @@ struct imx_pcie_drvdata {
 	enum dw_pcie_device_mode mode;
 	u32 flags;
 	int dbi_length;
+	u32 max_link_speed;
 	const char *gpr;
 	const u32 ltssm_off;
 	const u32 ltssm_mask;
@@ -1973,8 +1974,11 @@ static int imx_pcie_probe(struct platform_device *pdev)
 				 &imx_pcie->tx_swing_low))
 		imx_pcie->tx_swing_low = 127;
 
-	/* Limit link speed */
-	pci->max_link_speed = 1;
+	/*
+	 * Use the SoC default link speed, falling back to Gen1 if none is
+	 * provided. The fsl,max-link-speed property can still override it.
+	 */
+	pci->max_link_speed = imx_pcie->drvdata->max_link_speed ?: 1;
 	of_property_read_u32(node, "fsl,max-link-speed", &pci->max_link_speed);
 	imx_pcie->supports_clkreq = of_property_read_bool(node, "supports-clkreq");
 
@@ -2183,6 +2187,7 @@ static const struct imx_pcie_drvdata drvdata[] = {
 	},
 	[IMX95] = {
 		.variant = IMX95,
+		.max_link_speed = 3,
 		.flags = IMX_PCIE_FLAG_HAS_SERDES |
 			 IMX_PCIE_FLAG_HAS_LUT |
 			 IMX_PCIE_FLAG_8GT_ECN_ERR051586 |
@@ -2243,6 +2248,7 @@ static const struct imx_pcie_drvdata drvdata[] = {
 	},
 	[IMX95_EP] = {
 		.variant = IMX95_EP,
+		.max_link_speed = 3,
 		.flags = IMX_PCIE_FLAG_HAS_SERDES |
 			 IMX_PCIE_FLAG_8GT_ECN_ERR051586 |
 			 IMX_PCIE_FLAG_SUPPORT_64BIT,
-- 
2.53.0

