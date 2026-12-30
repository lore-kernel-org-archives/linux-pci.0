Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637246;
	b=zPHJ6rMT5rb3DYQpw2954Lu6cBX1Yda+tzLEIr1ZwKiAj/1/ov+osEuOMoB4+WTTXnRw
	 gTdt9/N2cZKPOJ+uUMR8MwSvA9SPrDeWmVG0aPrSqLNoNuDnF2hDjXGxowxx3ljlCYoro
	 RJvvfeBf3Sdm2JsIduDoBZbb7G9pUfMTdop40X9P5rwpUtIy3S1ZdKIYPXlwI1pgma75/
	 rQ8YUNSbRLn22JGZwgptQ+zPUYN0SZrxOW8jUhQLFU4YVS+3krmvorHJlNJdDfN1o0yTW
	 F5K3if6uI0IvuMaIWHdC2lSmP4ml/hYdQkP4YGjZ3QOjmeJ779q3poe2xQtmvx6z4NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637246;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zaseVcJVL5NifuYvBc6Amd8nzTUL0ixul2U2h/3KvhY=;
	b=1fdDw5deYDeC40ipB7sf71CP+XXJEKvCB3d8RP5O6Fq6WjMC444jgN5Th9QImLMcSwHS
	 Fv+SKXzMJqpe6lLHFStOdxJJ1qppf+TKL4M95sMIZKh3wCVzalMrkCF3NZ3Cp+iO9h34D
	 NIIlW5osQTM0gmIFg3ng1IbySf8gasmBec08jK87Yn9dh0wNlQJ6Iv2G/t2p2eiK/dLbX
	 p3+oQD9TjfulvUKDqrsnGBIW1iu6uoMlvpZYA/CWRAK9myg993GTve5skf0BQkVglw0Gs
	 VD9wFU7Iy9eheS6DZwqWLxMPh39fmqt8cojdxy5qkx1BsCbbORBsDRXv4yIiallHQxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKEJevpZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC007606A31F
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 13:27:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKEJevpZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A3191F000D9;
	Wed, 30 Dec 2026 13:27:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798637246;
	bh=zaseVcJVL5NifuYvBc6Amd8nzTUL0ixul2U2h/3KvhY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HKEJevpZQNIvnJHfPTr652RoSpQkRlOooKD3sq/USrJ3fd71/OE7VYgUgr5Ng3jib
	 FhZv8JBL/dbBEKc4GCBCJ1l9C+pqfAfPV+d5aEBqtR+WX3kcXqRbemSrpyqZH43j7P
	 bfAHF2gdiXsKjpHj1xev84uXp7jeM03ArmjV2xvonFA3+vAQbwC29KN4nQfal/xEV0
	 psoyhzVnjcuQq3+0M9zMPyxhG3gfz0euykD9uA12V4LAHEqmkKQZkxuZzXyu9VdHNY
	 Htuu8QdiuA/ELdQ+e4Ilt2fkltxIuC2AcMlob44K3ipGVIXpF0TsW0Bd+Lcfx/LAdj
	 abfO0zQzanj5g==
Message-ID: <sashiko-outbox-292856@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI: keystone: Deinitialize endpoint on remove
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <lgs201920130244@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261230131630.1745139-1-lgs201920130244@gmail.com>
References: <20261230131630.1745139-1-lgs201920130244@gmail.com>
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
Date: Wed, 30 Dec 2026 13:27:25 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] PCI: keystone: missing link stop before EP teardown in
  ks_pcie_remove()
- [Medium] PCI: keystone: EP mem and PM teardown before devres destroys
  pci_epc
- [Low] PCI: keystone: duplicate mode field in struct keystone_pcie
--

commit 7c9fb0719e9e9dd791166d705df7f14c6bbf0edd
Author: Guangshuo Li <lgs201920130244@gmail.com>

PCI: keystone: Deinitialize endpoint on remove

This commit caches the controller mode in struct keystone_pcie during
probe and tears down DesignWare endpoint state via pci_epc_deinit_notify()
and dw_pcie_ep_deinit() in ks_pcie_remove().

> diff --git a/drivers/pci/controller/dwc/pci-keystone.c b/drivers/pci/cont=
roller/dwc/pci-keystone.c
> index 93332fa2fad7b..2e65d060d4fd2 100644
> --- a/drivers/pci/controller/dwc/pci-keystone.c
> +++ b/drivers/pci/controller/dwc/pci-keystone.c
> @@ -137,6 +137,7 @@ struct keystone_pcie {
>  	/* Application register space */
>  	void __iomem		*va_app_base;	/* DT 1st resource */
>  	struct resource		app;
> +	enum dw_pcie_device_mode mode;
>  	bool			is_am6;
>  };

[Severity: Low]
Can ks_pcie_probe() and ks_pcie_remove() reuse pci->mode instead of adding
a duplicate mode field to struct keystone_pcie?

struct dw_pcie already defines enum dw_pcie_device_mode mode
unconditionally, and ks_pcie_remove() already loads ks_pcie->pci.  Other
dual-mode DesignWare drivers such as pci-dra7xx.c, pcie-artpec6.c, and
pcie-designware-plat.c store the mode directly in pci->mode.

[ ... ]

> @@ -1336,8 +1338,14 @@ static int ks_pcie_probe(struct platform_device *p=
dev)
>  static void ks_pcie_remove(struct platform_device *pdev)
>  {
>  	struct keystone_pcie *ks_pcie =3D platform_get_drvdata(pdev);
> +	struct dw_pcie *pci =3D ks_pcie->pci;
>  	struct device *dev =3D &pdev->dev;
> =20
> +	if (ks_pcie->mode =3D=3D DW_PCIE_EP_TYPE) {
> +		pci_epc_deinit_notify(pci->ep.epc);
> +		dw_pcie_ep_deinit(&pci->ep);
> +	}

[Severity: Medium]
Should dw_pcie_stop_link(pci) be called before pci_epc_deinit_notify() and
dw_pcie_ep_deinit()?

If the driver is unbound while the endpoint is active, neither
pci_epc_deinit_notify() nor dw_pcie_ep_deinit() clears LTSSM_EN_VAL in
CMD_STATUS.  BARs, iATU windows, eDMA, runtime PM, and PHYs are torn down
while the host can still issue PCIe transactions.

Leaving LTSSM_EN_VAL set can also let link training start prematurely on
re-probe before dw_pcie_ep_init_registers() completes.  For comparison,
stm32_pcie_remove() in pcie-stm32-ep.c calls dw_pcie_stop_link(pci) first.

> =20
>  	pm_runtime_put(dev);
>  	pm_runtime_disable(dev);
>  	ks_pcie_disable_phy(ks_pcie);

[Severity: Medium]
Can tearing down endpoint memory and power here race with the still-live
pci_epc device and its configfs group?

dw_pcie_ep_init() registers the EPC via devm_pci_epc_create(), so
pci_epc_destroy() and configfs removal only run in devres_release_all()
after ks_pcie_remove() returns.  pci_epc_deinit_notify() does not unbind
EPFs and is a no-op for drivers without epc_deinit, such as pci-epf-vntb:

CPU0                              CPU1
ks_pcie_remove()
  dw_pcie_ep_deinit(&pci->ep)
    pci_epc_mem_exit(epc)
                                  pci_epc_mem_alloc_addr(epc, ...)
                                    mem =3D epc->windows[i]
      kfree(mem->bitmap)
      kfree(mem)
      kfree(epc->windows)
      epc->mem =3D NULL
                                    mutex_lock(&mem->lock)
                                      <-- use-after-free
devres_release_all()
  pci_epc_destroy(epc)

In the same window, dw_pcie_ep_align_addr() dereferences the cleared
epc->mem, an active EPF raising an MSI writes to the already unmapped
ep->msi_mem, and configfs callbacks can access hardware after
pm_runtime_put() and ks_pcie_disable_phy().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230131630.1745=
139-1-lgs201920130244@gmail.com?part=3D1
