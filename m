Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797539788;
	b=39icPLu7k1FmBtGC3KlUAQCSwLNJineBJzAKMlGLJIe8qbDS/Q6q3T7yVXBFlM1qNbaa
	 45IqBldZiJ8eNv1e+6eUc9fDPNvD96Ks3hFA8Cp72RFrnbX5sTeNUFeTLmgjjVGAg/Gxm
	 ATemR0hCutvIcVWjpTAYa99TyI7GdxNlBFVj40N9pN9CnayISVzn2vRTkTmp3gGW1fIbK
	 NNSKf7FHbv6q9jddzH2oup9QFmopsYbtksPWsqiJT9F4BG+FypYunb4NzlgNZK8T45sNO
	 otRXnnSI6bicnOlxZW+Jd+yAT/hIRtFhYzHI4YE05KnpWhsvfzjMglAsRsS3kOI5rhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539788;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=O69Jt1vRI00tZ9XlHbAlPc+cGN+xA1qGro2V64sncWk=;
	b=x+/xcswnryy/EE8lw6VkpBK+sXPfzc4G0oaxYxpRqWsoCMOF849nXpLoL2f/du+t9EPS
	 RXafuLiKRIAzzj9XqyrINymDatu7xZpIN+QoI8Q5GCD0s10y+e1h59733t2c3lcVWqmN9
	 46lT4SdMQCO+tPWjy59Ng7W/6qG06rWn9R98MmVhJk2QC9Ty2jCyblRN56eEIqHPIJW8T
	 olBZCsqQo+mWPCxjHwLJTIfsVPE7f/i7ydFxAhe85/6GA13gF4S4clk5fevyOCFfJCzTv
	 iTFhe5jLobyVgXiIQgPC+pSBTB9sFmfKjts1YakZ2FFaZYfuid8n0JzpMwnGRvP5ghg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="Tj/9jPoT";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.38
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011038.outbound.protection.outlook.com [52.101.57.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C77E606A331;
	Thu, 17 Dec 2026 20:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C77E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Tj/9jPoT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IKktyONgg1a2mnz5QoNgXyEMNGJTl3h+Ao8MYkanQ8LuWq/0W+64R0KY33oT06NzZL5W3CinO1EemoZPSXknFyEhjD0f/PhT+2oSnXMYvK6CBYRxaRXajFQJRya/9bS+uM8MGW7Yd7FbTUvOad36+FJI+iYjTAO68RTR11A1LrGj1SX9YrL5jgNVxT1B/yFAmJo4vO2oCIJg9Jff1ulO/bc6PF6ItfgfTzss1kG2h0Jzgl+lgO1gKh3H0WekwHL/obr7ZAiVoN+cnc2ZWoUHps78L069dtW2/IEDyh8ud7r+Oltb8vT2XXssoLLNOBpPdKp3/OQ3MHeNOqLfPo5hIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O69Jt1vRI00tZ9XlHbAlPc+cGN+xA1qGro2V64sncWk=;
 b=EeUry5vIi06gEHPtAPM3QR1Ikpjy4Nz9k0cN4705b9SQp2CV82RGDPGip3opszbUkKT/1lk+lJjBlz80jFT3FpAs31dWU4buXAWMEgYergifWyl+xcgmkgfcjMzaMQC98j7GxKLNLCzCIebgMpVpQHZoKwQ5VthAOdslNZQD2kMWytXPNo5VKbA/OdTYUop0SEJRKv3pdXOnpbubnUMCca+OqQa9cEomiOruFP0mU+RnxE7Kgd9gS9B4lmCgJgKmMqK7M5ayRZuUk4FK3NbzZ6q0Kdtk3LpKwRteF5Qj8+N2WTao+0/oyCvqlZHtVy0HiHvDYlh0yzq2wkmCFwBvUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=wunner.de smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O69Jt1vRI00tZ9XlHbAlPc+cGN+xA1qGro2V64sncWk=;
 b=Tj/9jPoTeRXK7s01zhOpQLPo0FAjDkwVmJZs3420eMuBKs7PipHCoUhk3Kuvj5yX85AYVJ1+LjgUOPFG6dKFjq2vQDf9EdgMfhBKa3QC7ut1EvDw9SXetk3im11agvUvkdOaSpZR2/RWruaDPifdr5ZEAY5BDZ0m3X6p0MllQ18=
Received: from MW4PR04CA0232.namprd04.prod.outlook.com (2603:10b6:303:87::27)
 by DM6PR12MB4089.namprd12.prod.outlook.com (2603:10b6:5:213::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 20:36:23 +0000
Received: from CO1PEPF00018861.namprd02.prod.outlook.com
 (2603:10b6:303:87:cafe::7a) by MW4PR04CA0232.outlook.office365.com
 (2603:10b6:303:87::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 20:36:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CO1PEPF00018861.mail.protection.outlook.com (10.167.249.250) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 20:36:22 +0000
Received: from BELBCREELEY01.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 14:36:20 -0600
From: Brett Creeley <brett.creeley@amd.com>
Date: Thu, 17 Dec 2026 12:35:54 -0800
Subject: [PATCH v2 3/3] PCI: Extend link-up delay for AMD Pensando Vulcano
 upstream port
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261217-b4-pci-link-up-timeout-v2-3-4a120cfcc83f@amd.com>
References: <20261217-b4-pci-link-up-timeout-v2-0-4a120cfcc83f@amd.com>
In-Reply-To: <20261217-b4-pci-link-up-timeout-v2-0-4a120cfcc83f@amd.com>
To: Bjorn Helgaas <bhelgaas@google.com>, Brett Creeley
	<brett.creeley@amd.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Jason Gunthorpe
	<jgg@ziepe.ca>, Yishai Hadas <yishaih@nvidia.com>, Shameer Kolothum
	<skolothumtho@nvidia.com>, Kevin Tian <kevin.tian@intel.com>, Alex Williamson
	<alex@shazbot.org>
CC: <linux-pci@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Lukas Wunner
	<lukas@wunner.de>, =?utf-8?q?Ilpo_J=C3=A4rvinen?=
	<ilpo.jarvinen@linux.intel.com>, Eric Joyner <eric.joyner@amd.com>, "Nikhil
 P. Rao" <nikhil.rao@amd.com>, <netdev@vger.kernel.org>, <kvm@vger.kernel.org>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF00018861:EE_|DM6PR12MB4089:EE_
X-MS-Office365-Filtering-Correlation-Id: 66312e36-206f-48a3-6487-08df5c7d69e2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|7416014|36860700016|82310400026|1800799024|56012099006|11063799006|261009223027099003|6133799003|921020|18002099003|22082099003|261026121527099003|261021121427099003|261026140227099003|261028144727099003|261021135927099003|261102123227099003|261022105027099003|10067099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	ywHV/Ff48DOsnmpPpEAfumApn/pEqnqJON5UNtUk49F9+Wv0D4zHoxN6XE3BPESx5zPdI/E2+arjNMMi2Bu1TGr1VevEBVcAjfyTfzl5/ZfEgqzYgw0gp8EcSv6OPgGY7255uwYGnqbxADdowO91lGGWuntKCzAS4y3levWAG5TmFlBsiLZuAhV66vj2Oa1YwXoOaFdLZrz2tqtG7ZyV+Oc4dm/TbrQGL7s78khK4gC7nv9X8pvQTYmeNew4qxmBipE1wyNvNwuowXMKhuYs3MM5SBqcxw2V8RDm2tFp208V6XNIRyg5LDx7cl5Q09vDHAFo/1eJc58uz6QWimbV6kiOBIQAFvnrPBpT3aSmo0+zFzhT27VMQIB5K0UMQBfOin+Lor1QY8VU8m6IOpFCMSiTw6T0RWP4/4o13rEZgo6kCryDTIjxkqy4oWlJYLBnR4GHbbApDygORo1i3Lb3URd9dt++FJ4AeN+Ghz9KM1m35u+bxg1DFmgdfCnwRXsvVCA9xY5bHJWtUxW2aSP/PSH4ZoEFXDkueBIhJy5EUDrVbVMQsFBuM+E3psd8Hw8Rq+IZdP1PJLqf2S/9mV1uiKPQ9S6WEjbegWI0oHpj5FMUxBA62jqExiV2XKk29gSguekkI8txeyDSKJLo2URjlKZtEB4EreXTrvUHqDqeZCj43P612GC4WiYSqApi9oLJZH9EzNW4H6xVtJw0UW00R/rTaRULuvDprhZi8t7ykBc5+wD3R6Udomf2vFy3/o1z
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(36860700016)(82310400026)(1800799024)(56012099006)(11063799006)(261009223027099003)(6133799003)(921020)(18002099003)(22082099003)(261026121527099003)(261021121427099003)(261026140227099003)(261028144727099003)(261021135927099003)(261102123227099003)(261022105027099003)(10067099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	J2AB8pG10zvtjADC80ogzoWdxxu8v+ZR/ZcESXf621vEOni2IxK9eMmJnSCfvPS6SLHk9vc1BJjnSXC83WUM4bIhrXWANigBvfBkVlJIAnsuUcvV/QKUb256afEKJ4jTfvZunaKeNXsnCaoJIIRmd3criikeX20WoqFUjPVhENPKTYoqwD4t8fAx18eNBtknJLCFrDbgEeM1LL44ilrx5PMkFGqPfiLf/5VDcqJ0SMvLoU/XBcVmwpYA+2xWoWjoIeylIuheHhtBOJYUQPzV/PosevcckjN8waeQbqQiquAc2aEj1gL6/OCVZwHWOUQcHb+H30bx6SEjgbuTiwLtjwlwDow3GbjCrd/A/L3Y4lIP3nM394kAtmPLZwnTSdN0mp7CR3lRXSrhPQlDUuJUatxLzU+2T+lRSRRLl8K7UJE44LAKagY0IQeu275W0tSh
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:36:22.5689
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 66312e36-206f-48a3-6487-08df5c7d69e2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00018861.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4089

AMD Pensando cards present a PCIe switch upstream port directly below
the host Downstream Port, with the card's endpoints behind it.

When the SoC of an AMD Pensando Vulcano 800 AI NIC is reset, for
example when the card's management controller power-cycles it after a
fatal error, the link stays down for up to ~12 seconds.  The Root Port
sees a Surprise Down and DPC contains the port, but after releasing DPC
the kernel waits only 1 s for the link to return, so recovery fails and
the card is disconnected even though it would have come back.

Allow 20 seconds for the link to the Vulcano upstream port to come up,
by setting link_up_delay on the Downstream Port above it.

Reviewed-by: Eric Joyner <eric.joyner@amd.com>
Reviewed-by: Nikhil P. Rao <nikhil.rao@amd.com>
Signed-off-by: Brett Creeley <brett.creeley@amd.com>
---
 drivers/pci/quirks.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index 2fae23f65691..138211d6c85d 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -6626,6 +6626,21 @@ static void pci_fixup_d3cold_delay_1sec(struct pci_dev *pdev)
 }
 DECLARE_PCI_FIXUP_FINAL(0x5555, 0x0004, pci_fixup_d3cold_delay_1sec);
 
+/*
+ * The link to an AMD Pensando Vulcano 800 AI NIC can stay down for up to
+ * ~12 seconds after the card's SoC is reset.  The wait for it happens on the
+ * Downstream Port above the card, so set the delay there.
+ */
+static void pci_fixup_pensando_link_up_delay(struct pci_dev *pdev)
+{
+	struct pci_dev *bridge = pci_upstream_bridge(pdev);
+
+	if (bridge)
+		bridge->link_up_delay = 20000;
+}
+DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_PENSANDO, 0x1478,
+			pci_fixup_pensando_link_up_delay);
+
 #ifdef CONFIG_PCIEAER
 static void pci_mask_replay_timer_timeout(struct pci_dev *pdev)
 {

-- 
2.43.0

