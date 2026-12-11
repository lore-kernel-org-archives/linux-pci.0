Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027768;
	b=DeAWpOdtB1SQHRXSRtbQHozPTMCnPHB0KxawTyycQ/6/3Xh4QHhjNZIjYJ5q1WVnxcrp
	 ZSLUtAXiZWd1iOBgbmJULmHIGt/CbTk9BIeesFKlyFUgN2lGWz7Vkjd4JXhC2iQxd7AUN
	 O4ctJNBnMvpNCFNfxk7RyPNIfrHtk3U4qD4AHhjOexi9wpq7IngNeZEU9ToSJR4mdAFAB
	 8mXI9aSwLtxT6IFM9TduSzyzSJUr2Y9jGX/sfO47DHazfgAR9/kqdDiKVf9B7gfZkhhch
	 oCfWjje6jKnWpZBjlyln4Hur/2tJBLjXdrpZh8GMdDDohrfMm0UjWiy6Z9aIiu1Jm1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027768;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9nJ0X76piba6FGlbMrUeUl4bTxt+QIEu1dTkglXLMVA=;
	b=AIzJmEGqNoIMHyIeRDjFo6dmU62LFPpNN4vW8+PmcXU8s0+z5l4tVzyl2OQCiriOnB+m
	 /h+xqCpaw8rmH+myDdR2HyN+cR/Q5UvS8mBYyX1/xShqIjQfDPOVIcjy8VGbtbhQV9au+
	 rWk9TY7j7TJTcZMsu5SLmBqucZNolbZhHMLE5VSGEupgxBl9M9Sy9Gck5q7s+thr9AOLi
	 g/gcoO2d6tpdsMX93i3fnq7b3xEyU2VGepjmQBILoy63mI4tR5dLqFFLiTXB8t4ALIdOh
	 TYUT0L+s5Lk/0CM7QzAO2PBBv8B3W4+oOczLVNSEZUIQlPdRzUTkjOfizfi8zLMT+cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJ4BvZAx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1857A606A31A;
	Fri, 11 Dec 2026 22:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJ4BvZAx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1563A1F01562;
	Fri, 11 Dec 2026 22:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797027767;
	bh=9nJ0X76piba6FGlbMrUeUl4bTxt+QIEu1dTkglXLMVA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=CJ4BvZAxcWehKYJ3iGLKRKZb4uznOmpapTvM25f3CD8EBZkxsr77uRTye288jtuGU
	 cXI1jzJx9sRb+34suXwKWc+FSzrZZblAAqJPHhnfahbLJgqzZCd0qCwHoyZOqJbMuJ
	 /zFqsrvTQxoKOI4OSZ/1L7u7VjUX0tJUPNulTA/Psh8nD7Dtg7IV334AUCh+wu1Zol
	 6x9x7yfVlH/TMsgMuBRO4NoHu0g3azbVgmQwr+vdooxBVUAMV1wXsIamNkKzfvHPK3
	 sH5btt5xI6Fm+SaI05OTmKmqU8jYadXP59DMxdMy7y+t+acxLp7+N3Qg0tJsssYWV/
	 ih8NHgNsyiFlg==
Date: Fri, 11 Dec 2026 22:22:38 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Srirangan Madhavan <smadhavan@nvidia.com>
Cc: Alison Schofield <alison.schofield@intel.com>, Bjorn Helgaas
 <bhelgaas@google.com>, Dave Jiang <dave.jiang@intel.com>, Davidlohr Bueso
 <dave@stgolabs.net>, Ira Weiny <iweiny@kernel.org>, Vishal Verma
 <vishal.l.verma@intel.com>, linux-cxl@vger.kernel.org,
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, Li Ming
 <ming.li@zohomail.com>, Joshua Machauer <machaujo@amazon.de>, Alex
 Williamson <alex.williamson@redhat.com>, vsethi@nvidia.com,
 alwilliamson@nvidia.com, Sai Yashwanth Reddy Kancherla
 <skancherla@nvidia.com>, Vishal Aslot <vaslot@nvidia.com>, Manish Honap
 <mhonap@nvidia.com>, Jiandi An <jan@nvidia.com>, Richard Cheng
 <icheng@nvidia.com>, linux-tegra@vger.kernel.org, Alejandro Lucero Palau
 <alejandro.lucero-palau@amd.com>
Subject: Re: [PATCH v18 07/19] cxl: Share HDM decoder register unpacking
Message-ID: <20261211222238.1e71024f@jic23-hlaptop>
In-Reply-To: <20261205041453.3946529-8-smadhavan@nvidia.com>
References: <20261205041453.3946529-1-smadhavan@nvidia.com>
	<20261205041453.3946529-8-smadhavan@nvidia.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Sat,  5 Dec 2026 04:14:41 +0000
Srirangan Madhavan <smadhavan@nvidia.com> wrote:

> Factor common HDM register parsing into cxl_hdm_unpack_decoder().
> Validate range and interleave parameters in locals before publishing the
> decoder configuration, including enable and lock flags. Reject nonzero
> ranges whose end overflows the address space while preserving the
> zero-size range representation.
> 
> Read decoder base and size registers low then high through a shared
> helper used by enumeration and the reset snapshot.
> 
> Read switch target lists and endpoint DPA skip in their respective
> branches of init_hdm_decoder().
> 
> Preserve the decoder ID allocated by cxl_decoder_init() when publishing
> the parsed configuration.
> 
> Signed-off-by: Srirangan Madhavan <smadhavan@nvidia.com>
> Reviewed-by: Richard Cheng <icheng@nvidia.com>
> Reviewed-by: Dave Jiang <dave.jiang@intel.com>
> 
A couple of minor things inline. For the enum one, I don't have a good
answer, but thought I'd raise it as a possible area for others to think
about.

> diff --git a/drivers/cxl/core/hdm_regs.c b/drivers/cxl/core/hdm_regs.c
> index 53d2f236e49c..cc5d77c4abf5 100644
> --- a/drivers/cxl/core/hdm_regs.c
> +++ b/drivers/cxl/core/hdm_regs.c
> @@ -116,3 +116,77 @@ void cxl_commit_start_switch(const struct cxl_decoder_config *config,
>  	writel(ctrl, hdm + CXL_HDM_DECODER0_CTRL_OFFSET(id));
>  }
>  EXPORT_SYMBOL_FOR_MODULES(cxl_commit_start_switch, "cxl_core");
> +
> +int cxl_hdm_unpack_decoder(struct cxl_decoder_config *config, int id,
> +			   u32 ctrl, u64 base, u64 size)
> +{
> +	bool committed = FIELD_GET(CXL_HDM_DECODER0_CTRL_COMMITTED, ctrl);
> +	enum cxl_decoder_type target_type = 0;

Setting an enum explicitly to 0 isn't pretty.  Previously it happened
but implicitly.  Particularly when that isn't
a value that the enum can take.

I don't have a good answer though.  If we added an enum for 'not set'
though it would kind of imply anything should rely on that value.
I'm not sure we ever clear the decoder on uncommit, so it's not like
it returns to this value when 'not set again'.


> +	int interleave_granularity;
> +	unsigned long flags = 0;
> +	struct range hpa_range;
> +	int interleave_ways;
> +	u64 end;
> +	int rc;
> +
> +	if (!committed)
> +		size = 0;
> +	if (base == U64_MAX || size == U64_MAX)
> +		return -ENXIO;
> +	/* A zero-size decoder maps no HPA; its range is empty at @base. */
> +	end = base - 1;
> +	if (size && check_add_overflow(base, size - 1, &end))
> +		return -ENXIO;
> +
> +	hpa_range = (struct range) {
> +		.start = base,
> +		.end = end,
> +	};

Just do this along with everything else in config below.

> +
> +	if (committed) {
> +		flags |= CXL_DECODER_F_ENABLE;
> +		if (ctrl & CXL_HDM_DECODER0_CTRL_LOCK)
> +			flags |= CXL_DECODER_F_LOCK;

Add a blank line here to separate setting up flags from the next bit,

> +		if (FIELD_GET(CXL_HDM_DECODER0_CTRL_HOSTONLY, ctrl))
> +			target_type = CXL_DECODER_HOSTONLYMEM;
> +		else
> +			target_type = CXL_DECODER_DEVMEM;
> +	}
> +
> +	rc = eiw_to_ways(FIELD_GET(CXL_HDM_DECODER0_CTRL_IW_MASK, ctrl),
> +			 &interleave_ways);
> +	if (rc)
> +		return rc;
> +	rc = eig_to_granularity(FIELD_GET(CXL_HDM_DECODER0_CTRL_IG_MASK, ctrl),
> +				&interleave_granularity);
> +	if (rc)
> +		return rc;
> +
> +	*config = (struct cxl_decoder_config) {
> +		.id = id,
> +		.hpa_range = hpa_range,

		.hpa_range = {
			.start = base,
			.end = end,
		},

> +		.interleave_ways = interleave_ways,
> +		.interleave_granularity = interleave_granularity,
> +		.target_type = target_type,
> +		.flags = flags,
> +	};
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL_FOR_MODULES(cxl_hdm_unpack_decoder, "cxl_core");
> +
> +int cxl_hdm_read_decoder(struct cxl_decoder_config *config, void __iomem *hdm,
> +			 int id, u32 ctrl)
> +{
> +	u64 lo, hi, base, size;
> +
> +	lo = readl(hdm + CXL_HDM_DECODER0_BASE_LOW_OFFSET(id));
> +	hi = readl(hdm + CXL_HDM_DECODER0_BASE_HIGH_OFFSET(id));
> +	base = (hi << 32) | lo;
> +	lo = readl(hdm + CXL_HDM_DECODER0_SIZE_LOW_OFFSET(id));
> +	hi = readl(hdm + CXL_HDM_DECODER0_SIZE_HIGH_OFFSET(id));
> +	size = (hi << 32) | lo;
> +
> +	return cxl_hdm_unpack_decoder(config, id, ctrl, base, size);
> +}
> +EXPORT_SYMBOL_FOR_MODULES(cxl_hdm_read_decoder, "cxl_core");

