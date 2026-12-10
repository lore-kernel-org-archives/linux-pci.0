Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.122
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887815;
	b=KZY9dz9uWCmAB56TboqOuYnieqcxNqT/GjEQLRPVMt8xODUnILZXftJXBxZhQi4JCSnv
	 VGyvYscVrOoXJ8pNXebA40nRkHHwr+1twKw73zvcFjB8hz4YVzeaWD61lxxTmChwuHKRI
	 Z5VjipVgkkMG1fWXvGYegtt6EAlfFARcXuytAsD7Ub0elB/as4jpAU47AmL9sqB1r/oFA
	 G0sVj4WylfuK+vGDBUHUvmWoX4IvNolK24NnwPV+BZqVQ5txwvkHeLm4kZdC9RRIlPDZJ
	 8LW2WyCU+uGH6y335pLCJKDay2CvpZBC9RCyXfaEbHfExhXapV/sQc+GEmra9FvxIwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887815;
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
	bh=7EOvIgpgmh5HZWwhhYZwVBLVm8a06x6IplQwQ428T44=;
	b=cHymyRewBbM+FT4j5SQx4gvolEqj/ciUzxtslfZvesgKvPjavNuG/pTUOGSH/m4uuDGK
	 2ELsfxiqjfJfOZdh7mxQZ5nSg+smx9RvqwwDzDA5/isd+r0YC/7jCa8R6Vzoj8UpXPfp5
	 zS3ee83tzmPEPcJItxRAXkg21+2AFcFFGXHRTXGGb2M+IsEIq9+vdD2XNCwBwwQi3MSt3
	 NXggI2XqcIlhKnXP5cfs8LEqnT+hiFM1ixX3rtDU3Eljt0XOnpVAYLb6us9imM3kC8Pck
	 IoVX8FR2n3mKvtaqzbCjFCU8ZiBGoLtdnxIdDgFmNAZiXZaTSZdGtL8p+u6MVYPq+SA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=bkMzYpxV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.122
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11021122.outbound.protection.outlook.com [40.107.74.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AEF860A2610;
	Thu, 10 Dec 2026 07:30:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AEF860A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=bkMzYpxV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y+sxdq7JxU0G8etmfLBC8A4qKlm/hjOEOBzpOo92rkOBBw03O+dKt6GbIl0T9KPsVTkahhDLUP53jkSstyGOz3DO8y/TsqhinNUQJXfOHTR79XHAh1OQHSFjZEFsMSwrbcPdYS1crRZKBmMMNJmiQ5VqtL4YB2A9UnpB44WMhu8jX/vDn/lbKDfTEeevtK3W/gNy19DNHXnmHrKzkRsxBLvRRxN/YGq6En+7pw3nUefuKaZdRLqlOlVEce4a57GMcQgufF/eCyv0hsPMhGl0e7oKMX2hnrbu0MSuMc1jTGBq0WFcvJX++fjweTRIAeEBG3qTMPzOs+fRyx7I0/DpAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7EOvIgpgmh5HZWwhhYZwVBLVm8a06x6IplQwQ428T44=;
 b=bmTmFwrq2COUpKZF7n9n9kNQcJEbi1UidzVSugPIKdVQcQUR/31+ZPk9BnirlIViHaC9F3elLRWBH4Y817Cw+dKhvy6KQ3/tmxCbe7UpfWVLW7ITUo0yhxQIPB9ytcxMQJhF0E/S+5wilERZjGXGMdqZtkw/iR4045DTGuIDeubGfB9zshMNQFlX43n9wrCOkekawmjnJIU8H/MrZTI+j/UWrTu0ilzpGMlMhBPJXE/tBQN3sZ+kWHKPISObze/cH7h4RFc1a8u+JYE+MFntkXFFjZtgJrR2MTadQtx2ncLZdVXKqidddb0sFepA1uFRc7zLI5socDgNtF6+qjjTyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7EOvIgpgmh5HZWwhhYZwVBLVm8a06x6IplQwQ428T44=;
 b=bkMzYpxVnokqKmsIn37rXOg5SrNVZvv8TwGfJ79DvdTXlSYPNrBLvwYxA8hQmwLYXLSykspsP8e75ArKDzqEzRE5ReRGuxCrUnemzmqTdUyIKniSKwgfkyh8ynx2iP/CJ3XjI6jBgAKrGNyqnTXtnYqkST/Tmwelm9J4T3iYVZA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TYYP286MB1787.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:f9::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 07:30:12 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 07:30:12 +0000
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
Subject: [PATCH v7 14/17] PCI: rcar-gen4: Route Root Port PME and bandwidth notifications
Date: Thu, 10 Dec 2026 16:29:48 +0900
Message-ID: <20261210072951.3662349-15-den@valinux.co.jp>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210072951.3662349-1-den@valinux.co.jp>
References: <20261210072951.3662349-1-den@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4P286CA0131.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:37f::9) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: 4697a102-a76f-494a-c852-08df568f6d22
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|366016|23010399003|376014|7416014|1800799024|56012099006|921020|22082099003|18002099003|10067099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	MSUhW1pW0/DhSfcaPbqB/TAj4b3sDSj0WNJUeLH2b/Dn3xkg7FSgAr7vF3O9D2GX3HOVH7AaVlcHu+Yu4J+5caAWgbyZb9lmxdwyMEVfJhw/3f5UZ20pVhM65n/YPKsH2aVAmYnGcSQA0EKxBrb9AZ14xJGH3EY9CP7Ci74SgvFtKIQ8TroPtrAMU4DXP28D6iACygv8FH4UKp813I5TdE9TtUWnvvCc0dQb7Mot/VHHEbj1I5Kbi7UXo0wqStlK8qYY2axLlKp1f1SLZ/v7oZLVUw58R3sbkxAfuHl1S3qP31W/SNbaz1ssONZeOascx0z70dia08G71SqQ8Mc+NfmjTHlydywBbqI/TOwVQ8pI8oCjYmC79tRtQJnEe4y2jhSzD2nkMsOPRhvnrarE6eUOm8/MdikoignGzFX3BywEbcRa8XQJu0u18Hj/74XE+PkqBPNSlFMJxop9bmewGmJnlYN3dPvnrztqX3nOygIdt6rgEfalUmk6zVv9HXQctovV5KgLR9eLpmd6dA141R5INsfhZEowRWqQwsYK0AvmMoAuz5xcRup7NcJ/ZffoSd4awlwHDWF/Ruj2j+5N8ioIoKJHFGkZvmw1WjFonDGdF1VjZ/bINTNBD86bCG6ry/ngNdB+J0XCTk5GdbtJcpxs8R/6ydXYgJFKN2oIqjgnf5XCVjv0hPxKISr4Y+K6CHvw1SP6jXiIGPxipjKSkw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(23010399003)(376014)(7416014)(1800799024)(56012099006)(921020)(22082099003)(18002099003)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?j69HV2E7yM3pVaHos88doPJDw0VPGbwHD7EUqRMDPr51yiaRpyB29rU7/MlG?=
 =?us-ascii?Q?Uz60sjFL8fj1e3Sn/rzvbZnfhgDA/cXYkIT3KZA34hLyMJlJQpagEB2c4lYi?=
 =?us-ascii?Q?cWFw7jerN2Og6xgsP5a0oNrQF6gREBvPIGe8Rfl3CsxuiQAIaUnkv5AaDYnA?=
 =?us-ascii?Q?6GabIWZlS2WxP1C5Ub5/TNUKMXCHOQKybLTn2yGrNMDgdQ8BRm9bWjDxD6vH?=
 =?us-ascii?Q?sNt6V9XW7mbyk2A9D12aSqCkpUUNk8cclkJqZhR/816wQuXJBktIxcRopM7h?=
 =?us-ascii?Q?gXPosG1i4f7WS9YwgXRMxJ52xYquLDhAYmU+mwYCmXuUqsWf/on5+RJpB/XO?=
 =?us-ascii?Q?CrPBFJFxhf75dp5rPWqh/IZjVGtDiBxDrRnyUOdYLawvJXpJ4EIjBHyBcMsn?=
 =?us-ascii?Q?8IJFfh+BycdsvbPq1llQEPrFABrbqU8WVpKM5fJyN+ZFarf1SFg6sLY0h/4S?=
 =?us-ascii?Q?BSeuJ1uekLtLt+NVMcFcCmfyiMSMI2u2yMUZ/M6w1oeuiMpDe3dBst+ALwl4?=
 =?us-ascii?Q?2eWv8DWjWJFXIO0PIe4Jm93qoZ3WgPQs5VuWy46h3vi8fmf9Ap3z4mOBW9H0?=
 =?us-ascii?Q?Shy48JIIiBCnasf7gY0pyweS0mpC0uhoCE2zeztCNj20ZmUhOpTj11EUxWYG?=
 =?us-ascii?Q?wDupBSugjuJStMshn7CSxahIKNuB9iVmnKv80bRMhVsZB8CavT7xFegMMZpn?=
 =?us-ascii?Q?H7NQkhE9MjMopaZ6StmEFaowJjRZupraJ9ksdnKpY0kakZpcu3PB0iBAvYNB?=
 =?us-ascii?Q?FDhzv2ZISyRM69vedptWHkhO8aahZd4335oKWVENRz4GyWHcbBESACKLgezz?=
 =?us-ascii?Q?Bs+Wwvj7MZsmC+J84Xk7WRdEwf9/DDouF/ml6wef7TgIC4hNjN9yUHqAA2sb?=
 =?us-ascii?Q?oa8/qdWytMx6+lrdK+CQaz9vXdfWOAyGHRexaBSlqMNyHCPsg03WNB3jHnv5?=
 =?us-ascii?Q?RjaoQ9K9K+OTgpuZ3qcTotyj0kHMWCB+Zgc3h/1pjjSoXWu+1ZWb4wd7NiRu?=
 =?us-ascii?Q?ubk80XIzXX0MYDCutF1MCAyqUu7kj0sQc6lbPoHVz+tWQWTRi2GMedOAilgV?=
 =?us-ascii?Q?sD7Afwj+P0h9RzYGXm6yi0fK/HlYpAi6rb8FUdntFzcAlLCemyZXOoe5yyr0?=
 =?us-ascii?Q?hEUgGQ1MO+XelH0EGsDqJhQpprf175RDxKm9X2oPTETJNuAi76Mhmu9NIsqc?=
 =?us-ascii?Q?3Hu0hekukiz0/MrnOU8NjS6Uj80edjRUPpIUFZKiKZpjW5yIhuo35aZs3UWW?=
 =?us-ascii?Q?1TXU4HSYBmiROYkebh8xegwC21N+G29rGqWgNSHTImxOm54w569s+eFhVUNG?=
 =?us-ascii?Q?YdgTJZ0dNSZDvqPxl2Pn5OsWhVanhn7SpkejA8GWNC0Ma3099KO7nwCkWeMw?=
 =?us-ascii?Q?Kv3HD5SD++opeYBr6wu/eyfdoJFD0bl11xaG5SKVLdjAZBwUUSteZNyhKVVk?=
 =?us-ascii?Q?VespXrwnE9rsMYDwu5S7YWFS7Q1yEz9NX++ldzwgjd0CLY0C+bP9pYtUwzv4?=
 =?us-ascii?Q?ZIQRJCOlhB9l761GfF640+5VwdJmv3UhdLzTH45X1IdjeIG1nVHMsVuKpnC8?=
 =?us-ascii?Q?ar8Dmmjx30reHqAav2CobXVsy5HREm9q/l0Us+7rNKv05O1Hqf3UwythM8dE?=
 =?us-ascii?Q?rVaW5weUm7Ns4lEhs9oMaQChVrug1T3K31oLqh+Wo0LakU/MwnGnMB3NoCAU?=
 =?us-ascii?Q?mJrqSCuCH5+jD+ptgNeeSws22ginJXBKva09zN5Y0QhTkuBfYsT/RPQNOmF0?=
 =?us-ascii?Q?DIuG4icIYZk0zunT0/Y24nyr7nzrxlMnCNfOr2Tu8f0NkLadmble?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 4697a102-a76f-494a-c852-08df568f6d22
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:30:12.2664
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fodPgb2GcL539MuDDdv2fGCgySoyj+JoBE1o1vZ+esCvS1tIhqDlOR/BAaJk3NHajGmZ7F4BJueFaZoH0H86FQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYP286MB1787

The Root Port's PME and link bandwidth notifications are reported in
PCIEINTSTS0 and routed to intreq_pcim_sub, the interrupt shared with the
integrated MSI receiver and the reset requests. Dispatch these
notifications to the virtual Root Port IRQ from the "msi" IRQ handler
after handling any pending iMSI-RX interrupts. This keeps Root Port
service handling out of the path between the reset-request check and
the iMSI-RX status reads. The existing dispatcher rechecks reset requests
before invoking the port services.

Enable the sources only while the Root Port IRQ is unmasked, and clear
the MSI-form latches in irq_ack together with the AER one. On an R-Car
S4 with the GIC ITS as MSI parent, a notification from a link retrain
now reaches the bandwidth controller service, which clears LnkSta.LBMS.

Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Signed-off-by: Koichiro Den <den@valinux.co.jp>
---
Changes in v7:
  - None.

 drivers/pci/controller/dwc/pcie-rcar-gen4.c | 30 ++++++++++++++++-----
 1 file changed, 23 insertions(+), 7 deletions(-)

diff --git a/drivers/pci/controller/dwc/pcie-rcar-gen4.c b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
index 82b82e1d7531..a930aa13130b 100644
--- a/drivers/pci/controller/dwc/pcie-rcar-gen4.c
+++ b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
@@ -66,6 +66,16 @@
 #define AER_RC_ERR_INT		BIT(27)
 #define RP_AER_MASK		(AER_RC_ERR_MSI | AER_RC_ERR_INT)
 
+/* Root Port notifications routed to intreq_pcim_sub ("msi") */
+#define BW_MGT_MSI		BIT(23)
+#define BW_MGT_INT		BIT(22)
+#define LINK_AUTO_BW_MSI	BIT(21)
+#define LINK_AUTO_BW_INT	BIT(20)
+#define PME_MSI			BIT(12)
+#define PME_INT			BIT(10)
+#define RP_SUB_MASK		(BW_MGT_MSI | BW_MGT_INT | LINK_AUTO_BW_MSI | \
+				 LINK_AUTO_BW_INT | PME_MSI | PME_INT)
+
 /* PCIe DMA Interrupt Status Enable */
 #define PCIEDMAINTSTSEN		0x0314
 #define PCIEDMAINTSTSEN_INIT	GENMASK(15, 0)
@@ -75,7 +85,8 @@
 
 /* PCIe Interrupt Status 0 Clear */
 #define PCIEINTSTS0CLR		0x0340
-#define RP_LATCHED_MASK		AER_RC_ERR_MSI
+#define RP_LATCHED_MASK		(AER_RC_ERR_MSI | BW_MGT_MSI | LINK_AUTO_BW_MSI | \
+				 PME_MSI)
 
 /* Port Logic Registers 89 */
 #define PRTLGC89		0x0b70
@@ -136,7 +147,7 @@ struct rcar_gen4_pcie {
 	struct platform_device *pdev;
 	struct reset_control *perst;
 	const struct rcar_gen4_pcie_drvdata *drvdata;
-	/* intreq_pcim_sub ("msi"): iMSI-RX and other controller notifications */
+	/* intreq_pcim_sub ("msi"): iMSI-RX, reset requests, Root Port PME/bandwidth */
 	int msi_irq;
 	struct work_struct link_down_work;
 	/* Allow Root Port event handling after enumeration and until teardown. */
@@ -579,7 +590,7 @@ static void rcar_gen4_pcie_app_irq_sync_locked(struct rcar_gen4_pcie *rcar)
 	lockdep_assert_held(&rcar->app_lock);
 
 	val = readl(rcar->base + PCIEINTSTS0EN);
-	val &= ~(MSI_CTRL_INT | RP_AER_MASK);
+	val &= ~(MSI_CTRL_INT | RP_AER_MASK | RP_SUB_MASK);
 	/*
 	 * Note that rcar->rp_events_armed is not checked here because device
 	 * removal may still need iMSI-RX interrupts after Root Port events have
@@ -589,6 +600,8 @@ static void rcar_gen4_pcie_app_irq_sync_locked(struct rcar_gen4_pcie *rcar)
 		val |= MSI_CTRL_INT;
 	if (rp_events && rcar->rp_irq_enabled && rcar->aer_irq > 0)
 		val |= RP_AER_MASK;
+	if (rp_events && rcar->rp_irq_enabled)
+		val |= RP_SUB_MASK;
 	writel(val, rcar->base + PCIEINTSTS0EN);
 
 	val = readl(rcar->base + PCIERSTSTSEN);
@@ -736,12 +749,15 @@ static irqreturn_t rcar_gen4_pcie_msi_irq_handler(int irq, void *data)
 
 	status = readl(rcar->base + PCIEINTSTS0) &
 		 readl(rcar->base + PCIEINTSTS0EN);
-	if (!(status & MSI_CTRL_INT))
-		return IRQ_NONE;
+	if (status & MSI_CTRL_INT)
+		dw_handle_msi_irq(&rcar->dw.pp);
+	if (status & RP_SUB_MASK)
+		rcar_gen4_pcie_rp_irq_dispatch(rcar);
 
-	dw_handle_msi_irq(&rcar->dw.pp);
+	if (status & (MSI_CTRL_INT | RP_SUB_MASK))
+		return IRQ_HANDLED;
 
-	return IRQ_HANDLED;
+	return IRQ_NONE;
 }
 
 static int rcar_gen4_pcie_msi_irq_init(struct rcar_gen4_pcie *rcar)
-- 
2.54.0

