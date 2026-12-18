Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609181;
	b=ASdh0J2CXg811JjZQ7ZPVFQgPnyXzcDtQYMZacq7Gr42xcosEOgDRT9pXrXrLIKDzQXR
	 Y7uYXEorerzs7n6DBuocH/MHIKwoTeumk9xoyymDMtzuopnuSv1azGfhHs/doMyShHcZw
	 Osljb7iBza66N9SZ+WGXrA4RNlCBqRDjgjNBhXUfOA+gqk2mbufOam6Hg1W6I4UoMv/gw
	 EsMqf608q3L8/DmswDHA41eWL4tqGyr247xAooxKwHUnjjDlSBfQ/8l9EIgQAg3mnT1Df
	 aQyfUfKJ3XQOSkulHofNpSGI9pBRZQghn0GGJks8g3+O2U1UQr7iIcNGjrkHk+PWBTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609181;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nzWdhB7XsgC6IwLWFrogmMQsoaufdt//5XSu/DDtM/Y=;
	b=bwXOVCMHhr95kGf7086FR+PF9Y875dWz23YsSLWJybpqi8c93Mkj/mEA+FJvhOJWxsiW
	 NDK1B2vPCvblbJat5laqzIhH7oT8M/hTTI7HYMUKnEKxpsJ6zLir66dmj7y2ofGOxthqG
	 Nz93iUi6Of6wBWaG47ZmqPh7trxQoxhFsKkN8QBP+Le0ymIDPBIwPtd3y/K87zwCQZ3G9
	 eLqcYIf7Bt3wfXnCbFCg863C3cDVur+b1/m1wadkF+wC/Y+hv/PaebydcE/LtksHruqIj
	 BAdLPm4nZrQxXln8ReIACk2H9rTO2uV53xCSDh2lwGJ/pHzsSI1ZFo7+CMrYpUEy0Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGyQCvWO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E8F9606A32F;
	Fri, 18 Dec 2026 15:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGyQCvWO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93E211F00AED;
	Fri, 18 Dec 2026 15:52:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609181;
	bh=nzWdhB7XsgC6IwLWFrogmMQsoaufdt//5XSu/DDtM/Y=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=oGyQCvWOTEupptGSJsyZMyWdDqCAyPrpfv92ExvZ8R7X3Sy8wAsixR7Jh82UyU41S
	 cTFSl4yGkdnZ8PLLyBWAVfxDqj8ECvxYK0QVrCAVzCyY2mHiPooVMGVOGsuwK5Ij1X
	 V4ZC5Inv8TkIGuqB0Mo0uTdYKbrY7sW+YD8qW+4hI8LoG/N9OA7oIUInI85kLqSPWo
	 nrGekC+LL6y6CMulPuc+xa4NwY3CUOh25a42PpyoyydcEXM+PrnWMiNhnSZdqXOCHD
	 fE9F5Gj9zJWdX/kpjrrt0/1LdWyJ2Xe12diWjyb6skijP5W2LtE1tWVDSlxrCMdG2k
	 WMgTwporc4nMA==
Date: Fri, 18 Dec 2026 15:52:48 +0000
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
Subject: Re: [PATCH v4 11/25] dmaengine: sdxi: Start functions on probe,
 stop on remove
Message-ID: <20261218155248.1893089b@jic23-hlaptop>
In-Reply-To: <20261103-sdxi-base-v4-11-3668ccc7aab8@amd.com>
References: <20261103-sdxi-base-v4-0-3668ccc7aab8@amd.com>
	<20261103-sdxi-base-v4-11-3668ccc7aab8@amd.com>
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

On Tue, 03 Nov 2026 20:49:52 -0600
Nathan Lynch via B4 Relay <devnull+nathan.lynch.amd.com@kernel.org> wrote:

> From: Nathan Lynch <nathan.lynch@amd.com>
> 
> Activate the function after administrative context setup, polling for
> GSV_ACTIVE or GSV_ERROR with a one-second timeout. Stop the function during
> PCI removal.
> 
> Co-developed-by: Wei Huang <wei.huang2@amd.com>
> Signed-off-by: Wei Huang <wei.huang2@amd.com>
> Signed-off-by: Nathan Lynch <nathan.lynch@amd.com>

A couple of comments inline.  Biggest one is I don't like mixing
of devm and non devm cleanup.  I think you are fine here with ordering
but to find that out I had to go check earlier patches to make sure
this start was last call on setup path and there weren't devm_ calls
after it.   Use devm_add_action_or_reset() and no need for a reviewer
to do that.

Jonathan
 

> ---
>  drivers/dma/sdxi/device.c | 53 ++++++++++++++++++++++++++++++++++++++++++++++-
>  drivers/dma/sdxi/pci.c    |  1 +
>  drivers/dma/sdxi/sdxi.h   |  1 +
>  3 files changed, 54 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/dma/sdxi/device.c b/drivers/dma/sdxi/device.c
> index f9787d7190d4..d5a5b8d43391 100644
> --- a/drivers/dma/sdxi/device.c
> +++ b/drivers/dma/sdxi/device.c
> @@ -212,6 +212,36 @@ static int sdxi_dev_stop(struct sdxi_dev *sdxi)
>  	return sdxi->bus_ops->reset ? sdxi->bus_ops->reset(sdxi) : -EIO;
>  }
>  
> +/*
> + * Activate a stopped function. GSRV_ACTIVE takes it through the
> + * transient GSV_INIT state to GSV_ACTIVE or GSV_ERROR. See SDXI 1.0
> + * 4.1.8.9.
> + */
> +static int sdxi_dev_start(struct sdxi_dev *sdxi)
> +{
> +	const unsigned long settled = BIT(SDXI_GSV_ACTIVE) | BIT(SDXI_GSV_ERROR);
> +	enum sdxi_fn_gsv gsv = sdxi_dev_gsv(sdxi);
> +
> +	if (gsv != SDXI_GSV_STOP) {
> +		dev_err(sdxi->dev,
> +			"start: MMIO_STS0.fn_gsv = %#x (%s) on entry\n",
> +			gsv, gsv_str(gsv));
> +		return -EBUSY;
> +	}
> +
> +	sdxi_write_fn_gsr(sdxi, SDXI_GSRV_ACTIVE);
> +
> +	if (sdxi_dev_gsv_poll(sdxi, gsv, BIT(gsv) & settled) ||
> +	    gsv != SDXI_GSV_ACTIVE) {
> +		dev_err(sdxi->dev,
> +			"start: MMIO_STS0.fn_gsv = %#x (%s) after activate\n",
> +			gsv, gsv_str(gsv));
> +		return -EIO;
> +	}
> +
> +	return 0;
> +}
> +
>  /* Stop the function and discard inherited MMIO configuration. */
>  static int sdxi_fn_prepare(struct sdxi_dev *sdxi)
>  {
> @@ -361,7 +391,20 @@ static int sdxi_fn_activate(struct sdxi_dev *sdxi)
>  	if (err)
>  		return err;
>  
> -	return 0;
> +	/*
> +	 * SDXI 1.0 4.1.8.9: Set MMIO_CTL0.fn_gsr to GSRV_ACTIVE and
> +	 * wait for MMIO_STS0.fn_gsv to reach GSV_ACTIVE or GSV_ERROR.
> +	 *
> +	 * We haven't queued any descriptors to the admin context at
> +	 * this point, so the admin context jump start (SDXI 1.0
> +	 * 4.1.8.10.b) is accomplished later when other
> +	 * code starts client contexts.
> +	 */
> +	err = sdxi_dev_start(sdxi);
> +	if (err)
> +		sdxi_dev_stop(sdxi);

I'd keep sdxi_dev_start() side effect free on error by moving the call
into sxi_dev_start().

> +
> +	return err;
>  }
>  
>  static int sdxi_device_init(struct sdxi_dev *sdxi)
> @@ -407,6 +450,14 @@ int sdxi_register(struct device *dev, const struct sdxi_bus_ops *ops)
>  }
>  EXPORT_SYMBOL_NS_GPL(sdxi_register, "SDXI");
>  
> +void sdxi_unregister(struct device *dev)
> +{
> +	struct sdxi_dev *sdxi = dev_get_drvdata(dev);
> +
> +	sdxi_dev_stop(sdxi);
> +}
> +EXPORT_SYMBOL_NS_GPL(sdxi_unregister, "SDXI");
> +
>  MODULE_AUTHOR("Wei Huang");
>  MODULE_AUTHOR("Nathan Lynch");
>  MODULE_DESCRIPTION("SDXI core");
> diff --git a/drivers/dma/sdxi/pci.c b/drivers/dma/sdxi/pci.c
> index 6a293db69199..d196ab5cf6f1 100644
> --- a/drivers/dma/sdxi/pci.c
> +++ b/drivers/dma/sdxi/pci.c
> @@ -99,6 +99,7 @@ static int sdxi_pci_probe(struct pci_dev *pdev,
>  
>  static void sdxi_pci_remove(struct pci_dev *pdev)
>  {
> +	sdxi_unregister(&pdev->dev);

The mix of devm and non devm cleanup is going to get increasingly hard
to reason about. Perhaps use a devm_add_action_or_reset() to ensure
this happens in right location to be reverse of probe ordering.
Whilst perhaps not strictly required it is easier to review if we only
need to look at things one step at a time.

>  	pci_disable_sriov(pdev);
>  }
>  
> diff --git a/drivers/dma/sdxi/sdxi.h b/drivers/dma/sdxi/sdxi.h
> index 525473029987..631a605ea62f 100644
> --- a/drivers/dma/sdxi/sdxi.h
> +++ b/drivers/dma/sdxi/sdxi.h
> @@ -68,6 +68,7 @@ struct sdxi_dev {
>  };
>  
>  int sdxi_register(struct device *dev, const struct sdxi_bus_ops *ops);
> +void sdxi_unregister(struct device *dev);
>  
>  static inline u64 sdxi_read64(const struct sdxi_dev *sdxi, enum sdxi_reg reg)
>  {
> 

