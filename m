Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065097;
	b=5Yx5eSI5S1b/F6FB9sOxZ8P+YB+h+KYtwLyPy5CWjR9K43l4YI9cGnfktTVvUq1O8Uno
	 0HkUNs3A3tnBxBtizeQX1VI1qJFeIOL19uM1xRMcnIrMVg2M7vqvdK3IocgrJxAiaRSUf
	 7qqqlq1op3cM8lyEYRxcXo8NyOUBMHdhJ9oDYSAFs2K+LpqBoyT4D0zwxj3l1HzdKQ4MK
	 knC8GBeH4Lk8BFm3sieCJKtRiGrXop7k39eBDYXBdDI1MkaPnbxTjWX94JnDVvZ60fbn5
	 CkMWEtVjyu78RhYwxOnUJVhDkfMs3oY1mORXOOlv9VupiC4YsNPbFpITGUgcaGK+snw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065097;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1MOD83RQWqwqGEVPhBxWFHweZPsf/AG37cAI0EkHDdI=;
	b=mojhRx6b41DPy4cJU1oObtDLtmFAIjqE6wmra6tATavHnHthhIMY8o148xdDFqwhdaBq
	 1hyBpL3zoPN80myDHpWo1HskO1yJCkew48jPjthCHdvCTLjWN7FOflCTAONJ2mjrO/6Gp
	 Io8/0QkvhFj/QaZj1xHNH2rcMGtSZlfzDQvbiXBBcE6A+DUuIHyMKHUxiTPbeBJ/62SGG
	 uU7nKJtfIK6TuP3al46NdDvo3OaQ3yZwUoTmPAGZzv5QZIuPhGc0ee4QA7Pr9sz5ek9Bz
	 Z0jl03gsmmNGwgPK6a1YlU6vwxZ+YZdEMLG4KLlR8GKO22ReOwQOqxxKQGwN+VpxL0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNI3bKZa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69894606A31A;
	Sat, 12 Dec 2026 08:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNI3bKZa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E44AC1F00936;
	Sat, 12 Dec 2026 08:44:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797065096;
	bh=1MOD83RQWqwqGEVPhBxWFHweZPsf/AG37cAI0EkHDdI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BNI3bKZaHnweYJWTn0cFiQmrMNCxXXJI/755m4Uylg1EXTyoMmfHfWeTPGcjd70/g
	 CXMHwAww/wQqvUDaVAgt8DAsMLt7QKGPYvnPj+ht8fJmg8okZ0z9rPHAgYYpd7c2cr
	 /vwTpx51Nl7D3kgCxGDI9YVweESq47haQOUxuzRUnngSVKqHU7+sapZEnEeahdNgAt
	 vQJMNbrbsaOxtdXHU0c4Upr0MX7TsAEz4Gd7+kvEmyma7HB07GKwROXqGUX+R7ahSQ
	 j7pCxqm54a+BWbuFRmyquCPdTSvGAvFPqQ2fD1RqNzl1Fqi0/Z20N3BBbeE4iyrl8N
	 U+U4WIuaj0CNg==
Message-ID: <sashiko-outbox-265236@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 6/7] PCI: cs7542: Add CS7542 PCIe host support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: linux-pci@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261212-b4-cs7542-pcie-v5-6-896fa694d6f6@gmail.com>
References: <20261212-b4-cs7542-pcie-v5-0-896fa694d6f6@gmail.com>
 <20261212-b4-cs7542-pcie-v5-6-896fa694d6f6@gmail.com>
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
Date: Sat, 12 Dec 2026 08:44:55 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] PCI: cs7542: use-after-free in cs7542_phy_power_off() from
  parked links
- [Medium] PCI: cs7542: stale retained-link flags and race in
  cortina_pcie_probe()
- [Medium] PCI: cs7542: unlocked park_link write in
  cortina_pcie_remove() breaks reset
- [Medium] PCI: cs7542: cortina_pcie_host_post_init() discards
  retained-link drop
- [Medium] PCI: cs7542: reboot notifier races with
  cortina_pcie_release_link()
- [Medium] PCI: cs7542: cortina_pcie_shutdown() lacks child-bus config
  access drain
- [Medium] PCI: cs7542: access cp->app MMIO after failed
  reset_control_deassert()
- [Medium] PCI: cs7542: lose physical_link_lost on post-poll drop in
  reset_root_port()
- [Medium] PCI: cs7542: cortina_pcie_get_ltssm() accesses APP registers
  during reset
--

commit 099e8be3677b35af9e6389191ba5e6df4f607fda
Author: Fil Dunsky <filipp.dunsky@gmail.com>

PCI: cs7542: Add CS7542 PCIe host support

This commit adds a DesignWare-based PCIe host controller driver for the
Cortina Systems CS7542 SoC, including shared INTx/MSI interrupt handling,
custom Root Port reset recovery, and link retention across host unbind on
Almond+.

Link: https://lore.kernel.org/all/20261211163655.960086988@kernel.org/

> diff --git a/drivers/pci/controller/dwc/pcie-cs7542.c b/drivers/pci/contr=
oller/dwc/pcie-cs7542.c
> new file mode 100644
> index 0000000000000..8df176b62f904
> --- /dev/null
> +++ b/drivers/pci/controller/dwc/pcie-cs7542.c

[ ... ]

> +static enum dw_pcie_ltssm cortina_pcie_get_ltssm(struct dw_pcie *pci)
> +{
> +	struct cortina_pcie *cp =3D to_cortina_pcie(pci);
> +
> +	return FIELD_GET(APP_LTSSM_STATE, readl(cp->app + APP_PM_STATUS));
> +}

[Severity: Medium]
Can cortina_pcie_get_ltssm() read cp->app while the controller is held in
reset?

Reading the DesignWare ltssm_status debugfs file calls
ltssm_status_show() -> dw_pcie_get_ltssm() -> cortina_pcie_get_ltssm()
without holding cp->reset_lock or cp->lock.  Unlike the other runtime
callbacks, this function does not check cp->resetting or cp->link_lost, so
it can hit APP_PM_STATUS during the reset assertion and settle window in
cortina_pcie_reset_root_port() or after a failed reset_control_deassert(),
risking a bus abort or hang.

Guarding the read under cp->lock against cp->resetting || cp->link_lost
and returning DW_PCIE_LTSSM_UNKNOWN would close both paths.

[ ... ]

> +static int cortina_pcie_reset_root_port(struct pci_host_bridge *bridge,
> +					struct pci_dev *root)
> +{

[ ... ]

> +	cortina_pcie_stop_link(pci);
> +	ret =3D reset_control_assert(cp->link->reset);
> +	if (ret)
> +		goto finish;
> +	usleep_range(10000, 12000);
> +	ret =3D reset_control_deassert(cp->link->reset);
> +	if (ret)
> +		goto finish;
> +	usleep_range(10000, 12000);

[Severity: Medium]
If reset_control_deassert(cp->link->reset) fails here, does the driver
still access cp->app while the controller remains in hardware reset?

The finish path sets cp->link_lost and re-enables cp->irq, but nothing
tracks that cp->link->reset is still asserted.  When the device is later
unbound or shut down, cortina_pcie_remove() and cortina_pcie_shutdown()
call cortina_pcie_quiesce() and cortina_pcie_stop_link(), which read and
write cp->app registers while the controller is in reset and can trigger a
bus abort or hang.

[ ... ]

> +finish:
> +	pci_bus_set_ops(root->bus, saved_ops);
> +	raw_spin_lock_irqsave(&cp->lock, flags);
> +	if (!ret) {
> +		writel(INT_LINK_DOWN | INT_LINK_UP, cp->app + APP_INT_STATUS);
> +		if (cp->link_lost ||
> +		    !(readl(cp->app + APP_PM_STATUS) & APP_LINK_ACTIVE))
> +			ret =3D -ENOLINK;
> +	}
> +	if (ret)
> +		WRITE_ONCE(cp->link_lost, true);
> +	cp->dbi_blocked =3D false;
> +	WRITE_ONCE(cp->resetting, false);

[Severity: Medium]
Can clearing INT_LINK_DOWN before checking APP_LINK_ACTIVE lose the
physical link-loss record on a retained link?

If the link drops after readl_poll_timeout() succeeds and before
INT_LINK_DOWN is cleared, the APP_LINK_ACTIVE check sets ret =3D -ENOLINK
and cp->link_lost =3D true, but never sets cp->physical_link_lost or stops
LTSSM.  If LTSSM subsequently retrains the link, cortina_pcie_quiesce() on
unbind sees both cp->physical_link_lost and INT_LINK_DOWN clear and leaves
cp->link->lost false, allowing rebind to scan the retained link after a
physical link loss and risk wedging the DBI aperture.

[ ... ]

> +static void cortina_pcie_host_post_init(struct dw_pcie_rp *pp)
> +{
> +	struct cortina_pcie *cp =3D to_cortina_pcie(to_dw_pcie_from_pp(pp));
> +	unsigned long flags;
> +	u32 mask;
> +
> +	guard(mutex)(&cp->reset_lock);
> +
> +	/* Ignore Link Down events latched during initial link training. */
> +	raw_spin_lock_irqsave(&cp->lock, flags);
> +	writel(INT_LINK_DOWN, cp->app + APP_INT_STATUS);
> +	if (!cp->link_lost && (readl(cp->app + APP_PM_STATUS) & APP_LINK_ACTIVE=
)) {
> +		mask =3D readl(cp->app + APP_INT_ENABLE) | INT_LINK_DOWN;
> +		writel(mask, cp->app + APP_INT_ENABLE);
> +	}
> +	raw_spin_unlock_irqrestore(&cp->lock, flags);
> +}

[Severity: Medium]
Does unconditionally clearing INT_LINK_DOWN here discard a link drop that
happened during pci_host_probe() on a retained link?

cortina_pcie_port_init() intentionally preserves INT_LINK_DOWN when
link_preconfigured is set, and INT_LINK_DOWN stays masked in
APP_INT_ENABLE throughout pci_host_probe().  Clearing it here without
checking it first loses the latch, and if the link is down neither
cp->link_lost nor cp->physical_link_lost is set, leaving Root Port config
and DBI accesses unblocked and preventing cortina_pcie_quiesce() from
marking cp->link->lost on unbind.

[ ... ]

> +	pci->pp.ops =3D &cortina_pcie_host_ops;
> +	ret =3D dw_pcie_host_init(&pci->pp);
> +	if (ret)
> +		goto remove_irq_domain;
> +
> +	if (pci->pp.link_preconfigured) {
> +		dev_info(dev, "registered host on retained link (APP PM %#x)\n",
> +			 readl(cp->app + APP_PM_STATUS));
> +		cp->park_link =3D false;
> +		pci->pp.link_preconfigured =3D false;
> +	}

[Severity: Medium]
Are cp->park_link and pci->pp.link_preconfigured cleared too late, and
without locking, after dw_pcie_host_init() has already exposed the bus?

pci_host_probe() inside dw_pcie_host_init() publishes the PCI devices and
binds endpoint drivers while both flags are still true.  If
cortina_pcie_reset_root_port() runs in that window (for example from an
endpoint probe callback or sysfs reset), cortina_pcie_stop_link() returns
early, cortina_pcie_port_init() leaves INT_LINK_DOWN uncleared, and
dw_pcie_setup_rc() skips dw_pcie_setup(), dw_pcie_config_presets(), and
SPEED_CHANGE right after a full controller reset.

Clearing pci->pp.link_preconfigured without locking after the bus is live
is also a data race on the 1-bit bitfield byte in struct dw_pcie_rp shared
with cfg0_io_shared, which is read concurrently in dw_pcie_rd_other_conf()
and written in dw_pcie_iatu_setup().

[ ... ]

> +static void cortina_pcie_remove(struct platform_device *pdev)
> +{
> +	struct cortina_pcie *cp =3D platform_get_drvdata(pdev);
> +
> +	cp->park_link =3D cortina_pcie_keep_link(cp);
> +	dw_pcie_host_deinit(&cp->pci.pp);

[Severity: Medium]
Can setting cp->park_link before dw_pcie_host_deinit() race with a Root
Port reset and stop cortina_pcie_stop_link() from disabling LTSSM?

CPU0                              CPU1
cortina_pcie_remove()             pci_reset_function()
  cp->park_link =3D true              cortina_pcie_reset_root_port()
  dw_pcie_host_deinit()               ...
    pci_stop_root_bus()               cortina_pcie_stop_link()
      ... (waits for dev lock)          if (cp->park_link)
                                          return;  <-- LTSSM stays on
                                      reset_control_assert()

Because pci_reset_function() holds pci_dev_lock() and cp->reset_lock
rather than the platform device lock (and endpoint drivers can also reset
from their remove() callbacks inside pci_stop_root_bus()), writing
cp->park_link without synchronization creates a data race and leaves
CORE_CFG_LTSSM_EN set and INT_LINK_DOWN unmasked around controller reset.

> +	irq_domain_remove(cp->intx_domain);
> +	if (cp->park_link) {
> +		dev_info(&pdev->dev, "removed host with link retained (APP PM %#x)\n",
> +			 readl(cp->app + APP_PM_STATUS));
> +		return;
> +	}
> +	cortina_pcie_power_off(cp);
> +}

[Severity: High]
Can parking link->phy across unbind cause a use-after-free in
cs7542_phy_power_off() when the PHY supplier driver is unbound?

On securifi,almondplus ports 0 and 1, unbinding cs7542-pcie-phy via sysfs
causes fw_devlink (device_links_unbind_consumers()) to unbind cs7542-pcie
first.  Because cortina_pcie_remove() returns without powering off or
putting link->phy, cortina_pcie_release_link() parks the powered-on PHY in
parked_links[], and the driver core proceeds to unbind cs7542-pcie-phy,
freeing its devm-allocated struct cs7542_serdes and putting its reference
clock.

cortina_pcie_bus_notify() only drops parked links when the PCIe platform
device itself is removed, not when a supplier unbinds.  When
cortina_pcie_drop_parked_links() later runs on reboot or module exit,
phy_power_off(link->phy) calls cs7542_phy_power_off() and dereferences the
freed lane->serdes and released lane->serdes->ref; rebinding also reuses
the destroyed struct phy.

> +static void cortina_pcie_shutdown(struct platform_device *pdev)
> +{
> +	struct cortina_pcie *cp =3D platform_get_drvdata(pdev);
> +
> +	guard(mutex)(&cp->reset_lock);
> +	cortina_pcie_quiesce(cp);
> +	disable_irq(cp->irq);
> +	cortina_pcie_stop_link(&cp->pci);
> +	cortina_pcie_assert_perst(cp);
> +	reset_control_assert(cp->link->reset);
> +}

[Severity: Medium]
Can cortina_pcie_shutdown() assert PERST# and controller reset while a
downstream PCI configuration access is still in flight?

CPU0                              CPU1
dw_pcie_rd_other_conf()           cortina_pcie_shutdown()
  (holds pci_lock)
  dw_pcie_other_conf_map_bus()
    dw_pcie_link_up() =3D=3D true
    dw_pcie_prog_outbound_atu()
                                    cortina_pcie_quiesce()
                                    cortina_pcie_stop_link()
                                    cortina_pcie_assert_perst()
                                    reset_control_assert()
  pci_generic_config_read()
    readl(pp->va_cfg0_base + ...)  <-- MMIO during controller reset

Unlike cortina_pcie_reset_root_port(), which drains in-flight config
accesses via pci_bus_set_ops(root->bus, &cortina_reset_pci_ops),
cortina_pcie_shutdown() does not synchronize against pci_lock, so an
in-flight config transaction (for example via sysfs config) can hit a
resetting controller and cause a bus error or hang during shutdown.

[ ... ]

> +static int cortina_pcie_reboot_notify(struct notifier_block *nb,
> +				      unsigned long action, void *data)
> +{
> +	cortina_pcie_drop_parked_links(NULL);
> +	return NOTIFY_DONE;
> +}

[Severity: Medium]
Can cortina_pcie_reboot_notify() race with cortina_pcie_release_link() and
leave a parked link powered across reboot?

CPU0                              CPU1
cortina_pcie_remove()             kernel_restart_prepare()
  cp->park_link =3D true              cortina_pcie_reboot_notify()
  ...                                 cortina_pcie_drop_parked_links(NULL)
                                        (parked_links[] is empty)
  devres_release_all()
    cortina_pcie_release_link()
      parked_links[i] =3D cp->link  <-- never powered off
                                    device_shutdown()
                                      (dev->driver is NULL, skipped)

Because cortina_pcie_reboot_notify() records no rebooting state under
parked_link_lock, a link parked between the reboot notifier and
device_shutdown() never has its clock disabled, PHY powered off, or
controller reset and PERST# asserted before restart or poweroff.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b4-cs7542-=
pcie-v5-0-896fa694d6f6@gmail.com?part=3D6
