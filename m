Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596054;
	b=L2BfNlfjmEZNmIdtlEQzWV61TJPxQrrGIfYNag1EClKvejShTjOVBtjtQoTBBWNuaBJ3
	 KlZnJPZorJrU3mBpq4gbeS9Kmwt2eQ1sVTytiDVhb7TBDgbCZLkHd8v28bWyOFSfgER2j
	 Iz3bvn0jYcdyXj7V26vd4l+s5NQiuKM8fZs+0g4gHPFVMNR9qlc4FIuiUm58nQXyXiB3V
	 SkQoMdz6LLLLUQJOUdbK7lV9/dSB6bon1nxzyFZXImqE0vIGDQcOLGj3o/qydJrsyGG1L
	 +F5CJAACp7U1ZWU5DV6o4zfVK2sBUCVSisRsQybBWnEMwQol9vFsWhD14izOJkSTL9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596054;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=3LE6WZ0otH3YWiCoxBayU9JOxKDCPFq+S5SOeQMby6E=;
	b=pFianLTGC16wYfm4rFkWjx8fCdS+O6PkFRv8Gd7+yF5e6kQt8SLyT8bIQu7wRGdbHQB8
	 5uOCp7pueAChgzSLnBurE8UocYZNhThCwzUwoq2H7jTEdpAsY3mYChVzkIVQquyp6UwgX
	 DSVblJ3pNpGDywyubz5qYpNoHvcL9b5kAQl11cHW/pTn1DeM9EcsqvcvLRopFwz4VGegy
	 R15A2RTfhdNGdfBYDXMRFB5pogKoaaOxSeI6IatFtEbzTUErcCxkyBlaobS1wrktThLoU
	 Q6YfImw1gYqJCWLW+P/RjzvEEIrl/kP5zi4WCZpb+9tXvvz8cCTOPcAJ7a7l9rQm3tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSrZ+Kh2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31345606A321;
	Sun,  6 Dec 2026 22:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSrZ+Kh2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0BA71F0092B;
	Sun,  6 Dec 2026 22:27:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796596053;
	bh=3LE6WZ0otH3YWiCoxBayU9JOxKDCPFq+S5SOeQMby6E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WSrZ+Kh2BpnnUMnqpsV4C/iItAmUNKX88Eo9Zb18pqqbnUUZn6uAfu7lpBst7IVfd
	 CH3ANvf8B5kIk+76nLZNYwxAxzcnvxzZSNwTd0rajxY6Pt7ioM/jIhADZAtF2c/BBM
	 rEvP0jvII0Uv5WoLrDcApIHw+TkgdmvpAidVtFaBh9TICQxn1F3fjMPXiZzUYQdGRg
	 xb7lOOu3PSBLK1JoxvMq30GFjI2tcQxfLuR4JD5L+PnDkVz3PbZP6qzbwJrDpJIO41
	 suYsyn44gx95s9i1wP3DC2Mqv9/dl6/RiAU2BBAjZFMiv3zS+bO0BpKIlH/cRdW1cd
	 nSmkWYY0hgocg==
From: Niklas Cassel <cassel@kernel.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Koichiro Den <den@valinux.co.jp>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org,
	Niklas Cassel <cassel@kernel.org>
Subject: [PATCH 4/5] PCI: dwc: Clear Slot Clock Configuration for separate REFCLKs
Date: Sun,  6 Dec 2026 23:26:11 +0100
Message-ID: <20261206222606.2922399-11-cassel@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206222606.2922399-7-cassel@kernel.org>
References: <20261206222606.2922399-7-cassel@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6103; i=cassel@kernel.org; h=from:subject; bh=S1Y5pL/tx4w1SoWtDHN3G2vaLTjcW7RV/pVVYqlqkZ8=; b=owGbwMvMwCV2MsVw8cxjvkWMp9WSGLJFH/x3fVn+7cPMjWb6tk/0LW45zO1fI9lbUr4l9vyl8 /aW9dM3dZSyMIhxMciKKbL4/nDZX9ztPuW44h0bmDmsTCBDGLg4BWAibywZ/tk1K73os2t1XFE3 fXNp/e+9HAs491flLEn7a/OpZnVOjysjQ6vEZlvhoyrNAtPmbDGJjtFv2We2qvTM/jXX7Gbnmf4 24wAA
X-Developer-Key: i=cassel@kernel.org; a=openpgp; fpr=5ADE635C0E631CBBD5BE065A352FE6582ED9B5DA
Content-Transfer-Encoding: 8bit

The Slot Clock Configuration bit is HwInit, and in the DWC controller
its value after reset is a synthesis parameter, so it can claim a
common REFCLK on a board that uses separate REFCLKs. If both ends of a
Link report it, the PCI core enables Common Clock Configuration.

Parse the generic refclk-mode property, from the controller node or
the Root Port node, and clear Slot Clock Configuration, on all
functions of an endpoint, if the Link uses separate REFCLKs (SRNS or
SRIS).

For a Root Port, the bit could strictly stay set if the device in the
slot ignores the slot REFCLK (PCIe r6.0, Table 5-4), but clearing it
is harmless and keeps the host from enabling Common Clock
Configuration if the device reports the bit incorrectly.

Signed-off-by: Niklas Cassel <cassel@kernel.org>
---
 .../pci/controller/dwc/pcie-designware-ep.c   | 11 +++++
 drivers/pci/controller/dwc/pcie-designware.c  | 48 +++++++++++++++++++
 drivers/pci/controller/dwc/pcie-designware.h  | 14 ++++++
 3 files changed, 73 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-designware-ep.c b/drivers/pci/controller/dwc/pcie-designware-ep.c
index b410f6ebed4b..13538ec10e27 100644
--- a/drivers/pci/controller/dwc/pcie-designware-ep.c
+++ b/drivers/pci/controller/dwc/pcie-designware-ep.c
@@ -1252,6 +1252,7 @@ static void dw_pcie_ep_init_non_sticky_registers(struct dw_pcie *pci)
 	u8 funcs = ep->epc->max_functions;
 	u32 func0_lnkcap, lnkcap;
 	u8 func_no, offset;
+	u16 lnksta;
 
 	dw_pcie_dbi_ro_wr_en(pci);
 
@@ -1282,6 +1283,16 @@ static void dw_pcie_ep_init_non_sticky_registers(struct dw_pcie *pci)
 				     &lnkcap, func0_lnkcap);
 			dw_pcie_ep_writel_dbi(ep, func_no,
 					      offset + PCI_EXP_LNKCAP, lnkcap);
+
+			if (!dw_pcie_refclk_is_separate(pci))
+				continue;
+
+			lnksta = dw_pcie_ep_readw_dbi(ep, func_no,
+						      offset + PCI_EXP_LNKSTA);
+			lnksta &= ~(PCI_EXP_LNKSTA_SLC | PCI_EXP_LNKSTA_LBMS |
+				    PCI_EXP_LNKSTA_LABS);
+			dw_pcie_ep_writew_dbi(ep, func_no,
+					      offset + PCI_EXP_LNKSTA, lnksta);
 		}
 	}
 
diff --git a/drivers/pci/controller/dwc/pcie-designware.c b/drivers/pci/controller/dwc/pcie-designware.c
index 44f8125b9251..d0486284abcf 100644
--- a/drivers/pci/controller/dwc/pcie-designware.c
+++ b/drivers/pci/controller/dwc/pcie-designware.c
@@ -17,6 +17,7 @@
 #include <linux/ioport.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
+#include <linux/of_pci.h>
 #include <linux/pcie-dwc.h>
 #include <linux/platform_device.h>
 #include <linux/sizes.h>
@@ -111,6 +112,38 @@ static int dw_pcie_get_resets(struct dw_pcie *pci)
 	return 0;
 }
 
+static enum dw_pcie_refclk_mode dw_pcie_of_get_refclk_mode(struct device *dev,
+							   struct device_node *np)
+{
+	static const char * const modes[] = { "common", "srns", "sris" };
+	const char *mode;
+	int ret;
+
+	if (of_property_read_string(np, "refclk-mode", &mode))
+		return DW_PCIE_REFCLK_MODE_UNSPECIFIED;
+
+	ret = match_string(modes, ARRAY_SIZE(modes), mode);
+	if (ret < 0) {
+		dev_warn(dev, "Invalid refclk-mode \"%s\"\n", mode);
+		return DW_PCIE_REFCLK_MODE_UNSPECIFIED;
+	}
+
+	return DW_PCIE_REFCLK_MODE_COMMON + ret;
+}
+
+static void dw_pcie_get_refclk_mode(struct dw_pcie *pci)
+{
+	struct device_node *np = dev_of_node(pci->dev);
+	struct device_node *rp;
+
+	pci->refclk_mode = dw_pcie_of_get_refclk_mode(pci->dev, np);
+
+	rp = of_pci_find_child_device(np, 0);
+	if (rp && of_property_present(rp, "refclk-mode"))
+		pci->refclk_mode = dw_pcie_of_get_refclk_mode(pci->dev, rp);
+	of_node_put(rp);
+}
+
 int dw_pcie_get_resources(struct dw_pcie *pci)
 {
 	struct platform_device *pdev = to_platform_device(pci->dev);
@@ -198,6 +231,8 @@ int dw_pcie_get_resources(struct dw_pcie *pci)
 
 	of_property_read_u32(np, "num-lanes", &pci->num_lanes);
 
+	dw_pcie_get_refclk_mode(pci);
+
 	if (of_property_read_bool(np, "snps,enable-cdm-check"))
 		dw_pcie_cap_set(pci, CDM_CHECK);
 
@@ -1268,6 +1303,16 @@ void dw_pcie_program_t_power_on(struct dw_pcie *pci, u32 t_power_on)
 	dw_pcie_dbi_ro_wr_dis(pci);
 }
 
+static void dw_pcie_clear_slot_clk_config(struct dw_pcie *pci)
+{
+	u8 offset = dw_pcie_get_pcie_cap(pci);
+	u16 val;
+
+	val = dw_pcie_readw_dbi(pci, offset + PCI_EXP_LNKSTA);
+	val &= ~(PCI_EXP_LNKSTA_SLC | PCI_EXP_LNKSTA_LBMS | PCI_EXP_LNKSTA_LABS);
+	dw_pcie_writew_dbi(pci, offset + PCI_EXP_LNKSTA, val);
+}
+
 void dw_pcie_setup(struct dw_pcie *pci)
 {
 	u32 val;
@@ -1304,6 +1349,9 @@ void dw_pcie_setup(struct dw_pcie *pci)
 	dw_pcie_writel_dbi(pci, PORT_LINK_CTRL, val);
 
 	dw_pcie_link_set_max_link_width(pci, pci->num_lanes);
+
+	if (dw_pcie_refclk_is_separate(pci))
+		dw_pcie_clear_slot_clk_config(pci);
 }
 
 resource_size_t dw_pcie_parent_bus_offset(struct dw_pcie *pci,
diff --git a/drivers/pci/controller/dwc/pcie-designware.h b/drivers/pci/controller/dwc/pcie-designware.h
index 677e5423c5e4..46cbf40fd727 100644
--- a/drivers/pci/controller/dwc/pcie-designware.h
+++ b/drivers/pci/controller/dwc/pcie-designware.h
@@ -344,6 +344,13 @@ enum dw_pcie_device_mode {
 	DW_PCIE_RC_TYPE,
 };
 
+enum dw_pcie_refclk_mode {
+	DW_PCIE_REFCLK_MODE_UNSPECIFIED,
+	DW_PCIE_REFCLK_MODE_COMMON,
+	DW_PCIE_REFCLK_MODE_SRNS,
+	DW_PCIE_REFCLK_MODE_SRIS,
+};
+
 enum dw_pcie_app_clk {
 	DW_PCIE_DBI_CLK,
 	DW_PCIE_MSTR_CLK,
@@ -569,6 +576,7 @@ struct dw_pcie {
 	unsigned long		caps;
 	int			num_lanes;
 	int			max_link_speed;
+	enum dw_pcie_refclk_mode refclk_mode;
 	u8			n_fts[2];
 	struct dw_edma_chip	edma;
 	phys_addr_t		edma_reg_phys;
@@ -665,6 +673,12 @@ static inline u16 dw_pcie_readw_dbi(struct dw_pcie *pci, u32 reg)
 	return dw_pcie_read_dbi(pci, reg, 0x2);
 }
 
+static inline bool dw_pcie_refclk_is_separate(struct dw_pcie *pci)
+{
+	return pci->refclk_mode == DW_PCIE_REFCLK_MODE_SRNS ||
+	       pci->refclk_mode == DW_PCIE_REFCLK_MODE_SRIS;
+}
+
 static inline void dw_pcie_writeb_dbi(struct dw_pcie *pci, u32 reg, u8 val)
 {
 	dw_pcie_write_dbi(pci, reg, 0x1, val);
-- 
2.56.1

