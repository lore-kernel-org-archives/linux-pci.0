Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523913;
	b=LBoMPXlrSeE0ozPBLc3L7iri9uvg9mMPykhQhvEVyEfFVvy6xcm89YOLTGJU0ckTbC7x
	 ITqNFUFLlSOWBJQbpdjgguTCwYkeI78Dvfl2yhqxYZrV5GLp5p8CsYhPzPxi/6mOO6zpa
	 fGxaD7kusELKAVEPkfTTCheIjNT8ZXNj0ZPrhZJ+zoy7f5hYaEKpoE6XmihDJjSPRhaFV
	 wd/BhGIXoHrV7YR7Q22lLRvFCQ3d9DFABJYi9hoU8Tr5Bg8+o8qpH2IeVY4IdL5AoJgt8
	 gMVFDRL/NC4PXQX3tjD+i6LsRdNi1eUGjB5iBYrXXBvneo9XL9NvPj/FEcj03Y7Ymlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523913;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gUizLZSgvMDTjEw26BTOfG/C+Dk8sYTnM4htkOiTIS0=;
	b=xTKqAo9sb+NnGMSiN+OzLELePR6rcYXUeL17kM3tIO9kxwMmE0KtkR7GkPGVNs7CbSdW
	 pcna04WJURZ/1A2vuxsUnDtV+JrslnOZ1yLfbOS1xovMD2HHIciFvGKCepWF25FIxn51C
	 kVqBeSBy/ZydOvo1N/qtjxoMwfKjCDTpcli5cTBL7yWC3EAypfJQ3M3U85e2TWXfTh3VF
	 Rut7bWdDQP0UlQ54Ud1ofb7FkL4kc/71ozqVhE3e4S/CAqIcHvOLf9gj6Gku31lXR6OQu
	 NCBtdkkdHpmDKgvS3mTgj4ZIEE+5IXoUeHv2as8F5IhCfzziyI5gk78i1BuzFF3PVKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l5mNlvwh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60528606A31D;
	Thu, 17 Dec 2026 16:11:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l5mNlvwh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 749741F0181D;
	Thu, 17 Dec 2026 16:11:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797523913;
	bh=gUizLZSgvMDTjEw26BTOfG/C+Dk8sYTnM4htkOiTIS0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=l5mNlvwhFBl+YP3htLBQ0NAuEauZ+b808xG7FAcw/T3wwMs4KT5bErTjK2cPY8zxk
	 GeFhMSx4QRsre431fQm67KYeTLo6t7AVolXskM+vTywXvQMBxW8BEvIPvCG9Q0SHtg
	 FjKcJaSn5cVg6fF9bM47LFI1cY3YCc9P3EWN421+/STXdgk3/6Y3ygzGnkSExImMvP
	 kU9P9obz8otz+Y/socoXXtl+c+eHrKQ0i8R04E25CpKsw/zA6qE/8zL66MFGahLWOF
	 TR3H59hyuQaOWdQHCbcx0bu5YqvPdD59V8wR+qkEoApQ/KGe/ppRDwJV4igTW0wGLB
	 KdP50gWEuRKtA==
Date: Thu, 17 Dec 2026 16:11:41 +0000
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
Subject: Re: [PATCH v4 05/25] dmaengine: sdxi: Feature discovery and initial
 configuration
Message-ID: <20261217161141.0e020f40@jic23-hlaptop>
In-Reply-To: <20261103-sdxi-base-v4-5-3668ccc7aab8@amd.com>
References: <20261103-sdxi-base-v4-0-3668ccc7aab8@amd.com>
	<20261103-sdxi-base-v4-5-3668ccc7aab8@amd.com>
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

On Tue, 03 Nov 2026 20:49:46 -0600
Nathan Lynch via B4 Relay <devnull+nathan.lynch.amd.com@kernel.org> wrote:

> From: Nathan Lynch <nathan.lynch@amd.com>
> 
> Discover the stopped function's version, doorbell stride, supported
> operation groups, and context and buffer limits. Apply the driver
> configuration to MMIO_CTL2 after function preparation has removed
> inherited state.
> 
> Add capability fields and device bookkeeping. Report the SDXI version implemented by the function.
> 
> Co-developed-by: Wei Huang <wei.huang2@amd.com>
> Signed-off-by: Wei Huang <wei.huang2@amd.com>
> Signed-off-by: Nathan Lynch <nathan.lynch@amd.com>
One superficial thing.

> ---
>  drivers/dma/sdxi/device.c | 47 ++++++++++++++++++++++++++++++++++++++++++++++-
>  drivers/dma/sdxi/mmio.h   | 13 +++++++++++++
>  drivers/dma/sdxi/sdxi.h   |  6 ++++++
>  3 files changed, 65 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/dma/sdxi/device.c b/drivers/dma/sdxi/device.c
> index 23a75beb6912..c03af5833414 100644
> --- a/drivers/dma/sdxi/device.c
> +++ b/drivers/dma/sdxi/device.c

> +/*
> + * See SDXI 1.0 4.1.8 Activation of the SDXI Function by Software.
> + */
> +static int sdxi_fn_activate(struct sdxi_dev *sdxi)
> +{
> +	u64 version, cap0, cap1, ctl2;
> +
> +	version = sdxi_read64(sdxi, SDXI_MMIO_VERSION);
> +	dev_info(sdxi->dev, "SDXI %llu.%llu device found\n",
> +		  FIELD_GET(SDXI_MMIO_VERSION_MAJOR, version),
> +		  FIELD_GET(SDXI_MMIO_VERSION_MINOR, version));
> +
> +	/* Read capabilities and features. */
> +	cap0 = sdxi_read64(sdxi, SDXI_MMIO_CAP0);
> +	sdxi->db_stride = SZ_4K;
> +	sdxi->db_stride *= 1U << FIELD_GET(SDXI_MMIO_CAP0_DB_STRIDE, cap0);
> +
> +	cap1 = sdxi_read64(sdxi, SDXI_MMIO_CAP1);
> +	sdxi->op_grp_cap = FIELD_GET(SDXI_MMIO_CAP1_OPB_000_CAP, cap1);
> +	sdxi->max_buffer = FIELD_GET(SDXI_MMIO_CAP1_MAX_BUFFER, cap1);
> +	dma_set_max_seg_size(sdxi->dev,
> +			     min((u64)SZ_2M << sdxi->max_buffer, U32_MAX));
> +	sdxi->max_cxtid = FIELD_GET(SDXI_MMIO_CAP1_MAX_CXT, cap1);
> +
> +	/* Apply our configuration. */
> +	ctl2 = FIELD_PREP(SDXI_MMIO_CTL2_MAX_CXT, sdxi->max_cxtid);
> +	ctl2 |= FIELD_PREP(SDXI_MMIO_CTL2_MAX_BUFFER,
> +			   sdxi->max_buffer);
Easily fits on one line. If this is churn reduction for some future
patch then this fine, otherwise check series one more time for places you
can avoid unnecessary wrapping. I'm not sure if dmaengine subsystem folk are
happy with greater than 80 for occasional readability reasons. If they
are then there are lots of places that may be useful.

Jonathan


> +	ctl2 |= FIELD_PREP(SDXI_MMIO_CTL2_MAX_AKEY_SZ,
> +			   FIELD_GET(SDXI_MMIO_CAP1_MAX_AKEY_SZ, cap1));
> +	ctl2 |= FIELD_PREP(SDXI_MMIO_CTL2_OPB_000_AVL,
> +			   FIELD_GET(SDXI_MMIO_CAP1_OPB_000_CAP, cap1));
> +	sdxi_write64(sdxi, SDXI_MMIO_CTL2, ctl2);
> +
> +	return 0;
> +}
> +









































