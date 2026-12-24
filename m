Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798138279;
	b=AhuJmxKa18VHuElIdr33NFc025t2VUsEYhwADrf6q1NGlevNIPh8zeUOXDyJn4izenL+
	 8NtBuxjZJXcg2qNbjjj8cvhx0GCs9iJbIV2F2TRv1phEzpRS4KXImehNkJ9z/Of5a+u2L
	 /HiN60W0Ph2EQh0L2PD5/UFdapGYBxCTACDx0ibED+XRHn9LxxZ+y474lBB2bfU5nocdt
	 8D4qZprg8An5hLAhYO/1EU5tP5lFyqoOc4qmY1u7/qCRiH1bf+tmMSWWLp1orkM80B8oG
	 BF1ExnhQ/MNsKOQm21Rbzr+080k6a1Sz5wsy2anOSXo+eAsERuyxqq9oU9UxYek5GQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138279;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=9tgZXNihJJ69PvzbcpidBo8HVQTmYbANHGP6N9cllFg=;
	b=4xPIeZVkeaanvE+qNLCNBDeG0WR1STA3lvJCUZZ6LL1CDfA4k8/Rl9rJFqhZLT/JUB9j
	 FKBNF1qol3/hzd2gL3tuW/T8HsvszZeoKeEqdDRbrPzQfza17x/ewj8oIzvXXOwafvJZq
	 q1K0q10Us86/qFsNskYACHpzvRWYvGzDCOGDHBXMfjKDII7P5fbfVBAv1+SJF7U3v3DDn
	 UKYRnNqq4ew5HIE+/Zaql2/3Z40hwAGbvUxJOoDe+6b+R9mcZ3Ju23t87V8/rUg65AqFz
	 zoCiMg/WXk3C8tuoxrOLh4+558f1v8C9uz/O0TxObnEcO2sA69vC6pakHzg7dc5qdCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lSiyvBtP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.32
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013032.outbound.protection.outlook.com [40.93.196.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECFA2606A320;
	Thu, 24 Dec 2026 18:51:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECFA2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lSiyvBtP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cmrpW9WHk3bKOtJbGVVf3ro7X82jVVeV618nNZUFmj0VIcTBhZcSfwdk54NyMfwo48oEn3ghb9emtc0zuRtLLelbOR3dj8R3yDTtnhjd9bFg3GQpCBHya2W1UcWXwuZRD9YfrbtfjxuOpak6+zJOhxPKrTc7sYaRDS+8e2mMVCdqHsxdjOz91ZmB7REzVieSHxTcz2io6OdjBdRkXxrKVeXGW9sy8RobzsDRtIPUxhwwQkt2MZX5VQKRYBL5BKvaoAiXfJLxUYiYTrQqjDnFwQUeetmPzE6WIqZlI7QK0SCNI5/vKPAlAOhoZeBvE3lt6PefG0navjqcFG2kTsAXew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9tgZXNihJJ69PvzbcpidBo8HVQTmYbANHGP6N9cllFg=;
 b=MxNYu1m0coXqSn7t0oVXLGIykA1wnWwkspsAzQNoIeffeihhSrmBgoaVmO8WVuJ89fkoz9Z5DKAfEyjYcMkBJOYGLphPMpQS13VQ7Di2rjjLZvz8O7ye0fjSVloHfvpt2GquhOzVgVnGkpU/mSExvd2lPj1j+KrmeGV7uP/25OdviWcElD1RipjQlgaMgE3KmFzDheCdXc0SfgFDMAFzWBa15eIuf4r2mbBYeiE0ADwjgMQuOTUxpbySatR6p3Eu/PU+6PuHNObI7+VnTEnxi4wTZsNepI1oyxqiYphLOu04/STuVclDBo00NRQSjxJnnVx+uDb6MNZSy669ViBmgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linuxfoundation.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9tgZXNihJJ69PvzbcpidBo8HVQTmYbANHGP6N9cllFg=;
 b=lSiyvBtPUzNIVCHmYBAATfpdTwgtB1ll7p4J0/TLE9NMk14xAm3SLqAbwlD5N/jRsTTiynITXvA8N8+/hRTaQf5/1k7DrXEYiu8cJY5q2P5kuNzGB+dPZq9gvXvyxoexZ/+p/QObixzXQayX6Munp2Eg18kdaQfK0lZiWlLO2jw=
Received: from BY3PR04CA0004.namprd04.prod.outlook.com (2603:10b6:a03:217::9)
 by LV3PR12MB9214.namprd12.prod.outlook.com (2603:10b6:408:1a4::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 18:51:10 +0000
Received: from PH7PEPF00000010.namprd21.prod.outlook.com
 (2603:10b6:a03:217:cafe::47) by BY3PR04CA0004.outlook.office365.com
 (2603:10b6:a03:217::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend
 Transport; Thu, 24 Dec 2026 18:51:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 PH7PEPF00000010.mail.protection.outlook.com (10.167.243.103) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.0 via Frontend Transport; Thu, 24 Dec 2026 18:51:09 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 24 Dec
 2026 12:51:08 -0600
Received: from xhdapps-pcie1.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 24 Dec 2026 12:51:06 -0600
From: Devendar Gali <devegali@amd.com>
To: <gregkh@linuxfoundation.org>, <arnd@arndb.de>
CC: <linux-kernel@vger.kernel.org>, <linux-pci@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <devegali@amd.com>, Thippeswamy Havalige
	<thippeswamy.havalige@amd.com>
Subject: [RFC PATCH 2/2] misc: Add AMD PCIe FPGA endpoint driver using DT overlays
Date: Fri, 25 Dec 2026 00:20:51 +0530
Message-ID: <20261224185051.160503-3-devegali@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224185051.160503-1-devegali@amd.com>
References: <20261224185051.160503-1-devegali@amd.com>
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF00000010:EE_|LV3PR12MB9214:EE_
X-MS-Office365-Filtering-Correlation-Id: 09d17851-01c8-4d8b-0fa3-08df61eedff1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|82310400026|23010399003|36860700016|376014|1800799024|56012099006|5023799004|11063799006|6133799003|261009223027099003|3023799007|18002099003|22082099003|261022075727099003|261022105027099003|261022113327099003|261102123227099003|261102130727099003|261022115727099003|261028144727099003|261026140227099003|261026130827099003|261026121527099003|261021121427099003|261021133027099003|261021123027099003|261021135927099003|261026135527099003|261021130227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	GJjfe23PtOEV/ITF1FfbHtt1mRQd/1p99ex0FDD59K+R2UrAWrgVVpP9MAS7eML4KhrpQs+6Qr3iaTVnYIiWH+BEnMlGGlV/XyvwaSjlimJ8SXr5wCTGjaYii6ZVptV82CBkwINi7uiUi9JWvCwbPLcdinR/5QLjLSS3M3H4n7/pIVzzf1KovlB2elYwUWIMehP/jRKW4Z8wWOgcOoLRE+eEp4b5Dq6Tt8Vp8EY7duOLj0CLJiE3y/jzODWz3kd3uuZBzvdLSW8NT/p4nLSzFuYxYjLtXtrcVQqASWfTurPJk+a4s0JPd2vkjrztIzi8mH64hFroqsFz5gLimrtVteTD+8qZFb+uNHBKDwPYYpAPqTUOuLsP9jpZOyPm/hOLM9bxjLaovhToq5rl64TFPxAgI/TKbdUYwGP8ETqLFTGz5p9xCJYNvvBxpg4iL+yyyw5K/aYDklW1h3Vamt63RXRf5Ll8zVMwI5Q7edGqRqu6v1Ux9M/fJwW9jySdVrKi2JwYfugFKfSZJQsHgoU8XfYzTqYAyxA6RXVcXaz5uVXnXnO9xMT2v0gJ4RFkqXcRUZBBP+wKepLdIVlB4iUMSpkQuNucr5YMeUhigUv2myV2Gq88pkg2IK1AipIDhcGChTju5uPxVV9KhJ9uay6rUPugAS5NGX0ZpDvULHZ2Kx8hPuRBR+pzgsLx5xO9UMrYh/+GodxQr482Bj355fkvLA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(261223233116899003)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(56012099006)(5023799004)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261022113327099003)(261102123227099003)(261102130727099003)(261022115727099003)(261028144727099003)(261026140227099003)(261026130827099003)(261026121527099003)(261021121427099003)(261021133027099003)(261021123027099003)(261021135927099003)(261026135527099003)(261021130227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	0RraC8VXMMTd/MTEWOTFHml5K2KHz976JMYwJp8+ApNtE0TvTFHFWgSth16rRQp2aUiDGVPfW/OCmedKFJuPHt6AmHz56A2JXZ5KSX5ubagdHHAHoZxC/XT+LSFiE1pDJXGDMn/DBkcxJ3X3bqtfHhhN02lqd3i4aqGsytqakb+NxysUVNjfvCjQXgoy7yKHIhaAR4sFXr1N1lQiqzLsxXMukwl4ItTnLkl2bekbb/GuQaALaffEeQ9JPsPsARDccIZD73IqCfpYF+aiRyY16+2Vr7bH801ym4mr/3Iy5IFs5SmF5gGI3m2YY1ZfgSC9dt6OzQEarscMWZLqhM/bnLSUXvVGKHukslpRSjtRUkRXnELynPltEQ5XyMsP7laV0iWyeQpDTXEaRoNRpzjZbGaobp7+aSW5GGuNBcuCHCwypW43fUE3YBe+QJXeXx3f
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 18:51:09.5311
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 09d17851-01c8-4d8b-0fa3-08df61eedff1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF00000010.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9214

From: Thippeswamy Havalige <thippeswamy.havalige@amd.com>

Add a PCI driver for AMD (Xilinx) PCIe FPGA endpoints
(PCI ID 10ee:5720). The peripherals behind the endpoint's BARs are not
discoverable and depend on the loaded PL bitstream, so they are
described with a device tree overlay applied to the endpoint's
dynamically created OF node. This follows the approach of
drivers/misc/lan966x_pci.c.

On probe of function 0, the driver:

 - maps BAR1 and allocates the endpoint's MSI-X vectors, exposing them
   to the overlay's child devices through a linear irq_domain, so
   children can use plain "interrupts = <N>" properties;
 - selects a DTBO: an xz-compressed one from the config BRAM in BAR1
   first, then an uncompressed one from the BRAM, and finally the
   embedded reference overlay (amd_pcie_fpga_overlay.dtso). The blob is
   applied with of_overlay_fdt_apply() to the endpoint's OF node;
 - registers the overlay's fixed-rate PL clock nodes with the clk core;
 - populates the child platform devices with
   of_platform_default_populate().

Teardown depopulates the children first, then unregisters the clocks
and removes the overlay, so that providers outlive their consumers.

Child platform devices have no PCIe Requester ID of their own, so with
an IOMMU enabled their DMA would not be translated with the endpoint's
identity. A platform bus notifier installs forwarding dma_map_ops on
descendants of a bound endpoint, which redirect every DMA API call to
the endpoint's struct device. This depends on ARCH_HAS_DMA_OPS.

Signed-off-by: Thippeswamy Havalige <thippeswamy.havalige@amd.com>
Co-developed-by: Devendar Gali <devegali@amd.com>
Signed-off-by: Devendar Gali <devegali@amd.com>
---
 drivers/misc/Kconfig                    |   29 +
 drivers/misc/Makefile                   |    3 +
 drivers/misc/amd_pcie_fpga_overlay.c    | 1111 +++++++++++++++++++++++
 drivers/misc/amd_pcie_fpga_overlay.dtso |  433 +++++++++
 4 files changed, 1576 insertions(+)
 create mode 100644 drivers/misc/amd_pcie_fpga_overlay.c
 create mode 100644 drivers/misc/amd_pcie_fpga_overlay.dtso

diff --git a/drivers/misc/Kconfig b/drivers/misc/Kconfig
index c40e89cc5724..b5cbb39d76ab 100644
--- a/drivers/misc/Kconfig
+++ b/drivers/misc/Kconfig
@@ -50,6 +50,35 @@ config AD525X_DPOT_SPI
 	  To compile this driver as a module, choose M here: the
 	  module will be called ad525x_dpot-spi.
 
+config AMD_PCIE_FPGA_OVERLAY
+	tristate "AMD PCIe FPGA Device Tree Overlay Support"
+	depends on PCI
+	depends on OF
+	depends on OF_OVERLAY
+	depends on PCI_DYNAMIC_OF_NODES
+	depends on ARCH_HAS_DMA_OPS
+	depends on COMMON_CLK
+	select XZ_DEC
+	help
+	  This enables support for AMD (Xilinx) Versal based PCIe FPGA
+	  endpoints whose peripherals are not discoverable and depend on the
+	  loaded programmable logic bitstream.
+
+	  The driver applies a device tree overlay to the endpoint's
+	  dynamically created OF node and populates the child platform
+	  devices. The overlay is taken from the endpoint's config BRAM
+	  (xz-compressed or plain) or, if none is found, from a reference
+	  overlay embedded in the module.
+
+	  Even if this driver does not depend on them, the drivers for the
+	  peripherals described by the overlay (for example CAN FD, I2C,
+	  GPIO and Ethernet) are needed to have a fully functional board.
+
+	  To compile this driver as a module, choose M here: the
+	  module will be called amd-pcie-fpga-overlay.
+
+	  If unsure, say N.
+
 config DUMMY_IRQ
 	tristate "Dummy IRQ handler"
 	help
diff --git a/drivers/misc/Makefile b/drivers/misc/Makefile
index 7cc3d615d37a..b2f7763f4651 100644
--- a/drivers/misc/Makefile
+++ b/drivers/misc/Makefile
@@ -67,6 +67,9 @@ obj-$(CONFIG_MARVELL_CN10K_DPI)	+= mrvl_cn10k_dpi.o
 lan966x-pci-objs		:= lan966x_pci.o
 lan966x-pci-objs		+= lan966x_pci.dtbo.o
 obj-$(CONFIG_MCHP_LAN966X_PCI)	+= lan966x-pci.o
+amd-pcie-fpga-overlay-objs	:= amd_pcie_fpga_overlay.o
+amd-pcie-fpga-overlay-objs	+= amd_pcie_fpga_overlay.dtbo.o
+obj-$(CONFIG_AMD_PCIE_FPGA_OVERLAY)	+= amd-pcie-fpga-overlay.o
 obj-y				+= keba/
 obj-y				+= amd-sbi/
 obj-$(CONFIG_MISC_RP1)		+= rp1/
diff --git a/drivers/misc/amd_pcie_fpga_overlay.c b/drivers/misc/amd_pcie_fpga_overlay.c
new file mode 100644
index 000000000000..f102aa22601a
--- /dev/null
+++ b/drivers/misc/amd_pcie_fpga_overlay.c
@@ -0,0 +1,1111 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2026 Advanced Micro Devices, Inc.
+ *
+ * Minimal PCI dynamic OF nodes probe module with DT overlay apply.
+ */
+
+#include <linux/atomic.h>
+#include <linux/clk-provider.h>
+#include <linux/dma-map-ops.h>
+#include <linux/dma-mapping.h>
+#include <linux/init.h>
+#include <linux/interrupt.h>
+#include <linux/irq.h>
+#include <linux/irqdomain.h>
+#include <linux/kernel.h>
+#include <linux/libfdt.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/of_platform.h>
+#include <linux/pci.h>
+#include <linux/platform_device.h>
+#include <linux/slab.h>
+#include <linux/version.h>
+#include <linux/xz.h>
+
+/*
+ * dma_map_ops compatibility matrix used by this module:
+ *   - >= 6.19: use .map_phys/.unmap_phys callbacks
+ *   - <  6.19: use .map_page/.unmap_page and .map_resource/.unmap_resource
+ */
+#if KERNEL_VERSION(6, 19, 0) <= LINUX_VERSION_CODE
+#define AMD_PCIE_FPGA_OVERLAY_HAS_DMA_MAP_PHYS
+#endif
+
+/* Embedded dtbo symbols created by cmd_wrap_S_dtb in scripts/Makefile.lib */
+extern char __dtbo_amd_pcie_fpga_overlay_begin[];
+extern char __dtbo_amd_pcie_fpga_overlay_end[];
+
+/*
+ * DEMONSTRATION OVERLAY: This driver embeds a single reference device tree
+ * overlay (amd_pcie_fpga_overlay.dtso) for the first supported PCI device ID.
+ * This overlay describes one specific PL bitstream variant and will not work
+ * correctly for other firmware images or board designs.
+ *
+ * Production deployments with multiple board variants must instead supply a
+ * board-specific overlay (for example from board firmware) that matches the
+ * PL bitstream, rather than relying on this single embedded overlay.
+ */
+
+#define AMD_PCIE_FPGA_OVERLAY_MAX_IRQS 32
+#define AMD_PCIE_FPGA_OVERLAY_MAX_CLKS 8
+#define AMD_PCIE_FPGA_OVERLAY_DTB_BAR 1
+#define AMD_PCIE_FPGA_OVERLAY_DTB_BAR_OFFSET 0
+#define AMD_PCIE_FPGA_OVERLAY_DTB_MAX_SIZE 0x8000
+#define AMD_PCIE_FPGA_OVERLAY_DTB_OUT_MAX  0x20000
+
+/* AMD FPGA PCIe endpoint device IDs */
+#define PCI_DEVICE_ID_AMD_SCU200		0x5720
+
+/*
+ * Resolve the DMA owner for a device populated under the PL PCIe endpoint.
+ *
+ * The AMD IOMMU translates by the endpoint's PCIe Requester ID, so child DMA
+ * (descriptor rings, buffers) must be issued against the endpoint, not the
+ * intermediate simple-bus platform device. Walk up to the nearest PCI ancestor;
+ * the forwarding dma_map_ops below use this to redirect every DMA-API call.
+ */
+static struct device *amd_pcie_fpga_overlay_dma_owner(struct device *child)
+{
+	struct device *d;
+
+	for (d = child; d; d = d->parent)
+		if (dev_is_pci(d))
+			return d;
+
+	return NULL;
+}
+
+/*
+ * Transparent DMA forwarding for unmodified child drivers.
+ *
+ * Children populated under the PCIe endpoint BAR have no Requester ID and no
+ * IOMMU identity of their own, so with the IOMMU on their DMA falls back to
+ * dma-direct and faults (the hardware translates via the endpoint's RID). A
+ * platform-bus notifier gives each such descendant a dma_map_ops shim that
+ * forwards every DMA-API call to the nearest PCI ancestor, so it runs in the
+ * endpoint's (correct) IOMMU domain. This is the loadable-module equivalent of
+ * the drivers/base/platform.c platform_dma_configure() change; the hardware RID
+ * is unchanged and no IOMMU attach or group change is performed.
+ *
+ * This relies on set_dma_ops()/get_dma_ops(), which are only functional when
+ * the architecture selects CONFIG_ARCH_HAS_DMA_OPS; the driver therefore
+ * depends on ARCH_HAS_DMA_OPS in Kconfig. On arm64 that is only selected with
+ * Xen, so a non-Xen build must instead rely on the in-tree
+ * drivers/base/platform.c platform_dma_configure() path.
+ */
+static void *amd_pcie_fpga_overlay_fwd_alloc(struct device *dev, size_t size,
+					     dma_addr_t *dma, gfp_t gfp,
+					     unsigned long attrs)
+{
+	struct device *m = amd_pcie_fpga_overlay_dma_owner(dev);
+
+	return m ? dma_alloc_attrs(m, size, dma, gfp, attrs) : NULL;
+}
+
+static void amd_pcie_fpga_overlay_fwd_free(struct device *dev, size_t size, void *vaddr,
+					   dma_addr_t dma, unsigned long attrs)
+{
+	struct device *m = amd_pcie_fpga_overlay_dma_owner(dev);
+
+	if (m)
+		dma_free_attrs(m, size, vaddr, dma, attrs);
+}
+
+static struct page *amd_pcie_fpga_overlay_fwd_alloc_pages(struct device *dev, size_t size,
+							  dma_addr_t *dma,
+							  enum dma_data_direction dir,
+							  gfp_t gfp)
+{
+	struct device *m = amd_pcie_fpga_overlay_dma_owner(dev);
+
+	return m ? dma_alloc_pages(m, size, dma, dir, gfp) : NULL;
+}
+
+static void amd_pcie_fpga_overlay_fwd_free_pages(struct device *dev, size_t size,
+						 struct page *page, dma_addr_t dma,
+						 enum dma_data_direction dir)
+{
+	struct device *m = amd_pcie_fpga_overlay_dma_owner(dev);
+
+	if (m)
+		dma_free_pages(m, size, page, dma, dir);
+}
+
+static int amd_pcie_fpga_overlay_fwd_mmap(struct device *dev,
+					  struct vm_area_struct *vma,
+					  void *cpu_addr, dma_addr_t dma,
+					  size_t size,
+					  unsigned long attrs)
+{
+	struct device *m = amd_pcie_fpga_overlay_dma_owner(dev);
+
+	if (!m)
+		return -ENXIO;
+
+	return dma_mmap_attrs(m, vma, cpu_addr, dma, size, attrs);
+}
+
+static int amd_pcie_fpga_overlay_fwd_get_sgtable(struct device *dev, struct sg_table *sgt,
+						 void *cpu_addr,
+						 dma_addr_t dma, size_t size,
+						 unsigned long attrs)
+{
+	struct device *m = amd_pcie_fpga_overlay_dma_owner(dev);
+
+	if (!m)
+		return -ENXIO;
+
+	return dma_get_sgtable_attrs(m, sgt, cpu_addr, dma, size, attrs);
+}
+
+#ifdef AMD_PCIE_FPGA_OVERLAY_HAS_DMA_MAP_PHYS
+static dma_addr_t amd_pcie_fpga_overlay_fwd_map_phys(struct device *dev,
+						     phys_addr_t phys,
+						     size_t size,
+						     enum dma_data_direction dir,
+						     unsigned long attrs)
+{
+	struct device *m = amd_pcie_fpga_overlay_dma_owner(dev);
+
+	if (!m)
+		return DMA_MAPPING_ERROR;
+
+	return dma_map_resource(m, phys, size, dir, attrs);
+}
+
+static void amd_pcie_fpga_overlay_fwd_unmap_phys(struct device *dev,
+						 dma_addr_t dma,
+						 size_t size,
+						 enum dma_data_direction dir,
+						 unsigned long attrs)
+{
+	struct device *m = amd_pcie_fpga_overlay_dma_owner(dev);
+
+	if (m)
+		dma_unmap_resource(m, dma, size, dir, attrs);
+}
+#else
+static dma_addr_t amd_pcie_fpga_overlay_fwd_map_page(struct device *dev, struct page *page,
+						     unsigned long off, size_t size,
+						     enum dma_data_direction dir,
+						     unsigned long attrs)
+{
+	struct device *m = amd_pcie_fpga_overlay_dma_owner(dev);
+
+	if (!m)
+		return DMA_MAPPING_ERROR;
+
+	return dma_map_page_attrs(m, page, off, size, dir, attrs);
+}
+
+static void amd_pcie_fpga_overlay_fwd_unmap_page(struct device *dev,
+						 dma_addr_t dma,
+						 size_t size,
+						 enum dma_data_direction dir,
+						 unsigned long attrs)
+{
+	struct device *m = amd_pcie_fpga_overlay_dma_owner(dev);
+
+	if (m)
+		dma_unmap_page_attrs(m, dma, size, dir, attrs);
+}
+#endif
+
+static int amd_pcie_fpga_overlay_fwd_map_sg(struct device *dev,
+					    struct scatterlist *sg,
+					    int nents,
+					    enum dma_data_direction dir,
+					    unsigned long attrs)
+{
+	struct device *m = amd_pcie_fpga_overlay_dma_owner(dev);
+	int ret;
+
+	if (!m)
+		return -EIO;
+
+	ret = dma_map_sg_attrs(m, sg, nents, dir, attrs);
+
+	return ret ? ret : -EIO;
+}
+
+static void amd_pcie_fpga_overlay_fwd_unmap_sg(struct device *dev,
+					       struct scatterlist *sg,
+					       int nents,
+					       enum dma_data_direction dir,
+					       unsigned long attrs)
+{
+	struct device *m = amd_pcie_fpga_overlay_dma_owner(dev);
+
+	if (m)
+		dma_unmap_sg_attrs(m, sg, nents, dir, attrs);
+}
+
+#ifndef AMD_PCIE_FPGA_OVERLAY_HAS_DMA_MAP_PHYS
+static dma_addr_t amd_pcie_fpga_overlay_fwd_map_resource(struct device *dev,
+							 phys_addr_t phys,
+							 size_t size,
+							 enum dma_data_direction dir,
+							 unsigned long attrs)
+{
+	struct device *m = amd_pcie_fpga_overlay_dma_owner(dev);
+
+	if (!m)
+		return DMA_MAPPING_ERROR;
+
+	return dma_map_resource(m, phys, size, dir, attrs);
+}
+
+static void amd_pcie_fpga_overlay_fwd_unmap_resource(struct device *dev,
+						     dma_addr_t dma,
+						     size_t size,
+						     enum dma_data_direction dir,
+						     unsigned long attrs)
+{
+	struct device *m = amd_pcie_fpga_overlay_dma_owner(dev);
+
+	if (m)
+		dma_unmap_resource(m, dma, size, dir, attrs);
+}
+#endif
+
+static void amd_pcie_fpga_overlay_fwd_sync_single_for_cpu(struct device *dev,
+							  dma_addr_t dma,
+							  size_t size,
+							  enum dma_data_direction dir)
+{
+	struct device *m = amd_pcie_fpga_overlay_dma_owner(dev);
+
+	if (m)
+		dma_sync_single_for_cpu(m, dma, size, dir);
+}
+
+static void amd_pcie_fpga_overlay_fwd_sync_single_for_device(struct device *dev,
+							     dma_addr_t dma,
+							     size_t size,
+							     enum dma_data_direction dir)
+{
+	struct device *m = amd_pcie_fpga_overlay_dma_owner(dev);
+
+	if (m)
+		dma_sync_single_for_device(m, dma, size, dir);
+}
+
+static void amd_pcie_fpga_overlay_fwd_sync_sg_for_cpu(struct device *dev,
+						      struct scatterlist *sg,
+						      int nents,
+						      enum dma_data_direction dir)
+{
+	struct device *m = amd_pcie_fpga_overlay_dma_owner(dev);
+
+	if (m)
+		dma_sync_sg_for_cpu(m, sg, nents, dir);
+}
+
+static void amd_pcie_fpga_overlay_fwd_sync_sg_for_device(struct device *dev,
+							 struct scatterlist *sg,
+							 int nents,
+							 enum dma_data_direction dir)
+{
+	struct device *m = amd_pcie_fpga_overlay_dma_owner(dev);
+
+	if (m)
+		dma_sync_sg_for_device(m, sg, nents, dir);
+}
+
+static u64 amd_pcie_fpga_overlay_fwd_get_required_mask(struct device *dev)
+{
+	struct device *m = amd_pcie_fpga_overlay_dma_owner(dev);
+
+	return m ? dma_get_required_mask(m) : DMA_BIT_MASK(32);
+}
+
+static size_t amd_pcie_fpga_overlay_fwd_max_mapping_size(struct device *dev)
+{
+	struct device *m = amd_pcie_fpga_overlay_dma_owner(dev);
+
+	return m ? dma_max_mapping_size(m) : SIZE_MAX;
+}
+
+/*
+ * Complete forwarding op set so that any unmodified child driver class works:
+ *   - alloc/free + alloc_pages/free_pages : coherent rings and NIC page_pool
+ *   - map_page/unmap_page + map_sg/unmap_sg : streaming DMA (engines, NIC)
+ *   - map_resource/unmap_resource : peer/MMIO targets (video peer-BAR)
+ *   - mmap/get_sgtable : userspace mmap + DMABUF/V4L2 (video, else -ENXIO)
+ *   - sync_single/sg_for_{cpu,device} : bounce/non-coherent safety (NIC)
+ *   - get_required_mask/max_mapping_size : honour the endpoint's limits
+ * .dma_supported is left NULL (core defaults to supported) and
+ * .opt_mapping_size takes no device, so neither can be forwarded per-owner.
+ */
+static const struct dma_map_ops amd_pcie_fpga_overlay_fwd_dma_ops = {
+	.alloc			= amd_pcie_fpga_overlay_fwd_alloc,
+	.free			= amd_pcie_fpga_overlay_fwd_free,
+	.alloc_pages_op		= amd_pcie_fpga_overlay_fwd_alloc_pages,
+	.free_pages		= amd_pcie_fpga_overlay_fwd_free_pages,
+	.mmap			= amd_pcie_fpga_overlay_fwd_mmap,
+	.get_sgtable		= amd_pcie_fpga_overlay_fwd_get_sgtable,
+#ifdef AMD_PCIE_FPGA_OVERLAY_HAS_DMA_MAP_PHYS
+	.map_phys		= amd_pcie_fpga_overlay_fwd_map_phys,
+	.unmap_phys		= amd_pcie_fpga_overlay_fwd_unmap_phys,
+#else
+	.map_page		= amd_pcie_fpga_overlay_fwd_map_page,
+	.unmap_page		= amd_pcie_fpga_overlay_fwd_unmap_page,
+	.map_resource		= amd_pcie_fpga_overlay_fwd_map_resource,
+	.unmap_resource		= amd_pcie_fpga_overlay_fwd_unmap_resource,
+#endif
+	.map_sg			= amd_pcie_fpga_overlay_fwd_map_sg,
+	.unmap_sg		= amd_pcie_fpga_overlay_fwd_unmap_sg,
+	.sync_single_for_cpu	= amd_pcie_fpga_overlay_fwd_sync_single_for_cpu,
+	.sync_single_for_device	= amd_pcie_fpga_overlay_fwd_sync_single_for_device,
+	.sync_sg_for_cpu	= amd_pcie_fpga_overlay_fwd_sync_sg_for_cpu,
+	.sync_sg_for_device	= amd_pcie_fpga_overlay_fwd_sync_sg_for_device,
+	.get_required_mask	= amd_pcie_fpga_overlay_fwd_get_required_mask,
+	.max_mapping_size	= amd_pcie_fpga_overlay_fwd_max_mapping_size,
+};
+
+/* PCI IDs of the endpoints this driver owns; defined at the bottom of file. */
+static const struct pci_device_id amd_pcie_fpga_overlay_pci_ids[];
+
+/*
+ * Fires once per device just before its driver binds (after the core has run
+ * dma_configure, so we override the resulting direct ops). We only touch
+ * descendants of one of OUR PCIe endpoints that have no IOMMU identity of their
+ * own; the endpoint match (via the driver's id_table) keeps us from shimming
+ * unrelated platform-under-PCI devices elsewhere in the system.
+ */
+static int amd_pcie_fpga_overlay_dma_notify(struct notifier_block *nb, unsigned long action,
+					    void *data)
+{
+	struct device *dev = data;
+	struct device *owner;
+
+	/*
+	 * On unbind, drop the forwarding ops we installed. The overlay children
+	 * are normally destroyed wholesale by of_platform_depopulate(), but this
+	 * keeps things correct if a child is unbound and rebound in place (the
+	 * core re-runs dma_configure and our BIND_DRIVER branch re-installs).
+	 */
+	if (action == BUS_NOTIFY_UNBOUND_DRIVER) {
+		if (get_dma_ops(dev) == &amd_pcie_fpga_overlay_fwd_dma_ops)
+			set_dma_ops(dev, NULL);
+		return NOTIFY_OK;
+	}
+
+	if (action != BUS_NOTIFY_BIND_DRIVER)
+		return NOTIFY_DONE;
+
+	if (device_iommu_mapped(dev))
+		return NOTIFY_DONE;
+
+	owner = amd_pcie_fpga_overlay_dma_owner(dev);
+	if (!owner || owner == dev)
+		return NOTIFY_DONE;
+
+	/* Only forward for descendants of an endpoint this driver binds. */
+	if (!pci_match_id(amd_pcie_fpga_overlay_pci_ids, to_pci_dev(owner)))
+		return NOTIFY_DONE;
+
+	set_dma_ops(dev, &amd_pcie_fpga_overlay_fwd_dma_ops);
+	if (!dev->dma_mask)
+		dev->dma_mask = &dev->coherent_dma_mask;
+	*dev->dma_mask = dma_get_mask(owner);
+	dev->coherent_dma_mask = owner->coherent_dma_mask;
+	dev->bus_dma_limit = owner->bus_dma_limit;
+	dev_dbg(dev, "DMA forwarded to %s\n", dev_name(owner));
+	return NOTIFY_OK;
+}
+
+static struct notifier_block amd_pcie_fpga_overlay_dma_nb = {
+	.notifier_call = amd_pcie_fpga_overlay_dma_notify,
+};
+
+/* Refcount for notifier registration (supports multiple endpoints) */
+static atomic_t amd_pcie_fpga_overlay_dma_nb_refcount = ATOMIC_INIT(0);
+
+static void amd_pcie_fpga_overlay_dma_forward_register(void)
+{
+	/* Register notifier on first endpoint; subsequent endpoints increment refcount */
+	if (atomic_inc_return(&amd_pcie_fpga_overlay_dma_nb_refcount) == 1)
+		bus_register_notifier(&platform_bus_type, &amd_pcie_fpga_overlay_dma_nb);
+}
+
+static void amd_pcie_fpga_overlay_dma_forward_unregister(void)
+{
+	/* Unregister notifier only when last endpoint is removed */
+	if (atomic_dec_and_test(&amd_pcie_fpga_overlay_dma_nb_refcount))
+		bus_unregister_notifier(&platform_bus_type, &amd_pcie_fpga_overlay_dma_nb);
+}
+
+struct amd_pcie_fpga_overlay_irq {
+	struct amd_pcie_fpga_overlay_state *state;
+	unsigned int hwirq;
+	int linux_irq;
+	bool requested;
+};
+
+struct amd_pcie_fpga_overlay_clk {
+	struct clk_hw *hw;
+	struct device_node *node;
+};
+
+struct amd_pcie_fpga_overlay_state {
+	int ovcs_embedded;
+	struct pci_dev *pdev;
+	void __iomem *bar1;
+	resource_size_t bar1_len;
+	bool dma_fwd_registered; /* Track if THIS endpoint registered DMA forwarder */
+	struct irq_domain *irq_domain;
+	int num_irqs;
+	bool irq_enabled;
+	int num_clks;
+	struct amd_pcie_fpga_overlay_clk clks[AMD_PCIE_FPGA_OVERLAY_MAX_CLKS];
+	struct amd_pcie_fpga_overlay_irq irqs[AMD_PCIE_FPGA_OVERLAY_MAX_IRQS];
+};
+
+/*
+ * Verbose debug logging via dev_dbg() - gated by CONFIG_DYNAMIC_DEBUG at runtime.
+ * Enable with: echo "file amd_pcie_fpga_overlay.c +p" > /proc/dynamic_debug/control
+ */
+
+static int amd_pcie_fpga_overlay_irq_domain_map(struct irq_domain *d,
+						unsigned int virq,
+						irq_hw_number_t hw)
+{
+	irq_set_chip_and_handler(virq, &dummy_irq_chip, handle_simple_irq);
+	return 0;
+}
+
+static const struct irq_domain_ops amd_pcie_fpga_overlay_irq_domain_ops = {
+	.map = amd_pcie_fpga_overlay_irq_domain_map,
+	.xlate = irq_domain_xlate_onecell,
+};
+
+static irqreturn_t amd_pcie_fpga_overlay_irq_handler(int irq, void *data)
+{
+	struct amd_pcie_fpga_overlay_irq *entry = data;
+	struct amd_pcie_fpga_overlay_state *state = entry->state;
+	int ret;
+
+	dev_dbg(&state->pdev->dev,
+		"irq handler entry: linux_irq=%d hwirq=%u\n",
+		irq, entry->hwirq);
+	ret = generic_handle_domain_irq(state->irq_domain, entry->hwirq);
+	dev_dbg(&state->pdev->dev,
+		"irq handler exit: hwirq=%u generic_handle_domain_irq ret=%d\n",
+		entry->hwirq, ret);
+	return ret ? IRQ_NONE : IRQ_HANDLED;
+}
+
+static int amd_pcie_fpga_overlay_enable_irq(struct amd_pcie_fpga_overlay_state *state)
+{
+	int flags = PCI_IRQ_MSIX;
+	const struct irq_domain_ops *domain_ops;
+	struct pci_dev *pdev = state->pdev;
+	struct fwnode_handle *fwnode;
+	int ret, i;
+
+	domain_ops = &amd_pcie_fpga_overlay_irq_domain_ops;
+	fwnode = dev_fwnode(&pdev->dev);
+	if (!fwnode)
+		return -ENODEV;
+
+	ret = pci_alloc_irq_vectors(pdev, 1, AMD_PCIE_FPGA_OVERLAY_MAX_IRQS, flags);
+	dev_dbg(&state->pdev->dev, "pci_alloc_irq_vectors(min=1 max=%d flags=0x%x) ret=%d\n",
+		AMD_PCIE_FPGA_OVERLAY_MAX_IRQS, flags, ret);
+	if (ret < 0)
+		return ret;
+
+	state->num_irqs = ret;
+	state->irq_domain = irq_domain_create_linear(fwnode, state->num_irqs,
+						     domain_ops, state);
+	if (!state->irq_domain) {
+		ret = -ENOMEM;
+		goto err_free_vectors;
+	}
+	dev_dbg(&state->pdev->dev, "created irq_domain size=%d\n",
+		state->num_irqs);
+
+	dev_dbg(&state->pdev->dev,
+		"irq mode after alloc: msi_enabled=%d msix_enabled=%d vectors=%d\n",
+		pci_dev_msi_enabled(pdev), pdev->msix_enabled, state->num_irqs);
+
+	for (ret = 0; ret < state->num_irqs; ret++) {
+		dev_dbg(&pdev->dev, "vector[%d] linux_irq=%d\n",
+			ret, pci_irq_vector(pdev, ret));
+	}
+
+	for (i = 0; i < state->num_irqs; i++) {
+		struct amd_pcie_fpga_overlay_irq *entry = &state->irqs[i];
+
+		entry->state = state;
+		entry->hwirq = i;
+		entry->linux_irq = pci_irq_vector(pdev, i);
+		entry->requested = false;
+
+		if (request_irq(entry->linux_irq, amd_pcie_fpga_overlay_irq_handler,
+				0, pci_name(pdev), entry)) {
+			dev_dbg(&state->pdev->dev,
+				"request_irq(vector%d=%d) failed\n",
+				i, entry->linux_irq);
+			ret = -EBUSY;
+			goto err_free_requested_irqs;
+		}
+
+		entry->requested = true;
+		dev_dbg(&state->pdev->dev,
+			"request_irq(vector%d=%d) ret=0\n",
+			i, entry->linux_irq);
+	}
+
+	state->irq_enabled = true;
+	dev_dbg(&pdev->dev,
+		"allocated %d IRQ vector(s), using vector0=%d\n",
+		state->num_irqs, state->irqs[0].linux_irq);
+
+	return 0;
+
+err_free_requested_irqs:
+	/* Unwind: free all IRQs that were successfully requested (0..i-1) */
+	while (--i >= 0) {
+		if (state->irqs[i].requested)
+			free_irq(state->irqs[i].linux_irq, &state->irqs[i]);
+		state->irqs[i].requested = false;
+	}
+	dev_dbg(&state->pdev->dev, "irq setup failed: ret=%d\n", ret);
+	irq_domain_remove(state->irq_domain);
+	state->irq_domain = NULL;
+err_free_vectors:
+	pci_free_irq_vectors(pdev);
+	state->num_irqs = 0;
+	return ret;
+}
+
+static void amd_pcie_fpga_overlay_disable_irq(struct amd_pcie_fpga_overlay_state *state)
+{
+	int i;
+
+	if (!state->irq_enabled)
+		return;
+
+	dev_dbg(&state->pdev->dev,
+		"disable irq: vectors=%d\n", state->num_irqs);
+
+	for (i = state->num_irqs - 1; i >= 0; i--) {
+		if (state->irqs[i].requested)
+			free_irq(state->irqs[i].linux_irq,
+				 &state->irqs[i]);
+		state->irqs[i].requested = false;
+		irq_dispose_mapping(irq_find_mapping(state->irq_domain, i));
+	}
+	pci_free_irq_vectors(state->pdev);
+	irq_domain_remove(state->irq_domain);
+	state->irq_domain = NULL;
+	state->num_irqs = 0;
+	state->irq_enabled = false;
+}
+
+static int amd_pcie_fpga_overlay_apply_fdt(struct amd_pcie_fpga_overlay_state *state,
+					   void *dtbo_start, size_t dtbo_size,
+					   int *ovcs_id)
+{
+	struct device_node *target;
+	int id = -1;
+	int ret;
+
+	target = dev_of_node(&state->pdev->dev);
+	if (!target)
+		return -ENODEV;
+
+	ret = of_overlay_fdt_apply(dtbo_start, dtbo_size, &id, target);
+	dev_dbg(&state->pdev->dev,
+		"of_overlay_fdt_apply(size=%zu) ret=%d ovcs_id=%d\n",
+			dtbo_size, ret, id);
+	if (ret) {
+		dev_err(&state->pdev->dev, "of_overlay_fdt_apply(size=%zu) failed: %d\n",
+			dtbo_size, ret);
+		return ret;
+	}
+
+	/* Only record the id on success; a failed apply leaves it as 0. */
+	*ovcs_id = id;
+	return 0;
+}
+
+static int amd_pcie_fpga_overlay_apply_embedded(struct amd_pcie_fpga_overlay_state *state)
+{
+	size_t dtbo_size = __dtbo_amd_pcie_fpga_overlay_end - __dtbo_amd_pcie_fpga_overlay_begin;
+	void *dtbo_start = __dtbo_amd_pcie_fpga_overlay_begin;
+
+	return amd_pcie_fpga_overlay_apply_fdt(state, dtbo_start, dtbo_size,
+					 &state->ovcs_embedded);
+}
+
+/*
+ * Load a raw (uncompressed) flattened DTBO directly from the BRAM window.
+ *
+ * The first bytes in BRAM are expected to be the FDT magic; the blob length is
+ * self-described by the header's totalsize. Returns -ENOENT when the window
+ * does not start with an FDT so the caller can try other sources.
+ */
+static int amd_pcie_fpga_overlay_apply_bram_uncompressed(struct amd_pcie_fpga_overlay_state *state)
+{
+	struct device *dev = &state->pdev->dev;
+	struct fdt_header hdr;
+	void __iomem *dtb_addr;
+	void *dtbo_buf;
+	size_t dtbo_size;
+
+	if (!state->bar1)
+		return -ENODEV;
+
+	if (state->bar1_len < AMD_PCIE_FPGA_OVERLAY_DTB_BAR_OFFSET + sizeof(hdr)) {
+		dev_warn(dev, "BAR1 too small (%pa) for an FDT header\n",
+			 &state->bar1_len);
+		return -EINVAL;
+	}
+
+	dtb_addr = state->bar1 + AMD_PCIE_FPGA_OVERLAY_DTB_BAR_OFFSET;
+	memcpy_fromio(&hdr, dtb_addr, sizeof(hdr));
+
+	if (fdt_magic(&hdr) != FDT_MAGIC)
+		return -ENOENT;
+
+	dtbo_size = fdt_totalsize(&hdr);
+	if (!dtbo_size || dtbo_size > AMD_PCIE_FPGA_OVERLAY_DTB_MAX_SIZE) {
+		dev_warn(dev, "BAR1 DTBO has invalid size %zu (max %u)\n",
+			 dtbo_size, AMD_PCIE_FPGA_OVERLAY_DTB_MAX_SIZE);
+		return -EINVAL;
+	}
+
+	if (AMD_PCIE_FPGA_OVERLAY_DTB_BAR_OFFSET + dtbo_size > state->bar1_len) {
+		dev_warn(dev, "BAR1 DTBO size %zu exceeds BAR1 length %pa\n",
+			 dtbo_size, &state->bar1_len);
+		return -EINVAL;
+	}
+
+	dtbo_buf = devm_kmalloc(dev, dtbo_size, GFP_KERNEL);
+	if (!dtbo_buf)
+		return -ENOMEM;
+
+	memcpy_fromio(dtbo_buf, dtb_addr, dtbo_size);
+	if (fdt_magic(dtbo_buf) != FDT_MAGIC) {
+		dev_warn(dev, "BAR1 DTBO magic changed while copying\n");
+		return -EINVAL;
+	}
+
+	dev_info(dev, "loaded uncompressed DTBO from BAR1 BRAM (%zu bytes)\n",
+		 dtbo_size);
+	return amd_pcie_fpga_overlay_apply_fdt(state, dtbo_buf, dtbo_size,
+					 &state->ovcs_embedded);
+}
+
+/* xz stream header magic (.xz format): 0xFD '7' 'z' 'X' 'Z' 0x00. */
+static const u8 amd_pcie_fpga_overlay_xz_magic[6] = {
+	0xfd, '7', 'z', 'X', 'Z', 0x00
+};
+
+/*
+ * Load an xz-compressed DTBO from the BRAM window.
+ *
+ * xz is decoded via the kernel's exported xz_dec API (available to modules,
+ * unlike the __init-only decompress_method() helpers), so this builds as an
+ * out-of-tree module. The whole BRAM window (capped at DTB_MAX_SIZE) is copied
+ * to RAM and decoded single-shot into an output buffer; the decompressed size
+ * is then recovered from the resulting FDT header. Returns -ENOENT when the
+ * window does not start with the xz magic so the caller can try other sources.
+ */
+static int amd_pcie_fpga_overlay_apply_bram_compressed(struct amd_pcie_fpga_overlay_state *state)
+{
+	struct device *dev = &state->pdev->dev;
+	struct xz_dec *xz_dec;
+	struct xz_buf xzb = { };
+	void __iomem *dtb_addr;
+	u8 magic[sizeof(amd_pcie_fpga_overlay_xz_magic)];
+	void *in_buf, *out_buf;
+	size_t in_len, out_size;
+	enum xz_ret xzret;
+	int ret;
+
+	if (!state->bar1)
+		return -ENODEV;
+
+	if (state->bar1_len < AMD_PCIE_FPGA_OVERLAY_DTB_BAR_OFFSET + sizeof(magic)) {
+		dev_warn(dev, "BAR1 too small (%pa) for an xz header\n",
+			 &state->bar1_len);
+		return -EINVAL;
+	}
+
+	dtb_addr = state->bar1 + AMD_PCIE_FPGA_OVERLAY_DTB_BAR_OFFSET;
+
+	/* Sniff the xz magic from the first bytes in BRAM. */
+	memcpy_fromio(magic, dtb_addr, sizeof(magic));
+	if (memcmp(magic, amd_pcie_fpga_overlay_xz_magic, sizeof(magic)))
+		return -ENOENT;
+
+	/* Copy the compressed window out of MMIO into RAM for decompression. */
+	in_len = min_t(size_t,
+		       state->bar1_len - AMD_PCIE_FPGA_OVERLAY_DTB_BAR_OFFSET,
+		       AMD_PCIE_FPGA_OVERLAY_DTB_MAX_SIZE);
+	in_buf = devm_kmalloc(dev, in_len, GFP_KERNEL);
+	if (!in_buf)
+		return -ENOMEM;
+	memcpy_fromio(in_buf, dtb_addr, in_len);
+
+	out_buf = devm_kmalloc(dev, AMD_PCIE_FPGA_OVERLAY_DTB_OUT_MAX, GFP_KERNEL);
+	if (!out_buf) {
+		ret = -ENOMEM;
+		goto out_free_in;
+	}
+
+	/*
+	 * XZ_SINGLE: whole input and output are buffered here, so decode in one
+	 * call. dict_max bounds the LZMA2 dictionary at the output cap.
+	 */
+	xz_dec = xz_dec_init(XZ_SINGLE, AMD_PCIE_FPGA_OVERLAY_DTB_OUT_MAX);
+	if (!xz_dec) {
+		ret = -ENOMEM;
+		goto out_free_out;
+	}
+
+	xzb.in = in_buf;
+	xzb.in_pos = 0;
+	xzb.in_size = in_len;
+	xzb.out = out_buf;
+	xzb.out_pos = 0;
+	xzb.out_size = AMD_PCIE_FPGA_OVERLAY_DTB_OUT_MAX;
+
+	xzret = xz_dec_run(xz_dec, &xzb);
+	xz_dec_end(xz_dec);
+	if (xzret != XZ_STREAM_END) {
+		dev_warn(dev, "BAR1 xz DTBO decompression failed: xz ret=%d\n",
+			 xzret);
+		ret = -EINVAL;
+		goto out_free_out;
+	}
+
+	/* Recover the real DTBO length from the decompressed FDT header. */
+	if (fdt_magic(out_buf) != FDT_MAGIC) {
+		dev_warn(dev, "BAR1 xz payload is not an FDT\n");
+		ret = -EINVAL;
+		goto out_free_out;
+	}
+
+	out_size = fdt_totalsize(out_buf);
+	if (!out_size || out_size > AMD_PCIE_FPGA_OVERLAY_DTB_OUT_MAX) {
+		dev_warn(dev, "BAR1 xz DTBO has invalid size %zu (max %u)\n",
+			 out_size, AMD_PCIE_FPGA_OVERLAY_DTB_OUT_MAX);
+		ret = -EINVAL;
+		goto out_free_out;
+	}
+
+	dev_info(dev, "loaded xz-compressed DTBO from BAR1 BRAM (%zu -> %zu bytes)\n",
+		 xzb.in_pos, out_size);
+
+	ret = amd_pcie_fpga_overlay_apply_fdt(state, out_buf, out_size,
+					      &state->ovcs_embedded);
+
+out_free_out:
+	devm_kfree(dev, out_buf);
+out_free_in:
+	devm_kfree(dev, in_buf);
+	return ret;
+}
+
+/*
+ * Apply a DTBO sourced from the FPGA Config BRAM.
+ *
+ * Preference order, matching the feature requirement:
+ *   1. xz-compressed DTBO in BRAM
+ *   2. uncompressed DTBO in BRAM
+ * If neither is present/valid the caller falls back to the embedded DTBO.
+ */
+static int amd_pcie_fpga_overlay_apply_bram_dtbo(struct amd_pcie_fpga_overlay_state *state)
+{
+	int ret;
+
+	ret = amd_pcie_fpga_overlay_apply_bram_compressed(state);
+	if (ret != -ENOENT)
+		return ret;
+
+	return amd_pcie_fpga_overlay_apply_bram_uncompressed(state);
+}
+
+static int amd_pcie_fpga_overlay_populate(struct amd_pcie_fpga_overlay_state *state)
+{
+	struct device_node *node;
+	int ret;
+
+	node = dev_of_node(&state->pdev->dev);
+	if (!node)
+		return -ENODEV;
+
+	ret = of_platform_default_populate(node, NULL, &state->pdev->dev);
+	dev_dbg(&state->pdev->dev, "of_platform_default_populate ret=%d\n", ret);
+
+	return ret;
+}
+
+static void amd_pcie_fpga_overlay_unregister_clocks(struct amd_pcie_fpga_overlay_state *state)
+{
+	int i;
+
+	for (i = state->num_clks - 1; i >= 0; i--) {
+		of_clk_del_provider(state->clks[i].node);
+		clk_hw_unregister_fixed_rate(state->clks[i].hw);
+		of_node_put(state->clks[i].node);
+		state->clks[i].hw = NULL;
+		state->clks[i].node = NULL;
+	}
+	state->num_clks = 0;
+}
+
+/*
+ * Register the overlay's fixed-rate clock providers from the driver so their
+ * lifetime is owned here. On teardown they are unregistered (in unwind) only
+ * after every consumer device has been removed, which enforces the
+ * provider-after-consumer ordering without relying on DTS node order.
+ */
+static int amd_pcie_fpga_overlay_register_clocks(struct amd_pcie_fpga_overlay_state *state)
+{
+	struct device *dev = &state->pdev->dev;
+	struct device_node *bus, *child;
+	int ret;
+
+	bus = of_node_get(dev_of_node(dev));
+	if (!bus)
+		return -ENODEV;
+
+	for_each_child_of_node(bus, child) {
+		struct clk_hw *hw;
+		const char *name;
+		u32 rate;
+
+		if (!of_property_present(child, "#clock-cells") ||
+		    of_property_read_u32(child, "clock-frequency", &rate))
+			continue;
+
+		if (state->num_clks >= AMD_PCIE_FPGA_OVERLAY_MAX_CLKS) {
+			dev_warn(dev, "too many fixed clocks, ignoring %pOFn\n",
+				 child);
+			continue;
+		}
+
+		name = devm_kasprintf(dev, GFP_KERNEL, "%s-%pOFn",
+				      pci_name(state->pdev), child);
+		if (!name) {
+			ret = -ENOMEM;
+			goto err;
+		}
+
+		hw = clk_hw_register_fixed_rate(dev, name, NULL, 0, rate);
+		if (IS_ERR(hw)) {
+			ret = PTR_ERR(hw);
+			goto err;
+		}
+
+		ret = of_clk_add_hw_provider(child, of_clk_hw_simple_get, hw);
+		if (ret) {
+			clk_hw_unregister_fixed_rate(hw);
+			goto err;
+		}
+
+		state->clks[state->num_clks].hw = hw;
+		state->clks[state->num_clks].node = of_node_get(child);
+		state->num_clks++;
+	}
+
+	of_node_put(bus);
+	return 0;
+
+err:
+	of_node_put(child);
+	of_node_put(bus);
+	amd_pcie_fpga_overlay_unregister_clocks(state);
+	return ret;
+}
+
+static void amd_pcie_fpga_overlay_unwind(struct amd_pcie_fpga_overlay_state *state)
+{
+	dev_dbg(&state->pdev->dev, "unwind start\n");
+	of_platform_depopulate(&state->pdev->dev);
+	amd_pcie_fpga_overlay_unregister_clocks(state);
+
+	if (state->ovcs_embedded >= 0) {
+		dev_dbg(&state->pdev->dev, "remove embedded overlay ovcs_id=%d\n",
+			state->ovcs_embedded);
+		of_overlay_remove(&state->ovcs_embedded);
+		state->ovcs_embedded = -1;
+	}
+	dev_dbg(&state->pdev->dev, "unwind done\n");
+}
+
+static int amd_pcie_fpga_overlay_probe(struct pci_dev *pdev,
+				       const struct pci_device_id *id)
+{
+	struct amd_pcie_fpga_overlay_state *state;
+	int ret;
+
+	ret = pcim_enable_device(pdev);
+	if (ret)
+		return ret;
+
+	pci_set_master(pdev);
+
+	state = devm_kzalloc(&pdev->dev, sizeof(*state), GFP_KERNEL);
+	if (!state)
+		return -ENOMEM;
+
+	state->ovcs_embedded = -1;
+	state->pdev = pdev;
+	pci_set_drvdata(pdev, state);
+
+	dev_dbg(&pdev->dev, "probe for %04x:%04x fn=%u\n",
+		pdev->vendor, pdev->device, PCI_FUNC(pdev->devfn));
+
+	/*
+	 * Keep overlay application on function 0 for now. Other functions are
+	 * intentionally bound as first-level PCI placeholders.
+	 */
+	if (PCI_FUNC(pdev->devfn) != 0) {
+		dev_dbg(&pdev->dev, "secondary function, skipping overlay apply\n");
+		return 0;
+	}
+
+	state->bar1_len = pci_resource_len(pdev, AMD_PCIE_FPGA_OVERLAY_DTB_BAR);
+	if (state->bar1_len) {
+		state->bar1 = pci_iomap(pdev, AMD_PCIE_FPGA_OVERLAY_DTB_BAR, 0);
+		if (!state->bar1)
+			dev_warn(&pdev->dev, "failed to iomap BAR1, using embedded DTBO fallback\n");
+	}
+
+	/* Set DMA mask: try 64-bit first, fall back to 32-bit */
+	ret = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(64));
+	if (ret) {
+		ret = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));
+		if (ret) {
+			dev_err(&pdev->dev, "No suitable DMA possible.\n");
+			goto err_unwind;
+		}
+		dev_dbg(&pdev->dev, "Using 32-bit DMA mask.\n");
+	} else {
+		dev_dbg(&pdev->dev, "Using 64-bit DMA mask.\n");
+	}
+
+	ret = amd_pcie_fpga_overlay_enable_irq(state);
+	if (ret) {
+		dev_err(&pdev->dev, "failed to allocate MSI-X vector: %d\n",
+			ret);
+		goto err_unwind;
+	}
+
+	/*
+	 * Prefer BRAM DTBO when present and valid; otherwise use embedded DTBO.
+	 */
+	ret = amd_pcie_fpga_overlay_apply_bram_dtbo(state);
+	if (ret) {
+		switch (ret) {
+		case -ENOENT:
+		case -ENODEV:
+			dev_info(&pdev->dev, "no DTBO in BAR1 BRAM (%d), using embedded DTBO\n",
+				 ret);
+			break;
+		case -EINVAL:
+			dev_warn(&pdev->dev, "BAR1 BRAM DTBO is malformed (%d), using embedded DTBO\n",
+				 ret);
+			break;
+		case -ENOMEM:
+			dev_err(&pdev->dev, "out of memory loading BAR1 BRAM DTBO, using embedded DTBO\n");
+			break;
+		default:
+			dev_warn(&pdev->dev, "applying BAR1 BRAM DTBO failed (%d), using embedded DTBO\n",
+				 ret);
+			break;
+		}
+		ret = amd_pcie_fpga_overlay_apply_embedded(state);
+		if (ret)
+			goto err_unwind;
+	}
+
+	ret = amd_pcie_fpga_overlay_register_clocks(state);
+	if (ret)
+		goto err_unwind;
+
+	/*
+	 * Install the DMA-forward notifier before populating children so that
+	 * each descendant gets the forwarding dma_map_ops before its driver
+	 * binds and allocates DMA buffers.
+	 */
+	amd_pcie_fpga_overlay_dma_forward_register();
+	state->dma_fwd_registered = true;
+
+	ret = amd_pcie_fpga_overlay_populate(state);
+	if (ret)
+		goto err_unwind;
+
+	dev_dbg(&pdev->dev, "overlay applied and populated\n");
+	return 0;
+
+err_unwind:
+	/*
+	 * Remove child devices first so their drivers can quiesce DMA while
+	 * bus mastering is still enabled; only then clear bus mastering.
+	 */
+	amd_pcie_fpga_overlay_unwind(state);
+	pci_clear_master(pdev);
+	if (state->bar1) {
+		pci_iounmap(pdev, state->bar1);
+		state->bar1 = NULL;
+	}
+	/* Only unregister if THIS endpoint actually registered */
+	if (state->dma_fwd_registered) {
+		amd_pcie_fpga_overlay_dma_forward_unregister();
+		state->dma_fwd_registered = false;
+	}
+	amd_pcie_fpga_overlay_disable_irq(state);
+	return ret;
+}
+
+static void amd_pcie_fpga_overlay_remove(struct pci_dev *pdev)
+{
+	struct amd_pcie_fpga_overlay_state *state = pci_get_drvdata(pdev);
+
+	if (PCI_FUNC(pdev->devfn) == 0) {
+		/*
+		 * Depopulate children before dropping the DMA-forward notifier
+		 * so it still sees their UNBOUND_DRIVER events.
+		 */
+		amd_pcie_fpga_overlay_unwind(state);
+		/* Only unregister if THIS endpoint actually registered */
+		if (state->dma_fwd_registered) {
+			amd_pcie_fpga_overlay_dma_forward_unregister();
+			state->dma_fwd_registered = false;
+		}
+		if (state->bar1) {
+			pci_iounmap(pdev, state->bar1);
+			state->bar1 = NULL;
+		}
+	}
+
+	amd_pcie_fpga_overlay_disable_irq(state);
+	dev_dbg(&pdev->dev, "remove\n");
+}
+
+static const struct pci_device_id amd_pcie_fpga_overlay_pci_ids[] = {
+	{ PCI_DEVICE(PCI_VENDOR_ID_XILINX, PCI_DEVICE_ID_AMD_SCU200) },
+	{ }
+};
+MODULE_DEVICE_TABLE(pci, amd_pcie_fpga_overlay_pci_ids);
+
+static struct pci_driver amd_pcie_fpga_overlay_driver = {
+	.name = "amd-pcie-fpga-overlay",
+	.id_table = amd_pcie_fpga_overlay_pci_ids,
+	.probe = amd_pcie_fpga_overlay_probe,
+	.remove = amd_pcie_fpga_overlay_remove,
+};
+module_pci_driver(amd_pcie_fpga_overlay_driver);
+
+MODULE_AUTHOR("Thippeswamy Havalige <thippeswamy.havalige@amd.com>");
+MODULE_DESCRIPTION("PCI driver to apply a PCI overlay and populate child nodes");
+MODULE_LICENSE("GPL");
diff --git a/drivers/misc/amd_pcie_fpga_overlay.dtso b/drivers/misc/amd_pcie_fpga_overlay.dtso
new file mode 100644
index 000000000000..181fe48d2189
--- /dev/null
+++ b/drivers/misc/amd_pcie_fpga_overlay.dtso
@@ -0,0 +1,433 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (C) 2026 Advanced Micro Devices, Inc. */
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/gpio/gpio.h>
+
+/*
+ * DEMONSTRATION OVERLAY: This file is embedded in amd-pcie-fpga-overlay.ko
+ * as a reference example for a Xilinx QDMA + Versal configuration.
+ *
+ * IMPORTANT FOR PRODUCTION: This overlay is specific to ONE firmware image
+ * variant and will not work correctly for other board configurations or
+ * PL bitstream versions. Production deployments MUST replace this with
+ * board-specific device tree overlays:
+ *
+ *   - Load from firmware (fw_loader, FW_UPLOAD)
+ *   - Load from embedded config_info_bram (see config_info_bram node)
+ *   - Supply via device tree (fallback)
+ *
+ * This demo overlay describes:
+ *   - QDMA endpoint MMIO aperture (PF0 BAR1, 128 MiB)
+ *   - Xilinx peripheral set (UART, I2C, CAN, Ethernet MAC+DMA)
+ *   - Fixed clock trees (100 MHz AXI, 40 MHz CAN)
+ *   - MSI-X interrupt routing (32 vectors, QDMA usr_irq path)
+ *
+ * The overlay target is the endpoint's OF node (created at PCI enumeration).
+ * Child devices inherit interrupt and address translation from their parent.
+ *
+ * Address translation:
+ *   - AXI MMIO addresses from the PL bitstream are used directly as the
+ *     child-bus address; parent `ranges` maps the 0x4000_0000 AXI window
+ *     to the PF0 BAR1 aperture (BAR1 offset = AXI address - 0x4000_0000)
+ *
+ * Interrupt mapping (32 MSI-X vectors, delivered via linear irq_domain):
+ *   Vector  0: canfd_0                     Vector  1: canfd_1
+ *   Vector  2: rs485                       Vector  3: a2b_i2c
+ *   Vector  7: fpga_i2c
+ *   Vector  8: axi_ethernet_0 (interrupt)  Vector  9: axi_ethernet_0 (mac_irq)
+ *   Vector 10: axi_mcdma_0 MM2S (TX)       Vector 11: axi_mcdma_0 S2MM (RX)
+ *   Vector 12: axi_ethernet_1 (interrupt)  Vector 13: axi_ethernet_1 (mac_irq)
+ *   Vector 14: axi_mcdma_1 MM2S (TX)       Vector 15: axi_mcdma_1 S2MM (RX)
+ *   Vector 16: axi_mcdma_10g MM2S (TX)     Vector 17: axi_mcdma_10g S2MM (RX)
+ *   Vector 26: gmsl_i2c                    Vector 30: qsfp_i2c
+ */
+
+/ {
+	fragment@0 {
+		target-path = "";
+
+		__overlay__ {
+
+			#interrupt-cells = <1>;
+			interrupt-controller;
+
+			#address-cells = <3>;
+			#size-cells = <2>;
+
+			/*
+			 * Fixed-rate clock providers. They deliberately have
+			 * no "compatible" so the platform bus does not bind
+			 * them; the driver registers them with the clk core
+			 * and unregisters them only after all consumer devices
+			 * are removed, enforcing provider-after-consumer
+			 * teardown ordering.
+			 */
+			pl_axi_clk: clock-100000000 {
+				#clock-cells = <0>;
+				clock-frequency = <100000000>;
+			};
+
+			pl_can_clk: clock-40000000 {
+				#clock-cells = <0>;
+				clock-frequency = <40000000>;
+			};
+
+			pl_eth_clk: clock-250000000 {
+				#clock-cells = <0>;
+				clock-frequency = <250000000>;
+			};
+
+			pl_eth_ref_clk: clock-200000000 {
+				#clock-cells = <0>;
+				clock-frequency = <200000000>;
+			};
+
+			pl_eth_mgt_clk: clock-125000000 {
+				#clock-cells = <0>;
+				clock-frequency = <125000000>;
+			};
+
+			pl_xxv_clk: clock-156250000 {
+				#clock-cells = <0>;
+				clock-frequency = <156250000>;
+			};
+
+			pci-ep-bus@0 {
+				compatible = "simple-bus";
+				#address-cells = <2>;
+				#size-cells = <2>;
+
+				/*
+				 * PL peripheral window is exposed through PF0 BAR1:
+				 *   AXI base   = 0x4000_0000       (child-bus base)
+				 *   size       = 0x0800_0000       (128 MiB)
+				 * Child-bus address = AXI address; ranges maps the
+				 * 0x4000_0000 window to BAR1 offset 0.
+				 */
+				ranges = <0x00000000 0x40000000
+					  0x00000001 0x00000000 0x0
+					  0x00000000 0x08000000>;
+
+
+				/* config_info_bram: DTBO / base-config store @ AXI 0x4000_0000, 32K */
+				config_info_bram_ctrl: sram@40000000 {
+					compatible = "mmio-sram";
+					reg = <0x0 0x40000000 0x0 0x8000>;
+					clocks = <&pl_axi_clk>;
+					ranges = <0 0 0x40000000 0x8000>;
+					#address-cells = <1>;
+					#size-cells = <1>;
+					/* Reserve whole BRAM; keep contents unmanaged (can contain random data) */
+					bram-sram@0 {
+						reg = <0x0 0x8000>;
+					};
+				};
+
+				/* canfd_0: CAN FD @ AXI 0x4418_0000 -> MSI-X vec 0 */
+				canfd_0: can@44180000 {
+					compatible = "xlnx,canfd-2.0";
+					reg = <0x0 0x44180000 0x0 0x10000>;
+					interrupts = <0>;
+					clocks = <&pl_can_clk>, <&pl_axi_clk>;
+					clock-names = "can_clk", "s_axi_aclk";
+					tx-mailbox-count = <32>;
+					rx-fifo-depth = <64>;
+				};
+
+				/* canfd_1: CAN FD @ AXI 0x4419_0000 -> MSI-X vec 1 */
+				canfd_1: can@44190000 {
+					compatible = "xlnx,canfd-2.0";
+					reg = <0x0 0x44190000 0x0 0x10000>;
+					interrupts = <1>;
+					clocks = <&pl_can_clk>, <&pl_axi_clk>;
+					clock-names = "can_clk", "s_axi_aclk";
+					tx-mailbox-count = <32>;
+					rx-fifo-depth = <64>;
+				};
+
+				/* rs485: UARTLITE @ AXI 0x441A_0000 -> MSI-X vec 2 */
+				rs485: serial@441a0000 {
+					compatible = "xlnx,axi-uartlite-rs485";
+					reg = <0x0 0x441a0000 0x0 0x10000>;
+					interrupts = <2>;
+					clocks = <&pl_axi_clk>;
+					current-speed = <0x1c200>;
+					xlnx,data-bits = <8>;
+					xlnx,use-parity = <0>;
+				};
+
+				/* a2b_i2c: AXI-IIC @ AXI 0x441B_0000 -> MSI-X vec 3 */
+				a2b_i2c: i2c@441b0000 {
+					compatible = "xlnx,axi-iic-2.1";
+					reg = <0x0 0x441b0000 0x0 0x10000>;
+					interrupts = <3>;
+					clocks = <&pl_axi_clk>;
+					#address-cells = <1>;
+					#size-cells = <0>;
+				};
+
+				fpga_i2c: i2c@441f0000 {
+					compatible = "xlnx,axi-iic-2.1";
+					reg = <0x0 0x441f0000 0x0 0x8000>;
+					interrupts = <7>;
+					clocks = <&pl_axi_clk>;
+					#address-cells = <1>;
+					#size-cells = <0>;
+				};
+
+				board_mgmt_gpio: gpio@441f8000 {
+					compatible = "xlnx,xps-gpio-1.00.a";
+					xlnx,all-inputs = <0x0>;
+					xlnx,tri-default = <0x0>;
+					gpio-line-names = "IMU_SYNC", "IMU_DR", "COM_HPC_GPIO0",
+							  "COM_HPC_GPIO1", "COM_HPC_GPIO2", "COM_HPC_GPIO3";
+					xlnx,gpio2-width = <0x5>;
+					xlnx,dout-default-2 = <0x0>;
+					xlnx,interrupt-present = <0x0>;
+					gpio-controller;
+					xlnx,all-outputs-2 = <0x0>;
+					clocks = <&pl_axi_clk>;
+					xlnx,all-inputs-2 = <0x0>;
+					reg = <0x0 0x441f8000 0x0 0x8000>;
+					xlnx,tri-default-2 = <0x1f>;
+					xlnx,is-dual = <0x1>;
+					xlnx,dout-default = <0x0>;
+					xlnx,gpio-width = <0x1>;
+					#gpio-cells = <0x2>;
+					xlnx,all-outputs = <0x1>;
+				};
+
+				gmsl_i2c: i2c@44200000 {
+					compatible = "xlnx,axi-iic-2.1";
+					reg = <0x0 0x44200000 0x0 0x8000>;
+					interrupts = <26>;
+					clocks = <&pl_axi_clk>;
+					#address-cells = <1>;
+					#size-cells = <0>;
+				};
+
+				qsfp_i2c: i2c@44210000 {
+					compatible = "xlnx,axi-iic-2.1";
+					reg = <0x0 0x44210000 0x0 0x10000>;
+					interrupts = <30>;
+					clocks = <&pl_axi_clk>;
+					#address-cells = <1>;
+					#size-cells = <0>;
+				};
+
+				/*
+				 * Ethernet cluster: nodes are otherwise ordered by base
+				 * address, but each MAC's producers (its MCDMA engine and,
+				 * for eth0, the pl_gpio0 MDIO reset / for xxv, eth_10g_gpio)
+				 * are declared BEFORE the MAC that consumes them.
+				 * of_platform_depopulate() tears nodes down in reverse DT
+				 * order, so this guarantees each MAC is removed before its
+				 * DMA/GPIO providers, preventing dmaengine/clk teardown WARNs
+				 * and MMIO use-after-unmap on rmmod/unbind.
+				 */
+
+				/*
+				 * pl_gpio0: AXI-GPIO @ 0x4454_0000. Channel 1: LED [7:0],
+				 * PHY reset [8]. Channel 2: DIP switches [7:0]; in designs
+				 * with the TPG pipeline resets, also the frame buffer writer
+				 * reset [8] and the TPG reset [9] (Linux GPIO lines 18, 19).
+				 */
+				pl_gpio0: gpio@44540000 {
+					compatible = "xlnx,xps-gpio-1.00.a";
+					reg = <0x0 0x44540000 0x0 0x10000>;
+					#gpio-cells = <2>;
+					gpio-controller;
+					clocks = <&pl_axi_clk>;
+					xlnx,all-inputs = <0>;
+					xlnx,gpio-width = <10>;
+					xlnx,is-dual = <1>;
+					xlnx,gpio2-width = <10>;
+					xlnx,dout-default-2 = <0x0>;
+					xlnx,tri-default-2 = <0xffffffff>;
+				};
+
+				axi_mcdma_0: dma-controller@442c0000 {
+					compatible = "xlnx,axi-mcdma-1.00.a";
+					reg = <0x0 0x442c0000 0 0x10000>;
+					#dma-cells = <1>;
+					xlnx,addrwidth = <0x40>;
+					xlnx,sg-length-width = <0x10>;
+					/* Driver clock names; all three data clocks share s_axi_aclk. */
+					clocks = <&pl_axi_clk>, <&pl_eth_clk>, <&pl_eth_clk>, <&pl_eth_clk>;
+					clock-names = "s_axi_lite_aclk", "m_axi_mm2s_aclk",
+						      "m_axi_s2mm_aclk", "m_axi_sg_aclk";
+
+					dma-channel-mm2s {
+						compatible = "xlnx,axi-dma-mm2s-channel";
+						dma-channels = <1>;
+						interrupts = <10>;
+						xlnx,datawidth = <32>;
+						xlnx,include-dre;
+					};
+
+					dma-channel-s2mm {
+						compatible = "xlnx,axi-dma-s2mm-channel";
+						dma-channels = <1>;
+						interrupts = <11>;
+						xlnx,datawidth = <32>;
+						xlnx,include-dre;
+					};
+				};
+
+				axi_ethernet_0: ethernet@44280000 {
+					compatible = "xlnx,axi-ethernet-1.00.a";
+					reg = <0x0 0x44280000 0 0x40000>;
+					interrupts = <8>, <9>;
+					clocks = <&pl_axi_clk>, <&pl_eth_clk>, <&pl_eth_ref_clk>, <&pl_eth_mgt_clk>;
+					clock-names = "s_axi_lite_clk", "axis_clk", "ref_clk", "mgt_clk";
+					phy-mode = "rgmii-id";
+					phy-handle = <&eth0_phy>;
+					dmas = <&axi_mcdma_0 0>, <&axi_mcdma_0 16>;
+					dma-names = "tx_chan0", "rx_chan0";
+					xlnx,rxmem = <0x1000>;
+					xlnx,rxcsum = <0>;
+					xlnx,txcsum = <0>;
+					label = "FPGA_ETH0";
+
+					axi_ethernet_0_mdio: mdio {
+						#size-cells = <0>;
+						#address-cells = <1>;
+						/* Reset belongs to the whole bus: both PHYs share it.
+						 * Do not request this GPIO separately on each PHY.
+						 */
+						reset-gpios = <&pl_gpio0 8 1>;
+						reset-delay-us = <10000>;
+						reset-post-delay-us = <30000>;
+
+						eth0_phy: ethernet-phy@8 {
+							compatible = "ethernet-phy-ieee802.3-c22";
+							reg = <0x08>;
+							adi,rx-internal-delay-ps = <1600>;
+							adi,tx-internal-delay-ps = <2000>;
+						};
+
+						eth1_phy: ethernet-phy@a {
+							compatible = "ethernet-phy-ieee802.3-c22";
+							reg = <0x0a>;
+							adi,rx-internal-delay-ps = <1600>;
+							adi,tx-internal-delay-ps = <2000>;
+						};
+					};
+				};
+
+				axi_mcdma_1: dma-controller@44340000 {
+					compatible = "xlnx,axi-mcdma-1.00.a";
+					reg = <0x0 0x44340000 0 0x10000>;
+					#dma-cells = <1>;
+					xlnx,addrwidth = <0x40>;
+					xlnx,sg-length-width = <0x10>;
+					clocks = <&pl_axi_clk>, <&pl_eth_clk>, <&pl_eth_clk>, <&pl_eth_clk>;
+					clock-names = "s_axi_lite_aclk", "m_axi_mm2s_aclk",
+						      "m_axi_s2mm_aclk", "m_axi_sg_aclk";
+
+					dma-channel-mm2s {
+						compatible = "xlnx,axi-dma-mm2s-channel";
+						dma-channels = <1>;
+						interrupts = <14>;
+						xlnx,datawidth = <32>;
+						xlnx,include-dre;
+					};
+
+					dma-channel-s2mm {
+						compatible = "xlnx,axi-dma-s2mm-channel";
+						dma-channels = <1>;
+						interrupts = <15>;
+						xlnx,datawidth = <32>;
+						xlnx,include-dre;
+					};
+				};
+
+				axi_ethernet_1: ethernet@44300000 {
+					compatible = "xlnx,axi-ethernet-1.00.a";
+					reg = <0x0 0x44300000 0 0x40000>;
+					interrupts = <12>, <13>;
+					clocks = <&pl_axi_clk>, <&pl_eth_clk>, <&pl_eth_ref_clk>, <&pl_eth_mgt_clk>;
+					clock-names = "s_axi_lite_clk", "axis_clk", "ref_clk", "mgt_clk";
+					phy-mode = "rgmii-id";
+					phy-handle = <&eth1_phy>;
+					dmas = <&axi_mcdma_1 0>, <&axi_mcdma_1 16>;
+					dma-names = "tx_chan0", "rx_chan0";
+					xlnx,rxmem = <0x1000>;
+					xlnx,rxcsum = <0>;
+					xlnx,txcsum = <0>;
+					label = "FPGA_ETH1";
+					/* Both PHY handles resolve through eth0's physical MDIO bus. */
+
+					axi_ethernet_1_mdio: mdio {
+						phandle = <0x42>;
+						#size-cells = <0x0>;
+						#address-cells = <0x1>;
+					};
+				};
+
+				axi_mcdma_10g: dma-controller@44400000 {
+					compatible = "xlnx,axi-mcdma-1.00.a";
+					reg = <0x0 0x44400000 0x0 0x10000>;
+					#dma-cells = <1>;
+					xlnx,addrwidth = <64>;
+					xlnx,sg-length-width = <16>;
+					clocks = <&pl_axi_clk>, <&pl_eth_clk>,
+						 <&pl_eth_clk>, <&pl_eth_clk>;
+					clock-names = "s_axi_lite_aclk", "m_axi_mm2s_aclk",
+						      "m_axi_s2mm_aclk", "m_axi_sg_aclk";
+
+					dma-channel-mm2s {
+						compatible = "xlnx,axi-dma-mm2s-channel";
+						dma-channels = <1>;
+						interrupts = <16>;
+						xlnx,datawidth = <64>;
+						xlnx,include-dre;
+					};
+
+					dma-channel-s2mm {
+						compatible = "xlnx,axi-dma-s2mm-channel";
+						dma-channels = <1>;
+						interrupts = <17>;
+						xlnx,datawidth = <64>;
+						xlnx,include-dre;
+					};
+				};
+
+				eth_10g_gpio: gpio@44440000 {
+					compatible = "xlnx,xps-gpio-1.00.a";
+					reg = <0x0 0x44440000 0x0 0x10000>;
+					clocks = <&pl_axi_clk>;
+					gpio-controller;
+					#gpio-cells = <2>;
+					xlnx,is-dual = <1>;
+					xlnx,gpio-width = <1>;
+					xlnx,gpio2-width = <2>;
+					xlnx,all-outputs-2 = <1>;
+					xlnx,tri-default = <1>;
+					xlnx,tri-default-2 = <0>;
+					xlnx,dout-default = <0>;
+					/* Preserve the carrier's TX polarity correction on probe. */
+					xlnx,dout-default-2 = <2>;
+					gpio-line-names = "RX_STATUS_QPLL_RESET", "RX_POLARITY", "TX_POLARITY";
+				};
+
+				xxv_ethernet_0: ethernet@443c0000 {
+					compatible = "xlnx,xxv-ethernet-1.0";
+					reg = <0x0 0x443c0000 0x0 0x10000>;
+					clocks = <&pl_xxv_clk>, <&pl_axi_clk>, <&pl_axi_clk>;
+					clock-names = "rx_core", "drp", "s_axi";
+					/* clock_stability-gpios = <&eth_10g_gpio 0 0>; */
+					dmas = <&axi_mcdma_10g 0>, <&axi_mcdma_10g 16>;
+					dma-names = "tx_chan0", "rx_chan0";
+					xlnx,rxmem = <0x10000>;
+					phy-mode = "10gbase-r";
+					managed = "in-band-status";
+					local-mac-address = [02 0a 23 00 00 02];
+					label = "FPGA_QSFP0";
+				};
+			};
+		};
+	};
+};
-- 
2.43.0

