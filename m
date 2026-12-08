Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761003;
	b=Fm4O8ar6lxAJtLcqd5EbJ3Ppb4hfBeeh895cd2Xh3ZX7BlnSIy/JMqf/NXsCRv/9Swpg
	 4ycWzJ7S3csauuCsp4tcmnDiuoAOoMFlXHjpv/7t4ILJmC2aGnmQ4o3WXtTcgQd18l1fZ
	 HTKwYAsbkjqNKxK2UZl2GFML2QysqLLC5Vk4Mmz0owuNqnBXq2hYu+gsU/vPIcPuKo8yC
	 H82QrXYbTUpkrPudhETAJh7fTbadkgbZFBTZHBWUp0WZEwYG3yHW05VDWGaFBN36hzylX
	 Gns0IL4FnJFp7J4vO1jHH4cTSo+9R6UXPCZE/7HF+QnBvFEppCRbIAWV5FxFGOf/s/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761003;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OUPMFSpJw1nWrp7oivNy5Lh8M+z9xE0nKwpZL71+aUA=;
	b=x7Ldh6xO7Won+1r3P4E/PJVtRn0DHKA3drDL20urEyqSmtuBhKydUHUx0pWng5z5tKDx
	 OFPhc7KANK66L+dk4BKmsJA2xTKQ2JJl7rFp4hVyDRryQD8QM8Dr2bhrybY7IaqB4MSLx
	 CkS3aFrG34a7EmolFbZyHaesDljCDTb1wqx+2750I3kvAyUp63kw7TVuxzQx8ILN9EtpU
	 uUGM8ZIXUpPjOzmAM0SYNdJFOqQRJ8ZIkJ9coh8DPHwcmrwwCao4nBX6MrKzHcctxAah1
	 OnjaOuwBUeaJal5u4qdmqRVAuvk9GseG28Dt7HPtlWWcQtvcP2GHnqxsxpietfsAbKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EkQu22Ak;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE8F606A32D;
	Tue,  8 Dec 2026 20:16:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EkQu22Ak
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51D781F0092B;
	Tue,  8 Dec 2026 20:16:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761003;
	bh=OUPMFSpJw1nWrp7oivNy5Lh8M+z9xE0nKwpZL71+aUA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EkQu22AktyS99yZpwRIz/JTfXBb0NXhaVYCZSwCffoUxwvufuUl2EK9R6Eh7l2EcH
	 uocXxRhWupKvv2QSOecipi8jFGapHjL0zOHB7/b1Lm/K1Je5lPzQ+6Mdj9+0EeALWr
	 EfshqCz+YmG6m4OnKxiBB9cNS6tpKjxckFX0D++Dcm48hFuiF/4TtTL/B/YtuL4kWR
	 91ln6W03RbrreZ4SsHQKufMldE5mmByuvRIB0VXdyijqtoErNuOQbQOuoZQrsyVVsJ
	 JLqg/qXARn1hbachyegy+vDfgUgPbutSJdtQ8qhohG8UhrhVS+yrODMMftDHFgSjLG
	 z+i9IKVJQ33Pw==
From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	mani@kernel.org,
	robh@kernel.org,
	bhelgaas@google.com,
	p.zabel@pengutronix.de
Cc: claudiu.beznea@tuxon.dev,
	linux-pci@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Ovidiu Panait <ovidiu.panait.rb@renesas.com>,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: [PATCH v2 7/7] PCI: rzg3s-host: Fix NVMe resume errors after s2idle
Date: Tue,  8 Dec 2026 22:16:05 +0200
Message-ID: <20261208201605.4099948-8-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208201605.4099948-1-claudiu.beznea@kernel.org>
References: <20261208201605.4099948-1-claudiu.beznea@kernel.org>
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

From: Ovidiu Panait <ovidiu.panait.rb@renesas.com>

On the Renesas RZ/V2H platform, when ASPM is enabled, resuming from s2idle
with an NVMe SSD connected fails with:

  nvme nvme0: I/O tag 27 (001b) opcode 0x9 (Admin Cmd) QID 0 timeout, reset controller
  nvme nvme0: Disabling device after reset failure: -19

This happens because during s2idle, when ASPM is enabled, nvme_suspend()
does not shut the drive down. It leaves it in D0, puts it in its lowest
NVMe power state, so that resume only has to restore the previous power
state instead of a full reinitialization. This assumes the drive keeps
its context over the suspend.

However, rzg3s_pcie_suspend_noirq() doesn't take this into account and
it always powers down the controller and asserts the controller resets,
including PERST#. That resets the drive, and the command the NVMe driver
sends on resume never completes.

To fix this, similar to the dwc driver, use
pci_host_common_d3cold_possible() to check if the controller should be
powered down and keep the controller running otherwise. To keep the
controller running, also call device_set_awake_path(), so that the PM
domain does not turn off the controller clocks.

Do this only for s2idle. In s2ram the SoC could be powered off, and
neither the PM domain nor the driver would restore the controller
clocks and resets on resume. In hibernation, the controller must be
reinitialized on restore.

Fixes: 7ef502fb35b2 ("PCI: Add Renesas RZ/G3S host controller driver")
Signed-off-by: Ovidiu Panait <ovidiu.panait.rb@renesas.com>
[claudiu.beznea:
 - added "#include <linux/suspend.h>"
 - added "select PCI_HOST_COMMON" to Kconfig
 - added !host->suspended check in rzg3s_pcie_resume_noirq() to avoid
   re-initializing a controller that was not suspended, which would
   break it]
Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---

Changes in v2:
- selected PCI_HOST_COMMON in Kconfig
- rebased on top of latest fixes version
- adjusted the patch description

Changes since [1]:
- rebased on top of the fixes patches
- added suspended flags so that resume_noirq() does not re-initialize a
  controller that was not suspended, which could break it

[1] https://lore.kernel.org/all/20261029172831.9409-1-ovidiu.panait.rb@renesas.com


 drivers/pci/controller/Kconfig           |  1 +
 drivers/pci/controller/pcie-rzg3s-host.c | 12 ++++++++++++
 2 files changed, 13 insertions(+)

diff --git a/drivers/pci/controller/Kconfig b/drivers/pci/controller/Kconfig
index d246bbe37948..3e2889a7f1a0 100644
--- a/drivers/pci/controller/Kconfig
+++ b/drivers/pci/controller/Kconfig
@@ -296,6 +296,7 @@ config PCIE_RENESAS_RZG3S_HOST
 	depends on ARCH_RENESAS || COMPILE_TEST
 	select MFD_SYSCON
 	select IRQ_MSI_LIB
+	select PCI_HOST_COMMON
 	help
 	  Say Y here if you want PCIe host controller support on Renesas RZ/G3S
 	  SoC.
diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
index 97bd9f0128df..887bfeb54e83 100644
--- a/drivers/pci/controller/pcie-rzg3s-host.c
+++ b/drivers/pci/controller/pcie-rzg3s-host.c
@@ -33,6 +33,7 @@
 #include <linux/reset.h>
 #include <linux/sizes.h>
 #include <linux/slab.h>
+#include <linux/suspend.h>
 #include <linux/units.h>
 
 #include "pci-host-common.h"
@@ -1947,11 +1948,19 @@ static int rzg3s_pcie_probe(struct platform_device *pdev)
 static int rzg3s_pcie_suspend_noirq(struct device *dev)
 {
 	struct rzg3s_pcie_host *host = dev_get_drvdata(dev);
+	struct pci_host_bridge *bridge = pci_host_bridge_from_priv(host);
 	const struct rzg3s_pcie_soc_data *data = host->data;
 	struct rzg3s_pcie_port *port = &host->port;
 	struct rzg3s_sysc *sysc = host->sysc;
+	bool pme_capable;
 	int ret;
 
+	if (pm_suspend_target_state == PM_SUSPEND_TO_IDLE &&
+	    !pci_host_common_d3cold_possible(bridge, &pme_capable)) {
+		device_set_awake_path(dev);
+		return 0;
+	}
+
 	if (host->suspended)
 		return 0;
 
@@ -2000,6 +2009,9 @@ static int rzg3s_pcie_resume_noirq(struct device *dev)
 	struct rzg3s_sysc *sysc = host->sysc;
 	int ret;
 
+	if (!host->suspended)
+		return 0;
+
 	ret = rzg3s_sysc_config_func(sysc, RZG3S_SYSC_FUNC_ID_MODE, 1);
 	if (ret)
 		return ret;
-- 
2.43.0

