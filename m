Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796655658;
	b=h57ttnvhcRomN6UxAQiTwveWU/C0NakuJhQ2ZHcD+uoq5RCCFWzWcACNIiU92NmEd0yW
	 PomZknwSAVlBwGDIiCwclVPQP/rcC3kkz1dQgf+Z6K8GxQZPH7kMd690bwKJYNpzxOcKH
	 1rY61Z2uAp/VlHzpMO4ewb6f3LBM5RCTiaK0/w0AxPwGfnJlq6quwX8LFtvhk7nzKH6oe
	 SgUf3vH3UvDiG4OplsZJt8FV2OrM6V83zviqTcSJN3fldA7cZElT1ChWs5ZS7yruIiAcm
	 PGKN3VhkrTGfiZdIVWINQfvh4iki3lMJl5s51N03zsflER6dZI967ETA5iQXDPzUEeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655658;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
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
	bh=KtHFZfwD8YCLtCJ566NMOs4gbwige2Lwy01mzOyWniM=;
	b=n4pYq3Pd3ocf7n/H+QK1alZxTa2+0UInj0F/hk5PUffhVELMNURy/6OFHllV+6iYctud
	 FA0p1as4U/IgH4je6SKSlTsXl0iPKGK7IaqfByrdQxmnkexB3Izkxcv7xO2tFMDxknpTN
	 TQOGTwKPSkUVRIUFkYU0NnjRWwpOgXBGeMHdtTWh74jUSoOzYXmB7XOMTf07Ia/CWdzHT
	 Z3WUq6KSZblfyIyv2qHJcmns8UAXGOYHtzjA8CRq4v8Nr2d5dds9rfgaowq0daNJDX9ep
	 gLVo277ynz8CHY5+INkqSNZKRTvyXzwgSWVhof48ueE5Uit0svHdtud4H7veALaPOww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=F0nAzcSD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.49
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012049.outbound.protection.outlook.com [52.101.66.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B1AE606A330;
	Mon,  7 Dec 2026 15:00:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B1AE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=F0nAzcSD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vm3UPoNcafJkwxJullS4Du4gqG/u0KzqEAyXmM4vL3rr5cJ3Us7Nq51RIDPXpVEXs5/trDELLXVWaw3Kgzv/uXfdFPxalvVGkupS0cemdLSHQuQUeuLQYCOnHH8zQvQ8RoASFhCoCFDKpybiSyze2LZ7ZO7ecstatDR1Fdk/3gMvBGuMEpUYrw1TQDzp4B+RfLqLpl/Tw8wE2lzRP6q9rkAS85/f2C3m4uchQ9O8pbX6X01RK/W7RVGu+cxSrEmOj03hMjZ2hcLLbLNPyBf8k+A2tBaPUp80c3hrpa//iikxPfWo5AjJLxqnm9yO+UvAR1FXYQK1r0eMsk2XZBwzfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KtHFZfwD8YCLtCJ566NMOs4gbwige2Lwy01mzOyWniM=;
 b=fsONk1HV8lMWhTnTwnNOEb6byz76ET/le/S7c3ZrhJ0Jc2L4kMDhxccsXVg2WHEHt5rE+6/42BDhVyY3QzR0dMFqcn7nlZo3n0QhkP/kF9HB0qR0qS3A4we7IBnor7UI5q3O1oPABBWRBzziyoz6Q4lXuav5S83i/TA/uNxBfcDdJna4lED9LeehmgPZbfQSnT6kBj1QqpgNWGNcm6w8TWwspdj1NETcwuRbai2uykerD6xvGCGnLQU73a3ZQPv5caR1dmxTeP2FjNpIHITaMQCeh+DtRGL0xyWsr8JFQ3LtG78ccoKpoE3V1ccJEVMw4kRBhp3eENcAlAoYWG79fA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KtHFZfwD8YCLtCJ566NMOs4gbwige2Lwy01mzOyWniM=;
 b=F0nAzcSDKWKaUFeFNO58Z6e6blqpDYrAHsCxiEhQZmIW+2HVIp8Us19OHl3+BJP463GMYrxvYgPUf8Icl1PLQmLdvMSlrMlthzFLbxJyjEecL3MmXlNkLK0jdvl5upqQZvI40V5PiMDAxSLpKwMRy7P95kfND/gVgSRz4Qlw0arClZMFGwlf8YwCkazf2HREUpYfwpdpP+2vd9T57nvlhy3qb8hDo5FG7FThWiNkHvCt0t6698brwlLjALVsAVoAwGkso9Gz0oz1N2gsFOW/t0w/ZuHlqOUlRjjB3GSrgy7yBAGMvvSy5wPB5LjbQ1muU8yZjbXd8CnFY/65iIcdBA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by DU4PR04MB11816.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 15:00:45 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:00:45 +0000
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
Subject: [PATCH v3 0/1] imx9x: PCIe EP max link speed fixes
Date: Mon,  7 Dec 2026 17:00:39 +0200
Message-ID: <20261207150040.2949859-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM0PR02CA0167.eurprd02.prod.outlook.com
 (2603:10a6:20b:28d::34) To AM6PR04MB4472.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|DU4PR04MB11816:EE_
X-MS-PublicTrafficType: Email
client-request-id: bb38cd1d-a5f0-48cf-bf22-52d36c0601c4
request-id: 1f9fc7ae-f76e-4974-3942-08df5472dece
X-MS-Office365-Filtering-Correlation-Id: 1f9fc7ae-f76e-4974-3942-08df5472dece
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|19092799006|18002099003|10067099003|56012099006|261026121527099003|261022075727099003|261022113327099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	dgxw4+bZz1oGRw8uMYJT+W0p0GTMj+MqEoclp9p5UR1Jm+ekgiPM/F+1WGRHUeDpGMVDbj2uRewYUB20DtAt87Rw25dBi0nQSG0QQZc+yATgwaQBnymvH36fteMXxH6P47TPdPHEWj8i8q2vJ63ZjEK8M36HIMF5FIgkj8m9dGkZcXkPzaWvH4V5/YWZUGlbevj4UM+PTlBkPsnoVnwAxF+ttWTdJ8sqi87iFsWKCeH5La8A9vQm9QuEb8UF9l7+agbc/oj9g1NIWYjmgeeBoidP9YxZ2Ohu7uNjxNzoKVJ2KHSIPU6UH6Rhzua9VyU2fDTV64woZ33GK1eIN+VxIZsO8Gg6jilwGK9eJzrqt18RBb4DYmsKt1LNaTO6cAtoFWvKCBdJGJGhbD6zv3X8LfMsBDMM9FcxSY4kQO4WoD6Up15xk7U75fACodjl72vNVaJWOeHJk+quu92ohNT23mC1dNaoDhfa1R6yZRF/cVs/a0LbmW3YpFTyBlWR1+EmRFrutp3sp4UTn74PoAoOibGxd4TZgkb2z2hU0cXS+LwnRZWEyHKhlqilZeznZmlbB9653uKiSg3sxqyww5ueDjKCC3iXTe8LwpDBjfbFlYbjRlCVMysrz3beBXw4WPcb
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(19092799006)(18002099003)(10067099003)(56012099006)(261026121527099003)(261022075727099003)(261022113327099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?QppfNlRcTcD5btNha2GvOlhSf2FBO+yoV1pNdyVFXhMOZyLL+VIpsGHkRn4Y?=
 =?us-ascii?Q?4DyqRd6xGeWtyyN5lAFglcGALLvmH5ySmM9bTkwDBdiT49fEiq/uvRdZPLbD?=
 =?us-ascii?Q?8LbaIisaLeYVljWvcXyAvzHaP96MAOPdLujePQGVjslBw4IyRSNJXF16W3P0?=
 =?us-ascii?Q?TPOBOcPqy5ty2JpN8tLfOR67ccd3D6Zm8h6p2DNJogp3o+tDoGlkQ+xklWAC?=
 =?us-ascii?Q?WAC/Sfi8xAtL2AgTOU5cSRTnoWtrwwBXsYu37eA9+XNF2707uuHxvOJwzNJp?=
 =?us-ascii?Q?imWXP8hvpNjhT61rTA7Pl3la2f/e5RAzwevOOPURlGbP4jb6aatVRQsdNVMp?=
 =?us-ascii?Q?aP06FDPq8eEE1mbuGeLpOdXUdgy0DOWJav3QIiTK6IR5SeqOeVGhsH8uBvTe?=
 =?us-ascii?Q?DiYZbip68y9f95QYprios7jL0wQdPE5AMyrNS2cvvR0TUTtMFs2LLPLcpp1z?=
 =?us-ascii?Q?zSXUbNJHnCIQL8Je06Fp9soRYT1Tjybaj4lexocRCUjRRlTkW+5zcEdNCLqW?=
 =?us-ascii?Q?hS8+UzyS/IH33PDXZqh7RUhZHMmM+Op8eFyR0OpCJarcwKVkJ3p8bNZ4tk79?=
 =?us-ascii?Q?Vm6JHJWFlxy9j8QLyLCgnpvu/GfY8q4KdDKWY9mhS+Ch1vsHJPkmeEbxMPum?=
 =?us-ascii?Q?ibQwW0z2ZD7rK6/JkhxPI9pkQ4KQJHYkaaw8MKEr7Ni+5UMHPuWpnx+C/HNe?=
 =?us-ascii?Q?mBzNe+2/eeu10Ch7NMSsHvk0RsOS7SJL/DbEwjiGh8n6TaMXAjY8ek+h9neq?=
 =?us-ascii?Q?afYQxPAr+VdXhog6jhTsrP7lMvlDcKE/ZdPhKGo354jlJi2XowtDaAQz3wYi?=
 =?us-ascii?Q?7aHNyIgMaJWDPu6cqS59zaJBo02MA05qKDOfGe4djyzaHlifnyicXMo1HxKQ?=
 =?us-ascii?Q?wwAEKfdl2E+I0yJ0oE8gZGdLYzp36LbuknnyJcSQczPwUQ5dvYeSfEJo+rkR?=
 =?us-ascii?Q?IbsW+evYTLEY3lCk11V6V7OiNu03AY+VWYOH0JdsUq5AM5CL3R4jPnjQtPEb?=
 =?us-ascii?Q?fctg6ye+FvnDC1Nve9JTKCxbjnJQpUibqadm450ZKRq2qYyNrgGUHHHlW7MK?=
 =?us-ascii?Q?OQdlPbT3EAMq/Hn0TjlQXP8D0cnPlGCHFxNrKunocVsVAy1ZZgivSgMc1DVx?=
 =?us-ascii?Q?jUX66Z+jzq2yVcXvvJgmb3Is/78iOTyl89aO8S2e9BW/nzLkmhtnmN5oxehX?=
 =?us-ascii?Q?pdZVzZVu3BqjCje0q5/Ailc+o1Pm+4zgLlChv1pAyMi105l5egs702AVo6Uh?=
 =?us-ascii?Q?GonJJ4yMBHeKOWL1WBm/jAVTeA7HEBDRWbDTTlrdH5vTabRhscELHA7Sar0q?=
 =?us-ascii?Q?zRuqTlWWtOHRJnUNmFx9M8f//JSg/XVsmqcBXU5nzbSkk6kf/iKsoj5mPpg2?=
 =?us-ascii?Q?CmAc0g0JD+p13PEG/zIel3ZqUd7BEdPcmW573C+DICZ4eQUmCtLvn3NAidHI?=
 =?us-ascii?Q?gLkzQzis2b70NwPLYG+TyELA5f+cfzqLaj4UvwH9Cv7XHuT/WC/VAf1KrSeY?=
 =?us-ascii?Q?jr1B7xXV0suSQsyoMhLZ812v4icCeXGqIAysp6kKflFdBtwKPJXamJed5hXa?=
 =?us-ascii?Q?YqZg5ECMEifoTvPgjxNgr/yr5yV/68ZNJJK1HhJy+lOt0BVOVb2ENooF+qZZ?=
 =?us-ascii?Q?8noifP4s+GPDvJt95ondVB6SjWB+I+CjELYt9nIJ6FE63QCL5odXVDVNmN1a?=
 =?us-ascii?Q?Ghbd5tJAP6WvNsZCCE2aDhswMwKMiX3EIjjNMM0yfoMRLxQNxXfnJhMOC+Ox?=
 =?us-ascii?Q?dxXFiOmdyA=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f9fc7ae-f76e-4974-3942-08df5472dece
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:00:45.1930
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: r6byI0YlrNrKDnzEN3RpbO0CI/1jKG0dxJqb+c2/H2tHicmukrlFyKRTbkX77wOmqHweRVu+sGrFaX1fi2vEgw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB11816

The i.MX95, i.MX94 and i.MX943 PCIe endpoint nodes do not set
fsl,max-link-speed, while the RC nodes of the same controllers set it
to <3>. The pci-imx6 driver initializes pci->max_link_speed to 1 and
only overrides it from that property, so dw_pcie_link_set_max_speed()
programs PCI_EXP_LNKCTL2_TLS and PCI_EXP_LNKCAP_SLS to 2.5 GT/s and
the endpoint is limited to Gen1.

Instead of adding fsl,max-link-speed to each DT node, this adds a
max_link_speed default to struct imx_pcie_drvdata and sets it to 3 for
the i.MX95 RC and EP variants. i.MX94 and i.MX943 use the
"fsl,imx95-pcie(-ep)" fallback compatible, so all affected EP nodes
get Gen3 without DT changes. fsl,max-link-speed can still override the
default.

Changes in v3:
- Drop the DTS patches, the driver default covers all affected EP
  nodes (Daniel)
- Link to v2: https://lore.kernel.org/all/20261207094559.2858121-1-stefan.ghetu@nxp.com/

Changes in v2:
- Set the default max link speed in imx_pcie_drvdata instead of adding
  fsl,max-link-speed to each EP node (Frank)
- Add patch 1/4 (PCI: imx6) with the driver default
- Patches 2/4 to 4/4 (DTS) unchanged from v1

Stefan Ghetu (1):
  PCI: imx6: Add default max link speed to i.MX95 driver data

 drivers/pci/controller/dwc/pci-imx6.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)


base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.53.0

