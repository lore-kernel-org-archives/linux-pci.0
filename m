Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437503;
	b=GR5AECina1wxBNDwhyQ6qsnXf/ltpOYrzdLlgF+rilKSpYEMxGqIruWD1dsD6pAJSEkf
	 rkSw9hRRFa6hzOWQQ/d7IF63rDdG1Z3FUKspIlA7UOjh7r3QHE+Jvfg0DEC1FdLnv+OHA
	 QcjOpIZ4g4TBqLk9YXv1U6VeVCQGfm5ea9ImX+VMF/3G5vK0hv+8TjxSLCBH3lJoi/iLI
	 FPAagm66pQwK9qeoOTw7qX/flAdwoMwW+R9vQAEHVkEtZz9A8XyQGGhv26rjbdcl/4Khn
	 hKphJe58p5aM0frf0QoCsAvXIlQHF4ovnGp8dV5CmugzWRdAqsj6NUAyvviA0GSfaAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437503;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=OClCCVWqmHIIbq1TVyLQ7g72NcdpqWCo7N+kQN1eu5k=;
	b=Dykw8SDpc4s3iOecmhBnolj0Q4e/uYQdjPwQRKpP4uwKr3Q/xi3bIe5nwtPQz/Y/UZoj
	 6LeMLiZUKNtxCQT7XutV3O6dNNw701qK4po4W7pK5nwVZj7u7vTAAA1wKJ1R0iAhRst/M
	 /T3vDHiRC9f1IhGD47rENregN59ZZPXv7vf99sROCqd854jSWCuHdy1Lskg2FvB8uT/fT
	 2d+Pk5DAxY43Je32RJh8zHh8vm7MLMiI3R55kWqL+pbOl8pOqSl8HHK9STkFknKYix3oj
	 im61rT0GgxtqGgRv119ga3FEe8PEGI+shP8299g/GaUYf5R0Li4SRTqnInQhvYqRCYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CW7j0ixM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB2C606A31F
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 05:58:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CW7j0ixM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BBD71F000DA;
	Mon, 28 Dec 2026 05:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798437503;
	bh=OClCCVWqmHIIbq1TVyLQ7g72NcdpqWCo7N+kQN1eu5k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CW7j0ixMZEDitk0YSG0peAY5mB/DoN2AR4BVc7VOLjkqV4sueP8FRW0M/U9DXFLb9
	 QtRWoZC28JErYAvYYY6CIWg+r1jAkx+Nvt1DPJud+xnKgnx2ciLKMIHPyzzxmDaOl1
	 pINF7ykuw5UWK8BOImd0H14r8/F5UKIvGIeBMdS/IgFqm+3/AhJxe8stmRfBK88ik0
	 yPXl6OkkjkQtOI3G8P5mX5Gv9N8axLNlFzAZWA4kxlzz6QOeAlWvjXRwhuyne+Pbv0
	 +I2CrA8hMctw5kJYArrWUTiw3qngqGqeVkLp8fCv3WaX+Wj8PmrI7Hf76lQn5VHtuH
	 NK1A9wd9a0U6g==
Date: Mon, 28 Dec 2026 11:28:14 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Lokanadha M R <lokanadha.r@oss.qualcomm.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Brian Norris <briannorris@chromium.org>, linux-pci@vger.kernel.org, venkata.kakani@oss.qualcomm.com, 
	ganapatrao.kulkarni@oss.qualcomm.com, trilok.soni@oss.qualcomm.com, jonathan.cameron@oss.qualcomm.com, 
	ashok.raj@oss.qualcomm.com, rathodpriyank@google.com
Subject: Re: [PATCH v3] PCI/portdrv: Don't clear bus mastering enabled before
 probe
Message-ID: <azH4muwGg_P0_v1E@debian>
References: <20261228-portdrv-keep-bus-master-v3-1-92af953ba2cd@oss.qualcomm.com>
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
In-Reply-To: <20261228-portdrv-keep-bus-master-v3-1-92af953ba2cd@oss.qualcomm.com>

On Mon, Dec 28, 2026 at 10:26:49AM +0530, Lokanadha M R wrote:
> Since commit 834171efeeff ("PCI/portdrv: Allow probing even without
> child services"), pcie_port_device_register() calls pci_clear_master()
> when a port ends up with no services.  Before that commit, the same path

'unconditionaly, when a port ends up with no services, even when there are
devices present downstream...'

> called pci_disable_device() and failed the probe.  pci_disable_device()
> clears Bus Master only when the enable count drops to zero.
> 
> On a Root Port or Switch Downstream Port, Bus Master Enable controls
> forwarding of Memory Requests from the secondary side upstream.  When it
> is clear, the port handles them as Unsupported Requests.  Clearing it
> breaks DMA for every device below the port, not only MSI from the port
> itself.
> 
> Bus mastering may already be enabled when portdrv probes the port.
> pci_enable_device() on a downstream device calls pci_enable_bridge() for
> the bridges above it, which enables each bridge and sets Bus Master.
> Usually portdrv binds first, and the later pci_enable_bridge() sets Bus
> Master again.  But if the port's probe is deferred, e.g. because the
> port is behind an IOMMU whose driver has not registered yet, the probe
> is retried after drivers for devices below the port have bound.
> portdrv then clears Bus Master under a running device, and nothing sets
> it again.
> 
> Seen on an arm64 ACPI system with Root Ports behind an SMMUv3 and no
> port service interrupts.  The AHCI controller below a port can no longer
> fetch its commands, and IDENTIFY times out:
> 
>   ata2.00: qc timeout after 5000 msecs (cmd 0xec)
>   ata2.00: failed to IDENTIFY (I/O error, err_mask=0x4)
> 
> Check whether Bus Master is already enabled before calling
> pci_set_master(), and clear it in the no-services path only if it was
> not, so the port undoes only what it set itself.

'not set,...'

> 
> Fixes: 834171efeeff ("PCI/portdrv: Allow probing even without child services")
> Suggested-by: Manivannan Sadhasivam <mani@kernel.org>
> Signed-off-by: Lokanadha M R <lokanadha.r@oss.qualcomm.com>
> ---
> Changes in v3:
> - Go back to the v1 approach of clearing Bus Master only if this
>   function enabled it, but read PCI_COMMAND instead of relying on
>   dev->is_busmaster.
> - Link to v2: https://lore.kernel.org/all/20261221-portdrv-keep-bus-master-v2-1-455105fdf40b@oss.qualcomm.com/
> 
> Changes in v2:
> - Don't snapshot dev->is_busmaster; instead call pci_set_master() only
>   after pcie_init_service_irqs() succeeds and drop pci_clear_master()
>   from this path.
> - Link to v1: https://lore.kernel.org/all/20261217-portdrv-keep-bus-master-v1-1-e0976e2cd391@oss.qualcomm.com/
> ---
>  drivers/pci/pcie/portdrv.c | 13 ++++++++++---
>  1 file changed, 10 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/pci/pcie/portdrv.c b/drivers/pci/pcie/portdrv.c
> index f1beb440a3dc..7f656e041202 100644
> --- a/drivers/pci/pcie/portdrv.c
> +++ b/drivers/pci/pcie/portdrv.c
> @@ -327,6 +327,8 @@ static int pcie_port_device_register(struct pci_dev *dev)
>  {
>  	int irqs[PCIE_PORT_DEVICE_MAXSERVICES];
>  	int status, capabilities, i;
> +	u16 cmd;
> +	bool bme_set;
>  
>  	/* Enable PCI Express port device */
>  	status = pci_enable_device(dev);
> @@ -338,7 +340,10 @@ static int pcie_port_device_register(struct pci_dev *dev)
>  	if (!capabilities)
>  		return 0;
>  
> +	pci_read_config_word(dev, PCI_COMMAND, &cmd);
> +	bme_set = cmd & PCI_COMMAND_MASTER;
>  	pci_set_master(dev);
> +
>  	/*
>  	 * Initialize service irqs. Don't use service devices that
>  	 * require interrupts if there is no way to generate them.
> @@ -364,12 +369,14 @@ static int pcie_port_device_register(struct pci_dev *dev)
>  
>  out:
>  	/*
> -	 * With no child services, we shouldn't need bus mastering or any IRQ
> -	 * vectors we allocated.
> +	 * With no child services, we shouldn't need any IRQ vectors we
> +	 * allocated. Clear bus mastering only if it wasn't already enabled
> +	 * before probe.

'With no child services, we shouldn't need bus mastering or any IRQ vectors we
allocated. But if Bus Master Enable bit was set before this function call, make
sure it is preserved.'

With these changes

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
