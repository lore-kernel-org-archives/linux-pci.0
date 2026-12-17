Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523693;
	b=4Qbkb4vWXpHMX7jk9XSLUdJueXWaRxL1p1nduudngwMjbfsSh0eM5h7pIbAVimZc/khx
	 lgWTS/udAWAXA+vSsSYxhs/Xc8JGnwz54322i76yiDhk5uK/1CNV1vg/VWEstKeOAIeaM
	 +aGYVI5BZHXXDIblCcPPl5hZQXut0Oj5lK+HACgdSFh1pFsk/dnzpmcsg8DQ/IbWZhJqV
	 Jo8deBX1y1RxkpMjoYlDRqvffouI+mY92X65vI+fdIyX0GvOM1HrAkWEIcft082p8y7GO
	 NJ1/xg4Hme4nJPbB3ZExjqjDwJJbnU4U9b3jRrN4QZ1WfUtTLgWr1aBHJv5QufFRe4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523693;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rS7SS5cX6ymUZVS+F+8BxWbfEqK7Lx5ydS3tcEHG/VI=;
	b=MQCw/LGOQzLEntU36DO/B6MhgT2rNtybgQsiSgPwtxvX1uGB6TJEUCT/50ORwh8TB6Iu
	 B/uh3Z6F2UvHBIQq7YhNHBy/Kn1oCvc0i62HNjOBhS/XUJGpaiZQ6uuv56vB32QVLcxjT
	 HRZreivMVftqVE28ae3RqnrFqkDY7/gY6Y7c0gT9vY7cOfkx/cP3QsWpsvn/5Y8qYC/Rn
	 URKyzuVMZZEh3pOmyPWVd8AnvwO6kgkFS2q1DewOETNMWkPh94LhZSQ3HmkVuhzL4Dp3g
	 evOzXEUZkAu8bCHIVIaBc4dBqUSCSwB9cNOc/w9nCBpNSeSyD1sErccJ4Q2lPGJc8HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P2Avrdg2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 630F5606A31D;
	Thu, 17 Dec 2026 16:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P2Avrdg2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FE341F1F3D3;
	Thu, 17 Dec 2026 16:08:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797523693;
	bh=rS7SS5cX6ymUZVS+F+8BxWbfEqK7Lx5ydS3tcEHG/VI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=P2Avrdg21bD3RPvegP6tMlIPwEyCOHIKZMAVbyWNtZmbmRym4jbaF8xwqYv4U6Dyo
	 fvmgMk6AbrL6OExCM4ehw3Y7Lq92gJ0MwgKlCX+SQqHTnn2Ozy5voGI9ExS/MRs5Ua
	 W5xu+bRh4KTuRUNZScUXtf+6T03JVwiVLlKMWNOm6+bEGt/C2k1xoZNWqb99G72aRJ
	 0BWlyC4isxq3SCWW5nK086Lu1tOqROcV1Y4w3c1Nxhxg4481bSeQemvA/SgoOBdwf0
	 lQr2ycL8HhsMf8WHAhy0Al1LY4rK5Wy1PO6RLecqFkVS9JoWpx6UTbXlcLnuyqcc/+
	 j5G6M8CJKo4ug==
Date: Thu, 17 Dec 2026 16:08:00 +0000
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
Subject: Re: [PATCH v4 04/25] dmaengine: sdxi: Prepare function and sanitize
 MMIO state
Message-ID: <20261217160800.25b1e94c@jic23-hlaptop>
In-Reply-To: <20261103-sdxi-base-v4-4-3668ccc7aab8@amd.com>
References: <20261103-sdxi-base-v4-0-3668ccc7aab8@amd.com>
	<20261103-sdxi-base-v4-4-3668ccc7aab8@amd.com>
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

On Tue, 03 Nov 2026 20:49:45 -0600
Nathan Lynch via B4 Relay <devnull+nathan.lynch.amd.com@kernel.org> wrote:

> From: Nathan Lynch <nathan.lynch@amd.com>
> 
> Recover an inherited function state using bounded native stop/reset
> transitions and a PCI function reset that saves and restores PCI
> configuration. Use the locked reset API because probe and removal hold
> the device lock. If reset fails, disable bus mastering and wait
> for pending transactions as a best-effort fallback.
> 
> Disable inherited error logging before stop commands can provoke errors.
> After stopping, sanitize writable configuration in Chapter 9 order:
> preserve the function group ID, clear PASID and interrupt enables,
> restore CTL2 reset limits with operation groups disabled, discard stale
> context and supported RKey tables, and clear error-log state. Disable
> mailbox interrupts only on functions with SR-IOV mailbox support.
> 
> Keep mailbox commands and peer-owned payloads untouched. Status cleanup
> uses the specified write-one-to-clear semantics. Invoke preparation
> before feature configuration or publishing new DMA control structures.
> 
> Co-developed-by: Wei Huang <wei.huang2@amd.com>
> Signed-off-by: Wei Huang <wei.huang2@amd.com>
> Signed-off-by: Nathan Lynch <nathan.lynch@amd.com>

Just some minor comments on ways to minimise code churn on the series.

> ---
>  drivers/dma/sdxi/device.c | 271 +++++++++++++++++++++++++++++++++++++++++++++-
>  drivers/dma/sdxi/mmio.h   |  49 ++++++++-
>  drivers/dma/sdxi/pci.c    |  24 ++++
>  drivers/dma/sdxi/sdxi.h   |  20 ++++
>  4 files changed, 362 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/dma/sdxi/device.c b/drivers/dma/sdxi/device.c
> index 0974a83bb45c..23a75beb6912 100644
> --- a/drivers/dma/sdxi/device.c
> +++ b/drivers/dma/sdxi/device.c


> +
> +/* Stop the function and discard inherited MMIO configuration. */
> +static int sdxi_fn_prepare(struct sdxi_dev *sdxi)
> +{
> +	u64 cap1, ctl0, ctl2, err_cfg, rkey;
> +	int err;
> +
> +	/* Disable inherited error logging before stop can provoke an error. */
> +	err_cfg = sdxi_read64(sdxi, SDXI_MMIO_ERR_CFG);
> +	FIELD_MODIFY(SDXI_MMIO_ERR_CFG_EN, &err_cfg, 0);
> +	sdxi_write64(sdxi, SDXI_MMIO_ERR_CFG, err_cfg);
> +	err_cfg = sdxi_read64(sdxi, SDXI_MMIO_ERR_CFG);
> +	if (FIELD_GET(SDXI_MMIO_ERR_CFG_EN, err_cfg)) {
> +		dev_err(sdxi->dev, "failed to disable error logging\n");
> +		return -EIO;
I haven't checked full series, but if this is only ever going to be called
from probe it is fine to use

		return dev_err_probe(sdxi->dev, -EIO, "failed to disable error logging\n");


> +	}

>  int sdxi_register(struct device *dev, const struct sdxi_bus_ops *ops)
>  {
>  	struct sdxi_dev *sdxi;
> +	int err;
>  
>  	sdxi = devm_kzalloc(dev, sizeof(*sdxi), GFP_KERNEL);
>  	if (!sdxi)
> @@ -23,7 +288,11 @@ int sdxi_register(struct device *dev, const struct sdxi_bus_ops *ops)
>  	sdxi->bus_ops = ops;
>  	dev_set_drvdata(dev, sdxi);
>  
> -	return sdxi->bus_ops->init(sdxi);
> +	err = sdxi->bus_ops->init(sdxi);
> +	if (err)
> +		return err;
> +
> +	return sdxi_fn_prepare(sdxi);
It's fine to write patches so as to minimise churn.  Given this function
keeps getting extended, end it with

	if (err)
		return err;

	return 0;

Until the final patch in the series. That way you reduce the churn of
adding a line only to replace it in the next patch each time.

>  }
>  EXPORT_SYMBOL_NS_GPL(sdxi_register, "SDXI");

>  
> +/* SDXI 1.0 Table 9-2: MMIO_CTL0 */
> +#define SDXI_MMIO_CTL0_FN_GSR         GENMASK_ULL(1, 0)
> +#define SDXI_MMIO_CTL0_FN_PASID_VL    BIT_ULL(2)
> +#define SDXI_MMIO_CTL0_FN_ERR_INTR_EN BIT_ULL(4)
> +#define SDXI_MMIO_CTL0_FN_PASID       GENMASK_ULL(27, 8)
> +
> +/* SDXI 1.0 Table 9-4: MMIO_CTL2 */
> +#define SDXI_MMIO_CTL2_MAX_BUFFER  GENMASK_ULL(3, 0)
> +#define SDXI_MMIO_CTL2_MAX_AKEY_SZ GENMASK_ULL(15, 12)
> +#define SDXI_MMIO_CTL2_MAX_CXT     GENMASK_ULL(31, 16)
> +#define SDXI_MMIO_CTL2_OPB_000_AVL GENMASK_ULL(63, 32)
> +
> +/* SDXI 1.0 Table 9-5: MMIO_STS0 */
> +#define SDXI_MMIO_STS0_FN_GSV GENMASK_ULL(2, 0)
> +
>  /* SDXI 1.0 Table 9-7: MMIO_CAP1 */
> -#define SDXI_MMIO_CAP1_MMIO64 BIT_ULL(6)

Trivial, but always check (or ask an LLM to check) for this sort of patch
churn.  Just add the whites space in the earlier patch.

The indent forcing is a bit random though. Maybe standardize all these
different blocks rather doing it block by block based on one space
after longest name.

> +#define SDXI_MMIO_CAP1_MAX_BUFFER  GENMASK_ULL(3, 0)
> +#define SDXI_MMIO_CAP1_RKEY_CAP    BIT_ULL(4)
> +#define SDXI_MMIO_CAP1_MMIO64      BIT_ULL(6)
> +#define SDXI_MMIO_CAP1_MAX_AKEY_SZ GENMASK_ULL(15, 12)
> +#define SDXI_MMIO_CAP1_MAX_CXT     GENMASK_ULL(31, 16)


