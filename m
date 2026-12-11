Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797019277;
	b=xvtKiv/ic2E4c8GL5owelcUEW+WE17WSYBvL8JQwh5y6ZHGCYTGJU1B7pulBQm7BA5Pk
	 ofNkEk7S+9d4u7ZD5ytCCI2Aa0OgtHUwPmZuryZvqi/8gVg8bxZ3+eV4UwyihgwYcDxdx
	 RZ2nK2TayabQFWzygb1MToTHPaI6RLlsM+vvmwNOVT4omKSYfVKu2UFPSsgYgcC90PThe
	 fyBoEvBiLD/rDwxjpiGrASrBmUxLO6sT9gYjGbCmYZ1e16/Br2HPBCVGoXVThCq0jmNKU
	 yI4McGUIjCB7XiopiOhLq5ymvq6B+f4EXSQlA/Gtpe9ycWuqKgLQc49qw2w0S1e+jNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019277;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0LIF/MbOd1Wmji7sxy8VJhkfXHlq4vmD20pQ+2AWf/0=;
	b=YVKEKL+E1J/Zpn0xmTgfP8uu9DmaBwJzxXeB0oeR/gKMMi+6C4WvioxXCcOcRw7JTgpE
	 5ImGMpdGO2legwUSrGG36LiFvfwHNmkCmVLBY1dxk7QyWtpCw4gYr0qURGgjhzAP8hiTV
	 RdkBjlA4XXQnwxOeXt4WOqdmBP8NguElY+pi3sQZYEEXvfQFIYqryKYDU5AARdYX/cL73
	 NkHh1cp3yHBRHwC/QGGYdfQ2JPtstFhD4KetuZ12cA93Eeh1cwDVygrf93S1oxwDhb4X0
	 XBJw5TK4C0lkiOJqnhB64tRivi8hMnZkNxcuynUQDQ91B/5iJ/0PlJa7dhvVib7xm8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aU36qC3j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D628606A31A
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 20:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aU36qC3j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E59441F01563;
	Fri, 11 Dec 2026 20:01:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797019277;
	bh=0LIF/MbOd1Wmji7sxy8VJhkfXHlq4vmD20pQ+2AWf/0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aU36qC3jGr075AFIB+AFt7LgB9ka4X37YMQa6ChUjz1pne+e5iaNS10qfoh6OLzYh
	 lUE20E+1Q11gUkLgv/MxiTvLzDKlVeawhWuBgteYAjKNI831ciqs3V4LiaZBQWFc8+
	 qVULGT2eQqkYyWJmrwxcx9TrM9E/Pli/y4MSRqkd8UYg86WprySKrb8DnzSNqgAuAD
	 kVLoS6FInZGLqVQaqdqGatW3Rmk0jNU0E5YoNyhvn4Erx/CsPuULVuFh4L+k8aub8c
	 bn4xehGUg1YBZOhbO5f4nrhbXEcLKGFbJlG/6XG/d3fwh/8ozGF197tVqipXooVlVy
	 jQrDA1QXpbzqQ==
Message-ID: <sashiko-outbox-264487@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] PCI: meson: Add system suspend/resume support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Igor Velkov" <iav@iav.lv>
Cc: linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv>
References: <20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv>
 <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv>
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
Date: Fri, 11 Dec 2026 20:01:16 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] PCI: meson: resume_noirq resets shared AXG PHY while sibling
  port is active
- [High] PCI: meson: hibernation restore skips re-init on SoCs without
  power-domains
- [High] PCI: meson: suspend_poweroff lacks
  pci_suspend_retains_context() opt-out
- [Medium] PCI: meson: remove after failed resume double-deinits and
  underflows PHY
- [Medium] PCI: meson: back-to-back posted MMIO writes in
  meson_pcie_pme_turn_off()
- [Low] PCI: meson: meson_pcie_probe() checks DT property instead of
  dev->pm_domain
- [Low] PCI: meson: meson_pcie_pme_turn_off() writes unverified bit on
  AXG
--

commit 4b94702dd416d377cef2bdb99911c14a5302789d
Author: Igor Velkov <iav@iav.lv>

PCI: meson: Add system suspend/resume support

This commit adds noirq system suspend/resume callbacks and a .pme_turn_off
callback to the Amlogic Meson PCIe driver, delegating to
dw_pcie_suspend_noirq() and dw_pcie_resume_noirq(), and sets
suspend_poweroff when the DT node has a power-domains property.

> diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/control=
ler/dwc/pci-meson.c
> index 627470c83bb5d..5de3833ab5533 100644
> --- a/drivers/pci/controller/dwc/pci-meson.c
> +++ b/drivers/pci/controller/dwc/pci-meson.c

[ ... ]

> @@ -401,9 +403,22 @@ static void meson_pcie_host_deinit(struct dw_pcie_rp=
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
> +	meson_cfg_writel(mp, val, PCIE_CFG0);
> +
> +	return 0;
> +}

[Severity: Medium]
Can these back-to-back writel() calls produce an APPS_PM_XMT_TURNOFF pulse
that is too short for the PCIe core clock domain to sample?

On arm64, writel() to Device-nGnRE MMIO has no post-write completion wait,
and pclk (~167 MHz) is faster than the 100 MHz port clock and 62.5 MHz Gen1
core clock.  Unless the Meson wrapper latches bit 12 in the APB domain, the
core can miss the pulse, causing dw_pcie_suspend_noirq() to hit its 10 ms L2
timeout and abruptly tear down the link without completing PME_Turn_Off /
PME_TO_Ack.  Adding a readback or a short udelay() before clearing the bit
would avoid that.

>  static const struct dw_pcie_host_ops meson_pcie_host_ops =3D {
>  	.init =3D meson_pcie_host_init,
>  	.deinit =3D meson_pcie_host_deinit,
> +	.pme_turn_off =3D meson_pcie_pme_turn_off,
>  };

[Severity: Low]
Is PCIE_CFG0 bit 12 known to be apps_pm_xmt_turnoff on amlogic,axg-pcie?

Even though suspend_poweroff is false on AXG, dw_pcie_suspend_noirq() still
calls meson_pcie_pme_turn_off() whenever downstream endpoints enter D3hot
and allow D3cold.  If bit 12 differs on AXG, suspend will either miss
PME_Turn_Off or pulse an unrelated control bit; it should be verified
against the AXG datasheet or gated by compatible match data.

[ ... ]

> @@ -429,6 +444,10 @@ static int meson_pcie_probe(struct platform_device *=
pdev)
>  	pci->pp.ops =3D &meson_pcie_host_ops;
>  	pci->num_lanes =3D 1;
> =20
> +	/* Genpd switches the controller's power domain off in suspend */
> +	pci->pp.suspend_poweroff =3D of_property_present(dev->of_node,
> +						       "power-domains");

[Severity: High]
Should setting suspend_poweroff also opt out of
pci_suspend_retains_context() by setting pp->bridge->broken_l1ss_resume?

During s2idle on SM1, pci_suspend_retains_context() returns true unless
bridge->broken_l1ss_resume is set.  With an NPSS-capable NVMe SSD under
default Devicetree ASPM L0s/L1, nvme_suspend() then skips normal shutdown
and leaves the drive in D0.  Because suspend_poweroff bypasses the
!d3cold_possible check in dw_pcie_suspend_noirq(), meson_pcie_host_deinit()
asserts PERST# and powers off the PHY underneath the live drive, and
nvme_resume() stalls for 60 seconds trying to send an Admin command to the
reset controller.  Setting pp->bridge->broken_l1ss_resume =3D true when
suspend_poweroff is set (as rockchip_pcie_host_post_init() does) lets
endpoints shut down cleanly before suspend.

[Severity: Low]
Would checking !!dev->pm_domain be more accurate than
of_property_present(dev->of_node, "power-domains")?

When CONFIG_PM_GENERIC_DOMAINS is disabled, genpd_dev_pm_attach() returns 0
with dev->pm_domain left NULL, so genpd will not power off the controller,
yet of_property_present() still sets suspend_poweroff true and forces link
teardown and PERST# assertion even when !d3cold_possible.  platform_probe()
attaches dev->pm_domain before calling meson_pcie_probe(), and checking it
directly also avoids the new linux/of.h include.

[ ... ]

> @@ -477,6 +496,23 @@ static void meson_pcie_remove(struct platform_device=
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
> +
> +static int meson_pcie_resume_noirq(struct device *dev)
> +{
> +	struct meson_pcie *mp =3D dev_get_drvdata(dev);
> +
> +	return dw_pcie_resume_noirq(&mp->pci);
> +}

[Severity: High]
Can meson_pcie_resume_noirq() reset the shared AXG PHY underneath an active
sibling port?

On dual-port AXG boards such as meson-axg-s400.dts, pcieA and pcieB share
both pcie_phy and RESET_PCIE_APB.  Unlike phy_init() and phy_power_on(),
phy_reset() is not reference-counted and unconditionally runs
phy_axg_pcie_reset(), asserting the shared RESET_PCIE_PHY line for 500 us.
When one port resumes via dw_pcie_resume_noirq() -> meson_pcie_host_init()
-> meson_pcie_reset() -> phy_reset(), it hard-resets the PHY underneath the
other port's live link (whether the sibling stayed up during suspend or
already resumed first), dropping it with no recovery.

If async PM resume is enabled, concurrent meson_pcie_resume_noirq() calls on
pcieA and pcieB also race on meson_pcie_reset()'s unsynchronized
reset_control_assert() / reset_control_deassert() pulse on the shared
RESET_PCIE_APB line.

[Severity: Medium]
Does unbinding or unloading the driver after a failed resume double-deinit
the host and underflow the PHY reference counts?

If dw_pcie_resume_noirq() fails (for example on -ETIMEDOUT from
dw_pcie_wait_for_link()), its err_deinit path calls meson_pcie_host_deinit()
and leaves pci->suspended true while phy->power_count and phy->init_count
are already 0.  If meson_pcie_remove() later runs, dw_pcie_host_deinit()
does not check pci->suspended and calls meson_pcie_host_deinit() ->
meson_pcie_power_off() a second time, underflowing both counts to -1 (with
unbalanced phy_pm_runtime_put() and regulator_disable() calls) and breaking
subsequent rebind/reload until reboot.

> +static DEFINE_NOIRQ_DEV_PM_OPS(meson_pcie_pm_ops, meson_pcie_suspend_noi=
rq,
> +			       meson_pcie_resume_noirq);

[Severity: High]
Will hibernation restore skip re-initializing the controller on G12A, G12B,
and AXG?

DEFINE_NOIRQ_DEV_PM_OPS() also wires freeze_noirq and restore_noirq to
meson_pcie_suspend_noirq() and meson_pcie_resume_noirq().  During
freeze_noirq, pci_pm_freeze_noirq() leaves active endpoints in PCI_UNKNOWN,
so pci_host_common_d3cold_possible() returns false; on SoCs where
suspend_poweroff is false, dw_pcie_suspend_noirq(&mp->pci, false) returns
early without setting pci->suspended =3D true.  After power-off and reboot
into a restore kernel that has not probed the pci-meson module,
restore_noirq sees !pci->suspended and skips all host re-initialization,
hanging the CPU on the first config access.  A dedicated freeze_noirq
callback passing force =3D true to dw_pcie_suspend_noirq(), as in commit
ccbe1fc382fb ("PCI: qcom: Power the controller down when hibernating"),
would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-pci-mes=
on-suspend-v2-0-cd4fa0495430@iav.lv?part=3D2
