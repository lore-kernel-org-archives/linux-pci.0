Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691309;
	b=mxFyG0dUKLxZxzIpje4flK08Wh3n3CCv2ZyNjCy0PlVrxBqfaj/gT+UgWIb1u0GjWgx/
	 KtkiOdn3+TCdfTa15t1ktHT9b5ICr7A9vgGYZDV3/QWaeC/l6ldgTP7Zvnsfj/7Bp+TTT
	 xsuuI1tK82AysJ6FNoo1IGVKuWT9n+mQNMswhu8h0CZLnVgullVr3KWpeK9JCkTlH433S
	 nmLp0LD59LqOdPcXnOfrArn9C5LvVRrD6fpQ7JOxf15o2/C7sU1l9G8AIf6xhYDwa75yL
	 22voVM9WGsf79yTAmHke8AjgTFt81OFANY2IMQWMI6vB4ealaqoPuPBw7iCLbREZRtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691309;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gRlQoMluu/EBSw1tE2T1+vFpB8qlnZ6PZguCcLoA6WM=;
	b=i/5766qeeIfrRrz2gENnMxek3GlKF4HGbJ4J9CEXWUVnr2OfXpud4Ux+5tZfQJBIm3qm
	 LinXsFZhQ5ICOuWObSJ02GhCUzomgrmlWSCZBFAk0wplPiMczaTS71UzNiDE64ZYYKmb0
	 yoaOgW7VV4bKlfTSm/cmxGEoLED0xY/sNH6IUxP8pb1a/7qwwyKEwe5JAwX/LtFA8AK59
	 m/D0wtcEcag04/F18lZofkHlNeCUkmreRBvpGmHtYW62D4KnCV0hqzROiNufIVjU/jpg3
	 JbIVBv5JK44MnEgSsvr4d2JJJ4iwR5CzNcMk8X9+L+907HMO/un9rSbDlhTtt6IntJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WIJzbsM1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE7B606A332;
	Sat, 19 Dec 2026 14:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WIJzbsM1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB1D61F000D9;
	Sat, 19 Dec 2026 14:41:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797691309;
	bh=gRlQoMluu/EBSw1tE2T1+vFpB8qlnZ6PZguCcLoA6WM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WIJzbsM1mlrbO1KB1PAKSridTD69rR70WGqlXLz1hLs0oXwn3aHyS32zCNUeS4qaZ
	 W59nbX9h0+bv4BM5uxA68A4sU6HhxiSJ1xykBBrCOLGWleBWaBqv8WyFTg33Zr6SEG
	 2hhBmIelXML/Cc+PxO0MAMiGLgdwcQYnjuU313Vofn7SMZwp669X0eAUnFdMVibSep
	 oBp929Wz//9kSM47jQpuERLhEuU6oOrtp2gtNzfmwirNH31BJqQMfZb9JRHK3LC806
	 iV13ME4m7FVo7RETUXV9I8zUfG3LVnWGJgTGOcxNMTKH+DzG1N/QN6ClUtTQ3dXlFp
	 iGSYdObwm30tg==
Date: Sat, 19 Dec 2026 16:41:44 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Jiahao Luo <luojiahao.fs@bytedance.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org,
	Logan Gunthorpe <logang@deltatee.com>,
	Alex Williamson <alex@shazbot.org>,
	Ankit Agrawal <ankita@nvidia.com>, stable@vger.kernel.org
Subject: Re: [PATCH] PCI/P2PDMA: Reject allocations from pool-less providers
Message-ID: <20261219144144.GL32164@unreal>
References: <20261219132230.1787146-1-luojiahao.fs@bytedance.com>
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
In-Reply-To: <20261219132230.1787146-1-luojiahao.fs@bytedance.com>

On Sat, Dec 19, 2026 at 09:22:30PM +0800, Jiahao Luo wrote:
> pcim_p2pdma_init() sets pdev->p2pdma without creating a gen_pool; only
> pci_p2pdma_add_resource() creates the pool.  pci_alloc_p2pmem() and
> pci_p2pmem_virt_to_bus() only test pdev->p2pdma for NULL before they
> dereference p2pdma->pool, so a pool-less provider causes a NULL pointer
> dereference.  

Yes, it is by design. These functions are for pool-capable provider
only.

> For example, pci_alloc_p2pmem() calls
> gen_pool_alloc_owner(p2pdma->pool, ...), which evaluates pool->algo and
> pool->data on the NULL pool.
> 
> Drivers that only need P2P mapping call pcim_p2pdma_init() and leave
> the provider without a pool: vfio-pci and mlx5_ib.  A caller can hold a
> reference to a device that was a pool-backed provider earlier and is
> later rebound to one of these drivers.

It is unclear what your AI wanted to say here. The "rebound" as you call
should be done after full unbound/release/bound/init scheme.

> 
> This is reachable through the NVMe target over the RDMA transport:
> nvmet_rdma sets req->p2p_client, so nvmet_p2pmem_ns_add_p2p() stores
> a struct pci_dev reference in ctrl->p2p_ns_map, and nothing drops it
> when the provider device is unbound.

"If" that is correct, the fix is in nvmet, but I'm not sure that it is
right.

> If that device is then rebound to
> vfio-pci, the next I/O on the namespace runs
> nvmet_req_alloc_p2pmem_sgls() -> pci_p2pmem_alloc_sgl() ->
> pci_alloc_p2pmem() on the pool-less provider.
> 
> pci_has_p2pmem() already requires a pool for the same reason, 

No, the reason is completely different, it is there because
pci_p2pmem_find_many() iterates over ALL devices in the system.

> so that pci_p2pmem_find_many() never returns a pool-less provider.  Apply the
> same test to the allocation path so both helpers fail gracefully.
> 
> Fixes: 372d6d1b8ae3 ("PCI/P2PDMA: Refactor to separate core P2P functionality from memory allocation")
> Cc: stable@vger.kernel.org

AI slop targeted for the stable@ :(.

> Signed-off-by: Jiahao Luo <luojiahao.fs@bytedance.com>
> ---
>  drivers/pci/p2pdma.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/pci/p2pdma.c b/drivers/pci/p2pdma.c
> index 00b9644626da..0257c8f39583 100644
> --- a/drivers/pci/p2pdma.c
> +++ b/drivers/pci/p2pdma.c
> @@ -1724,11 +1724,12 @@ void *pci_alloc_p2pmem(struct pci_dev *pdev, size_t size)
>  	/*
>  	 * Pairs with synchronize_rcu() in pci_p2pdma_release() to
>  	 * ensure pdev->p2pdma is non-NULL for the duration of the
> -	 * read-lock.
> +	 * read-lock.  A provider registered with pcim_p2pdma_init()
> +	 * has no pool to allocate from.
>  	 */
>  	rcu_read_lock();
>  	p2pdma = rcu_dereference(pdev->p2pdma);
> -	if (unlikely(!p2pdma))
> +	if (unlikely(!p2pdma || !p2pdma->pool))
>  		goto out;
>  
>  	ret = (void *)gen_pool_alloc_owner(p2pdma->pool, size, (void **) &ref);
> @@ -1776,7 +1777,7 @@ pci_bus_addr_t pci_p2pmem_virt_to_bus(struct pci_dev *pdev, void *addr)
>  		return 0;
>  
>  	p2pdma = rcu_dereference_protected(pdev->p2pdma, 1);
> -	if (!p2pdma)
> +	if (!p2pdma || !p2pdma->pool)
>  		return 0;
>  
>  	/*
> -- 
> 2.20.1
