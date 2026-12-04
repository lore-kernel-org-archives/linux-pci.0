Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796408179;
	b=P2+6fmkGOwZ9KqZgs9Ylf10/LTAz37juWUPUjdg4UklfIxDky3o4LgodYiMaKM2uk+Ct
	 sek6OWSZN772JVTO24pfTO1pCzj4vMD8MV720WzaaZGEm7Joj/9oDoX3PRMjhH/cERjxp
	 i/PCO5DEZvZMweeCugWk9mZ6BgDmlu41gidmh4L+sW3/zj4BbgRlEx4lfs22ekkQSFaK3
	 b9zTUTEst1u+xGNZtkqjojA1cNdA6IHVrONxEvfi3EmpKRn4lKsZ29+G5OdAb7oeHVDJs
	 HnlkOfZ9FVTEeYJ+yfDDGNAq6bK8XkCRVSkGHQP0+y0G1mMQyh5hQIb15skJLmd8cgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408179;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=Ji+We4iGWHywGf3jhzqgnrkB+ngBAuf/evmDjRwE2W8=;
	b=q8qyXXWs19Ak6PfHCyTL+OmssWhk7Tob6NdMJEro140nRcSRvQXQpHimXXJDBwzagANG
	 cBcGEPQCaWaYHC5r9N14K09A52pwTW5tD35aCrracL88mTGSAwrv6n4OBTRJO7LW0waDQ
	 3Kzfxj6VFV+dn9ru5JqUHpzIKQdAQQ9qKAmESQ+v4LaNkh/OJUJULnb+/mOKuc6vn+aJu
	 uqp1Ymbl5lyoSDQB3JHW1ZlowDhaLhchh079gwwqK7HniT8f2TCHytn8RdQvPSx5szZPi
	 UB4FLe0yd+8mDOuq0k+/gewOUxfkfsSSF50e8FQ0NJ0Bvm6EYpnkrfcF4U1ThTJeAFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vH4Qe0Kd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.30
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012030.outbound.protection.outlook.com [52.101.48.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC4ED606A322;
	Fri,  4 Dec 2026 18:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC4ED606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vH4Qe0Kd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YTLB+aoW9VSA+WOyBr+0gnXFsnP4hrxvV3jEAn8ZfBepp4Vn+MjTkgJUV39OVLK40wMiWHoDXoHU7WK3khbEOOWObGBTZNxk/Jh/y83R3rpQ4lNUC7rAJDf/qq9Uvj7BJ+CBkh/lg9XCBFtSMoao1+2AKY5kVwMaRXaC/bJQlJwoNPFrAPhxPtKC9AURtT15bjOiGzxcPAK+aM0pjigZRAcT1siti5HjSBZH50kMD2sBx8HdIloMzbVQzZwY3RAX9D+5iUEP/MWJbnyNldqGW+1dFZatCv64o6ipuVaLCsI4poYf2XV80OyBDrRpwCc8cxILpxEEZZLt8UdlMgNhiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ji+We4iGWHywGf3jhzqgnrkB+ngBAuf/evmDjRwE2W8=;
 b=tcNod3BcfWP6OduuV8fpeigofr0Zmg2C88HYDPMd5f/69IWKhfRE/R17XRQtmuAbQsFFoEC5MNZqxA69BpNWaefbySo3/GL8VflWItMVL1MzqAOj/cRgXbueltKAGZ70sd8tUg1Alemz1VNV72qPOU5lvgUEep6AmU6WJWSj2AmjVEuwlnF47XZPVz3a/nVtP7YaFbxmKGR7okVSN2WU/9e2q6iyrcsp2hBiZHEpLlL3q6ZaUQ/ufy/QObnHNcTujZQ5GLn6IOF0nhskm/O22zlcMPL7PinS4bt+VQfnePXqERT5EH22rrz15+8BYPg9otku1fYP/h89jB1lN60Iyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ji+We4iGWHywGf3jhzqgnrkB+ngBAuf/evmDjRwE2W8=;
 b=vH4Qe0KdziD7Cukp6H1l2jVif1WIQFiv7Exltk5q0YEzY9Mq0KUDaqQhzYi6eAeMp7F/vRSO8XXijURUduJ7z2hBaoV22YwZU69SAJeuuzyuPgh16egU/lutNFW45VdbB9++7sWMrsWrh7WLflSsU03Kip8SssN+xLPggnD2XLI=
Received: from CH2PR16CA0012.namprd16.prod.outlook.com (2603:10b6:610:50::22)
 by SAWPR12MB999292.namprd12.prod.outlook.com (2603:10b6:806:55c::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 18:16:15 +0000
Received: from BL2PEPF000352CD.namprd02.prod.outlook.com
 (2603:10b6:610:50:cafe::1a) by CH2PR16CA0012.outlook.office365.com
 (2603:10b6:610:50::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 18:16:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BL2PEPF000352CD.mail.protection.outlook.com (10.167.249.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 18:16:15 +0000
Received: from quartz-7b1chost (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 12:16:06 -0600
From: Yazen Ghannam <yazen.ghannam@amd.com>
To: <bhelgaas@google.com>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-acpi@vger.kernel.org>,
	<linux-edac@vger.kernel.org>
CC: Yazen Ghannam <yazen.ghannam@amd.com>
Subject: [PATCH v3 1/6] PCI/portdrv: Group PCI Exp Cap services into a single mask
Date: Fri, 4 Dec 2026 12:15:49 -0600
Message-ID: <20261204181556.1418843-2-yazen.ghannam@amd.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204181556.1418843-1-yazen.ghannam@amd.com>
References: <20261204181556.1418843-1-yazen.ghannam@amd.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352CD:EE_|SAWPR12MB999292:EE_
X-MS-Office365-Filtering-Correlation-Id: 8c17f91a-5b47-4b69-cb1f-08df5232af4b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261021121427099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	THmTXTTMTEZ7uRlUQazF7mZIwal6LNwlYWwGnhBtg7nWnI7oV7Lb1ZFbN7gIq0ns0TkBlltmVYOCBzATEh/WBSkxPzZy02hzjIsKWdp2/uoi77Hzfx9YYQCP3TT0LhMDeV0OlbQA5L8RWDWDCNDFtrSq0aGFjDBb7JjVdaPXA6Rl70LJderwVWoTMllxpirayvMXLc/mMzOqPyK3lx7G8dUuH5BSQujYRodh+WxynRBIvNWIPf08M+v196p0SzQ9Nqwc0sJ4AaXXWMcV6hVpvs5EcgQAAY/32hFj759/QsiVpy/aumGzfqj8axc7ZnysHmAkK56yTjLfWDrrl9QDDOaao+mv+Jd5isKelS64z90UJAj1PHZdDVnNG9FTLIgIrb3FhYTskfxB7bHNYfm9I2yfIgkOnCkSm0wZCEMucJiaOrfrW8m7+9x/CuE0aRcVf71lKNVP5EMxrWk66IGXdhKSDTcpu8rS2hp8QZy5y+zjf8h/V+6dNYzLZwq1Sc6f9IphrMknNvreC3Vgrt8roXDp11Gcu6pYbvYQ8TwoLMkeGAqSG5JnHiiHpuifL3Xhw1ss4tT8CR9PXOQYuN6qVr1U+jPtLdpTvTatpaGJzbW9icQ2i1nLDpUcMNNC5jA7o56aYSoGkT6TBZXtDEV48/Ss0s7CE3NbjOn1edpeXuVpkxfU18HOj18EXL54hnnC9uyUmhp9SopmbdhzAmdneg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vrilW5J+pIJuB0pdhmt8C6ewYoOTQVmoikd9DKPbE9q+ZWxlZDH61achEH9KEXH73VolKudZyDtFMcwUfD1u+zA9omHWo+55Mv+RpZ/1/CkJZY/x/U+2UQYydZy+ud3oA0J5uaGerNwDy/4ZkEFapw+4xmEKz2txWD3Dal1/EW8hSn271nsKCBL/HmYB6iuKPkp+EhFEiPLAWuMuuGEYO6D04diVUfU/vhWlFt7Crvjuw6zsh543XW5Ob1/HMO2JzGC0Jin1Ei+JD9VCsz3iBA2TwbhFvRXmPZO1eamq2rR5AZawIo0OEcI8j/AXz95DEL5Hnqtcv7h53NZjJbDg4Bsv2lAiJ8Z7o+3JDzwC0v07eRTQEBokGtLyM5a6U5p8zmN3UUL0ttdTS0MbiJBGgSa9C9FuNbWq2/+PUTgCLOxHvpxTewfQUzptanYeidph
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:16:15.2251
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8c17f91a-5b47-4b69-cb1f-08df5232af4b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352CD.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWPR12MB999292

PME, hotplug and bandwidth notification share the PCI Express Capability
interrupt vector. The set is open-coded as a bitmask in two places.

Define PCIE_PORT_SERVICES_EXPCAP beside the service bits and use it.
Assign the shared vector by iterating the mask, so adding a service is a
single edit.

The loop writes only the irqs[] slots of services in the mask. The old
code also filled the other slots of the group, which were never read.

No functional change intended.

Signed-off-by: Yazen Ghannam <yazen.ghannam@amd.com>
---
 drivers/pci/pcie/portdrv.c | 16 ++++++++--------
 drivers/pci/pcie/portdrv.h |  5 +++++
 2 files changed, 13 insertions(+), 8 deletions(-)

diff --git a/drivers/pci/pcie/portdrv.c b/drivers/pci/pcie/portdrv.c
index f1beb440a3dc..17a2d4a12349 100644
--- a/drivers/pci/pcie/portdrv.c
+++ b/drivers/pci/pcie/portdrv.c
@@ -67,8 +67,7 @@ static int pcie_message_numbers(struct pci_dev *dev, int mask,
 	 * 7.8.2, 7.10.10, 7.31.2.
 	 */
 
-	if (mask & (PCIE_PORT_SERVICE_PME | PCIE_PORT_SERVICE_HP |
-		    PCIE_PORT_SERVICE_BWCTRL)) {
+	if (mask & PCIE_PORT_SERVICES_EXPCAP) {
 		pcie_capability_read_word(dev, PCI_EXP_FLAGS, &reg16);
 		*pme = FIELD_GET(PCI_EXP_FLAGS_IRQ, reg16);
 		nvec = *pme + 1;
@@ -114,6 +113,8 @@ static int pcie_port_enable_irq_vec(struct pci_dev *dev, int *irqs, int mask)
 {
 	int nr_entries, nvec, pcie_irq;
 	u32 pme = 0, aer = 0, dpc = 0;
+	unsigned long expcap;
+	unsigned int i;
 
 	/* Allocate the maximum possible number of MSI/MSI-X vectors */
 	nr_entries = pci_alloc_irq_vectors(dev, 1, PCIE_PORT_MAX_MSI_ENTRIES,
@@ -148,13 +149,12 @@ static int pcie_port_enable_irq_vec(struct pci_dev *dev, int *irqs, int mask)
 			return nr_entries;
 	}
 
-	/* PME, hotplug and bandwidth notification share an MSI/MSI-X vector */
-	if (mask & (PCIE_PORT_SERVICE_PME | PCIE_PORT_SERVICE_HP |
-		    PCIE_PORT_SERVICE_BWCTRL)) {
+	/* These services share the PCIe Capability Interrupt Message Number */
+	expcap = mask & PCIE_PORT_SERVICES_EXPCAP;
+	if (expcap) {
 		pcie_irq = pci_irq_vector(dev, pme);
-		irqs[PCIE_PORT_SERVICE_PME_SHIFT] = pcie_irq;
-		irqs[PCIE_PORT_SERVICE_HP_SHIFT] = pcie_irq;
-		irqs[PCIE_PORT_SERVICE_BWCTRL_SHIFT] = pcie_irq;
+		for_each_set_bit(i, &expcap, PCIE_PORT_DEVICE_MAXSERVICES)
+			irqs[i] = pcie_irq;
 	}
 
 	if (mask & PCIE_PORT_SERVICE_AER)
diff --git a/drivers/pci/pcie/portdrv.h b/drivers/pci/pcie/portdrv.h
index e1b6a8af6f71..31fda7a09f0f 100644
--- a/drivers/pci/pcie/portdrv.h
+++ b/drivers/pci/pcie/portdrv.h
@@ -23,6 +23,11 @@
 #define PCIE_PORT_SERVICE_BWCTRL_SHIFT	4	/* Bandwidth Controller (notifications) */
 #define PCIE_PORT_SERVICE_BWCTRL	(1 << PCIE_PORT_SERVICE_BWCTRL_SHIFT)
 
+/* Services sharing the PCI Express Capability Interrupt Message Number */
+#define PCIE_PORT_SERVICES_EXPCAP	(PCIE_PORT_SERVICE_PME | \
+					 PCIE_PORT_SERVICE_HP | \
+					 PCIE_PORT_SERVICE_BWCTRL)
+
 #define PCIE_PORT_DEVICE_MAXSERVICES   5
 
 #ifdef CONFIG_PCIEAER
-- 
2.55.0

