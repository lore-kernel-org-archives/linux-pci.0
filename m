Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962384;
	b=Yke8CmabK5j29402SB+GlNoUDJ7ZBDPRNJi9Sbw03kGYFne8L5+4tBjLdzjbWoZMUKd3
	 NjeS0xYbG3sTh5pfo3x415AADlHKsGOcbOqQ1VBwRCtsxWhLSH/JU0XvOJKePly9KzrT0
	 eUXG62IaZQGJ07H99HW73fkj+bq0yx/JXvl4QMFuxD+ZfilZbIqMCrqbzzFaYCYQznhsL
	 6e5X6iKM+iFHDJpd97WWX1k0ZYPfD5TmV/8KUuiGVeFQIDRfY7WWfruE6VLqDPrYXsxYm
	 Of2ZwJJCyaFVqH6/12LwMqRwa1P2vqubxK8tDq+ICjDQcpFdiLmzlql3koUN9kxo0nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962384;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u35tozI6kl2omMjrfYTitArnuFD7WnSCkBKEhlFR4po=;
	b=i3+IgwNBAY3rP4pPo3N1Z1U9ma3xIGF05VVT3cksbq1p+cMmfZ/4WLEoW2OXdL09AH7E
	 T3p0ZhBqZJ1/sEwgvxhxnw6MPkcX92KCkH5P/I9G3QY5eBxvqH5M8C6RhYKyNA5MuszmB
	 L9wV06L76pWepa9ZzBJc8nrzguLGWDXjoErcFURDZ8FL8jApj9JNcGa+KxNOjurFnI4pq
	 oUdfroMuHwnP2nsqNMb3ofU1IGja/SKJJf5OYGVEVZSJPeUQ/KLB+ndUKeXdiIsbxR4MY
	 KNT0r+vDFBDd5cs6RcS6EnksgySgF+ykXJw1/EmetCZwjkkPHqcwTLM2TZIc1iVUDfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AYr7Ruh4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19CBE606A31D
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 04:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AYr7Ruh4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94AF51F0093B;
	Fri, 11 Dec 2026 04:13:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962383;
	bh=u35tozI6kl2omMjrfYTitArnuFD7WnSCkBKEhlFR4po=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AYr7Ruh4Ji5RhpADTEUkkyJEcTtZ7w40VXcZDHCmcawfPljPewBV7T71FUoO4akGQ
	 sHioXjkIWqaGcsC6sxj3AopTUoBPsrLJT/Ivs05vB39shT39VksVRhOz0QOK16SIpN
	 tBRC4b8A6PWyiFuI42Fhwl/WMJCKPtbtmdEEtC9GygH5ZMIfVyrikUIUGQKUognlLH
	 Kwnf8ei0qg11CyyfrzZOcpyZ8OMs41sFDe0KYX7Aap9Sl32/y1whXAbhmUkmArK0Sv
	 ZVfnXVjDBTio3hSzOpKGGIMLEIeJ8g1ZKRRUNVsYBazQ6NVLwlVz2BNWeRxx7hRXYm
	 OpG8BKCax7e7A==
Message-ID: <sashiko-outbox-262559@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI: rockchip-host: Fix hibernation with endpoints
 in D0
Reply-To: sashiko-reviews@lists.linux.dev
To: "Igor Velkov" <iav@iav.lv>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261211-b4-rockchip-pcie-hib-v2-1-22ec8411a23b@iav.lv>
References: <20261211-b4-rockchip-pcie-hib-v2-1-22ec8411a23b@iav.lv>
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
Date: Fri, 11 Dec 2026 04:13:03 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] PCI: rockchip-host: rockchip_pcie_restore_noirq() skips
  vpcie12v/3v3/1v8
- [Medium] PCI: rockchip-host: rockchip_pcie_suspend_noirq() aborts on
  unbound D0 EP
- [Medium] PCI: rockchip-host: unmasked chained INTx IRQ in
  rockchip_pcie_restore_noirq()
--

commit 3ba0cbedf1c98db1cf5fc1ee1b284f6156d89708
Author: Igor Velkov <iav@iav.lv>

PCI: rockchip-host: Fix hibernation with endpoints in D0

This commit gates PME_Turn_Off and port power-down during non-firmware
sleep on pci_host_common_d3cold_possible(), skips resume when the port
stayed up, and adds a restore_noirq callback to reinitialize the port on
hibernation restore.

> diff --git a/drivers/pci/controller/pcie-rockchip-host.c b/drivers/pci/co=
ntroller/pcie-rockchip-host.c
> index 1e1556e436b8e..285429225efd1 100644
> --- a/drivers/pci/controller/pcie-rockchip-host.c
> +++ b/drivers/pci/controller/pcie-rockchip-host.c

[ ... ]

> @@ -844,8 +846,15 @@ static int rockchip_pcie_wait_l2(struct rockchip_pci=
e *rockchip)
>  static int rockchip_pcie_suspend_noirq(struct device *dev)
>  {
>  	struct rockchip_pcie *rockchip =3D dev_get_drvdata(dev);
> +	struct pci_host_bridge *bridge =3D pci_host_bridge_from_priv(rockchip);
> +	bool pme_capable;
>  	int ret;
> =20
> +	/* Keep the link up unless firmware suspend or D3cold may cut power */
> +	if (!pm_suspend_via_firmware() &&
> +	    !pci_host_common_d3cold_possible(bridge, &pme_capable))
> +		return 0;

[Severity: Medium]
Can this still abort s2idle or hibernation poweroff with -ETIMEDOUT when an
attached endpoint has no bound driver?

__pci_host_common_d3cold_possible() skips unbound, disabled devices without
clearing PCI_HOST_D3COLD_ALLOWED:

drivers/pci/controller/pci-host-common.c:__pci_host_common_d3cold_possible(=
) {
    ...
	if (!pdev->dev.driver && !pci_is_enabled(pdev))
		return 0;
    ...
}

During s2idle or hibernation poweroff, pci_pm_suspend_noirq() and
pci_pm_poweroff_noirq() leave an unbound endpoint in D0 without setting
skip_bus_pm on the Root Port, so the Root Port enters D3hot and
pci_host_common_d3cold_possible() returns true.

rockchip_pcie_suspend_noirq() then sends PME_Turn_Off, hits the 5-second
timeout in rockchip_pcie_wait_l2(), and aborts sleep instead of treating
the L2 timeout as non-fatal like dw_pcie_suspend_noirq() does.

[ ... ]

> @@ -904,6 +920,24 @@ static int rockchip_pcie_resume_noirq(struct device =
*dev)
>  	return err;
>  }
> =20
> +static int rockchip_pcie_restore_noirq(struct device *dev)
> +{
> +	struct rockchip_pcie *rockchip =3D dev_get_drvdata(dev);
> +
> +	/*
> +	 * The boot kernel may have left the port in any state. Drop the PHY,
> +	 * clock and 0.9 V references held in the image so resume starts afresh.
> +	 */
> +	if (!rockchip->powered_down) {
> +		rockchip_pcie_deinit_phys(rockchip);
> +		rockchip_pcie_disable_clocks(rockchip);
> +		regulator_disable(rockchip->vpcie0v9);
> +		rockchip->powered_down =3D true;
> +	}

[Severity: Medium]
Can rockchip_pcie_intx_handler() race with rockchip_pcie_disable_clocks()
here and read PCIE_CLIENT_INT_STATUS on an unclocked APB bus?

rockchip_pcie_setup_irq() registers the legacy IRQ as a chained handler,
which suspend_device_irq() skips.  When the boot kernel quiesces with the
port left up, the controller stays running with INTx unmasked, and drivers
without dev_pm_ops (such as uio_pci_generic) are not guaranteed to disable
INTx during pci_pm_freeze().

During restore, create_image() re-enables local IRQs and secondary CPUs
before PMSG_RESTORE runs:

CPU0                              CPU1
create_image()
  local_irq_enable()
  pm_sleep_enable_secondary_cpus()
  dpm_resume_start(PMSG_RESTORE)
    rockchip_pcie_restore_noirq()
      rockchip_pcie_disable_clocks()
                                  <hardirq>
                                    rockchip_pcie_intx_handler()
                                      rockchip_pcie_read(...)  <-- unclocked

An unclocked APB read in rockchip_pcie_intx_handler() can trigger an
external abort, SError, or bus hang.  Disabling and synchronizing the
chained legacy IRQ at the GIC before tearing down clocks and vpcie0v9, and
re-enabling it after resume restores clocks, would close this window.

> +
> +	return rockchip_pcie_resume_noirq(dev);
> +}

[Severity: High]
Will vpcie12v, vpcie3v3, and vpcie1v8 stay physically off on hibernation
restore if the boot kernel did not probe pcie-rockchip-host?

rockchip_pcie_set_vpcie() enables all four rails at probe, so the image
keeps their enable counts while resume_noirq() only touches vpcie0v9.  On
boards with non-always-on fixed rails (e.g., rk3399-roc-pc-mezzanine), the
boot kernel drives their enable GPIOs low if the module is not probed.

Neither regulator_pm_ops nor rockchip_gpio_driver has a restore callback,
so those rails stay off when rockchip_pcie_host_init_port() runs.  Link
training then times out with -ETIMEDOUT, leaving downstream PCIe devices
unusable.

Disabling and re-enabling vpcie12v, vpcie3v3, and vpcie1v8 during
rockchip_pcie_restore_noirq() would restore their hardware state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-rockchi=
p-pcie-hib-v2-1-22ec8411a23b@iav.lv?part=3D1
