Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716855;
	b=UWlurUVstsjUJAwayWGiX6Js/0uRQ5hdwJlZ+LNcsxe8T0Ojn0bbHxAOivgXhPZMQM70
	 Dy0rO+EhSBVPAzgjPKMm/9bJkm/5lxo+wZ1Jh/kRHPRmQ2/Ge5FJOAKGoOZNKoejzkbH1
	 P1Kz79qIadVuAsF0bPg0J1y/VcUpr9/sb3w/+n8kcjD54974HpQWfqgCI4K2q5hW0hvYX
	 6x8x3NJ60eOJVXiBDZd3zfOdza+mKpMgEJhu9AZgDtvqmGnG+rBVrgYyGp5k1hUhrrGeU
	 ujN4pXp7HTONDLclbfgF5j3XMa+tQN7Gs2ZICwlB4NIw9ui2mfCK9AqohD8oWCtF7Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716855;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3U5Jp4V54MY+gw3G4HiL4n7jU5yVCi919bn25fSwljw=;
	b=3ljMe6xbh1ajCbkAcsDQ6opBs0ZEoVXrzSjd3v5vK45FbMTAfxa4z9xk9UXyW43d7HjD
	 tTkin2uyg6Tpv/u2mtPptQ7lcIo3VRVKs9tmnAt/bdR9C8347UiP14nuTR4wE/4zklgvg
	 7gnwb0AzfQgKw6qewCJ3lYZD1TWWDAoJOsqZV0U+M8HXSbUE1xbU2XxpRFoEJ5wKPcO7o
	 Z10lUOy7HdQ/4iIJ8q7Np8fTgSujv/EAyM0gGc4+r9enaGNFQsBPhwr72QliDo+shLiuA
	 3tVty/ezGhaR7JqpM5drfK/I+5op4qYW5iDhx2dw1/cThNFEfM6GFrfbp4X121TQLHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dmFwhuPU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C81A2606A32F
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 21:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dmFwhuPU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7A861F000DD;
	Sat, 19 Dec 2026 21:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797716855;
	bh=3U5Jp4V54MY+gw3G4HiL4n7jU5yVCi919bn25fSwljw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dmFwhuPU2GWck1Pcdew8WESA8y4y5f+kLqgsczY476upHROML9BQx3NnroFkFQrh8
	 z6jQXsyDzqKlr+Gixh8OvKJ1dBjrrBmrKUrujVoVt0apMSiJsmnryYZfJL4pwHd8Lu
	 VgC7bSIp1B7gUXUAp/UA2AQmi7S12vLIRyhyAKtVoee5+eA8kdH2FLJsd9eI2aaUzi
	 cyrbrlaA7V362St9duY20iSHaPeWwyJVkYYOFCegbi9cc6rHQT/6OqapHVWZI4+ARh
	 1hyT0d2qgrFhOAUMjCjswWE3tPIFoCNozElt6MYCmutMX7eoya3gr8CdiGBO2jQZl5
	 6aMf+9i9bY0xw==
Message-ID: <sashiko-outbox-279842@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stuart Summers" <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org, linux-mm@kvack.org, thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com, alan.previn.teres.alexis@intel.com, fei.yang@intel.com, anoop.c.vijay@intel.com, riana.tauro@intel.com, matthew.d.roper@intel.com, matthew.brost@intel.com, leonro@nvidia.com, logang@deltatee.com, jgg@ziepe.ca, lukas@wunner.de, m.szyprowski@samsung.com, robin.murphy@arm.com
In-Reply-To: <20261218214701.316110-10-stuart.summers@intel.com>
References: <20261218214701.316110-6-stuart.summers@intel.com>
 <20261218214701.316110-10-stuart.summers@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 21:47:30 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] PCI/P2PDMA: nvgrace-gpu non-BAR regions checked against BAR 0
  bus_end
- [Medium] PCI/P2PDMA: pci_p2pmem_find_many() selects providers
  exceeding DMA mask
- [Low] PCI/P2PDMA: missing Fixes trailer for P2PDMA bus-address DMA
  mask fix
--

commit 032874ea7315e40c2058f4c900a11a3314e9d783
Author: Stuart Summers <stuart.summers@intel.com>

> PCI/P2PDMA: Reject bus addresses beyond the client DMA mask
>
> PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address directly,
> with no IOVA allocation or dma_capable() check. A client with a DMA mask
> narrower than the provider's BAR bus address is handed an address it cann=
ot
> reach, and silently truncates it.
>
> Return PCI_P2PDMA_MAP_NOT_SUPPORTED if the client can't support the addre=
ss width
> requested.
>
> Signed-off-by: Stuart Summers <stuart.summers@intel.com>

[Severity: Low]
This looks like a bug fix for direct P2PDMA bus-address mappings.  Should
this include:

  Fixes: 977196b8c5b2 ("PCI/P2PDMA: Add PCI p2pmem DMA mappings to adjust t=
he bus offset")

> diff --git a/drivers/pci/p2pdma.c b/drivers/pci/p2pdma.c
> index 9e6e22542a922..a6558bbaef739 100644
> --- a/drivers/pci/p2pdma.c
> +++ b/drivers/pci/p2pdma.c
> @@ -286,6 +286,8 @@ int pcim_p2pdma_init(struct pci_dev *pdev)
>  		p2p->mem[i].owner =3D &pdev->dev;
>  		p2p->mem[i].bus_offset =3D
>  			pci_bus_address(pdev, i) - pci_resource_start(pdev, i);
> +		p2p->mem[i].bus_end =3D
> +			pci_resource_end(pdev, i) + p2p->mem[i].bus_offset;
>  	}
>
>  	ret =3D devm_add_action_or_reset(&pdev->dev, pci_p2pdma_release, pdev);

[Severity: Medium]
Does binding bus_end strictly to PCI BAR i break providers that reuse a BAR
provider for non-BAR memory?

nvgrace_get_dmabuf_phys() in drivers/vfio/pci/nvgrace-gpu/main.c reuses
pcim_p2pdma_provider(pdev, 0) for non-BAR GPU memory regions.  When
dma_buf_phys_vec_to_sgt() maps them via PCI_P2PDMA_MAP_BUS_ADDR,
pci_p2pdma_map_type() checks BAR 0's bus_end instead of the exported range.

If the non-BAR region exceeds the client's DMA mask while BAR 0 fits,
truncated bus addresses are still programmed into the client; if BAR 0 sits
above the mask while the non-BAR region fits, a reachable mapping is falsely
rejected.

> @@ -1149,7 +1151,14 @@ enum pci_p2pdma_map_type pci_p2pdma_map_type(struc=
t p2pdma_provider *provider,
>  	rcu_read_unlock();
>
>  	if (type =3D=3D PCI_P2PDMA_MAP_UNKNOWN)
> -		return calc_map_type_and_dist(pdev, client, &dist, true);
> +		type =3D calc_map_type_and_dist(pdev, client, &dist, true);
> +
> +	if (type =3D=3D PCI_P2PDMA_MAP_BUS_ADDR &&
> +	    provider->bus_end > dma_get_mask(dev)) {
> +		pci_dbg(client, "cannot reach P2PDMA bus address %#llx of %s within it=
s DMA mask\n",
> +			provider->bus_end, pci_name(pdev));
> +		return PCI_P2PDMA_MAP_NOT_SUPPORTED;
> +	}
>
>  	return type;
>  }

[Severity: Medium]
Should pci_p2pdma_distance_many() also check the provider's p2pmem BARs
against the client's DMA mask?

pci_p2pdma_distance_many() calls calc_map_type_and_dist() directly, so
pci_p2pmem_find_many() can select a published p2pmem provider whose bus_end
exceeds the client's DMA mask.  Callers like nvmet_p2pmem_ns_add_p2p() then
use it instead of picking another reachable provider or falling back to RAM.

Every subsequent I/O allocated from that provider will fail DMA mapping when
pci_p2pdma_map_type() returns PCI_P2PDMA_MAP_NOT_SUPPORTED.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218214701.3161=
10-6-stuart.summers@intel.com?part=3D4
