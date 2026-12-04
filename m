Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796392889;
	b=ipx3UXT3Q8Q29baNt3fw3sLd+N/6rt4nqh73qK2N1bIZValAXa2mtptofFWcPhqjed76
	 wY+oCpqgfTYfjSS3eBqqHN+H7VdNV7qSbgrCEvuwXDWgbT5E2Dc6KyITOx7ov0JvvCsb7
	 sHdoRIDbsaa96l8C3MzF2f/Oi8zFfqVfLjlt2mgj2Pj77paSwwZVOC4qiSfH+Bj4uu8ys
	 iiJlsaqv/UwVDtXdRo9XTwC8D7hJn/LQWeUZ9UOTUJ2diVJvJGscTfnNj65eqqz818n41
	 MPuNHDRMgKXyJolDkVkKJTRBQMZgu66rug8gUHb5owFSdfxSKgenXhb7CQ3eKFjub4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392889;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xKayAG/SRab2gB3si7W4NAv9FnKXy6hBFTnbrgfoMvI=;
	b=SELhleHW7KvL7nTOhAQEOwnzJPK7tS4jdq9vCjKmBFO4AlaMuiXAI/rWsrXH49MTd713
	 77zp1dyzTjM6U4DO9h3Vm6g/NPJlwYcPDM78xEIG3YXVktjURA5+rJTljfjP6+zYveEU/
	 QyJwnfb70uJ6AXAofuixcax3FEi0FFD4rMBmfhBkwAy/G8AT+p2UtkRog+dKJ4kCS0HVI
	 QguQJz/Yr6LyWFRz/QPM3ReerVxZUAho9nk6WeGCvO04WKNI7oV74i/IzxgGK8IoeZU/W
	 UTWbTexCXBGTGfBLFYyvg1B4dYr3CJJNYAeMkTQXQ1jkdiRPzi+DSUZedeq+fYThU+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=de6Z5POV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3CF2606A332;
	Fri,  4 Dec 2026 14:01:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=de6Z5POV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796392888;
	b=mx4gSx3E6XivinH9UomQ5QzbYKjhzWrZVPY5tEeGPnenNbc4Zozbsk8ujRI4bXqWSNgJ
	 STrHy0/JeG9uott2fTNHzcjSCovbcZxiyRRYNWTYlnIM4yAJ+L5dd26UwRfzJ9Lagdk7a
	 Oh16JPM6re1nC3nRrK+swdbTx+YTuEklYAWigQX7QK3DMVp/aoD4+ibhIYw6Y4dSZ/M8O
	 Ekjs0lh/Lysm30fXYEQcH845cfqEXnt/q+oPrm1Qv750f+ypBV34977siSjfzdb5nDO2b
	 CQgezy722tTkPEJsfhqOPZU+abkzck/iuOxXnwXTqDGhC3XAo16/jhHKJTs1ZvMmP5g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796392888;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xKayAG/SRab2gB3si7W4NAv9FnKXy6hBFTnbrgfoMvI=;
	b=I8vYBBEaq+R3Q5oJ7W4u8R9HgqzwIUrPEPSCRukz7B3U82HBkcFYAGNPgU4s8646psfm
	 w+uTCAwPH7ih7zQVdpQhtESefGCm3X6n7OI5KoPiC0Z2IpBXKfT8n5GmhBvlQ41NjBLkd
	 WTBZFXk4pe8fCHtYcPZ+9cYBaTf4OreutzuqfSZ7EgYL0xiyOz9uDUMHfgIlYjbNfJ9tM
	 rQYKBqC7mGoqNaHvn8+E79aq/V4VzoW8vKMy1we8+0MM3cAvQUk/XJxhOOsQ1eCEHDG6z
	 8NN3/50TstUDMXufROlMQvAxbsTqegFGTcsYUo3rdu0JZgjx9A3b8tQsuf6QAD+fI+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0B3A61F0092C;
	Fri,  4 Dec 2026 14:01:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796392888;
	bh=xKayAG/SRab2gB3si7W4NAv9FnKXy6hBFTnbrgfoMvI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=de6Z5POV9T/MjvI10dXYboMQBX4eN+80UBVEGz2oe6sec0MMy6YlXTWNGAArn7xL5
	 +TVt2UavgpvXc0Rbtm1/ZL6mKwq1EzmEo2xvXjWTbYZVEZS3RYVC2h3r6mO+vt5WAt
	 /orth/tNh5MRfAxQq5abCLjFUKjFpXS/S/d7skRNayyR64O5znGHcyKkTnGlOupsyq
	 NywBqOb85FDEuvWlqc8VA72smj0wn4hY/40Dvc8jf7KSotGQz0ARWk+5iewC26PjNI
	 hrWva8TAIx6+57aCK/tWDfQkrcaHG3IG+lo/OrUt+hcauPWRxWSuJvYHbHe8wk7Y8K
	 KJPVNk13LantA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8AF6C4DB1F;
	Fri,  4 Dec 2026 14:01:19 +0000 (UTC)
From: Manivannan Sadhasivam via B4 Relay <devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org>
Date: Fri, 04 Dec 2026 19:30:48 +0530
Subject: [PATCH 2/2] PCI: endpoint: Add generic PCI Endpoint Controller
 driver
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
Message-Id: <20261204-pci-ep-generic-v1-2-30c0e44e170f@oss.qualcomm.com>
References: <20261204-pci-ep-generic-v1-0-30c0e44e170f@oss.qualcomm.com>
In-Reply-To: <20261204-pci-ep-generic-v1-0-30c0e44e170f@oss.qualcomm.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=16859;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=X1zxVh+7ezb7WR4TQYjTqvp2QGHwrdpZHL+FO2jd6dw=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrEsetmfOBZSW1Ayt+KwotBJHUjX5A2NAiSLNxV
 t9QmMIpPQKJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxLHrQAKCRBVnxHm/pHO
 9aeJB/0UwJ2jWbxby17kd4zxEQ9Xejy7EqhDZklaBkYh3FqiYC4QCUxQ5VkYHJFu7x+sQAk9Pa6
 MdxTaf3KrsR/CH3+i9bX3HdRig71HgzrD8Taeyz9rdVnlCdoar+XQSE5un9UhPzdpXjokVM/zyH
 5253f2xOMqXrRsrtL71lb+c/JShh7F4jgI51TmY1UP3PsmJFeOJFoO5W6oQYTtFLRSJrgnx71gv
 Q4zXP9uV10wvzwSxUnT8WuupKXUS3+XyAq0JxstlrEW6H+Q6ur6jfNT7EZxwvmFRnurompKGHUd
 yCvZfw2QjcLPH75k8Nf2GAfvpeK+6S3uO+jC7QhdevD1fmAR
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
X-Endpoint-Received: by B4 Relay for
 manivannan.sadhasivam@oss.qualcomm.com/default with auth_id=461
X-Original-From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reply-To: manivannan.sadhasivam@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

Add a platform driver for a generic firmware-initialised PCI Endpoint
Controller that speaks a simple MMIO register interface. The driver
programs the Endpoint configuration (BAR, header, outbound mapping, link
start/stop) through the MMIO register interface. A separate command
register at offset 0xf0 is used to issue command writes to the Endpoint
Controller for each operation.

This driver supports multiple physical functions, but doesn't support
SR-IOV yet. If a controller implementation supports more than one function,
it is expected to populate max supported functions in PCI_EPC_GEN_MAX_FUNC
register and expose the per-function MMIO registers in the 'ctrl' region
with a stride of PCI_EPC_GEN_REG_STRIDE (0x1000).

Capabilities such as MSI/MSI-X vector counts negotiated by the RC and the
MSI target address/data are firmware-driven and exposed through read-only
status registers.

This driver targets both firmware-initialised Endpoint controllers and the
emulated QEMU pcie-ep-ctrl device.

Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
 drivers/pci/controller/Kconfig          |  12 +
 drivers/pci/controller/Makefile         |   1 +
 drivers/pci/controller/pci-ep-generic.c | 387 ++++++++++++++++++++++++++++++++
 3 files changed, 400 insertions(+)

diff --git a/drivers/pci/controller/Kconfig b/drivers/pci/controller/Kconfig
index d246bbe37948..77e9fd55f967 100644
--- a/drivers/pci/controller/Kconfig
+++ b/drivers/pci/controller/Kconfig
@@ -153,6 +153,18 @@ config PCI_HOST_GENERIC
 	  Say Y here if you want to support a simple generic PCI host
 	  controller, such as the one emulated by kvmtool.
 
+config PCI_EP_GENERIC
+	tristate "Generic PCI Endpoint Controller"
+	depends on OF
+	depends on PCI_ENDPOINT
+	help
+	  Say Y here to enable support for the generic firmware-initialised
+	  PCI Endpoint Controller driver. Targets virtual machines (e.g. QEMU)
+	  and any firmware-initialised EPC that exposes the standard
+	  MMIO register interface and Outbound Memory.
+
+	  If unsure, say N.
+
 config PCIE_HISI_ERR
 	depends on ACPI_APEI_GHES && (ARM64 || COMPILE_TEST)
 	bool "HiSilicon HIP PCIe controller error handling driver"
diff --git a/drivers/pci/controller/Makefile b/drivers/pci/controller/Makefile
index d478743b5142..19ca5f84423a 100644
--- a/drivers/pci/controller/Makefile
+++ b/drivers/pci/controller/Makefile
@@ -14,6 +14,7 @@ obj-$(CONFIG_PCIE_RCAR_EP) += pcie-rcar.o pcie-rcar-ep.o
 obj-$(CONFIG_PCIE_RENESAS_RZG3S_HOST) += pcie-rzg3s-host.o
 obj-$(CONFIG_PCI_HOST_COMMON) += pci-host-common.o
 obj-$(CONFIG_PCI_HOST_GENERIC) += pci-host-generic.o
+obj-$(CONFIG_PCI_EP_GENERIC) += pci-ep-generic.o
 obj-$(CONFIG_PCI_HOST_THUNDER_ECAM) += pci-thunder-ecam.o
 obj-$(CONFIG_PCI_HOST_THUNDER_PEM) += pci-thunder-pem.o
 obj-$(CONFIG_PCIE_XILINX) += pcie-xilinx.o
diff --git a/drivers/pci/controller/pci-ep-generic.c b/drivers/pci/controller/pci-ep-generic.c
new file mode 100644
index 000000000000..8ebed7cb8370
--- /dev/null
+++ b/drivers/pci/controller/pci-ep-generic.c
@@ -0,0 +1,387 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Generic PCI Endpoint Controller driver for firmware-initialised controllers.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * Author: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
+ */
+
+#include <linux/dma-map-ops.h>
+#include <linux/iopoll.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/pci-epc.h>
+#include <linux/pci-epf.h>
+#include <linux/platform_device.h>
+
+/*
+ * Register map, relative to the "ctrl" MMIO region.
+ */
+
+/* Read-only capability registers */
+#define PCI_EPC_GEN_CAPS			0x00
+#define   PCI_EPC_GEN_CAP_INTX			BIT(0)
+#define   PCI_EPC_GEN_CAP_MSI			BIT(1)
+#define   PCI_EPC_GEN_CAP_MSIX			BIT(2)
+#define   PCI_EPC_GEN_CAP_LINKUP_NOTIFY		BIT(3)
+#define   PCI_EPC_GEN_CAP_DYN_INBOUND_MAP	BIT(4)
+#define   PCI_EPC_GEN_CAP_SUBRANGE		BIT(5)
+#define PCI_EPC_GEN_MAX_FUNC			0x04
+#define PCI_EPC_GEN_LINKUP			0x08
+
+#define PCI_EPC_GEN_BAR_NO			0x10
+#define PCI_EPC_GEN_IRQ_TYPE			0x14
+#define PCI_EPC_GEN_IRQ_NUM			0x18
+
+/* PCI configuration space header fields */
+#define PCI_EPC_GEN_HDR_VID			0x30
+#define PCI_EPC_GEN_HDR_DID			0x34
+#define PCI_EPC_GEN_HDR_SVID			0x38
+#define PCI_EPC_GEN_HDR_SSID			0x3c
+#define PCI_EPC_GEN_HDR_CLASS			0x40
+#define PCI_EPC_GEN_HDR_REV			0x44
+#define PCI_EPC_GEN_HDR_INTPIN			0x48
+
+/* BAR configuration */
+#define PCI_EPC_GEN_BAR_PHYS_LO			0x50
+#define PCI_EPC_GEN_BAR_PHYS_HI			0x54
+#define PCI_EPC_GEN_BAR_SIZE_LO			0x58
+#define PCI_EPC_GEN_BAR_SIZE_HI			0x5c
+#define PCI_EPC_GEN_BAR_FLAGS			0x60
+
+/* Outbound address mapping */
+#define PCI_EPC_GEN_MAP_PHYS_LO			0x70
+#define PCI_EPC_GEN_MAP_PHYS_HI			0x74
+#define PCI_EPC_GEN_MAP_PCI_LO			0x78
+#define PCI_EPC_GEN_MAP_PCI_HI			0x7c
+#define PCI_EPC_GEN_MAP_SIZE_LO			0x80
+#define PCI_EPC_GEN_MAP_SIZE_HI			0x84
+
+/* MSI/MSI-X configuration. IRQ_COUNT carries the MSI or the MSI-X count. */
+#define PCI_EPC_GEN_IRQ_COUNT			0x90
+#define PCI_EPC_GEN_MSIX_BAR			0x94
+#define PCI_EPC_GEN_MSIX_OFFSET			0x98
+
+/* RC-negotiated MSI/MSI-X state, read-only */
+#define PCI_EPC_GEN_MSI				0xa0
+#define PCI_EPC_GEN_MSIX			0xa4
+#define PCI_EPC_GEN_MSI_ADDR_LO			0xb0
+#define PCI_EPC_GEN_MSI_ADDR_HI			0xb4
+#define PCI_EPC_GEN_MSI_DATA			0xb8
+
+#define PCI_EPC_GEN_CMD				0xf0
+#define   PCI_EPC_GEN_CMD_WRITE_HEADER		0x01
+#define   PCI_EPC_GEN_CMD_SET_BAR		0x02
+#define   PCI_EPC_GEN_CMD_CLEAR_BAR		0x03
+#define   PCI_EPC_GEN_CMD_MAP			0x04
+#define   PCI_EPC_GEN_CMD_UNMAP			0x05
+#define   PCI_EPC_GEN_CMD_SET_MSI		0x06
+#define   PCI_EPC_GEN_CMD_SET_MSIX		0x07
+#define   PCI_EPC_GEN_CMD_RAISE_IRQ		0x08
+#define   PCI_EPC_GEN_CMD_START			0x09
+#define   PCI_EPC_GEN_CMD_STOP			0x0a
+
+#define PCI_EPC_GEN_REG_STRIDE			0x1000
+
+struct pci_ep_generic {
+	void __iomem *base;
+	struct pci_epc_features features;
+};
+
+static void pci_ep_generic_write(struct pci_ep_generic *epc_priv, u8 fn, u32 val, u32 reg)
+{
+	writel_relaxed(val, epc_priv->base + (fn * PCI_EPC_GEN_REG_STRIDE) + reg);
+}
+
+static u32 pci_ep_generic_read(struct pci_ep_generic *epc_priv, u8 fn, u32 reg)
+{
+	return readl_relaxed(epc_priv->base + (fn * PCI_EPC_GEN_REG_STRIDE) + reg);
+}
+
+static void pci_ep_generic_write_cmd(struct pci_ep_generic *epc_priv, u8 fn, u32 cmd)
+{
+	writel(cmd, epc_priv->base + (fn * PCI_EPC_GEN_REG_STRIDE) + PCI_EPC_GEN_CMD);
+}
+
+static int pci_ep_generic_write_header(struct pci_epc *epc, u8 fn, u8 vfn,
+				       struct pci_epf_header *hdr)
+{
+	struct pci_ep_generic *epc_priv = epc_get_drvdata(epc);
+
+	pci_ep_generic_write(epc_priv, fn, hdr->vendorid, PCI_EPC_GEN_HDR_VID);
+	pci_ep_generic_write(epc_priv, fn, hdr->deviceid, PCI_EPC_GEN_HDR_DID);
+	pci_ep_generic_write(epc_priv, fn, hdr->subsys_vendor_id, PCI_EPC_GEN_HDR_SVID);
+	pci_ep_generic_write(epc_priv, fn, hdr->subsys_id, PCI_EPC_GEN_HDR_SSID);
+	pci_ep_generic_write(epc_priv, fn, (hdr->baseclass_code << 16) |
+		       (hdr->subclass_code << 8) | hdr->progif_code,
+		       PCI_EPC_GEN_HDR_CLASS);
+	pci_ep_generic_write(epc_priv, fn, hdr->revid, PCI_EPC_GEN_HDR_REV);
+	pci_ep_generic_write(epc_priv, fn, hdr->interrupt_pin, PCI_EPC_GEN_HDR_INTPIN);
+	pci_ep_generic_write_cmd(epc_priv, fn, PCI_EPC_GEN_CMD_WRITE_HEADER);
+
+	return 0;
+}
+
+static int pci_ep_generic_set_bar(struct pci_epc *epc, u8 fn, u8 vfn,
+				  struct pci_epf_bar *epf_bar)
+{
+	struct pci_ep_generic *epc_priv = epc_get_drvdata(epc);
+
+	pci_ep_generic_write(epc_priv, fn, epf_bar->barno, PCI_EPC_GEN_BAR_NO);
+	pci_ep_generic_write(epc_priv, fn, lower_32_bits(epf_bar->phys_addr),
+			     PCI_EPC_GEN_BAR_PHYS_LO);
+	pci_ep_generic_write(epc_priv, fn, upper_32_bits(epf_bar->phys_addr),
+			     PCI_EPC_GEN_BAR_PHYS_HI);
+	pci_ep_generic_write(epc_priv, fn, lower_32_bits(epf_bar->size),
+			     PCI_EPC_GEN_BAR_SIZE_LO);
+	pci_ep_generic_write(epc_priv, fn, upper_32_bits(epf_bar->size),
+			     PCI_EPC_GEN_BAR_SIZE_HI);
+	pci_ep_generic_write(epc_priv, fn, epf_bar->flags, PCI_EPC_GEN_BAR_FLAGS);
+	pci_ep_generic_write_cmd(epc_priv, fn, PCI_EPC_GEN_CMD_SET_BAR);
+
+	return 0;
+}
+
+static void pci_ep_generic_clear_bar(struct pci_epc *epc, u8 fn, u8 vfn,
+				     struct pci_epf_bar *epf_bar)
+{
+	struct pci_ep_generic *epc_priv = epc_get_drvdata(epc);
+
+	pci_ep_generic_write(epc_priv, fn, epf_bar->barno, PCI_EPC_GEN_BAR_NO);
+	pci_ep_generic_write_cmd(epc_priv, fn, PCI_EPC_GEN_CMD_CLEAR_BAR);
+}
+
+static int pci_ep_generic_map_addr(struct pci_epc *epc, u8 fn, u8 vfn,
+				   phys_addr_t phys_addr, u64 pci_addr, size_t size)
+{
+	struct pci_ep_generic *epc_priv = epc_get_drvdata(epc);
+
+	pci_ep_generic_write(epc_priv, fn, lower_32_bits(phys_addr), PCI_EPC_GEN_MAP_PHYS_LO);
+	pci_ep_generic_write(epc_priv, fn, upper_32_bits(phys_addr), PCI_EPC_GEN_MAP_PHYS_HI);
+	pci_ep_generic_write(epc_priv, fn, lower_32_bits(pci_addr), PCI_EPC_GEN_MAP_PCI_LO);
+	pci_ep_generic_write(epc_priv, fn, upper_32_bits(pci_addr), PCI_EPC_GEN_MAP_PCI_HI);
+	pci_ep_generic_write(epc_priv, fn, lower_32_bits((u64)size), PCI_EPC_GEN_MAP_SIZE_LO);
+	pci_ep_generic_write(epc_priv, fn, upper_32_bits((u64)size), PCI_EPC_GEN_MAP_SIZE_HI);
+	pci_ep_generic_write_cmd(epc_priv, fn, PCI_EPC_GEN_CMD_MAP);
+
+	return 0;
+}
+
+static void pci_ep_generic_unmap_addr(struct pci_epc *epc, u8 fn, u8 vfn,
+				      phys_addr_t phys_addr)
+{
+	struct pci_ep_generic *epc_priv = epc_get_drvdata(epc);
+
+	pci_ep_generic_write(epc_priv, fn, lower_32_bits(phys_addr), PCI_EPC_GEN_MAP_PHYS_LO);
+	pci_ep_generic_write(epc_priv, fn, upper_32_bits(phys_addr), PCI_EPC_GEN_MAP_PHYS_HI);
+	pci_ep_generic_write_cmd(epc_priv, fn, PCI_EPC_GEN_CMD_UNMAP);
+}
+
+static int pci_ep_generic_set_msi(struct pci_epc *epc, u8 fn, u8 vfn, u8 nr_irqs)
+{
+	struct pci_ep_generic *epc_priv = epc_get_drvdata(epc);
+
+	pci_ep_generic_write(epc_priv, fn, nr_irqs, PCI_EPC_GEN_IRQ_COUNT);
+	pci_ep_generic_write_cmd(epc_priv, fn, PCI_EPC_GEN_CMD_SET_MSI);
+
+	return 0;
+}
+
+static int pci_ep_generic_get_msi(struct pci_epc *epc, u8 fn, u8 vfn)
+{
+	struct pci_ep_generic *epc_priv = epc_get_drvdata(epc);
+
+	return pci_ep_generic_read(epc_priv, fn, PCI_EPC_GEN_MSI);
+}
+
+static int pci_ep_generic_set_msix(struct pci_epc *epc, u8 fn, u8 vfn,
+				   u16 nr_irqs, enum pci_barno bar, u32 offset)
+{
+	struct pci_ep_generic *epc_priv = epc_get_drvdata(epc);
+
+	pci_ep_generic_write(epc_priv, fn, nr_irqs, PCI_EPC_GEN_IRQ_COUNT);
+	pci_ep_generic_write(epc_priv, fn, bar, PCI_EPC_GEN_MSIX_BAR);
+	pci_ep_generic_write(epc_priv, fn, offset, PCI_EPC_GEN_MSIX_OFFSET);
+	pci_ep_generic_write_cmd(epc_priv, fn, PCI_EPC_GEN_CMD_SET_MSIX);
+
+	return 0;
+}
+
+static int pci_ep_generic_get_msix(struct pci_epc *epc, u8 fn, u8 vfn)
+{
+	struct pci_ep_generic *epc_priv = epc_get_drvdata(epc);
+
+	return pci_ep_generic_read(epc_priv, fn, PCI_EPC_GEN_MSIX);
+}
+
+static int pci_ep_generic_raise_irq(struct pci_epc *epc, u8 fn, u8 vfn,
+				    unsigned int type, u16 irq_num)
+{
+	struct pci_ep_generic *epc_priv = epc_get_drvdata(epc);
+
+	pci_ep_generic_write(epc_priv, fn, type, PCI_EPC_GEN_IRQ_TYPE);
+	pci_ep_generic_write(epc_priv, fn, irq_num, PCI_EPC_GEN_IRQ_NUM);
+	pci_ep_generic_write_cmd(epc_priv, fn, PCI_EPC_GEN_CMD_RAISE_IRQ);
+
+	return 0;
+}
+
+static int pci_ep_generic_map_msi_irq(struct pci_epc *epc, u8 fn, u8 vfn,
+				      phys_addr_t phys_addr, u8 irq_num,
+				      u32 entry_size, u32 *msi_data,
+				      u32 *msi_addr_offset)
+{
+	struct pci_ep_generic *epc_priv = epc_get_drvdata(epc);
+	u64 msi_addr, aligned;
+
+	msi_addr = ((u64)pci_ep_generic_read(epc_priv, fn, PCI_EPC_GEN_MSI_ADDR_HI) << 32 |
+		   pci_ep_generic_read(epc_priv, fn, PCI_EPC_GEN_MSI_ADDR_LO));
+
+	aligned = ALIGN_DOWN(msi_addr, entry_size);
+	*msi_addr_offset = (msi_addr - aligned) + (u32)irq_num * entry_size;
+	*msi_data = pci_ep_generic_read(epc_priv, fn, PCI_EPC_GEN_MSI_DATA) + irq_num;
+
+	return pci_ep_generic_map_addr(epc, fn, vfn, phys_addr, aligned, entry_size);
+}
+
+static int pci_ep_generic_start(struct pci_epc *epc)
+{
+	struct pci_ep_generic *epc_priv = epc_get_drvdata(epc);
+	u32 linkup;
+	int ret;
+
+	writel_relaxed(PCI_EPC_GEN_CMD_START, epc_priv->base + PCI_EPC_GEN_CMD);
+
+	ret = readl_relaxed_poll_timeout(epc_priv->base + PCI_EPC_GEN_LINKUP,
+					 linkup, linkup, 1000, 1000000);
+	if (ret) {
+		writel_relaxed(PCI_EPC_GEN_CMD_STOP, epc_priv->base + PCI_EPC_GEN_CMD);
+		return ret;
+	}
+
+	pci_epc_linkup(epc);
+
+	return 0;
+}
+
+static void pci_ep_generic_stop(struct pci_epc *epc)
+{
+	struct pci_ep_generic *epc_priv = epc_get_drvdata(epc);
+
+	writel_relaxed(PCI_EPC_GEN_CMD_STOP, epc_priv->base + PCI_EPC_GEN_CMD);
+}
+
+static const struct pci_epc_features *
+pci_ep_generic_get_features(struct pci_epc *epc, u8 fn, u8 vfn)
+{
+	return &((struct pci_ep_generic *)epc_get_drvdata(epc))->features;
+}
+
+static const struct pci_epc_ops pci_ep_generic_ops = {
+	.write_header = pci_ep_generic_write_header,
+	.set_bar = pci_ep_generic_set_bar,
+	.clear_bar = pci_ep_generic_clear_bar,
+	.map_addr = pci_ep_generic_map_addr,
+	.unmap_addr = pci_ep_generic_unmap_addr,
+	.set_msi = pci_ep_generic_set_msi,
+	.get_msi = pci_ep_generic_get_msi,
+	.set_msix = pci_ep_generic_set_msix,
+	.get_msix = pci_ep_generic_get_msix,
+	.raise_irq = pci_ep_generic_raise_irq,
+	.map_msi_irq = pci_ep_generic_map_msi_irq,
+	.start = pci_ep_generic_start,
+	.stop = pci_ep_generic_stop,
+	.get_features = pci_ep_generic_get_features,
+};
+
+static void pci_ep_generic_init_features(struct pci_ep_generic *epc_priv)
+{
+	u32 caps = readl_relaxed(epc_priv->base + PCI_EPC_GEN_CAPS);
+	struct pci_epc_features *f = &epc_priv->features;
+
+	f->intx_capable = !!(caps & PCI_EPC_GEN_CAP_INTX);
+	f->msi_capable = !!(caps & PCI_EPC_GEN_CAP_MSI);
+	f->msix_capable = !!(caps & PCI_EPC_GEN_CAP_MSIX);
+	f->linkup_notifier = !!(caps & PCI_EPC_GEN_CAP_LINKUP_NOTIFY);
+	f->dynamic_inbound_mapping = !!(caps & PCI_EPC_GEN_CAP_DYN_INBOUND_MAP);
+	f->subrange_mapping = !!(caps & PCI_EPC_GEN_CAP_SUBRANGE);
+
+	/* All BARs are fully programmable */
+	for (int i = 0; i < PCI_STD_NUM_BARS; i++)
+		f->bar[i].type = BAR_PROGRAMMABLE;
+}
+
+static int pci_ep_generic_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct pci_ep_generic *epc_priv;
+	struct pci_epc *epc;
+	struct resource *res;
+	int ret;
+
+	epc_priv = devm_kzalloc_obj(dev, struct pci_ep_generic);
+	if (!epc_priv)
+		return -ENOMEM;
+
+	epc_priv->base = devm_platform_ioremap_resource_byname(pdev, "ctrl");
+	if (IS_ERR(epc_priv->base))
+		return PTR_ERR(epc_priv->base);
+
+	res = platform_get_resource_byname(pdev, IORESOURCE_MEM, "outbound");
+	if (!res)
+		return dev_err_probe(dev, -ENODEV, "missing \"outbound\" memory resource\n");
+
+	if (!devm_request_mem_region(dev, res->start, resource_size(res),
+				     dev_name(dev)))
+		return dev_err_probe(dev, -EBUSY, "outbound window already in use\n");
+
+	ret = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(32));
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to set DMA mask\n");
+
+	pci_ep_generic_init_features(epc_priv);
+
+	epc = devm_pci_epc_create(dev, &pci_ep_generic_ops);
+	if (IS_ERR(epc))
+		return PTR_ERR(epc);
+
+	epc->max_functions = readl_relaxed(epc_priv->base + PCI_EPC_GEN_MAX_FUNC);
+	epc_set_drvdata(epc, epc_priv);
+	platform_set_drvdata(pdev, epc);
+
+	ret = pci_epc_mem_init(epc, res->start, resource_size(res), PAGE_SIZE);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to initialise outbound window\n");
+
+	pci_epc_init_notify(epc);
+
+	return 0;
+}
+
+static void pci_ep_generic_remove(struct platform_device *pdev)
+{
+	struct pci_epc *epc = platform_get_drvdata(pdev);
+
+	pci_epc_deinit_notify(epc);
+	pci_epc_mem_exit(epc);
+}
+
+static const struct of_device_id pci_ep_generic_of_match[] = {
+	{ .compatible = "pci-ep-generic" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, pci_ep_generic_of_match);
+
+static struct platform_driver pci_ep_generic_driver = {
+	.driver = {
+		.name = "pci-ep-generic",
+		.of_match_table = pci_ep_generic_of_match,
+	},
+	.probe = pci_ep_generic_probe,
+	.remove = pci_ep_generic_remove,
+};
+module_platform_driver(pci_ep_generic_driver);
+
+MODULE_AUTHOR("Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>");
+MODULE_DESCRIPTION("Generic PCI Endpoint Controller driver");
+MODULE_LICENSE("GPL");

-- 
2.53.0


