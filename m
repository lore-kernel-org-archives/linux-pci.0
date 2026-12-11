Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796961118;
	b=Sf7TOOr9DT7Qr6LUEsxuIhMmnRJjNSpDrs7H6sP6JOz5XMIdEPMoh3n+SLHNVzdfOPgD
	 Ai5oai4NSvOAvoHEO1sod/khg6x0p0GX+L8oRmzu7WtZZnIPFNq8zW278yGRTqT+nMQ7O
	 zLsxD3eeXZ3TzOaYKM862CJ1uHq0LvJVmZzNKjkQKPfAJPjLoxzlQDrY8n0mBx5yttuMX
	 faUUzPxf7KlT7VeSAdsIODWhP0hwhkJhwSvl3UqBOecHGhqX/hi4FtKlGCiAzZZsBjuWY
	 oD/WeJHJNJBsIVwyzqew5kaxon2Og0bPxcgaHB2hSVo+0lWTzMcGp23r9NvRhs4E3TQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961118;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MX7gFrAIlu+X64g/A+TnHkkeze4it+FQYCx2l3IWNxQ=;
	b=qf68AWz8b5viYw+leco2ZNHkVYb1O4j2Dz/fuH15T4X1CcOERrRQ1TWzPFKcRSFKQ3YU
	 B/He57H4z3MGGFmwpYSbvbXFhY+RX6W8gZ1gkYfc6eMZKfnKXhfoGsv6xebIloV3gU8jS
	 cncoVao7viVy3XZCibH3VV3iCIX9XTp4ANmAKxHdQx0ijumwxrKSjscOtW2/Qm9MdKL2J
	 dTNwwdowvX3XSidJDDWddxIiZrJpAnnlAsy4zHVWJeXugSTO45EQAAXevYRvyrIPsPwSo
	 2SNk5JJFTC4CO5PHKf0klDYPPNp09/vOo3qMyTleD8S0ZcoE4js6wM+9EBD4c9ikqLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZ7rI1o1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190CC606A31A;
	Fri, 11 Dec 2026 03:51:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZ7rI1o1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796961117;
	b=e6zDdXht1rZ/5jHtDqUtXvKYJRadFozfj6UCPq9ZhSRx5PZh33pq+3PxDRUzKWZDyJ1B
	 Vi9ti9WoiOh7e4EbSZQaHc6EzCL0gse3O6PogOoeU9zFnnAp/h4R8AQl5vNpPC9yaHv5X
	 4uxLGz7klM05lCimtYu493cUdQAbeCJKCnTo86HHrGUu1qn+22cjZvoNkGjr/luUC/0gs
	 TLWIqJU3XhOSDFuM+tV5fJCwFV/2rRv3HabfpJ10F0f713jQ4KbrB033g3TXDWhqxb+iL
	 f7pd56O/IBgwE4QslX9oa9v9n8r7n6lrIPuMDpylj5U44Qow9L+7zux1tfLHvwnLUHw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796961117;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=MX7gFrAIlu+X64g/A+TnHkkeze4it+FQYCx2l3IWNxQ=;
	b=XMsThRNZpeUKVR51S+qmbgEuRjyuU+7HxDUD843AIF2fbssefDTt0sv+xJN3ooyj0lm6
	 OEWs08GDkWoMoOFEVoJzh342h/CkheR5L+ruy9D+dG6ZfICkhYZRvumDth6Qe+xZRQUzA
	 cSaAy8+2BA2FsgDbbIP1qcfzW23kxNKLkpQIGwlN7tvvqD1ymUbydOBnLhVCjeVnquWiT
	 3gHul9b5fGoyFICK3RPvgRSgpUc56Azoc12xPt3vAurqR+5aKEENlrY5m+33Au8dE1VqE
	 r/29L4KEqBYHnQgBxZYpgOHPAeMs8Zv7fxHdiT+KSIits3V7M9RwKKlKY/Dw++DZTVg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0D1691F0092B;
	Fri, 11 Dec 2026 03:51:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796961117;
	bh=MX7gFrAIlu+X64g/A+TnHkkeze4it+FQYCx2l3IWNxQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=WZ7rI1o1mxUW5WJ3XMDhaTCyi6/9kNuARSipNeIpB2z2Bx+m+A+0jQqqM6aUBSyqs
	 dN5ag4YuwLzGAbQJkqEFH5nRM3w1vNNat6meZgXhGlew9RNyBg+7ak0kUV+LsQK2Ns
	 C2I8WXJnduZMxT12I+9EAD0/8qJcav8PliZBN3av6WqEh5fP+zbUUk/AAVzv1bijjh
	 3VwST8uH271rxga2e0F7zxPxSln16TEgkjvwcRAlgoiXEwFma/3Sd0Bdnj+eJxbTl9
	 o2SUubFu50hh7GbHDCLa1ld6KuVLsU6ViDwlYmSrJ45MTm+TE6zScrVmh6sVA64v5B
	 JQNykLrv+iB7w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9106B5248E;
	Fri, 11 Dec 2026 03:51:56 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Fri, 11 Dec 2026 03:51:54 +0000
Subject: [PATCH v2] PCI: rockchip-host: Fix hibernation with endpoints in
 D0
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
Message-Id: <20261211-b4-rockchip-pcie-hib-v2-1-22ec8411a23b@iav.lv>
X-B4-Tracking: v=1; b=H4sIAFpzG2sC/4WNQQrCMBBFr1Jm7UgmxBZdeQ/pop1MzaA0JZGgl
 N7d2Au4fA/++ytkSSoZLs0KSYpmjXMFe2iAwzDfBdVXBmtsS0RnHB2myA8OuuDCKhh0RGOc0OD
 ZGWehTpckk7737K2vHDS/YvrsL4V+9k+wEBKak5+sY+46aa86lOOzQL9t2xdLd5SUtQAAAA==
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
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6755; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=PBxLXYGTDK5q3+gikAZ89TSZQaHNxLjvQWjrxmLUI34=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNnSxdHfKlMOrvM2q2G8GbtiFluUwZK1G3gv1naHJaRF6
 FwK/N/VUcrCIMbFICumyDLhkMatjCVX//p7mD+AmcPKBDKEgYtTACai+YLhn/qGBYo3fUPFbOcm
 Xj6Wzun+fbuoNtP9Lax9u36tmpYi6MHwh8s+7vRfT06mRxKHhL7f3BwfWPCs0V7p1qJJnSEf1/y
 dzggA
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
On restore, power the port down and bring it up as on resume, because
the kernel that loaded the image may have left it in any state.

Fixes: 013dd3d5e183 ("PCI: rockchip: Add system PM support")
Signed-off-by: Igor Velkov <iav@iav.lv>
---
Tested on pci/next of 7 Dec with this patch, before the firmware suspend
check was added (it is false on these paths), ROCK Pi 4A with a WD SN770
NVMe: 5 of 5 hibernation cycles restored; s2idle 10 of 10 with ASPM
disabled (NVMe in D3hot, port powered down) and 5 of 5 with ASPM L1
(NVMe left in D0, port left up), the NVMe readable after each. Deep
sleep does not resume on this board, so the firmware suspend path is
untested.
---
Changes in v2:
- Broadcast PME_Turn_Off only if pci_host_common_d3cold_possible()
  allows D3cold, instead of dropping the freeze and thaw callbacks (Mani)
- Keep powering the port down on firmware suspend
- Keep the callbacks listed one by one, now with freeze and thaw:
  NOIRQ_SYSTEM_SLEEP_PM_OPS() followed by .restore_noirq trips
  -Woverride-init with W=1
- Drop the comment above the pm_ops (Mani)
- Say "Fix" in the subject, add the Fixes tag (Mani)
- Rebase onto pci/next 403f34154288
- Link to v1: https://lore.kernel.org/r/20261119-b4-rockchip-pcie-hib-v1-1-05df24cc77e6@iav.lv
---
 drivers/pci/controller/Kconfig              |  1 +
 drivers/pci/controller/pcie-rockchip-host.c | 42 +++++++++++++++++++++++++++--
 drivers/pci/controller/pcie-rockchip.h      |  1 +
 3 files changed, 42 insertions(+), 2 deletions(-)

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
index 1e1556e436b8..285429225efd 100644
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
@@ -844,8 +846,15 @@ static int rockchip_pcie_wait_l2(struct rockchip_pcie *rockchip)
 static int rockchip_pcie_suspend_noirq(struct device *dev)
 {
 	struct rockchip_pcie *rockchip = dev_get_drvdata(dev);
+	struct pci_host_bridge *bridge = pci_host_bridge_from_priv(rockchip);
+	bool pme_capable;
 	int ret;
 
+	/* Keep the link up unless firmware suspend or D3cold may cut power */
+	if (!pm_suspend_via_firmware() &&
+	    !pci_host_common_d3cold_possible(bridge, &pme_capable))
+		return 0;
+
 	/* disable core and cli int since we don't need to ack PME_ACK */
 	rockchip_pcie_write(rockchip, (PCIE_CLIENT_INT_CLI << 16) |
 			    PCIE_CLIENT_INT_CLI, PCIE_CLIENT_INT_MASK);
@@ -863,6 +872,8 @@ static int rockchip_pcie_suspend_noirq(struct device *dev)
 
 	regulator_disable(rockchip->vpcie0v9);
 
+	rockchip->powered_down = true;
+
 	return ret;
 }
 
@@ -871,6 +882,9 @@ static int rockchip_pcie_resume_noirq(struct device *dev)
 	struct rockchip_pcie *rockchip = dev_get_drvdata(dev);
 	int err;
 
+	if (!rockchip->powered_down)
+		return 0;
+
 	err = regulator_enable(rockchip->vpcie0v9);
 	if (err) {
 		dev_err(dev, "fail to enable vpcie0v9 regulator\n");
@@ -893,6 +907,8 @@ static int rockchip_pcie_resume_noirq(struct device *dev)
 	rockchip_pcie_update_txcredit_mui(rockchip);
 	rockchip_pcie_enable_interrupts(rockchip);
 
+	rockchip->powered_down = false;
+
 	return 0;
 
 err_err_deinit_port:
@@ -904,6 +920,24 @@ static int rockchip_pcie_resume_noirq(struct device *dev)
 	return err;
 }
 
+static int rockchip_pcie_restore_noirq(struct device *dev)
+{
+	struct rockchip_pcie *rockchip = dev_get_drvdata(dev);
+
+	/*
+	 * The boot kernel may have left the port in any state. Drop the PHY,
+	 * clock and 0.9 V references held in the image so resume starts afresh.
+	 */
+	if (!rockchip->powered_down) {
+		rockchip_pcie_deinit_phys(rockchip);
+		rockchip_pcie_disable_clocks(rockchip);
+		regulator_disable(rockchip->vpcie0v9);
+		rockchip->powered_down = true;
+	}
+
+	return rockchip_pcie_resume_noirq(dev);
+}
+
 static int rockchip_pcie_probe(struct platform_device *pdev)
 {
 	struct rockchip_pcie *rockchip;
@@ -1012,8 +1046,12 @@ static void rockchip_pcie_remove(struct platform_device *pdev)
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
index b5da15601b58..51877678d3df 100644
--- a/drivers/pci/controller/pcie-rockchip.h
+++ b/drivers/pci/controller/pcie-rockchip.h
@@ -324,6 +324,7 @@ struct rockchip_pcie {
 	void    __iomem *msg_region;
 	phys_addr_t msg_bus_addr;
 	bool is_rc;
+	bool powered_down;
 	struct resource *mem_res;
 };
 

---
base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
change-id: 20261119-b4-rockchip-pcie-hib-004e1adc4042

Best regards,
-- 
Igor Velkov <iav@iav.lv>


