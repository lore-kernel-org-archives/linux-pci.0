Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887809;
	b=WsQyaxyNC3x4sMKIBJhfiS2xoLQbd74CyH0Y08jGhoqg7PVrMv7TDxfeQVzvT6RwrCit
	 nvAmWPG9agWPSi57XAW+2ZHp2bkA7vlgAd0eHYoqiCAFfwRyToDE7xD/TStTtFSMyflct
	 UPQx5WLJJNMKZcGzydSiQUp4626nqCXLGLlokbsFYFlSx1D6vttZoQYjDXBsygR8viBmW
	 RFgNZ5k92/tDTQ9QPKbUH7dQ6ACEn8IfspjUeYCQH6VXVPjHoUZzDbMN71apDcyDl5N9D
	 sIKfMFfp5EjUBwZ1aWTZn/yxVs9a7A/1nT8o1AX1W46kwA+wPeqMwQ/76Tb1xwjSf2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887809;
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
	bh=+HXZo2D+ua8ygwODVP4Ec4JX6OaPBdGLYRnDktb/rzM=;
	b=TlhdWvsyBIsTw5OWI1vUNdzufd/dhK7InLwQ6IpK20fZAnNPTIuIa8DxFt/hKgJNuy6H
	 BrTkBE6KsbYOExvJgG0r0zvv5YO7sgtL/xuHdk74SHbYoJHOeS6hnh5I91K6QZCsfxqpL
	 xefvaLqEFIZBIHmNviPM5CSx+ZY63QFVUbdPTwqXlHhNpceLfipnjhcc5YgEzZ+XqJfGT
	 3Cnytxtk0FpEB9NzzhYEMq0TYooC+wtE5ahKLnfkr5xRJI9INAMoEDRJDEuzj7bKm5CAk
	 k3lvCERNauLD0qVIXvFKrXMYW5GgfIyke4dVSeKDD+ZeEx5A21IHHUBv5fWXI3vcCmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=TvO5JPGf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.135
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11021135.outbound.protection.outlook.com [40.107.74.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211EE60A260F;
	Thu, 10 Dec 2026 07:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 211EE60A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=TvO5JPGf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YddPwY0t6ASbpsP2nKMjTmLHLGkqu9+bS/xKYKzyolAJVGld5dMVvLKGRYhKkoxGcmJCt3+w/NqEiOkRlyK7eRVzS8MMmT/5TndUyLyP6YGhaB6A4iZBJvEe1acHKV90T9kxNZA80y8TIpXzW7LfipTXnvjv/ziseMznWb1kiofAeAvHRM9YnezT07L46lWs/yxpHBBD9z7gDRsm1uI0ydH4+B0sV7fetaZ6kRdyjllwbjLTxMYe5PH1mVc4fn9YjjvA5ThtzScNDRlfP7Enr9/SSr5ANMuD9dqCecoaemIQjO97Gu7e6ddEt1TcoO+LpMIP2VJi92ZwW22c/cChLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+HXZo2D+ua8ygwODVP4Ec4JX6OaPBdGLYRnDktb/rzM=;
 b=UFUvpceU/ukQXZPQRZFTLenSuuPf6H00qype07gRjDMVT2Emp48qQU7fsLbkCxKGgaojh0hN6969uLPImW5fU5RW/6177Q+kljCJ9Yta02wW/Lj0HUbFcrWcJNOPPGjVuDeiCtli4bSaBiU9h174IBxkHigRTubrLKsbgshUkJDtWe8sIaJhZPcwPhFvKDxCLtVVKTRFhEVxIp+IC0C0cJF5e42wXlMLGNXbIsgTcGe5IGDCBL6hsJtUNqfzW0Noem+e8byiEtoRhWW/wBGRezqGBTxsHGLua3586PF+LPiLkcJuNFwrl/DwWzo3pwH5OBc+eYq2aOoodOfQoNKnQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+HXZo2D+ua8ygwODVP4Ec4JX6OaPBdGLYRnDktb/rzM=;
 b=TvO5JPGfWxbqA2Fxuix1MH3m6e2CBKEoz4meR+/Lh47hno71TLINPpneF90AQWbRkkh3see9o6b29tM5lPQSxbzmm/pNtVv+gpcJVpDvCABvHGCx7E5ZF0jXi5p6lN85npZca4fYYNVVP9yDd65KjCkKPiVpn0w+C8Db+7nN3qw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TYCP286MB2146.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:158::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 07:30:07 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 07:30:07 +0000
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
Subject: [PATCH v7 09/17] PCI: rcar-gen4: Add Root Port reset support
Date: Thu, 10 Dec 2026 16:29:43 +0900
Message-ID: <20261210072951.3662349-10-den@valinux.co.jp>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210072951.3662349-1-den@valinux.co.jp>
References: <20261210072951.3662349-1-den@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0061.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:31a::13) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: d576cffe-63f9-4905-0d52-08df568f6a51
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|10070799003|1800799024|7416014|376014|23010399003|6133799003|22082099003|18002099003|921020|10067099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261021123027099003|261028144727099003|261009223027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	IYLDeRyhlHr9S2YU2hYB4DdaqovyYqNQLXQF0wgunctygFEoY5i7ATEYrvqqmuLnVzILocR4Hu76gQl8HBLHQ3KLv79prMCR/JEuIX5htfwBJEyFYIPMpamPt9zsVP32+KtK0R+5zySb3t3S51hpY5pNj1hboVSyEbnBsXXVrmD31QKT5gxKxTnAIeDIBIq9E3WbjDYYJjlYW7L8N6Z13vXKHVurIEm7vK7FR2rrU9rnoiwdGt3Z6UIAGuObfyWALjx7omdTm8pjVb/lyvOyl+t77f9hrjaCtbPrM8gDikScZ08nu05U0CtWjvYI7NWowJbxB3o5+DIvVUo3QJgTmrhhGa0cK+98QVsKSulbreHeut7ruvj7NxG55+fnunm3459uuI9emVhcY/gmFdLxV9Ubvb9XziQjn/cZMG4gfvVBB+T/yMNg7mWzg80DXs0HpcdVvv5qHasw5LDi3nhcPLSDmSaGt9GAkwywAzoMVG/SybtGuq0jvG1LO1jBBdO0qiHUsfH54lxP+JSdRBbrZ+1tW33jRXKx0MO6DbjK1P78fj17jaZ+fAqHetwSmF+/037Lb3rifFizNeftmGL8cmn8vUsNEyzGO92lZ4LrLIWmdHzme828B662BcV3Q2LkNKAWA+EWQUxb0wYdLAvXoAN9FIt6ntdGFEfgKnB+9BSPWSafyN3qaVjAx7VnOy5L+9HMdZglW9kKHJBfPysQZw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(10070799003)(1800799024)(7416014)(376014)(23010399003)(6133799003)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261021123027099003)(261028144727099003)(261009223027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HZc7UwuP/10ucYYzos7xSniyYcerJUolDf8lXWvqNGp6U9oUgxwLdf+fZAb7?=
 =?us-ascii?Q?Y4kAu5BKPEzxU5OVWegd4Zy7Ji+14ELtbgBcDJVKMNaXcZPYz83iaL1ktg+5?=
 =?us-ascii?Q?dv+hGWx+zpAt7/KGWImo9fglD9qNMNwT9SWJpeLKEPW5IHlQScb2N9ROWdzz?=
 =?us-ascii?Q?VWOk2kNwLyVwrg6ExPOGYCcyG/q0AT1t7YEcA7BfsTpv9T6ztVSBLueI0+0f?=
 =?us-ascii?Q?HG8TkWCH+7+j0tbsoH54lc9tIok8OxEKuv1RAFW3ehumanEvqR31aSyVIisp?=
 =?us-ascii?Q?2dsncU0OpG8as/k3uInfxTJTkXZXQ+bAAgNvS23e8V6PqjQdZVyOM0i/bGkL?=
 =?us-ascii?Q?6pkedk48ZZ0Pd0dex0ejWHvn3WJN/XBQ/w8etbJFZpF2lMBIO8k7OtWoklqd?=
 =?us-ascii?Q?7Sp/Q+4+ERcPVrtLzBdYDiEqFPtCT2vOmZw3z1CDF54WGeCa5gRGN4yo0urz?=
 =?us-ascii?Q?uG7AU/r3olaHj/YmXoJatw/xGtiREj8XcPD5TGEjdql83ZoOf5OoPVCutw04?=
 =?us-ascii?Q?Qa0k8lRNZVLyrV7atwLr2iJaVl16hEINK2jJ26sIb0fPmwHnpWyXXCEE7ti6?=
 =?us-ascii?Q?C8455Ln2g77HCFllDAL3euYoYnd8Re1BDYTxV6hvyRYavhYyFI0CCLpndfwM?=
 =?us-ascii?Q?8X0yqLanlELmJk8+d06syEITgZPaKsYhwXU0p0mGPitCU9IFMAJMO8wu4Xce?=
 =?us-ascii?Q?TX99uszkHw/oEWoX3C71wzEwM1Mul8o5Cl/JKVzUQ15+1DTHWQBUCKOZtHEW?=
 =?us-ascii?Q?oJCH2bAoB7ssDxmQ+8+WSsAmBEsgSUmUgYhXle1tScx7x8mPeoKpvx4IWV3J?=
 =?us-ascii?Q?F+frOPTXTNc8s7C6d1959kKyhK4Mzm8W5wu2QeWi5WDvbTcb+m1lIvJG9Ffe?=
 =?us-ascii?Q?TpYsfv5RyWcvwmGU85N+fbOfR9GoRXUHYqnQntkCFBfyrcRBKRQj4lPnIRvt?=
 =?us-ascii?Q?pqVjck339KtWjPSDHqPUFwd+4TdPUyX9HZ3YefXRR8WKfFzOBepNN7OS5Heq?=
 =?us-ascii?Q?lToqxr1Bvj2N8qvuSfm5zdir53wUWs95wlS1osyKvBdVCUWydKTYiByhJgte?=
 =?us-ascii?Q?hPdTea555nwFB/FdR6MNtsX9wTMnz7PHLq3wf4xGd9TH/PrZGDhB/kiE22ln?=
 =?us-ascii?Q?VAGKluaVywCtGvVucrMs2glMoR5gJJU4VSsLaHpKQjhC3aLv4gmvEhgb9zOX?=
 =?us-ascii?Q?mcfPhVq62EZ/pXB4a0ry6urlYhz4JhNsi7F7HFLDuhGI9wzCN0gbZ+ceDF9V?=
 =?us-ascii?Q?kZ61CxWUg2MotnAkWKipLupq2xzo64fGCA7HL9Bgm25jn5e1ZXPPhVqiusjf?=
 =?us-ascii?Q?NVQ0ogXW6BTB4P5hhlhcudBgK2N7so+7pZYLlc3DppXWo2WOEOxHSNRQ2oi9?=
 =?us-ascii?Q?xFW2gxwP1e8PolRTPG4rYQrc+Qprcp3YaA4wUSZq5PKj8JrkNeUQCbVnfFYy?=
 =?us-ascii?Q?w+iUf9xgXEtHlqTGXLN6lJxumX2e6wYywFHu/22mw5cxsGjQ77Osn+sYfDPp?=
 =?us-ascii?Q?AGsNq1k4yetZVUMNbQcyuAEtLgtN9LJkA7G0I+Lw2t/ewU7ojCQti4PiW5BT?=
 =?us-ascii?Q?+YtboUsopiY49JoT3DJdKoM5ajbQhZ+l7gyua8PH3CkkkeplohaeukV9Wvcq?=
 =?us-ascii?Q?JMuHwCvlILZyQl3TVOWvEOq/+7NqWezGc9WhBnQ9yvhYLFcBijd+al4jOSbj?=
 =?us-ascii?Q?GsOyEHAzZTaQMRQvDBswT17W+bYYok9qNleqqHDPb9bnmvvJt2Ve9tkGTgog?=
 =?us-ascii?Q?PXSmZlTXIs2OGICiH0ZNt7JewUh+MsWEuVLkt7b8BO/hxSFoogns?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: d576cffe-63f9-4905-0d52-08df568f6a51
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:30:07.5476
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bWZll9sT+BgfocgeHGhfpLEhK54Wi/4GOTyci8VG2GMNRaZ5vWJTnbs0h0gTkWGxpO8z502GeHZ+u/F6A4fD+A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB2146

Implement the host bridge reset_root_port() callback so PCI error
recovery can reset and reinitialize the R-Car controller. This also
provides the reset operation for the link-down handling added later.

Reinitialize without going through .deinit() and .init(), which would
release and re-acquire the clocks and the R-Car Gen5 SoC PHY: split the
SoC-specific register setup that the power reset wipes out into a
.configure callback and repeat only that, then restore the Root Port
registers and restart link training.

Rather than tracking which APP interrupt enables survive the power
reset, derive them from software state through a single helper. A flag
keeps the sources masked from the start of a reset until one succeeds,
so a failed reinitialization does not re-enable them against an
uninitialized controller.

Reject a reset while the controller is suspended, as a failed resume may
have left it powered down.

Track whether the R-Car Gen5 SoC PHY power-on has been requested so a
reset retry, or teardown after a failed reset, does not call
phy_power_off() twice. Continue to ignore the PHY power operation return
values.

Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Signed-off-by: Koichiro Den <den@valinux.co.jp>
---
Changes in v7:
  - None.

 drivers/pci/controller/dwc/pcie-rcar-gen4.c | 146 ++++++++++++++++++--
 1 file changed, 136 insertions(+), 10 deletions(-)

diff --git a/drivers/pci/controller/dwc/pcie-rcar-gen4.c b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
index e910c623549e..4d204cc74a02 100644
--- a/drivers/pci/controller/dwc/pcie-rcar-gen4.c
+++ b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
@@ -99,6 +99,8 @@ struct rcar_gen4_pcie;
 struct rcar_gen4_pcie_drvdata {
 	int (*init)(struct rcar_gen4_pcie *rcar);
 	void (*deinit)(struct rcar_gen4_pcie *rcar);
+	/* SoC-specific register setup, repeated after a power reset */
+	void (*configure)(struct rcar_gen4_pcie *rcar);
 	int (*ltssm_control)(struct rcar_gen4_pcie *rcar, bool enable);
 	int (*speed_control)(struct rcar_gen4_pcie *rcar);
 	enum dw_pcie_device_mode mode;
@@ -109,9 +111,17 @@ struct rcar_gen4_pcie {
 	void __iomem *base;
 	void __iomem *phy_base;
 	struct phy *phy;
+	bool phy_powered;
 	struct platform_device *pdev;
 	struct reset_control *perst;
 	const struct rcar_gen4_pcie_drvdata *drvdata;
+	/*
+	 * The controller needs reinitializing; the APP interrupt sources
+	 * stay masked until a reset succeeds.
+	 */
+	bool reinit_pending;
+	/* Protects APP interrupt enable registers and their software state. */
+	raw_spinlock_t app_lock;
 };
 #define to_rcar_gen4_pcie(_dw)	container_of(_dw, struct rcar_gen4_pcie, dw)
 
@@ -322,6 +332,21 @@ static void rcar_gen4_pcie_common_deinit(struct rcar_gen4_pcie *rcar)
 	clk_bulk_disable_unprepare(DW_PCIE_NUM_CORE_CLKS, dw->core_clks);
 }
 
+/* Reset and restore registers while clocks and PHY remain initialized. */
+static int rcar_gen4_pcie_common_reinit(struct rcar_gen4_pcie *rcar)
+{
+	int ret;
+
+	ret = rcar_gen4_pcie_reset(rcar);
+	if (ret)
+		return ret;
+
+	if (rcar->drvdata->configure)
+		rcar->drvdata->configure(rcar);
+
+	return 0;
+}
+
 static void rcar_gen4_v4h_v4m_pcie_configure(struct rcar_gen4_pcie *rcar)
 {
 	struct dw_pcie *dw = &rcar->dw;
@@ -513,6 +538,26 @@ static int rcar_gen4_pcie_host_msi_addr(struct dw_pcie_rp *pp, u32 *msi_addr)
 	return 0;
 }
 
+static void rcar_gen4_pcie_app_irq_sync_locked(struct rcar_gen4_pcie *rcar)
+{
+	u32 val;
+
+	lockdep_assert_held(&rcar->app_lock);
+
+	val = readl(rcar->base + PCIEINTSTS0EN);
+	val &= ~MSI_CTRL_INT;
+	if (!rcar->reinit_pending && pci_msi_enabled())
+		val |= MSI_CTRL_INT;
+	writel(val, rcar->base + PCIEINTSTS0EN);
+}
+
+static void rcar_gen4_pcie_app_irq_sync(struct rcar_gen4_pcie *rcar)
+{
+	guard(raw_spinlock_irqsave)(&rcar->app_lock);
+
+	rcar_gen4_pcie_app_irq_sync_locked(rcar);
+}
+
 static int rcar_gen4_pcie_host_msi_init(struct dw_pcie_rp *pp)
 {
 	struct dw_pcie *dw = to_dw_pcie_from_pp(pp);
@@ -543,12 +588,7 @@ static int rcar_gen4_pcie_host_msi_init(struct dw_pcie_rp *pp)
 	}
 
 	/* Configure MSI interrupt signal */
-	val = readl(rcar->base + PCIEINTSTS0EN);
-	if (pci_msi_enabled())
-		val |= MSI_CTRL_INT;
-	else
-		val &= ~MSI_CTRL_INT;
-	writel(val, rcar->base + PCIEINTSTS0EN);
+	rcar_gen4_pcie_app_irq_sync(rcar);
 
 	return 0;
 
@@ -563,9 +603,11 @@ static int rcar_gen4_pcie_host_msi_init(struct dw_pcie_rp *pp)
 	writel(0, rcar->base + AXIINTCCONT);
 
 	/* Deconfigure MSI interrupt signal */
-	val = readl(rcar->base + PCIEINTSTS0EN);
-	val &= ~MSI_CTRL_INT;
-	writel(val, rcar->base + PCIEINTSTS0EN);
+	scoped_guard(raw_spinlock_irqsave, &rcar->app_lock) {
+		val = readl(rcar->base + PCIEINTSTS0EN);
+		val &= ~MSI_CTRL_INT;
+		writel(val, rcar->base + PCIEINTSTS0EN);
+	}
 
 	return ret;
 }
@@ -661,14 +703,87 @@ static int rcar_gen4_pcie_host_setup(struct dw_pcie_rp *pp)
 	return 0;
 }
 
+static void rcar_gen4_pcie_quiesce_irqs(struct rcar_gen4_pcie *rcar)
+{
+	scoped_guard(raw_spinlock_irqsave, &rcar->app_lock) {
+		rcar->reinit_pending = true;
+		rcar_gen4_pcie_app_irq_sync_locked(rcar);
+	}
+}
+
+static void rcar_gen4_pcie_resume_irqs(struct rcar_gen4_pcie *rcar,
+				       bool recovered)
+{
+	scoped_guard(raw_spinlock_irqsave, &rcar->app_lock) {
+		rcar->reinit_pending = !recovered;
+		rcar_gen4_pcie_app_irq_sync_locked(rcar);
+	}
+}
+
+/*
+ * R-Car Gen4 SoC PCIe controllers and R-Car Gen5 SoC PCIe4 controller have
+ * a single Root Port per instance, so the 'pci_dev' is ignored and the whole
+ * controller is reset. The PCI core serializes the callers through its
+ * device locks.
+ */
+static int rcar_gen4_pcie_reset_root_port(struct pci_host_bridge *bridge,
+					  struct pci_dev *pdev)
+{
+	struct rcar_gen4_pcie *rcar = dev_get_drvdata(bridge->dev.parent);
+	struct dw_pcie *dw = &rcar->dw;
+	struct dw_pcie_rp *pp = &dw->pp;
+	struct device *dev = dw->dev;
+	int ret;
+
+	/* A failed resume may have left the controller powered down. */
+	if (dw->suspended)
+		return -EBUSY;
+
+	rcar_gen4_pcie_quiesce_irqs(rcar);
+
+	dw_pcie_stop_link(dw);
+
+	rcar_gen4_pcie_host_perst_assert(pp, true);
+
+	ret = rcar_gen4_pcie_common_reinit(rcar);
+	if (ret)
+		goto out;
+
+	ret = rcar_gen4_pcie_host_setup(pp);
+	if (ret)
+		goto out;
+
+	ret = dw_pcie_setup_rc(pp);
+	if (ret)
+		goto out;
+
+	ret = dw_pcie_start_link(dw);
+	if (ret)
+		goto out;
+
+	/* Ignore errors, the link may come up later */
+	dw_pcie_wait_for_link(dw);
+	dev_dbg(dev, "Root Port reset completed\n");
+
+out:
+	rcar_gen4_pcie_resume_irqs(rcar, !ret);
+	if (ret)
+		dev_err(dev, "Root Port reset failed (%d); interrupts stay masked until a reset succeeds\n",
+			ret);
+
+	return ret;
+}
+
 static int rcar_gen4_pcie_host_init(struct dw_pcie_rp *pp)
 {
 	struct dw_pcie *dw = to_dw_pcie_from_pp(pp);
 	struct rcar_gen4_pcie *rcar = to_rcar_gen4_pcie(dw);
 	int ret;
 
-	if (pp->bridge)
+	if (pp->bridge) {
 		pp->bridge->enable_device = rcar_gen4_pcie_enable_device;
+		pp->bridge->reset_root_port = rcar_gen4_pcie_reset_root_port;
+	}
 
 	rcar_gen4_pcie_host_perst_assert(pp, true);
 
@@ -708,6 +823,8 @@ static int rcar_gen4_add_dw_pcie_rp(struct rcar_gen4_pcie *rcar)
 	if (!IS_ENABLED(CONFIG_PCIE_RCAR_GEN4_HOST))
 		return -ENODEV;
 
+	raw_spin_lock_init(&rcar->app_lock);
+
 	pp->num_vectors = MAX_MSI_IRQS;
 	/* Reserve an iATU window for the generic PME_Turn_Off implementation. */
 	pp->use_atu_msg = true;
@@ -944,11 +1061,17 @@ static int rcar_gen5_pcie_ltssm_control(struct rcar_gen4_pcie *rcar, bool enable
 	}
 	writel(val, rcar->base + PCIERSTCTRL1);
 
+	/* A reset retry may find the PHY already powered off. */
+	if (enable == rcar->phy_powered)
+		return 0;
+
 	if (enable)
 		phy_power_on(rcar->phy);
 	else
 		phy_power_off(rcar->phy);
 
+	rcar->phy_powered = enable;
+
 	return 0;
 }
 
@@ -1141,6 +1264,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_r8a779f0_pcie_ep = {
 static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen4_pcie = {
 	.init = rcar_gen4_v4h_v4m_pcie_init,
 	.deinit = rcar_gen4_pcie_common_deinit,
+	.configure = rcar_gen4_v4h_v4m_pcie_configure,
 	.ltssm_control = rcar_gen4_pcie_ltssm_control,
 	.speed_control = rcar_gen4_pcie_speed_control,
 	.mode = DW_PCIE_RC_TYPE,
@@ -1149,6 +1273,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen4_pcie = {
 static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen4_pcie_ep = {
 	.init = rcar_gen4_v4h_v4m_pcie_init,
 	.deinit = rcar_gen4_pcie_common_deinit,
+	.configure = rcar_gen4_v4h_v4m_pcie_configure,
 	.ltssm_control = rcar_gen4_pcie_ltssm_control,
 	.speed_control = rcar_gen4_pcie_speed_control,
 	.mode = DW_PCIE_EP_TYPE,
@@ -1157,6 +1282,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen4_pcie_ep = {
 static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen5_pcie = {
 	.init = rcar_gen5_pcie_init,
 	.deinit = rcar_gen5_pcie_deinit,
+	.configure = rcar_gen5_pcie_configure,
 	.ltssm_control = rcar_gen5_pcie_ltssm_control,
 	.speed_control = rcar_gen5_pcie_speed_control,
 	.mode = DW_PCIE_RC_TYPE,
-- 
2.54.0

