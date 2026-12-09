Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826935;
	b=fALqQA/1Ezqfzm3r8eWq5MPOw6VEs3D4A8VHks22SDQaKpqK7oiMl1t77g9ar7CWvaSz
	 zSZbCStHCYRjD03dgjA/brxi8eMZuOd6i0efEOy/zWQfKF2Nhs0lJQt22Q3+/Xjov0xlu
	 JVNvX5zy7p9GzJH2zgf5lbFddu8xSSL3Gsiy+nqxQX/Rrz56YWBYq9NvBl3RPPT1w1lZ+
	 zFOY06pNn9/d2YhxUv9mKDGgQkBMRNYjsGWVPvXvz/90aqH/Ig9t5J2UPUcEgR/uZ7+hM
	 eg24r8MDlk+RiZsukhc+nc3hZeykqQnuHHP5YdiLcsDtiCuB+/TmIyLG7DuU0Zupg4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826935;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qkO7HMay5ZVzFmohcKqcL1LQLNxho9c+2y1EvkjQtPY=;
	b=J3RKbRMaKsanHyyToLYMbWoP+QNp+3QdCWOMFHIM27DPnSeaFfRkA3Li9xGXBk8fv+j8
	 2xMlQVuIaKiHruTJcXEiMJI0gjZheJ+RumEdRqpLzP9W9/oRU5czJB7CfkxEryzEI7d8F
	 v9G4SSbSpZtl3mDakXGF2Necg31sJM9NmrUVQw3mG1iBlIfaeGMLcYyoNrnznWavVxyvd
	 aZRz97kK6A5hJIvoqQh2xMG2jbNpiFxkm8PKssPoF56N9WwPyPjF8CLCK8aXbSstSn9ia
	 IoYAyJxeJ/2untYm1FNkekcmCRm28cqgbv2SMDcErHF4znaR9WPjTRQxErw+BLBUcTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYvwBGEx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5797A606A339
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 14:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYvwBGEx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22AC11F0092B;
	Wed,  9 Dec 2026 14:35:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796826935;
	bh=qkO7HMay5ZVzFmohcKqcL1LQLNxho9c+2y1EvkjQtPY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cYvwBGExum5MFuLbKwycxUA9IQqEx4oz/l+/2CmqFcwQGV9su3bJ6GGax4ttiU/Wn
	 6VBxRo07NvyRw213Kips3nw4KVBgMElhi6dOMw1hNJHTxPVoV4imuNHOgZsq6MHNf2
	 e6qFIyMiYVPuK+iNXAj3w5wq4ICb0mGvoTBdCmcEmI4Afj8g+1W5qsjdXCpCJuYbc5
	 ksqshOUBt3zfmjdGTlJn++a2iYLtJTcYzzs7oQSmUteIpHUTc+mUEH1VjbDwHHVsrm
	 XfdWy4S1NBxQSNm8imHIxOaaNol7wSQCORDm0ciGmZ9UybAJxn1ekQathu1xoWp+f+
	 idU9M47laBjng==
Message-ID: <sashiko-outbox-258926@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI: dra7xx: Remove the IRQ domain with the root
 port
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <liguangshuo@mail.sdu.edu.cn>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261209141353.53963-1-liguangshuo@mail.sdu.edu.cn>
References: <20261209141353.53963-1-liguangshuo@mail.sdu.edu.cn>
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
Date: Wed, 09 Dec 2026 14:35:34 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] PCI: dra7xx: UAF of pp->msi_irq_domain during host teardown
- [Medium] PCI: dra7xx: missing IRQ sync in dra7xx_pcie_host_deinit()
- [Medium] PCI: dra7xx: dra7xx_pcie_remove() tears down EP before EPC
  unregister
- [Medium] PCI: dra7xx: pp->irq chained handler removed after
  dw_pcie_free_msi()
--

commit 4c8dcf4463af01458b5d5dd4aed95a767a137837
Author: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

PCI: dra7xx: Remove the IRQ domain with the root port

This commit moves INTx IRQ domain creation and chained handler setup into
dra7xx_pcie_host_init(), adds a matching dra7xx_pcie_host_deinit() callback,
and adds a platform remove callback to tear down the controller, runtime PM,
and PHYs.

> diff --git a/drivers/pci/controller/dwc/pci-dra7xx.c b/drivers/pci/contro=
ller/dwc/pci-dra7xx.c
> index 1d8eeb0137695..383cf122cf993 100644
> --- a/drivers/pci/controller/dwc/pci-dra7xx.c
> +++ b/drivers/pci/controller/dwc/pci-dra7xx.c

[ ... ]

> @@ -365,11 +354,25 @@ static int dra7xx_pcie_init_irq_domain(struct dw_pc=
ie_rp *pp)
>  		return -ENODEV;
>  	}
> =20
> +	irq_set_chained_handler_and_data(pp->irq, dra7xx_pcie_msi_irq_handler, =
pp);
> +	dra7xx_pcie_enable_interrupts(dra7xx);
>  	return 0;
>  }
> =20
> +static void dra7xx_pcie_host_deinit(struct dw_pcie_rp *pp)
> +{
> +	struct dra7xx_pcie *dra7xx =3D to_dra7xx_pcie(to_dw_pcie_from_pp(pp));
> +	unsigned int i;
> +
> +	irq_set_chained_handler_and_data(pp->irq, NULL, NULL);
> +	for (i =3D 0; i < PCI_NUM_INTX; i++)
> +		irq_dispose_mapping(irq_find_mapping(dra7xx->irq_domain, i));
> +	irq_domain_remove(dra7xx->irq_domain);
> +}
> +
>  static const struct dw_pcie_host_ops dra7xx_pcie_host_ops =3D {
>  	.init =3D dra7xx_pcie_host_init,
> +	.deinit =3D dra7xx_pcie_host_deinit,
>  };

[Severity: Medium]
Can removing pp->irq only inside dra7xx_pcie_host_deinit() cause a
use-after-free on pp->msi_irq_domain during host teardown?

In dw_pcie_host_deinit() (and the dw_pcie_host_init() error unwind), the DWC
core calls dw_pcie_free_msi(pp) before pp->ops->deinit(pp).  Because
dra7xx_add_pcie_port() sets pp->msi_irq[0] =3D -ENODEV for the muxed IRQ,
dw_pcie_free_msi() skips detaching pp->irq and frees pp->msi_irq_domain
while dra7xx_pcie_msi_irq_handler() is still installed:

CPU0 (dra7xx_pcie_remove)          CPU1 (<hardirq>)
dw_pcie_host_deinit()
  dw_pcie_free_msi()
    /* pp->msi_irq[0] =3D=3D -ENODEV,
     * pp->irq stays hooked */
    irq_domain_remove(pp->msi_irq_domain)
                                   dra7xx_pcie_msi_irq_handler()
                                     dra7xx_pcie_handle_msi()
                                       generic_handle_domain_irq(
                                         pp->msi_irq_domain, ...)
                                         <-- use-after-free
  dra7xx_pcie_host_deinit()
    irq_set_chained_handler_and_data(pp->irq, NULL, NULL)

Any pending or in-flight MSI in that window dereferences the freed
pp->msi_irq_domain in hardirq context.

[Severity: Medium]
Does dra7xx_pcie_host_deinit() also need to synchronize pp->irq before
clearing handler data and removing dra7xx->irq_domain?

irq_set_chained_handler_and_data() sets desc->irq_common_data.handler_data
to NULL before masking the IRQ and returns without waiting for an in-flight
chained handler on another CPU:

CPU0 (dra7xx_pcie_host_deinit)     CPU1 (<hardirq>)
                                   dra7xx_pcie_msi_irq_handler()
irq_set_chained_handler_and_data(
  pp->irq, NULL, NULL)
  /* clears handler_data first */
                                     pp =3D irq_desc_get_handler_data(desc)
                                     to_dw_pcie_from_pp(pp)
                                       <-- NULL pointer dereference

If CPU1 already loaded pp, irq_domain_remove() synchronously frees
dra7xx->irq_domain without waiting for pp->irq, and dra7xx_pcie_remove()
then powers down runtime PM and PHYs while the handler can still run.
Detaching via irq_set_chained_handler(pp->irq, NULL), calling
synchronize_irq(pp->irq), and then clearing handler data avoids both races.

[ ... ]

> @@ -671,6 +670,19 @@ static int dra7xx_pcie_configure_two_lane(struct dev=
ice *dev,
>  	return 0;
>  }
> =20
> +static void dra7xx_pcie_deinit(struct dra7xx_pcie *dra7xx)
> +{
> +	struct dw_pcie *pci =3D dra7xx->pci;
> +
> +	if (pci->mode =3D=3D DW_PCIE_RC_TYPE) {
> +		dw_pcie_host_deinit(&pci->pp);
> +	} else {
> +		dw_pcie_stop_link(pci);
> +		pci_epc_deinit_notify(pci->ep.epc);
> +		dw_pcie_ep_deinit(&pci->ep);
> +	}
> +}

[Severity: Medium]
In endpoint mode, can dra7xx_pcie_remove() tear down the controller and
epc->windows while the EPC configfs group is still registered?

dw_pcie_ep_init() allocates the EPC with devm_pci_epc_create(), so
devm_pci_epc_release() -> pci_epc_destroy() only unregisters the configfs
group during devres_release_all() after dra7xx_pcie_remove() returns.
Meanwhile, dra7xx_pcie_deinit() calls dw_pcie_stop_link() without epc->lock
and frees epc->windows via dw_pcie_ep_deinit() -> pci_epc_mem_exit():

CPU0 (dra7xx_pcie_remove)          CPU1 (configfs / EPF)
dra7xx_pcie_deinit()
  dw_pcie_stop_link(pci)           pci_epc_start_store()
  dw_pcie_ep_deinit(&pci->ep)        pci_epc_start() /* holds epc->lock */
    pci_epc_mem_exit(epc)              dra7xx_pcie_start_link()
      kfree(epc->windows)
pm_runtime_put_sync(dev)
dra7xx_pcie_disable_phy(dra7xx)
                                     /* MMIO to clock-gated controller or
                                      * UAF on epc->windows */
devres_release_all(dev)
  devm_pci_epc_release()
    pci_epc_destroy(epc)

A racing configfs start or active EPF callback can re-enable LTSSM_EN,
perform MMIO to a clock-gated and PHY-disabled controller, or hit a
use-after-free on epc->windows.  Stopping the link via pci_epc_stop() and
ordering EPC unregistration before EP teardown, runtime PM put, and PHY
disable would prevent this.

[ ... ]

> @@ -840,6 +850,18 @@ static int dra7xx_pcie_probe(struct platform_device =
*pdev)
>  	return ret;
>  }
> =20
> +static void dra7xx_pcie_remove(struct platform_device *pdev)
> +{
> +	struct dra7xx_pcie *dra7xx =3D platform_get_drvdata(pdev);
> +	struct device *dev =3D &pdev->dev;
> +
> +	devm_free_irq(dev, dra7xx->main_irq, dra7xx);
> +	dra7xx_pcie_deinit(dra7xx);
> +	pm_runtime_put_sync(dev);
> +	pm_runtime_disable(dev);
> +	dra7xx_pcie_disable_phy(dra7xx);
> +}

[Severity: Medium]
Should dra7xx_pcie_remove() disable the wrapper MSI interrupts in
PCIECTRL_DRA7XX_CONF_IRQENABLE_SET_MSI and unhook pp->irq before calling
dra7xx_pcie_deinit()?

On a live root complex, neither pci_remove_root_bus() nor
dw_pcie_stop_link() clears pending RW1C status bits in
PCIECTRL_DRA7XX_CONF_IRQSTATUS_MSI or PCIE_MSI_INTR0_STATUS, and wrapper
MSI interrupts remain enabled while dw_pcie_free_msi() frees
pp->msi_irq_domain.  If an unmapped MSI status bit is latched,
dra7xx_pcie_handle_msi_irq() loops up to 1001 times calling
generic_handle_domain_irq() on the freed pp->msi_irq_domain.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209141353.5396=
3-1-liguangshuo@mail.sdu.edu.cn?part=3D1
