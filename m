Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.52.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507265;
	b=EjsAXsc8txlXnHhzKFbY+taARLq1ejs6lAImGeUxFHzdILH1RSue0F+//NwJfcW/ggKn
	 kBP+DRaTef3VMJ5nPt03mItjrgr/lbJN5DB67Wy/6q6EOuQcGLe64MH3+EKQI3/c1j0iS
	 veG4vuTkX53vSmz8KjpF82UNgH9kUB9f3TNu4SRggbFnfMNtwRNQeVnzGLINOk39dy211
	 y9SOYAbO0PdF4hH6SL3Kf5uWlgUyeRzQ+CMzLV8IVOOB6Pga1j5yV/2hdtZX8wwtsoEhl
	 MKmMu552kKVylLgmkZwI+UZc6T8wsnfQIpNgNjlecxW5x9PDA4QXHc/kNrUh9oKkMdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507265;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=3eZTRlPvF1lY16hFDWgU6JxrWwYhubBRDSK+Hnf49VY=;
	b=rKVRfsWhs7Nten7pS1yNlZ9KoC/bwewS3LYzDZOMN3oo1hEHi8AHue5L1sPvmQk/7L8F
	 w+60h6PYq7TvcDIrw/32D4wGQ2TcFJISb5PDeD/rCJnsYiCNa1jDGOpq1xO7vawFGQOEM
	 fbBXopMssqJG9+DCnio0V8DN2oP0CYKUNtRgI3XHQj+TzwNt1lPHgMHKRLqlU1ra0Isak
	 icyA6B3CPebWf3hnEZiNZkAYrkExw68qGUvMfJI702/i/cUSJqqsr4jzhSw0giQxMZp0t
	 Ef4toOU7PnBR3tRsCgiAQooIGkGw267Vm/OhrCTb+6BDifPXj16S54LFpIKtgBYkfpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=AeP6pwqJ;
	arc=none smtp.remote-ip=160.236.52.41
Received: from mail-m1602365241.xmail.ntesmail.com (mail-m1602365241.xmail.ntesmail.com [160.236.52.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 926FD606A329
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 11:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 926FD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=AeP6pwqJ
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 714dca687;
	Thu, 17 Dec 2026 19:34:10 +0800 (GMT+08:00)
From: Shawn Lin <shawn.lin@rock-chips.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-pci@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	Niklas Cassel <cassel@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ja Mozart <zhangtao.ma@rock-chips.com>,
	Shawn Lin <shawn.lin@rock-chips.com>
Subject: [PATCH v2] PCI: dw-rockchip: Configure RC port BDF from root bus number
Date: Thu, 17 Dec 2026 19:34:02 +0800
Message-Id: <20261217113402.2759678-1-shawn.lin@rock-chips.com>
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
X-HM-Tid: 0aa283c7fa8803a4kunm7efdcff8bafdc
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTBgaVk5KGEtPTh9IGkwYGlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=AeP6pwqJTzl+//ekWhHpUhxy4o6EdhovGQdXzMg7Dyn2dQAXSGXEI9+5Tn6oO5YA0beIjtMAhFtS8yDB+dshMotvJS0qyPjYK82JtZJlzZ3mjvnGS5VJcqpf/vJSXdFjGE/KX08SvchxOR2iNqjQR12NMiBNwWrlfU3GzKw0/UU=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=3eZTRlPvF1lY16hFDWgU6JxrWwYhubBRDSK+Hnf49VY=;
	h=date:mime-version:subject:message-id:from;

According to the Synopsys DWC PCIe databook, section 3.1.1 "Bus and
Device Number":

  For Downstream Ports, you must configure the bus and device number
  using the app_bus_num and app_dev_num input signals to set the bus
  and device number respectively, in the Requester ID.  The
  PL_APP_BUS_DEV_NUM_STATUS register reflects the value of the bus and
  device number configured by your application.

The RC port's Requester ID comes from PCIE_CLIENT_PORT_BDF (app_bus_dev
and app_dev_num), which resets to bus 0 and device 0.  If the root bus
is assigned a non-zero bus number, the port's Requester ID no longer
matches the BDF of the root bus.

Program PCIE_CLIENT_PORT_BDF with the root bus number taken from the
DT bus-range resource before starting the link; the device number
stays at its reset value 0.  The register's upper 16 bits are per-bit
write enables, handled by FIELD_PREP_WM16().

Fixes: 0e898eb8df4e ("PCI: rockchip-dwc: Add Rockchip RK356X host controller driver")
Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
---

Changes in v2:
- Only pass bus number as we hardcode the dev number.
- Add fixes tag (Sashiko)

 drivers/pci/controller/dwc/pcie-dw-rockchip.c | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-dw-rockchip.c b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
index a5364c51a526..06530824945c 100644
--- a/drivers/pci/controller/dwc/pcie-dw-rockchip.c
+++ b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
@@ -81,6 +81,10 @@
 #define PCIE_CLIENT_MSG_GEN		0x34
 #define  PME_TURN_OFF			FIELD_PREP_WM16(BIT(4), 1)
 
+/* Port Requester ID (BDF) Register */
+#define PCIE_CLIENT_PORT_BDF		0x280
+#define  PCIE_CLIENT_BDF_BUS_MASK	GENMASK(15, 8)
+
 /* RASDES TBA information */
 #define PCIE_CLIENT_CDM_RASDES_TBA_INFO_CMN	0x154
 #define  PCIE_CLIENT_CDM_RASDES_TBA_L1_1	BIT(4)
@@ -149,6 +153,13 @@ static void rockchip_pcie_writel_apb(struct rockchip_pcie *rockchip, u32 val,
 	writel_relaxed(val, rockchip->apb_base + reg);
 }
 
+static void rockchip_pcie_set_port_bdf(struct rockchip_pcie *rockchip, u8 bus)
+{
+	rockchip_pcie_writel_apb(rockchip,
+				 FIELD_PREP_WM16(PCIE_CLIENT_BDF_BUS_MASK, bus),
+				 PCIE_CLIENT_PORT_BDF);
+}
+
 static void rockchip_pcie_intx_handler(struct irq_desc *desc)
 {
 	struct irq_chip *chip = irq_desc_get_chip(desc);
@@ -445,9 +456,19 @@ static void rockchip_pcie_stop_link(struct dw_pcie *pci)
 static int rockchip_pcie_host_init(struct dw_pcie_rp *pp)
 {
 	struct dw_pcie *pci = to_dw_pcie_from_pp(pp);
+	struct rockchip_pcie *rockchip = to_rockchip_pcie(pci);
+	struct resource_entry *bus;
+	u8 bus_num = 0;
 
 	pci->dbi_base2 = pci->dbi_base + PCIE_TYPE0_HDR_DBI2_OFFSET;
 
+	/* Configure the RC port Requester ID from the root bus number */
+	bus = resource_list_first_type(&pp->bridge->windows, IORESOURCE_BUS);
+	if (bus)
+		bus_num = (u8)bus->res->start;
+
+	rockchip_pcie_set_port_bdf(rockchip, bus_num);
+
 	rockchip_pcie_configure_l1ss(pci);
 	rockchip_pcie_enable_l0s(pci);
 	pp->bridge->reset_root_port = rockchip_pcie_rc_reset_root_port;
-- 
2.25.1

