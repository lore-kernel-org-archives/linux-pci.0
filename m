Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610089;
	b=3y61yQfpQlu7oFmVBjATxvO3qyzNsvUeXpk7kVNycpwZwmgckUWF5jRb1tyjkorcppU7
	 CvovsVtYdsH5oHRaTtsFaRKoa64x1n3aN24djwwEPgj4ANjGFbuK3owPTtOmwvm/c1J3m
	 UizxU++IBbDLI3al+osmB3gAnKEP13V5uA5e+5XQG9Z9tuynPrnmGukUV3vXf7MA3LXNV
	 M5L4N+VJLQexz2uEL5j21qeD0ZZZIF+/ZLpV/MWagX7ko4k7xmki8uLXIOJVunhvNXKcX
	 hmjYrjEKscHmalVw23l1Csd1vZWbktpsx0a8L/A5RcERhintvdJYQoanawTwyZ+DYAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610089;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Nh28P0QfLyRiTvzQznlukE2nx9tkvE47aaETwieXrjg=;
	b=toPFypUwpSCd7V2WdMcLolkgoFlJBpM/82131G+gXSANcDRwLMPldG6tqkfh/2LRWiq4
	 CpvAaCV0se1xs0sA/IP9ToX5wWkafzPleU8Gq6JlOZ4wKOD4zSoXUiH4VK3JERokMamhv
	 DtCe7zZR1Iz6T7EDq1avg/Jxwzopt3whpNWp4YtoJbNVJhNqCQI+XsIcubXjqe1A1mBo2
	 M0jv3E/GR2QMkRT3kIFuF8ET3vg10aJENqv2ZAo8/LHvDnpLxb/7DzobomdwGjkAiWBmw
	 mZn6kL0BH3axlYprefanouJSQ0qPNpVyQb/o5mYEVd5dw04+IqJAH6XbqAbLxYEzUbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Tof/P3F/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A08D1606A683;
	Fri, 18 Dec 2026 16:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tof/P3F/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81C1C1F008B5;
	Fri, 18 Dec 2026 16:08:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610089;
	bh=Nh28P0QfLyRiTvzQznlukE2nx9tkvE47aaETwieXrjg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Tof/P3F/qLSQJ3Fc2iO7zGuOW+F4vA9+KJO2HLOvR80V60aSSrg8KhTkwmLF81Wli
	 9FNWOwFg1x/RU6zNCGbX0iMn/kTQzuBQ4/ugrYdJL6yHKDNMLQCD1Ltw4zpK61o2cL
	 mhD+rxBDxYomyRdO8WpUBLcLTFXha9EaaH5wFO+xpBzGaUixMkWuDgFE2UJ4VjwCPA
	 RG04Bs3sKCOyUVCpyd33dckDIooWx0bPz9Q9gpGIqebQnmX71BmXuBt0e6k0df+eKe
	 KBsKC5PLmIrd5uxPHbhKJF2ZMmWHwEG+zUskUiAfF4545SZGhA/ua+SV8FedyJG8/o
	 SdmEwqn4ocm8A==
Date: Fri, 18 Dec 2026 16:07:58 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Nathan Lynch via B4 Relay <devnull+nathan.lynch.amd.com@kernel.org>
Cc: nathan.lynch@amd.com, Vinod Koul <vkoul@kernel.org>, Frank Li
 <Frank.Li@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, David Rientjes
 <rientjes@google.com>, John.Kariuki@amd.com, Kinsey Ho
 <kinseyho@google.com>, Mario Limonciello <mario.limonciello@amd.com>,
 PradeepVineshReddy.Kodamati@amd.com, Shivank Garg <shivankg@amd.com>,
 Stephen Bates <Stephen.Bates@amd.com>, Tycho Andersen <tycho@kernel.org>,
 Wei Huang <wei.huang2@amd.com>, Wei Xu <weixugc@google.com>,
 dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-pci@vger.kernel.org
Subject: Re: [PATCH v4 12/25] dmaengine: sdxi: Add client context allocation
 API
Message-ID: <20261218160758.5456b52a@jic23-hlaptop>
In-Reply-To: <20261103-sdxi-base-v4-12-3668ccc7aab8@amd.com>
References: <20261103-sdxi-base-v4-0-3668ccc7aab8@amd.com>
	<20261103-sdxi-base-v4-12-3668ccc7aab8@amd.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 03 Nov 2026 20:49:53 -0600
Nathan Lynch via B4 Relay <devnull+nathan.lynch.amd.com@kernel.org> wrote:

> From: Nathan Lynch <nathan.lynch@amd.com>
> 
> Allocate and publish client contexts, track their IDs in a per-device
> xarray, and release them during device teardown.
> 
> Signed-off-by: Nathan Lynch <nathan.lynch@amd.com>

For me the lifetime handling in here is a bit too clever and falls on the
side of complexity that outweighs the advantages.

> ---
>  drivers/dma/sdxi/context.c | 95 ++++++++++++++++++++++++++++++++++++++++++++++
>  drivers/dma/sdxi/context.h | 12 ++++++
>  drivers/dma/sdxi/device.c  |  4 ++
>  drivers/dma/sdxi/sdxi.h    |  2 +
>  4 files changed, 113 insertions(+)
> 
> diff --git a/drivers/dma/sdxi/context.c b/drivers/dma/sdxi/context.c
> index ebce30dc462a..f52479ecf96a 100644
> --- a/drivers/dma/sdxi/context.c
> +++ b/drivers/dma/sdxi/context.c
> @@ -44,6 +44,10 @@ static void sdxi_free_cxt(struct sdxi_cxt *cxt)
>  {
>  	struct sdxi_dev *sdxi = cxt->sdxi;
>  
> +	/* Release the id if this is a client context. */
> +	if (cxt->id)
> +		WARN_ON(xa_erase(&sdxi->client_cxts, cxt->id) != cxt);
> +
>  	if (cxt->cxt_ctl)
>  		dma_pool_free(sdxi->cxt_ctl_pool, cxt->cxt_ctl,
>  			      cxt->cxt_ctl_dma);
> @@ -248,3 +252,94 @@ int sdxi_admin_cxt_init(struct sdxi_dev *sdxi)
>  
>  	return devm_add_action_or_reset(sdxi->dev, free_admin_cxt, sdxi);
>  }
> +
> +/*
> + * Temporary owner for context id until it can be assigned to a
> + * context object; enables scope-based cleanup.
> + */
> +struct sdxi_cxt_id {
> +	struct sdxi_dev *sdxi;
> +	u16 index;
> +};
> +
> +static void sdxi_cxt_id_dtor(const struct sdxi_cxt_id *cxt_id)
> +{
> +	if (cxt_id->index == 0)
> +		return;
> +	WARN_ON(xa_erase(&cxt_id->sdxi->client_cxts, cxt_id->index) != NULL);
> +}
> +
> +static struct sdxi_cxt_id sdxi_cxt_id_ctor(struct sdxi_dev *sdxi)
> +{
> +	struct xa_limit limit = XA_LIMIT(1, sdxi->max_cxtid);
> +	u32 index;
> +
> +	return (struct sdxi_cxt_id) {
> +		.sdxi = sdxi,
> +		.index = xa_alloc(&sdxi->client_cxts, &index, NULL,
> +				  limit, GFP_KERNEL) ? 0 : (u16)index,
> +	};
> +}
> +
> +DEFINE_CLASS(sdxi_cxt_id, struct sdxi_cxt_id, sdxi_cxt_id_dtor(&_T),
> +	     sdxi_cxt_id_ctor(sdxi), struct sdxi_dev *sdxi)
> +
> +static bool sdxi_cxt_id_valid(const struct sdxi_cxt_id *cxt_id)
> +{
> +	return cxt_id->index > 0;
> +}
> +
> +/*
> + * Transfer the reserved ID to the context and store its pointer in client_cxts.
> + * sdxi_free_cxt() releases the ID.
> + */
> +static void sdxi_cxt_id_assign(struct sdxi_cxt *cxt, struct sdxi_cxt_id *cxt_id)
> +{
> +	/* We reserved the space in the constructor so this should not fail. */
> +	WARN_ON(xa_store(&cxt_id->sdxi->client_cxts,
> +			 cxt_id->index, cxt, GFP_KERNEL));
> +	cxt->id = cxt_id->index;
> +	cxt_id->index = 0;
> +}
> +
> +/*
> + * Allocate a context for in-kernel use. Starting the context is the
> + * caller's responsibility.
> + */
> +struct sdxi_cxt *sdxi_cxt_new(struct sdxi_dev *sdxi)
> +{
> +	/*
> +	 * Ensure an ID is available before allocating memory for the
> +	 * context and its control structures.
> +	 */
> +	CLASS(sdxi_cxt_id, id)(sdxi);
> +	if (!sdxi_cxt_id_valid(&id))
> +		return NULL;
> +
> +	struct sdxi_cxt *cxt __free(sdxi_cxt) = sdxi_alloc_cxt(sdxi);
> +	if (!cxt)
> +		return NULL;
> +
> +	sdxi_cxt_id_assign(cxt, &id);
The use of cleanup.h in here is fairly nice, but here is where ownership
of id shifts, yet...
> +
> +	cxt->sq->doorbell = sdxi->dbs + cxt->id * sdxi->db_stride;
> +
> +	if (sdxi_publish_cxt(cxt))

here you are relying on the class that is still open to tidy it up.
That seems somewhat messy from an ownership point of view.
You then rely on effectively marking the class structure as dead
by setting cxt->index = 0.  Not buggy but also somewhat confusing.

I'd either stop using CLASS() and hence manually free in the one
error path or swap allocation and id allocation. That is move the
sdxi_alloc_cxt() above the CLASS. Will do a bit of pointless allocation
and freeing in the corner case of no ids left so not ideal.


> +		return NULL;
> +
> +	return_ptr(cxt);
> +}
> +
> +/*
> + * Release all tracked client contexts during device teardown. Hardware access
> + * to client resources must have ceased before release.
> + */
> +void sdxi_client_cxts_exit(struct sdxi_dev *sdxi)
> +{
> +	struct sdxi_cxt *cxt;
> +	unsigned long index;
> +
> +	xa_for_each(&sdxi->client_cxts, index, cxt)
> +		sdxi_free_cxt(cxt);
> +	xa_destroy(&sdxi->client_cxts);
> +}

>
