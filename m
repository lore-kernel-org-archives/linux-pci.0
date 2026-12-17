Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465639;
	b=clXdSX3gl/sGUpFjznLPyV5WPSXHG6Tb154V0L2PZr29l8OeBHnPA1MVSRkAGsrFfoCa
	 +n/zjOnf79hso69ycCOvBW6cS4UCeLc1us5g5ZuwgFMCwSY7brbX/aKcCoBRLUrr7ErmU
	 2O962/6kT2WzAn+256Hozkd0EOSsxUeY93JzSsO4h616TnPlVuqcX0FM/6wtre48LvQkT
	 SYXgbMz4f6uF7JPEL8Fo8NWCzTc0Q9SIxCQtZpPD6JIIE+vhkQaBvS3KyKxNcf7TzGFMm
	 4BtQFP6bnm0Fy3D4d5fr6n3BfZmYWKYqWDIWssDG1S2hlOrcspXedNV1wXp2TL401gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465639;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 User-Agent;
	bh=joNlf8ObQvYdg8krs2LWExtp/grR7XUuIqRL/MlPB5c=;
	b=wtSbBDcrVqRxArEy2KOR9qwcIlY0LH7fprPBp6EgDf9fw8SvJIKqfz0h6ltKDW/+mhwE
	 FpD2RTd1yMi4G4rOFBl5/TRNlppc8apS77cb6Sa42XSoPjRDEdLvt3b7o2lRIhScKW5di
	 yPnGWImaJ9+GNZ6/G1cZdcdVEfP2R0G+ksMje3NDE8IVly8YkPMgIBkVpT1BuPUjLWrLY
	 bLbbKkurdUEx5H0l7+WSRaF1PO2W30RJUAom1Pf5gS5kZ0CGmddPNqW+XVL8bOm+QXMZW
	 Q7zagiy975V3wplf3iLa4nxAm/tB/vI9+O6JZVRM8GljiQGZPojN9FdfklbOFEjuCKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMUnKwzT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C26606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 00:00:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMUnKwzT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E3DC1F01564;
	Thu, 17 Dec 2026 00:00:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465638;
	bh=joNlf8ObQvYdg8krs2LWExtp/grR7XUuIqRL/MlPB5c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZMUnKwzTybbmVi5EOtcGCkxh8jtCOUI+stFhGtV/gdZCGATCgb57oRJE+EMOHiEaw
	 VIlfunL7nDzAgSU5UYXtsPc9EuMblsvj8ztQtdgssL/rLG7Qh9j8paWPWgT9Qd9ItA
	 9+8GqTR2ch1tiS4liBkXT9yymwo+gYATRFyQiKM3rCrulgNhCxokw+qX097dLgdKiU
	 W/1OV+ly3k7ABcko9HQwuiYRsYvL+xo60OYVgzQ3GbF8a8PKPU5APJ+8SMRTXPW/cL
	 6vwkcBc8ak9ffn0dvaKjXXB8h9xk3hXv7bwZIKQxm9jWESb8xntxqiDRoornB13j88
	 F5Ut7hE26O6FA==
Received: by pali.im (Postfix)
	id 19C9B82F; Thu, 17 Dec 2026 01:00:35 +0100 (CET)
Date: Thu, 17 Dec 2026 01:00:35 +0100
From: Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>
To: Rosen Penev <rosenp@gmail.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v4] PCI: mvebu: Assert PERST# during Secondary Bus Reset
Message-ID: <20261217000035.fkonayjs2xwurggq@pali>
References: <20261216234135.270591-1-rosenp@gmail.com>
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
In-Reply-To: <20261216234135.270591-1-rosenp@gmail.com>
User-Agent: NeoMutt/20180716

On Wednesday 16 December 2026 15:41:35 Rosen Penev wrote:
> A Secondary Bus Reset of a Root Port makes the emulated bridge put the
> link in hot reset (PCIE_CTRL_MASTER_HOT_RESET). Some devices don't reset
> fully on a hot reset: the Marvell 88W8864 and 88W8964 Wi-Fi chips only
> return to their boot ROM on PERST# or power-on, so once their firmware
> has run, the driver can't be bound to them again until the board is
> rebooted. A "bus" reset is the only reset method these devices have.
> 
> When the port has a reset GPIO, also assert PERST# for as long as
> PCI_BRIDGE_CTL_BUS_RESET is set. pci_reset_secondary_bus() holds the
> bit for 2 ms, more than the 100 us PERST# minimum (Tperst), and
> pci_bridge_wait_for_secondary_bus() then waits for the device to come
> back, as after any bus reset.
> 
> Config writes run under pci_lock, a raw spinlock, so do this only when
> the reset GPIO can't sleep. Ports with a GPIO that can sleep, or with no
> reset GPIO at all, keep the hot reset alone.
> 
> Tested on a Linksys WRT3200ACM (two 88W8964 radios, PERST# on MPP45 and
> MPP46) by unbinding mwlwifi, resetting the device through sysfs (its only
> reset method is "bus") and binding mwlwifi again: without this patch the
> driver times out waiting for the boot ROM every time, with it the
> firmware loads again every time on either radio.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---
> Changes in v4:
> - Drop the core patches ("PCI: Save Root Port state before resetting it
>   with reset_root_port()" and "PCI: Export pci_reset_secondary_bus()"):
>   instead of implementing reset_root_port(), drive PERST# from the
>   emulated bridge's Secondary Bus Reset bit, since PERST# resets the
>   device below the port rather than the port itself (Bjorn).
> - Only use reset GPIOs that can't sleep, as config writes hold pci_lock.
> - v3: https://lore.kernel.org/linux-pci/20261210234128.373447-1-rosenp@gmail.com
> 
>  drivers/pci/controller/pci-mvebu.c | 13 ++++++++++++-
>  1 file changed, 12 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/pci/controller/pci-mvebu.c b/drivers/pci/controller/pci-mvebu.c
> index 4e9544d61622..b08c1aa42b12 100644
> --- a/drivers/pci/controller/pci-mvebu.c
> +++ b/drivers/pci/controller/pci-mvebu.c
> @@ -775,12 +775,23 @@ mvebu_pci_bridge_emul_base_conf_write(struct pci_bridge_emul *bridge,
>  
>  	case PCI_INTERRUPT_LINE:
>  		if (mask & (PCI_BRIDGE_CTL_BUS_RESET << 16)) {
> +			bool reset = new & (PCI_BRIDGE_CTL_BUS_RESET << 16);
>  			u32 ctrl = mvebu_readl(port, PCIE_CTRL_OFF);
> -			if (new & (PCI_BRIDGE_CTL_BUS_RESET << 16))
> +
> +			if (reset)
>  				ctrl |= PCIE_CTRL_MASTER_HOT_RESET;
>  			else
>  				ctrl &= ~PCIE_CTRL_MASTER_HOT_RESET;
>  			mvebu_writel(port, ctrl, PCIE_CTRL_OFF);
> +
> +			/*
> +			 * Some devices only fully reset on PERST#, so hold it
> +			 * for as long as the Secondary Bus Reset is set. Config
> +			 * writes run under pci_lock, so only a reset GPIO that
> +			 * can't sleep is usable here.
> +			 */
> +			if (port->reset_gpio && !gpiod_cansleep(port->reset_gpio))
> +				gpiod_set_value(port->reset_gpio, reset);
>  		}
>  		break;
>  
> -- 
> 2.56.1
> 

NAK.

This is mixing two completely different type resets.

PCI_BRIDGE_CTL_BUS_RESET is triggering the Hot Reset, which is Non-Fundamental Reset.
PERST# pin is triggering the Warm Reset, which is Fundamental Reset.

The emulated bridge is implementing the PCIe Root Port and so its config
space should conform to the PCI Bridge. It should not trigger the Warm reset.

If you have a problem with particular endpoint device, which requires
the PERST# reset, then it is either an issue with the endpoint device or
with endpoint driver. Afaik mwlwifi driver is not part of the linux
kernel and when I saw it in the past it was in bad shape, so I would not
be surprise if it does not work correctly with different types of
resets. If there is an (HW) issue with device and the Non-fundamental
reset is not enough, then the device driver should trigger the
fundamental reset. And not misusing the controller driver for triggering
the fundamental reset when non-fundamental was requested.

When only only controller driver changes what the non-fundamental reset
will do, then it means that this issue would be present with also all
other controller drivers.

This emulated bridge should do the same thing as any other real HW
bridge which conforms to the PCIe Root spec.
