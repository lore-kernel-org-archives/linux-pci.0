Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797556114;
	b=RaJ5nlgZaHRR8h8UFg3vRUsP0Fk4Xty8E9pxJKLNVfP/PSUR0aLTSrA6ZtumBZy4b1ys
	 y0DK4X4XZPPi5l380fzL8epdi54F7MgxRH1ySzDbPaxFcRgExK52MiPYcir1Dlq+JlKky
	 wZomnRXOIjdbuS0FrX2VqerV6UUO2+XZaD56M8fQeyI4wTZ7HCU9J2lJHwSCl3hTK+UNZ
	 TujvWfy7Mm8aRmmTaX3Ftk3qEOpmOKRdhEjUe3tmCaTH+jUnzBoNUqMZyJR1iQhiljuhC
	 KTEQKqUKucATIEyHW8uXlgKke/qW+TOF0pqfJ1cPt1OJ+BQdLad8l2GQ+SfQm0wkz7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556114;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KpPXYKaH4omVXhDoifj7LraZKUsw/zrYlwGZqJ7+Ido=;
	b=5Y4/vUEVY+0o8BQIMj3nrRCQ02RfinBNuN9zw3afXK8OJjartFVYd4+1GIYiGwI79jYT
	 MwDc93Wbq46Qt5wtPnYjcsENKkCaTC3m/KBoQZZwkB47pYIbRKqWg4sHGYQP/whddt3BB
	 tR2vrVP/+5//IeOdjWKRvKHePj3QZx8BPuEdkXhINGuNAL29JMHpZFJ81WwctBEqPn19f
	 5JTC0SAiFarKjd7nxIFwvHMqP1Az6CS0iOm8xMB4OyK8laXfH4sVUcLP/fDBmA+c0f2Yh
	 Abx5M/n4UCWSdKqljTVJmIbF+I/K7UygFjtL0CBLkMSNE2yXs58RsN52uZB2FqXn+iA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dcEC4Tgu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA0760A380F;
	Fri, 18 Dec 2026 01:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dcEC4Tgu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797556114;
	b=pv5hapUY8PJcOESRzHKv7NGRheEWr0f5XSB2WRceA0CqTUb87fe9NYrHJa42PHB0LYba
	 aofhcjnRXn4B1uRxGSbSiC2FBwPKjzmmjoXruRpoLGUQl4wvUk/Z4Ifgho5Tt6VgZ8wXv
	 bduGoggwjMN/MsM1oxJu7vpUsR0d1s6EOQJY9sXG7TKrERGV8LU6tquqN9yBoTEUC2yAN
	 DcaB/QflAlfFCBgs1257Ak1dw94FhphKyWgx+kkfdACUxDkjPVCzwxMe3ZH9VH9Q7T7qk
	 ySecD1OSQEsYo+a/G/3CdUTAhJhGnsKc/TfQk1Og+XY+9CycB3F4FjbaOFDyGR4uvLw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797556114;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KpPXYKaH4omVXhDoifj7LraZKUsw/zrYlwGZqJ7+Ido=;
	b=N7wLiKyq+Pv8nDmmxvUr2l4N1A3L27d8k7TIa2cgU7JmJ3lfDT0iXgPdZn0pXubgk3yO
	 Eh7Iom2p6IVkRYTI50Vlvp9mTkeNgBPmtZGTfDgS/VbO3Tg4vbnRbjFG+9w7R/nuEF433
	 VOcNTd5xOQybsUJvStso8med4qjV5pJeZ39LM6ILlkXrGguTW2kSQdah1KZKLqTuldFbA
	 46IqWrQ1xFhF6G9qg6QmF31RZFRz+1m71VaER1Ewfa6GZh8yEka6UJL2xfQQKZxWrePQ3
	 fNdeP0gTighk92/aJCbSxNl55m1nTv9oe7WRST4iJVVzf4T4YZbXAB7yggCx6rlYNJQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3B9E81F00AEB;
	Fri, 18 Dec 2026 01:08:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797556114;
	bh=KpPXYKaH4omVXhDoifj7LraZKUsw/zrYlwGZqJ7+Ido=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dcEC4TguD6o1/W+vquNUKwyXGopchRIQ0aM0U4REYw8cWGBm0LjS6QJLxLJtZxntF
	 Bc9iULe7k/TFxNEe+SaV9gwjzZS3pZ86KpRxgN5mAHIEH2eDiEJbc2VxnWO55ovPic
	 SBk9e5+R89/JaqqkcB4FhmFB++WyjRFfzKwHlCnhmNFgYWK3a2SEmvwfqi96oG23Ve
	 dWQHALZ0YXsMtdNtPCAW2QMwA41h793godbRVEsIh42ysHWH+BdwyKmZm1R07ohWN9
	 GJY+zMOcDLIvB8h/z4x0deT3oexncp9JqneLjEKUYSi34Qn7Y77sN584hEjTolj3nk
	 flv6ShapsiAeA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BC318412FB;
	Fri, 18 Dec 2026 01:08:32 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Fri, 18 Dec 2026 01:08:26 +0000
Subject: [PATCH v3 1/2] PCI: rockchip-host: Fix hibernation with endpoints
 in D0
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
Message-Id: <20261218-b4-rockchip-pcie-hib-v3-1-07d30efb6636@iav.lv>
References: <20261218-b4-rockchip-pcie-hib-v3-0-07d30efb6636@iav.lv>
In-Reply-To: <20261218-b4-rockchip-pcie-hib-v3-0-07d30efb6636@iav.lv>
To: Shawn Lin <shawn.lin@rock-chips.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Brian Norris <briannorris@chromium.org>, Anand Moon <linux.amoon@gmail.com>, 
 linux-pci@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=7239; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=3LBt4fjMulqH+E9/0gAorxp7kTGB9RMqVjv/hDIJ7Ok=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNkq7X23Kuu+zdP2fXSCL+fTiYRcL/sTj3+sqnVY+nyiy
 o547u0bO0pZGMS4GGTFFFkmHNK4lbHk6l9/D/MHMHNYmUCGMHBxCsBEOrcx/FN1367Wulqmg/nx
 CqanfftPN9krzNVa9+FUjmXBgu0VKYkMf0UKo517hLTyDgm9CdR784DJzE1oS1lqv/P5zgey+ea
 z+AA=
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

The driver runs its suspend callback on every system sleep transition,
including hibernation freeze and the quiesce step of the kernel that
loads the image. The PCI core leaves the endpoints in D0 there, the
link does not enter L2 after PME_Turn_Off, and hibernation aborts:

  rockchip-pcie f8000000.pcie: PCIe link enter L2 timeout!
  rockchip-pcie f8000000.pcie: PM: failed to freeze noirq: error -110

Outside firmware suspend, broadcast PME_Turn_Off and power the port
down only if pci_host_common_d3cold_possible() allows D3cold for the
hierarchy, and skip resume if the port stayed up. This also keeps the
port up across suspend-to-idle with an endpoint in D0. Firmware suspend
powers the port down as before, because the firmware may cut its power.
On restore, power the port down unless the driver already has, and bring
it up as on resume: the kernel that loaded the image may have left the
PHY, clocks and 0.9 V supply in another state. Mask the parent
interrupt of the chained INTx handler while the port is down:
suspend_device_irqs() does not disable it, the handler reads controller
registers, and on GICv3 disable_irq() masks only with
IRQ_DISABLE_UNLAZY. Do nothing on suspend if the port is already down.

Wakeup from D3cold is not handled.

Fixes: 013dd3d5e183 ("PCI: rockchip: Add system PM support")
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/pci/controller/Kconfig              |  1 +
 drivers/pci/controller/pcie-rockchip-host.c | 73 +++++++++++++++++++++++++----
 drivers/pci/controller/pcie-rockchip.h      |  2 +
 3 files changed, 68 insertions(+), 8 deletions(-)

diff --git a/drivers/pci/controller/Kconfig b/drivers/pci/controller/Kconfig
index d246bbe37948..5685b501358c 100644
--- a/drivers/pci/controller/Kconfig
+++ b/drivers/pci/controller/Kconfig
@@ -310,6 +310,7 @@ config PCIE_ROCKCHIP_HOST
 	depends on OF
 	depends on PCI_MSI
 	select MFD_SYSCON
+	select PCI_HOST_COMMON
 	select PCIE_ROCKCHIP
 	help
 	  Say Y here if you want internal PCI support on Rockchip SoC.
diff --git a/drivers/pci/controller/pcie-rockchip-host.c b/drivers/pci/controller/pcie-rockchip-host.c
index 1e1556e436b8..bc55c50dc381 100644
--- a/drivers/pci/controller/pcie-rockchip-host.c
+++ b/drivers/pci/controller/pcie-rockchip-host.c
@@ -25,8 +25,10 @@
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
 #include <linux/regulator/consumer.h>
+#include <linux/suspend.h>
 
 #include "../pci.h"
+#include "pci-host-common.h"
 #include "pcie-rockchip.h"
 
 static void rockchip_pcie_enable_bw_int(struct rockchip_pcie *rockchip)
@@ -535,6 +537,9 @@ static int rockchip_pcie_setup_irq(struct rockchip_pcie *rockchip)
 	irq_set_chained_handler_and_data(irq,
 					 rockchip_pcie_intx_handler,
 					 rockchip);
+	/* The chained handler ignores a lazy disable: make disable_irq() mask */
+	irq_set_status_flags(irq, IRQ_DISABLE_UNLAZY);
+	rockchip->legacy_irq = irq;
 
 	irq = platform_get_irq_byname(pdev, "client");
 	if (irq < 0)
@@ -841,11 +846,43 @@ static int rockchip_pcie_wait_l2(struct rockchip_pcie *rockchip)
 	return 0;
 }
 
+static void rockchip_pcie_power_down(struct rockchip_pcie *rockchip)
+{
+	/*
+	 * suspend_device_irqs() skips the chained INTx handler, which reads
+	 * controller registers: mask its parent until the port is up again.
+	 */
+	disable_irq(rockchip->legacy_irq);
+
+	rockchip_pcie_deinit_phys(rockchip);
+
+	rockchip_pcie_disable_clocks(rockchip);
+
+	regulator_disable(rockchip->vpcie0v9);
+
+	rockchip->powered_down = true;
+}
+
 static int rockchip_pcie_suspend_noirq(struct device *dev)
 {
 	struct rockchip_pcie *rockchip = dev_get_drvdata(dev);
+	struct pci_host_bridge *bridge = pci_host_bridge_from_priv(rockchip);
+	bool pme_capable = false;
 	int ret;
 
+	if (rockchip->powered_down)
+		return 0;
+
+	/* Power down only on firmware suspend or when D3cold is allowed */
+	if (!pm_suspend_via_firmware() &&
+	    !pci_host_common_d3cold_possible(bridge, &pme_capable))
+		return 0;
+
+	/*
+	 * TODO: pme_capable means a wakeup-enabled device can signal PME from
+	 * D3cold; wakeup from D3cold is not handled.
+	 */
+
 	/* disable core and cli int since we don't need to ack PME_ACK */
 	rockchip_pcie_write(rockchip, (PCIE_CLIENT_INT_CLI << 16) |
 			    PCIE_CLIENT_INT_CLI, PCIE_CLIENT_INT_MASK);
@@ -857,13 +894,9 @@ static int rockchip_pcie_suspend_noirq(struct device *dev)
 		return ret;
 	}
 
-	rockchip_pcie_deinit_phys(rockchip);
+	rockchip_pcie_power_down(rockchip);
 
-	rockchip_pcie_disable_clocks(rockchip);
-
-	regulator_disable(rockchip->vpcie0v9);
-
-	return ret;
+	return 0;
 }
 
 static int rockchip_pcie_resume_noirq(struct device *dev)
@@ -871,6 +904,9 @@ static int rockchip_pcie_resume_noirq(struct device *dev)
 	struct rockchip_pcie *rockchip = dev_get_drvdata(dev);
 	int err;
 
+	if (!rockchip->powered_down)
+		return 0;
+
 	err = regulator_enable(rockchip->vpcie0v9);
 	if (err) {
 		dev_err(dev, "fail to enable vpcie0v9 regulator\n");
@@ -893,6 +929,9 @@ static int rockchip_pcie_resume_noirq(struct device *dev)
 	rockchip_pcie_update_txcredit_mui(rockchip);
 	rockchip_pcie_enable_interrupts(rockchip);
 
+	rockchip->powered_down = false;
+	enable_irq(rockchip->legacy_irq);
+
 	return 0;
 
 err_err_deinit_port:
@@ -904,6 +943,20 @@ static int rockchip_pcie_resume_noirq(struct device *dev)
 	return err;
 }
 
+static int rockchip_pcie_restore_noirq(struct device *dev)
+{
+	struct rockchip_pcie *rockchip = dev_get_drvdata(dev);
+
+	/*
+	 * The port may be in any state. Drop the PHY, clock and 0.9 V
+	 * references the driver holds so that resume starts afresh.
+	 */
+	if (!rockchip->powered_down)
+		rockchip_pcie_power_down(rockchip);
+
+	return rockchip_pcie_resume_noirq(dev);
+}
+
 static int rockchip_pcie_probe(struct platform_device *pdev)
 {
 	struct rockchip_pcie *rockchip;
@@ -1012,8 +1065,12 @@ static void rockchip_pcie_remove(struct platform_device *pdev)
 }
 
 static const struct dev_pm_ops rockchip_pcie_pm_ops = {
-	NOIRQ_SYSTEM_SLEEP_PM_OPS(rockchip_pcie_suspend_noirq,
-				  rockchip_pcie_resume_noirq)
+	.suspend_noirq = pm_sleep_ptr(rockchip_pcie_suspend_noirq),
+	.resume_noirq = pm_sleep_ptr(rockchip_pcie_resume_noirq),
+	.freeze_noirq = pm_sleep_ptr(rockchip_pcie_suspend_noirq),
+	.thaw_noirq = pm_sleep_ptr(rockchip_pcie_resume_noirq),
+	.poweroff_noirq = pm_sleep_ptr(rockchip_pcie_suspend_noirq),
+	.restore_noirq = pm_sleep_ptr(rockchip_pcie_restore_noirq),
 };
 
 static const struct of_device_id rockchip_pcie_of_match[] = {
diff --git a/drivers/pci/controller/pcie-rockchip.h b/drivers/pci/controller/pcie-rockchip.h
index b5da15601b58..b9ba882d73bc 100644
--- a/drivers/pci/controller/pcie-rockchip.h
+++ b/drivers/pci/controller/pcie-rockchip.h
@@ -320,10 +320,12 @@ struct rockchip_pcie {
 	int	link_gen;
 	struct	device *dev;
 	struct	irq_domain *irq_domain;
+	int	legacy_irq;	/* parent IRQ of the chained INTx handler */
 	int     offset;
 	void    __iomem *msg_region;
 	phys_addr_t msg_bus_addr;
 	bool is_rc;
+	bool powered_down;
 	struct resource *mem_res;
 };
 

-- 
2.53.0


