Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069572;
	b=I3EAvArSLNR+uh7NqR3cqNZwPktOmoyKQAMa99zmazLlt51qncAMw58e5kxxJVPQwxX4
	 XoodsjLGvYyvO1WgIs5dLoDiyKmU+t7TZOOGQXZehrCQAeEdxe1/5fyTRz9VymjqJSITQ
	 /TD6uusbgON4ywPD962v1aqwejykQ99fVJprov/4bcBrgkgpzlDOSCBl3t8uIDAX5DX/6
	 bM/eIJWTGdyaBRnOsR4li7TD7r97wmWAZuMMTOWfhO4IjkZRLcSI9iZZyciRdIg55SvSU
	 nmop4Br7r0/YyciYw8NgYHT4TVqO5d/6iNU6260OXLwysofFyHzhA+A0CUJCCuH8dPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069572;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Hky6VYPXdPeFQZqdeUMMRZWwYrGfKcXIlaHgxZDjpIY=;
	b=WO1GGS+jyjiHcq3uhRuumL+UdxVTMskcFCfPjwQKBmT7UweYkknrI6f0R62CJbm8LTMF
	 cUXi/DFZVOCm8frUwzxgFNhw4IcQoZlQlFHvENlnKmA1bhKVOM4FPiKP6HZcptYDRqQGn
	 M1ZTNGo8eHTeox8Bonrtxv6HTJSPLFPrJWwb8/A5AxO5is5po5wTx6xwWT4prADB8Vyif
	 qf37/TwIcfXtDfLGU/jtdwXMNM9Py3SfiPuQu0KUjgQsSyIvJXtRUCIyRFGWQk8HAxATs
	 yhxogldrwMGqppGN+M0oZBFcNcgdzI4fLpzKCz2cIx2Q3olU/t/3PO5bzPUGcPtbzEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0vLx9xm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92607606A31A;
	Mon, 30 Nov 2026 20:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0vLx9xm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1C171F00896;
	Mon, 30 Nov 2026 20:12:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796069572;
	bh=Hky6VYPXdPeFQZqdeUMMRZWwYrGfKcXIlaHgxZDjpIY=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=e0vLx9xmVhXZNrFwq+lF0zqOBAKz+V2wrkMIUEJ/xE4lCy8ik9WC6VzItPfW/deka
	 RN1yJ+98Q+0hpjnejS2+vhHyRW+Z9qmZzNusWWvO2nVH2gSSHthqWqGOoE4YgO0iIn
	 2BM1x9dFa8cnkmbljHozIxacEvrSxv4VfFuvIpXNJZz5FTK+19yTatEeN5Tso+J1KJ
	 Q7QV6heR2DoWNwkNF/MTwNZn/lMoQnmZnkIlKylYqiqyRubLOWUUXHJNz4gK4alicU
	 948RI12OF1Q6xXQD10IQN2EJIvL5BqEuW5oG6mnCJvuGNqNjrilNINe/AwkRFoRK1n
	 LU7+a/pgldxVg==
Date: Mon, 30 Nov 2026 14:12:50 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Vinod Koul <vkoul@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, Lee Jones <lee@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	devicetree@vger.kernel.org, linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/9] PCI: sunxi: Add Allwinner A733 DesignWare PCIe
 host controller driver
Message-ID: <20261130201250.GA339623@bhelgaas>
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
In-Reply-To: <20261130052450.177136-5-alastair@d-silva.org>

On Mon, Nov 30, 2026 at 04:24:45PM +1100, Alastair D'Silva wrote:
> Add a DesignWare PCIe Root Complex glue driver for Allwinner A733
> (sun60i) SoCs using dw_pcie_host_init().

> +++ b/drivers/pci/controller/dwc/Kconfig
> @@ -487,6 +487,21 @@ config PCIE_STM32_EP
>  	  This driver can also be built as a module. If so, the module
>  	  will be called pcie-stm32-ep.
>  
> +config PCIE_SUNXI
> +	tristate "Allwinner A733 (sun60i) PCIe host controller"

Reorder this so the Kconfig menu stays sorted by vendor.

> +#define SII_INT_MASK0			0x0e00
> +#define INTX_RX_ASSERT_SHIFT		5

Remove *_SHIFT definitions and use FIELD_GET() etc.  See other drivers
for examples.

> +#define INTX_RX_ASSERT_MASK		GENMASK(8, 5)
> +#define INTX_RX_ASSERT(x)		BIT((x) + INTX_RX_ASSERT_SHIFT)

> +static int sunxi_pcie_start_link(struct dw_pcie *pci)
> +{
> +	struct sunxi_pcie *sunxi = to_sunxi_pcie(pci);
> +	u32 val;
> +
> +	if (sunxi->rst_gpio) {
> +		/* Ensure T_PERST-CLK (>= 100 us) after REFCLK is stable */
> +		usleep_range(100, 200);

Use #define from drivers/pci/pci.h for the sleep.  Add one if needed.

> +static int sunxi_pcie_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct sunxi_pcie *sunxi;
> +	int ret;
> +
> +	sunxi = devm_kzalloc(dev, sizeof(*sunxi), GFP_KERNEL);
> +	if (!sunxi)
> +		return -ENOMEM;
> +
> +	sunxi->pci.dev = dev;
> +	sunxi->pci.ops = &sunxi_dw_pcie_ops;
> +	sunxi->pci.pp.ops = &sunxi_pcie_host_ops;
> +	raw_spin_lock_init(&sunxi->intx_lock);
> +	platform_set_drvdata(pdev, sunxi);
> +
> +	ret = sunxi_pcie_get_resources(pdev, sunxi);
> +	if (ret)
> +		return ret;
> +
> +	ret = devm_pm_runtime_enable(dev);
> +	if (ret)
> +		return ret;
> +
> +	ret = pm_runtime_resume_and_get(dev);
> +	if (ret < 0)
> +		return ret;
> +
> +	if (sunxi->vpcie3v3) {
> +		ret = regulator_enable(sunxi->vpcie3v3);
> +		if (ret)
> +			goto err_pm;
> +	}
> +
> +	/* Ensure T_PVPERL (100 ms) from power/PERST# assertion before release */
> +	if (sunxi->vpcie3v3 || sunxi->rst_gpio)
> +		msleep(PCIE_T_PVPERL_MS);
> +
> +	ret = clk_set_rate(sunxi->clks[CLK_ID_SLV].clk, PCIE_SLV_CLK_RATE);
> +	if (ret)
> +		goto err_reg;
> +
> +	ret = clk_bulk_prepare_enable(NUM_SUNXI_PCIE_CLKS, sunxi->clks);
> +	if (ret)
> +		goto err_reg;
> +
> +	ret = reset_control_bulk_assert(NUM_SUNXI_PCIE_RSTS, sunxi->rsts);
> +	if (ret)
> +		goto err_clks;
> +
> +	usleep_range(10, 20);

Reference for this?
