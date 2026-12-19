Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644324;
	b=kOgbD8kzsnQH0s/xuKz29lsfDzt7mZntk9Fy+aTCW1+UeQ086oE0n0+9RH26zcPkg4ZM
	 wMCk6tZQFX2eETBliXDsrpi0/tiVut7XuUTVGw5585q0iiqQXlp9sYoIKZFJuzstPydL+
	 J0jHtjyGv08jPfCaSByS1wEf3oHIrREEAdCMbKKfa0dN9vqiqG3FGfqv0+PPBiMQvnpJg
	 NINnT6tuMeWYRAw3inag9p/66n7BbgNeHpWTMwI0m8dAfTMxfF7ADIICBFVXAx9QBZx43
	 6FFvNu+xmgk/ITz64VZSYUejbDUKmDTfhGjWgAMxO5OT2W3TXs6GQbKKNAVV64d/RZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644324;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XwE3uxi2VLhJTVCoz1ZdziK76TFwFQHfNqUiaaaWP3E=;
	b=kZi3mzs7g1YpmgUr+UZz5ddy+XlzIMoWchafRvGiHauSNB0J9H9CwkkRvOad1dIMlQAb
	 12utEXYEzTHslthOp3HRNxOMqitvrgko5+DeyNsxIERU0ZkPQ8RKKqbC9w1vH596oD+2r
	 hUI1coSgY8nuRk4EXdA/eyo+ROrZ/Fq4l1DSRzGytaQvs4gc0pbZLOE6EJxYVZOhTPZ3+
	 zJUUPMmMy5kB8Vn7UqRUR9JeZCMfvqNC84R9TOjHDhJtlmKXO9cA9V6Vt+3/Ovt4mVCme
	 YV+cL9JDIf8u8hHKiiyQ/R/tjX3OJv0s1kxjlI+vgbDhupwB7tmlXqpb5jO5yZ7MLuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VS/JYwe9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D482606A32D
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VS/JYwe9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE9111F000D9;
	Sat, 19 Dec 2026 01:38:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797644324;
	bh=XwE3uxi2VLhJTVCoz1ZdziK76TFwFQHfNqUiaaaWP3E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VS/JYwe9RqxVT1pmOtN2DPYxFJf5FXBz1WW406bSX8hnB8kGwydoE8yejBQQL5SEU
	 RZov+1k1s7iDH3nPV3KcDRZ96A8bIJuv1dpL7Px2nmUe1Av48AoEzZSvb1McVD32NN
	 nbfsG/E+2//3B7uKAJOhP54FVrNjk29vuWa19J6hLFlvsTGMPyrXx89WIBd4elFDFe
	 lkp15W3vlW0/xPLIxbQIopKN88fkea1n6iNypKjr0vnD+fcPatzdhhr8rLOrlTqCRP
	 1HaYPywQDjVUJtWZfOsZdStauoxjHs+Oml749kSa9ARREJy9ZzVeOF9MRCXW8qp6Q9
	 JEldi0BtdQrQw==
Message-ID: <sashiko-outbox-278894@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] PCI: meson: Add system suspend/resume support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Igor Velkov" <iav@iav.lv>
Cc: linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261219-b4-pci-meson-suspend-v3-2-f4496cfb7be6@iav.lv>
References: <20261219-b4-pci-meson-suspend-v3-0-f4496cfb7be6@iav.lv>
 <20261219-b4-pci-meson-suspend-v3-2-f4496cfb7be6@iav.lv>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 01:38:43 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] PCI: meson: noirq resume resets shared AXG PHY while sibling
  port is active
- [High] PCI: meson: clocks not disabled in suspend/freeze or re-enabled
  on restore
- [Medium] PCI: meson: suspend_noirq skips teardown during PSCI S2RAM
  without PM domain
- [Medium] PCI: meson: remove after failed resume double-deinits and
  underflows PHY
- [Medium] PCI: meson: chained MSI IRQ left unmasked across suspend and
  resume reset
- [Low] PCI: meson: meson_pcie_pme_turn_off() toggles unverified
  PCIE_CFG0 bit on AXG
--

commit 9fe03bf492a16dfd04d3ed469345bb27547060ad
Author: Igor Velkov <iav@iav.lv>

PCI: meson: Add system suspend/resume support

This commit adds noirq system suspend, resume, and hibernation PM callbacks
to the Amlogic Meson PCIe driver using dw_pcie_suspend_noirq() and
dw_pcie_resume_noirq().  It also adds a .pme_turn_off callback using
PCIE_CFG0 and sets suspend_poweroff and broken_l1ss_resume when a PM domain
is attached.

> diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/control=
ler/dwc/pci-meson.c
> index ddd9d703c2798..68776b346408f 100644
> --- a/drivers/pci/controller/dwc/pci-meson.c
> +++ b/drivers/pci/controller/dwc/pci-meson.c

[ ... ]

> @@ -382,9 +385,24 @@ static void meson_pcie_host_deinit(struct dw_pcie_rp=
 *pp)
>  	meson_pcie_power_off(mp);
>  }
> =20
> +static int meson_pcie_pme_turn_off(struct dw_pcie_rp *pp)
> +{
> +	struct meson_pcie *mp =3D to_meson_pcie(to_dw_pcie_from_pp(pp));
> +	u32 val;
> +
> +	val =3D meson_cfg_readl(mp, PCIE_CFG0);
> +	meson_cfg_writel(mp, val | APPS_PM_XMT_TURNOFF, PCIE_CFG0);
> +	/* Keep the set and the clear from arriving back to back */
> +	meson_cfg_readl(mp, PCIE_CFG0);
> +	meson_cfg_writel(mp, val, PCIE_CFG0);
> +
> +	return 0;
> +}

[Severity: Low]
Is PCIE_CFG0 bit 12 confirmed to be APPS_PM_XMT_TURNOFF on AXG?

meson_pcie_of_match matches both amlogic,axg-pcie and amlogic,g12a-pcie
without per-SoC data.  Even with suspend_poweroff false on AXG,
dw_pcie_suspend_noirq() still calls meson_pcie_pme_turn_off() whenever D3co=
ld
is possible during suspend, and unconditionally during hibernation freeze
because meson_pcie_freeze_noirq() passes force=3Dtrue.

If bit 12 differs on AXG, suspend or hibernation will either time out waiti=
ng
for L2 entry or pulse an unrelated control bit in PCIE_CFG0.  Consider
verifying bit 12 on AXG or gating PM support with per-compatible match data.

[ ... ]

> @@ -458,6 +479,40 @@ static void meson_pcie_remove(struct platform_device=
 *pdev)
>  	dw_pcie_host_deinit(&mp->pci.pp);
>  }
> =20
> +static int meson_pcie_suspend_noirq(struct device *dev)
> +{
> +	struct meson_pcie *mp =3D dev_get_drvdata(dev);
> +
> +	return dw_pcie_suspend_noirq(&mp->pci, false);
> +}

[Severity: Medium]
Can passing force=3Dfalse here leave the controller unprogrammed after PSCI
suspend-to-RAM on G12A, G12B, and AXG?

Those SoCs have no power-domains property on the PCIe node, so
suspend_poweroff is false, yet they use arm,psci-1.0 where firmware powers
down the SoC and loses controller context.  If a downstream endpoint preven=
ts
D3cold so pci_host_common_d3cold_possible() returns false,
dw_pcie_suspend_noirq() returns early without setting pci->suspended =3D tr=
ue.

On resume, dw_pcie_resume_noirq() then sees !pci->suspended and skips
reinitializing the controller, so the first Root Port config access hangs t=
he
CPU.  Passing pm_suspend_via_firmware() as the force argument would ensure
teardown and reinitialization across firmware-managed suspend.

> +
> +static int meson_pcie_resume_noirq(struct device *dev)
> +{
> +	struct meson_pcie *mp =3D dev_get_drvdata(dev);
> +
> +	return dw_pcie_resume_noirq(&mp->pci);
> +}

[Severity: High]
Does resuming one AXG port reset the shared PHY underneath an active sibling
port?

On dual-port AXG boards (such as meson-axg-s400.dts), pcieA and pcieB share
&pcie_phy and RESET_PCIE_APB.  During resume, dw_pcie_resume_noirq() calls
meson_pcie_host_init() -> meson_pcie_reset() -> phy_reset(mp->phy).  Unlike
phy_init() and phy_power_on(), phy_reset() has no refcount gating, so
phy_axg_pcie_reset() unconditionally asserts RESET_PCIE_PHY for 500 us.

When both ports suspend (always true on hibernation because
meson_pcie_freeze_noirq() passes force=3Dtrue) or only one port suspends,
resuming the second port hard-resets the shared PHY and drops the sibling's
active PCIe link.  With async PM resume enabled, concurrent
meson_pcie_resume_noirq() calls on pcieA and pcieB can also race the
unsynchronized reset_control_assert(mrst->apb) / udelay(500) /
reset_control_deassert(mrst->apb) pulse.

[Severity: Medium]
Can unbinding or unloading the driver after a failed resume underflow the P=
HY
reference counts?

If dw_pcie_resume_noirq() fails (for example, dw_pcie_wait_for_link() retur=
ns
-ETIMEDOUT), it calls meson_pcie_host_deinit() -> meson_pcie_power_off() and
leaves pci->suspended =3D true with phy->power_count and phy->init_count at=
 0.

If the device is later unbound or the module is unloaded, meson_pcie_remove=
()
calls dw_pcie_host_deinit(), which does not check pci->suspended.  It
accesses the stopped controller during root bus removal and calls
meson_pcie_power_off() a second time, decrementing phy->power_count and
phy->init_count to -1 and breaking subsequent rebind until reboot (or
powering off the shared PHY under an active sibling port on AXG).

> +
> +/*
> + * Stop the controller even when D3cold is not possible, so that the
> + * hibernation image never holds a running controller.
> + */
> +static int meson_pcie_freeze_noirq(struct device *dev)
> +{
> +	struct meson_pcie *mp =3D dev_get_drvdata(dev);
> +
> +	return dw_pcie_suspend_noirq(&mp->pci, true);
> +}

[Severity: Medium]
Is the chained MSI parent IRQ left unmasked and unsynchronized while the
controller is powered off or held in reset?

dw_pcie_msi_host_init() installs dw_chained_msi_isr as a chained handler on
pp->msi_irq[0].  suspend_device_irqs() skips chained IRQs, and
dw_pci_msi_bottom_irq_chip does not set IRQCHIP_MASK_ON_SUSPEND, so MSI
interrupts remain unmasked in hardware across suspend and freeze:

CPU0                              CPU1
meson_pcie_suspend_noirq()
  dw_pcie_suspend_noirq()
genpd_finish_suspend()
  meson_ee_pwrc_off()
    /* domain power cut */
                                  <hardirq>
                                  dw_chained_msi_isr()
                                    dw_handle_msi_irq()
                                      dw_pcie_readl_dbi()  <-- CPU hang

On SM1, meson_ee_pwrc_off() cuts domain and memory power 40 us before
clamping isolation while CPUs and the chained GIC IRQ are still active; on
resume, meson_pcie_reset() asserts resets for 500 us while the IRQ is still
unmasked.  A late MSI (for example from a D0 endpoint during freeze_noirq) =
or
a level-high glitch reads PCIE_MSI_INTR0_STATUS over DBI and hangs the CPU.

> +
> +static const struct dev_pm_ops meson_pcie_pm_ops =3D {
> +	.suspend_noirq =3D pm_sleep_ptr(meson_pcie_suspend_noirq),
> +	.resume_noirq =3D pm_sleep_ptr(meson_pcie_resume_noirq),
> +	.freeze_noirq =3D pm_sleep_ptr(meson_pcie_freeze_noirq),
> +	.thaw_noirq =3D pm_sleep_ptr(meson_pcie_resume_noirq),
> +	.poweroff_noirq =3D pm_sleep_ptr(meson_pcie_suspend_noirq),
> +	.restore_noirq =3D pm_sleep_ptr(meson_pcie_resume_noirq),
> +};

[Severity: High]
Are the controller clocks left unconfigured across hibernation restore and
enabled across SM1 power-domain power-off?

meson_pcie_probe_clocks() enables port, general, and pclk (and sets
PORT_CLK_RATE) only once at probe time, and drivers/clk/meson/ has no PM or
syscore callbacks to restore clock gates or re-lock PCIE_PLL.  Because
CONFIG_PCI_MESON defaults to m, resuming a hibernation image from a boot
kernel that did not probe pci-meson leaves the hardware clock gates off and
PCIE_PLL unlocked while the restored image's CCF state still has
enable_count =3D=3D 1.

When restore_noirq runs meson_pcie_host_init() -> meson_set_max_rd_req_size=
(),
DBI accesses hit an unclocked controller, causing a bus hang or failed link
bring-up.  On SM1, the clocks also remain enabled while meson_ee_pwrc_off()
powers off and isolates PWRC_SM1_PCIE_ID, and PCIE_PLL is not re-locked on
S2RAM resume if firmware gates it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-b4-pci-mes=
on-suspend-v3-0-f4496cfb7be6@iav.lv?part=3D2
