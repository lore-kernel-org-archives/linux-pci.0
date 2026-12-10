Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887807;
	b=dzZolViaBhcTUNMg4+rb+LJac9+aNqiFusyLOILWdG/ZXXt4HLBmjN5SXVxkLu6SEDnR
	 Ed5GgjJaVQ3vxbDf6XTEsrxAQVgy9faXRzT/HuyXOcytsPTro5FjCx9stjGPkRUj8Xhjg
	 XMwAs0xppmjO/gBXhOYJMwF7ROviLumH+Dr4zjv5jlVQH8j7wesvv98+56vgkU5uE+rrt
	 w1qzzgLGXDrAntUrXdFbtkLUgWWn9NH/+WZa9jHPmHRO3dgz01NHtwHxEfNfC6DK36mnu
	 nt0k1ajdsMtJYbC87GBTs5jKF4nj7aQPuz29vpuWPeTzYGeUqyMJthk6l4BTdWW9zxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887807;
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
	bh=6Re1Eim0qWII8V8QTYllmYJtHWGigDJvvxhjr6x3QVE=;
	b=lhewtM0NZ0AFEKPMKMEFM5TjElgzqM7uoUG7CDFTaaKizG47tdX0DiweuB4ustLbsr+1
	 VHIqgjRkmG6DyUjMrG2695POUK3VUq9VjmPoaNB6TY//96LyYJKHXXJYUi4gHJ8xOLcv/
	 0emFUx62FnfIAP+Gcqr1LpnpC5ARLuf+YHmJ6xuY9+WL3IpV3szotCM3X+eepeV11SyZb
	 FW6nBjSDSPi2onqGsIFuYHh1Hl9YwjzDIi+W8hOAKDe5JwzyaJ1v97snxer0+5iUMZMeH
	 0EmS2GozWpfrE7tKI/VHFZEjxe61QXs7tads7bSe/vchEDomvNTYMVaJ0nHaPmYDjAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=FOd3M17M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.135
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11021135.outbound.protection.outlook.com [40.107.74.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1501E606A687;
	Thu, 10 Dec 2026 07:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1501E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=FOd3M17M
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nlD6hAyiOnn5dWHHUpjTRylrNOhkA3U4qG1pje0Wn7Ye63ObAy9nTDdssI9HVjNyPH/ODV/TohZZtN9d3Y27hY7q9DH0D6I/b79acJhBeXP82rBTBHnaM1cVDOpguWB3YuL24SgY51idGGhKI1K0kDOewdUr55lCxuW1/iQCRYE9CKOv0ZkqY72rrB1tMtl4sH64LAwegqFenXGmhDr0sJk6qNYMDV75gWVI/yUBorhLPh9JL7lAQ4d0aPl4rRugHre68yETR1JmA2mXg3bJIN+D4BECgm2WuCBCBV20DXBW9SUb3H6zQ4XIsNBhNP3+ZgVRmtU8vRn2vbrKpDI22g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6Re1Eim0qWII8V8QTYllmYJtHWGigDJvvxhjr6x3QVE=;
 b=bOKx3sijialLAJOwvWp/2L8czn2yZgp+uuGWtXz3bRIZpVOLLGQl86q6E+LpA2XhpJeywutKSJoc/9/o4rxwnurIiJcPQiKALJtAo610gA8jEYxmpkjqOtnHyP8CqYtYt3zN2JGmzESy4vqbwKaaKgvItMwEkk5bmhEeHz2GxtVPhSs6gyyAMH514gf1/aoPYYp1DDDkPZmle8pJ4nhEu3NOaAaSRs75RJbb2NE2ncaHaFy6o82N6V4K0Mda5mtlAwCrFdoq2Rc1HmBf/l3L2fg7OFIGIQyK+E1v97EvL6NjBvfXJONXoRGCfojOUwXgKnCV6nNdDCaDROTuieEkxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6Re1Eim0qWII8V8QTYllmYJtHWGigDJvvxhjr6x3QVE=;
 b=FOd3M17MMomJkSEZuH1+MCM4cM6+uGHYMA8of4g4eMVTOxX7Gmgr9FJNXzAw4DSa2SD9tM06r5yDS1xx04+BXpqE+3hHKgwZ9MU04CQqYtV7S0Vd/n8KD/HXLBQNU0rcEH2sPJyRn+D/OQNPv8tJ05OPIMp28NytStGhxwNM5i4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TYCP286MB2146.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:158::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 07:30:04 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 07:30:04 +0000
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
Subject: [PATCH v7 06/17] PCI: rcar-gen4: Move deinitialization helpers before SoC initialization
Date: Thu, 10 Dec 2026 16:29:40 +0900
Message-ID: <20261210072951.3662349-7-den@valinux.co.jp>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210072951.3662349-1-den@valinux.co.jp>
References: <20261210072951.3662349-1-den@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4PR01CA0066.jpnprd01.prod.outlook.com
 (2603:1096:405:370::7) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: TY7P286MB6866:EE_|TYCP286MB2146:EE_
X-MS-Office365-Filtering-Correlation-Id: 85be0fce-9dab-45d8-4383-08df568f687c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|10070799003|1800799024|7416014|376014|23010399003|6133799003|22082099003|18002099003|921020|10067099003|56012099006|261022105027099003|261026140227099003|261021123027099003|261028144727099003|261009223027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	ctjnsULy3z0AQyuk5WLi+pRoVT2MWFAPCYC/k8RxdoAVW1zFQbexomV5/2owB/AiZftpfZzsluGtov+ZwoA/rnU4VDvOE4E5SlbLRQ+eBKGEX88SapYISTOdXokIsc0l0h6nic2gmo/o3nUS8BQ6vICJ2lL2Y93AytgKMSUdoJJQPmJWFfI0wZfIp7RluLSrPqSEDDB99PPwP/GvpACBbJL5SoPqequgWo7ygKC0ph0qW4B9p906SE6Xmftt0FMi5ja9r470ibG2kD4YKjG7MfZy5wOagVBNx75KkZ1KZ0WUkirkuIkLaK4Lh8O+VaVUja0NrxdueurNA9EkCNECE8vRJsPLCJ6854fo3fSvqMGjhVEOsa6zMruRU6LRyTzmhLRtmFvct3d/FDI80/ac4Bpd+jxTatF1tfKTKVv1viZutPQChB1GJUjaAjhsKxhGKSZhuCRR7NKeBp80FhVp6nUaTlWCltprYDSgHddMeAyI2tJljq9sX3XtCy7eMn3OxXeasUBhcuAPiwmjBSRflvB47lWlXjvEQngEFop7W1FyYkIr1GBRCA4RvTDJafcFcvJl1ivGFFUWPY7+/lhWgfwuq2bL2HZsdElaiBiydMv6nFp/w9qcKmUoVzigpWCtGXUrlmvGn1BunkP2tGI+19999O0P9x+1kFJrbRxYI99SnuVvfnIlQdwVx++Xt0iXhYHYbPkTr/d+lB8oH4X5QQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(10070799003)(1800799024)(7416014)(376014)(23010399003)(6133799003)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261021123027099003)(261028144727099003)(261009223027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?b7SVOH9LqIyI1PtgpYJQasOCDY+V8khrSWH1pGX2gVbjMJCG/SSRITEKI+R3?=
 =?us-ascii?Q?pw/VXjEG76xunb6eGThYhdh9z+iFplOTQRW7elkO5g8mRf0ANuZhV9NzfEyQ?=
 =?us-ascii?Q?Yvui+v3xuCczF2a3nKXedg9xlnE/GhGJVbdj2JcEZRSvDIoZ9QwKzOwQ8Qsa?=
 =?us-ascii?Q?zJrKjAOpeRW45rGJquPNJiXLCy0MAVYb89Knxz/FjaHK1sV8E2EqneOPEMw2?=
 =?us-ascii?Q?Jr/0lmYg9Fg2tZZKALTL15MngG1lqOSysY1qQGeGQc1Jq0gU6KXRpi6QdyTC?=
 =?us-ascii?Q?sg9pkrtlkHJWrSq74le7N0E0l6g65zQE/G5KAYhiXxsztLHYf5ravPM8Ggpe?=
 =?us-ascii?Q?U0wrDt8trsYwFVKF2+zJws8lOjfjsb+kSbA2CTq9JwZMyT0Py8AYiN7PJLcV?=
 =?us-ascii?Q?8lS7/fZ9v6dHEjjCNZX7j2e9lgRAoa7wuX03FX4BZtTUlg547C2HwiXQSVz3?=
 =?us-ascii?Q?Zbj23P4+Q/pFc31ykZiAuU8+/Anw2R7ueH7j3DWlqWkz7XQGI92zV7ZvYJS0?=
 =?us-ascii?Q?Gkl3wLJnJWPRKj1CEHMz5tcDKW7TgXzjD53JgjxCVQbX44qz3P6NimKouqy0?=
 =?us-ascii?Q?HbjmX0EQPAO/+VN1V3TeGrmE83ZB8EU4FW88oqxZIEb8JXIuyej2ngbFRLeM?=
 =?us-ascii?Q?FXehJI44KOWZuBZNjjQubxbGQU5miBbSn+tSdNgSBFaV05+YElEZtMGutC4L?=
 =?us-ascii?Q?3WSXDVzG2zqrGL8Wu0K9mSIguN3lUq7psCeSJLT7AVpnDZguExOybBKCh/v/?=
 =?us-ascii?Q?8sMVyjTQLXCuStALtYu7Qtr3Og4jdXM50SFL9d5zhX7b7+659drmDEYJufTb?=
 =?us-ascii?Q?FGjTWqY6xQ8QaWpMt0wxfd9u3jF9o5CaKRTlGrSnivnwV2GomqXqqXsPldoA?=
 =?us-ascii?Q?+GXgNIYJ9k3PZePZFshsJrsx05vqqHrQ8F+JNWG4cNg+DkYSFDkxMPa0Ak+S?=
 =?us-ascii?Q?Vpm5k7XbIVypIKTor3MUR92g9vYMxF8eECRGBiLpFFHicT1FdNkcKm/XW1NN?=
 =?us-ascii?Q?3Xzc43JykeO9fX0nhmDeeiDMNt9n3qELoc0n94ODrdmww5FFStdRzD3PDOWB?=
 =?us-ascii?Q?bK5H6SmFUVhRi5Tnlah4pLTAmAK6adbmvh6oIHbn4VIB7o9eo5563PdxmTT2?=
 =?us-ascii?Q?yYn3nu3eMN5VlxM3FWN8wxePQtvFVH+22QIHqUQWwTVSt2pj3Vw+jmL7XZzw?=
 =?us-ascii?Q?SlFm7gi0Rw591qjOcgjw8XXjbEY7jtl/0MKlvTVZ8p67hMlSd+VUR/L0Bxl3?=
 =?us-ascii?Q?ns29fMST0CSU3wTUGWKpMX+Fb+9MI8QrNNc8YQL5rvan2IMaGts8O1aY/Z+B?=
 =?us-ascii?Q?OydN8IkLI0VjSBO5n48IdGtdO7cWi1HyuT+7Cxn7gCy75PSQxNqysDO76vXr?=
 =?us-ascii?Q?P56zWlfTUICuO8uwDev7o+bX4rvSxP7GbVNLdMfSHImG8TGzS4oTUqa9nGHq?=
 =?us-ascii?Q?rpuQFIv9tMT+dmbxMocSHh0uoBXWunC0swmx3Jy8OjKkCrbbEbsTzBBT+9V2?=
 =?us-ascii?Q?2Begg4mV8VDbcQb14mH6ufjCRRSbkvzTgVeRzUo/TMf1xY9VL4HnSC3B3W77?=
 =?us-ascii?Q?l0OmgksHK0lbKaPvCTdMk+KsZIprICpBu/XJOGSQ3cw2nHLo76FdBT4/TXZW?=
 =?us-ascii?Q?G1ZXxJQsvopzgexlaI2LoWUxICG0jKMLgzBNylcps2Snm5qVpiXR2sCtHeLb?=
 =?us-ascii?Q?IhM35M/8D5oylBwIbCRnZFDf6AbgNL3gAZaZwzPxR3JN7tNrLybxx3463th8?=
 =?us-ascii?Q?EKRbbXBvPH5O7DFkUbKm3zyvGdCiuziU3NRaZ01/xGI7uh3kCQ6A?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 85be0fce-9dab-45d8-4383-08df568f687c
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:30:04.3983
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2uW/rT9VvXpYyOa23eVBpOq1MelJfj7m64z4HzhTk8flAe7jVvC1QNksoqwb5mRzZdTL8p967d/1N8l37++ZOQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB2146

Move common_deinit() next to common_init(), ahead of
rcar_gen5_pcie_init(), which will call it when PHY initialization fails.
Place rcar_gen5_pcie_deinit() before rcar_gen5_pcie_init() as well.

Keep these moves separate from the following initialization refactoring
to make that patch easier to review. The function bodies are unchanged.

No functional changes.

Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Signed-off-by: Koichiro Den <den@valinux.co.jp>
---
Changes in v7:
  - None.

 drivers/pci/controller/dwc/pcie-rcar-gen4.c | 30 ++++++++++-----------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/drivers/pci/controller/dwc/pcie-rcar-gen4.c b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
index 1d37b79fed27..1e3cc9ef08fb 100644
--- a/drivers/pci/controller/dwc/pcie-rcar-gen4.c
+++ b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
@@ -301,6 +301,15 @@ static int rcar_gen4_pcie_common_init(struct rcar_gen4_pcie *rcar)
 	return ret;
 }
 
+static void rcar_gen4_pcie_common_deinit(struct rcar_gen4_pcie *rcar)
+{
+	struct dw_pcie *dw = &rcar->dw;
+
+	reset_control_assert(dw->core_rsts[DW_PCIE_PWR_RST].rstc);
+	reset_control_assert(dw->core_rsts[DW_PCIE_CORE_RST].rstc);
+	clk_bulk_disable_unprepare(DW_PCIE_NUM_CORE_CLKS, dw->core_clks);
+}
+
 static int rcar_gen4_v4h_v4m_pcie_init(struct rcar_gen4_pcie *rcar)
 {
 	struct dw_pcie *dw = &rcar->dw;
@@ -326,6 +335,12 @@ static int rcar_gen4_v4h_v4m_pcie_init(struct rcar_gen4_pcie *rcar)
 	return 0;
 }
 
+static void rcar_gen5_pcie_deinit(struct rcar_gen4_pcie *rcar)
+{
+	phy_exit(rcar->phy);
+	rcar_gen4_pcie_common_deinit(rcar);
+}
+
 static int rcar_gen5_pcie_init(struct rcar_gen4_pcie *rcar)
 {
 	struct dw_pcie *dw = &rcar->dw;
@@ -369,21 +384,6 @@ static int rcar_gen5_pcie_init(struct rcar_gen4_pcie *rcar)
 	return ret;
 }
 
-static void rcar_gen4_pcie_common_deinit(struct rcar_gen4_pcie *rcar)
-{
-	struct dw_pcie *dw = &rcar->dw;
-
-	reset_control_assert(dw->core_rsts[DW_PCIE_PWR_RST].rstc);
-	reset_control_assert(dw->core_rsts[DW_PCIE_CORE_RST].rstc);
-	clk_bulk_disable_unprepare(DW_PCIE_NUM_CORE_CLKS, dw->core_clks);
-}
-
-static void rcar_gen5_pcie_deinit(struct rcar_gen4_pcie *rcar)
-{
-	phy_exit(rcar->phy);
-	rcar_gen4_pcie_common_deinit(rcar);
-}
-
 static int rcar_gen4_pcie_prepare(struct rcar_gen4_pcie *rcar)
 {
 	struct device *dev = rcar->dw.dev;
-- 
2.54.0

