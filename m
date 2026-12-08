Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760996;
	b=e9/1zt5AFqxMzI/JIkQZOGX4aLTkNgJaQ0Fr9RupfVm2M8AjSvwSIQ4GKixDMZRzSkXS
	 9HhR7XrCprz08P0JeWpTIUAE9gp1C3497pruYBcRxakzOlZpK/y5zgUdGl1SLQTEpHTm5
	 Cwd4z2Ho5sZS1yqED3mmRCUWjeFFwk4tGR0PG7Apyzy/3zaYu028QlF7zaMeMgPF0PHmU
	 zOwLh8lpiXjuI8YtFvSarNkL/hqOODD17mOrgkfhZilQJbqYc6xOcQWkgKadQN82UKm4e
	 iIWRvRd1rJiF++bxikW/+GpHZd1sjU+kPPOACFudR9IOXRzD2OorKVfk4M4hlIwPeSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760996;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HOAmH54ZAeCa/kz/lpn7g4LY7vkXl+JpFMepnp/3xno=;
	b=o/pVM7qPAd/5uNONAR/AbOvPIXlGV4eGHRUFTtCfEcucCtmp84H6mhcVA0eijg2wOcun
	 Z66dl8fQaSuluDgA9WN1YmaI5aHxwYgW9/BjCKNgJhpFbW7pEFJVLxC5fqh74Jv9QNKh3
	 bdWpYdbhDJnq08Vw1lsq/RXxAEMDVoW1unCWJc9y+sjC8PIotQgDG3UFU0obwC1DnIaqe
	 xJjUqPPTELD7fPuMTiRlIDI+eC2prYqO7M1p36RUkPUqa59Y0OlazunUa/9sq7P6yBLoX
	 ZN0elUjGKZP6YV2xQA9APMhs4iXhlC0+q7Lv0ghyjCMXCG65xeXAs1epDzTGZ9AzGyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmjI1AG4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 653C8606A338;
	Tue,  8 Dec 2026 20:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmjI1AG4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EEEB1F0092B;
	Tue,  8 Dec 2026 20:16:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760996;
	bh=HOAmH54ZAeCa/kz/lpn7g4LY7vkXl+JpFMepnp/3xno=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fmjI1AG4xLXdOhrmJqboX5D4WNWEs9jOrJdEgEi5k/0YMx+USfsKtS7dJPQgouVif
	 7IA6AaEoVT+6kV1bYviTvLCbQdkNfkErrb1FFlxt5uNOq5gViKIdX4gtOvwAd1thzI
	 QI6UXqH84h577OiqZXibm3wpnfcAvSlZ2bClIKwOLPLYUP451pf/tYvzoSJ7ghMm7Q
	 Mu3qsa0vYtxHKUzyAUB6ff6zFmwC4LmJVl9h58vNHVR+YYiQHD56DzDAgQQeggAuHr
	 hhPxBEkAY7ywNEdl/6lTg8tmlr3+SdbnCjEhUdheW5wvpawrwhh4H4orvJMO7Nl4ZQ
	 9GCfXDFRoPIqw==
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
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>,
	stable@vger.kernel.org,
	Wolfram Sang <wsa+renesas@sang-engineering.com>
Subject: [PATCH v2 5/7] PCI: rzg3s-host: Initialize the IRQ domains after the IRQs are masked
Date: Tue,  8 Dec 2026 22:16:03 +0200
Message-ID: <20261208201605.4099948-6-claudiu.beznea@kernel.org>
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

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

The IRQ domain initialization requests the interrupts and installs the
chained handlers before rzg3s_pcie_irq_init() masks the controller
interrupt sources. An interrupt left enabled (e.g. by the bootloader,
or latched from a previous controller state) could therefore fire
before the controller initialization is complete and be handled on
half-initialized state.

Move the IRQ domain initialization after rzg3s_pcie_irq_init(), so that
all the interrupt sources are masked by the time the handlers are
installed. While at it, disable and clear the MSI and INTx IRQs and
flush the writes before requesting the interrupts.

Fixes: 7ef502fb35b2 ("PCI: Add Renesas RZ/G3S host controller driver")
Cc: stable@vger.kernel.org
Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---

Changes in v2:
- disabled the MSI and INTx in rzg3s_pcie_irq_init() and flush the
  writes
- adjusted the patch description to reflect this

Changes since [1]:
- collected tags

[1] https://lore.kernel.org/all/20261019065025.2146539-1-claudiu.beznea@kernel.org

 drivers/pci/controller/pcie-rzg3s-host.c | 40 ++++++++++++++----------
 1 file changed, 24 insertions(+), 16 deletions(-)

diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
index 22db863677aa..537d8469ce38 100644
--- a/drivers/pci/controller/pcie-rzg3s-host.c
+++ b/drivers/pci/controller/pcie-rzg3s-host.c
@@ -1308,6 +1308,15 @@ static void rzg3s_pcie_irq_init(struct rzg3s_pcie_host *host)
 
 	/* Clear all message receive interrupts */
 	writel_relaxed(~0U, host->axi + RZG3S_PCI_MSGRCVIS);
+
+	/* Disable MSI, INTx. */
+	writel_relaxed(0, host->axi + RZG3S_PCI_PINTRCVIE);
+
+	/* Clear MSI, INTx. */
+	writel_relaxed(~0U, host->axi + RZG3S_PCI_PINTRCVIS);
+
+	/* Flush the writes before the interrupts are requested. */
+	readl_relaxed(host->axi + RZG3S_PCI_PINTRCVIS);
 }
 
 static int rzg3s_pcie_power_resets_deassert(struct rzg3s_pcie_host *host)
@@ -1416,7 +1425,10 @@ static int rzg3s_pcie_host_init_port(struct rzg3s_pcie_host *host)
 	return ret;
 }
 
-static int rzg3s_pcie_host_init(struct rzg3s_pcie_host *host)
+static int
+rzg3s_pcie_host_init(struct rzg3s_pcie_host *host,
+		     int (*init_irqdomain)(struct rzg3s_pcie_host *host),
+		     void (*teardown_irqdomain)(struct rzg3s_pcie_host *host))
 {
 	u32 val;
 	int ret;
@@ -1443,10 +1455,14 @@ static int rzg3s_pcie_host_init(struct rzg3s_pcie_host *host)
 	/* Initialize the interrupts */
 	rzg3s_pcie_irq_init(host);
 
+	ret = init_irqdomain(host);
+	if (ret)
+		goto config_deinit_and_refclk;
+
 	/* SoC-specific post-configuration */
 	ret = host->data->config_post_init(host);
 	if (ret)
-		goto config_deinit_and_refclk;
+		goto teardown_irqdomain;
 
 	/* Wait for link up */
 	ret = readl_poll_timeout(host->axi + RZG3S_PCI_PCSTAT1, val,
@@ -1464,6 +1480,8 @@ static int rzg3s_pcie_host_init(struct rzg3s_pcie_host *host)
 
 config_deinit_post:
 	host->data->config_deinit(host);
+teardown_irqdomain:
+	teardown_irqdomain(host);
 config_deinit_and_refclk:
 	clk_disable_unprepare(host->port.refclk);
 config_deinit:
@@ -1719,15 +1737,10 @@ rzg3s_pcie_host_setup(struct rzg3s_pcie_host *host,
 		return dev_err_probe(dev, ret,
 				     "Failed to set outbound windows!\n");
 
-	ret = init_irqdomain(host);
+	ret = rzg3s_pcie_host_init(host, init_irqdomain, teardown_irqdomain);
 	if (ret)
-		return dev_err_probe(dev, ret, "Failed to init IRQ domain\n");
-
-	ret = rzg3s_pcie_host_init(host);
-	if (ret) {
-		dev_err_probe(dev, ret, "Failed to initialize the HW!\n");
-		goto teardown_irqdomain;
-	}
+		return dev_err_probe(dev, ret,
+				     "Failed to initialize the HW!\n");
 
 	ret = rzg3s_pcie_set_max_link_speed(host);
 	if (ret)
@@ -1736,11 +1749,6 @@ rzg3s_pcie_host_setup(struct rzg3s_pcie_host *host,
 	pci_host_common_link_train_delay(host->max_link_speed);
 
 	return 0;
-
-teardown_irqdomain:
-	teardown_irqdomain(host);
-
-	return ret;
 }
 
 static int rzg3s_pcie_get_controller_id(struct rzg3s_pcie_host *host)
@@ -1915,8 +1923,8 @@ static int rzg3s_pcie_probe(struct platform_device *pdev)
 	return 0;
 
 host_probe_teardown:
-	clk_disable_unprepare(host->port.refclk);
 	rzg3s_pcie_teardown_irqdomain(host);
+	clk_disable_unprepare(host->port.refclk);
 	host->data->config_deinit(host);
 power_resets_assert:
 	reset_control_bulk_assert(host->data->num_power_resets,
-- 
2.43.0

