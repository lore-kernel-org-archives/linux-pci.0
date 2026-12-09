Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836943;
	b=yMw9XjGoCi+XNhGCWsp1zoHkGVgYQHDyks00m7dSSPFd3BaaI4XGWquAE95ROVMygku/
	 +bnK3MswBW5l7Zn/KZRF1RYXeDtWckBGHi9VLEVp1pBaCDiKwVHsyi+9SAcBy69SF1mm6
	 REzT7to8aLqhLOB2ePCJvQap8ztV5bT/sk31cg9tS++JAWg/6Ejm6LSpE7ma3tKmScL9i
	 ckybUB7O/G55Tl3rM+Lqj/SzXP5k1/FuB6lHun3+i4pWXydgDUaPpYpckzIgwztdqnGrZ
	 hsnpBqDvUvYQiNU2tq18caSuZUaoL252FMod7qjP8rZkBLtUZL6aHdGLkTFwS8E5EcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836943;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LoK+Tn7WjX9AfbYNNHoceACFnqhDIH2CrwAWmsS/EYg=;
	b=YHPOM3w+p4qVerz1CNN4XbTf1fRRGbHVgOXAXYgoC9W6KKfT0hznHOC1phMEWzOmBLf9
	 hiqJx+bXnXg/VbbbhxhDGYGFqbKi3RnqWM3wMt1e6HKVWFHmp7lge8GAMFLwoEuieAu46
	 auUqaYeKfVo3x3yRsHzL3n3drM8DNvcYa87GyUvXFaHOkojmBYrhDC8bvqOGyFPzXY/js
	 BahIZ8uifVjME8nn+tLI5mmdlxgeSKk3G2FscNtPbCYGt8FPSsL9dFmyU6qWQzFd6ABpQ
	 J3U3lx/+amd9Cy9LswsslpX0/RvdR9z32m72I9Q2y1A6piEjVz7sOggYfhWiLoA5oqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKwTJHhI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89526606A31D;
	Wed,  9 Dec 2026 17:22:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKwTJHhI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F29291F00936;
	Wed,  9 Dec 2026 17:22:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836943;
	bh=LoK+Tn7WjX9AfbYNNHoceACFnqhDIH2CrwAWmsS/EYg=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=fKwTJHhIQM0AiAkAAo75iJcfe7BZRMHD5zQycWY7JmO20njJ19u4huREUqZ7VKD9F
	 fCfbd8Z139MzcMgXWmNekmPz0LuZ8/polx8cR/r5gM7oV8iFv7IpqnPeThQw5a94nh
	 kuhHLayHwJshtYmt6CrgV8OQ3rvGSBndIPaOOtiV2NyE1tpdrbd7oVargDKOV5VL2j
	 Am9YfdpiI17WwE9s+7lmwfZ0AIHHlu2LZfYU/xWcuFUSXSVdTkWOgZwGJTs/RWFdwF
	 oWTUVueEeLPTBNRYep7dgcptx86zGjiUibIJAm1NfJBMFGIUjes6d7tnnzUJJgctwT
	 RcGsV1Hur88pw==
Date: Wed, 9 Dec 2026 11:22:21 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Niklas Cassel <cassel@kernel.org>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Wilfred Mallawa <wilfred.mallawa@wdc.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	James Le Cuirot <chewi@gentoo.org>, stable@vger.kernel.org,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH] PCI: dw-rockchip: Clear stale link down interrupt before
 unmasking it
Message-ID: <20261209172221.GA1661827@bhelgaas>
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
In-Reply-To: <20261123121217.1107902-2-cassel@kernel.org>

On Mon, Nov 23, 2026 at 01:12:17PM +0100, Niklas Cassel wrote:
> PCIE_LINK_REQ_RST_NOT_INT is set by smlh_req_rst_not, which according to
> the RK3568 TRM "is asserted after power-on reset until first link up".
> The bit is thus already pending when the driver unmasks the interrupt
> after resetting the controller, both in probe and in .reset_root_port(),
> so the interrupt fires as soon as it is unmasked, even though the link
> is up. Since each recovery resets the controller again, this results in
> an endless loop, as seen on a Quartz64 Model B (RK3566):
> 
>   pcieport 0000:00:00.0: Recovering Root Port due to Link Down
>   pcieport 0000:00:00.0: Root Port has been reset
>   pcieport 0000:00:00.0: AER: device recovery successful
>   pcieport 0000:00:00.0: Recovering Root Port due to Link Down
> 
> Clear the bit before unmasking the interrupt, and in .reset_root_port()
> only unmask it once the link is back up, like in probe. Also keep the
> interrupt masked while .reset_root_port() resets the controller, so the
> link down caused by the reset itself is not reported.
> 
> Fixes: b376b3ff9cb0 ("PCI: dw-rockchip: Implement .reset_root_port() and use for link down")
> Reported-by: James Le Cuirot <chewi@gentoo.org>
> Closes: https://lore.kernel.org/linux-pci/08cc96c5171fc969b074371692e6d95d46eba60b.camel@gentoo.org/
> Cc: stable@vger.kernel.org
> Signed-off-by: Niklas Cassel <cassel@kernel.org>

Applied to pci/for-linus for v7.4, thank you!

b376b3ff9cb0 appeared in v7.3-rc1 on August 30.  I guess there's not
much testing of this platform.

> ---
>  drivers/pci/controller/dwc/pcie-dw-rockchip.c | 24 +++++++++++++------
>  1 file changed, 17 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/pci/controller/dwc/pcie-dw-rockchip.c b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> index ab2e26699409..2ef7ae97eb10 100644
> --- a/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> +++ b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> @@ -686,6 +686,18 @@ static irqreturn_t rockchip_pcie_ep_sys_irq_thread(int irq, void *arg)
>  	return IRQ_HANDLED;
>  }
>  
> +static void rockchip_pcie_rc_unmask_link_down(struct rockchip_pcie *rockchip)
> +{
> +	u32 val;
> +
> +	rockchip_pcie_writel_apb(rockchip, PCIE_LINK_REQ_RST_NOT_INT,
> +				 PCIE_CLIENT_INTR_STATUS_MISC);
> +
> +	/* unmask hot reset/link-down reset */
> +	val = FIELD_PREP_WM16(PCIE_LINK_REQ_RST_NOT_INT, 0);
> +	rockchip_pcie_writel_apb(rockchip, val, PCIE_CLIENT_INTR_MASK_MISC);
> +}
> +
>  static int rockchip_pcie_configure_rc(struct platform_device *pdev,
>  				      struct rockchip_pcie *rockchip)
>  {
> @@ -739,9 +751,7 @@ static int rockchip_pcie_configure_rc(struct platform_device *pdev,
>  		return ret;
>  	}
>  
> -	/* unmask hot reset/link-down reset */
> -	val = FIELD_PREP_WM16(PCIE_LINK_REQ_RST_NOT_INT, 0);
> -	rockchip_pcie_writel_apb(rockchip, val, PCIE_CLIENT_INTR_MASK_MISC);
> +	rockchip_pcie_rc_unmask_link_down(rockchip);
>  
>  	return ret;
>  }
> @@ -898,6 +908,9 @@ static int rockchip_pcie_rc_reset_root_port(struct pci_host_bridge *bridge,
>  	u32 val;
>  	int ret;
>  
> +	val = FIELD_PREP_WM16(PCIE_LINK_REQ_RST_NOT_INT, 1);
> +	rockchip_pcie_writel_apb(rockchip, val, PCIE_CLIENT_INTR_MASK_MISC);
> +
>  	dw_pcie_stop_link(pci);
>  	clk_bulk_disable_unprepare(rockchip->clk_cnt, rockchip->clks);
>  	rockchip_pcie_phy_deinit(rockchip);
> @@ -938,16 +951,13 @@ static int rockchip_pcie_rc_reset_root_port(struct pci_host_bridge *bridge,
>  		goto deinit_clk;
>  	}
>  
> -	/* unmask hot reset/link-down reset */
> -	val = FIELD_PREP_WM16(PCIE_LINK_REQ_RST_NOT_INT, 0);
> -	rockchip_pcie_writel_apb(rockchip, val, PCIE_CLIENT_INTR_MASK_MISC);
> -
>  	ret = dw_pcie_start_link(pci);
>  	if (ret)
>  		goto deinit_clk;
>  
>  	/* Ignore errors, the link may come up later */
>  	dw_pcie_wait_for_link(pci);
> +	rockchip_pcie_rc_unmask_link_down(rockchip);
>  	dev_dbg(dev, "Root Port reset completed\n");
>  	return ret;
>  
> 
> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
> -- 
> 2.56.1
> 
> 
> _______________________________________________
> Linux-rockchip mailing list
> Linux-rockchip@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-rockchip
