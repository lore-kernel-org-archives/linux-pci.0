Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931412;
	b=UdokQaZzEyyUWeoNzDuYSicZQtYH0Bd79CeLTLuoCjju5tuHEa1CGhsgqd9gyCCfk/wM
	 dU2xU+8li1Nb2QXwrlh7Ipkxt2WvvpKWAqeA0sD89lyJ+5YBzCl/G2RFYDcraYlwUqW7l
	 hE0gxRT17OrWIsP7qCsud2dB292V+1e2agXqkkQlgT0ZOZNphcKhSxVRhnahsZ+b3i00O
	 NHEkSaS+rjHEG0rM/q4ITQ2ENVBwkfyVbkp5FqnJkYJ9xQbyDu3a4jTbRBKjGe1jD807Y
	 IPE867oNdGXcT/bGeoafIovzmm3TrWVKQOgWCjGkfeNtwMntxGotkHFxmYL6dV+0Jaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=2st7xJvgiGLxP8lao1E6WqNmp47hc+AgOA+eeR6YKK0=;
	b=a9WFtADFRW9BFrRuJ/kS3+LoY4Fe117Lrqg/zE1slWeU0xYl8K7kuqxnrLqX8GwAELYz
	 +7Tzbr4BjBXUvYkuDaucoxc2sjlPDpvGGvQMJNn2578xdzT+KaYWB/5Xzv/73gxSBru/S
	 2WD9dS9NrTJM/2LLAK+tz3xUjKJiAzdgMVaIhxh6fpqPFv/SMcGFVUT3tvz6kahmaUgaK
	 uwiRYyzagQubSpEoUcBFLPt0sZLNm4KSbdNvKMdB8bwdWnb/iYV5Z9ejiaqsMF2Y91tsf
	 MQ70fNm+kIcYXB6rVbQygxybGgBLBdOS1xNIxZzO04cu2htevYhMMZmmWy5uHob4pCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ArCt4VRX;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A1F606A325
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 19:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9A1F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ArCt4VRX
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so1600735e9.0
        for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 11:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931410; x=1797536210; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2st7xJvgiGLxP8lao1E6WqNmp47hc+AgOA+eeR6YKK0=;
        b=ArCt4VRXIKAgP6XlZLCpxjbunhb/dWXSwvD/YbQW1kocU70UEEJtRpdB74XQQRmVdj
         3cJu+paT3Lz3gtD89dqsCoXjzQ6H5htN6A9fQwrzc17WAn0/L1EZBkgtHwe4LnAx4cf6
         nQn4luwsqzEIr8PY33r7GsvdezLtvmW6XukQJDBoJF4Mf1DWLhn9x4lVnBviV3pWB/pz
         sJqo96t6K1ul4uURZI85TRW5ydMO0g28Rr9bCkMDEsJqBEFbI5Fh3w/EVi0HG6hebEVf
         dQ42al+rLhkD6GIGLAHmkyRDcBp7Mn9aOEyF5n35gTN0XLEhzaCPvuLkAgJeny6Gzuf4
         EAeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931410; x=1797536210;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2st7xJvgiGLxP8lao1E6WqNmp47hc+AgOA+eeR6YKK0=;
        b=JoeU0TpCWGxnjd2JD1ak6IkbQ5WVGhA1Aa21N+5TxTnK7jGa9fFMcPmvmCN17EKnfU
         4dloFnRyEGxTSjaTGud/07zN6UekUC/uzary7hm33kguhy1ZiHBtC5YXWprOZIKYKRmm
         Jy4xXij3pwyJLXIH4fQOPxqIqYNAYn3D/8rQNiyO07HsVH+TgcWSJjbbG7IX+t9QK8Ku
         X7eGpP+YDWeA60Q0kk/14HXb4jundvuqtqoCzdlME7yGrwU9zNTXb7VBf1GYLMK27EKJ
         XIvAnzP0qxO2JB8T5whHs7paXvKulr2hymfmpLVG7MeagNCbQ2b0NSTxFWaD7iar26GW
         cObA==
X-Forwarded-Encrypted: i=1; AL+hErFJMUbFpjPxzlwtuI2ksjjJ09tJCw62fFds24uEgXcmCYEMN47Y6pxrOgN4YgkXRGMfG/BezcrW0NE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jVhm/G5nJicv2loDf46fWwzv92lEsyWtzyEwN68W3OPPsliBS
	e8dIrGw2tVBwlRJ760YCS5diFo7HDSw7cT8dzxm1YmjjuYYg45mV2U34
X-Gm-Gg: AZFdTZc5rPwS6/3J0UIjrGFm/pFTsdyWGZ8EX/plgboUWAL/oKTh6FFYo5ccNLAyNjD
	8IxhwhG3It7uVX7KI6OXCXm9HOjcM3WPz37qMJkvomp7rI9G5OF1cjjYRTYitqiWTKKgd5ywdhb
	awOHkn0oOYDMD0iTlVgIwzGwKBFyKJesXJVkdwNNbdi40Hn1NbbBNAMpq9T1Eevar1i6/YZ3sLP
	p7AqaeltW+X7SzSI0QbZYe9msOOXrNcIR113ACqE8MaFJqXZNNIuiJOpunZHv3O5UCba2dksiC+
	Krwo9PZVAxVNp/qaQvewMBo+L06jnxbw6qIoNyKwYgeOYCbIZ5e+O2axxccU6hWvr9s9vNulvPX
	G7N44PG9JyXOCc5wbB00OJ1Qpv2h9cWKvzBM242eW4jQNIMH/RfpHzfr5/t6IGHuN//BTcFFtpy
	XwpUV394dTUAy6nU0veVEGhvZvDm8HMz4KHPnx9uB9NEQlGjPAAuz6pNSfKPZNXN/BcRM6ooEtb
	GK3cW+Cvg40qrSIJHzThiLAEdfU09aNOJxmM8bt2uyKQg3nDOHsvJDd1/nJa60LlN70+lNVIxjq
	gQpVNhzgK+ngy4hGgcPImehoeMdg/Xyr3PC7z8x3+3oaxuxoOEBM21C/s+1j2qQbeMJW5TLiiju
	3fbJ6ExkVZHX3y9xi2LIrRr+Xe1kEMimpDkhoOXLJaGNycQRsVGbZ4QSPZVn6RMOn6zUryo3QdW
	u9IPwnUfz4Zq7UcC6R768FjkNJQGfy7fGK+bXN2AFIlXjUKNCuEJMYttJL3h5ruz+eYFqA3EiXk
	ipgNqtIoEeSyNYT6K6NjECHOnCPAzKJNmXvnVQ28JAh7BLhQvHLR7V19zv5uoxRdw==
X-Received: by 2002:a05:600c:8715:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bc27a152f5mr7136875e9.16.1796931409916;
        Thu, 10 Dec 2026 11:36:49 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27f2b355sm5177855e9.9.2026.12.10.11.36.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:36:49 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Krzysztof =?UTF-8?B?V2lsY3p5xYRza2k=?= <kwilczynski@kernel.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
 Vinod Koul <vkoul@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Lee Jones <lee@kernel.org>,
 Alastair D'Silva <alastair@d-silva.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Enzo Adriano <enzo.adriano.code@gmail.com>, devicetree@vger.kernel.org,
 linux-pci@vger.kernel.org, linux-phy@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org,
 Alastair D'Silva <alastair@d-silva.org>
Subject:
 Re: [PATCH v2 4/9] PCI: sunxi: Add Allwinner A733 DesignWare PCIe host
 controller driver
Date: Thu, 10 Dec 2026 20:36:48 +0100
Message-ID: <nXbeYcJ3QgSiJr27JuaJKg@gmail.com>
In-Reply-To: <20261130052450.177136-5-alastair@d-silva.org>
References:
 <20261130052450.177136-1-alastair@d-silva.org>
 <20261130052450.177136-5-alastair@d-silva.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

Hi Alastair,

On Mon, Nov 30, 2026 at 04:24:45PM +1100, Alastair D'Silva wrote:
> Add a DesignWare PCIe Root Complex glue driver for Allwinner A733
> (sun60i) SoCs using dw_pcie_host_init().

a few comments on top of what Bjorn and Rob already said. With the
SerDes node from my reply to 2/9, the syscon goes away from this driver
too.

> +config PCIE_SUNXI
> +	tristate "Allwinner A733 (sun60i) PCIe host controller"

The driver provides an INTx irqchip, which can't be safely removed.
Other DWC drivers with one (pcie-dw-rockchip, pcie-uniphier) are bool
and use builtin_platform_driver() without .remove.

> +#define SERDES_PCIE_ITS_TAGT_DEFAULT	0x00000345

This is the reset value, and MSIs work without writing it, so it can
go.

> +#define PCIE_APP_CLK_CTRL		0x0800

The BSP never writes this register. Where do these bits come from?

> +#define PCIE_DEVICE_TYPE_RC		BIT(6)

I'd write the whole register in the init callback, with the device
type set to Root Port and LTSSM disabled, so the link can't start
training before the host is set up.

> +enum sunxi_pcie_clk_id {
> +	CLK_ID_AUX,
> +	CLK_ID_SLV,
> +	CLK_ID_MSTR,

These are the ITS clock and reset. They are needed: without the clock,
every read an endpoint does times out. The DWC binding doesn't allow
"its" as a name, so I used "pcie_inbound_axi" for the clock (like
i.MX6SX) and "mstr" for the reset.

> +static void sunxi_pcie_app_irq_handler(struct irq_desc *desc)

The INTx bits in SII_INT_STAS0 latch the Assert_INTx and Deassert_INTx
messages, they don't show whether the INTx is still asserted. If it
stays asserted, no new message comes and the interrupt is lost. The
driver has to track the level from both messages and retrigger the
interrupt on unmask while the INTx is still asserted.

The Root Port's own events (AER, PME, link bandwidth) come on the same
interrupt. The Root Port has no MSI capability with the DWC MSI
controller, so the port services use INTA, and these events need to be
handled as INTA too.

> +	irq_set_chained_handler_and_data(irq, sunxi_pcie_app_irq_handler,
> +					 sunxi);

Please install the handler in .init and remove it in .deinit.

The BSP DT also lists the eDMA interrupts (SPI 136-143). Without them
dw_pcie_host_init() prints "Invalid eDMA IRQs found", so please add them
to the binding as "dma0" to "dma7".

> +	/* Enable AXI completion timeout response and clear coherency regs */

The BSP doesn't do this. If it's needed, please explain why in the
commit message.

The Root Port also has a VPD capability with nothing behind it, so
"lspci -vv" makes the kernel print "VPD access failed". Calling
dw_pcie_remove_capability(pci, PCI_CAP_ID_VPD) in .init fixes that.

> +static bool sunxi_pcie_link_up(struct dw_pcie *pci)

The manual marks these bits as write 1 to clear, so they probably stay
set after the link goes down. The default dw_pcie_link_up() is fine,
please drop this.

> +static int sunxi_pcie_start_link(struct dw_pcie *pci)
[...]
> +		gpiod_set_value_cansleep(sunxi->rst_gpio, 0);
> +		msleep(PCIE_RESET_CONFIG_WAIT_MS);

PERST# doesn't belong in .start_link(), and dw_pcie_wait_for_link()
already waits PCIE_RESET_CONFIG_WAIT_MS.

As Rob said, PERST#, the PHY and the slot supply belong in the Root
Port node. I'd move the whole power up sequence (supply, clocks,
resets, PHY, PERST#) into .init and the power down into .deinit. Then
the core handles the error paths, and suspend/resume only needs
dw_pcie_suspend_noirq() and dw_pcie_resume_noirq(). Note that the PHY
needs the power-up reset deasserted and the aux clock on before
phy_power_on().

> +	dma-ranges = <0x03000000 0x0 0x40000000 0x0 0x40000000 0x3 0xc0000000>;

(from 5/9) The BSP has no dma-ranges here. Where does this come from?
My version runs fine without it.

Best regards,
Jernej



