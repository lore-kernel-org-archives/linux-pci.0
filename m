Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797959251;
	b=kZ639TzmFugPAn6m8HRiE4Nn9D3spiZpFU3O0tGH63xFYYec6zJmI1KlWdUt/UU4aGQj
	 QRK/KEnZLq1TlY8dOJ7SQ7FiZNueE+0/jJtTc6mu+SUN1UvLTn1RE+vIZ5psycoJ8XkGr
	 SqUyFhoY+aceIELVAx+SqVDuY76mBfvyw19CJkGG8kMGsuw6w8q3m+tKzIYSsfcA2MaUO
	 NPkGOSm4+SdypbRYZvh3dDFv/+iQnXyPDNpGc2G2hIGJtK7lDs/ttRqWB9OVqhRy0kCeL
	 ogrnDty4eFoSWZM/YeEsarIVYaq/k7duH3pajRYD1qWvk1uwerWF/mFCRZ05WxB16oQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959251;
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
	bh=sGljaF9nb7v4qXFUpDpmO/uMmMutYnQbdIJqfkCG/s8=;
	b=HZPvw8VD96c6ZvmRrPFiktUfQSN9cjL8pLFre23ICURLvBBjogy7+Ixy46zLun2/X4IK
	 S1oTPm0yVz37laRX2sGRlCk6f2wi7mH2+JgjLAdfN6kdZTGmlmobV0tPATfKglFSJhBaD
	 15r0D3eVzpwU/MqRAL5ptr4A+Lb5SxPPdn3bDtBssmqd0dYE7sjLAPZ6B/3BlwmD9als8
	 vCYVheI7ROrmuJgthVniRyMO+fL29Uq2tmlG8FoHFfZga/POvmo/qtBOJCTVn8QyPw5IG
	 5jQGvha+V7nzASvG81jsB3uT5OIzBy6FghYz/fPOrghWE+cYBwI779p9q+aGt0QI4/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CFLVp28B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.4
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013004.outbound.protection.outlook.com [40.93.201.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF8C606A33C;
	Tue, 22 Dec 2026 17:07:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BF8C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CFLVp28B
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aQHnKmfWvCd0I9/pmNdm8Wm2jDxbWteKWVG45eymZiAvb8kGCOt+uM07XAljOyjLV/f39rqOHDvjqMAj4Wzb+5guJqnLdzoVMtacXBy/NCAMYPHzKWQrP05Oi2SKuE26358kzlVpVMpw5h38/DqwLh4Vn423VlRz5WMwtxiJXZIpxvEuQkyzpxIC8WT9FuH7AkKq032mAg2MfW1Ja344RbxLi1rmQjnI/vgS9gZHZW5JsXwwAcdp4UfB6FJpeGhwTiYYd2xFg4WWcQ4hRpILldpprJjUBnxCCK4GnZWhyU5wLGkOIjziu119OYaoouX1CF1FuUWyhITN5NNvRN5k5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sGljaF9nb7v4qXFUpDpmO/uMmMutYnQbdIJqfkCG/s8=;
 b=ZUeOdKmuoGe8kSdFJ+uzuY+tsCHAD0qaHaoKpIq07yk+nxtnLobgeIhKZnnV4gJa1bvam70bGPwQE4pdm/wACYRlxKtRVLvTmlAY7RGGdBh4vAJPOEHbpPiUofUkVtZVvuR+WmyHrcPjDcAjeADb5pcrYxpOtJ5yfSjl2yBU75cxRLis7ADsHpK4lVAjK3w7rWaPSl/iKKM0DfZQDkNB6o8XuD13+TpsYWge6EF7UfWs9x2o93nxVPF30Kg1QI3VyetHLC9xRTA9DzR5tjxhxPBT4Zx8u81yUDJfDhQpH7RUYug1b6fxauu3IHAw9xo7AGhWVZ1AYN15NnNafCaCMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sGljaF9nb7v4qXFUpDpmO/uMmMutYnQbdIJqfkCG/s8=;
 b=CFLVp28B14oFgVXLi7iiOSadytVgJqrl8mE4GSQG5LCa1y+ZpiNBUadCp6DOB3tQLeMWIkDgiGslnh7glGHfKgBONVneAqvzjthbT3Neeb/u14fSfQciOhYE6eZ7UJ0PuYeEcbK2gT2LBMv5/WJw7lRRmeqtg5xxOJQ1d18fT4I=
Received: from LV3P221CA0008.NAMP221.PROD.OUTLOOK.COM (2603:10b6:408:2c6::19)
 by DS7PR12MB6096.namprd12.prod.outlook.com (2603:10b6:8:9b::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.10; Tue, 22 Dec 2026 17:07:16 +0000
Received: from BN5PEPF00046987.namprd02.prod.outlook.com
 (2603:10b6:408:2c6:cafe::22) by LV3P221CA0008.outlook.office365.com
 (2603:10b6:408:2c6::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 17:07:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN5PEPF00046987.mail.protection.outlook.com (10.167.245.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 17:07:14 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 11:07:13 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
Date: Tue, 22 Dec 2026 11:06:45 -0600
Subject: [PATCH 1/3] PCI: Move PCI_CLASS_SERIAL_USB_USB4 to pci_ids.h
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
Message-ID: <20261222-amd-usb4-rp-no-msi-v1-1-2edac94e0a1d@amd.com>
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
	<superm1@kernel.org>
X-Mailer: b4 0.15.1
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN5PEPF00046987:EE_|DS7PR12MB6096:EE_
X-MS-Office365-Filtering-Correlation-Id: 875f8fc5-b451-44de-725f-08df604e06ae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|1800799024|7416014|376014|23010399003|56012099006|11063799006|22082099003|18002099003|261102123227099003|261021121427099003|261021123027099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	FF/21ogpPHuyNSjOrO58S1HpgWJWAQDJSoXdWL4DzZZj4MAgFZdXQRNnbvmCZoRqkvKiTCCZTRBa+bA0rTxkBYiYKG/zCmenfa68pBhz0BK6LkzphYeZYFzACmp19rnS64s1jvXf88wrlAkmCDE+NL8B9jAheFuhocxyanIznxOAAqrrCbI+vNSuFXJhIUq/o9eFGMf9vdkIbOJ0jptXGI4LmjM8m8ALYoeA+zr9pC9nDYAqgQu64zuPAw9On2Rcrt/a+k26YWzqMlBIIpqgsS4Ld7fGZ7olEOe25aKr+bSUurRq2JlCWeK+5c7SaG5m2XKB/b0eQO6fXjTNaaxVk8W4S9xtFOzunivNsFszZLEtygoToBGqCT7iaBUPpiEyeFLWnacl0nmzUQ/nvhtD5TvC/MYV0/cvos8UAONYzGV4C3IWpUqdpaaMhBuwHvhuCFKELRCitONESRcyfZ6IrIbweBmMqAyQZkYCsRMaziRt2qcMXCyb7vZb7RWB6upBPWD4KKTCBbkLItxtUF+yad9i1wLQmC2T7ZqlXmaxshKmYRoEWA5PfPU9uXbB5yFPZd3E+V/1ivO8hRFP2ELDOyVYlI29/gdKH4jex4ivauNKayBuCctI0sCUEh4bEdKbNw2eyBODRroNNXeB2p3g5xCgEU3iyYlXgV4uAb3uJhB8VELrsx1V2fHKHbspP3x/ffvLGEkmCzfrpKzx/C6eLQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(1800799024)(7416014)(376014)(23010399003)(56012099006)(11063799006)(22082099003)(18002099003)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	NAjRqTDINVChnOlLouEZ9LQtap5/aWCSWcWKqEItPAnrQ5Bli1MMZ7raMU6JRq9RS3Tf/+j4mkNsk+ubdgkrd6fLr5mMpuvcXC4ph6+x5gkRO0BiKIEEv5YfWN9wqYXtPCxQy+x4QB2zjjaPliNvYslSyMsCGk3OJxaGIamqcLwFIhlfeG3t0ryCbR1ozeA16R6+rWXEKfSZakQALb6KF8JcdVmrzCojpWjuBhENymPLRp4SeHjSBaLHTd/nyPLe6YPJsGFf7V14tClof1mT8bOjgyZCdHhb6xX+XmGVYptoyf7yxa4mauwsN5duF2uWBSXeBHbhG/eBkkB8TxLKdzCXgVkXz0oMWYnr3kYfCSBm0fjysqsh6WV3LERNByJKGpW0amG6VCh/89poiBqR4lrQuB/z6SZa/LJYiXoKDk08sDLnAFMdUqXr3/VIG87t
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 17:07:14.5253
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 875f8fc5-b451-44de-725f-08df604e06ae
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN5PEPF00046987.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6096

From: "Mario Limonciello (AMD)" <superm1@kernel.org>

Move PCI_CLASS_SERIAL_USB_USB4 from drivers/thunderbolt/nhi.h to
pci_ids.h with the other PCI_CLASS_SERIAL_USB_* definitions so PCI quirks
can use it.

No functional change.

Signed-off-by: Mario Limonciello (AMD) <superm1@kernel.org>
---
 drivers/thunderbolt/nhi.h | 2 --
 include/linux/pci_ids.h   | 1 +
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/thunderbolt/nhi.h b/drivers/thunderbolt/nhi.h
index 88af9ab9fde7a..7c290c603a685 100644
--- a/drivers/thunderbolt/nhi.h
+++ b/drivers/thunderbolt/nhi.h
@@ -118,8 +118,6 @@ struct tb_nhi_ops {
 #define PCI_DEVICE_ID_INTEL_PTL_P_NHI0			0xe433
 #define PCI_DEVICE_ID_INTEL_PTL_P_NHI1			0xe434
 
-#define PCI_CLASS_SERIAL_USB_USB4			0x0c0340
-
 /* Host interface quirks */
 #define QUIRK_AUTO_CLEAR_INT	BIT(0)
 #define QUIRK_E2E		BIT(1)
diff --git a/include/linux/pci_ids.h b/include/linux/pci_ids.h
index 0d02251843e3c..b48817297b73c 100644
--- a/include/linux/pci_ids.h
+++ b/include/linux/pci_ids.h
@@ -121,6 +121,7 @@
 #define PCI_CLASS_SERIAL_USB_OHCI	0x0c0310
 #define PCI_CLASS_SERIAL_USB_EHCI	0x0c0320
 #define PCI_CLASS_SERIAL_USB_XHCI	0x0c0330
+#define PCI_CLASS_SERIAL_USB_USB4	0x0c0340
 #define PCI_CLASS_SERIAL_USB_CDNS	0x0c0380
 #define PCI_CLASS_SERIAL_USB_DEVICE	0x0c03fe
 #define PCI_CLASS_SERIAL_FIBER		0x0c04

-- 
2.43.0

