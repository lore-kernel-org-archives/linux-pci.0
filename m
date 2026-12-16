Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797449273;
	b=jjfPlPJFYyg1m+at8l+DSYoVzTKt0uww7dUN2UjwRNi9IetFwn2N3GzJjIr3R1AXeaJa
	 vfvl15+qeE8eeOh55aA5JJvaF8MfsATF+G94rFDO8bEeC+T3VH/wOPYzYgJdiEMv/7XhP
	 AlMVLUMIB63WXZZgMPtrdTfY0uURmfAniXZWXTiEC4PLclirrah5lmgaor6qXbshW81LZ
	 UvSZNHX7YHwkX39z+SWqAcSkc/i71hfhMVMbrZG6O51wFrpO7gCmZZfD6D4BNgdhXZJd4
	 hRmywTrz6iTVC2l1qrXMtL3hDoZAFeqKRjKSZvVF+NUKRrRLPMoDWqScnSUmakhmOVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449273;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rK/mmajcNxuz+dZ8yO3R3/dggIu8sFSFPBlePELwxRc=;
	b=m1xCaGvELflB21aJXQGVoL+XMeP6BSjlogb4k2fzQDnJEP66XMjbzY2wouM9S6iHoZwP
	 Kc0rPqbnhaf9M0+0YHdlZmiTb6eayqmFsWza/OcE0/Ugtz7PZlb2OtSo0+cIQdVJ0gppk
	 anal+BTwCn8Gzt5o1EbBHRgHdRjXaAtEQqO2Sb/g6r+FVr+HqM8m+EOQqKcl8LIZlpG7l
	 8NPMKlugz9396L1T2wuv7rrA17QDP6ptjBmUgip0rfSJ8Dk3NBVUMA0GuMtawBMSHEepG
	 N+DJsnkDF9NV2buAnBT8ZfNbTllyxHyQx4SfLorzUka2PGsf63m3nUkbn2Zzv+EtBBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W/ZttoI0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 931D9606A31D
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 19:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W/ZttoI0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E9AD1F00936;
	Wed, 16 Dec 2026 19:27:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797449273;
	bh=rK/mmajcNxuz+dZ8yO3R3/dggIu8sFSFPBlePELwxRc=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=W/ZttoI0Yp91q9krHPkbDXQi2+EE29ZskIykD77wntuvXgc62P2P0nBySb13fL7Tt
	 yjRMYt6ixEBllohEIDx5mkrQPuBXaeG1RiPms9P4opQier7vnZncn+QLTi9QyBL9VZ
	 CVeo4/vfb1HfDET+wP7+IKs+VXTSbcW9Q7Ipn7A18OEi0YzJxN0GuxET7Nc3mp/r7X
	 J6UTFYKuRsIbYcWqszdP/C4wwO8lQKTk2+AKQwh7pflKne+ZFqXBqNTgpAxbCKmdPl
	 4iacDE0AyH25rjV+JOUpXq5klmK7t1Zo06ThyCO6w8SGq/T6hzX1xF3a9SywcsSCeH
	 pCnxVOj1FZKNg==
Date: Wed, 16 Dec 2026 13:27:52 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Rosen Penev <rosenp@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Frank Li <Frank.Li@nxp.com>,
	Rob Herring <robh@kernel.org>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Niklas Cassel <cassel@kernel.org>,
	Alex Williamson <alex@shazbot.org>, linux-pci@vger.kernel.org,
	Paul Cercueil <paul.cercueil@bootlin.com>,
	Lukas Wunner <lukas@wunner.de>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 1/3] PCI: Save Root Port state before resetting it
 with reset_root_port()
Message-ID: <20261216192752.GA2696141@bhelgaas>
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
In-Reply-To: <20261210234128.373447-2-rosenp@gmail.com>

[cc->to: Mani, +cc Niklas, Alex, Paul, Lukas]

On Thu, Dec 10, 2026 at 03:41:20PM -0800, Rosen Penev wrote:
> pcibios_reset_secondary_bus() restores the Root Port's config space after
> host->reset_root_port(),

This was added by 3fc686d550f6 ("PCI/ERR: Add support for resetting
the Root Ports in a platform-specific way"), but looking at that
commit again, I don't quite understand it.

pcibios_reset_secondary_bus() takes a PCI bridge device "dev" and
resets all the devices *below* "dev", not "dev" itself.

But if we pass a Root Port to pcibios_reset_secondary_bus() we instead
reset the Root Port *itself*, not the devices below it, which doesn't
seem right.

> but doesn't save it first, so it restores
> whatever was saved last. For a Root Port that is the state saved when
> portdrv probed it, before a device below it was enabled, which turns
> memory decoding and bus mastering of the port off again:

I can't quite parse this.  I understand that pci_enable_device() will
turn *on* (not off) bus mastering and memory/IO decoding of every
bridge upstream from it.

I guess maybe you're saying that the reset turns off bus mastering and
decoding, and the saved state was collected before the device was
enabled, so restoring the saved state doesn't re-enable them?

> a function
> reset of the device through its parent bus (e.g. pci_reset_function()
> on a device whose only reset method is "bus") leaves the device
> unreachable.

My machine has a Root Port 00:07.1 that leads to device 08:00.0.  Is
that similar to the topology you're looking at?  So if we reset
08:00.0 via "bus":

  pci_reset_bus_function(08:00.0)
      pci_parent_bus_reset(08:00.0)
        pci_bridge_secondary_bus_reset(dev->bus->self==00:07.1)
          pcibios_reset_secondary_bus(dev=00:07.1)
            if (pci_is_root_bus(00) && host->reset_root_port)
              host->reset_root_port(host, 00:07.1)

The RP is on the root bus, so it looks like we would use
host->reset_root_port() to reset the RP, which seems wrong.
Shouldn't we just set SBR on 00:07.1 like we would on any other
bridge?

> Save the Root Port's state right before resetting it.
> 
> Fixes: 3fc686d550f6 ("PCI/ERR: Add support for resetting the Root Ports in a platform-specific way")
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---
>  drivers/pci/pci.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index e2607cc84ff1..50e8e248058a 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -5100,6 +5100,12 @@ void __weak pcibios_reset_secondary_bus(struct pci_dev *dev)
>  	int ret;
>  
>  	if (pci_is_root_bus(dev->bus) && host->reset_root_port) {
> +		/*
> +		 * The state saved when the port was enumerated or probed may
> +		 * predate changes made since, e.g. memory decoding enabled
> +		 * once a device below the port was enabled.
> +		 */
> +		pci_save_state(dev);

I'm not convinced we should be using .reset_root_port() here, but if
we do, this feels like whack-a-mole where we might have to do this in
many places.  What if we updated the save state at the point where we
change the RP configuration, as 581cf67cb6f6 ("PCI: Update saved Max
Payload Size in pcie_set_mps()") does?

>  		ret = host->reset_root_port(host, dev);
>  		if (ret)
>  			pci_err(dev, "Failed to reset Root Port: %d\n", ret);
> -- 
> 2.56.1
> 
