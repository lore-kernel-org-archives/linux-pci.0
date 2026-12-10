Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941635;
	b=q7j87nK6WNQo6ZZ/CyZQ31VVgT2jAe5N+YSagNH0M9RngmDUzlwtPvlQzfgfXsox4xn9
	 F5vHR1WY+HtF83WRmAj7woP5J20VTuSfeLRgfvHzjpTU1MJXRy0kVv8ismZD0cMfWi19p
	 5Lzkw+pXj0ti5rGqhvVDQfgzvn7MfqQZH3UsAJsgcN79Ao+ZXbf15lHZBoz92MG1D2nyL
	 B7tQwwRFHfFeyrClJXs6phnXLIjgqBZvXbwxwn3lc9Ij3fhJGhG02sAuJ8TQlaEVZVRHe
	 pIsmesdbL6AGr9O5/pI23lTpCm2PaCiS0X5rYoiXoTP3EfioF6djKbQ8SDtfHGDHJeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941635;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=regHde+6vDD/roWUkkegkcAimjOEL+uG6B3SuOLWAyA=;
	b=PBFt442p0CMnchGZ+CrVBKGCzrkpIYt/bV9KI+0qHLvv03deLK7IP0sJi3hc8QmHQc4O
	 iuAl+aencdkK+lmIotqImF0Ijrz0mpE3fJEXWst0Iptaxbq0SAKjQNIeswiD5Bx2Wpcll
	 7Fn0BjXD9E/zNhliM2TBDTYmVHPMnn9TosQ7aS7sen1cXf8b+uaR7xFAccV+HXW9YYv5e
	 uLcl8mCfBtmDjum75cC5qBF00rLfwc65TStbcsbes80AOQY+CcWAvEmuhetlimOPEEyG2
	 ojf8ttQlV3FA5EVtaQAjqt5/eM1zEMufnfTwgsOqYMigLCH0GR/4zkFyf4xxjoHtP5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWrTIphh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25FD5606A31A
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 22:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWrTIphh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79DF71F00A04;
	Thu, 10 Dec 2026 22:27:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941634;
	bh=regHde+6vDD/roWUkkegkcAimjOEL+uG6B3SuOLWAyA=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=PWrTIphhMO6bjg2aohsL25E6mhQ+QHu8GFTJaSF5X1tuz8wfSI8mdtj3vd0rleWR3
	 FRPiODCbOq7zJThcyCI+MXq5NR85ZYIHkcxqut132JtELznvMkVzHUm+SmiM/MIGKI
	 +NEECaOupitNKrVJp+FGTp+cRnHQfhw5dzxVnJk1XYajKe9cNu8OhCWSSambK7boVg
	 qRP2LnSrslDfhaFJjbL76GN1fg83QtpKrR9OSCBhdRqk7TMoKXgVHYaqyIa6djH08t
	 qt8WC5MhPjevnCD8T5+3O6TNO6HuJhgvJImJPJawqLtvd3dbnhTvUPRXJDpEwcYpQS
	 eEPh7rSHyFjew==
Date: Thu, 10 Dec 2026 16:27:13 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Niklas Cassel <cassel@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Hans Zhang <18255117159@163.com>, Lukas Wunner <lukas@wunner.de>,
	Shawn Lin <shawn.lin@rock-chips.com>, linux-pci@vger.kernel.org
Subject: Re: [PATCH v2] PCI: Limit MRRS of devices that can't match their
 upstream MPS
Message-ID: <20261210222713.GA2007509@bhelgaas>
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
In-Reply-To: <20261209221400.3997277-2-cassel@kernel.org>

On Wed, Dec 09, 2026 at 11:14:00PM +0100, Niklas Cassel wrote:
> When pci_configure_mps() can't program a device to the Max_Payload_Size
> (MPS) of its upstream bridge, the device is left with a smaller MPS than
> the ports above it, and pci_configure_mps() only warns. This happens
> when the Max_Payload_Size Supported (MPSS) of the device is smaller than
> the MPS of the bridge, and the hierarchy can't be lowered because
> endpoints below the same Root Port are already in use. If the device is
> a Switch Upstream Port, the ports and devices below it are then set to
> its smaller MPS as well.
> 
> Such a device never sends a TLP larger than the ports above it accept,
> but it may receive one: the Completer of a Memory Read it issues may
> return Completions up to the Completer's own MPS, which the device
> treats as Malformed. If the device is a Switch Upstream Port, it
> receives such Completions for the Memory Reads of every device below
> it, since Switches don't split TLPs. CPU writes to a device are
> typically no larger than a cache line, so read Completions are the main
> source of such TLPs.
> 
> For every device whose MPS is smaller than that of a bridge above it,
> limit its Max_Read_Request_Size (MRRS) to its MPS, as
> PCIE_BUS_PERFORMANCE already does for all devices, so no Completion for
> its reads can exceed its MPS. Do this in pci_configure_mrrs(), after
> pci_configure_mps() and not only when setting the MPS fails, since the
> devices below such a Switch match their upstream bridge. Make
> pcie_set_readrq() keep the limit with the default strategy, so that a
> driver can't raise MRRS above the MPS again.
> 
> MRRS only limits a device's own reads. Memory Writes that another
> device sends to it directly (peer-to-peer DMA) can still be larger than
> its MPS; only pci=pcie_bus_peer2peer, which sets every device to 128
> bytes, avoids those.
> 
> Signed-off-by: Niklas Cassel <cassel@kernel.org>
> ---
> This applies on top of pci/mps, which has the series "PCI: Fix and
> improve default MPS configuration" [1]. It mitigates the case that the
> series still leaves mismatched (problem 7 in its cover letter): a device
> that supports less than the MPS of its hierarchy and shows up next to
> endpoints that are already in use.
> 
> Tested in QEMU, with a test-only QEMU change that makes the MPSS of each
> device configurable, and the MPS and MRRS writable with the 512-byte
> default MRRS from the spec.
> 
> Changes in v2:
> - Compare the MPS of a device with that of every bridge above it, not
>   just its upstream bridge, and limit the MRRS in a new
>   pci_configure_mrrs() rather than only when pcie_set_mps() fails, so
>   that the devices below a Switch that can't match the MPS above it are
>   limited as well (reported by sashiko-bot:
>   https://lore.kernel.org/r/sashiko-outbox-259760@kernel.org/).
> 
> [1] https://lore.kernel.org/linux-pci/20261020122854.1500883-5-cassel@kernel.org/
> 
>  drivers/pci/pci.c   | 33 +++++++++++++++++++++++++++++++--
>  drivers/pci/pci.h   |  1 +
>  drivers/pci/probe.c | 22 ++++++++++++++++++++++
>  3 files changed, 54 insertions(+), 2 deletions(-)

I moved all this MPS/MRRS stuff to pci/enumeration and applied this
there for v7.5, thank you!

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index 7c6f2aba8144..6fbc43fd3bec 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -5926,6 +5926,30 @@ int pcie_get_readrq(struct pci_dev *dev)
>  }
>  EXPORT_SYMBOL(pcie_get_readrq);
>  
> +/*
> + * Return true if the MPS of @dev is smaller than that of any bridge above it.
> + * That bridge may then forward TLPs that are too large for @dev, or for a
> + * Switch between them. This happens when pci_configure_mps() can't lower a
> + * hierarchy that is in use.
> + */
> +bool pcie_mps_smaller_than_upstream(struct pci_dev *dev)
> +{
> +	struct pci_dev *bridge;
> +	int mps;
> +
> +	/* MPS and MRRS are of type 'RsvdP' for VFs */
> +	if (!pci_is_pcie(dev) || dev->is_virtfn)
> +		return false;
> +
> +	mps = pcie_get_mps(dev);
> +	for (bridge = pci_upstream_bridge(dev); bridge && pci_is_pcie(bridge);
> +	     bridge = pci_upstream_bridge(bridge))
> +		if (pcie_get_mps(bridge) > mps)
> +			return true;
> +
> +	return false;
> +}
> +
>  /**
>   * pcie_set_readrq - set PCI Express maximum memory read request
>   * @dev: PCI device to query
> @@ -5947,9 +5971,14 @@ int pcie_set_readrq(struct pci_dev *dev, int rq)
>  	/*
>  	 * If using the "performance" PCIe config, we clamp the read rq
>  	 * size to the max packet size to keep the host bridge from
> -	 * generating requests larger than we can cope with.
> +	 * generating requests larger than we can cope with. Do the same
> +	 * with the default config for a device whose MPS is smaller than
> +	 * that of a bridge above it, so it never receives a Completion
> +	 * larger than its MPS.
>  	 */
> -	if (pcie_bus_config == PCIE_BUS_PERFORMANCE) {
> +	if (pcie_bus_config == PCIE_BUS_PERFORMANCE ||
> +	    (pcie_bus_config == PCIE_BUS_DEFAULT &&
> +	     pcie_mps_smaller_than_upstream(dev))) {
>  		int mps = pcie_get_mps(dev);
>  
>  		if (mps < rq)
> diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
> index 77efa4c5c960..11f87f001788 100644
> --- a/drivers/pci/pci.h
> +++ b/drivers/pci/pci.h
> @@ -128,6 +128,7 @@ extern struct mutex pci_rescan_remove_lock;
>  bool pcie_cap_has_lnkctl(const struct pci_dev *dev);
>  bool pcie_cap_has_lnkctl2(const struct pci_dev *dev);
>  bool pcie_cap_has_rtctl(const struct pci_dev *dev);
> +bool pcie_mps_smaller_than_upstream(struct pci_dev *dev);
>  
>  /* Standard Capability finder */
>  /**
> diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
> index ce3cd235a6a6..757dc4c11221 100644
> --- a/drivers/pci/probe.c
> +++ b/drivers/pci/probe.c
> @@ -2347,6 +2347,27 @@ static void pci_configure_mps(struct pci_dev *dev)
>  		 p_mps, mps, mpss);
>  }
>  
> +/*
> + * A device whose MPS is smaller than that of a bridge above it may receive
> + * Completions for its own reads that are larger than its MPS, or than the
> + * MPS of a Switch between them. pci_configure_mps() leaves devices like this
> + * when it can't lower a hierarchy that is in use. Limit the MRRS of such a
> + * device to its MPS to prevent that. pcie_set_readrq() applies the same
> + * limit to later calls, so a driver can't raise the MRRS again.
> + */
> +static void pci_configure_mrrs(struct pci_dev *dev)
> +{
> +	int mps;
> +
> +	if (pcie_bus_config != PCIE_BUS_DEFAULT ||
> +	    !pcie_mps_smaller_than_upstream(dev))
> +		return;
> +
> +	mps = pcie_get_mps(dev);
> +	if (pcie_get_readrq(dev) > mps && !pcie_set_readrq(dev, mps))
> +		pci_info(dev, "Max Read Request Size limited to %d\n", mps);
> +}
> +
>  int pci_configure_extended_tags(struct pci_dev *dev, void *ign)
>  {
>  	struct pci_host_bridge *host;
> @@ -2529,6 +2550,7 @@ static void pci_configure_rcb(struct pci_dev *dev)
>  static void pci_configure_device(struct pci_dev *dev)
>  {
>  	pci_configure_mps(dev);
> +	pci_configure_mrrs(dev);
>  	pci_configure_extended_tags(dev, NULL);
>  	pci_configure_relaxed_ordering(dev);
>  	pci_configure_ltr(dev);
> 
> base-commit: 0037803ed5889eb5c99ae85f9fb466a8e3044434
> -- 
> 2.56.1
> 
