Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614566;
	b=0I3vhu0wwqzamLvY0X7dUc3O21Ilv6IJLxa5pcL+xO2kjplMbOAOtrlbTCbBCOoVKoky
	 /7lTJ3Fuli72sUHUi/mo+e7cs+5jXxTGtPLRJBGuW+yWrz1vetyz+NJFCwfajA7GnfmYr
	 OzrQGPnaHH/P+tToPPOSL773Dl8KNsZ009/beMmtXMWV/dGRPXIXoZv8OXOyqgQnPG1vd
	 OO9j+KCw4wfYbS0EMc3w4chk1m5mDxdqccFDcTIrYMbqvRVMbe7jFldxiv6c2K+hUBRa2
	 PqwX9VNYIY+FTZbQ2YdMNWA1zRyLeL+lW4cFkcyCsFH4EncP5EhIDAO6CIFtLhSQHFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614566;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7lnOGguq9EgialwageUXjlAct8Uwt8IGYCIU6/C2Ay4=;
	b=le7KK0VU8lrYjjNgIeA72fYHXeqoV8KOdbOAo+dTVF565yaQOkgjOC5Xkx6QEwyXtbM6
	 HtgmmK/sBUG03ITPQEigTfRj+Dd3WDM+ETp898lA8R8WlknF/tt/4Yb1xAwp8ayCffhm9
	 pxcXlefiourtr2acVnzhm8wyfZKADi2U4SbJ8Ovafh+GqWtA2dNzcT4n1NHdRaX0leTO2
	 nlRmjql65BmRdM9hR5bMRhBHF+5f64hncWmsHc0mQzewDVr4Gz23iHyn3c53yRKTz5NND
	 ZtHDyNqcR2dC/YJmiEiogpYWjBmSD416p5L9hvsTgvAFJqTFljdFue4b4lOSKT1S3xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="orfr/vqb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B1E606A32D;
	Fri, 18 Dec 2026 17:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orfr/vqb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C9CC1F000DB;
	Fri, 18 Dec 2026 17:22:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614566;
	bh=7lnOGguq9EgialwageUXjlAct8Uwt8IGYCIU6/C2Ay4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=orfr/vqbZ9g3Nrli2ugoNB9SrvL6tJvnEN4Ud3VNdiMg6ohrCYk1Hd60eqoIJKuPB
	 FXGYpfTjHbWfv64XlXhPNvWqjstqQxFM05BuECifkNtkQE5rEyB1Vcw7OtbCpy7mDe
	 jeIQAT0n+dP0FDPQomDxuFqtyUw4n3cQ5yMKSS6FOL+FWLyuUcNF5lv7mqapu7SqLk
	 xHVGbyGLS+oJlDrcgmeOfeHa9hbPvPFu3k6IBp21ZK/4/zzjYFNxPDFQobH2WgsF3x
	 vY83KKvSAjxX8MLWkZhT4wZzNEk9PEE4Kg5d7G/bz/Svplsr77CBfyejU9ZVtMhbSz
	 plZapF3/mMVeg==
Date: Fri, 18 Dec 2026 17:22:34 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Wei Huang <wei.huang2@amd.com>
Cc: <dmaengine@vger.kernel.org>, <vkoul@kernel.org>, <Frank.Li@kernel.org>,
 <shuah@kernel.org>, <nathan.lynch@amd.com>, <mario.limonciello@amd.com>,
 <Stephen.Bates@amd.com>, <tycho@kernel.org>,
 <suravee.suthikulpanit@amd.com>, <rientjes@google.com>,
 <John.Kariuki@amd.com>, <weixugc@google.com>, <bhelgaas@google.com>,
 <Shyam.Iyer@dell.com>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-pci@vger.kernel.org>
Subject: Re: [PATCH v1 09/44] dmaengine: sdxi: handle hardware error logs
Message-ID: <20261218172234.1bf7fabe@jic23-hlaptop>
In-Reply-To: <20261119202321.1734355-10-wei.huang2@amd.com>
References: <20261119202321.1734355-1-wei.huang2@amd.com>
	<20261119202321.1734355-10-wei.huang2@amd.com>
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

On Thu, 19 Nov 2026 14:22:45 -0600
Wei Huang <wei.huang2@amd.com> wrote:

> Configure the architected error log on vector zero, decode entries
> with the packing API, and report hardware failures from a threaded
> interrupt.
> 
> Co-developed-by: Nathan Lynch <nathan.lynch@amd.com>
> Signed-off-by: Nathan Lynch <nathan.lynch@amd.com>
> Signed-off-by: Wei Huang <wei.huang2@amd.com>

A comment inline on the devm_ handling of the irq. Doesn't look like
an appropriate use of that infrastructure.

> diff --git a/drivers/dma/sdxi/error.c b/drivers/dma/sdxi/error.c
> new file mode 100644
> index 000000000000..561e88d81f41
> --- /dev/null
> +++ b/drivers/dma/sdxi/error.c


> +int sdxi_error_init(struct sdxi_dev *sdxi)
> +{
> +	unsigned int size_order;
> +	u64 reg;
> +	int ret;
> +
> +	sdxi_write64(sdxi, SDXI_MMIO_ERR_CFG, 0);
> +	sdxi_write64(sdxi, SDXI_MMIO_ERR_STS,
> +		     SDXI_MMIO_ERR_STS_STS_BIT |
> +		     SDXI_MMIO_ERR_STS_OVF_BIT |
> +		     SDXI_MMIO_ERR_STS_ERR_BIT);
> +
> +	sdxi->err_log = dmam_alloc_coherent(sdxi->dev, SDXI_ERRLOG_SIZE,
> +					    &sdxi->err_log_dma, GFP_KERNEL);
> +	if (!sdxi->err_log)
> +		return -ENOMEM;
> +	memset(sdxi->err_log, 0, SDXI_ERRLOG_SIZE);

Similar to previous.  Shouldn't need zeroing again on remotely modern kernel.

> +
> +	sdxi->error_irq = sdxi->bus_ops->get_irq(sdxi, SDXI_ERROR_VECTOR);
> +	if (sdxi->error_irq < 0)
> +		return sdxi->error_irq;
> +
> +	ret = devm_request_threaded_irq(sdxi->dev, sdxi->error_irq, NULL,
> +					sdxi_error_irq_thread,
> +					IRQF_TRIGGER_NONE, "sdxi-error", sdxi);

See below. If you are going to do manual cleanup, then devm is inappropriate.

> +	if (ret)
> +		return ret;
> +
> +	sdxi_write64(sdxi, SDXI_MMIO_ERR_WRT, 0);
> +	sdxi_write64(sdxi, SDXI_MMIO_ERR_RD, 0);
> +
> +	reg = sdxi_read64(sdxi, SDXI_MMIO_ERR_CTL);
> +	FIELD_MODIFY(SDXI_MMIO_ERR_CTL_EN, &reg, 1);
> +	sdxi_write64(sdxi, SDXI_MMIO_ERR_CTL, reg);
> +
> +	size_order = ilog2(SDXI_ERRLOG_SIZE) - ilog2(SZ_4K);
> +	reg = FIELD_PREP(SDXI_MMIO_ERR_CFG_PTR,
> +			 sdxi->err_log_dma >> ilog2(SZ_4K)) |
> +	      FIELD_PREP(SDXI_MMIO_ERR_CFG_SZ, size_order) |
> +	      SDXI_MMIO_ERR_CFG_EN;
> +	sdxi_write64(sdxi, SDXI_MMIO_ERR_CFG, reg);
> +
> +	return 0;
> +}
> +
> +void sdxi_error_exit(struct sdxi_dev *sdxi)
> +{
> +	u64 reg;
> +
> +	if (!sdxi->err_log)
> +		return;
> +
> +	sdxi_write64(sdxi, SDXI_MMIO_ERR_CFG, 0);
> +
> +	reg = sdxi_read64(sdxi, SDXI_MMIO_ERR_CTL);
> +	FIELD_MODIFY(SDXI_MMIO_ERR_CTL_EN, &reg, 0);
> +	sdxi_write64(sdxi, SDXI_MMIO_ERR_CTL, reg);
> +
> +	if (sdxi->error_irq >= 0)
> +		devm_free_irq(sdxi->dev, sdxi->error_irq, sdxi);

Manual devm_free_irq() calls almost always indicate devm should not
have been used in the first place.  Or a nasty ordering problem
that needs fixing.  So why this one?

The only time I'd expect to see this is when we fail to probe
some feature that is optional and succeed the probe anyway.

> +
> +	sdxi->error_irq = -1;
> +	sdxi->err_log = NULL;
> +	sdxi->err_log_dma = 0;
> +}
