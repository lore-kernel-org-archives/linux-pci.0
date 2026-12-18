Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611947;
	b=RhtxgHNqUU6p+Ky2zBy6s9IbWJWbSH6UNm7c6TOIjNXO7PjzpauYrnWVtPiD2aDpKjFX
	 LPW7J5nMsE2di95ca5Tu7Ff4Ar7W7hGEaIT4KkL2UfgeBNY0CHhPCazu7nILJVgVjBnQC
	 13WCWBEivdwFCBv1ebPTumrgu+WE8yr2mLucy2PL4TBghF6RDuZ2NuD/rGqAB4nIEUch1
	 NcwgzdmJLPq+A+ofGkoNuOlGICDL82jYsO/RhJu7bNIQGIYbu/geFLoZNkUGn2XUNDa55
	 eK6z+6Eq/yJKqlEPU3TRLiX78M0orJZz2KI4Gn68LSRzmOx6IlyXff4WaWOnm/rJt2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611947;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=waaDgAlBmlB2qTyCi0aI2/Xc+RZ9oQjH/RmB28y84m8=;
	b=cZTgjAam98VoXmxDW0Ddh47OiBS463JDbfB2TguaXOHC7acc08sW6rZIdf2enTzfDqds
	 1HjQ4bxZwokiUy1IylTMYFM9d9Igz+CvVnrzqlMYc4svLTkdgvIjGMD9T46pQmr2OaRX5
	 cpwOidtNkYvYkrJKLcu8r21PbfW+VtTRw8DN+dtD4BfauPbZgBOreKbVKKVsiQ0VYMvrG
	 uIFUzgwwaPuX9bivnpxwllSiHSrCRF53UXY9Mhv5eiHlkkQSKI51QNSTxZ2kT3e8+joWo
	 1o1dFY2r3qiQG6hzbFwGgLz8L1h1i5cL+1ygwYB692VAjtxq4o6+rlabG7rUBI4PG6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJYsBIs3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211BA606A32D;
	Fri, 18 Dec 2026 16:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJYsBIs3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89C631F000DD;
	Fri, 18 Dec 2026 16:39:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797611946;
	bh=waaDgAlBmlB2qTyCi0aI2/Xc+RZ9oQjH/RmB28y84m8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=EJYsBIs35H1ehJOhFROueyynuxcHh5zIPPhuq5vl+0rdlrmnvsfYogi1ZwJGgVlz/
	 WcXfFY6wLZXF/I0p8CDv1Wb+e8w6qmC8r+tFIE16/h2GXYR7K76jpTgz1difbf8irj
	 vLrkiYvrYIDeEGJqMNqfOndpwNdPS+5HD5fiOosYPxgZVL+B0KxTSL+AwR8ri+xFcq
	 WAEtM3tLNeJu3X6TY/p4kK8kIN+mzORBef3b4EpRoZMIvHBozWwAm0OCHZHsHWGLz5
	 C9dDyZVVgZ0YH1Ck8cQmiNZpFag8p+QBntJ1Byfi+nQu0f/dd1onvDbguYZ4ZKlLVh
	 xBFmIfGGgNZuw==
Date: Fri, 18 Dec 2026 16:38:53 +0000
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
Subject: Re: [PATCH v4 25/25] dmaengine: sdxi: Add DMA engine provider
Message-ID: <20261218163853.37f4f219@jic23-hlaptop>
In-Reply-To: <20261103-sdxi-base-v4-25-3668ccc7aab8@amd.com>
References: <20261103-sdxi-base-v4-0-3668ccc7aab8@amd.com>
	<20261103-sdxi-base-v4-25-3668ccc7aab8@amd.com>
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

On Tue, 03 Nov 2026 20:50:06 -0600
Nathan Lynch via B4 Relay <devnull+nathan.lynch.amd.com@kernel.org> wrote:

> From: Nathan Lynch <nathan.lynch@amd.com>
> 
> Register a virt-dma memcpy provider with a configurable number of channels
> per function. Publish transactions in cookie order, batching copies behind
> fenced completion interrupts. Keep transactions pending when ring slots or
> completion blocks are unavailable.
> 
> Published descriptors cannot be withdrawn. Termination frees submitted and
> pending transactions and retains published transactions for reaping without
> completing cookies or invoking callbacks.
> 
> Synchronize by polling and reaping transactions under the channel lock,
> then flushing virt-dma callbacks. The wait is uninterruptible and bounded
> to ten seconds. On timeout, suppress remaining callbacks and retain unreaped
> status blocks until context teardown; this timeout path does not establish
> hardware quiescence for client buffers.
> 
> Co-developed-by: Wei Huang <wei.huang2@amd.com>
> Signed-off-by: Wei Huang <wei.huang2@amd.com>
> Signed-off-by: Nathan Lynch <nathan.lynch@amd.com>

Two minor things inline.

On the whole the series looks to be in a good state to me.

Jonathan

>  
> diff --git a/drivers/dma/sdxi/dma.c b/drivers/dma/sdxi/dma.c
> new file mode 100644
> index 000000000000..512855c83da2
> --- /dev/null
> +++ b/drivers/dma/sdxi/dma.c


> +
> +static int sdxi_dma_alloc_chan_resources(struct dma_chan *dma_chan)
> +{
> +	struct sdxi_dev *sdxi = dev_get_drvdata(dma_chan->device->dev);
> +	struct sdxi_dma_chan *sdchan = to_sdxi_dma_chan(dma_chan);
> +	int vector, irq, err;
> +
> +	sdchan->cxt = sdxi_cxt_new(sdxi);
> +	if (!sdchan->cxt)
> +		return -ENOMEM;
> +	err = vector = sdxi_alloc_vector(sdxi);
> +	if (vector < 0)

I'd prefer err set in here to the double assignment.

There is a note about not doing this in the kernel coding style.


> +		goto exit_cxt;
> +
> +	sdchan->vector = vector;
> +
> +	err = irq = sdxi_vector_to_irq(sdxi, vector);
> +	if (irq < 0)
> +		goto free_vector;
> +
> +	sdchan->irq = irq;
> +
> +	/*
> +	 * Note this akey entry is used for both the completion
> +	 * interrupt and source and destination access for copies.
> +	 */
> +	sdchan->akey = sdxi_alloc_akey(sdchan->cxt);
> +	if (!sdchan->akey) {
> +		err = -ENOMEM;
> +		goto free_vector;
> +	}
> +
> +	*sdchan->akey = (typeof(*sdchan->akey)) {
> +		.intr_num = cpu_to_le16(FIELD_PREP(SDXI_AKEY_ENT_VL, 1) |
> +					FIELD_PREP(SDXI_AKEY_ENT_IV, 1) |
> +					FIELD_PREP(SDXI_AKEY_ENT_INTR_NUM,
> +						   vector)),
> +	};
> +
> +	err = request_irq(sdchan->irq, sdxi_dma_cxt_irq,
> +			  IRQF_TRIGGER_NONE, "SDXI DMAengine", sdchan);
> +	if (err)
> +		goto free_akey;
> +
> +	err = sdxi_start_cxt(sdchan->cxt);
> +	if (err)
> +		goto free_irq;
> +
> +	return 0;
> +free_irq:
> +	free_irq(sdchan->irq, sdchan);
> +free_akey:
> +	sdxi_free_akey(sdchan->cxt, sdchan->akey);
> +free_vector:
> +	sdxi_free_vector(sdxi, vector);
> +exit_cxt:
> +	sdxi_cxt_exit(sdchan->cxt);
> +	return err;
> +}
> +
> +static void sdxi_dma_free_chan_resources(struct dma_chan *dma_chan)
> +{
> +	struct sdxi_dma_chan *sdchan = to_sdxi_dma_chan(dma_chan);
> +	LIST_HEAD(head);
> +
> +	sdxi_stop_cxt(sdchan->cxt);
> +	free_irq(sdchan->irq, sdchan);
> +	sdxi_free_vector(sdchan->cxt->sdxi, sdchan->vector);
> +	sdxi_free_akey(sdchan->cxt, sdchan->akey);

Why are these not in the same order as in the error paths of the alloc?

> +	/* virt-dma does not know about the driver's pending list. */
> +	scoped_guard(spinlock_irqsave, &sdchan->vchan.lock)
> +		list_splice_tail_init(&sdchan->pending, &head);
> +	vchan_dma_desc_free_list(&sdchan->vchan, &head);
> +	vchan_free_chan_resources(to_virt_chan(dma_chan));
> +	sdxi_cxt_exit(sdchan->cxt);
> +}


