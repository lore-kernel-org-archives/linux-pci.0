Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796264154;
	b=5a8nGmnTnK397xD7/yuHoRWpfbh9+2A94z1vzWLx1QA5AxBgAbZK0Q2S0xBqLEkJFxim
	 vHY38OIsreol6b4W9zOo3zmWzfliA49uCG0nwwnQNBKgmpNzpRCiGKjue3m9i9LaM7F30
	 kpuVD5jaegu0ws80YVn5SpeB690HEe/gkQq7tQ2tT3pD+2FD/lJ8wHwTTH4qPp4jdcdvP
	 YOTKovedH5JnX3PPBBoGW0U9lIZjoiGk9eWAT8zZlRUpubpxF9a6hCMMeG+80iR51Vm6k
	 5pSMKxj8SmcZQsvbZ3F5+u/Q8lbxVH25lQkipR/WeJwxei1/7gfO+BpBBbE6Fyq1N9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264154;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=vcnNYAdNWgfsA54s3MIFIY7nBVyJO/2CCRQY1vI2mRA=;
	b=eKA5Xr7vVXrQbAvFG59eVwCZ5pigD7Wdggfxj4oWgfCcnoifuOaz52I1Wg9AH2LOpWMc
	 xcnsANTJT73JPZgNmFdwl1ZpHB1ie1lOwmvcre3whakNNFl9YFBof/Wr/PJ3j0ZWeJC7x
	 Z3vu/axPnhBCRIt2Dpwq70HimZr7MT1WhTy9ykkxR4Im2geC1HQhL9sNiiT8NO5sYZRuN
	 yuxNxKBdUNXbEyCm6Ct4BKD4B7MzPQcZqtvy7jpMDhFh4Q6BcbZZV4Q7fxDV3VxMdWk96
	 IxCeDMT3m7+DV5qIFlqDzY2r59YvXlIBLUr/to1R2dIa9Jf4zR2NwuxtiNfUdGiZekQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wwFWJ1q1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.32
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011032.outbound.protection.outlook.com [52.101.57.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0722A606A322;
	Thu,  3 Dec 2026 02:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0722A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wwFWJ1q1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C3kH/XfLdiNfVwPVxcjPv6Jd+eDrNEtASKvYngJNI4iVb2uvxUD6hqcwTZGPlTnK8XA8U1mFZJCGARozoOpWCcPZS+nShUhNRjESfXvwnzVtuIZ+ebq26dYSAfiEwtxjatWhW0RfC2jqsqpMjIzAHLoFHqmUnFusBfVqZJCeRLviCRAyXYdjCeaZuVTuHKruqfDZ43xtgrnc/Nlu8j3TSOwTrI5B8Ob8cWJxj2UnMYYbUA1+OErfAkb5/eEXw5v9Q0SQl2d27NGUDoE6tXWmFcOGy7S+UXfUO/IEbjj2SrmM05n08YI+5prUxbJo5kxhsRWWyboUP1kgQ1DmThbm2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vcnNYAdNWgfsA54s3MIFIY7nBVyJO/2CCRQY1vI2mRA=;
 b=nQQ7Qdamjd3VEsEVZ1FXjAwdatVdJxrIlnP/w1Od0Pq9XakH4nukZ35vJ9vQQt0qKcLYczprrVanutRd/tgqOM/nzb6waUfiI74DP9Bm5R+SNfOiPdDZrohtXoqu/iJJmHWlmbzt/P8tFg2dLz/iReIoaD4tjRZmfNInJrSpgdx4VB97/vwdDLhaWT5Q7taQmM4pIHErDu/9pGDru3XPHdy4NX/TTFFNdzHk98C5Gj71QFdnMh9740F9LNc0D+h5ExePaIps3f6EckPF62D7Q9+ClItkjGpNTAnS59+L2vr/sF59cSWsYJfC0MjlQvdpDYSFVZkdlS+JxV+6Mrz4wg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vcnNYAdNWgfsA54s3MIFIY7nBVyJO/2CCRQY1vI2mRA=;
 b=wwFWJ1q1VkQq+21o65okhIXoe/eBfmllZDUuiJu0UkeAeB/n4yl8mi/CeIzn18lhJ2jaKKHyyOmcAYutimo1gPs1yhAoRRtbHaqaVhoKlVNnBaodE6JLxF0SHk4BhLpZYG8+GMUsJEonKdCPVLGtorNDtDjHSUROb1mzzV1o634=
Received: from BN9PR03CA0143.namprd03.prod.outlook.com (2603:10b6:408:fe::28)
 by CH2PR12MB9544.namprd12.prod.outlook.com (2603:10b6:610:280::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 02:15:45 +0000
Received: from LV8PEPF0000005D.namprd02.prod.outlook.com
 (2603:10b6:408:fe:cafe::1f) by BN9PR03CA0143.outlook.office365.com
 (2603:10b6:408:fe::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Thu, 3
 Dec 2026 02:15:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 LV8PEPF0000005D.mail.protection.outlook.com (10.167.245.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 02:15:44 +0000
Received: from yifan.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 20:15:42 -0600
From: Yifan Zhang <yifan1.zhang@amd.com>
To: <bhelgaas@google.com>, <Alexander.Deucher@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Yifan Zhang <yifan1.zhang@amd.com>
Subject: [PATCH] PCI: Avoid D3 in rumtime PM for AMD gfx v12 PCIe switch upstream port
Date: Thu, 3 Dec 2026 10:15:08 +0800
Message-ID: <20261203021508.3231344-1-yifan1.zhang@amd.com>
X-Mailer: git-send-email 2.53.0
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
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005D:EE_|CH2PR12MB9544:EE_
X-MS-Office365-Filtering-Correlation-Id: 6411497a-fc04-45e5-dc4d-08df50e3567e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|376014|23010399003|11063799006|261009223027099003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	ZnNRYIVlI0bKckfzRgK33Y0+MAwlXj6tLoNQlcklxvB7YHy5qlVRjTfQ9Xn0ts0/JIq8wET6ij/BWwu8u4WqwlDIu+XxZ0fbRzk35Oyh7dG//f6eUMUHZ7ciQvDH2yOLT5LzjozzrwxUXran5UZkLb9ek8kYDF3niz2BFj7mwWdhmbPjRvAip4xdLH9h/9OD9KhnReiQDYRMKB5BvjEsDK3ASX8bsTis+SaywBdRiJmqNbZLolvyCuO+UfX9hWXCPaaKXJQoDFgDjDc1fmNBxvGKOjiEHP7yikvuqUB+V2lKgoVomkyvtz2nNuf7qv9AXutP+8FQuOPetimIhxunvZL4ocfydOKEimMgt7Vit35nTHYCbtobODPgT6S1TFtdQ+/OyUiLLKqTfm/LiXf+qrx1rFY733mV6VU2FoE8DjdznE61zkzHPlSlZPBVK+wcKEK7bnJge2+Q5/oVq75OaaaoGYq+su1pdiiQoEDYJ0UEzdPoXVT936Pdsl2IogB42w8xmQA5Q0IL1CSwmEbHwpoNFnB8QLD1RFKCGDN6HqC+eB634FSgRahghooTrFr4EBT9HfVW/7fYlOTW/zYG5YOgNA7L3L3fzflPMA4U1345ii5Jk749xFM2athZvA/AGvuDkmmWuJWHYLHYB3cAyEdDFafETXPFllz5vCXiMjMeNti5w2NgTN36dFXLzxAVCcrYWpbW0BcM7o1BwhJxQw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(376014)(23010399003)(11063799006)(261009223027099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	H2DkGvJO/2KSpGbcxgrZRI+1jUQa7S+IFMe+CEjQ3jAvUwVJzTJRI/K6jrWlF/UMGUVwtWUQLTGXrT1RxsqUut+HChcP7737d9X72h8oe6RZdTO/6KL/SowE6iN9kKlu7By94ffqdyuZioy/HFjDH3V7ZkhgaueCYJ22lu9i8lPq7zSMFjReFcx+FV3gHkg/c50jDcRosb0jC7jLh2OOwTEemh/e6c9MSBLoQiCAm0/p/Om57bCBnkYQe511j0xiRwHqBF++fcEjs1Pc7W/o631dpBKlAoK+NI4ezghBWlgdd3g0toUDTnqxj006MS/Ap+YhQZRiELmNZ6eBbJ5fUhd8bw1U8NWp+PGz6l9N5QRSJfN3HikChu49X8J7DwhTEeFb4EgXt0IgP2mQsJabr0XPGcGI4E8Su5nLnPLVqFtDk9i2pBrzqdcUYtLIQqf5
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 02:15:44.8432
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6411497a-fc04-45e5-dc4d-08df50e3567e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000005D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB9544

Do not put the upstream link on gfx v12 cards to D3 at runtime due to hardware
limitation. It can still runtime suspend, but then stays in D0.  System
suspend is not affected and still uses D3.

Signed-off-by: Yifan Zhang <yifan1.zhang@amd.com>
---
 drivers/pci/quirks.c | 50 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index b09f27f7846f..5f87606bf7a2 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -2085,6 +2085,56 @@ DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x15e0, quirk_ryzen_xhci_d3hot);
 DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x15e1, quirk_ryzen_xhci_d3hot);
 DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x1639, quirk_ryzen_xhci_d3hot);
 
+/*
+ * Do not put the upstream link on gfx v12 cards to D3 at runtime due to hardware
+ * limitation. It can still runtime suspend, but then stays in D0.  System
+ * suspend is not affected and still uses D3.
+ *
+ * The switch has the same device ID on all Navi cards, so the affected ones
+ * are identified by the major and minor revision of the port, which are the
+ * upper and lower nibble of the PCI Revision ID.
+ */
+#define AMD_NAVI_SWUS_REV_MAJOR		GENMASK(7, 4)
+#define AMD_NAVI_SWUS_REV_MINOR		GENMASK(3, 0)
+
+static bool amd_gfx12_swus_no_runtime_d3(struct pci_dev *pdev)
+{
+	u8 major = FIELD_GET(AMD_NAVI_SWUS_REV_MAJOR, pdev->revision);
+	u8 minor = FIELD_GET(AMD_NAVI_SWUS_REV_MINOR, pdev->revision);
+
+	/* gfx v12 sw.us revision id 2.4 - 2.5 */
+	return major == 2 && minor >= 4 && minor <= 5;
+}
+
+/* Only log that the quirk applies, the suspend fixup below handles the flag */
+static void quirk_amd_gfx12_swus_no_d3(struct pci_dev *pdev)
+{
+	if (!amd_gfx12_swus_no_runtime_d3(pdev))
+		return;
+
+	pci_info(pdev, "PCIe switch upstream port (rev %lu.%lu), disabling D3 for runtime PM\n",
+		 FIELD_GET(AMD_NAVI_SWUS_REV_MAJOR, pdev->revision),
+		 FIELD_GET(AMD_NAVI_SWUS_REV_MINOR, pdev->revision));
+}
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_ATI, 0x1478, quirk_amd_gfx12_swus_no_d3);
+
+/*
+ * pci_fixup_suspend runs before the PCI core selects the power state, for
+ * runtime suspend as well as for system suspend.  Keep the port out of D3
+ * only for the former.
+ */
+static void quirk_amd_gfx12_swus_suspend(struct pci_dev *pdev)
+{
+	if (!amd_gfx12_swus_no_runtime_d3(pdev))
+		return;
+
+	if (pm_suspend_in_progress())
+		pdev->dev_flags &= ~PCI_DEV_FLAGS_NO_D3;
+	else
+		pdev->dev_flags |= PCI_DEV_FLAGS_NO_D3;
+}
+DECLARE_PCI_FIXUP_SUSPEND(PCI_VENDOR_ID_ATI, 0x1478, quirk_amd_gfx12_swus_suspend);
+
 #ifdef CONFIG_X86_IO_APIC
 static int dmi_disable_ioapicreroute(const struct dmi_system_id *d)
 {
-- 
2.53.0

