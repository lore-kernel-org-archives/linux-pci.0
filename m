Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.209.128.186
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798684126;
	b=uEECOYtnUQ7R/3jb1WOQGV/OLf71ttZcQu8X55/HThy8X90+tVTp6uWHaSehM/E9f8MC
	 Kl58J15Tz2u7i/lIkN/CaL00M9j+3f5npUGdmCYqoqqKeHsbnWmq0h/ZI9CG93vV+LWWt
	 /ZWppRW4VTlynGoZoKCy1HoxBxGUT4lK2rZjd2rEc2KSyNnYj9YgVcrpL4ENKLNzBILea
	 kKM4SaPy3y+Iv9jpCetle6HWN6ko4LbtXzKRxczBm7qFNjzyJ2On0G83jj4KCNjIiVAlO
	 HkRFAlVua2L/7CQruvrm3ncxlD35BZBlK5Jn5Wm1cmF625G65ltf05TS26qdBTKFL+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798684126;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=wp5lKpDYGE0LU4qO+b7zrBNDO++vV5iZjQ1nWcjR/ks=;
	b=LfYHAkrJC/X2lHBnEj+/BMGOMXWtOsmpJ7cGcdLl+PAOS/5/WJJ6aryNQs4UkABTJ8HA
	 QdjYzatFTqOVIMXFEZ/Rt3THnvGGLTGiQlXqUVlf+HpQCXFvcmlO4EpTvJxM54CSwmmZf
	 CndeNapPTiXRkl0lsOUHS6khvOnPae/MsUKQVkZVvPSg/Z7pXIgiboynT3OAVgb8rnWA1
	 1K62QiwNyuCQEiPeRBxdeSZual81Hj7k6gTtL7VNpKWUu06yLxFyreAcP9TAMVFedOQBu
	 Kzui6FM11sB68+HoL3y9bfDFy03svSV14mcZWpYZ/U6Xzwxl3sAccaNRuurloPCwtqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=YKS4Bo6R;
	arc=none smtp.remote-ip=103.209.128.186
Received: from mail-m128186.netease.com (mail-m128186.netease.com [103.209.128.186])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B71606A31F
	for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 02:28:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B71606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=YKS4Bo6R
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72cdd881e;
	Thu, 31 Dec 2026 10:28:34 +0800 (GMT+08:00)
From: Shawn Lin <shawn.lin@rock-chips.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	Manivannan Sadhasivam <mani@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Ja Mozart <zhangtao.ma@rock-chips.com>,
	linux-pci@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	Shawn Lin <shawn.lin@rock-chips.com>
Subject: [RFC PATCH] PCI: dwc: Support relocating Port Logic registers
Date: Thu, 31 Dec 2026 10:28:25 +0800
Message-Id: <20261231022825.3167024-1-shawn.lin@rock-chips.com>
X-Mailer: git-send-email 2.25.1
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
X-HM-Tid: 0aa2c9ed7cc903a4kunmbba076921286fc
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTk1CVhkYH0pNQ0pCGU5JQ1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSE
	tNT01VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=YKS4Bo6R6kC6XNEO5yh426PluhrV4CtckZPAVUj7ZHi5kAnCtVExgfit8JzlwtpB9WhFiQ4Z6Pe3tfjRTBly1dnPxkVezpdU3cq0hrITXKw24J6Iyf9ahQKk2bgnSlzeERo1NWKcRZIRYPujrWq+VijEVxDPF5FR95YYWFt3E2k=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=wp5lKpDYGE0LU4qO+b7zrBNDO++vV5iZjQ1nWcjR/ks=;
	h=date:mime-version:subject:message-id:from;

The DWC core maps its Synopsys-specific Port Logic registers inside the
first 4KB of the DBI register window at offsets 0x700-0xD00.  For the
Root Port's own configuration space, the DWC core maps the 4KB
configuration offsets directly onto the same first 4KB of the DBI
register window: dw_pcie_own_conf_map_bus() and the root-bus path in
dw_pcie_ecam_conf_map_bus() return dbi_base + where.  Consequently, Root
Port configuration accesses at offsets 0x700-0xD00 alias the Port Logic
registers, exposing Synopsys-specific registers as configuration space
instead of standard PCIe capabilities.

This violates the Arm Base System Architecture (BSA) specification
DEN0094E_BSA_1.2, Section E.1 "Configuration space", rule RPCI_IN_20:
offsets 0x000-0xFFF are the PCIe configuration space and any
vendor-specific data there must be exposed through a Vendor Specific
Capability, Vendor Specific Extended Capability (VSEC), or Designated
Vendor Specific Extended Capability (DVSEC).  The Synopsys DWC PCIe DM
Controller Databook, Version 6.50a, Section 3.6.1 "Register
Configuration Space Overview" (pages 180-181) therefore recommends
setting DISABLE_CFG_MAP_PL_REG=1 for SBSA compliance, which moves the
Port Logic registers outside the configuration space to a different DBI
address range and makes them inaccessible through CFG requests.

Controllers configured this way (for example RK3668) place the Port
Logic block at a new DBI offset such as 0x400000 while keeping the
internal PL register layout.  The generic DWC core still addresses PL
registers using the legacy offsets (0x710, 0x80C, 0x890, 0x8A8, 0x8BC,
etc.), so those accesses would miss the relocated block.

Add an optional pl_offset to struct dw_pcie.  When it is zero, keep the
existing DBI address translation untouched.  When a glue driver sets it
to the new Port Logic base offset, dw_pcie_read_dbi()/write_dbi()
translate only the legacy PL range [0x700, 0x1000) to
pl_offset + (reg - 0x700).

This centralizes the PL redirection in the DWC core instead of requiring
glue drivers to provide custom read_dbi/write_dbi callbacks, and all
existing platforms continue to use the legacy layout because pl_offset
defaults to zero.

Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
---
This is likely RFC material, as the new SoC that uses it is still pre-silicon.
That said, I'd like to post this patch publicly to get broader review and confirm
whether this is the right way to handle it.

 drivers/pci/controller/dwc/pcie-designware.c | 8 ++++++++
 drivers/pci/controller/dwc/pcie-designware.h | 4 ++++
 2 files changed, 12 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-designware.c b/drivers/pci/controller/dwc/pcie-designware.c
index 406ee339ad28..ff59a281af72 100644
--- a/drivers/pci/controller/dwc/pcie-designware.c
+++ b/drivers/pci/controller/dwc/pcie-designware.c
@@ -392,6 +392,10 @@ u32 dw_pcie_read_dbi(struct dw_pcie *pci, u32 reg, size_t size)
 	int ret;
 	u32 val;
 
+	if (pci->pl_offset &&
+	    reg >= DW_PCIE_PL_LEGACY_BASE && reg < DW_PCIE_PL_LEGACY_END)
+		reg = pci->pl_offset + reg - DW_PCIE_PL_LEGACY_BASE;
+
 	if (pci->ops && pci->ops->read_dbi)
 		return pci->ops->read_dbi(pci, pci->dbi_base, reg, size);
 
@@ -407,6 +411,10 @@ void dw_pcie_write_dbi(struct dw_pcie *pci, u32 reg, size_t size, u32 val)
 {
 	int ret;
 
+	if (pci->pl_offset &&
+	    reg >= DW_PCIE_PL_LEGACY_BASE && reg < DW_PCIE_PL_LEGACY_END)
+		reg = pci->pl_offset + reg - DW_PCIE_PL_LEGACY_BASE;
+
 	if (pci->ops && pci->ops->write_dbi) {
 		pci->ops->write_dbi(pci, pci->dbi_base, reg, size, val);
 		return;
diff --git a/drivers/pci/controller/dwc/pcie-designware.h b/drivers/pci/controller/dwc/pcie-designware.h
index f5ed1c16256e..0bc819cd85ec 100644
--- a/drivers/pci/controller/dwc/pcie-designware.h
+++ b/drivers/pci/controller/dwc/pcie-designware.h
@@ -40,6 +40,9 @@
 #define DW_PCIE_VER_540A		0x3534302a
 #define DW_PCIE_VER_562A		0x3536322a
 
+#define DW_PCIE_PL_LEGACY_BASE		0x700
+#define DW_PCIE_PL_LEGACY_END		0x1000
+
 #define __dw_pcie_ver_cmp(_pci, _ver, _op) \
 	((_pci)->version _op DW_PCIE_VER_ ## _ver)
 
@@ -552,6 +555,7 @@ struct dw_pcie {
 	void __iomem		*dbi_base;
 	resource_size_t		dbi_phys_addr;
 	void __iomem		*dbi_base2;
+	u32			pl_offset;
 	void __iomem		*atu_base;
 	void __iomem		*elbi_base;
 	resource_size_t		atu_phys_addr;
-- 
2.25.1

