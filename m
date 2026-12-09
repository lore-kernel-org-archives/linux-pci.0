Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796846976;
	b=UcWHtx6NFchzDjuFK3DORbXVVU08o7yy66XqypCdL3PUgHZgeKlz7fEywI4G+SiPbnMd
	 WsjbVgFI2f/T0k1QS16pU7Dm0diJ26K3jZOyp1rKxhV5kKwoEPvBky3Cx0nWYGJY0SoIC
	 UE1izBZiEmXfyeZ2IYPSSLC+gmiKYGeKtRpdKPUhhNRGHwVkrthabMzbB6LjrbrPlaBvw
	 yL3WqJ68abfRmsxhUGF5n403mbJJLwYYlovyCZdRBK4xpElV02+mGbkJFd5dkUKrMZBYf
	 oNkVOGE/Ug/Tkhh7BpMuQ+8gaZDIde0AkkxnD8kKj8OxUd/vq6IIsBlnw/ObT6Mq+Dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846976;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Originating-IP:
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
	bh=0AsdC1SxhZKUWy71mHMXGJEPgkoBcCK/dIMvnZfUiM8=;
	b=WhA16PibydauNvC4tJPIOSHQB8DAsZ3T2wE0gTb7FKgunFnepBUhsUaEMVc5urGANc7z
	 Lea7H595fi4RGImXqNY6ThjfEV1bbFriwrGQf/u85feeTaupFxp1VISnh3t6DnMc7/Vcx
	 +ORh1buS53ve/PTRTu1K3haL1k/39WgTyW/N50m0RDR8vfG7oWGHKPWgFWIPHnaAQtCv5
	 HqrAi0eMi9Zu1S0P5zKOX9d7rL+Fo7l8TX5qDCbsRjCF9vUOber90m+5Hj9kDVrmMFMHC
	 mx7qolMbg+cnbr6ioI2nc34OVDVCC/pkeD/gzLmN+XDyVYtQdpcxX6k/Y82aVtMqDrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lrXBpSP9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.0
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010000.outbound.protection.outlook.com [52.101.201.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60287606A31A;
	Wed,  9 Dec 2026 20:09:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60287606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lrXBpSP9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m2DDJOXs7aKzTx0cA+/NsRPq2sbJYfUNKE8q7v0CObflKl4qRem0F31QkVNIltHmfXDi5S02gJ7XoXx1MY8bDivhZQpaH5J9YX5LiHv2HwOlWii9lXQqT+5tegptJTXvqdKd4txBurY318EK+KZX8m5xcDicsP9EA1lWuuXLHTy9cJSkxbuxJimOD+yKTJiXIjqWGnJV32FRAx8laO7/2lb767WJGvJs2YRH6SYoXuj8WOpGZ+gZh1/Jr9cgQDxLas1NU8f5hT1p8ydckLJpNQXdoSfSMuJasF3l0uenWek6sUv8Ws7OcWwOgGivZJIMxjF88J4t2sP1Zun2cML21g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0AsdC1SxhZKUWy71mHMXGJEPgkoBcCK/dIMvnZfUiM8=;
 b=rrf86fXcZBK6ualZurSLMTHqtsG8y+Zv17uOuCig+qtayLCMZOXTXfph98arvySSRlI2Xw1b3qnUOH2/3O/j+2CIeDbO6SaU/8msMkFfmpgTuP3fFzBeVKkaYfiMqkLJxHslf+SAZaZzGqqorBdHMPM2QmMfBnS3RE5BQ7yN9eDxb+kViKYOTbzcxE9dTtIrfvqnHDXYvtfY8pq7ticQEeGWfV8DzNK1qZ+Q1+GYVJf9fQFFw3k/y3M7TjHrV44sh8kVAYeCQkWV4CX6sDnyEp5wUFxYHNcU8pgGbWcSSWQmho4ICI0uv1nJSRg66Re7cpQ/jbQO5Ui6DslhN791Ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0AsdC1SxhZKUWy71mHMXGJEPgkoBcCK/dIMvnZfUiM8=;
 b=lrXBpSP9ukh2JCyxU2BZPiSfOvkHjeQTucnJmu+v7pRNfqTqDub2G4brc3ATDjVF35xHkLm4bUbeYvW1+Zsnq8SqXhnR08GswoH8QjuS1iyiXfyuSuaqbQajWiNlViYVXsNWQyX6PRrQ2Hi+oTIRhpoYKDglmH5iGyZK8GDeHOw=
Received: from MN2PR08CA0010.namprd08.prod.outlook.com (2603:10b6:208:239::15)
 by LV2PR12MB332773.namprd12.prod.outlook.com (2603:10b6:408:3b4::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 20:09:32 +0000
Received: from BN1PEPF00018546.namprd05.prod.outlook.com
 (2603:10b6:208:239:cafe::10) by MN2PR08CA0010.outlook.office365.com
 (2603:10b6:208:239::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 20:09:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN1PEPF00018546.mail.protection.outlook.com (10.167.248.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 20:09:31 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 14:09:30 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
Date: Wed, 9 Dec 2026 14:09:19 -0600
Subject: [PATCH] PCI/PM: Put devices without a driver or PM ops into D3 on
 suspend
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
Message-ID: <20261209-pci-suspend-unbound-d3-v1-1-8a868d59765f@amd.com>
X-B4-Tracking: v=1; b=H4sIAG61GWsC/yWMSw6DMAwFr4K8xhIEiUKvUrHIxxSzCFHcICTE3
 euWzXuaxcwJQplJ4FmdkGln4S0qtHUFfrHxTchBGUxj+tY0IybPKEUSxYAluq3ohw4f1Nlhtrr
 Ggcop08zHP/yabpbiVvKfXw2u6wtm9xIMegAAAA==
X-Change-ID: 20261209-pci-suspend-unbound-d3-7e3a8fae3a2b
To: Bjorn Helgaas <bhelgaas@google.com>
CC: <linux-pci@vger.kernel.org>, <platform-driver-x86@vger.kernel.org>,
	"Yogesh Gaur" <yogesh.gaur@intel.com>, Hans de Goede <hansg@kernel.org>,
	=?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Xi Pardee
	<xi.pardee@linux.intel.com>, "David E. Box" <david.e.box@linux.intel.com>,
	Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>, Thomas Koch
	<linrunner@gmx.net>, Mario Limonciello <mario.limonciello@amd.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF00018546:EE_|LV2PR12MB332773:EE_
X-MS-Office365-Filtering-Correlation-Id: 12028eb5-3b6b-4e83-1582-08df5630567c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|82310400026|1800799024|36860700016|11063799006|5023799004|261021123027099003|261009223027099003|261021121427099003|3023799007|13003099007|18002099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	zxOZu2CuEdkWmZ9hEYk7vNw7JPNp/bKqPZcixbn4N2ue8nTAqleE0IpWOpfHRlfV8Tki3CnCvVn7TWmCOBOPoUzZWsMt34jKJc9WCI+NKIKKlN2gl5K7ljQN5WffZ8NEsHoNKpepv6BPLgAeanBF9/LMw0If2+D+8koba+Ad+C0ciHk2oyrAHrUUZjNhI++Rt7OsyVak6SYGkI24gWHW+jKJZ8A0eWn256hi5ofzjB2mWrn/5ruT4c/z38S+bQB8S3R2j+TajrtZ35R5AxHNNA9J5OdnP974HDKK7vDwr++Q+QhCFdQDEn+B9iUoDaBdt1H5JlCGtOboL/wmbwwL+53H+deW4OxtPS9ldpIdCbAtyRkXF0lTxLL0isJBjnTnr/Mgqibhz0l+lFcaY/2vfduWGuEOIQD6mubL18DMtxpaBzuSvNYy+y1J60sBuEBYO/utvQbAiIniW4q7ilrzq5/fuPKo9EFJFip3ZkMxXTbITiPG/u3RJ08SPqW+RBRXTWNDcuQPA0h2Hvod3ZGQY97fOaw5tGfYTRKgDlYYulGZMknPJ8ZCwamDnj13Ch81rwyab5WZbS3bBwanHcrwhbjNJaF2M11bjCcKa7Qk09jYqyFyx9ViUr4fNvD5Qw0qhEEIirjoNOjffDc0wYjiog==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(82310400026)(1800799024)(36860700016)(11063799006)(5023799004)(261021123027099003)(261009223027099003)(261021121427099003)(3023799007)(13003099007)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	NmQV3TPln1FcsOSfRdpyekd+yaQJXmRRNXPdae6VE9+jfr+t/2VWAO7q5e9hd5J7ExlrFaOWmw9z8wZM0z9N0Fnhlhhdk128IOH9rE5SD3dZhrr3Qpr9rZ8zSrA1/0tYu2stH3PxfzbgdijV6oeR2HYYg6JwcrOFTfp2Wae5u8wYh+p9GyUqQ4nKfIh8H7dEPTBjB1QGwHSTWSKDslAulqiEFR51CHGCBADgHaSVQkLCOhvir4lfccYOYLhvo8XQTOk+yAfePjZgquJ+6Q0Ht1bZNZux/sioTFbP/idDGxsyW8NEc2mULRbP1dpU+P+a3gbmUOG/jZHlv+UmGExWeuO2Hd6FGjetdWFDj7jdvX09xmLi20byJ8jlVD4xnDywgOGpWQG3Kql/FC3kdz42WvZWDjHf+bGFHxOw5beMTvdiYbz+1Gcu9oI2W/5IIUjC
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 20:09:31.8851
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 12028eb5-3b6b-4e83-1582-08df5630567c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN1PEPF00018546.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB332773

pci_pm_suspend_noirq() special-cases a device without dev_pm_ops: it
saves config space and marks a D0 device PCI_UNKNOWN, but never calls
pci_prepare_to_sleep().  A driver-less device in D0 therefore stays in
D0 for the whole sleep cycle.

That defeats s2idle on Intel SoCs where the driver-less GNA, IPU and NPU
devices must be in D3hot to reach PC10 and S0ix.  The PMC drivers put
them there at init and on resume, but a runtime resume, for example
writing "on" to power/control, returns one to D0 and nothing lowers it
before the next suspend.

Drop the special case so such a device takes the same
pci_pm_suspend_noirq_common() path as one with PM ops.  The target state
still comes from pci_target_state(), so platform and wakeup constraints
are honored, and skip_bus_pm keeps a bridge with a D0 child in D0.

Link: https://lore.kernel.org/r/20261209053109.981058-1-yogesh.gaur@intel.com
Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
---
The Intel PMC drivers (MTL, ARL, LNL, NVL, WCL) put driver-less devices
(GNA, IPU, NPU/VPU) into D3hot at init and on resume.  A runtime resume,
for example TLP writing "on" to power/control on AC power, brings such a
device back to D0, and the PCI core then leaves it in D0 across the next
suspend because pci_pm_suspend_noirq() skips pci_prepare_to_sleep() for a
device without dev_pm_ops.  The next s2idle cycle misses PC10 and S0ix.

Yogesh posted per-platform PMC workarounds that repeat the D3 fixup from
each driver's suspend callback:

  https://lore.kernel.org/platform-driver-x86/20261209053109.981058-1-yogesh.gaur@intel.com/

This is not specific to Intel or to the PMC drivers, so fix it once in
the PCI core by letting a device without PM ops take the same suspend
path as a bound one.
---
 drivers/pci/pci-driver.c | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/drivers/pci/pci-driver.c b/drivers/pci/pci-driver.c
index 7efe808cdf0cc..aa6e56534d12c 100644
--- a/drivers/pci/pci-driver.c
+++ b/drivers/pci/pci-driver.c
@@ -961,12 +961,7 @@ static int pci_pm_suspend_noirq(struct device *dev)
 	if (pci_has_legacy_pm_support(pci_dev))
 		return pci_legacy_suspend_late(dev);
 
-	if (!pm) {
-		pci_save_state(pci_dev);
-		goto set_unknown;
-	}
-
-	if (pm->suspend_noirq) {
+	if (pm && pm->suspend_noirq) {
 		pci_power_t prev = pci_dev->current_state;
 		int error;
 
@@ -989,7 +984,6 @@ static int pci_pm_suspend_noirq(struct device *dev)
 	if (skip_bus_pm)
 		goto Fixup;
 
-set_unknown:
 	pci_pm_set_unknown_state(pci_dev);
 
 	/*

---
base-commit: 15ae8c04390e44385bae9bd859226b01342dd7ad
change-id: 20261209-pci-suspend-unbound-d3-7e3a8fae3a2b

Best regards,
--  
Mario Limonciello <mario.limonciello@amd.com>

