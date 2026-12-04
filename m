Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796408186;
	b=FE2Cd8Sl/qBa3yRMD709t4c4wwF4zjkPmAJItl3Gk04PCoQxTQ3PGebOPHB9uZiTEFXa
	 beukhD90R9fUvLc4QmYH6oPiqrHZQVhWpYok8kUpCM6Qh8JFfSKNreShJf8ypkzNtS0j7
	 CFJE9p3I6+agicADgRfwaGrXZjrNBw7JEP+JVLXpE0eOdf03vg7wPpRO8EdJHvOxcz/vk
	 N12jAg/eZbewMVPGbEj+Z4VxxvFHW2JlfQ3Kgi5zEl5Z5/Y5LNYctEq3Rn6sFe8wQRuxk
	 Jp4eJ70j7b5RxlVB0GRMrWEiGKRBgy+qABnBz8d94sM8/IUdd5kAaiSbWEgRD0whAEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408186;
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
	bh=9yo/jvALExrSYcfWqKk97tPZjropRMrP3kbS2cC3+oU=;
	b=D+gIHV6kUvrj+BHAORtECW/S91JPo8JczZauPMrT5Co+U9SabpuZPKwafLgdfOZquAC9
	 Sdklb0b+GOxe6wsZQAqlTRDpthGjA1ROi4gFBjmWDmUqZS+gu/Z1NUydZeYb98lH3+uUN
	 wSSw+mKr4e5DU6FBZo0nWR2kn2n0gQHvWhmLEbmtCrN8oP+cm5LDGU4ZlF3ynTwhtwaCO
	 nHK9FDnnYWlCuGXX9/7jL6swJdE3kPfI/lLM33Em3iUqV9hT8b0pLSK+hd/Kqy5Fh3kb/
	 avRSRhm+bFHrOMMTxLmVNwfaTLKaeaos+LzW++KBhIRbyovPl+N8UvVhubtAl1y/Ayw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IVlCaWjl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.25
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012025.outbound.protection.outlook.com [40.93.195.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A41606A6AC;
	Fri,  4 Dec 2026 18:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90A41606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IVlCaWjl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uDOhByTEa7LgyBOwRPwxc2bewj93XCAeg3Rg7jWRw5HApPtYTD7f8U6eOlkpPEL2AdPyTGZIxfhMlrxkaSAeZ5dHcEnnHLWdcdiW7rsbGIXNAMGI17T/Tk+F2/eonWRPABH+icfj9Thvyi2ZK7Zmf91bHYxysIZ5vRglEaUXin8lhv7DTZmS6Ik0sxtBqzCWpRNWo6ubehQ9pOZ5uHnLkYF+RKopEZ9NultRNI8CosKpAYOK96eBvo7KiAL1JJo13P5Whu7X+PlNq8Q23KC6Nx2KwjN+LcZVpfrnCy801mZf8GY7X+WMiB2XBdY1Cl3iUX3yl1e2MBBqjWXrLNK62A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9yo/jvALExrSYcfWqKk97tPZjropRMrP3kbS2cC3+oU=;
 b=RQt/40cyAbrHRaPjOXwEMZb/GXlNaKGFfl2bkAcCKauWqcH/9igSHdKulcZ2Z2D91+QC9jiB5OT7O/9k/ZwrysWmb/Nv+1rBNns/gm86y2gsXFuKghuYkqRByeYFQDSKECwsmu8/Wmz13lpPCAL0RmvLhHTROgh3Np38fqLiREMiYVfR/L/deJFomjpMjFDo9nDqJE6dKCk7T+FsiaqPmdsn2vnu4AiS117yHnw2WEsJuo9chNX1O/HP2xbssrAHPzf/P+3WRPhOGoPCOQiyK+G760h4Bb3WKYpYdyKZxTHEt5FXeBGVTkx61ap5mitpjWTtRYz/5Ca1iby+tFr3jA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9yo/jvALExrSYcfWqKk97tPZjropRMrP3kbS2cC3+oU=;
 b=IVlCaWjlXymtuZjKBoJmwJ7p8WURTcY3vpOxJBSWFMBaPepY0ju5h2gfSn+bYvcRyK9knLinODjZo3FbnArQbXrEd2OTa8cubuxOiT5DY0cobQoUIX+u9WjSPUxY34Acu3vXIGlFzqK/9o4NHrHc+RTSfBmoXiT+prw3cprbYzc=
Received: from CH2PR16CA0002.namprd16.prod.outlook.com (2603:10b6:610:50::12)
 by BY5PR12MB4275.namprd12.prod.outlook.com (2603:10b6:a03:20a::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 18:16:21 +0000
Received: from BL2PEPF000352CD.namprd02.prod.outlook.com
 (2603:10b6:610:50:cafe::36) by CH2PR16CA0002.outlook.office365.com
 (2603:10b6:610:50::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 18:16:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BL2PEPF000352CD.mail.protection.outlook.com (10.167.249.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 18:16:21 +0000
Received: from quartz-7b1chost (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 12:16:09 -0600
From: Yazen Ghannam <yazen.ghannam@amd.com>
To: <bhelgaas@google.com>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-acpi@vger.kernel.org>,
	<linux-edac@vger.kernel.org>
CC: Yazen Ghannam <yazen.ghannam@amd.com>
Subject: [PATCH v3 6/6] PCI/FLIT: Manage Flit Logging on Endpoint Upstream Ports
Date: Fri, 4 Dec 2026 12:15:54 -0600
Message-ID: <20261204181556.1418843-7-yazen.ghannam@amd.com>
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
X-MS-TrafficTypeDiagnostic: BL2PEPF000352CD:EE_|BY5PR12MB4275:EE_
X-MS-Office365-Filtering-Correlation-Id: 113866b8-0536-4cd4-ac19-08df5232b31e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|11063799006|5023799004|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261021121427099003|261021123027099003|261102123227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	LbBQ4OxcmPxmja1Jr3Y5sj2q6qetXDlnUjva0omZqrFzo0OEvE2pqVIMfRmFZfpsJdYd2eI7M9U4r7ouXDrFPlUbs/qQJoJqsoCqx8vcsBZsZL9kGSCqRSme6NiTaJr9DRdAJe6qZCp05x5yI4r5PWadXotMJrzsTMQY4EiA2GzABSWKVYWnB0RxyYiEaVojg1WFfvTwKD0L9o9ay4yQ8AtXWvRVPJrVOW30P0d1Bt4chFAkYyaQI1PrzO+XkWVE8x/ly1cFARPaykGzf2aTf7gKIQGzyb7B7ZozME75JzFK+Jg6+6IGkyycU0DaHP8kDu/gpb2IIvHIUaNE0//BG4f1c3WDAd/dOm78KNplMCDE90Cu5r8iMaUvV/LZ6FAOE2lMp9I+Ky8GxqjyshCZXqFYt4Nm7CetPd1x0s/DDluX5WnPWaKUrDEPRyyNUtQ+2PmLaSHqrEf+aKpmg/PDHeaOB13kDb8VoboKlj6PBY7RqQM83AyrXTRBn3wY8Aq6F2AXk1UF8wnHVQDqr3/7dFEX1UEEZ/XpxvrtCRolX1iJspd5Gw10wRo4WrxzuqVBkjJ/VvRPO8qomfmNjDVVCcxe6Biu/8T8oBqZGlSBGimy6dOsMknPp8cuVcBdfhJ5cv6hu3m5S+cTNR8Ea5rs2S3OfZfcHX7NACDxMv0r0kI1U/rGSN+NGVV82gVvkWzA
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(5023799004)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	qgmVIf8tZjF6JlL6pHpXbi+mpzL4MVf5evnWVDCfYBgnFEstmlmxed8RSYOL8gZxJb1XRO4myb2fj9lTYxePwNER6h+77e7o6TkCbFTIy48jJQmFVwGynXRbtOJvtF3J3nxToX9P40uf3LpDgYTJG2EfWsNhoPh0QWtJ3+Y/bSaVwgYp3fysRKaw9KknP3HPM21k93JwktUxOWU3ILfQLp6vPkyRR9lIn51wB/o1qM9R+jhkuh0Pv9qk5GGI0xEdJGGhCQYvrsP3h3CX1T1vvWveOW2WSVQLDGhe/+Pboek60MMY5Cypwg4lcSVoswQJ/Z16PSazv+mzBmSEvkd9LlBBktiQVnk3HmFdKqSjRnXpCKaK45d4idtMAXuUWqvfXxnHFdkey2sG3lsMCGF7+MWUn2oBQGVKmmqMY0Sg12hBgTHseXsbb2BO8VvvJV1X
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:16:21.6433
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 113866b8-0536-4cd4-ac19-08df5232b31e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352CD.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4275

An Endpoint implements the Flit Logging Extended Capability in Function 0
of its Upstream Port.[1] The port bus driver does not bind to Endpoints,
so with _OSC control granted, nothing manages those instances.

ERR_COR signaling needs no driver binding. pci_flit_init() starts the
counter, its state is saved and restored with the device, and AER
services its events. Manage the capability on Endpoints where ERR_COR
is usable, and leave other Endpoints as found.

Function Level Reset does not affect the capability, so an Endpoint
driver resetting its device does not disturb it.[2]

[1] PCIe r7.1, sec 7.7.9
[2] PCIe r7.1, sec 6.6.2

Signed-off-by: Yazen Ghannam <yazen.ghannam@amd.com>
---
 drivers/pci/pcie/flit.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/pcie/flit.c b/drivers/pci/pcie/flit.c
index 83a6b50221ef..050360295f2f 100644
--- a/drivers/pci/pcie/flit.c
+++ b/drivers/pci/pcie/flit.c
@@ -113,6 +113,21 @@ static bool flit_is_port(struct pci_dev *pdev)
 	}
 }
 
+/* No port service binds to an Endpoint, so it can only use ERR_COR */
+static bool flit_is_endpoint(struct pci_dev *pdev)
+{
+	if (!pci_is_pcie(pdev))
+		return false;
+
+	switch (pci_pcie_type(pdev)) {
+	case PCI_EXP_TYPE_ENDPOINT:
+	case PCI_EXP_TYPE_LEG_END:
+		return true;
+	default:
+		return false;
+	}
+}
+
 /* Flit Logging control is only meaningful alongside AER control */
 static bool flit_is_native(struct pci_dev *pdev)
 {
@@ -229,7 +244,8 @@ void pci_flit_init(struct pci_dev *pdev)
 	u16 trigger;
 	u32 ctrl;
 
-	if (!flit_is_port(pdev) || !flit_is_native(pdev))
+	if (!(flit_is_port(pdev) || flit_is_endpoint(pdev)) ||
+	    !flit_is_native(pdev))
 		return;
 
 	pdev->flit_cap = pci_find_ext_capability(pdev, PCI_EXT_CAP_ID_FLIT);
@@ -247,6 +263,12 @@ void pci_flit_init(struct pci_dev *pdev)
 	info->cntr_cap = flit_read_cntr_cap(pdev);
 	info->err_cor = flit_err_cor_usable(pdev);
 
+	/* Leave an Endpoint without ERR_COR as found */
+	if (!info->err_cor && flit_is_endpoint(pdev)) {
+		pci_flit_exit(pdev);
+		return;
+	}
+
 	spin_lock_init(&info->lock);
 	mutex_init(&info->service_lock);
 
-- 
2.55.0

