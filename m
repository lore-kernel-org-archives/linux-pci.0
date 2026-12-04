Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796408184;
	b=phCO5IzLSp3gEFrJmIAewCbSc5ctA1ioEl6ZWUxAqdpsOKCKn7S9s/PMbnsvtpW01oDE
	 YFl00ORdvwXoY7M590folSCISJDqySE2FlaLXaMy21eTzLtm1gQzmCeJLfamxjZxQCi+1
	 51k/1iyY/6hvI/U9ctauv8UvSwdwmPZuJaTkAeZmxse/DvlksQc9NaCIO+aG0pZJ6iP3q
	 Ba2nf5QJKZrSp40hRiLAPEncMGSyAXUXEbVoNE1i4CJq+GJTdHSodyw5gERgtFgLL+rin
	 ATydiLpllRi8ZtE3ldfJBE1TiB0Ua4KfKmXr7kCVO4x8fK+6LaWdTXujlepCnckw6bQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408184;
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
	bh=E67hjUtMKV7KhZ+pIe31SoQTBM3MSKyIJGlAq/WXrXE=;
	b=L3FGcyPt8MGwY/vr1PhFCyI/8hE96dl0p/bGS8dEvtKFfMBvXmaPc7hGBj6XDKppt6AE
	 c9Obn/oY4nfo+wq+VFpfvIR6AhgE4E0o1DqmbE8aPHJCW/Fa/UfBem5qyC1vACanm2ZOJ
	 oJh2qRzn4vd8SSMfemCSFSxImPsHmX9fSCjeDcKh3AfiGyT+372F6UZ4a2yA6R2gArafr
	 HhRz1w+ZMU571f2tqgPvV+vEdza5T0yNmo4jfSIEL8dwx5VckJegI8EibvlYFe23jjFTN
	 zpqgs/G/yW8wIsO5YtgCerzx1Kp854bryxI1IR8wewLYCrHWs0P1gOqzwUXjs+YU2Vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gJfx8i8R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.39
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012039.outbound.protection.outlook.com [40.93.195.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37488606A687;
	Fri,  4 Dec 2026 18:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37488606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gJfx8i8R
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yyOUSyVQouMTp4/yzI9QSNjWc/hGNpNQVccVNj9+tkkFRjrrhcIBJthQEKB9S029BpWAfASspBqYOffIJntHZrTs6ah1EF7unBg/3RvfOZeKDJ1HKecF30kDtId9aZtO2pECMyLQhj8EvjBO9lhtpkZZkYsFAnbYIlvrlxmFaFms7RcM8hUMAel637IGQHVf862/6mx1Q/ImBlYEXvHSVV6zQguk6gzfIrA3l+QCP3PGrqZWRGd5E90Lq3mXeT0bujGwYiI2uOWrt80Nc5DyhRJkdbvCpo2x7qGHrr1G+Yr7vnzt4S7YjJ6HIO4ipAxGiXvrhsNV5B4sGyPXZMNiAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E67hjUtMKV7KhZ+pIe31SoQTBM3MSKyIJGlAq/WXrXE=;
 b=JTZ7jjg9GBWcnkqIi6ff7fvs6vnIHsTZyRyBOOKK5rKzhB9R2JzrWBpGYriiM5iYCHRzfdYZ6gVsA1QeBfCLGTN8kM2AKGG2qnDsAVxNQXpcxZOhx/oJSkWydkOPDRRa2LUJqV/sGv3fYCnI8r7OyyVhAKIBlAQEsQzSBPAy0r7AQ+6iyO68oos2Ka9qfaJ07Qld8hzlogPO6lzTPq43MNChjevVyB6OJlDUzeapnKEVRWy0gyTz9qqlmcsa0GyrcMeIId0by8xRmGVBIoxyQM2vuJ6HJCkmD0PXGYhUIlgKOW67QnSb+7ol4ODW1ZmgJKvF2RsMrIwF1HMNu8qVtA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E67hjUtMKV7KhZ+pIe31SoQTBM3MSKyIJGlAq/WXrXE=;
 b=gJfx8i8RiMBhiWju1ZKZpn6+g0JFOOv7i12QCisy4+yiqrrG2gzzP6t3/SOn39BGOoAqha7YgtUgvaGJPaxqPInfVJ0Em3xqPpwm8USjMlQpT5kZGLJIR1gh2Wc0+V2DtZsIJT1dKjfXBg+PvSNkfnHVg27zebWZZg6HFBzbfHw=
Received: from CH2PR16CA0022.namprd16.prod.outlook.com (2603:10b6:610:50::32)
 by PH7PR12MB9150.namprd12.prod.outlook.com (2603:10b6:510:2eb::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 18:16:18 +0000
Received: from BL2PEPF000352CD.namprd02.prod.outlook.com
 (2603:10b6:610:50:cafe::a) by CH2PR16CA0022.outlook.office365.com
 (2603:10b6:610:50::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 18:16:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BL2PEPF000352CD.mail.protection.outlook.com (10.167.249.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 18:16:18 +0000
Received: from quartz-7b1chost (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 12:16:08 -0600
From: Yazen Ghannam <yazen.ghannam@amd.com>
To: <bhelgaas@google.com>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-acpi@vger.kernel.org>,
	<linux-edac@vger.kernel.org>
CC: Yazen Ghannam <yazen.ghannam@amd.com>
Subject: [PATCH v3 4/6] PCI/FLIT: Add support for the Extended Flit Error Counter
Date: Fri, 4 Dec 2026 12:15:52 -0600
Message-ID: <20261204181556.1418843-5-yazen.ghannam@amd.com>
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
X-MS-TrafficTypeDiagnostic: BL2PEPF000352CD:EE_|PH7PR12MB9150:EE_
X-MS-Office365-Filtering-Correlation-Id: 59c6f82b-470d-433c-d666-08df5232b0f4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|56012099006|261021123027099003|261102123227099003|261026140227099003|261022075727099003|261022105027099003|261021121427099003|10067099003|261028144727099003|261026121527099003|261009223027099003|11063799006|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	ajjJAB7rPP70VXZtZgj82FNEYzNMkf8um4PSQzz9CoCS7FGktvMRSL7KdkjgN5ABOCdOhyRciH5SQLb9aOa7lbi03qWG/dFiIx59XJAxPYOrXu2qXgHsQdGVScuTw7J9NNxXmQY3zkX/ddSFYrs4oRyk7NBbl3zviBLxw+UfjF+N9jQDK0XDwLUcAqNXJbP4L4PFASeN5b2N40BpHthvbEroz+YfPET9Jw42xyoflV9UluRNlDwvV70c/mhXkRHMXhpn+XGXCrBpNgnHRsYIBfb7mpjKiobHbRShTNmmFJskQ4PlyU8EWGutGsq7KStWbnNPJP8ELWEG4x0SnY15b5unAnwRbqCeWMjKjrEkdwib2KKe/zCUQ1FmlwV5qk9D71qD+EUDtUTQoT/cX2rL5cQnKMhAYePPcVdd+NntLAGqwmjneJs/sCD2hlih+qvSPAqMXCBNuxZj3ZcdrgAv9w0yMvILyvYQAsncmb6naabNC9p6cNgeiHlDQSzztI5hSAV4nkS7YREzyQSOHHnqVGUPUUnM8yFG+flai2lvrs+iwfFOvHRwOEk6KXgBIYMCPFQSi0FxTin636NaEiHFUsR/XHoO1ZfL46LDKpbL7FYdhX9raajhY1z12zph2GceTdp/sC1cxDdW08uhCGTbzhBACl13Nr4kvTVYKhI7Gdvpobin/Q/7B+jme3Ad/WGwV8fSMlrz+T3UVnnxb0PFEQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(56012099006)(261021123027099003)(261102123227099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021121427099003)(10067099003)(261028144727099003)(261026121527099003)(261009223027099003)(11063799006)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	bTAm6dMXpkwWJBb0J6OwSAMxJywGo3eGfEqfHqaH11zwwXa9izrT06R/DB2w6n72fbEUAqIA8TIhWTUBaT7FOj2iMSISUmmvb0WuJyS5MStR0P/09LUdGwPPeqIOXoOwRfVV7jiOculFvQ2xP1rzPxqhPQt+U5Z/SvVKn9EApOGmhXj4lFhVWEUcCodtL+3phrMV/gj/AO/PkOa+w7uiMoguTriWalAZcXDvLN8PN+xhrrMugiczoBkYFSLauvFagwxsKPxA22UsnwPeq6mthB1WevfRRldM8MnStLUIw2mqTkxvDFeIbsBddQbA+tf9+vTWGw1yz4iwxqbIELXpLrF75/q1tEQveac5pl73WEnhdF+RTZa8+DL7MJHgabNgLs2U7BTGZvBehlEWHzlc6s0gWOjxWJJoXLDI94Z2CrS9g4znQJ2XwSUY0qbDaLYi
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:16:18.0141
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 59c6f82b-470d-433c-d666-08df5232b0f4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352CD.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9150

Capability Version 2h adds an optional Extended Flit Error Counter, with
a 16-bit count and trigger and programmable decrement rates.[1] Use it
in place of the Flit Error Counter where present.

[1] PCIe r7.1, sec 6.38.1 and 7.7.9.17 to 7.7.9.20

Signed-off-by: Yazen Ghannam <yazen.ghannam@amd.com>
---
 drivers/pci/pcie/flit.c       | 106 ++++++++++++++++++++++++++++++++--
 include/uapi/linux/pci_regs.h |  10 ++++
 2 files changed, 110 insertions(+), 6 deletions(-)

diff --git a/drivers/pci/pcie/flit.c b/drivers/pci/pcie/flit.c
index 00409dd7bb95..97395b694238 100644
--- a/drivers/pci/pcie/flit.c
+++ b/drivers/pci/pcie/flit.c
@@ -37,12 +37,15 @@
 
 enum flit_save_slot {
 	FLIT_SAVE_CNTR_CTRL,
+	FLIT_SAVE_EXT_CNTR_CTRL1,
+	FLIT_SAVE_EXT_CNTR_CTRL2,
 	FLIT_SAVE_SLOTS
 };
 
 struct flit_cntr {
 	u16 ctrl;			/* Control register offset */
 	u16 sta;			/* Status register offset */
+	bool dword;			/* Control and Status are dwords */
 	enum flit_save_slot slot;	/* save buffer slot of Control */
 	u32 en;				/* Counter Enable */
 	u32 intr_en;			/* Interrupt Enable */
@@ -60,14 +63,31 @@ static const struct flit_cntr flit_base_cntr = {
 	.intr_gen	= PCI_FLIT_ERR_CNTR_STA_INTR_GEN,
 };
 
+static const struct flit_cntr flit_ext_cntr = {
+	.ctrl		= PCI_FLIT_EXT_CNTR_CTRL1,
+	.sta		= PCI_FLIT_EXT_CNTR_STA,
+	.dword		= true,
+	.slot		= FLIT_SAVE_EXT_CNTR_CTRL1,
+	.en		= PCI_FLIT_EXT_CNTR_CTRL1_EN,
+	.intr_en	= PCI_FLIT_EXT_CNTR_CTRL1_INTR_EN,
+	.trigger	= PCI_FLIT_EXT_CNTR_CTRL1_TRIGGER,
+	.intr_gen	= PCI_FLIT_EXT_CNTR_STA_INTR_GEN,
+};
+
 struct flit_info {
 	spinlock_t lock;	/* serializes Counter Control read-modify-write */
 	const struct flit_cntr *cntr;	/* the counter the driver runs */
+	u32 cntr_cap;		/* Flit Error Counter Capability, 0 in 1h */
 	u32 enable;		/* what flit_cntr_enable() turns on */
 	u16 trigger;		/* Trigger Event on Error Count to program */
 	bool cntr_enabled;	/* Counter Enable as the driver intends it */
 };
 
+static bool flit_ext(struct flit_info *info)
+{
+	return info->cntr == &flit_ext_cntr;
+}
+
 /* The port types pcie_portdrv_probe() claims */
 static bool flit_is_port(struct pci_dev *pdev)
 {
@@ -93,10 +113,46 @@ static bool flit_is_native(struct pci_dev *pdev)
 	return host->native_flit && host->native_aer;
 }
 
+static u32 flit_read_cntr_cap(struct pci_dev *pdev)
+{
+	u32 hdr, cap;
+
+	pci_read_config_dword(pdev, pdev->flit_cap, &hdr);
+	if (PCI_EXT_CAP_VER(hdr) < 2)
+		return 0;
+
+	pci_read_config_dword(pdev, pdev->flit_cap + PCI_FLIT_ERR_CNTR_CAP, &cap);
+
+	return cap;
+}
+
+static void flit_select_cntr(struct pci_dev *pdev)
+{
+	struct flit_info *info = pdev->flit_info;
+
+	info->cntr = &flit_base_cntr;
+	if (!(info->cntr_cap & PCI_FLIT_ERR_CNTR_CAP_EXT))
+		return;
+
+	/* Running both counters, or both interrupts, is undefined */
+	pci_clear_and_set_config_word(pdev,
+				      pdev->flit_cap + PCI_FLIT_ERR_CNTR_CTRL,
+				      PCI_FLIT_ERR_CNTR_CTRL_EN |
+				      PCI_FLIT_ERR_CNTR_CTRL_INTR_EN, 0);
+
+	info->cntr = &flit_ext_cntr;
+}
+
 static u32 flit_cntr_read(struct pci_dev *pdev, u16 reg)
 {
 	int pos = pdev->flit_cap + reg;
 	u16 val16;
+	u32 val;
+
+	if (pdev->flit_info->cntr->dword) {
+		pci_read_config_dword(pdev, pos, &val);
+		return val;
+	}
 
 	pci_read_config_word(pdev, pos, &val16);
 
@@ -106,12 +162,18 @@ static u32 flit_cntr_read(struct pci_dev *pdev, u16 reg)
 
 static void flit_cntr_write(struct pci_dev *pdev, u16 reg, u32 val)
 {
-	pci_write_config_word(pdev, pdev->flit_cap + reg, val);
+	int pos = pdev->flit_cap + reg;
+
+	if (pdev->flit_info->cntr->dword)
+		pci_write_config_dword(pdev, pos, val);
+	else
+		pci_write_config_word(pdev, pos, val);
 }
 
 void pci_flit_init(struct pci_dev *pdev)
 {
 	struct flit_info *info;
+	unsigned int slots;
 	u16 trigger;
 	u32 ctrl;
 
@@ -130,17 +192,24 @@ void pci_flit_init(struct pci_dev *pdev)
 
 	pdev->flit_info = info;
 
+	info->cntr_cap = flit_read_cntr_cap(pdev);
+
 	spin_lock_init(&info->lock);
 
-	info->cntr = &flit_base_cntr;
+	flit_select_cntr(pdev);
 	info->enable = info->cntr->en | info->cntr->intr_en;
 
 	ctrl = flit_cntr_read(pdev, info->cntr->ctrl);
 	trigger = field_get(info->cntr->trigger, ctrl);
 	info->trigger = trigger ? trigger : FLIT_DEFAULT_TRIGGER;
 
+	slots = flit_ext(info) ? FLIT_SAVE_SLOTS : FLIT_SAVE_CNTR_CTRL + 1;
 	pci_add_ext_cap_save_buffer(pdev, PCI_EXT_CAP_ID_FLIT,
-				    FLIT_SAVE_SLOTS * sizeof(u32));
+				    slots * sizeof(u32));
+
+	pci_dbg(pdev, "Flit Logging Extended Capability present, using the %s\n",
+		flit_ext(info) ? "Extended Flit Error Counter" :
+				 "Flit Error Counter");
 }
 
 void pci_flit_exit(struct pci_dev *pdev)
@@ -165,7 +234,7 @@ void pci_save_flit_state(struct pci_dev *pdev)
 	const struct flit_cntr *cntr;
 	u16 flit = pdev->flit_cap;
 	unsigned long flags;
-	u32 *slots;
+	u32 *slots, ctrl1;
 	u16 ctrl;
 
 	if (!flit)
@@ -181,6 +250,17 @@ void pci_save_flit_state(struct pci_dev *pdev)
 	pci_read_config_word(pdev, flit + PCI_FLIT_ERR_CNTR_CTRL, &ctrl);
 	slots[FLIT_SAVE_CNTR_CTRL] = ctrl;
 
+	if (flit_ext(info)) {
+		pci_read_config_dword(pdev, flit + PCI_FLIT_EXT_CNTR_CTRL1,
+				      &ctrl1);
+		pci_read_config_dword(pdev, flit + PCI_FLIT_EXT_CNTR_CTRL2,
+				      &slots[FLIT_SAVE_EXT_CNTR_CTRL2]);
+
+		/* Reads as zero, but restoring a one would clear the counter */
+		ctrl1 &= ~PCI_FLIT_EXT_CNTR_CTRL1_CLEAR;
+		slots[FLIT_SAVE_EXT_CNTR_CTRL1] = ctrl1;
+	}
+
 	/* Counter Enable is clear in the register while an event is serviced */
 	if (info->cntr_enabled)
 		slots[cntr->slot] |= cntr->en;
@@ -203,10 +283,21 @@ void pci_restore_flit_state(struct pci_dev *pdev)
 	if (!slots)
 		return;
 
-	/* Event servicing can run during a runtime resume or slot reset */
+	/*
+	 * Event servicing can run during a runtime resume or slot reset. Write
+	 * Flit Error Counter Control first so the two counters never overlap,
+	 * and the decrement rates before the counter they apply to.
+	 */
 	spin_lock_irqsave(&info->lock, flags);
 	pci_write_config_word(pdev, flit + PCI_FLIT_ERR_CNTR_CTRL,
 			      slots[FLIT_SAVE_CNTR_CTRL]);
+
+	if (flit_ext(info)) {
+		pci_write_config_dword(pdev, flit + PCI_FLIT_EXT_CNTR_CTRL2,
+				       slots[FLIT_SAVE_EXT_CNTR_CTRL2]);
+		pci_write_config_dword(pdev, flit + PCI_FLIT_EXT_CNTR_CTRL1,
+				       slots[FLIT_SAVE_EXT_CNTR_CTRL1]);
+	}
 	spin_unlock_irqrestore(&info->lock, flags);
 }
 
@@ -218,7 +309,10 @@ static void __flit_cntr_ctrl_update(struct pci_dev *pdev, u32 clear, u32 set)
 
 	lockdep_assert_held(&pdev->flit_info->lock);
 
-	pci_clear_and_set_config_word(pdev, pos, clear, set);
+	if (cntr->dword)
+		pci_clear_and_set_config_dword(pdev, pos, clear, set);
+	else
+		pci_clear_and_set_config_word(pdev, pos, clear, set);
 }
 
 /* pcie_do_recovery() restores the save buffer without saving it first */
diff --git a/include/uapi/linux/pci_regs.h b/include/uapi/linux/pci_regs.h
index 73482024359b..803bfb6fbf49 100644
--- a/include/uapi/linux/pci_regs.h
+++ b/include/uapi/linux/pci_regs.h
@@ -1203,6 +1203,16 @@
 #define  PCI_FLIT_ERR_CNTR_CTRL_TRIGGER	0x0ff0		/* Trigger Event on Error Count */
 #define PCI_FLIT_ERR_CNTR_STA		0x0e		/* Flit Error Counter Status Register */
 #define  PCI_FLIT_ERR_CNTR_STA_INTR_GEN	0x0008		/* Interrupt Generated based on Trigger */
+#define PCI_FLIT_ERR_CNTR_CAP		0x3c		/* Flit Error Counter Capability Register */
+#define  PCI_FLIT_ERR_CNTR_CAP_EXT	0x00000002	/* Extended Flit Error Counter Supported */
+#define PCI_FLIT_EXT_CNTR_CTRL1		0x40		/* Ext Flit Error Counter Control 1 */
+#define  PCI_FLIT_EXT_CNTR_CTRL1_EN	0x00000001	/* Ext Flit Error Counter Enable */
+#define  PCI_FLIT_EXT_CNTR_CTRL1_INTR_EN 0x00000002	/* Ext Flit Error Counter Intr Enable */
+#define  PCI_FLIT_EXT_CNTR_CTRL1_CLEAR	0x00000010	/* Clear Ext Flit Error Counter */
+#define  PCI_FLIT_EXT_CNTR_CTRL1_TRIGGER 0x001fffe0	/* Trigger Event on Ext Error Count */
+#define PCI_FLIT_EXT_CNTR_CTRL2		0x44		/* Ext Flit Error Counter Control 2 */
+#define PCI_FLIT_EXT_CNTR_STA		0x48		/* Ext Flit Error Counter Status */
+#define  PCI_FLIT_EXT_CNTR_STA_INTR_GEN	0x00000080	/* Intr Generated on Ext Trigger */
 
 /* Native PCIe Enclosure Management */
 #define PCI_NPEM_CAP     0x04 /* NPEM capability register */
-- 
2.55.0

