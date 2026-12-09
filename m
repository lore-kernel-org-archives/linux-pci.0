Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821848;
	b=1tAMX3sYGJAff1GH9umOvMBDAdTBf87Ct8XCSuL9Fqmzsu5hKAqEXQEyMn7mmzRBpIEO
	 FzYXHoVqA+OSkXEjfsI1xDOCYwHn7deTNK5pYdDum06ib8WLHgnxVoQjdUrAjnRLAARc4
	 0Zbh30rMKgYx4hJWdyy98BgiKncalD3lW7u7V9seC8mrcwLjkZMEBQSdRuM2dpEYoapTl
	 Xetl/WFLwEMJMQ1bE16veBPK2/eT0sRlxZ1lcgRqEhATn+ZcXA/lJ4ZzyjlXf3vzIyOlK
	 /j3LywzqH/ZUCeoGPRF1SoPUArEMtMGeRY6I9w1WjiIEmTMDe8gAjtXqZ8cVv8QCH7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821848;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=WWS0dNkEzaMrEWbUga0xYdYu1foa6Z03E6m3JJSgWKY=;
	b=tIqGaJFgX/ndUxe3E0RxmufUYPWacaGNQwxAl/K39pVrwVeY97aXjSFzibj/kVWo8t3V
	 WkxGccmoQeLRRBhPoKHVLgwqImV425AC/0pxQHjpgGan8dLLuqcTlSr6bzm4Ja1FK8o9r
	 jlOx0XmZ2Qfc8cPdpIWB6cg4hNHjH2OKjBsxnLyc4g2Vkpxful5fFOQO8Z/oliwtJzCi+
	 IQ0qQc+zo1Hkb2SA4iuA9JQQfPGMvNUTuwwnQtpWcK9x6ECPixnqGaMt2A4jB1OdUmhGr
	 /29uVevIMVHAVJJB6kS6OS5/Tgur0aTy7V3Skkty7C0WABQXbk86TYxZpHtp4B5T0qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E98A606A31D;
	Wed,  9 Dec 2026 13:10:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DFF11F0092B;
	Wed,  9 Dec 2026 13:10:43 +0000 (UTC)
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/2] PCI: meson: Add system suspend/resume support
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Igor Velkov <iav@iav.lv>
Cc: Yue Wang <yue.wang@Amlogic.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261114-b4-pci-meson-suspend-v1-2-be3d04a13304@iav.lv>
References: <20261114-b4-pci-meson-suspend-v1-0-be3d04a13304@iav.lv>
 <20261114-b4-pci-meson-suspend-v1-2-be3d04a13304@iav.lv>
Date: Wed, 09 Dec 2026 18:40:39 +0530
Message-Id: <179682183969.82809.15287481215543039766.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4701;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=BSyq+GdjH+eXFiujpBJqiV/Q3VL1U2b2IQcHhyiunSg=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGVNSeCmrEofYeSqHwt1bvXTHbRBlufe/a5DCT
 zu2N72NYbiJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxlTUgAKCRBVnxHm/pHO
 9XyICACR784esuLOQvEYryoml6Mrvo3w4S47Zs5sl/teC/oSpET0aKCnUg8cU31ZFmfR7K1Cech
 YCvRSSrd3C4SWtFjX7UNgvhUxzlv4gUH7gG5aZgUYF4XF1q9NNnskU3dDzgpA2TVtwen+iMn6hc
 wUMuX27mozPlww30pVHkRBsp/018yQEhYmesq9pKerAZRlvcGq5Cjt2YBfrZIW8kIy2LEuXBM+7
 nBwkeKiMQY/LbNUesDusey/s4x3DZBsdGnLwFHFPj5Pv944s9lRhExfL0G1S5Mt5klYWByWTNK+
 3fkY8UNz4aamyHfrw9369oTMQiam0l2E8NKPUMD7NGD/8Qt/
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-11-14 22:12 +0000, Igor Velkov wrote:
> On SM1 the controller sits in the PCIE power domain, which genpd
> switches off in the noirq suspend phase.  The driver has no PM
> callbacks, so the controller comes back unprogrammed and the first
> config access to the Root Port after resume hangs the CPU.  On
> ODROID-HC4 (ASM1061 SATA behind the port) s2idle never returns.
> 
> Add noirq PM callbacks that call dw_pcie_suspend_noirq() and
> dw_pcie_resume_noirq(): suspend broadcasts PME_Turn_Off and waits for
> L2 if the link is up, then calls .deinit; resume calls .init, programs
> the Root Complex, MSI and iATU registers and restarts the link.  Set
> suspend_poweroff, so that suspend enters L2 even when D3cold is not
> possible.
> 
> Send PME_Turn_Off through the apps_pm_xmt_turnoff bit of PCIE_CFG0
> in a .pme_turn_off callback, so that no outbound iATU window is needed
> for the Msg TLP.  Bit 12 is apps_pm_xmt_turnoff in the description of
> this wrapper in the Amlogic A311D (G12B) datasheet, where bit 7 is the
> app_ltssm_enable the driver already uses.
> 
> Do this only when the controller has a power domain, as on SM1.  G12A,
> G12B and AXG have none; entering L2 and powering the PHY off in
> suspend is untested there, so the callbacks return at once.
> 
> A resume that fails to start the link or times out waiting for it
> calls .deinit itself, and the next suspend calls it again.  A second
> phy_power_off() and phy_exit() would unbalance the PHY counts, and the
> next .init would not power the PHY on, so .deinit leaves a controller
> that is already off alone.
> 
> Signed-off-by: Igor Velkov <iav@iav.lv>
> ---
>  drivers/pci/controller/dwc/pci-meson.c | 53 ++++++++++++++++++++++++++++++++++
>  1 file changed, 53 insertions(+)
> 
> diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/controller/dwc/pci-meson.c
> index 627470c83bb5..5ef7369bb21b 100644
> --- a/drivers/pci/controller/dwc/pci-meson.c
> +++ b/drivers/pci/controller/dwc/pci-meson.c
> @@ -9,6 +9,7 @@
>  #include <linux/clk.h>
>  #include <linux/delay.h>
>  #include <linux/gpio/consumer.h>
> +#include <linux/of.h>
>  #include <linux/pci.h>
>  #include <linux/platform_device.h>
>  #include <linux/reset.h>
> @@ -27,6 +28,7 @@
>  /* PCIe specific config registers */
>  #define PCIE_CFG0			0x0
>  #define APP_LTSSM_ENABLE		BIT(7)
> +#define APPS_PM_XMT_TURNOFF		BIT(12)
>  
>  #define PCIE_CFG_STATUS12		0x30
>  #define IS_SMLH_LINK_UP(x)		((x) & (1 << 6))
> @@ -68,6 +70,8 @@ struct meson_pcie {
>  	struct meson_pcie_rc_reset mrst;
>  	struct gpio_desc *reset_gpio;
>  	struct phy *phy;
> +	bool power_domain;
> +	bool powered;
>  };
>  
>  static struct reset_control *meson_pcie_get_reset(struct meson_pcie *mp,
> @@ -385,6 +389,8 @@ static int meson_pcie_host_init(struct dw_pcie_rp *pp)
>  		return ret;
>  	}
>  
> +	mp->powered = true;
> +

This dance is not needed with this patch:
https://lore.kernel.org/linux-pci/20261209130743.619645-1-manivannan.sadhasivam@oss.qualcomm.com/

>  	pp->bridge->ops = &meson_pci_ops;
>  
>  	meson_set_max_payload(mp, MAX_PAYLOAD_SIZE);
> @@ -397,13 +403,29 @@ static void meson_pcie_host_deinit(struct dw_pcie_rp *pp)
>  {
>  	struct meson_pcie *mp = to_meson_pcie(to_dw_pcie_from_pp(pp));
>  
> +	/* After a failed resume the next suspend calls .deinit once more */
> +	if (!mp->powered)
> +		return;
> +
>  	gpiod_set_value_cansleep(mp->reset_gpio, 1);
>  	meson_pcie_power_off(mp);
> +	mp->powered = false;
> +}
> +
> +static void meson_pcie_pme_turn_off(struct dw_pcie_rp *pp)
> +{
> +	struct meson_pcie *mp = to_meson_pcie(to_dw_pcie_from_pp(pp));
> +	u32 val;
> +
> +	val = meson_cfg_readl(mp, PCIE_CFG0);
> +	meson_cfg_writel(mp, val | APPS_PM_XMT_TURNOFF, PCIE_CFG0);
> +	meson_cfg_writel(mp, val, PCIE_CFG0);
>  }
>  
>  static const struct dw_pcie_host_ops meson_pcie_host_ops = {
>  	.init = meson_pcie_host_init,
>  	.deinit = meson_pcie_host_deinit,
> +	.pme_turn_off = meson_pcie_pme_turn_off,
>  };
>  
>  static const struct dw_pcie_ops dw_pcie_ops = {
> @@ -429,6 +451,13 @@ static int meson_pcie_probe(struct platform_device *pdev)
>  	pci->pp.ops = &meson_pcie_host_ops;
>  	pci->num_lanes = 1;
>  
> +	/*
> +	 * Genpd switches the controller's power domain off in suspend.  Only
> +	 * SM1 has one, and only SM1 gets suspend support.
> +	 */
> +	mp->power_domain = of_property_present(dev->of_node, "power-domains");
> +	pci->pp.suspend_poweroff = mp->power_domain;
> +

Why does the driver need to care if the power-domain is present or not? It can
invoke suspend/resume without it too.

- Mani


