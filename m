Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797597339;
	b=v8dsLlxnMpIh08SoKYondpHfFHj1u1Kl5sopbcrnKEpbq99GKGMW6i602oReEsKwFG1x
	 JPBwZ7NpHir96fB3cB76/oBuVnR8HNkd6To6Rawlfzdsxi8jdvjjHMu4useHgFTaMuQ0D
	 XDRNBjjsF/5wTJNlCCIlkMP+JGi+CSIUVqpKXGRgxDwEj6l8DOtywNdE8P8CSNqKt7nuh
	 +TI+08orXb1SM+DBqhLKBxLZEBOovlwmPRVfF8DLT2ztyDtHVMcCi4T1rFlZFvlXXMlNu
	 WP4cpn9sgJqnPpp0yKupl2J61g/30kKg/GX0tlranbmXDelf0r7j9R2B2xloQ88/PwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597339;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xDKISoQsUt3IzNNszb33EOGq94MqRTXzn6+eYlbn5a4=;
	b=oNytk3M4+a6/h4tCZSmpNy3yYTXxRdUCV8sAYzuAaupRnN2sHRE6e0+FLz9brhVt4+tL
	 ZZ0RBu03UjoWqOa05txqFaCvWuc9Lj4kv3l9Ct5gh5hEZJBgWqa50cike4+3HBFaaTJCn
	 3My9D5qZ6jN5XnvNwa7EdNDGS5ZXEWA/fyxqyQa15J3Sd5Xcyg0LNzA2xSssVJnzJRGfi
	 xMz9iwh6S2eXb74fAmPY3fA1MY6Ryh2g5XYcBXjL8/L+EHIppS/KL3+4dlsV8wFeJwqJs
	 qkYIUV2X1K1Y3tqJ6OLmHS0HZ8cWmM1acA+DVLmBfdXV3Trl2Z5sKxXGTz49WHcxIgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+kXzXXU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E78E606A683;
	Fri, 18 Dec 2026 12:35:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+kXzXXU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797597339;
	b=BVt5zGFBJ3YxFdtJc8omqvC7AUYCYBACJZeg2EhQI32HoG73TBa8j9xQ1f1+RasFAaRh
	 UmnLiv8cL9bfoJ25hAZqqJUoYVUqTY6R3DFb4cY06dxRmittc98yi52MYq0l23Z8WK2c8
	 XK1bYjxt9xxJjRnneEQ0C1uzFjAJHB9D8RVDEkc+M4xy19nCBURctpo7cb8UppIT/SA1L
	 QWJwMFikxA8M22UiNvWiRvfCe71TMwN5yjSedbGePw1T33x8tRYVWtAwPodOvV3p//VHJ
	 /VqSX0RC6MMX/vYRqviWUjQkmkzS96ernxC/Ba9DYWXIBm6FRolEEdwzC1loamVcVCg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797597339;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xDKISoQsUt3IzNNszb33EOGq94MqRTXzn6+eYlbn5a4=;
	b=b8KP4EHztW4Drg7oMamWeaXlfDKo7gRyFcxAH9paNNKzvZONNi+J42ECK4ggIHDLz+IO
	 WaiWSSs3xbQpQ87JC6k8Z+BIwHKPVGicRh8KsZlIPk3KKgmPz7hTY0bu8OE7Z/FaYrrX5
	 oaD6COQ0fuhxfWaTPbw3VEs1+4gfEzAreIoXUQ8y779pt9awZwuJYu4fTIYbwwoMaGMnZ
	 1GpvO7je17onzMPcIv1dZ73fy+g/nR4fQ+yWztYxk8L7aWMBZ7BIQ29xkmkoPh3KiG8P3
	 5PEd3jCbQDtMbi1MbhmT/zM3HcAggUsPI20hU5Bs8Z8g8Cgb1/Om5HfOFOVh59NkfPw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 70C731F000DB;
	Fri, 18 Dec 2026 12:35:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797597339;
	bh=xDKISoQsUt3IzNNszb33EOGq94MqRTXzn6+eYlbn5a4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=X+kXzXXU0kY/nG+QEkKENMtLZZBInpoeDNVaZJD5tuP+TLgRgoewrGY8ppomAdaS0
	 dItkoT0fTAb9qCR2SLg7bnwtVpm08mgcAEcMJ4y4tKV4O9YLl6Ox/GEuE1v4719HmB
	 VtORb7fp7gS78HIpMRz5BvX0Q1+Ke9/qANsQdymoGu/uqym9hGqL7D9ZR6Xp2N++5I
	 vQVItcxSNybUpIaKH+i65VzxHmP46emR75PPuipt+Uyx6NE3HqdQ7GCPmvIRP5b0iG
	 fkqyvsYw5OM2kEug23CldGFP+n72PAOthwSgRd3u+mpPzVeVAHyJLHKPudkHS5/b9m
	 lN63cVhkJYigg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C1C0C552B5;
	Fri, 18 Dec 2026 12:35:37 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 12:35:36 +0000
Subject: [PATCH v3] PCI: dwc: Do not treat all-ones read as enabled iATU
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
Message-Id: <20261218-pci-dwc-iatu-all-ones-v3-1-25fb839144da@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr0Jm7Rg6RoiuvAdhMXQKTAKUtIgaw
 t2tXMDle8l/f4PogroI92yD4FaN6qcEl1MGtuepc6iSGCinwpApcbaK8rKovDyRhwH95CLe2HJ
 ZNGKoJUjbObhW30e3qhP3GhcfPsfNSj/7r7gSGmQxrb1KYySXRzeyDmfrR6j3ff8Cx6BwlroAA
 AA=
X-Change-ID: 20261217-pci-dwc-iatu-all-ones-9aca76bd12f2
To: jingoohan1@gmail.com, lpieralisi@kernel.org, kwilczynski@kernel.org, 
 bhelgaas@google.com, mani@kernel.org
Cc: linux-kernel@vger.kernel.org, krishna.chundru@oss.qualcomm.com, 
 robh@kernel.org, rathodpriyank@google.com, linux-pci@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597335; l=6916;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=ITPHLMyzybl3+UR9xa+XBNNskDAi+g550DiZt2Xbt+4=;
 b=36rdevaH4bYIXA5LYS3tUBrvvH8vZ5hqn7VB6U4X4mVKEudIp+UIXivfVKFV5LgqAR6cLWaE0
 Nfit8p55racCj3BUO2p+fjXtw/xCsodQ/WMU6JB6d6nNH4Q91QLeZhU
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
callers proceed with accesses through an unconfigured ATU. Without this
check, downstream config accesses may not fail immediately and instead
stall until a controller completion timeout occurs (microseconds to
milliseconds depending on the controller).

Factor out a shared dw_pcie_wait_atu_enable() helper for the outbound and
inbound polling loops, detect an all-ones readback, and fail with -EIO
using ratelimited error logging so callers such as
dw_pcie_other_conf_map_bus() do not flood the log on repeated config
cycles.

Fixes: e9be4d78618a ("PCI: dwc: designware: Test PCIE_ATU_ENABLE bit specifically")
Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
Reviewed-by: Priyank Rathod <rathodpriyank@google.com>
---
Changes in v3:
- Clarify in the commit message that unconfigured ATU config accesses
  stall until the controller completion timeout (us to ms).
- Keep dev_err_ratelimited(): some DWC glue drivers (e.g. pci-exynos)
  implement link_up() via vendor ELBI registers rather than DBI, and as
  dw_pcie_other_conf_map_bus() notes, the dw_pcie_link_up() check is
  racy by definition. Since an all-ones readback returns -EIO
  immediately without the 45 ms retry delay, ratelimiting avoids log
  floods on repeated accesses while behaving identically on a single error.
- Add Reviewed-by from Priyank Rathod (code unchanged from v2).
- Link to v2: https://lore.kernel.org/r/20261217-pci-dwc-iatu-all-ones-v2-1-ad1fc5db1d0d@gmail.com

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


