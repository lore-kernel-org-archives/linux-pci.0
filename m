Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806744;
	b=M2kKl+0NGCRkItCv8dY0cs0wjZLb6kl9PDx4WnldtrcopS/vxOi0QiJoTpkSw7QEZ4Ju
	 9y1z35YFvqB9i8uXOnJoPtkljZ7hSH30xY5AglyMOyVa3qK3lJpcFNrcZ697smq6ZCjVZ
	 v5d5Lxpnwg1O5CKm1qnCbTnmUUV7CUapjF7fNKcvLYvEgttJfezykdtgdtPskJV1UIsKe
	 TwuH9dU0UmGXDuB5b4xXsxTfUnD0MYpn4hahvA8NJLeRN17lUNYwDI95G6nyC9lx1pklh
	 OnxbwXGP/Y8ZyygyUl9W/AkTvcadgDt0rgmmA372CRpEsttuzhIBHvAlqJ2H/K58kqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806744;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UHyBcuMq49Cjlm+QAfVakvg/QZxKeHelXsY8N1KUx/g=;
	b=0A9ML6h2LAU3/8OswkiyHXLO90xhPetYPbZnEEkclqGcJx/CvkJiM4LKENCVc++pGvVo
	 qeJkH2shnBRr9XWPsMI1lpydKTDC1K4geidFd1MxRFdpQXFUr7dBcheAIMCNlzKtaDdfp
	 IRhGwFu0gFYIbzot3cYljflo/HEm+nJwFmCXWhyo1enULQjkyoOJJuYRmIArn9Ewb1kJv
	 wfP5Yh2CYwWmISPvD138g3qcKz6osI5gVzYdBoABhFUsGo/18KdFurDYrfo0cd3iZWGTF
	 Sd6pbRFr5v4VRBpgxwUvMnU7ONctx/VsyzHT7yU/JveKhEqFRUCogijV4gPqtFuuW/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=II39qQUK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56718606A31D
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 08:59:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=II39qQUK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CADB41F0092B;
	Wed,  9 Dec 2026 08:59:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796806743;
	bh=UHyBcuMq49Cjlm+QAfVakvg/QZxKeHelXsY8N1KUx/g=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=II39qQUKkzpkNEo0X1iTC1KvTUOSpSKn9WFnkAZb1c8NmnMdJANf+pVc3J6xUm2Ci
	 Xro5mXx8gbeaYTKPOg5C5PIS84cfGUaUZL5PBSsh5ZUz+L++2bXaPnbECsIxp4Tiok
	 s34b/+hUGYxLHUFgzEtbfLnkkYZ0dOznEtkxmM9+mX6AwRVR1iytHUxrKl46gwpbFV
	 V6tEhkbGWI66nI0X0yTV+0KQ1XDpBhw5XZSbysWax6xUpAWgWdL9LsP7qRS0gGnCSl
	 aH7wjjpG8HbAJyfUW2hlBxww8nVD4Qj1oW369FSugjPk31Q7XFLBObAzLex7/UtsOs
	 /bklAj6W9qCrg==
Message-ID: <sashiko-outbox-258313@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI: keystone: Fix NULL deref in error IRQ handler
 during probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-pci@vger.kernel.org
In-Reply-To: <6508F583-C160-4EC7-996A-F6CB0A36138B@stu.pku.edu.cn>
References: <20261207193457.GA1350506@bhelgaas>
 <6508F583-C160-4EC7-996A-F6CB0A36138B@stu.pku.edu.cn>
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
Date: Wed, 09 Dec 2026 08:59:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: keystone: error IRQ still registered before clocks in
  ks_pcie_probe()
--

commit 79760141ca9f45554697a3312befa0833fed4518
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

PCI: keystone: Fix NULL deref in error IRQ handler during probe

This commit moves the ks_pcie->pci assignment ahead of devm_request_irq()
in ks_pcie_probe() so ks_pcie_err_irq_handler() does not dereference a
NULL pointer if a shared interrupt fires during probe.

Link: https://lore.kernel.org/r/2294420F-67F0-421E-A24D-37076F25E66B@stu.pk=
u.edu.cn

> diff --git a/drivers/pci/controller/dwc/pci-keystone.c b/drivers/pci/cont=
roller/dwc/pci-keystone.c
> index ebf341b45cd62..f05632cd6d04d 100644
> --- a/drivers/pci/controller/dwc/pci-keystone.c
> +++ b/drivers/pci/controller/dwc/pci-keystone.c
> @@ -1185,6 +1185,8 @@ static int ks_pcie_probe(struct platform_device *pd=
ev)
>  	if (irq < 0)
>  		return irq;
> =20
> +	ks_pcie->pci =3D pci;
> +
>  	ret =3D devm_request_irq(dev, irq, ks_pcie_err_irq_handler, IRQF_SHARED,
>  			       "ks-pcie-error-irq", ks_pcie);
>  	if (ret < 0) {

[Severity: Medium]
Does keeping devm_request_irq() before pm_runtime_get_sync() leave an
unclocked MMIO access in ks_pcie_err_irq_handler()?

Right after reading ks_pcie->pci->dev, ks_pcie_handle_error_irq() reads
ERR_IRQ_STATUS via ks_pcie_app_readl().  On Keystone2, the PCIe PSC
clock is only enabled later in pm_runtime_get_sync(), because
pm_clk_acquire() only calls clk_prepare() and clk_psc_ops has no .prepare.

If a shared interrupt arrives before pm_runtime_get_sync(), the handler
reads clock-gated PCIe registers and risks an external data abort or bus
hang.  The same happens on probe deferral under CONFIG_DEBUG_SHIRQ, when
__free_irq() invokes the handler during devres cleanup.

Moving devm_request_irq() after pm_runtime_get_sync() would fix both the
NULL pointer dereference and the unclocked MMIO access.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/6508F583-C160-4EC7-=
996A-F6CB0A36138B@stu.pku.edu.cn?part=3D1
