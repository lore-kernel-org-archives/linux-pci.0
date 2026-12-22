Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797959247;
	b=pE8P7sL+CnRh+/6xvFAf0bGWePyLD4RE0ICgoEdcNUukRCt5yyvrDhGLZr8peqtVyIKR
	 i6WQrIACcGokc8c25aRyyl4hOf3fxdBdi+EXS44+E9MUoNW52SHqQawXulK/vpJp05UEg
	 qaa1kCZDxQNEpLWFMA5EWiJIZVL7dkZqMK5cY2g4NIkG2YjNPPa4BXsCtEZ/hFtIzRG/j
	 c6uFBhFRoKKhrQYB2CmIxF/Z9avPwmNOyRzwoJYQOG+xW5dRKI2g7S+/7DhNsmEN6qosR
	 WII7+om5OsfTBNuolUnt+tq0iwI7jZkQ+HZBGgAC4zgSxN9Wc9ItRB6vcniQOsqe+nA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959247;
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
	bh=lv7l7fCChsmoHoV7lQKWn8ZTZoWzbsJwfYdUEyaII4I=;
	b=K+lbfyl2G6lSLm4ir60LvLlWVcaci12zNiI8GFpkRR6JWPqn8HxWVXvsMB0pTwKag3Cs
	 9f0HXbbTk2Hwfvb/M4yLTDjsuDEKO/gz66rxuuesaHJkwCsW5bW4QukCMxVLbAVSSZykw
	 3ebQZ2NJa63FvZlll4QNUQTOXNydOuEXtS2PlSwv/pxCXJNLXwgCPbCRRM0R9C1VqabvG
	 +Vn8zmxjSs6g5u296a+EI9z/Mjyh2ImYS3O9FB+OsHmvKDw9M41BwGigITwFum/6P325s
	 R2Nv7ajn44gM89FV/zQ1LjZ7mMkE2p3l71tMWHftLwGQ4yevIQAuF0uoh8RcCBoVlhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SH+zxf3p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.34
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010034.outbound.protection.outlook.com [52.101.85.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9278606A6A6;
	Tue, 22 Dec 2026 17:07:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9278606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SH+zxf3p
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n3dTdAAOnPcQp58IOlnb2YSihgkZO2mz/g2ih1hcBLRIlyH1yiWUOWtuKMY5bvJG0lLYXCJW6LpwD12kFtfTj9vgAW4gKl4dr7FOaHmuN0VyN6OKenhlEsO9m9ODoq9h+iPzfHKgKaP6ikuw8zMOBFTxVMvjhAAgMyg17hjWboWGoIG7DsdCc4hSUT+NI98HOGLVgQn8RUqR6kVYMTOIKzWClri8Uhs3uu8wry+yljj9v3w4Z4oSUFd3vHfRuX/irNlOXTxqSnacUEdPCzjT2LYeqTsWDyM02TFB2WzHmuc97optMxOcRS/D4haNMOhMmKPNMjxnKHQbLcRyom5z3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lv7l7fCChsmoHoV7lQKWn8ZTZoWzbsJwfYdUEyaII4I=;
 b=rjq/1OaDO1vKmR9bFLQR7Zax4meCzjJMMSx8QCm194S9jkUVHM/96sONUlmEfYk48iXoG/bkX7hF3j0wrgz6EhQFAUlYdDvpvner9Cj1gPPCW3Ss2aFyPWAD/SHtpeCqw1Mkvu65F5X93OIqmgMX4FGUXvbtSxvyzLQK+rqqJGUWi5pQwVZ+ZMhdxUTg7OX/0JuNmWAO0vm80HkOHhU+mC6GU92PPpBVutgbniB3yYT8Z9iJWMNsXLlX6F+YDRZM60o3mn4m6817322Ena6EKg88wYTxV7iaSkx6H1yYH6ynvWNUR8qVIF8hVguaVrCIU7zeVcLcrJK+GbD/q5DXMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lv7l7fCChsmoHoV7lQKWn8ZTZoWzbsJwfYdUEyaII4I=;
 b=SH+zxf3pCCEbGuX3G5pkHrqo3Xy6VZ1FrK0OFWLek/89S37/+WBgPEdQz8j0yKRM5dYOjruFlYwJNc3eVf1RXHxWokQe1z59zDbqU6uckGL/2NEO2acfk4IBN9PIF874uFoMF9vALpcuUA9VyOrZdYXK9YJoebBLq9GzGybpd2I=
Received: from LV3P221CA0012.NAMP221.PROD.OUTLOOK.COM (2603:10b6:408:2c6::13)
 by IA0PR12MB7530.namprd12.prod.outlook.com (2603:10b6:208:440::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 17:07:16 +0000
Received: from BN5PEPF00046987.namprd02.prod.outlook.com
 (2603:10b6:408:2c6:cafe::90) by LV3P221CA0012.outlook.office365.com
 (2603:10b6:408:2c6::13) with Microsoft SMTP Server (version=TLS1_3,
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
 2026 11:07:14 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
Date: Tue, 22 Dec 2026 11:06:46 -0600
Subject: [PATCH 2/3] PCI/portdrv: Allow quirks to disable native PME per
 device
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
Message-ID: <20261222-amd-usb4-rp-no-msi-v1-2-2edac94e0a1d@amd.com>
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
X-MS-TrafficTypeDiagnostic: BN5PEPF00046987:EE_|IA0PR12MB7530:EE_
X-MS-Office365-Filtering-Correlation-Id: 0879cd7a-4216-44e8-7355-08df604e07a1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|7416014|376014|56012099006|5023799004|11063799006|22082099003|18002099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261022105027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	QMQBBA2GbE3z0y85EOiM4PYz4Ap8lsQEja6e+YZolSNxkSC8a1EIGEXpFQW73sk8GAwryzBRGOWdU4LLm8NTV2XLD6EgqYurN+vBlDq6b0cKmJ71+puToGZafnSKOdUfPYif9io9ewMLc1INJyUe2aXJxDqcRb7bDVFLZmidYX4+Yehg0Sw0FI+LZVP9qPBOc6iFAXoKjfrCh+vyLt7/vbi+wJFO6efFeYs2rPoSH2pHIoL41E5TvxCvmWuQ7t4sJOYkiYNEEl2S90fmw2sw6WR/XHxf6nrY4wA5R3rWtfBVu7Ti+oeqrWDzYuADSGAoUQzQmfBdxu3CUT2aS5R2BCTmT/jG2tdRR9+ovz4brlhCygXdt5/r4pC0zod2IAI2ZMLBXkJQSs1nI9ltHMxLQgthHGODQ2Vv6Xd3vb5ZuRt+/6jFtDK6MYArLwwjZdvTZyid7YRH59OVC9gd2LLvx9So+JTI29WCghTn8vmyI2rDCykXSHKxLtouD+8wJzK5qv7mq4gMa/u/TD0uARg/qhXK/PXB3DBWBODutFbqmvvOORjBj1q6XAvxeJmdgJdDnKQvAIhQ1j9JPv8cUHLhh1CifwIUmOY58UkLhFsEqh8DOV+RKdpck0k6UVHXPoP5/BM6Dk1aom5Yvcl/5dq4/WjnWRS0GoqGute91QCAIXqKgtUZXgOl7Rx8Ezz9XzmGvnsBVaN4pfOHgQoGS3j3QQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(7416014)(376014)(56012099006)(5023799004)(11063799006)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261022105027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	cucwYlyue1BOw14qAv2PSLGvU1/2pgPzdu9mw2shg0/UM6iU+HX5o/uPs2xSxwKRvYyGKGF9uRTaQojIMMFma88qQ0Q9mlWKoFCx3JC0/Jf9jR/8sMXDYxypNmOwyIZR8E1XLO6dFeJ7yeCTRBC2h6c1g/K3wXn2jUdQKVTDjYBFmI69aQvObLYH/vR2OQ44tFq95XFStlpGSAD28U9uYBxkz9RcqjpNZcj1+d2/eewS989hPwXpmVCoFPr+GqM3jC7sLWSNcovsxeQRtPy+qZ7FQRnmhYvMLGlie4lvuc2ma36gi9ZK2/fW1lGgYo++gJuneILLkHeArVPORIB2uys1iUxQD2p1zhtfIeV3OiDI3xA1s9D0BVtWRAjZH9TesHAUUkebNmqDpE2ab5DXORNI/iWJYJ4SR3ZR4+elmLDOY3uOYlPhJ7L7CG+9GZs0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 17:07:16.1160
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0879cd7a-4216-44e8-7355-08df604e07a1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN5PEPF00046987.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7530

From: "Mario Limonciello (AMD)" <superm1@kernel.org>

Add pci_dev.no_native_pme so a quirk can keep portdrv from binding the PME
service to a Root Port or RCEC even though the platform granted native PME
control.

Unlike pci=nomsi, this leaves MSI enabled for the port's other services,
e.g., pciehp.

Still call pcie_pme_interrupt_enable(dev, false) for these ports so a PME
interrupt enabled by firmware is cleared, since nothing will service it.

Signed-off-by: Mario Limonciello (AMD) <superm1@kernel.org>
---
 drivers/pci/pcie/portdrv.c | 5 +++--
 include/linux/pci.h        | 1 +
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/pcie/portdrv.c b/drivers/pci/pcie/portdrv.c
index 32fc623dd4108..b92ff55c9b830 100644
--- a/drivers/pci/pcie/portdrv.c
+++ b/drivers/pci/pcie/portdrv.c
@@ -248,14 +248,15 @@ static int get_port_device_capability(struct pci_dev *dev)
 	if ((pci_pcie_type(dev) == PCI_EXP_TYPE_ROOT_PORT ||
 	     pci_pcie_type(dev) == PCI_EXP_TYPE_RC_EC) &&
 	    host->native_pme) {
-		services |= PCIE_PORT_SERVICE_PME;
-
 		/*
 		 * Disable PME interrupt on this port in case it's been enabled
 		 * by the BIOS (the PME service driver will enable it when
 		 * necessary).
 		 */
 		pcie_pme_interrupt_enable(dev, false);
+
+		if (!dev->no_native_pme)
+			services |= PCIE_PORT_SERVICE_PME;
 	}
 
 	/*
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 4c1b1e557a607..393fd1331ca52 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -434,6 +434,7 @@ struct pci_dev {
 	unsigned int	clear_retrain_link:1;	/* Need to clear Retrain Link
 						   bit manually */
 	unsigned int	no_bw_notif:1;	/* BW notifications may cause issues */
+	unsigned int	no_native_pme:1; /* Do not use native PCIe PME */
 	unsigned int	d3hot_delay;	/* D3hot->D0 transition time in ms */
 	unsigned int	d3cold_delay;	/* D3cold->D0 transition time in ms */
 

-- 
2.43.0

