Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797539788;
	b=5faqUQcwE3PmjVGml22v93w89A37Rl1F+WyRMwp/TpiH1eKZn6yRubbkzE8jIuY/XQYA
	 yFqvlaHLWD3QObl+ZV2rmCJw91DZ/1qnn5rbq6el6MPCn1EiOwy5b/I8ZaUbAoqlg8Yi7
	 my0wKjYqJCbrQohtdz78LnLfHPmaRqwofwfZEXVLVSPyiJ6eNpzrl2YC0jE7KNUEOuyAH
	 mJovObYKDsLAodvJgSzofEhBd6h0HzMwejrMIMjjbk6BCtdY1+kcxeq2ECeRibNLfulVj
	 EtpgagsL1TleNbGG8lQwWzDRe9QS8IgLbymfFs+VYw6F6627weUl2oGHYA/7++SZvRA==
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
	bh=AfCFFqMn3CzRc4Kqtln96oNvtDWKNr3/yddqcghMdl4=;
	b=B2wfC504Tb4BQIYOuOw4+U2J5/a6cleGwWDv0XaJqkOvmrJ/e7Ju3z8VdLKtXzQQCMMs
	 cylNFTBsvqexVHEXdQJj5SBGbwJ2y+l3+uy9DnkGEbdgcdwLGMKUi+K2+e2dAI9vRfDHF
	 CbOQDJtOMThZCaEZoq+ojtdbKu3T9HKUC1yRUhUB0UZ6xCn/UmLHO2tCk2gkxThGr6Lp7
	 UcCMRtbqig6wGouhE5BuJ7ydweqrs0c3fok86WKD2qxTN6NunZTVnqXar0IIM4f3jHPeY
	 3PidB4voOJ195+OEBqolJLD3qwdupeA3yGa6crlMeXBuGiglI1TKlhMUcHzPhAbgEWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=F9ebSjro;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.59
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010059.outbound.protection.outlook.com [52.101.85.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BE6606A33F;
	Thu, 17 Dec 2026 20:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20BE6606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=F9ebSjro
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sg+8f5Iv1n2L1nBVEcM2D4n4InMC4hPBfZao1ZyN0TWkLmvTZbhNqiW2jgRBJSv50Pxm/vNN/cEOOJGgzE0vHIkzDzMgecynJyVorakdr1Xmq62xf+yMuX/uuQ/AQNV+t6sp/vka5pRkB9OAJh+yi8+Pfoo7p3cA6n57Q/FiEC6l/5zCsopKFwuWTlM+zLdtA1Zags+6RHdmksKObnzgApLpII7eOyGvFs8IEeIFCwWwl2q3sKqQ00vdfawDfYVfNXf/+4FyqU+Zmja8H44stfAMkUlspa2Jeg7GTYfDtkcBTjrm1pmquc7xivixh9Ekiv8StWY2f7prVeBpxMBwsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AfCFFqMn3CzRc4Kqtln96oNvtDWKNr3/yddqcghMdl4=;
 b=e7pmHjYVbUUXbdQTqBwGgDV2UszEAcmhnNhi/zPh2D7m1gX25fdicTTJxFl1YBExD3XgV6vyb9OJHwobrojmXQ3DEVmqwOwH95AdluoWuxV4fTZRsbCpHTFSWqCKeGOIvhZM99qImZg/8QvjW56mRkYxH2E7+BydHiVo4fKEI1VwqMcY44WugJij61JxmIeDQRgzRM6/NDubShRXNPGBrnynJ04q0BaCt1PKLVItGegOnaHISww1K5pa5+D6drTgp6aDmNCYSWoZjw655Hvi/idtJ1E5YuC8/cayK3gzu5QQQ3cKPHeY/6mu0aguiREecmYGDiBSeo6kHWhE6HsiXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=wunner.de smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AfCFFqMn3CzRc4Kqtln96oNvtDWKNr3/yddqcghMdl4=;
 b=F9ebSjroiroNRKnkn//E4uPLC+FzIb4YO3DUDN//VPn/eq2+VB/+I/LLIwz8qlDVfeKI8neVT8W1BNIGa5/GR/AYMNlpFXQtD8wgnpKhkYLNg1oyZqhPG/sQSdLBVgqoJKp6t4lJFO/EYCSVOEsF/ISIykshry/uaFJbP4Hpkko=
Received: from MW4PR04CA0344.namprd04.prod.outlook.com (2603:10b6:303:8a::19)
 by BL4PR12MB9481.namprd12.prod.outlook.com (2603:10b6:208:591::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 20:36:23 +0000
Received: from CO1PEPF0001885C.namprd02.prod.outlook.com
 (2603:10b6:303:8a:cafe::2f) by MW4PR04CA0344.outlook.office365.com
 (2603:10b6:303:8a::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 20:36:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CO1PEPF0001885C.mail.protection.outlook.com (10.167.249.245) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 20:36:21 +0000
Received: from BELBCREELEY01.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 14:36:18 -0600
From: Brett Creeley <brett.creeley@amd.com>
Date: Thu, 17 Dec 2026 12:35:53 -0800
Subject: [PATCH v2 2/3] PCI: Allow quirks to extend the link-up wait after
 reset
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
Message-ID: <20261217-b4-pci-link-up-timeout-v2-2-4a120cfcc83f@amd.com>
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
X-MS-TrafficTypeDiagnostic: CO1PEPF0001885C:EE_|BL4PR12MB9481:EE_
X-MS-Office365-Filtering-Correlation-Id: fdf1d232-8be8-4cb9-0bb5-08df5c7d68fc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|23010399003|82310400026|376014|7416014|11063799006|56012099006|6133799003|921020|261026140227099003|22082099003|18002099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|261026121527099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	0m6fsG1cvwdd4vOtXVhEUwormDNt7fGXSdMFDJxDcLEP+nn0IfT1PnHMeK3KPzhNw2ZxHS2UUBpig2C2Lv6e46x8THeoh9XPZjJyaeZOAWlCBWr9u8Pgq83jeKPTiXLhklQ8+wRPYyGhE8GcBTYIkTYNDNd1u+kedg7/7xyoFDQWfkuyFweuAM8cX/sFKzQ3/+Py1kkbfHBKFKFcbxSlZcRbIfCixELdYSDZVGz+2OLUJoPZnCbfJBXtLe5mQCNkUFfD0q7bZkY4f9DCvzM32Cy3yrVykXPT4wLnCbP2ZVSvitEOZHIqWMstdfDHm4cBri+nHpuzsoTglICBvZvItp9yR+ofPQbIcnEEKGodwcIVQwyNWi46irehw4OtlegXjfan3xkyjKb+IazYGQJPfl69gfBCbUrJ/+ncGr9C5VSGcX87fl8LQyrOuubTHshTWQrmLgmofnfAvkHLENcKyHUJ+Ei9rJuYmu52MEzWyuXw0BpHCSDyq8eXuuR5XhEj/hlI3JcdvkVdNPrh6MQMH77VJicFTYIY1pdgkOCERsYICfWJVYmLwbS5ekk7X1cG63CQKADH5r9kdMaxIh5+BA7knNPlp1whe6IjAA8tGXW0K6/ysI2C4HIXQ3FtWQgc7hxRDZfdpybcHfeudrezXHgYas7mAai+qSyGiSV4GmKFS5MECkvslqNRgWh5ZkslmUMKlnxVFsf1F+PvGqvoTxsWs3Sxhs+e8RIcwIpvQ30Ii2mSHox4MiPfVwNKdw4Z
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(376014)(7416014)(11063799006)(56012099006)(6133799003)(921020)(261026140227099003)(22082099003)(18002099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	VDkYqB4mnQPTpn4g9PI4NzVdh6F73YcLGdVnQJoHL+jhudsqiApRf+WnomkuJmkw8uVQ3R3pt1hn3cYFy6NB26g1GKZ7/RrqSaosYcHEi3hfJ/ZRTSa814zwX4SfhCf1aLArZnR2um8uO693Mk+2HsmOfsypLqtR/TyBajHpkpH9yZhRmRGbs4SLw7WjeKBHl9CTFnQHaySXcRmI+QhNyecHiK+Rc68SCqvDK8TiePzEQs4F10BSuA8z76UGxzQZCY3RzhAtl9M9aAjGHUj0yDSrVbtDKmjkPegIoQjx5+XR0hCk/W3GqtylZKzj4puck1wZsKdDhuY0GrZZPHddSeucTYskGbpIjigPRG1vIU3IFFTevZfiuAdJe2Ugms0/1WlVLry/1Jg921oppQa8V5Pslfhcz3og1gCquEmR1fvHCHIrQgaEm7TNhpqliACB
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:36:21.0541
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fdf1d232-8be8-4cb9-0bb5-08df5c7d68fc
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF0001885C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR12MB9481

After a DPC event, Secondary Bus Reset or D3cold->D0 transition,
pci_bridge_wait_for_secondary_bus() waits for the link below the
Downstream Port to become active again.  On ports faster than 5 GT/s,
pcie_wait_for_link_status() bounds that wait at
PCIE_LINK_RETRAIN_TIMEOUT_MS (1 s).  If the link has not trained by
then, the device is considered gone and, for DPC, error recovery fails
with PCI_ERS_RESULT_DISCONNECT.

PCIe r6.0 sec 6.6.1 requires that, within 1.0 s of a Conventional Reset,
a device can receive a Configuration Request and return a Successful
Completion, independent of how quickly link training completes, so 1 s
is enough for compliant devices.  Some devices need much longer to bring
the link up, for instance when the reset also restarts embedded firmware
that controls the link.  The Readiness Time Reporting Extended
Capability cannot describe this: its times are capped at about 1.006 s
and are only meant to shorten the spec-mandated waits.

Add a link_up_delay member to struct pci_dev, which a quirk can set on
the Downstream Port above such a device.  When it is non-zero,
pcie_wait_for_link_status() waits that long for the port's link to
become active, instead of PCIE_LINK_RETRAIN_TIMEOUT_MS.  Waits for the
link to go down, or for the Link Training bit to clear, keep the 1 s
limit.  The port's struct pci_dev persists across DPC recovery and bus
resets, so the value remains available while the device below is
unreachable.  A debug message reports the extended limit before the wait
starts.

Reviewed-by: Eric Joyner <eric.joyner@amd.com>
Reviewed-by: Nikhil P. Rao <nikhil.rao@amd.com>
Signed-off-by: Brett Creeley <brett.creeley@amd.com>
---
 drivers/pci/pci.c   | 13 +++++++++++--
 include/linux/pci.h |  1 +
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index d12a793ea856..4b6b4955217a 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -4597,11 +4597,13 @@ static int pci_pm_reset(struct pci_dev *dev, bool probe)
  * @active: Waiting for active or inactive?
  *
  * Return 0 if successful, or -ETIMEDOUT if status has not changed within
- * PCIE_LINK_RETRAIN_TIMEOUT_MS milliseconds.
+ * PCIE_LINK_RETRAIN_TIMEOUT_MS milliseconds, or @pdev->link_up_delay
+ * milliseconds if set when waiting for the link to become active.
  */
 static int pcie_wait_for_link_status(struct pci_dev *pdev,
 				     bool use_lt, bool active)
 {
+	unsigned int timeout_ms = PCIE_LINK_RETRAIN_TIMEOUT_MS;
 	u16 lnksta_mask, lnksta_match;
 	unsigned long end_jiffies;
 	u16 lnksta;
@@ -4609,7 +4611,11 @@ static int pcie_wait_for_link_status(struct pci_dev *pdev,
 	lnksta_mask = use_lt ? PCI_EXP_LNKSTA_LT : PCI_EXP_LNKSTA_DLLLA;
 	lnksta_match = active ? lnksta_mask : 0;
 
-	end_jiffies = jiffies + msecs_to_jiffies(PCIE_LINK_RETRAIN_TIMEOUT_MS);
+	/* A quirk may allow more time only for the link to come up */
+	if (active && !use_lt && pdev->link_up_delay)
+		timeout_ms = pdev->link_up_delay;
+
+	end_jiffies = jiffies + msecs_to_jiffies(timeout_ms);
 	do {
 		pcie_capability_read_word(pdev, PCI_EXP_LNKSTA, &lnksta);
 		if ((lnksta & lnksta_mask) == lnksta_match)
@@ -4876,6 +4882,9 @@ int pci_bridge_wait_for_secondary_bus(struct pci_dev *dev, char *reset_type)
 				    PCIE_RESET_READY_POLL_MS - PCI_RESET_WAIT);
 	}
 
+	if (dev->link_up_delay)
+		pci_dbg(dev, "allowing up to %u ms for downstream link to come up\n",
+			dev->link_up_delay);
 	pci_dbg(dev, "waiting %d ms for downstream link, after activation\n",
 		delay);
 	if (!pcie_wait_for_link_delay(dev, true, delay)) {
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 84056ae02885..b1aec132e416 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -437,6 +437,7 @@ struct pci_dev {
 	unsigned int	no_bw_notif:1;	/* BW notifications may cause issues */
 	unsigned int	d3hot_delay;	/* D3hot->D0 transition time in ms */
 	unsigned int	d3cold_delay;	/* D3cold->D0 transition time in ms */
+	unsigned int	link_up_delay;	/* Max link-up wait in ms, 0 = default */
 
 	u16		l1ss;		/* L1SS Capability pointer */
 #ifdef CONFIG_PCIEASPM

-- 
2.43.0

