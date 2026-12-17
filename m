Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.79.60.248
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480423;
	b=KbmZCLUV22XUl0bUvpksbP5LhptXuwlJ7/8WKCHUQJ9ZOQ2G5AARJl0F5t8unfwRW5G6
	 BPKro7HDuPhLHQi3xDZ/3NFtTyFUDLepZwjAGPuvswxaEgfo+4kkmNYNUs64CP+h9Zowg
	 iNWafzQ0Gm/6UyE52wMxP8QobKkCoS3tDz54rnuQ3C0uhbr8FXVaH7Hq6E2rYeL6AHpXW
	 KLn86BJDXWrzpLfs6FsI5ql+161tREt3y4jyCPT2oLXOXjgbr+RsFWGj/hhw5UciGijqW
	 LXvB/EsD8TgW47DNoCeZOnTATEMUEAmjA/0N+eV9+Tw+ilI/20iVJs+EVbnDAsyTqOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480423;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=EodEKSmk5nUjZbFbtb6+mjcKw+qtm1xL5+p4yGmqGRk=;
	b=ZwwW+j/7mGDZGmBQ6rFc2cQTIVnyBQZtjuwUFzAvBt64R6yo4GczTMG30BAHjkglt9z/
	 qq+EuL2GLhn//SgLD225i5f3NnEyfoB9tSQCbNk0/9LkDXRJV5rVREesw9/eknjEBi05H
	 tOC21MJjTmm1XUn31NFvGLgNQP/p2FO8emq2CnIknWMxnr86udoz2cdKEJpTvlg9SfnYB
	 SKW0MRKA9fpt5NAtq9NrdwgY5xFyIxNScGt3PjIbsxKXhLiO3SFM+VVuP4jk5do6vXNTX
	 FnPb5P65w1itr9R+kdrKy6zAiD/tZQn/TGq9DRDkmu4Z35f9OUebEIfkXNFs48Qn2RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Cjv3K9Yh;
	arc=none smtp.remote-ip=210.79.60.248
Received: from mail-m60248.netease.com (mail-m60248.netease.com [210.79.60.248])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 320AB606A327
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 04:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 320AB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Cjv3K9Yh
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 713df3e83;
	Thu, 17 Dec 2026 12:06:51 +0800 (GMT+08:00)
From: Shawn Lin <shawn.lin@rock-chips.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-pci@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	Niklas Cassel <cassel@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ja Mozart <zhangtao.ma@rock-chips.com>,
	Shawn Lin <shawn.lin@rock-chips.com>
Subject: [PATCH] PCI: dw-rockchip: Configure RC port BDF from root bus number
Date: Thu, 17 Dec 2026 12:06:39 +0800
Message-Id: <20261217040639.1249723-1-shawn.lin@rock-chips.com>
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
X-HM-Tid: 0aa2822e703003a4kunm1289ff3b71e7b
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGklMVhkaHk8aQkNCSRoYHVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=Cjv3K9YhkMHvNfARGwI+b0OSoOUN5BNCgTmSCoIuguqBEPJ32BCtCYQmt03EQhT9cnUsmys+XEmuV7YyoejyHiG7elnRxym3WWbu/kKgy2bbldaPqdJ1zwQiyqxTpKQFluAlj+0uy/jUdW7hOd9KhdCjLSEbJyqTbQUl690KxJY=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=EodEKSmk5nUjZbFbtb6+mjcKw+qtm1xL5+p4yGmqGRk=;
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
DT bus-range resource and device number 0 before starting the link.
The register's upper 16 bits are per-bit write enables, handled by
FIELD_PREP_WM16().

Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
---

 drivers/pci/controller/dwc/pcie-dw-rockchip.c | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-dw-rockchip.c b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
index a5364c51a526..03501a70750a 100644
--- a/drivers/pci/controller/dwc/pcie-dw-rockchip.c
+++ b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
@@ -81,6 +81,11 @@
 #define PCIE_CLIENT_MSG_GEN		0x34
 #define  PME_TURN_OFF			FIELD_PREP_WM16(BIT(4), 1)
 
+/* Port Requester ID (BDF) Register */
+#define PCIE_CLIENT_PORT_BDF		0x0280
+#define  PCIE_CLIENT_BDF_BUS_MASK	GENMASK(15, 8)
+#define  PCIE_CLIENT_BDF_DEV_MASK	GENMASK(7, 3)
+
 /* RASDES TBA information */
 #define PCIE_CLIENT_CDM_RASDES_TBA_INFO_CMN	0x154
 #define  PCIE_CLIENT_CDM_RASDES_TBA_L1_1	BIT(4)
@@ -149,6 +154,17 @@ static void rockchip_pcie_writel_apb(struct rockchip_pcie *rockchip, u32 val,
 	writel_relaxed(val, rockchip->apb_base + reg);
 }
 
+static void rockchip_pcie_set_port_bdf(struct rockchip_pcie *rockchip,
+				       u8 bus, u8 dev)
+{
+	u32 val;
+
+	val = FIELD_PREP_WM16(PCIE_CLIENT_BDF_BUS_MASK, bus) |
+	      FIELD_PREP_WM16(PCIE_CLIENT_BDF_DEV_MASK, dev);
+
+	rockchip_pcie_writel_apb(rockchip, val, PCIE_CLIENT_PORT_BDF);
+}
+
 static void rockchip_pcie_intx_handler(struct irq_desc *desc)
 {
 	struct irq_chip *chip = irq_desc_get_chip(desc);
@@ -445,9 +461,19 @@ static void rockchip_pcie_stop_link(struct dw_pcie *pci)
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
+	rockchip_pcie_set_port_bdf(rockchip, bus_num, 0);
+
 	rockchip_pcie_configure_l1ss(pci);
 	rockchip_pcie_enable_l0s(pci);
 	pp->bridge->reset_root_port = rockchip_pcie_rc_reset_root_port;
-- 
2.25.1

