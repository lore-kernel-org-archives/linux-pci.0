Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544736;
	b=EmkIoU83SefeqaAQmvtclNISf02HEBvep8UVVmDCAlVAsthmQ1SdiD940P4OWfWYSFPX
	 PYjtDh70rkqEuHLs6IXyjgbbp+k3FLHgLRINqjau4d7U7MYbce/EPxuDCsBPU1/n6jxUR
	 Aw3X8WviFiOzWSsAcjKRjmE0e5I70l1HloqvFeYG0vXYCacIlHhAuontMH1qb/dxYdOZy
	 Rdc5o8ZxtlhBuuOKx7TPV/1xl2+Nn1NCTKtYwX2wq4Yc5Ole8BiaUzCZ+qq0ubPZrXWWw
	 i7n8QySgn8oKzsLwRrjQLez/jdoO4NCyDzkgYvX45l2M5ntOnkcxURYDCpa1vOaKycg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544736;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HVrryV26H+uYBYs+KJ5BOWj/J84EZ1C1Gp8fsr8kyP0=;
	b=o/6MzdGr1b+OFy0okUig4omsGEpZ9/rgtMsc9WN87uWAUotCAI7kS97eylySeFtdHZmn
	 48VeG7k5wxAzg2V3lWE4N6mzP8gdJshUeM3DSqKKBLty7xBfbRm8xVNvKGnTCkFFXSwhO
	 hR1NnJnW+h7St/6dgYNRYrFWyJ+SsVg0YzSa6GDWALnHRxwAFVyAlh4gy+YniQwjGanFD
	 PB/N/bl4xsiohDPsZ/GFGjCEL94uce6f0R+Q8AaJ7rMSqGl+LBkD5WsBH+YREkrjxrva8
	 s2AD1aPdpGHTTRYK25xN5ZBLKB06VplQUJz1K3mfD/JnhIUse/njxg7NFQHKSlt1i+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SdLKfaen;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D266F606A331
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 21:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SdLKfaen
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30CBE1F000DA;
	Thu, 17 Dec 2026 21:58:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797544736;
	bh=HVrryV26H+uYBYs+KJ5BOWj/J84EZ1C1Gp8fsr8kyP0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SdLKfaenC9DPtXWaeb/1UWo7Byh3F0NBB7nF+EtgC9gDeHWkPoNR0YEdC/nfFZOPL
	 8UgmSGO38wf2nbXsg6TUDlFpGlUdirW6yYItotzHklERbufvevPyvFmT5Eplg4S92A
	 OJEjsd7WkwxGjSiLAuE/gUR2wbO1rwEWhyXNkcU6ssRLFzrGc5pKgCjgDOEiTa3V8K
	 zH2SHp6DpfwFEeryN8pMyYEHuFUP40/wosrU2mLbJrfi5NTc2a6ByxpTo3t1iin2AN
	 UAb7Y49tgXvFZoNPLaLD/tOBPgZbgK4zzPC2QGFh/P3EAld+BDEWmQgsfT8ddNy1Ve
	 2K6aUZbF0AV8A==
Message-ID: <sashiko-outbox-276300@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stuart Summers" <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org, linux-mm@kvack.org, thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com, alan.previn.teres.alexis@intel.com, fei.yang@intel.com, anoop.c.vijay@intel.com, riana.tauro@intel.com, matthew.d.roper@intel.com, matthew.brost@intel.com
In-Reply-To: <20261216215837.89235-8-stuart.summers@intel.com>
References: <20261216215837.89235-5-stuart.summers@intel.com>
 <20261216215837.89235-8-stuart.summers@intel.com>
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
Date: Thu, 17 Dec 2026 21:58:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] PCI/P2PDMA: pci_p2pdma_bus_addr_map() falsely applies host
  bus_dma_limit
- [Medium] iommu/dma: mid-loop bus-addr failure corrupts unvisited sg
  entries
--

commit a9e3703a1a795cf5a23a4dda05303c166cd8126e
Author: Stuart Summers <stuart.summers@intel.com>

PCI/P2PDMA: Reject bus addresses beyond the client DMA mask

This commit updates pci_p2pdma_bus_addr_map() to check the resulting bus
address against the client device's DMA mask and bus_dma_limit, returning
DMA_MAPPING_ERROR when out of range, and updates all callers to handle the
error.

> diff --git a/drivers/iommu/dma-iommu.c b/drivers/iommu/dma-iommu.c
> index 78742aeba932d..aef0020173c5e 100644
> --- a/drivers/iommu/dma-iommu.c
> +++ b/drivers/iommu/dma-iommu.c
> @@ -1458,17 +1458,27 @@ int iommu_dma_map_sg(struct device *dev, struct s=
catterlist *sg, int nents,
>  			break;
>  		case PCI_P2PDMA_MAP_NONE:
>  			break;
> -		case PCI_P2PDMA_MAP_BUS_ADDR:
> +		case PCI_P2PDMA_MAP_BUS_ADDR: {
> +			dma_addr_t bus_addr;
> +
> +			bus_addr =3D pci_p2pdma_bus_addr_map(p2pdma_state.mem,
> +							   dev, sg_phys(s),
> +							   s->length);
> +			if (bus_addr =3D=3D DMA_MAPPING_ERROR) {
> +				ret =3D -EREMOTEIO;
> +				goto out_restore_sg;
> +			}

[Severity: Medium]
Can jumping to out_restore_sg here corrupt unvisited scatterlist entries?

out_restore_sg calls __invalidate_sg(sg, nents) over all nents entries
rather than only the i entries already processed.  Because
iommu_dma_unmap_sg() does not clear sg_dma_address() or sg_dma_len(), a
reused sg_table can still hold stale values in entries i and above.

__invalidate_sg() then adds the stale sg_dma_address(s) to s->offset and
overwrites s->length with the stale sg_dma_len(s), corrupting those entries
for subsequent use.  Restoring only the first i entries would avoid touching
unvisited entries.

[ ... ]

> diff --git a/include/linux/pci-p2pdma.h b/include/linux/pci-p2pdma.h
> index 873de20a22475..942674d9c0582 100644
> --- a/include/linux/pci-p2pdma.h
> +++ b/include/linux/pci-p2pdma.h
> @@ -202,14 +202,29 @@ pci_p2pdma_state(struct pci_p2pdma_map_state *state=
, struct device *dev,

[ ... ]

>  static inline dma_addr_t
> -pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider, phys_addr_t pa=
ddr)
> +pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider, struct device =
*dev,
> +			phys_addr_t paddr, size_t size)
>  {
> -	return paddr + provider->bus_offset;
> +	dma_addr_t addr =3D paddr + provider->bus_offset;
> +
> +	if (addr + size - 1 > min_not_zero(dma_get_mask(dev),
> +					   dev->bus_dma_limit))
> +		return DMA_MAPPING_ERROR;
> +
> +	return addr;
>  }

[Severity: High]
Should pci_p2pdma_bus_addr_map() check only dma_get_mask(dev) and not
dev->bus_dma_limit?

PCI_P2PDMA_MAP_BUS_ADDR is only selected when client and provider share an
upstream PCIe switch without ACS redirection, so the transactions stay local
to the switch and never cross the host bridge.  dev->bus_dma_limit reflects
the upstream host-bridge inbound RAM window, not the endpoint's own mask.

On 64-bit platforms where 64-bit PCIe BAR bus addresses lie above the
host-bridge dma-ranges limit (for example, ARM Juno places 64-bit BARs at
0x40_0000_0000 while dma-ranges caps bus_dma_limit at 0x9_ffff_ffff), this
check falsely rejects valid switch-local P2PDMA with DMA_MAPPING_ERROR.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216215837.8923=
5-5-stuart.summers@intel.com?part=3D3
