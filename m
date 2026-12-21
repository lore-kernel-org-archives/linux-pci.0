Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888511;
	b=pO1kbp9+I9HyIj34eX9HVfTxCMpwu67bJYi+Zpmz6Glx0N8waeHJZ+DJqfZGQFhWcgrt
	 4m6IjNtzJYsOkC7qgywp5BC/QpTaR6rBP9lBMeZXX4KqND/vJYaBIuY5aHQgKtVGYm5Dz
	 1zKKG0ayCqGrQYxLmBMMotQgI9FBfwy8D52XeMZfUmNs3iwjUtn6wXicMER8K01RwoDFy
	 jVP3GEL9rFxetbkE/M8NN1L2B/JOTb9vmAFJwHdprgZefxXUtxpBUGYtS1zJSxTH4wAfV
	 k9RRhgCU2sPsT2BgwQnV/gO8zTujZwt7fS39k68HJnkhr4yV2vCYZsqK3hk+O0olc0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888511;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Rv+jAwc87thr2p1KJQcOd5a7PYiuCyvt0Rkuoe3gkdg=;
	b=jBH2VQZmbEpnIcc9x/f7eNDjT4kxSEVMIMxdOQv/O51q12uGCnNysru5bSILAnnQG8kM
	 GsUlqOlCyL9iNi/pksLcqzeMRqS7CblV+U/ba6/TYQp5k7P/Ig1LBqNaFKBnAWxyq4lUO
	 zVpSVzsAxks3cA3wLllU71JN+acY0ybue9X2HKVTe7m/h6rDgV4cX+xzNrjhcPOl6+hjK
	 0LCVyIwXu7SiYEc8pLKlFa9AYTfz52REPfZjRobW+cuMN7Mj5/G79+wa4o+erJ1F6so1W
	 48rsviSF85b1X9Gr/2kjMtvGmedyi5rJUms3PibQ8rVTh3onKAehD1PwSEudJBvqf2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkf8Se6W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B23606A31A;
	Mon, 21 Dec 2026 21:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkf8Se6W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 448CD1F000D9;
	Mon, 21 Dec 2026 21:28:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888510;
	bh=Rv+jAwc87thr2p1KJQcOd5a7PYiuCyvt0Rkuoe3gkdg=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=kkf8Se6WYKhlcE1bWAHcS6hi4elJki3v4DoqntBbCtj/8LayPsBbJlp7j3il7mTLF
	 BXvH43mlPvRBI2ElwJT5BPLaJmvP7qPv0g3/ohVSqf5X5yBhtiGzq9sA5OPwFxMRf/
	 956X+npo9n1TazFO2u8sjRmxlZxeDL8c/D9h4e7cKoaha+iamI/1mrywCzAfbT+uEp
	 oMsajiKghzkHtzhB1C8hRjWSs4rSLD+s67r1B5lVbTYD1hPgArKnZ0T/xac550Uqyc
	 sInQchpxeD/PBLybBga4LOfUyj/1V9Quesx4QZfvHJVHI9OVpG+MoIkLBU3tnjVReB
	 i16cbrStKWMoA==
Date: Mon, 21 Dec 2026 15:28:29 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: Jingoo Han <jingoohan1@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
	Nirmal Patel <nirmal.patel@linux.intel.com>,
	Jonathan Derrick <jonathan.derrick@linux.dev>,
	konrad.dybcio@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v10 3/4] PCI: dwc: Add dw_pcie_mask_msi() to mask chained
 MSI without freeing domain
Message-ID: <20261221212829.GA3235269@bhelgaas>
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
In-Reply-To: <20261126-shutdown-v10-3-fed60d9687f2@oss.qualcomm.com>

[+cc Nirmal, Jonathan]

On Thu, Nov 26, 2026 at 10:47:01AM +0530, Krishna Chaitanya Chundru wrote:
> dw_pcie_free_msi() detaches the chained MSI handler(s) and then removes
> the MSI IRQ domain via irq_domain_remove(). That is correct for the
> dw_pcie_host_deinit() teardown path, where PCI devices have already been
> removed and no MSI mappings remain.
> 
> It is not safe to call from the shutdown()/reboot path. device_shutdown()
> does not remove PCI devices or tear down their per-device child MSI
> domains, so endpoint drivers that do not free their MSI vectors in a
> shutdown callback leave live MSI descriptors parented to the domain.
> Removing the domain there orphans those descriptors and leaves dangling
> references to freed memory: during a subsequent kexec CPU teardown, IRQ
> migration walks irq_data->parent_data and can dereference the freed
> msi_irq_domain.

This sounds like a fairly generic issue, not anything qcom- or even
DWC-specific.  There are several other drivers that implement
.shutdown(); did you audit them for similar issues?

vmd_shutdown() does call irq_domain_remove().

> Add dw_pcie_mask_msi(), which clears the chained handler on the MSI
> parent interrupt line(s) via irq_set_chained_handler_and_data(). That
> masks the line(s) at the irqchip under desc->lock while leaving the IRQ
> domain and the downstream MSI mappings intact. disable_irq() is not used
> here: the parent lines are chained handlers, so the standard flow-handler
> disabled-check never runs, and on irqchips without .irq_disable (e.g.
> GIC) a lazy disable would leave the line unmasked and a late MSI could
> still reach dw_handle_msi_irq() and touch unclocked DBI registers.
> 
> dw_pcie_free_msi() now reuses the helper, so it is exactly the shutdown
> masking plus irq_domain_remove().
> 
> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
> ---
>  drivers/pci/controller/dwc/pcie-designware-host.c | 17 ++++++++++++++++-
>  drivers/pci/controller/dwc/pcie-designware.h      |  4 ++++
>  2 files changed, 20 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/pci/controller/dwc/pcie-designware-host.c
> index 0837bb9e67e0..c81424e2f95c 100644
> --- a/drivers/pci/controller/dwc/pcie-designware-host.c
> +++ b/drivers/pci/controller/dwc/pcie-designware-host.c
> @@ -227,7 +227,16 @@ int dw_pcie_allocate_msi_domains(struct dw_pcie_rp *pp)
>  }
>  EXPORT_SYMBOL_GPL(dw_pcie_allocate_msi_domains);
>  
> -void dw_pcie_free_msi(struct dw_pcie_rp *pp)
> +/**
> + * dw_pcie_mask_msi - Detach and mask the chained MSI parent interrupt(s)
> + * @pp: DWC PCIe RP private data
> + *
> + * Detach the chained MSI handler(s), which masks the parent IRQ line(s),
> + * while leaving the MSI domain and downstream mappings intact (unlike
> + * dw_pcie_free_msi()). Safe for the shutdown() path, where PCI devices
> + * and their MSI descriptors are not removed.
> + */
> +void dw_pcie_mask_msi(struct dw_pcie_rp *pp)
>  {
>  	u32 ctrl;
>  
> @@ -235,6 +244,12 @@ void dw_pcie_free_msi(struct dw_pcie_rp *pp)
>  		if (pp->msi_irq[ctrl] > 0)
>  			irq_set_chained_handler_and_data(pp->msi_irq[ctrl], NULL, NULL);
>  	}
> +}
> +EXPORT_SYMBOL_GPL(dw_pcie_mask_msi);
> +
> +void dw_pcie_free_msi(struct dw_pcie_rp *pp)
> +{
> +	dw_pcie_mask_msi(pp);
>  
>  	irq_domain_remove(pp->msi_irq_domain);
>  }
> diff --git a/drivers/pci/controller/dwc/pcie-designware.h b/drivers/pci/controller/dwc/pcie-designware.h
> index f774fc6d2a24..677e5423c5e4 100644
> --- a/drivers/pci/controller/dwc/pcie-designware.h
> +++ b/drivers/pci/controller/dwc/pcie-designware.h
> @@ -908,6 +908,7 @@ void dw_handle_msi_irq(struct dw_pcie_rp *pp);
>  void dw_pcie_msi_init(struct dw_pcie_rp *pp);
>  int dw_pcie_msi_host_init(struct dw_pcie_rp *pp);
>  void dw_pcie_free_msi(struct dw_pcie_rp *pp);
> +void dw_pcie_mask_msi(struct dw_pcie_rp *pp);
>  int dw_pcie_setup_rc(struct dw_pcie_rp *pp);
>  int dw_pcie_host_init(struct dw_pcie_rp *pp);
>  void dw_pcie_host_deinit(struct dw_pcie_rp *pp);
> @@ -938,6 +939,9 @@ static inline int dw_pcie_msi_host_init(struct dw_pcie_rp *pp)
>  static inline void dw_pcie_free_msi(struct dw_pcie_rp *pp)
>  { }
>  
> +static inline void dw_pcie_mask_msi(struct dw_pcie_rp *pp)
> +{ }
> +
>  static inline int dw_pcie_setup_rc(struct dw_pcie_rp *pp)
>  {
>  	return 0;
> 
> -- 
> 2.34.1
> 
