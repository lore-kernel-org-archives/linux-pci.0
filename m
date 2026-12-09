Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820161;
	b=1I3c+Coje7T4wDVorTbLJoAHMeY9+ZR2Zsw+FwpN9MNbUvWAEv+YfGOKpNHaa1M+rb/K
	 I/X8Sxh7oxdQgfx/kuRGkpfnSfD6w2/ikUkJqKv8Tzcy3/L6/KpdH1Y/hsKOGJrVKOSd2
	 oTkn/r5zM/MLxoXBIjAL5Zl+lA3ugpk4NjfkFemEUVMhHLkY3lm7U7tqwBEatnLbNG9uu
	 aiDiwNlj67YwmQDmdyLKQlBPw4Sx8Db0mdQcLjC0OhSoUcviBrGAv833P177F9dRAmN7d
	 UrC6O6IhIPjDOVJYTtrXO79E1PBpnIYqRkwIGo9ZQqbR419Xnpal2KEebZHbWN79e+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820161;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Ur0DMd24C78uxl8wJ0QHJJvLrDum/NydQgWldvt7Fgk=;
	b=HSp/Te9K40hLvtxKn/t9IF9z2GmpGGMbyX1GY8gZE4Yp7OvBkYNGLrXBti/6/CPlFoXO
	 yDO/Gmui2xIHNoXacVBjcRB+B+8iIHUgFIQ/CGZozzEqxz7vFrDusiHhqX6FI87mCdJhL
	 zlCsZJZ2AI/fj5eJ7QHzrhFHlcQf+5KuEdk7zHH/nc5obKAtbDrYaWn3HsElVyGgwXxs5
	 aAAhw9QK4jEwlrPHyx2Sr9yiaurYnrY0jWXWXsf23H7frVyRTcMooirHX3/gytZ6bAYGh
	 1X0AgQY6bJtCGVMw4wyOfLmeGEdFhNXTPAfe2RDE5zj6iVDHfgvGkxm8crvYNkTV3sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="O/mpVcAL";
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD74C606A33F;
	Wed,  9 Dec 2026 12:42:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD74C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=O/mpVcAL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Ur
	0DMd24C78uxl8wJ0QHJJvLrDum/NydQgWldvt7Fgk=; b=O/mpVcALrjyk4PX03K
	7kfaC0MQQ8wsyPIK1CwCveM+At3AKjKMF8dAgbhJJDYDeOynGggy9cLX5BxQmLxF
	bOXzCB+bdau98K4+46zLf1GjrNPzz9ZLYWha4Xo+/lFp+LNuPmg2oQHjhuVfc/I1
	dSgqToQHRLqderStQCOl/iumo=
Received: from Precision-7960.. (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDnD_WdTBlrrJ3_Ng--.5771S3;
	Wed, 09 Dec 2026 20:42:08 +0800 (CST)
From: Hans Zhang <18255117159@163.com>
To: bhelgaas@google.com,
	mani@kernel.org,
	lpieralisi@kernel.org,
	kwilczynski@kernel.org
Cc: a-garg7@ti.com,
	robh@kernel.org,
	mpillai@cadence.com,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hans Zhang <18255117159@163.com>,
	Kai Xia <503536682@qq.com>
Subject: [PATCH 1/2] PCI: cadence: Add ECAM support for HPA controllers
Date: Wed,  9 Dec 2026 20:41:39 +0800
Message-ID: <20261209124140.1766075-2-18255117159@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209124140.1766075-1-18255117159@163.com>
References: <20261209124140.1766075-1-18255117159@163.com>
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
X-CM-TRANSID:_____wDnD_WdTBlrrJ3_Ng--.5771S3
X-Coremail-Antispam: 1Uf129KBjvJXoW3GF1rKFWDZr4ruF1xWw17KFg_yoW7ZrWfpa
	y3WFWftF4ktw15uFZ7A3WrXanxAFZYva9rKws7Gr12vF1fCryUCF10q3Z8KFZxKFZrXw4f
	X3yqkr9rJr4YgFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pE2Q6JUUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC7ABcAGsZTKCxvQAA3i

HPA (High Performance Architecture) Cadence PCIe controllers can access
the configuration space of downstream devices through ECAM instead of the
ATU-based single function configuration region.  In this mode the
controller operates in SBSA mode and outbound region 0 routes the ECAM
address window to the configuration space.

Add cdns_pcie_hpa_create_region_for_ecam() to program the SBSA control
register, the root port request ID, the primary/secondary/subordinate bus
numbers and outbound region 0 for ECAM accesses, and use it when the glue
driver sets the ecam_supported flag.

The ECAM window base address is programmed with 1 MiB granularity because
each bus maps to a 1 MiB configuration space; the full 256 MiB alignment
implied by a 256-bus range does not apply here since each controller is
assigned a smaller bus range.  The PCIe-side region is sized to cover the
full 256 MiB ECAM space (2^28) so that all 256 possible buses can be
addressed.

Co-developed-by: Kai Xia <503536682@qq.com>
Signed-off-by: Kai Xia <503536682@qq.com>
Signed-off-by: Hans Zhang <18255117159@163.com>
---
 .../cadence/pcie-cadence-host-hpa.c           | 93 ++++++++++++++++++-
 1 file changed, 92 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/cadence/pcie-cadence-host-hpa.c b/drivers/pci/controller/cadence/pcie-cadence-host-hpa.c
index 54d7221f775e..741af2558ba4 100644
--- a/drivers/pci/controller/cadence/pcie-cadence-host-hpa.c
+++ b/drivers/pci/controller/cadence/pcie-cadence-host-hpa.c
@@ -187,6 +187,95 @@ static int cdns_pcie_hpa_host_init_root_port(struct cdns_pcie_rc *rc)
 	return 0;
 }
 
+static void cdns_pcie_hpa_create_region_for_ecam(struct cdns_pcie_rc *rc)
+{
+	struct pci_host_bridge *bridge = pci_host_bridge_from_priv(rc);
+	struct resource *cfg_res = rc->cfg_res;
+	struct cdns_pcie *pcie = &rc->pcie;
+	struct resource_entry *entry;
+	resource_size_t size;
+	u32 busnr = 0, secbus = 0, subbus = 0;
+	u32 rp_bdf, rc_bus_nr;
+	u32 value;
+	int nbits;
+
+	entry = resource_list_first_type(&bridge->windows, IORESOURCE_BUS);
+	if (entry) {
+		busnr = entry->res->start;
+		secbus = (busnr < 0xff) ? busnr + 1 : 0xff;
+		subbus = entry->res->end;
+	}
+
+	size = resource_size(cfg_res);
+	nbits = fls64(size - 1);
+	if (nbits < 8)
+		nbits = 8;
+
+	rp_bdf = (busnr & 0xff) << 8;
+	rc_bus_nr = ((subbus & 0xff) << 16) | ((secbus & 0xff) << 8) |
+		    (busnr & 0xff);
+
+	cdns_pcie_hpa_writel(pcie, REG_BANK_AXI_SLAVE,
+			     CDNS_PCIE_HPA_TAG_MANAGEMENT, 0x200000);
+
+	/* Take slave error response as OKAY */
+	cdns_pcie_hpa_writel(pcie, REG_BANK_AXI_SLAVE, CDNS_PCIE_HPA_SLAVE_RESP,
+			     0x0);
+	cdns_pcie_hpa_writel(pcie, REG_BANK_AXI_SLAVE,
+			     CDNS_PCIE_HPA_SLAVE_RESP + 0x4, 0x0);
+
+	/* Program the root port request ID with the root port BDF */
+	cdns_pcie_hpa_writel(pcie, REG_BANK_IP_REG, I_ROOT_PORT_REQ_ID_REG,
+			     rp_bdf);
+
+	/* Program the primary, secondary and subordinate bus numbers */
+	cdns_pcie_hpa_writel(pcie, REG_BANK_RP, I_PCIE_BUS_NUMBERS, rc_bus_nr);
+
+	/* Enable SBSA (ECAM) mode */
+	value = cdns_pcie_hpa_readl(pcie, REG_BANK_IP_REG, LM_HAL_SBSA_CTRL);
+	value |= BIT(0);
+	cdns_pcie_hpa_writel(pcie, REG_BANK_IP_REG, LM_HAL_SBSA_CTRL, value);
+
+	/*
+	 * Program outbound region 0 with the ECAM window base address on the
+	 * AXI side and the region size.  The base address is 1 MiB aligned
+	 * because each bus maps to a 1 MiB configuration space, and the low
+	 * 6 bits of the register encode the region size as 2^nbits.
+	 */
+	cdns_pcie_hpa_writel(pcie, REG_BANK_AXI_SLAVE,
+			     CDNS_PCIE_HPA_AT_OB_REGION_CPU_ADDR0(0),
+			     (lower_32_bits(cfg_res->start) & GENMASK(31, 20)) |
+			     (nbits - 1));
+	cdns_pcie_hpa_writel(pcie, REG_BANK_AXI_SLAVE,
+			     CDNS_PCIE_HPA_AT_OB_REGION_CPU_ADDR1(0),
+			     upper_32_bits(cfg_res->start));
+
+	/* Type 1 configuration request to the downstream bus range */
+	cdns_pcie_hpa_writel(pcie, REG_BANK_AXI_SLAVE,
+			     CDNS_PCIE_HPA_AT_OB_REGION_DESC0(0),
+			     CDNS_PCIE_HPA_AT_OB_REGION_DESC0_TYPE_CONF_TYPE1);
+	cdns_pcie_hpa_writel(pcie, REG_BANK_AXI_SLAVE,
+			     CDNS_PCIE_HPA_AT_OB_REGION_DESC1(0),
+			     CDNS_PCIE_HPA_AT_OB_REGION_DESC1_BUS(busnr));
+
+	/*
+	 * The PCIe-side address of the region is 0 because the target bus,
+	 * device and function of a configuration access are carried in the
+	 * descriptor.  The region size must still cover the full 256 MiB ECAM
+	 * space (2^28), one MiB per possible bus, so that all 256 buses can
+	 * be addressed.
+	 */
+	cdns_pcie_hpa_writel(pcie, REG_BANK_AXI_SLAVE,
+			     CDNS_PCIE_HPA_AT_OB_REGION_PCI_ADDR0(0),
+			     CDNS_PCIE_HPA_AT_OB_REGION_PCI_ADDR0_NBITS(28));
+	cdns_pcie_hpa_writel(pcie, REG_BANK_AXI_SLAVE,
+			     CDNS_PCIE_HPA_AT_OB_REGION_PCI_ADDR1(0), 0x0);
+	cdns_pcie_hpa_writel(pcie, REG_BANK_AXI_SLAVE,
+			     CDNS_PCIE_HPA_AT_OB_REGION_CTRL0(0),
+			     CDNS_PCIE_HPA_AT_OB_REGION_CTRL0_SUPPLY_BUS |
+			     CDNS_PCIE_HPA_AT_OB_REGION_CTRL0_SUPPLY_DEV_FN);
+}
+
 static void cdns_pcie_hpa_create_region_for_cfg(struct cdns_pcie_rc *rc)
 {
 	struct cdns_pcie *pcie = &rc->pcie;
@@ -235,7 +324,9 @@ static int cdns_pcie_hpa_host_init_address_translation(struct cdns_pcie_rc *rc)
 	struct resource_entry *entry;
 	int r = 0, busnr = 0;
 
-	if (!rc->ecam_supported)
+	if (rc->ecam_supported)
+		cdns_pcie_hpa_create_region_for_ecam(rc);
+	else
 		cdns_pcie_hpa_create_region_for_cfg(rc);
 
 	entry = resource_list_first_type(&bridge->windows, IORESOURCE_BUS);
-- 
2.43.0

