Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.122
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887816;
	b=ZcyU5UrW3sYoK8YYH0WFz5S3Zdjq8CtWjdYyPhA33SnJPxzU74c6B5tLAHnQNaNshxDy
	 ETsCp68BpIudhk/Mr15dYJ0+Mro61zimVyvAZDk4eAqJpzbJXobUf63ZLxp76KVNlaZhf
	 J1d24viGVZOKe73QEHhsdyqHvYZqS1CfDuCjZrYQSuAiu+MK4DHbVEEmDJPKn3SMkc7xa
	 KSmFuksjoHJp9z0pAib9ADJxuqO15Iol/uTO9twjLhR4YziltekeAz8pgA+8DYkLULN7g
	 Uc9gcVhq9vznwBaDt1XzQ6ZLfGf3k9Us6lc+Fw9ROGg0hQ2qJtCNf9FzDmrSu210ZPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887816;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=1wjH3fT1bopNI0YhvwCuW5E8acRu6skRtuKF05MTueA=;
	b=Tq7fgiKq5OqRauGvPrESYHZtd7CYUhfFg2xBWwCrexXFyEFGzDFMWv3w84a9HYokE+zd
	 LnOPcQ0uHSdNbKZsOvbIuRz1x3YWv/orD+lLaohQZVXph/ut70teDKx9XwSWBTyihgL1s
	 N6WsCRSGGYz7kv3y1G9l+qgn+8DcCgTIynVqrdyTNCBX7rgx4DkUU8QwowdmMYGitleSR
	 S25Tr201kbCjT9XvafKgU9WmVsLxRtNMnPJtVtMhYw9dxScuykaah8d9Px4cfYhZULdta
	 NY9S7i5pHrM/CeTUZiYwX5LIx7fBQdPbgXn9ijhSB55r+nUlM4nCAHB02fD8c/r9RIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b="k/AdbvQe";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.122
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11021122.outbound.protection.outlook.com [40.107.74.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B7F606A68B;
	Thu, 10 Dec 2026 07:30:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8B7F606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=k/AdbvQe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fqU1lcienNM73XxK6EqukXW4dKy1frNv04waSxamLKJ9Hl+FOGj1WXN4RuKJ3Ar4nnYOBYFZKxLxr0veEfUTOzF6JN9HaMQKgzWZdAUHN6YsVNzFRnlxmyE3TUMd49aHQXAmWwzyCJbiTZsXESQ3vJ9TJSEXQwOtFqiTKweLjR2tEmTGNzejL7kVRB+Fsky30VcowGBjOHTZOyweNhahihrv+/Pfh5c+/l97Lfc+zrj/iWqRBw/zYOQVJVk68kDCPiux6T0SZYAGusWC2uUgEHUBx8/QNbYPUIMIBwP5uT06D82eYnYSslONH9yRZsR7BFY43y71Pz1QDWcFv439vA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1wjH3fT1bopNI0YhvwCuW5E8acRu6skRtuKF05MTueA=;
 b=TbmVYTYO5fNEbzmM9vDQseaMVnXV7hCAZev3kzLo5Pi1pTYoY1m3ZXiFdbO5BdLpxFPx+23Pu9KWJM4SzbKE0r3cPFKgFewxLGKaglVeHy6MSmOQUi+I2mB5T4y3w0Do5QGj3icGItj/UjKy5Ejqfsrys+NrQm9i/ecViJhnWirZZaqO+wp+yyPI5Bw16tBL7Wg/TwDegQNh+hYhtdvgk6cI3uSE48uCIhrsf9rxRc8Oh2v0Is06zmJRiK5P8mHynPHlimDpaVK+ihG0ITIvxQx3dBsSYtrwR4zsCsnBh5xsAwjurD9MaLDkqika3iXQUgrUS/ne4gfcFC8jNbdQEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1wjH3fT1bopNI0YhvwCuW5E8acRu6skRtuKF05MTueA=;
 b=k/AdbvQeKC6QVuMGZoJG7xLo1pHoy+MBtP2GrkrLzqa9qi68fyalNvPq+IIK69nvUFbc4vwOX+qKPDVdLbj+bEE3e4/UmGKLvSyU5aWyNyNaYidhjGA15FLjcMfCWtReGkvONGLw4IczUEA/LXStbtiG7Jrr0GxsiEyaeHAbsdI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TYYP286MB1787.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:f9::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 07:30:13 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 07:30:13 +0000
From: Koichiro Den <den@valinux.co.jp>
To: Manivannan Sadhasivam <mani@kernel.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	Shawn Lin <Shawn.lin@rock-chips.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>,
	Jingoo Han <jingoohan1@gmail.com>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Niklas Cassel <cassel@kernel.org>,
	Wilfred Mallawa <wilfred.mallawa@wdc.com>,
	Serge Semin <fancer.lancer@gmail.com>,
	linux-pci@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 15/17] arm64: dts: renesas: r8a779f0: Describe the PCIe AER interrupts
Date: Thu, 10 Dec 2026 16:29:49 +0900
Message-ID: <20261210072951.3662349-16-den@valinux.co.jp>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210072951.3662349-1-den@valinux.co.jp>
References: <20261210072951.3662349-1-den@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4PR01CA0007.jpnprd01.prod.outlook.com
 (2603:1096:405:26e::10) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:325::11)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY7P286MB6866:EE_|TYYP286MB1787:EE_
X-MS-Office365-Filtering-Correlation-Id: 90ecec08-d29f-4627-ffe5-08df568f6dbf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|366016|23010399003|376014|7416014|1800799024|56012099006|921020|22082099003|18002099003|10067099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	JncQp/bgqigsdyU7rqqkwufM/zdpwSNsSFSx0oZbY3KPdTtadQWTFOz4v2FbDe+P0RVQdDBYnAgIUiuRKlSYDu9l0KmFT2lS4JyJavgpHWTEk7S9YMIi8JpA3O9LomDLzC+3/lITYj6NVmtDfipsefEKj2SACkA7mWBcyWU7zULtY6Pv1qAoi5zvjtEgSOdwhNL4LmHymQMCdOKHEPkGksNivjPg9xU8MwrWIDyiplYZA+obyKDFr6Qbi009k8nTah68GL3OpqG9+hqHzctNkOIe9f62UvCHG3S72pZlHHM2FBYFRDnvPtHVM6XMwg1sDuklU4Y4UY1d9O8o/fxd+W2CypQ46q1DJIhQLds8Uzltc2Y4NaD+kU8R0CzJ9ZDcvFiomZlY8KqqX91K8Kd3AS22Iv40TyG25qd3LC6rUeh3qM28fhQR70mKNwKTRJNRgn08YWnTwk2+th19OvVkydl8xlHvVmHiSUaTTv0WDPUODCJeClHtE6x/dSZ6HZkL6nM+NaGYvmSXwRNfZxj0roxxMfaP00Pf/W4KQU5Dad/4JKjBZ4F0SSBPUndiShqGY+rS5Gk04VmzGm3/s7KMdZvlYBCw7mABQQaU+Rs/azGqAE6y3LVJ4ZNBFrNYOyz0++N4cczhf16goraR6N3wT2p002n6m/+hdF3m8jqpuLsT09CGSwCWFKM2vyPggoo8EMVhMGtGqHV0ny6wNK8G1A==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(23010399003)(376014)(7416014)(1800799024)(56012099006)(921020)(22082099003)(18002099003)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?U7WkPfdeHDAYSCEPM9qFUHTSQlKN+bh6L7gaEBBMqxsLhMnqqAq9DRO99UwN?=
 =?us-ascii?Q?Q+4FpAoqvVhst+yJkuQgzCD9ziPD3zp/n9iPKnVFooYdA47mXTJpSqS/rrNv?=
 =?us-ascii?Q?SUynn0uzFkpyiiKuWG3vASCn5KiU2cJ/lCLHyF49lziSBVy8xRhcAPPr9RO0?=
 =?us-ascii?Q?KkLVMBz135wZqKKMFL5ff8sy38gNMKoOtuc8uayTXxj+toldG047As7v2J5n?=
 =?us-ascii?Q?R4XB0GpWuY/l9Rz0lOcb+yp4czDtdMrraFjM1cKrwkcGI3wl81fG8uNp6heN?=
 =?us-ascii?Q?w405/VPGx0OZd2z8Kbpzz2Ne7gF80CfExq2C0n/H3WYlbO0isMx3FhYL1jt7?=
 =?us-ascii?Q?G5lcVhp5Xmp3+va9mRoV5kD2JA313RuF9sG7uPJ5PB6Nic8yG0npFPMPLjgG?=
 =?us-ascii?Q?KkdmMzGT9W0NH547GLKwnWodIP1A/vp6Zrd4Mh4qG0HIScS+7Pt4smWWp0QN?=
 =?us-ascii?Q?CxQBWVDawd9bPVHDnc2ks5Zg+yOuBL7MwmJJmLQHlzJX5sLnx3K+J0dofIzy?=
 =?us-ascii?Q?oQQ3XnH10aerRXpQjY7JSc2lfcEK+4Ja93oLVd6cVt/HzzBQ7HLBY7V+5n6p?=
 =?us-ascii?Q?s/7u840XiG/KLgGZIEqUcH0W+WJVjr3fZjxyy6C1qn/06N2CP7iVwtEKe09X?=
 =?us-ascii?Q?rdZD3pjxk4IIM68v4E3oeTGswTQaaj1U6JRjhRvLnI9YLkj9pj+S8JnOJdXN?=
 =?us-ascii?Q?gZlMF44Qe790cpi3tz50vb4NuKvgrfKNGnt/hWUH9lEq1EWPAWpI4zT4Yycy?=
 =?us-ascii?Q?1jUd/TgGLws5BjPyMrJrJp4YeG6R5NgSvGi/icqVbqASf6DRwG/b+NE8bwC8?=
 =?us-ascii?Q?RGdZTS894vb5swnBJ+GeKGrxkZKj4WKYm/H1FY+l5jmePLTwSyle/6lLXtR8?=
 =?us-ascii?Q?t4H+YNHc8gtJtLXZpYHCxcbGEOrlUrBijItVan/PoHca3FI+BWK/jBcEt+fh?=
 =?us-ascii?Q?ktJpqUngte8hOIhXDH2jw5+w/Pzzul50yz+75n5pA+7dRwJzWDS8n5ZuGaDP?=
 =?us-ascii?Q?i+w4B3+E3Li3d9+tHzuUcaC+/c5RprpItUH/88oEGZ4q2F0MrJ98QIVTi/lc?=
 =?us-ascii?Q?gMbGx+SxHztVrzD0+nkqsSnB1Ri2DFBNB+firlXJkGDd4246lN2FZaLgvKAJ?=
 =?us-ascii?Q?Bzwk9eIzcelY00EpeZiAjJXYjwZlpoXHiHE4XAWs0dGTOFoVF7Ayo1AOEzQf?=
 =?us-ascii?Q?Zi7tuSCjZahTbETueeBpZgqDCw4ABUcQgQB1h4Q+0K//jZdSJXmhW7z6TQ8H?=
 =?us-ascii?Q?bdUyO64KunJTudfCJj6urmMPrywjwjgxlSUOK6k/ceoFZ7eTg3RRl2ch7lN2?=
 =?us-ascii?Q?355DK6BGIXk7ku92HYUeKbBME6lcPSrxB4HnmjJ2z6gdBNC8HpYR4xOglHUK?=
 =?us-ascii?Q?UmfAm96cEEWa89H6c0bGf7iTuIGFN7F61uKZmaMaQjBJzDoqtrHzb7wEKoTR?=
 =?us-ascii?Q?zyD3JTQlVcEBM0i1wewSczjTrwDfez/lweMUBIFHjxRdknKzayaWClERFV8q?=
 =?us-ascii?Q?W3F4bB6T7PKPswZTOlUKykgqDxi92R/+friO7T+zLIEhqsPYN6c+hol3Bx5t?=
 =?us-ascii?Q?UBuVMVeRFIGTef6QuJlI9484jN1vPfvmxSrLVa8w6YwzIpM+9C8KiCR1MlMF?=
 =?us-ascii?Q?3HOpwi/N0yTAv7sgvfCfjri/wJ+v5HNsOLq6POj42QhQQNoYl0hM5F8WNstA?=
 =?us-ascii?Q?5gyiadQeNPjOSALqIQFRXZn61Wp+pkb/KzcvJ7nyrb6axlguKqZ7n2yzOQy0?=
 =?us-ascii?Q?0grJ7WrbVCc45t6hNU/Qv02vuNYNHWe8BrHLq88aFrv2EMILSBhj?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 90ecec08-d29f-4627-ffe5-08df568f6dbf
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:30:13.2810
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5Gek2XWxqcEf+jmYY5Ux1jBhNhx8J6szTwC9Lr5/92ClB9nSgb5CchDjM5aiREEh6sV/izYE0gmyd4eShln1wg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYP286MB1787

The PCIe controllers report Root Port AER notifications through
intreq_pci0_lperr (SPI 421) and intreq_pci1_lperr (SPI 428),
respectively, separately from the integrated MSI receiver interrupts.
Describe these interrupts with the "aer" name so the controller driver
can use them for Root Port error reporting.

Append the new interrupts to preserve the existing interrupt indices.

Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Signed-off-by: Koichiro Den <den@valinux.co.jp>
---
Changes in v7:
  - None.

 arch/arm64/boot/dts/renesas/r8a779f0.dtsi | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/renesas/r8a779f0.dtsi b/arch/arm64/boot/dts/renesas/r8a779f0.dtsi
index 17a632770e65..8c818eb93119 100644
--- a/arch/arm64/boot/dts/renesas/r8a779f0.dtsi
+++ b/arch/arm64/boot/dts/renesas/r8a779f0.dtsi
@@ -785,8 +785,9 @@ pciec0: pcie@e65d0000 {
 			interrupts = <GIC_SPI 416 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 417 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 418 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 422 IRQ_TYPE_LEVEL_HIGH>;
-			interrupt-names = "msi", "dma", "sft_ce", "app";
+				     <GIC_SPI 422 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 421 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "msi", "dma", "sft_ce", "app", "aer";
 			clocks = <&cpg CPG_MOD 624>, <&pcie0_clkref>;
 			clock-names = "core", "ref";
 			power-domains = <&sysc R8A779F0_PD_ALWAYS_ON>;
@@ -824,8 +825,9 @@ pciec1: pcie@e65d8000 {
 			interrupts = <GIC_SPI 423 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 424 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 425 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 429 IRQ_TYPE_LEVEL_HIGH>;
-			interrupt-names = "msi", "dma", "sft_ce", "app";
+				     <GIC_SPI 429 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 428 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "msi", "dma", "sft_ce", "app", "aer";
 			clocks = <&cpg CPG_MOD 625>, <&pcie1_clkref>;
 			clock-names = "core", "ref";
 			power-domains = <&sysc R8A779F0_PD_ALWAYS_ON>;
-- 
2.54.0

