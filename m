Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528379;
	b=DN5/LyctnkBtuNS+4GFJTne4kM0Dg+haDgYzSLk0p6+ho5krMUkKKWCNlsCzpzTUdnWL
	 54hIfl0/NDUmBVatG2YHJUogpGs7IolxsyLj18NN9EkeuG1+pvxnEIjpt+Gq2EC27WGen
	 Da5qc4AgyzB85yHTPNX8y6yn8XB7cpHWnSRLgYazSSluTYSjCAK5PDzxKucQ5CGCsKebz
	 RENGTIcLiJZ4jL61uJuPpB/69+tOZFZ7x/iLb9A3mWRs/GsWkwdmoohJ1oz2hTuNdPpA5
	 XaZL84cmB4ESgxVG+KtB/TU49SQKNoEGQavPU2Rihe3fCmCgQdZChBoBQzHBJFJKkfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528379;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=lGxrHggklDeY2pQamRgaeqKdPp/geWi/JtYxS2jRo1s=;
	b=gyHX5F294boSavtY2/VhwRfCCX2zbeilkLPYj5VnE9uDTmACfoiK6dtRSoUsuLnKtjCL
	 wY36dJEN8n/t+wJAmbzyML2gjsPRSBjOADd4eNRPYsnkulzPmb6+BBAQNOHE4N0sBSaSl
	 b8Y0Nav3aij3oSF3pMLqBOF/h9iNzxqq7YwIXHcLAJa6cE9Ji4CDCOlvzDGW8zW7R1q3c
	 GkshaPvEIMXh12b2ZKJJslyRrDnYybgjvH693zcDkto7+1tvw10TI92eJ+uURyrtzt0wY
	 8iMIGBDqtJRUYaQAlBaacjxWPyKOQZzrxKI2vvxl3lBLIhaumfPi63ZiEdCmfZofYBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GSHEI6jc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4B9606A31F;
	Tue, 29 Dec 2026 07:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GSHEI6jc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9005D1F000D9;
	Tue, 29 Dec 2026 07:12:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798528379;
	bh=lGxrHggklDeY2pQamRgaeqKdPp/geWi/JtYxS2jRo1s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GSHEI6jcpDOfzpRbBCKHrACRx3hJA1pIG/fKzdRNpS7okivII9PNUVTWe/h3clgms
	 /TNkYmGvTTdmWCAK0yDNUVH0nTZdHjUGRSHe7U4irGp8Ovd+aHftf8OK32Qb73LpSi
	 KCS70vfXxypWkSZvSXbk2jbBWGbocaZo+Ss13jv/yi+LGhisYUaW14bDnpBi7h8VvU
	 WEYVgV0rb+FPpiFzjwKAFQ6GmGztw+76i22ZcwHKgI9mO8xZJcxnZq6sOkDoKqnQ1u
	 WgGXOZvHLReIvq8thEymfGbuYvYcRXIsOtHSo9fuzqrDKHYKGOvTyhl7b4AJuhb8lh
	 PlxbvB+SLf4SA==
Date: Tue, 29 Dec 2026 12:42:50 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: "Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
	Linus Walleij <linusw@kernel.org>, rathodpriyank@google.com, linux-pci@vger.kernel.org, 
	imx@lists.linux.dev, frank.li@nxp.com, hongxing.zhu@nxp.com, 
	Sherry Sun <sherry.sun@nxp.com>
Subject: Re: [PATCH v3] PCI: Release the WAKE# GPIO if wake IRQ setup fails
Message-ID: <azNX38WDKqvqPeey@debian>
References: <20261229-pci_wake-v3-1-a94604f0545e@nxp.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261229-pci_wake-v3-1-a94604f0545e@nxp.com>

On Tue, Dec 29, 2026 at 11:10:10AM +0800, Sherry Sun (OSS) wrote:
> From: Sherry Sun <sherry.sun@nxp.com>
> 
> pci_configure_of_wake_gpio() stores the GPIO descriptor before setting
> up the dedicated wake IRQ. If IRQ setup fails, the device retains the
> GPIO until removal and pdev->wake remains set even though no WAKE# IRQ
> is available.
> 
> Return the setup error from pci_configure_wake_irq() and release the
> GPIO on failure. Store the descriptor in pdev->wake only after the IRQ
> has been registered and its trigger type configured successfully.
> 
> Fixes: 071e245ab749c ("PCI: Add support for PCIe WAKE# interrupt")
> Signed-off-by: Sherry Sun <sherry.sun@nxp.com>
> Reviewed-by: Priyank Rathod <rathodpriyank@google.com>
> ---
> Changes in v3:
> - Use `||` check in pci_configure_of_wake_gpio() as suggested by Priyank.
> - Collect reviewed-by tag.
> - Link to v2: https://lore.kernel.org/r/20261224-pci_wake-v2-1-9f7f9d86029a@nxp.com
> 
> Changes in v2:
> - Separate this patch from the V1 patch set into an independent patch.
> - Use if (!dev-wake) instead of if (!dn) in pci_remove_of_wake_gpio() as
>   suggested by Priyank.
> - Link to v1: https://lore.kernel.org/r/20261222-pci_wake-v1-0-1079aef6697d@nxp.com
> ---
>  drivers/pci/of.c | 26 +++++++++++++++-----------
>  1 file changed, 15 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/pci/of.c b/drivers/pci/of.c
> index 03181e472f77..87882bd5a14b 100644
> --- a/drivers/pci/of.c
> +++ b/drivers/pci/of.c
> @@ -589,14 +589,14 @@ int of_irq_parse_and_map_pci(const struct pci_dev *dev, u8 slot, u8 pin)
>  }
>  EXPORT_SYMBOL_GPL(of_irq_parse_and_map_pci);
>  
> -static void pci_configure_wake_irq(struct pci_dev *pdev, struct gpio_desc *wake)
> +static int pci_configure_wake_irq(struct pci_dev *pdev, struct gpio_desc *wake)
>  {
>  	int ret, wake_irq, irq_type;
>  
>  	wake_irq = gpiod_to_irq(wake);
>  	if (wake_irq < 0) {
>  		pci_err(pdev, "Failed to get wake IRQ: %d\n", wake_irq);
> -		return;
> +		return wake_irq;
>  	}
>  
>  	/*
> @@ -616,7 +616,7 @@ static void pci_configure_wake_irq(struct pci_dev *pdev, struct gpio_desc *wake)
>  	ret = dev_pm_set_dedicated_wake_irq(&pdev->dev, wake_irq);
>  	if (ret < 0) {
>  		pci_err(pdev, "Failed to set WAKE# IRQ: %d\n", ret);
> -		return;
> +		return ret;
>  	}
>  
>  	irq_type = gpiod_is_active_low(wake) ? IRQ_TYPE_LEVEL_LOW :
> @@ -625,10 +625,11 @@ static void pci_configure_wake_irq(struct pci_dev *pdev, struct gpio_desc *wake)
>  	if (ret < 0) {
>  		dev_pm_clear_wake_irq(&pdev->dev);
>  		pci_err(pdev, "Failed to set irq_type: %d\n", ret);
> -		return;
> +		return ret;
>  	}
>  
>  	device_init_wakeup(&pdev->dev, true);
> +	return 0;
>  }
>  
>  void pci_configure_of_wake_gpio(struct pci_dev *dev)
> @@ -636,7 +637,7 @@ void pci_configure_of_wake_gpio(struct pci_dev *dev)
>  	struct device_node *dn = pci_device_to_OF_node(dev);
>  	struct gpio_desc *gpio;
>  
> -	if (!dn && !dev->wake)
> +	if (!dn || dev->wake)

This is a pre-existing bug and should be fixed separately. With this moved out
of this patch,

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
