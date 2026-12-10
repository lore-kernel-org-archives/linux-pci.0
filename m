Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934735;
	b=x7ZcQ6SXXy0TWLWtbLrAksHgml2TzAzl05Tpm/M9YArv8pKaoTq/Os4abcUSLY2wvrcm
	 f7Y/EH7CiujaJkLmfBmlZmUhiFGqYg76BlNL1Bt1xg5A4edDausDYguDKC/P5hFjYv23M
	 K2Xli00DxtUVE97fSfk+MB3llk57u5aExNXXIJxyruBJuqTxxUU1JXGYUn6FcwYuLYBsR
	 JOU1Gv79879JCpCEwzoZvDHNGKWjs/N2hWma6SBByUl3aawMSi5uldpyQt7gCb01fzKHV
	 aebITp3O15TsLvseoAb4dK2dmkhN+P3ygzFR1KFhBx63S6GzrafIhg8IPK8iTA+zpCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934735;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TxOfKkAHGV0fQehE9S1jUSpZNnhsWKiTU8vpSoZN3Yw=;
	b=oxRZTB6uOO6huJ9PEIMpZyGhoYnPoIZVIobtWEP2/cBFkNoiSeaib89VVEinZK7D+Q50
	 Seisl1wWEBSlXE6oWQo3abfX/cAPJJj4ERBZHVnZQAzWBMGeTi+etVPx45Svol9mBff9P
	 FItNVpzN7otavh7syTOxErhGocwq2xdpk/Ni4WiLcAU3nKRtN5jJwCGdZWa52CAI6AJiM
	 M6jvIIfTLkEZHeueszdET/4CJOYVOpwsBTG0KDMdUvkMANE+roov4N13kR5qyfnczmu/i
	 1QuZKiOrV+HJVut0I5OGGj2Y1Fp9lfUbIpeNvm9GMHcS5RzJkMbaJeWBP8pshmZINcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZlw1Jl+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB13E606A31D
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 20:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZlw1Jl+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 769251F00936;
	Thu, 10 Dec 2026 20:32:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934735;
	bh=TxOfKkAHGV0fQehE9S1jUSpZNnhsWKiTU8vpSoZN3Yw=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=OZlw1Jl+s5Td3A+CjIxyk+QP5OxedSbrHLzQ5K0KKpPNo5K0RODdf2AHi/QIt+wkE
	 hQqlLTttNvPZb2Z7X/Yinx9LTKZenhCvX+AnbzbanOU5DlzJp3RHQDQIvv3qTS+1ez
	 BqLvy5ICWBaIG8Ci17yce0q0LMBUfLb/ip0louhOrrEo0MQ69RnJwlFN7oXtTHZ1Eg
	 qOnVyg4uYxppXmFDWqdhcOQwaqMWFjgkTyCZqm9HXBlfgA7OKN0KlaBseWntDYCut5
	 DYUVA13fjTGfAgpw/zxHXC7EQVan6vjfxuOZPSxAx6CLUGvwHzZtvMIpmelc3tJsls
	 t7Z6ZQGdU2sAw==
Date: Thu, 10 Dec 2026 14:32:14 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: srikanth.thokala@intel.com, lpieralisi@kernel.org,
	kwilczynski@kernel.org, mani@kernel.org, robh@kernel.org,
	bhelgaas@google.com, linux-pci@vger.kernel.org
Subject: Re: [PATCH] PCI: keembay: Fix potential stale MSI handler on probe
 failure
Message-ID: <20261210203214.GA1758998@bhelgaas>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209132110.8016-1-liguangshuo@mail.sdu.edu.cn>

On Wed, Dec 09, 2026 at 09:21:10PM +0800, Guangshuo Li wrote:
> If probe fails after installing the chained MSI handler, the parent
> IRQ retains a pointer to the freed controller data.
> 
> Keep the IRQ lookup early, but install the handler just before host
> initialization and clear it if that last step fails.
> 
> This issue was found by our static analysis tool under development.

Thank you very much for this and similar fixes to other drivers!

When your tool finds more issues, can you make fixes across all the
PCI controller drivers at once and send them all together as a series?

That way we can easily see that all the drivers have been updated with
a similar subject line, commit log, and hopefully similar style across
the drivers, and it's easy to review them together.

> Fixes: 0c87f90b4c13 ("PCI: keembay: Add support for Intel Keem Bay")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/pci/controller/dwc/pcie-keembay.c | 28 ++++++-----------------
>  1 file changed, 7 insertions(+), 21 deletions(-)
> 
> diff --git a/drivers/pci/controller/dwc/pcie-keembay.c b/drivers/pci/controller/dwc/pcie-keembay.c
> index 7cb149803ae2..abe9fc3accf9 100644
> --- a/drivers/pci/controller/dwc/pcie-keembay.c
> +++ b/drivers/pci/controller/dwc/pcie-keembay.c
> @@ -261,23 +261,6 @@ static void keembay_pcie_msi_irq_handler(struct irq_desc *desc)
>  	chained_irq_exit(chip, desc);
>  }
>  
> -static int keembay_pcie_setup_msi_irq(struct keembay_pcie *pcie)
> -{
> -	struct dw_pcie *pci = &pcie->pci;
> -	struct device *dev = pci->dev;
> -	struct platform_device *pdev = to_platform_device(dev);
> -	int irq;
> -
> -	irq = platform_get_irq_byname(pdev, "pcie");
> -	if (irq < 0)
> -		return irq;
> -
> -	irq_set_chained_handler_and_data(irq, keembay_pcie_msi_irq_handler,
> -					 pcie);
> -
> -	return 0;
> -}
> -
>  static int keembay_pcie_ep_init(struct dw_pcie_ep *ep)
>  {
>  	struct dw_pcie *pci = to_dw_pcie_from_ep(ep);
> @@ -340,14 +323,14 @@ static int keembay_pcie_add_pcie_port(struct keembay_pcie *pcie,
>  	struct dw_pcie_rp *pp = &pci->pp;
>  	struct device *dev = &pdev->dev;
>  	u32 val;
> -	int ret;
> +	int irq, ret;
>  
>  	pp->ops = &keembay_pcie_host_ops;
>  	pp->msi_irq[0] = -ENODEV;
>  
> -	ret = keembay_pcie_setup_msi_irq(pcie);
> -	if (ret)
> -		return ret;
> +	irq = platform_get_irq_byname(pdev, "pcie");
> +	if (irq < 0)
> +		return irq;
>  
>  	pcie->reset = devm_gpiod_get(dev, "reset", GPIOD_OUT_HIGH);
>  	if (IS_ERR(pcie->reset))
> @@ -371,8 +354,11 @@ static int keembay_pcie_add_pcie_port(struct keembay_pcie *pcie,
>  	writel(val | PCIE_RSTN, pcie->apb_base + PCIE_REGS_PCIE_CFG);
>  	keembay_ep_reset_deassert(pcie);
>  
> +	irq_set_chained_handler_and_data(irq, keembay_pcie_msi_irq_handler,
> +					 pcie);
>  	ret = dw_pcie_host_init(pp);
>  	if (ret) {
> +		irq_set_chained_handler_and_data(irq, NULL, NULL);
>  		keembay_ep_reset_assert(pcie);
>  		dev_err(dev, "Failed to initialize host: %d\n", ret);
>  		return ret;
> 
> base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
