Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797030830;
	b=YXv+v5LSbu7PuTJlQbR2jDo40lKswq54qlyoyx4WYWLPF6cXPXT07THkpcFISTZG5XBv
	 QOEe9qa4YAnHt5d1yDDDQ1t2GAY1dMRv2ErSmwGGmpekhlD/j4ToUgAGaLY3sp0KEdxxc
	 L/U1rN9VSKT2FJvUR9ETwWDKziqXcH2+9YfdcW902UUR7Bnvh5QWqN8nyQQagoHeUQD3K
	 b9TRHtQIFX4WYUyvu9pptmUoRI2xtPBNsb8azrTd3R3ayPS1lJHNDObnWlgdWwqQoFe/q
	 uhBPFQ9jtq/M+Q1kuLVQEtlD+pdeNdqd6/aXJ08N2HsBCDPfZSyOTB60lBA34bJcbxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030830;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OOzZdJurZNTV/eU7bloMmPni3IDIMuOV8UhOdMYf1kA=;
	b=3vfs8+SPRCrzLFQrcS+Y31W5D50lK7ZtcaeUKVmBLvCyC4Aykcpg2Hbp1cQi/AviQJjc
	 62fxqW2eeoVAaTbQxYkCVxkR0Zz0tGdAbzVhJV+K7BKq8NMHI9G8avKwNY/iuMNhPaPBV
	 8V5vtgdxEcmFnZeMDnvdHrL/cUBM9CbGddBvhEi4rUdmNKkOC5LVmf1i7dZOklNQiEL9e
	 +N1072NF0YGvNUQYcCGe57hy0HMypDjlTnxARblzDOLiya/oRwYbjEjAoC+cH0NULqtbr
	 CaMGVak0DUT9L2NTw7roX/IztAHvvD3VGYoCxBsfBxYrwsSTbydpyFIuF4UckLNRiYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BZICsm/E";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D46EC606A31A;
	Fri, 11 Dec 2026 23:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZICsm/E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A8F61F01562;
	Fri, 11 Dec 2026 23:13:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797030830;
	bh=OOzZdJurZNTV/eU7bloMmPni3IDIMuOV8UhOdMYf1kA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BZICsm/EJQxRq6W5DMUHlh3AxEntpK/W4UTXLPc5Q/nwc0h7PAp/iXehKo7YR+BMs
	 taIALv/OFajAPOm+uNXCam9Pm8WlCQ+c5jQopeI8Sso/3jbUzs5GKVisKkg9VoA+Jr
	 39vGofSw4+smi/0G+uoMSRkUXJ7AWP4mYviOCnpkUN0X8knJ3Thuzh9yOVDr4t0b8L
	 zFb0MBwzykLg0uXA3AlbDrnDbRIqr1IXyaPZnhfaOrgwAkXDcAjRZ50uhv38Fr2Cxc
	 ATeb5N4V9AuqI33EJKGLVMd7S7CVe/za/EW19TNtzH9aGjn08+Mn+4rYozm7isdUEU
	 uGtvIXl/nyYlQ==
Date: Fri, 11 Dec 2026 23:13:36 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Ahmed Tiba <ahmed.tiba@arm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Tony Luck
 <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>, Hanjun Guo
 <guohanjun@huawei.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, Shuai
 Xue <xueshuai@linux.alibaba.com>, Len Brown <lenb@kernel.org>, Saket Dumbre
 <saket.dumbre@intel.com>, Davidlohr Bueso <dave@stgolabs.net>, Dave Jiang
 <dave.jiang@intel.com>, Alison Schofield <alison.schofield@intel.com>,
 Vishal Verma <vishal.l.verma@intel.com>, Dan Williams <djbw@kernel.org>,
 Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, Mahesh J
 Salgaonkar <mahesh@linux.ibm.com>, Oliver O'Halloran <oohall@gmail.com>,
 Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, linux-kernel@vger.kernel.org,
 linux-acpi@vger.kernel.org, acpica-devel@lists.linux.dev,
 linux-cxl@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
 linux-edac@vger.kernel.org, linux-doc@vger.kernel.org,
 pawel.chmielewski@intel.com, rdunlap@infradead.org, justin.he@arm.com,
 David.Hu2@arm.com, Michael.Zhao2@arm.com, icheng@nvidia.com,
 Dmitry.Lamerov@arm.com, maciej.wieczor-retman@intel.com,
 sourabhjain@linux.ibm.com
Subject: Re: [PATCH v8 22/22] RAS: add firmware-first CPER provider
Message-ID: <20261211231336.776e20c6@jic23-hlaptop>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-22-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
	<20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-22-157aac88560b@arm.com>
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

On Thu, 03 Dec 2026 13:40:27 +0000
Ahmed Tiba <ahmed.tiba@arm.com> wrote:

> Add a firmware-first CPER provider that reuses the shared
> GHES helpers, wire it into the RAS Kconfig/Makefile and
> document it in the admin guide.
> 
> Update MAINTAINERS now that the driver exists.
> 
> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
A few things inline. + I fully agree with Bjorn that there is stuff
in here that looks like it would be better as precursor patches.

Thanks

Jonathan


> diff --git a/drivers/ras/cper-esource.c b/drivers/ras/cper-esource.c
> new file mode 100644
> index 000000000000..221b5f97e335
> --- /dev/null
> +++ b/drivers/ras/cper-esource.c
> @@ -0,0 +1,356 @@


> +static int cper_esource_init_pool(void)
> +{
> +	struct device_node *np;
> +	unsigned int count = 0;
> +	int rc = 0;
> +
> +	mutex_lock(&cper_esource_pool_lock);

guard()() and return directly on error.

> +	if (cper_esource_pool_ready)
> +		goto out_unlock;
> +
> +	for_each_compatible_node(np, NULL, "arm,ras-cper")
> +		if (of_device_is_available(np))
> +			count++;
> +
> +	rc = ghes_estatus_pool_init(count ?: 1);
> +	if (!rc)
> +		cper_esource_pool_ready = true;
> +
> +out_unlock:
> +	mutex_unlock(&cper_esource_pool_lock);
> +	return rc;
> +}
>
> +
> +static void cper_esource_ack(struct cper_esource *ctx)
> +{
> +	u32 val;
> +
> +	if (!ctx->ack.present)
> +		return;
> +
> +	val = readl(ctx->ack.addr);
> +	writel(val | BIT(0), ctx->ack.addr);

Why that bit? Probably wants a define to give it a fancy name
+ a spec reference next to that to tell us why BIT(0) is magic.

> +}

> +
> +static int cper_esource_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct cper_esource *ctx;
> +	resource_size_t status_start;
> +	size_t size;
> +	int source_id;
> +	int rc;
> +
> +	ctx = devm_kzalloc(dev, sizeof(*ctx), GFP_KERNEL);

	ctx = dev_kzalloc_obj(dev, *ctx);
Whole tree moved to this style recently.


> +	if (!ctx)
> +		return -ENOMEM;
> +
> +	ctx->dev = dev;
> +
> +	ctx->status = cper_esource_map_region(dev, 0, &size, &status_start);
> +	if (IS_ERR(ctx->status))
> +		return PTR_ERR(ctx->status);
> +
> +	if (!IS_ALIGNED(status_start, sizeof(ctx->estatus->block_status)))
> +		return dev_err_probe(dev, -EINVAL,
> +				     "status resource is not naturally aligned\n");
> +
> +	ctx->status_len = min_t(size_t, size, GHES_ESTATUS_MAX_SIZE);

Why do you need to force the type here?  min() is almost always the right choice
unless something odd is going on.

> +	if (size > ctx->status_len)
> +		dev_warn(dev, "using the first %zu bytes of the status region\n",
> +			 ctx->status_len);

Warning should probably indicate why that is bad.

> +	if (ctx->status_len < sizeof(*ctx->estatus))
> +		return dev_err_probe(dev, -EINVAL,
> +				     "status region is smaller than a CPER header\n");
> +
> +	rc = cper_esource_init_ack(ctx);
> +	if (rc)
> +		return rc;
> +
> +	rc = cper_esource_init_pool();
> +	if (rc)
> +		return rc;
> +
> +	ctx->estatus = devm_kzalloc(dev, ctx->status_len, GFP_KERNEL);
> +	if (!ctx->estatus)
> +		return -ENOMEM;
> +
> +	/* Keep source_id 0 unused so a zeroed header is never treated as valid. */
> +	source_id = ida_alloc_min(&cper_esource_source_ids, 1, GFP_KERNEL);
> +	if (source_id < 0)
> +		return source_id;
> +	if (source_id > U16_MAX) {

ida_alloc_range() and clamp it to between 1 and U16_MAX.  


> +		ida_free(&cper_esource_source_ids, source_id);
> +		return -ENOSPC;
> +	}
> +
> +	ctx->generic.header.type = ACPI_HEST_TYPE_GENERIC_ERROR;
> +	ctx->generic.header.source_id = source_id;
> +
> +	rc = devm_add_action_or_reset(dev, cper_esource_release_source_id,
> +				      ctx);
> +	if (rc)
> +		return rc;
> +
> +	ctx->generic.notify.type = ACPI_HEST_NOTIFY_EXTERNAL;
> +	ctx->generic.error_block_length = ctx->status_len;
> +
> +	ctx->irq = platform_get_irq(pdev, 0);
> +	if (ctx->irq < 0)
> +		return ctx->irq;
> +
> +	rc = devm_request_irq(dev, ctx->irq, cper_esource_irq, 0,
> +			      dev_name(dev), ctx);
> +	if (rc)
> +		return dev_err_probe(dev, rc, "failed to request interrupt\n");
> +
> +	disable_irq(ctx->irq);

IRQF_NO_AUTOEN as flag to the request and can drop this disable call.
However I would like a comment on why it is necessary to disable it before
calling cper_esource_process but you couldn't just do that before requesting
the irq.


> +	cper_esource_process(ctx);
> +	enable_irq(ctx->irq);
> +
> +	return 0;
> +}


