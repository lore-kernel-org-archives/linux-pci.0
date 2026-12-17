Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797539784;
	b=dF4grRNP3xukvD+36nX31HjcdfBNU2N5y1IFIfJ74qUxXzdU5dpujamW1nk5r3cwHowB
	 w+pOw3FI4Kr1AUOSFLTnHAkuBCghY9YG62ritjCwe78OqMlJR/vwjDJ8MqEVct/2PCqjc
	 orMyP2SrrB/sE4Q5VfxuVa1OeONdRCp3WQDPubkDt/p1ZWKZuLs1YCuJpOZuDANCpVVxf
	 yauTvQOHmOLlN45RCq1LlGmCISVB36GGhgS+2xh7V6XAxhjREtK6/UgT4aQGCfcIvVWLE
	 SKflXAiyFxQfk5Oval059Ut0D+5e77u2TIqDz9KqoKfbue+L+6bmds4gyMxN6GX9Muw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539784;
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
	bh=s2QelRsx/2uAb2eGoJh22ComlafICMZ1oRuGGp/g6Ks=;
	b=I35BiTWTP/AzJPc+j11/VzS3k+z1uGBkTCQEPOcBSXuhtsUNC4UrvY2/tUSc1s+lCMu9
	 rXR/pd07mpMcQx2HmGllULedGPZSDjNbsGvmcsygrGplNINFWhSHWt3DYQ+yTn5qtBd4K
	 tcMFRM+YhHy1uwNmcP/M5svYFW088izAdiZsXbORrq5BHUTAvrsJbtqcxQc3r7WaV3xlZ
	 bjZFp9RQRkj34+f2S4pQjzCoa5/sBzhQAC4IMUZvN9Nt6nz7RRRGE+iV5CeYh7Ea+2Ecd
	 RPg3ls1xFyWvwnGNUFqD3C3VmvE3/RqcD+Yy4qXO7oag4DtM5nFVmMVA7YQW+TIvanw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5AtUcY0M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.32
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010032.outbound.protection.outlook.com [52.101.56.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C23606A332;
	Thu, 17 Dec 2026 20:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45C23606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5AtUcY0M
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S2freyMBB2mm+dlwigpVpE0mpAqPvtkVrrNIwTm56tpIhRfUH8HQFR6a535ow5HBa2dhr9jdGwaD7RNMyS7g7sayf9BEsYFt0Hxco1n74mGyC1Fz2vN+5zTyR2qbJ20WXLK6Cti0k3RBOC3vLjcIrj3+C/kDJn+kDiK5ExSxFDQHckoFRNiu2S1uT8P2JwRwA4v1KZfqoSm+NnUa4dBOF4HqgceIbpBWf6vzMjcwQB0r6yZOb3xTuNhgu8i4LN3SZZu5AyzJoAkeF1rkPhkPGdMS9bSCocMNO3DAC+QTXvoFIaXsuDVTXHgczccAgWEK5L9NtkCx2KngXtZRSDTIig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s2QelRsx/2uAb2eGoJh22ComlafICMZ1oRuGGp/g6Ks=;
 b=DVK3CIJYEhYwljqWkI5FZ9ild3/ClMZePJhvbRqqQxusCocbPgm51SHOx/TxlFqKqS3Wx4qrpuj7rL19hQvbOHqRVMkAol+EvfqLUr+i/BYpu+FuhnIcso06D/JCsUN/C2bEBHVEcIT854fOZGM8qQzvIzztQgluVhAKxf/nFFpPueF1GbZU/JztlIJaGFZNslUq93QPNPTF6eoS2eXcX9NVeEe7BqNHzO4zq/xrAVX0/KnrSlnrSplfr4aWfj12v3lXNUE0npDQ9LtbrI/WWd9MJ3vNRQmUNLxQMeZiavaXyT2xlhJQqj7tjnGaeh6XEg0IWmIpnCGsdAmnGItczg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=wunner.de smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s2QelRsx/2uAb2eGoJh22ComlafICMZ1oRuGGp/g6Ks=;
 b=5AtUcY0MKYb1VBSbaQxlTEin9r5Po1cSxZ1w0C0ckEvoKfkgLxvl86ZU+RTLZ9k2lpeZRZfDMhvAnCv9iemp7g3BHlPiMTVxbjAilTitl6HVajuYtyDSuDuDMs7Sn/egirNPLzqprdtPAolrXcUiNLrBzZ2wT/iUeAxEZ/dIaF0=
Received: from BYAPR21CA0006.namprd21.prod.outlook.com (2603:10b6:a03:114::16)
 by LV2PR12MB903269.namprd12.prod.outlook.com (2603:10b6:408:40f::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 20:36:20 +0000
Received: from CO1PEPF00018861.namprd02.prod.outlook.com
 (2603:10b6:a03:114:cafe::42) by BYAPR21CA0006.outlook.office365.com
 (2603:10b6:a03:114::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.5 via Frontend Transport; Thu, 17
 Dec 2026 20:36:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CO1PEPF00018861.mail.protection.outlook.com (10.167.249.250) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 20:36:18 +0000
Received: from BELBCREELEY01.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 14:36:16 -0600
From: Brett Creeley <brett.creeley@amd.com>
Date: Thu, 17 Dec 2026 12:35:52 -0800
Subject: [PATCH v2 1/3] PCI: Add PCI_VENDOR_ID_PENSANDO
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
Message-ID: <20261217-b4-pci-link-up-timeout-v2-1-4a120cfcc83f@amd.com>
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
X-MS-TrafficTypeDiagnostic: CO1PEPF00018861:EE_|LV2PR12MB903269:EE_
X-MS-Office365-Filtering-Correlation-Id: 067ce373-b76c-4bd6-6884-08df5c7d6771
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|1800799024|7416014|376014|23010399003|11063799006|56012099006|921020|22082099003|18002099003|261021123027099003|261021135927099003|261021121427099003|261102123227099003|261009223027099003|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	z1otnEK6pMI0W52AkPD4VxyJPwMRGPcsYdGxd4iEc37euJTPeLGAnGwWJo5iy+jhC1l50ZdHcL9QXT4gNp1P8p2m27Y6/hobucuhVtx0uIdp6DWpFWvMfvVFUiiDvncHghzu04cmaRgGYRhNTPjYAhmAhEJrlL0Va+27L1gQoH6r0O0JEwz4b9EQIKteDR+16j+FQ/1rn5Bf6JwFPs7SRKXyHXkuAwz2CwprJifURxWoju1JujUgo+4PKWlT3NOhPH1LQBxonx3CQzXkmTXnUEpiAZuMZS29+1lqF/Euu47zCZmTuCUy5TU+ds1nTM84yau8/kqudCKgdYL5FfKOq6Cv2qWdnkGE2hib78tF2CssrlUsfa70tX1WhtVj0OqYWOytyuB0YOPhrPb4ipZv/SXAKDNrRNeLxAP+feauNFSFwoxkzft4+HJ6ujnMa8CtpQ09DM8JF2x7yrJrAmE+ha4TgfL5EE742lJpP75XKcEBe7kVPWQSLDLXmHWMmJSNmmePpg6out8Q8UzDACmVMq9zJV3ont5yt1849XxqxheFVRUxJClRRijR5OgV2LrxKHsQ7NKsl6yXS6n9CePgBdgBVrNspWAyL6tpPYbD9zLTME+/FoJaq8VD2q0ornI+MsrXYHQjAG57a9VJy46hDDelWTVUDH3gGfiSIpXHzDkj4v4URnS1S+yXPPZHaEoH9k9SiGpXPngPNjjKC5jpxSPLwaY3LoT3GQ4Y/Zwilm2N0kwZRsxlpnsCuKjEOCYU
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(1800799024)(7416014)(376014)(23010399003)(11063799006)(56012099006)(921020)(22082099003)(18002099003)(261021123027099003)(261021135927099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	soujwmHnvq7F4I9VrhlWj5+rvIpyKTv0nYclCzNMlI1pYd47TMQbrgflvstVVOHxmMNKt7Cmt3ZAYtp7xV9tslYgQFODc/XJWWxaZm2E5J1ZPztuvqlChPZUaj+KXdnQgoHAhcyol25rsTvIk84eCw344880xiwdG81lVKIzwlApw9WHLkWD2XlUgV0f57i6Np4sBTfVlo5HCBa42anMrnkCzpweqHTAFa9cDvzztSkVTDdH1iy1WEXXAnwakk+7NdOmsGN8Ehb0gkHqaDAvs4VA0kozuMR4P7VaCRDI3jvdgpMlKVQcaoEmKMRXHtJqo88l7pG3/TgZUaVgnR0T/mtdQKm3gKn9WDPFQbruiP1hCjXN5jHNvWQ2tFwooxmumn1WA76Lev1tLycBt96qh20AGhZGdHnEw6Bgx7Znf927FL97/i1OHhEz0VvIQTJ/
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:36:18.4750
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 067ce373-b76c-4bd6-6884-08df5c7d6771
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00018861.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB903269

The AMD Pensando vendor ID is defined locally by the ionic, pds_core
and pds-vfio-pci drivers.  Add it to pci_ids.h so the PCI core can use
it for a quirk, and drop the local definitions.  All of their users
already include <linux/pci.h>.

Reviewed-by: Eric Joyner <eric.joyner@amd.com>
Reviewed-by: Nikhil P. Rao <nikhil.rao@amd.com>
Signed-off-by: Brett Creeley <brett.creeley@amd.com>
---
 drivers/net/ethernet/pensando/ionic/ionic.h | 2 --
 drivers/vfio/pci/pds/pci_drv.c              | 1 -
 include/linux/pci_ids.h                     | 2 ++
 include/linux/pds/pds_core_if.h             | 1 -
 4 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/pensando/ionic/ionic.h b/drivers/net/ethernet/pensando/ionic/ionic.h
index 85198e6a806e..f82a39edfd31 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic.h
+++ b/drivers/net/ethernet/pensando/ionic/ionic.h
@@ -13,8 +13,6 @@ struct ionic_lif;
 #define IONIC_DRV_NAME		"ionic"
 #define IONIC_DRV_DESCRIPTION	"Pensando Ethernet NIC Driver"
 
-#define PCI_VENDOR_ID_PENSANDO			0x1dd8
-
 #define PCI_DEVICE_ID_PENSANDO_IONIC_ETH_PF	0x1002
 #define PCI_DEVICE_ID_PENSANDO_IONIC_ETH_VF	0x1003
 
diff --git a/drivers/vfio/pci/pds/pci_drv.c b/drivers/vfio/pci/pds/pci_drv.c
index cf7e33d4d17b..505a846f00ea 100644
--- a/drivers/vfio/pci/pds/pci_drv.c
+++ b/drivers/vfio/pci/pds/pci_drv.c
@@ -20,7 +20,6 @@ VFIO_PCI_CORE_DEFINE_CALLBACKS(pds_vfio, struct pds_vfio_pci_device,
 			       vfio_coredev)
 
 #define PDS_VFIO_DRV_DESCRIPTION	"AMD/Pensando VFIO Device Driver"
-#define PCI_VENDOR_ID_PENSANDO		0x1dd8
 
 static void pds_vfio_recovery(struct pds_vfio_pci_device *pds_vfio)
 {
diff --git a/include/linux/pci_ids.h b/include/linux/pci_ids.h
index 030c86dd6d67..ee8831233bbb 100644
--- a/include/linux/pci_ids.h
+++ b/include/linux/pci_ids.h
@@ -2623,6 +2623,8 @@
 
 #define PCI_VENDOR_ID_HXT		0x1dbf
 
+#define PCI_VENDOR_ID_PENSANDO		0x1dd8
+
 #define PCI_VENDOR_ID_TEKRAM		0x1de1
 #define PCI_DEVICE_ID_TEKRAM_DC290	0xdc29
 
diff --git a/include/linux/pds/pds_core_if.h b/include/linux/pds/pds_core_if.h
index 901e1e628f89..3e58b8fb072d 100644
--- a/include/linux/pds/pds_core_if.h
+++ b/include/linux/pds/pds_core_if.h
@@ -4,7 +4,6 @@
 #ifndef _PDS_CORE_IF_H_
 #define _PDS_CORE_IF_H_
 
-#define PCI_VENDOR_ID_PENSANDO			0x1dd8
 #define PCI_DEVICE_ID_PENSANDO_CORE_PF		0x100c
 #define PCI_DEVICE_ID_VIRTIO_NET_TRANS		0x1000
 #define PCI_DEVICE_ID_PENSANDO_IONIC_ETH_VF	0x1003

-- 
2.43.0

