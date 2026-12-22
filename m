Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797959246;
	b=3P40JlDT04o4XSwG9eHms6yzDgARQ/yY9OhE3+6HLw2Ejm99J3z6DA5d6XAiMvA96g90
	 zscBDQTGR1bpjnJASeTMPa83FGYe8ZQY1esTPgXOZryj+dE8jYxUDFVUVwK204uv+/nBn
	 /I9tnUuPYhKnClJceRWN57rytYWi3vKZMAEhEPSk9P4wuzlyYQqv6Pe1dFuXpDsCEWr9H
	 hHFkOjGXa0o7GWHt/V2tmuFSUh/XZRW957CLNCx7MF8w9E5QlEU3EBjY83pnOlKAKIuIE
	 u8M4z+OC83XomI4TyNjSJ3fK2bSgM0v8szINM5q3DxUVFHBjhb32PCIcC4HFNRkwY6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959246;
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
	bh=gYQfJ/UO2gM7QAzcYPIIfbeoCjcxUf7ywisWOv9au6M=;
	b=GJhbwKw0e/fhyZkbIPbkCpQ7ttO7l1vXr0nSgA1NPcfL3CJuAWd/sNCpiEh3v1e5deMz
	 oEb9aKLSXBBbERbKixeIMKQR/2riAA8RMyQxpycYdb6BSFd+6rRyXM9Uvq7Jw0/LkGEL8
	 kFDiJpICXf4C8EkMqVpJbbWBUQ492P4eojD0XPmumBjfD3I6HIE1YxjQ+cK/KzN6fCPFl
	 DYLnVpDbO05Z3f3sNGNl0h9KavJm7hcG/Q5atCC7AVXpP1ihbORWhJgTaBPrsIzXkVJ1Y
	 Vjr3xUFg6icO3U9TTiK7f/ZBVhfiIPKzfUOjVXwhZhMRhRLDL5BzBAcNCTF2VXH/Zlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="WfRfxO4/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.35
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012035.outbound.protection.outlook.com [52.101.48.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C00D606A683;
	Tue, 22 Dec 2026 17:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C00D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=WfRfxO4/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nNBSOB/boMs4eKIhZYgVLwFYPDdK6vQgkGEhd20LeW3diPMDGSu40CV0zlgkOEB7z6XaSs9n6bIUWCiuS1jr6AqMA+HE56vZXME2lzAGhCuHomrWr6T0XcVsq0Nfuu3iLBomTOFC4TTP5+WP6j91P6obXJTGFgsMIIuBN7goB+jscODQnWtvh7S/aSopB5srzzblKVts9hukBHkg1cAYr5/1REvGCPLmxBz/ZmG+8wf+Z0GLj1PUj2LLk2xAygfU7tas5sgUrFQASzBfbQyI/sajlxuKh1da6psg4kPR4S9DED5Z3Hw1oU7egX1JIzB2U9j63zPcvlXilNHpSt4yHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gYQfJ/UO2gM7QAzcYPIIfbeoCjcxUf7ywisWOv9au6M=;
 b=yA/+a3gydFhCu70895hnkk1bmwnNIBPeDiB3YPfAxm7wvJVHY1INRa3hnsG/8EGpSx1b4rwcCHd526wCwcCkvSZlfTsH84vAtBDIsc3EIHO62VNnnd9x6Y3u105vgeDWXSWTV2qoUjMJ9nrviDrfkLqXqwfzra0LvBD46k23eNyvH0vTare8o7G75N2G+BE82bxzcjm3T6TmBN4+1C4h1FeTedhfMlrvr1WB5bBx2tYzdjKKDJAjLv/graW7F/tfyojBfMQTPxKsHVokvQnQLzjB7KNW1b7PFZtv1qeflACQYap6M/2ZRvBUx77uKA+OwUzHEfOh0fSUKuKKl6LeeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gYQfJ/UO2gM7QAzcYPIIfbeoCjcxUf7ywisWOv9au6M=;
 b=WfRfxO4/DIYnluspfDUnENktrPQ6VA5nsXP24QiaJmcbCdKM+I2x8godGYYlkGz6mSwssqShfE20IUG1QemjxDlp+kelSMIw3g/chC/EeJccwIe4/NLMYZSsosipLoNOhQEdGLLLCIBJ5ZcIMQuqbGPlKvjfLmHeMUre5OTTtN0=
Received: from LV3P221CA0005.NAMP221.PROD.OUTLOOK.COM (2603:10b6:408:2c6::15)
 by SA1PR12MB5640.namprd12.prod.outlook.com (2603:10b6:806:23e::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 17:07:17 +0000
Received: from BN5PEPF00046987.namprd02.prod.outlook.com
 (2603:10b6:408:2c6:cafe::9c) by LV3P221CA0005.outlook.office365.com
 (2603:10b6:408:2c6::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 17:07:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN5PEPF00046987.mail.protection.outlook.com (10.167.245.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 17:07:16 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 11:07:15 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
Date: Tue, 22 Dec 2026 11:06:47 -0600
Subject: [PATCH 3/3] x86/PCI: Disable native PME on AMD USB4 tunneled Root
 Ports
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
Message-ID: <20261222-amd-usb4-rp-no-msi-v1-3-2edac94e0a1d@amd.com>
References: <20261222-amd-usb4-rp-no-msi-v1-0-2edac94e0a1d@amd.com>
In-Reply-To: <20261222-amd-usb4-rp-no-msi-v1-0-2edac94e0a1d@amd.com>
To: Mika Westerberg <westeri@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
CC: Andreas Noever <andreas.noever@gmail.com>, Yehezkel Bernat
	<YehezkelShB@gmail.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar
	<mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, <x86@kernel.org>, "H. Peter Anvin"
	<hpa@zytor.com>, <linux-usb@vger.kernel.org>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, "S, Sanath" <Sanath.S@amd.com>, "Natikar,
 Basavaraj" <Basavaraj.Natikar@amd.com>, "Mario Limonciello (AMD)"
	<superm1@kernel.org>, Freeman Z <SHD-ISAC@outlook.com>
X-Mailer: b4 0.15.1
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN5PEPF00046987:EE_|SA1PR12MB5640:EE_
X-MS-Office365-Filtering-Correlation-Id: 1931279c-dc32-4d5d-3124-08df604e081d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|32650700020|23010399003|1800799024|7416014|376014|11063799006|56012099006|6133799003|3023799007|22082099003|18002099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261026140227099003|261009223027099003|261026121527099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	KEt7xOOaN/Hn3u5ls9V8FcsW051M2Q4wyI2qReM3FkGFNQkM3OFZwdYb0RfyxVSHqrrUc7DO33vSY5ifJMba/EMLph1NyZT53l3z84T6KcAiZIiiwsPQCtRTzroNhLDmzUhQ6MR8ChNuyHdQIpdkUholfr9WW/hTknZqL/w1SSH1g3QdstQ5AcaVKp7M84hWmqZwLUB0iMWWRvaDF2FdMPVROTd+/cDtvhC68uErPtJlyAv66hhcG/YwN5GRX+38axj8Dx1kqn36hcUA2HWWgDp4GuEoZpGYzZLqPZFCmVHc8SELRNzU0+G38kfM1R4g9eUNfatP6ol5g6/0MNw6IPGiYvM0qzBYtzaYkwpUBJQEJvbpaGlnvOyY1jh3l5kUOysUWle/wb1aCK7DkjfMaRPMwxO1TRXIMl3o3w8qVDJDYk1TB7xHi+kFvsWl1sL/CiooYvY0gYNW7LLcnUsoI0SY2GwUWW82TXYhfX2YkMl/Lg9qZhDXEWePCVWmxYToNK79Zo43X/mIo2J6lVuIYSCPa/CNscEqSp6hGHu+/43GX/PP59j6nesSXZy7NrLK+Z8bpcwB5Oo4NaU1vrcx1wiAodfiy5T+sDQOBRo9xxy1i4Ak6GeINnPddMV55EDC2xRO8UHXP0L3yTQAaa4xyg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(32650700020)(23010399003)(1800799024)(7416014)(376014)(11063799006)(56012099006)(6133799003)(3023799007)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261026140227099003)(261009223027099003)(261026121527099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	1T9SqJd/y/hX/kC4+crmsx9dnxOsFsqKmqDMNuefYiy2Sxw3ZvBwJB+rPPdNqkCpm4RuOKpZ0QAVamqusbjp66CI7z23IDUorfbQQ7swSKdLsBGofXNhEE6ok9pppne6aZUSfULG/X/pYqagSTByg1nM5atyrvhyyuQHjfiSaT9BqVg8kqjnr10hTMoDYYqmTsImZcuIjbsHyYompdlqKfrHxJ14+3kWiHzqzQ53LNY2MyI4kMNVEQSFkbAbOzpJwN3NxBTBQUUidDW54MHtfjpMCFq3cque9JJMA2o4OOrvCUvr9yGZTa4v4vFM2EZrVhMuL0DrvWidGNYnbFLdZ0FF2JrKfe2lnruFRVtZhwKlk1+PBaTvPcQ7+P5SxKjiS87HRKSxPnFSzThtH+Z3Or67YyyLvYiqP69+PxQNgR/qAZRI9Qm9Tvr4jOLK960K
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 17:07:16.9288
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1931279c-dc32-4d5d-3124-08df604e081d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN5PEPF00046987.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB5640

From: "Mario Limonciello (AMD)" <superm1@kernel.org>

On some AMD platforms, a PCIe Root Port used for USB4 tunneling that is in
D3hot cannot deliver its PME as an MSI.  The platform returns Unsupported
Request for the MSI write, which triggers DPC and brings the tunneled link
down.  A device hot-plugged in this state never enumerates.

The Root Ports have no INTx pin, so MSI can't be disabled without breaking
pciehp.  The firmware also signals the wake via an ACPI GPE that does
Notify(Device Wake) on the Root Port, and that works.

Add a final fixup that sets no_native_pme on AMD Root Ports whose
"usb4-host-interface" property references an AMD USB4 router (class
PCI_CLASS_SERIAL_USB_USB4).  portdrv then clears PME Interrupt Enable and
doesn't bind the PME service, so the wake is handled by ACPI.  MSI stays
enabled for pciehp, and non-tunneled Root Ports are unaffected.

Reported-by: Freeman Z <SHD-ISAC@outlook.com>
Closes: https://lore.kernel.org/linux-usb/TYCPR01MB1092795BE7AB51121BBAB292496862@TYCPR01MB10927.jpnprd01.prod.outlook.com/
Signed-off-by: Mario Limonciello (AMD) <superm1@kernel.org>
---
 arch/x86/pci/fixup.c | 38 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/x86/pci/fixup.c b/arch/x86/pci/fixup.c
index 795d81c7a4de4..98426eb4a1f76 100644
--- a/arch/x86/pci/fixup.c
+++ b/arch/x86/pci/fixup.c
@@ -3,10 +3,12 @@
  * Exceptions for specific devices. Usually work-arounds for fatal design flaws.
  */
 
+#include <linux/acpi.h>
 #include <linux/bitfield.h>
 #include <linux/delay.h>
 #include <linux/dmi.h>
 #include <linux/pci.h>
+#include <linux/property.h>
 #include <linux/suspend.h>
 #include <linux/vgaarb.h>
 #include <asm/amd/node.h>
@@ -1180,3 +1182,39 @@ static void quirk_tuxeo_rp_d3(struct pci_dev *pdev)
 }
 DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x1502, quirk_tuxeo_rp_d3);
 #endif /* CONFIG_SUSPEND */
+
+/*
+ * On AMD platforms with integrated USB4 routers, using MSI for native PCIe PME
+ * events on the PCIe Root Ports used for tunneling does not work properly.
+ * These Root Ports have no legacy INTx pin so MSI must remain enabled for
+ * pciehp; disable only native PCIe PME on them instead.
+ */
+static void quirk_amd_usb4_rp_no_native_pme(struct pci_dev *pdev)
+{
+	struct pci_dev *nhi;
+
+	if (!pci_is_pcie(pdev) || pci_pcie_type(pdev) != PCI_EXP_TYPE_ROOT_PORT)
+		return;
+
+	struct fwnode_handle *fwnode __free(fwnode_handle) =
+		fwnode_find_reference(dev_fwnode(&pdev->dev),
+				      "usb4-host-interface", 0);
+	if (IS_ERR(fwnode))
+		return;
+
+	struct device *nhi_dev __free(put_device) =
+		acpi_bus_get_primary_device(to_acpi_device_node(fwnode));
+	if (!nhi_dev || !dev_is_pci(nhi_dev))
+		return;
+
+	nhi = to_pci_dev(nhi_dev);
+	if (nhi->vendor != PCI_VENDOR_ID_AMD ||
+	    nhi->class != PCI_CLASS_SERIAL_USB_USB4)
+		return;
+
+	pdev->no_native_pme = 1;
+	pci_info(pdev, "Disabling native PME for AMD USB4 tunneled root port\n");
+}
+DECLARE_PCI_FIXUP_CLASS_FINAL(PCI_VENDOR_ID_AMD, PCI_ANY_ID,
+			      PCI_CLASS_BRIDGE_PCI, 8,
+			      quirk_amd_usb4_rp_no_native_pme);

-- 
2.43.0

