Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.122
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887817;
	b=MfE4qQiV9amLC4m3YM8kKumUrJQlFB99IinxFvciPA3y84ktQnbP7/XBJN3NoqXwaGng
	 YU2bPcX7nh/P4CWmYVYk1m4p1w9ZEqn1O1VuvUGGToDaPTF+IDrnPd+q9w9GR7GdhmyaE
	 WdQA/PgIfydoJpKN40Vk6tkvzZg3Ts+02nNjHmEAtACCeMGOebAh4cYibdkX2jj94wOua
	 1lieAGV/lysYQ5PgmOCYmk+DhvhK1g8LO26/i7QAvqVfIumDn8sJefHXvIkkwQ/Imy5Gq
	 C73EXzFuyQy5StzaM94Ljvw7f4FYiDzi6aznU1D7cy8IUbhAYVHXmUjnAlVecPiosQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887817;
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
	bh=Be9BVUP8aJpeEPqsFZWwB+bVrb5R6bDuGRwjZizM9Zg=;
	b=eYTypFix6CG3UPedzNldQQ5QPyA0WDd4uLsxQ+F1ZaCNn6C4iFYlLwK6+Bx1dpd62Ysg
	 EqwZSyK5q7yG1e8hC86E09aos/500fXItr26tI4+ou6sJifkqZ+w87ur5uzAsh+QS7vmt
	 Og4WCih8kYnrDy5xtCVhF+bOkoVHNw3ntLs3KcbUplKwv+WDY6ATa6EGxP0kWdnnc/igk
	 PqmtpZpKPXyEayI+VBwArMKD7hTj2973nhSy2bo3cj3avl2QMj+Zz4c+NUqkKELGtIobC
	 UtoYQvzgl9GZcVgUfP0kd5P36jlzL8HP0tvowVc2qbEojSnv2Y4D7kzD1iCI2iAUyMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=KITpvAuk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.122
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11021122.outbound.protection.outlook.com [40.107.74.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A84760A261D;
	Thu, 10 Dec 2026 07:30:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A84760A261D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=KITpvAuk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sKRoaKugyXYKeE2nLig9N2WTQ719gKn8JLVHsW+28BhzS/TUyfs+rE6vG8LgX9fND6mk8xyO93rzkFHnyMZSA9z6Wkb7SHVPXHoqH9tdLzanwXREPR8tR78d1DaS3jlD6eidNZnvYkeZME4VoRZVzvVpx5DMLBX16MLPjqaaIfCWFW0i6APcZLcpgcH5z5RmpSSyk/BhbjN6Fr8Rc1DI7xEOaHRhSsQnU4nXQsJEv8eH4P8Z11M+XGvAB5kD47Ysvm8RB7rPglu+mTaR1xjkqG7jgW7bJEZPdxywgyilJmF6lY3qSflLJaI8pN5aMNs4W6UZ/s2bH4zIRyJgqKL29A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Be9BVUP8aJpeEPqsFZWwB+bVrb5R6bDuGRwjZizM9Zg=;
 b=pg4kYBYA+RF9a5rFR/jbePdZNKIHUUkv7Lb1j25fbfq5Xs7pg33jt2RXrzWGRd0BSu2ke3i0Kz/TazMc+CVsfOCyCLQgbAczO1nOTc5IYvc3afPrXncbyIIAOfuJ/5f72iWmtn6smBrLe5QtqIX+ljChlgxgpXg7NwmWfLE3BdMgCaPmTKis1mlkxNqiu3zJiAP4bZ7mu82xJaNdzm3Sosp5z1TL4JFrLi9YgB+b0aa6FPvjFkpRBx5vK4kCPPF1YaTe8ovneUd+NaBRvULmwO2HA36QNNaFW3IwpPMonoNeO13dXtL5/ieWO+PHIBa1mI5elim+EvSL3/K4c5YCSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Be9BVUP8aJpeEPqsFZWwB+bVrb5R6bDuGRwjZizM9Zg=;
 b=KITpvAukaGUbuymR/x4Aq/F+c9YU9Nh/hd4u8lFdNHJpxMd0lF18oAxtHJGb7QLZoO0DIWHDp/XS0ApoPOeacmMPKQydJ4t/AGqDNCxTIC0hX/33Jq9mWcr86qg6H5o+lFZj1/pEUZ+H/CQb/KEfEUz0Z7jkHdo6RrOyEkVIi5c=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TYYP286MB1787.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:f9::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 07:30:14 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 07:30:14 +0000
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
Subject: [PATCH v7 16/17] arm64: dts: renesas: r8a779g0: Describe the PCIe AER interrupts
Date: Thu, 10 Dec 2026 16:29:50 +0900
Message-ID: <20261210072951.3662349-17-den@valinux.co.jp>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210072951.3662349-1-den@valinux.co.jp>
References: <20261210072951.3662349-1-den@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY6P286CA0024.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:3b9::7) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: f855eea0-a217-4a1d-1545-08df568f6e56
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|366016|23010399003|376014|7416014|1800799024|56012099006|921020|22082099003|18002099003|10067099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	8asE+cp95Ji9AVVEn34Gp5HkrhdAdkDX/SXS2/L0y9+co1L7pGt2Qd66oUmEE0Qrrf8zaUufZK/FBt9dDd45QF7uFTWPawPiGJ6WRBFe/hW7m/Mv5NvUHIRrMVd/1CGFZSd04yq4vbFZ6FgF5Myz6dPTC7jZtFPRtdQ4yW2ChpFN20xXThI7PnjucVSiomDSex5E7SSY9HE0AVK5BLnh4k+frKB7qrmifJrWgz/EYW4fZhsxUWZh0qiqbB/L4KK3e+C7BA/ws2NJA/GEI6DSCCIeoNFv86f2sXlJ5HdS+f/be/ZsnUS1meRgQrQgBKPWhkuweRtRxPpXB6xTg8dIBoz7qIKtCmEyPMPL3QUTWnp0qqzD40NiWTiHaLe/KR0wcCONLQZwAqorq4RQWsoQNcnqKyhb8sJm/3+qjwo4TkLfaV2FSK3PZf3yWDpejNWxYPeNz9FW2t0lSvP3SnlZrskeIU+Di2D9XqFR/RAbevFj12UCTxF9V15Teg/aMq+PRz+fsx7BPMaFD+XVLMxH5a1/dczihkTenaUy4Ltq03sF0tIHA/pDaGWcIRPUCEhv3l0b8fIjCyBPJwjsNgfDhU2beoqlQuIILb+B430mBJ02qYCTbE+fPGaz12kAGUV3oGVcyLZfaX+XTuPEa2FM90A6EK/m4gjpVC40Rn0+UobmGhrnbmBbFHFWbTVTIq1B5PzDhDVDf3S7nzjhEOInkQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(23010399003)(376014)(7416014)(1800799024)(56012099006)(921020)(22082099003)(18002099003)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?VrXhoExP8H/bZVMmp8hvGiqW2JK3h4kco0hkwQmONyvTr8IxZO1PbnxqCD1p?=
 =?us-ascii?Q?Xke+fA7jRRq1jxFBs8/FbekL/f/posGkN/ZWyvuLCSn6KeB6DRq8iHlCxGzW?=
 =?us-ascii?Q?xBT2UHQVTElIjwaLVRTQsB1IKJn4yPXCJmrkRJATlaB3WGuIeetl0TqatoI2?=
 =?us-ascii?Q?BJJ/hgb2HGCWOVCxnr3Zzj2UQr9gl1E0rvD2BliWxd+a1GymnPzNBQXm4tlS?=
 =?us-ascii?Q?bxIN0Or2FxVHyJwDOYqm6JVIZ/i+ElNszJNDPv7UxCTJUX9TuIk+p0DzfBJI?=
 =?us-ascii?Q?is0XX4AzKWl0ItRmYXaExfZM5DaOQvac2Ow+W/xMQE5MKPvq/QdLP8mD2eMv?=
 =?us-ascii?Q?CMCPtiQVX/YVmky4qvaXgyh4kpZqrPvNFmq009HOUkPc8Vocpi15hcuY4cAp?=
 =?us-ascii?Q?b2Re3F6ej0k1whDiRaKhiLqsyFC348zd1gdOXeRDYYdcVRXLmI8nWzfk9Fpl?=
 =?us-ascii?Q?lEcAl3VWuTogdSrCORYCRWm1TT7kGM6c8GYbtsYJGfiszNGSHHAwIWa/Cvq3?=
 =?us-ascii?Q?7aVOKXsM+/fkLoITh+4j8tY6UKSF5y20b6m5vg25ojnZ0dEaQ3jniXr59Bq6?=
 =?us-ascii?Q?lcpDxMEnPd56BWqiOcGjxqq2xx1pOXjZZ8s6HRCzmnP/I+cCw/RXXR8Irnxp?=
 =?us-ascii?Q?3kp1QjG3JGovoQYUafRZ6X9HnJazJ85hcRTgGRAtl5xchgElRffawfkmhmq5?=
 =?us-ascii?Q?yzLSqOWkZBln9RU4TpEN4ux3FhSBoVLPv7gW1H2p8fkWybJ1BzuHcsRppOTv?=
 =?us-ascii?Q?eWva0E+EQJtNL6BtthGJv8+YCZR56aH7fIRUe2JnZfABMjJ9nWW7qsCfNXyq?=
 =?us-ascii?Q?HWJOQUoOog9jviN3lBgY4mO/gCscTtWuWe21pgxlMsReohhjWRK6lLmE4ojg?=
 =?us-ascii?Q?DOJTBn9kMT4b2QfJejlMFsLn3UH2cLUZnTtzCW8es44670Ghq6N8QtryshFA?=
 =?us-ascii?Q?BH+tNDOESlsyZypQRi1DySQQZL/yKAIqsGF3mfqYfDhiKvB6eF0msHaxU+UT?=
 =?us-ascii?Q?ryUmgO0apPepWm17sDDPAAtvBBHoxc9fuaNdv3tjUxZZBfZ1FGpqFFt07zrV?=
 =?us-ascii?Q?qHMyQ+xeeIuOBG11GG4iY6NXVE4YV7hGY6TJzwyuJFqCw2chH32PVbGxYljP?=
 =?us-ascii?Q?bBiCked1q848xP6LXwvUgoKT97+u4NMotMzUnZunyNNiVGCem51V5gm4V/+B?=
 =?us-ascii?Q?5L5Rs9A5rue/qN3/tEqDJQDaWs6P5Oi2OJ66WuPncIA5nt2eGyyom6dIrHfn?=
 =?us-ascii?Q?pBcb2IARF1+1kVCupXZ9m4FAgvpSlh1nSJMb07l+mmG71oavh8J+zrHWX8DU?=
 =?us-ascii?Q?QHJrNfdpXgbTlO11prBCFqgWOe3EJhZYP4KPbXap7mukOjwJvXCAW423DV/N?=
 =?us-ascii?Q?ppYquiHrgirPteDDK9Q8PTZJ1IpRbfHN8wB+T9gIi+wZ8RoVKq4xqsRbdJte?=
 =?us-ascii?Q?2i3iutjo1HqoIi0fKfvRs736wc3Wi2Lo8eIkHjCb109qWyJKNAZbeDFGjgaA?=
 =?us-ascii?Q?SrfKVe7uSBekdQK0/HKG3kvBkktPssAbj1H6qhPrno57LtZwCCtX6vrIxnKV?=
 =?us-ascii?Q?Rnwfk32xbUpex8CrloQLuAOoaUrDWMg633ebxbIXwb1AHYVyP4c7usOa9fJC?=
 =?us-ascii?Q?4Gh+1KEu10CqmCTdLgR/YB+r82ragDmLFb9bkEJqRmoLqIl4QBI0Qjeedhon?=
 =?us-ascii?Q?kTJBnkBLMzXeWJYhxeVN8S56rOpW6R5EOgB8PkYx2XiVaYAvoj5UIGr+svGb?=
 =?us-ascii?Q?9ou/QhM9GfRw/Ocf6raJaPeWmUcotmNZVJriuAvz1IsLbnkbx5Iz?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: f855eea0-a217-4a1d-1545-08df568f6e56
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:30:14.3435
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H0BS3ueyezl6GE+HME4yiL4PvSUT8oarBu97oPXXxuUaT9ZyJuh+5wqmWBsmrOlVA3xyGbazphgzEY42MmQ4+A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYP286MB1787

The PCIe controllers report Root Port AER notifications through SPI 454
and SPI 461, respectively, separately from the integrated MSI receiver
interrupts. Describe these interrupts with the "aer" name so the
controller driver can use them for Root Port error reporting.

Append the new interrupts to preserve the existing interrupt indices.

Suggested-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Signed-off-by: Koichiro Den <den@valinux.co.jp>
---
Changes in v7:
  - None.

 arch/arm64/boot/dts/renesas/r8a779g0.dtsi | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/renesas/r8a779g0.dtsi b/arch/arm64/boot/dts/renesas/r8a779g0.dtsi
index 5284923b6cef..8342d3c6f988 100644
--- a/arch/arm64/boot/dts/renesas/r8a779g0.dtsi
+++ b/arch/arm64/boot/dts/renesas/r8a779g0.dtsi
@@ -801,8 +801,9 @@ pciec0: pcie@e65d0000 {
 			interrupts = <GIC_SPI 449 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 450 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 451 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 455 IRQ_TYPE_LEVEL_HIGH>;
-			interrupt-names = "msi", "dma", "sft_ce", "app";
+				     <GIC_SPI 455 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 454 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "msi", "dma", "sft_ce", "app", "aer";
 			clocks = <&cpg CPG_MOD 624>, <&pcie0_clkref>;
 			clock-names = "core", "ref";
 			power-domains = <&sysc R8A779G0_PD_ALWAYS_ON>;
@@ -850,8 +851,9 @@ pciec1: pcie@e65d8000 {
 			interrupts = <GIC_SPI 456 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 457 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 458 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 462 IRQ_TYPE_LEVEL_HIGH>;
-			interrupt-names = "msi", "dma", "sft_ce", "app";
+				     <GIC_SPI 462 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 461 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "msi", "dma", "sft_ce", "app", "aer";
 			clocks = <&cpg CPG_MOD 625>, <&pcie1_clkref>;
 			clock-names = "core", "ref";
 			power-domains = <&sysc R8A779G0_PD_ALWAYS_ON>;
-- 
2.54.0

