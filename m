Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797533814;
	b=jOi1wzjF22cCE2cqJge+G5f1fOsV6f2gy6q+36mSoFkWSYvu3mZdG9iULmpwyVaOuHQc
	 2iQUp5XsIe9tK/0nhzFTF+bbl6EKNXLwrpmNoQYKk1dzor1o9+W1qJl0X5W1JyD9mmGD7
	 d5b/jAVESmXYOQ9EcqngWV1u2tQdbv7ZP524enYK9rWyjfB6X8FJVizd7mPKW5X59I0qE
	 Ldrc1d9+x1hADxO5VmtJLLYxmSEPyv/TBqRBBSEjcJqWoKQ/zIJHqokIJps2yG/3Jio5Y
	 xSjmrkDxnN8VHt/vqOCrw/reOB3iNB8zF8eqXhEAQuDDoF3QsQeFG82PKoOka2/anJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533814;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q8Cc8SqobGYDE+vX3wsKG+zXHFw2CXIsJQt6KX3UDh0=;
	b=lwXmReoAwWp6bmvKtw/xt0fgH26/1cQWRO7tFyKDbrU+St7I298cjamnbZU+DOknAhfL
	 WmrlQ5p5kRE21LPQLgP41P3R1lKANxuSycL4OO5x+5grO+4Ynn9wHstzOtZtLDAzR8Vbm
	 UM32V1+gR8g4lP/ezYkdWu//TSkxPLH8yrVIwPAny37XMlorIY6sAnoxSmJdPnNGAwY9Z
	 c3dhzc+xPI8PFh1UE2gZkTU2psJNalCn9saUs6D6gngHzh1slYmGxH6MGITG5vb6p0DVt
	 fSXfGeYh/u3awG7btb1CCqLt2u4eeDID9b6Ag6mqft0ofel96ueEkO1PIPIkQYAcGHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHtQ+7VT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84BEB606A329;
	Thu, 17 Dec 2026 18:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHtQ+7VT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797533814;
	b=O0RJ+Obj1H+cYAZ8thg2CJPxiJknEXjM+NxMdML9qlZFZKCnEXyHLuzYApAHBjp01f5w
	 6ovAXB+IBEsUYBT62tlvPm1gtj+UAvK8Ya9x1zy152dM7pEfZciB4skxu1lX2hREefBPG
	 tVzpK3HA6CHpgdN0aF4P2cfUQ4syiaeqPzTl/UnW6Xx9hmDKD8aszWmTGJZoDzGZmNrWq
	 se16i2ry9Y6NF2GQtUsrCFMta+UuIesWWjVaJ1PcU5/5hJ9/HnD29MPTs9zfyn46MRAFq
	 BSOKYQAc5jrgsbBNnVOlaUIdVXAzA957Pxl24A5isiN9w/WpJleDZTCL+RePMBce/Aw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533814;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q8Cc8SqobGYDE+vX3wsKG+zXHFw2CXIsJQt6KX3UDh0=;
	b=Nz8SlRtKkY7qfLfvJ1jEw/ciGzigmCU/o4IoT9zaPLGuFPSPEBWUF7wm/cQqpSCY6LOG
	 VbuqwPWHAzolobfRV21VqmXzZVrDEIbhSCC4adeRryxgSP5tSNzQsnQVCPIk2ehxm4Ysl
	 fy0cgA5QJRkbDFQP1fL33lF75xnGk3fJ6NRxHWkyXZ37axcrwKqJBwyWvI6EHwGDQktg6
	 5Z8aKsOo0qJOyEt9D/Q0IaUIfA9NKkIx8PEFgBYZl++2EBhhVTu1m1r3cHYrB2VRFQkql
	 gYNkZYELqxhOD0FnXOtj8DP0FvI50Dicw3Ab9gqJsgndGKI5iiNuEPwPa0ahHlg4Ogg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 839181F000DA;
	Thu, 17 Dec 2026 18:56:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533814;
	bh=q8Cc8SqobGYDE+vX3wsKG+zXHFw2CXIsJQt6KX3UDh0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=MHtQ+7VT3J2TKuJ460j3j9h6+8Dc+6hta68Fiuy8IWr9n4+/RG796ThZgn8CG/1gs
	 4ujxMmiGQT6pbDk98EqnkuFxf9lU+MiwTJ/J2OOqYLsJnoHgG6igeKaODdFpDXqTcY
	 G/VEk0Fus/HMKJDSVN1tWZy9Q2LwmKKEYi8kgW+MZ5GSIYHVF/1FFBMQw24craITA5
	 K1iWL+VSKeU9nVFzWqU1oblHFSsfGHWhyKSez1fWLvrhdsnp9zlaaOiNn/5tAXApGt
	 N8Mjh5N7ILVkJ4K36i8VonM6lj9GzlZB/kML6f+ZZ4M7cph2qzmL5Llqwl19DKtPKE
	 NsDhIiLdBXr7g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 14EEE4121C;
	Thu, 17 Dec 2026 18:56:53 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 18:56:52 +0000
Subject: [PATCH v2] PCI: dwc: Do not treat all-ones read as enabled iATU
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
Message-Id: <20261217-pci-dwc-iatu-all-ones-v2-1-ad1fc5db1d0d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MPQqAMAxA4atIZgM2Q0WvIg6xjRqQKq1/IN7d4
 vgN7z2QJKokaIsHopyadA0ZVBbgZg6ToPpsoIqsIVPj5hT95VB5P5CXBdcgCRt2XNvBGxoJcrt
 FGfX+v13/vh8DwzxCZwAAAA==
X-Change-ID: 20261217-pci-dwc-iatu-all-ones-9aca76bd12f2
To: mani@kernel.org, kwilczynski@kernel.org, jingoohan1@gmail.com, 
 lpieralisi@kernel.org, bhelgaas@google.com
Cc: linux-kernel@vger.kernel.org, robh@kernel.org, 
 linux-pci@vger.kernel.org, rathodpriyank@google.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797533811; l=5923;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=YwRIY7+nAQl+UaI7O4lsathj5SZ7LW+sdt8ibTmRwWM=;
 b=9yPT+WksKKXmPQLYio++W3jBbymkhzMuqBRi6oISDy8KBg4rMMEdP3gpVZO7zsOGVya3Dwm8R
 qtj6fcjCGVGDblKYSoCfYX4G0m5VrZ+5Skkga+C3mp8yaDt257eLljz
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

dw_pcie_prog_outbound_atu(), dw_pcie_prog_inbound_atu(), and
dw_pcie_prog_ep_inbound_atu() all poll ATU_REGION_CTRL2 and return success
as soon as (val & ATU_ENABLE) is non-zero.

If the DBI or iATU register space is inaccessible (for example when the
controller clock/power is gated or an aborted read returns 0xffffffff),
U32_MAX has BIT(31) set, so (val & ATU_ENABLE) evaluates to true and
callers proceed with accesses through an unconfigured ATU.

Factor out a shared dw_pcie_wait_atu_enable() helper for the outbound and
inbound polling loops, detect an all-ones readback, and fail with -EIO
using ratelimited error logging so callers such as
dw_pcie_other_conf_map_bus() do not flood the log on repeated config
cycles.

Fixes: e9be4d78618a ("PCI: dwc: designware: Test PCIE_ATU_ENABLE bit specifically")
Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Changes in v2:
- Factor out a shared dw_pcie_wait_atu_enable() helper to cover
  dw_pcie_prog_inbound_atu() and dw_pcie_prog_ep_inbound_atu() as well.
- Use dev_err_ratelimited() for the all-ones readback error.
- Add Fixes: tag.
- Link to v1: https://lore.kernel.org/r/CANiBRxftkXbQUJaWbf2FA17rcFCAGX46ckiPqp_HKoNh+=wKBg@mail.gmail.com
---
 drivers/pci/controller/dwc/pcie-designware.c | 84 ++++++++++++----------------
 1 file changed, 35 insertions(+), 49 deletions(-)

diff --git a/drivers/pci/controller/dwc/pcie-designware.c b/drivers/pci/controller/dwc/pcie-designware.c
index 12f102f..5735723 100644
--- a/drivers/pci/controller/dwc/pcie-designware.c
+++ b/drivers/pci/controller/dwc/pcie-designware.c
@@ -15,6 +15,7 @@
 #include <linux/dma/edma.h>
 #include <linux/gpio/consumer.h>
 #include <linux/ioport.h>
+#include <linux/limits.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
 #include <linux/pcie-dwc.h>
@@ -530,12 +531,41 @@ static inline u32 dw_pcie_enable_ecrc(u32 val)
 	return val | ATU_TD;
 }
 
+static int dw_pcie_wait_atu_enable(struct dw_pcie *pci, u32 dir, int index)
+{
+	bool is_ob = dir == ATU_REGION_DIR_OB;
+	u32 retries, val;
+
+	/*
+	 * Make sure ATU enable takes effect before any subsequent config
+	 * and I/O accesses.
+	 */
+	for (retries = 0; retries < LINK_WAIT_MAX_IATU_RETRIES; retries++) {
+		val = dw_pcie_readl_atu(pci, dir, index, ATU_REGION_CTRL2);
+		if (val == U32_MAX) {
+			dev_err_ratelimited(pci->dev,
+					    "Failed to read %s iATU control\n",
+					    is_ob ? "outbound" : "inbound");
+			return -EIO;
+		}
+		if (val & ATU_ENABLE)
+			return 0;
+
+		mdelay(LINK_WAIT_IATU);
+	}
+
+	dev_err(pci->dev, "%s iATU is not being enabled\n",
+		is_ob ? "Outbound" : "Inbound");
+
+	return -ETIMEDOUT;
+}
+
 int dw_pcie_prog_outbound_atu(struct dw_pcie *pci,
 			      const struct dw_pcie_ob_atu_cfg *atu)
 {
 	u64 parent_bus_addr = atu->parent_bus_addr;
-	u32 retries, val;
 	u64 limit_addr;
+	u32 val;
 
 	if (atu->index >= pci->num_ob_windows)
 		return -ENOSPC;
@@ -581,21 +611,7 @@ int dw_pcie_prog_outbound_atu(struct dw_pcie *pci,
 		val |= ATU_DMA_BYPASS;
 	dw_pcie_writel_atu_ob(pci, atu->index, ATU_REGION_CTRL2, val);
 
-	/*
-	 * Make sure ATU enable takes effect before any subsequent config
-	 * and I/O accesses.
-	 */
-	for (retries = 0; retries < LINK_WAIT_MAX_IATU_RETRIES; retries++) {
-		val = dw_pcie_readl_atu_ob(pci, atu->index, ATU_REGION_CTRL2);
-		if (val & ATU_ENABLE)
-			return 0;
-
-		mdelay(LINK_WAIT_IATU);
-	}
-
-	dev_err(pci->dev, "Outbound iATU is not being enabled\n");
-
-	return -ETIMEDOUT;
+	return dw_pcie_wait_atu_enable(pci, ATU_REGION_DIR_OB, atu->index);
 }
 
 static inline u32 dw_pcie_readl_atu_ib(struct dw_pcie *pci, u32 index, u32 reg)
@@ -613,7 +629,7 @@ int dw_pcie_prog_inbound_atu(struct dw_pcie *pci, int index, int type,
 			     u64 parent_bus_addr, u64 pci_addr, u64 size)
 {
 	u64 limit_addr = pci_addr + size - 1;
-	u32 retries, val;
+	u32 val;
 
 	if (index >= pci->num_ib_windows)
 		return -ENOSPC;
@@ -647,28 +663,12 @@ int dw_pcie_prog_inbound_atu(struct dw_pcie *pci, int index, int type,
 	dw_pcie_writel_atu_ib(pci, index, ATU_REGION_CTRL1, val);
 	dw_pcie_writel_atu_ib(pci, index, ATU_REGION_CTRL2, ATU_ENABLE);
 
-	/*
-	 * Make sure ATU enable takes effect before any subsequent config
-	 * and I/O accesses.
-	 */
-	for (retries = 0; retries < LINK_WAIT_MAX_IATU_RETRIES; retries++) {
-		val = dw_pcie_readl_atu_ib(pci, index, ATU_REGION_CTRL2);
-		if (val & ATU_ENABLE)
-			return 0;
-
-		mdelay(LINK_WAIT_IATU);
-	}
-
-	dev_err(pci->dev, "Inbound iATU is not being enabled\n");
-
-	return -ETIMEDOUT;
+	return dw_pcie_wait_atu_enable(pci, ATU_REGION_DIR_IB, index);
 }
 
 int dw_pcie_prog_ep_inbound_atu(struct dw_pcie *pci, u8 func_no, int index,
 				int type, u64 parent_bus_addr, u8 bar, size_t size)
 {
-	u32 retries, val;
-
 	if (!IS_ALIGNED(parent_bus_addr, pci->region_align) ||
 	    !IS_ALIGNED(parent_bus_addr, size))
 		return -EINVAL;
@@ -684,21 +684,7 @@ int dw_pcie_prog_ep_inbound_atu(struct dw_pcie *pci, u8 func_no, int index,
 			      ATU_ENABLE | ATU_FUNC_NUM_MATCH_EN |
 			      ATU_BAR_MODE_ENABLE | (bar << 8));
 
-	/*
-	 * Make sure ATU enable takes effect before any subsequent config
-	 * and I/O accesses.
-	 */
-	for (retries = 0; retries < LINK_WAIT_MAX_IATU_RETRIES; retries++) {
-		val = dw_pcie_readl_atu_ib(pci, index, ATU_REGION_CTRL2);
-		if (val & ATU_ENABLE)
-			return 0;
-
-		mdelay(LINK_WAIT_IATU);
-	}
-
-	dev_err(pci->dev, "Inbound iATU is not being enabled\n");
-
-	return -ETIMEDOUT;
+	return dw_pcie_wait_atu_enable(pci, ATU_REGION_DIR_IB, index);
 }
 
 void dw_pcie_disable_atu(struct dw_pcie *pci, u32 dir, int index)

---
base-commit: 63d15e87560da6705417879843fda784582891ab
change-id: 20261217-pci-dwc-iatu-all-ones-9aca76bd12f2

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


