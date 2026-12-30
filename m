Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640535;
	b=HLY+joiNjuuqCXq+Yxu0N1D+bBF9FE6LTmMeGErXrNcrWKG8P1yDejMyr52IF17OhYmR
	 a0D3r4Hl5RG2jGqpat5P8QJ1zAvrsKPwPR8nUhc6gv/hwUG3qBP71l6bXXzwPbTQbv6L9
	 7YasHt7VP7S4GuOugt/Lw3mgCOlkDKIrG6VdGhw88UlVs+/wj51gcNs4R/gYf/hXEKRVr
	 B50eHuVANb6X7nJeUyJkdhvLmJDv9pgWjzc2ixUs3sUxv3W2KWG7BSbYny7KHWUP2Clep
	 jAw55v5+XXvjqVtBAouarHuEyfnBenzM2MuKDnPvDLis6tzFNIDx/dBULyXx2aKzJ5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640535;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=il6eTrEXHbKWGVuGR0jn+9eZngojy9OEkKm8J5AYZS0=;
	b=ADgDpYFYdvEdn4b6jzq3A1YgMFzNHrEjVuvT0MLrdnMpdtIP/EiH05VFMc4whc6SSBLS
	 Sg9ST0q9KAxQUSd8gcoUgsaELfMLAC0jTpYi5eCnUsbtA8G3mLq9yAbaOM8UBz39xChiH
	 IjfA3f5Us5pqDdiBWo53T+TuwyoUf4ISpDWd9sliflqPR68A2aAiHIN/ZX8lbFIl7s8S0
	 oklTnn3FcdwD93U3Gk8LZxzmmPuIEJuH++8FqAYFa59N6DmAy3WdicOO8pTs5vpEzKYY9
	 D3bTHwzGF5GxhMVj/xkCyKhmFCbutCbXBe+kacCjBT+RHwya/+7wIkIHcHmfj2CAZRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IBL6OXu0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9178D606A682
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 14:22:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IBL6OXu0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B5471F008B4;
	Wed, 30 Dec 2026 14:22:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798640535;
	bh=il6eTrEXHbKWGVuGR0jn+9eZngojy9OEkKm8J5AYZS0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IBL6OXu0Cbq2NoKmwu8TDvTVVz4BvTXDIrV/FQb5Xyl3oFF/NlH4sjm8susSEOLG5
	 JkY2YZpDdf1kBv3LWOaRLSIuOV9V1Fj9dlA66vE8dXbFLvUKiKAvKIBsS9GNmFR5ST
	 u/tTQ8t/dvo4kmppQs36qGZI1644dMwGvfYsL4yQvQuhC/UN/XkmoccCjelvn0iAYm
	 ADw6l5pAxdkiiXxDJF2kFMEhoVV7qypRDHAzbrlS/lAtacLxLF/cMzYq5YLQWxKDSe
	 llDfddI/gr4bN5YiVntF3vUQNuYVCOokx5Gt8y7MJnxYRSD60MWhSsqUVCSUwJb1gG
	 b9edJ0AfN0dkA==
Message-ID: <sashiko-outbox-292924@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: endpoint: test: Flush posted writes before
 outbound unmap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Liang Hao" <haohlliang@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261230140614.18128-1-haohlliang@gmail.com>
References: <20261230140614.18128-1-haohlliang@gmail.com>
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
Date: Wed, 30 Dec 2026 14:22:14 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] PCI: endpoint: readb() flush faults on DMA_FROM_DEVICE RC
  buffers
- [Medium] PCI: endpoint: missing posted-write drain on DMA path after
  removing delay
- [Low] PCI: endpoint: inconsistent flush placement relative to
  ktime_get_ts64(&end)
- [Low] PCI: endpoint: unused linux/delay.h include after removing
  usleep_range()
- [Low] PCI: missing Fixes tag for pci_epf_test_copy() posted-write
  flush
--

commit d62e9b092a5d0554973823baa9c267e9a3d2110b
Author: Liang Hao <haohlliang@gmail.com>

> PCI: endpoint: test: Flush posted writes before outbound unmap
>
> CPU WRITE/COPY still have PCIe posted writes in flight when the outbound
> mapping is torn down, which can drop them and fail RC checksums.
>
> commit 08cac1006bfc ("PCI: endpoint: test: Use pci_epc_mem_map/unmap()")
> moved unmap into the loop but kept a post-loop delay that no longer
> covered the mapped window. On the CPU path, read the last byte of the
> mapping before unmap so the non-posted read flushes the posted writes
> first.
>
> Fixes: 08cac1006bfc ("PCI: endpoint: test: Use pci_epc_mem_map/unmap()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Liang Hao <haohlliang@gmail.com>

[Severity: Low]
pci_epf_test_copy() never had a post-write delay or flush before unmapping
even prior to 08cac1006bfc ("PCI: endpoint: test: Use
pci_epc_mem_map/unmap()"), so older stable branches would miss the copy
fix.  Should this also include:

  Fixes: 349e7a85b25f ("PCI: endpoint: functions: Add an EP function to tes=
t PCI")

> diff --git a/drivers/pci/endpoint/functions/pci-epf-test.c b/drivers/pci/=
endpoint/functions/pci-epf-test.c
> index 2fa3c63c69588..0d4056e36337e 100644
> --- a/drivers/pci/endpoint/functions/pci-epf-test.c
> +++ b/drivers/pci/endpoint/functions/pci-epf-test.c
> @@ -351,6 +351,14 @@ static void pci_epf_test_print_rate(struct pci_epf_t=
est *epf_test,
>  		 op, size, dma ? "YES" : "NO", &ts, rate);
>  }
> =20
> +static void pci_epf_test_flush_posted_write(void __iomem *addr, size_t s=
ize)
> +{
> +	if (!addr || !size)
> +		return;
> +
> +	readb(addr + size - 1);
> +}

[Severity: High]
Will this readb() trigger an IOMMU read permission fault on the host RC?

In drivers/misc/pci_endpoint_test.c, both pci_endpoint_test_read() and
pci_endpoint_test_copy() map the destination buffer with DMA_FROM_DEVICE,
which dma-iommu maps with IOMMU_WRITE only.

Issuing a non-posted PCIe Memory Read TLP via readb() against that buffer
causes the host IOMMU to reject the read with a permission fault
(Completer Abort or Unsupported Request), breaking CPU write and copy
tests and potentially triggering an external abort on the endpoint CPU.

[ ... ]

> @@ -617,6 +626,7 @@ static void pci_epf_test_write(struct pci_epf_test *e=
pf_test,
>  			ktime_get_ts64(&start);
>  			memcpy_toio(map.virt_addr, buf, map_size);
>  			ktime_get_ts64(&end);
> +			pci_epf_test_flush_posted_write(map.virt_addr, map_size);
>  		}

[Severity: Low]
Should pci_epf_test_flush_posted_write() be called before
ktime_get_ts64(&end) here, matching pci_epf_test_copy()?  Calling it after
excludes posted-write drain latency from the reported CPU write rate.

> @@ -630,12 +640,6 @@ static void pci_epf_test_write(struct pci_epf_test *=
epf_test,
>  	pci_epf_test_print_rate(epf_test, "WRITE", orig_size, &start, &end,
>  				flags & FLAG_USE_DMA);
> =20
> -	/*
> -	 * wait 1ms inorder for the write to complete. Without this delay L3
> -	 * error in observed in the host system.
> -	 */
> -	usleep_range(1000, 2000);
> -
>  unmap:
>  	if (map_size)
>  		pci_epc_mem_unmap(epc, epf->func_no, epf->vfunc_no, &map);

[Severity: Medium]
Does removing this delay leave the FLAG_USE_DMA write path (and
pci_epf_test_copy() with FLAG_USE_DMA) without any posted-write drain
before unmapping and raising the completion IRQ?

When epf_test->dma_private is false, pci_epf_test_data_transfer() uses a
generic DMA_MEMCPY channel targeting the outbound ATU aperture
(map.phys_addr / dst_map.phys_addr).

Those writes are posted on the SoC interconnect and PCIe link, so tearing
down the outbound ATU in pci_epc_mem_unmap() and calling
pci_epf_test_raise_irq() immediately on DMA completion can drop in-flight
writes, trigger bus errors, or cause host checksum mismatches.

[Severity: Low]
With usleep_range() removed, #include <linux/delay.h> in
drivers/pci/endpoint/functions/pci-epf-test.c is now unused and can be
dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230140614.1812=
8-1-haohlliang@gmail.com?part=3D1
