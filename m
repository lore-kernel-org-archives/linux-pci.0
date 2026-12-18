Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614152;
	b=o2O+x/wph9xLAuG7KvLH0UfYqMVoGWJ/85zlS4V6NPouBI9fGlxZ4M5P7B2Tue0CxpTk
	 7qId4egmwBeOTfeEl+n2IvUoRU+hI0HK2hYnlsV3dE+IGodYz3puSjl96wgVv8UTPdr8S
	 jyjULDPkwjdRollsx6HE/hsfaclMWBZ0TlxOe88S3BCpU4bd8BmhAi11hPu+KCKlaCyDE
	 wPgzl7tBz0elyzL7apY44rGIgb1BFNtbH/whYGi5z7ehLGRb2R+qv6VyCFwlmC+XmB10X
	 E3nwnYcEEc8XqCo2qggxOtqZDUKHPEIAp/HkUG850eSCyTpz/QuvMkVjjYhRacFCAtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614152;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nnEYjtlRbtpV1NSe3aWD/+p5YVpHYgstsarMCKxTIBk=;
	b=cTjB2JN3OmmxHLjSAuyJTu/UybWUBvYA88Dpzzuc4nMoAkXljtaCMCsEpXR2B3jEdjjT
	 y7ZKOEqlvVHvv3TEp90EyH5W/gND/bxvowexHiAS3D04dAUpvex/PCDoleFAWAnDhBwkq
	 iCJZpcl5sHKkhdnc2s9J8FhijeWKsv7/3Wk7qlWJZMJT9859GytPOM/WkxsEDMDw33Gkt
	 1RkaWr4IV/p8p/pgOq7SLT613AqpHiS/33XPT9+Rm61WaCroSE6IThMfaEDvxpRqnmz0+
	 jgNrxD7p/OMHgoTMvQ2qOnRaL5Uq7I/KcipR9nVLBwfGxnSmOL/G0GjBsGcGTzPQlnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8lcm9DS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C9F606A32D;
	Fri, 18 Dec 2026 17:15:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8lcm9DS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F4401F000DB;
	Fri, 18 Dec 2026 17:15:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614152;
	bh=nnEYjtlRbtpV1NSe3aWD/+p5YVpHYgstsarMCKxTIBk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Q8lcm9DSGn1eek4B2b8esEDrFfo56UzWbJdSl7E1XQ5hXc2YxvEcuHdXDyGHwdXPH
	 lUGHzmbPWkC6iJh+y/J2VxRJx2XYgkj1pyajjjG75GahPiVaxuRDCSSZzACdDmgyGa
	 AAyGu3Apdk7uwwBKJN5lP66RKcqRxcS2e1R+V5BAmRlSZFRi2Rx8S3MtSAvvcGwig6
	 3F0u90352LO1cCCTS/ijJG8mkK5gOix9G7GtOUCE6jY755GejmhM2fCTN4SWvFi0HH
	 iaMV4rhRn/NNjACKpHDAk9/+QrPapoTK/mzMGlRaBQNrTXzdafzpFqM2ZPUU/07JVK
	 R0q7Edmv9vmrA==
Date: Fri, 18 Dec 2026 17:15:40 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Wei Huang <wei.huang2@amd.com>
Cc: <dmaengine@vger.kernel.org>, <vkoul@kernel.org>, <Frank.Li@kernel.org>,
 <shuah@kernel.org>, <nathan.lynch@amd.com>, <mario.limonciello@amd.com>,
 <Stephen.Bates@amd.com>, <tycho@kernel.org>,
 <suravee.suthikulpanit@amd.com>, <rientjes@google.com>,
 <John.Kariuki@amd.com>, <weixugc@google.com>, <bhelgaas@google.com>,
 <Shyam.Iyer@dell.com>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-pci@vger.kernel.org>
Subject: Re: [PATCH v1 08/44] dmaengine: sdxi: add core RKey table
 management
Message-ID: <20261218171540.0b2534ff@jic23-hlaptop>
In-Reply-To: <20261119202321.1734355-9-wei.huang2@amd.com>
References: <20261119202321.1734355-1-wei.huang2@amd.com>
	<20261119202321.1734355-9-wei.huang2@amd.com>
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

On Thu, 19 Nov 2026 14:22:44 -0600
Wei Huang <wei.huang2@amd.com> wrote:

> Allocate the minimum supported function RKey table when the
> capability is present, program MMIO_RKEY, and disable the table during
> teardown. Keep userspace key operations for a later UAPI patch.
> 
> Signed-off-by: Wei Huang <wei.huang2@amd.com>

> diff --git a/drivers/dma/sdxi/device.c b/drivers/dma/sdxi/device.c
> index 9b6a89e469ad..0e7d3711ba88 100644
> --- a/drivers/dma/sdxi/device.c
> +++ b/drivers/dma/sdxi/device.c
> @@ -25,6 +25,7 @@
>  #include "context.h"
>  #include "dma.h"
>  #include "hw.h"
> +#include "keys.h"
>  #include "mmio.h"
>  #include "sdxi.h"
>  
> @@ -387,6 +388,10 @@ static int sdxi_fn_activate(struct sdxi_dev *sdxi)
>  			   FIELD_GET(SDXI_MMIO_CAP1_OPB_000_CAP, cap1));
>  	sdxi_write64(sdxi, SDXI_MMIO_CTL2, ctl2);
>  
> +	err = sdxi_keys_init(sdxi, cap1);
> +	if (err)
> +		return err;
> +
>  	/* SDXI 1.0 4.1.8.2 Context Level 2 Table Setup */
>  	sdxi->L2_table = dmam_alloc_coherent(sdxi->dev,
>  					     sizeof(*sdxi->L2_table),
> @@ -458,6 +463,7 @@ int sdxi_register(struct device *dev, const struct sdxi_bus_ops *ops)
>  	xa_init_flags(&sdxi->client_cxts, XA_FLAGS_ALLOC1);
>  	mutex_init(&sdxi->cxt_lock);
>  	mutex_init(&sdxi->admin_lock);
> +	mutex_init(&sdxi->rkey_lock);
>  	dev_set_drvdata(dev, sdxi);
>  
>  	err = sdxi->bus_ops->init(sdxi);
> @@ -476,9 +482,10 @@ void sdxi_unregister(struct device *dev)
>  {
>  	struct sdxi_dev *sdxi = dev_get_drvdata(dev);
>  
> -	/* Stop/reset is best effort if the hardware cannot be quiesced. */
> -	sdxi_dev_stop(sdxi);
> +	if (sdxi_dev_stop(sdxi))
> +		sdxi_dev_force_quiesce(sdxi);

Wrong patch? Seems unrelated to the keys stuff.

>  	sdxi_client_cxts_exit(sdxi);
> +	sdxi_keys_exit(sdxi);
>  	ida_destroy(&sdxi->vectors);
>  }
>  EXPORT_SYMBOL_NS_GPL(sdxi_unregister, "SDXI");
> diff --git a/drivers/dma/sdxi/keys.c b/drivers/dma/sdxi/keys.c
> new file mode 100644
> index 000000000000..2e25a9b806e6
> --- /dev/null
> +++ b/drivers/dma/sdxi/keys.c
> @@ -0,0 +1,70 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * SDXI key table management.
> + *
> + * Copyright Advanced Micro Devices, Inc.
> + */
> +
> +#include <linux/bitfield.h>
> +#include <linux/device/devres.h>
> +#include <linux/dma-mapping.h>
> +#include <linux/log2.h>
> +#include <linux/sizes.h>
> +#include <linux/string.h>
> +
> +#include "hw.h"
> +#include "keys.h"
> +#include "mmio.h"
> +#include "sdxi.h"
> +
> +static void sdxi_keys_release(void *data)
> +{
> +	sdxi_keys_exit(data);
> +}
> +
> +int sdxi_keys_init(struct sdxi_dev *sdxi, u64 cap1)
> +{
> +	size_t table_size;
> +	u64 reg;
> +	int ret;
> +
> +	sdxi->rkey_cap = FIELD_GET(SDXI_MMIO_CAP1_RKEY_CAP, cap1);
> +	if (!sdxi->rkey_cap)
> +		return 0;
> +
> +	sdxi->rkey_order = 0;
> +	table_size = SZ_4K << sdxi->rkey_order;
> +	sdxi->rkey_entries = table_size / sizeof(*sdxi->rkey_table);
> +
> +	sdxi->rkey_table = dmam_alloc_coherent(sdxi->dev, table_size,
> +					       &sdxi->rkey_table_dma,
> +					       GFP_KERNEL);
> +	if (!sdxi->rkey_table)
> +		return -ENOMEM;
> +	memset(sdxi->rkey_table, 0, table_size);

Already zeroed.  All the dma_alloc_xx now do so and as as result the
zalloc versions were dropped.

> +
> +	reg = FIELD_PREP(SDXI_MMIO_RKEY_PTR,
> +			 sdxi->rkey_table_dma >> ilog2(SZ_4K)) |
> +	      FIELD_PREP(SDXI_MMIO_RKEY_SZ, sdxi->rkey_order) |
> +	      SDXI_MMIO_RKEY_EN;
> +	sdxi_write64(sdxi, SDXI_MMIO_RKEY, reg);
> +
> +	ret = devm_add_action_or_reset(sdxi->dev, sdxi_keys_release, sdxi);
> +	if (ret)
> +		return ret;
> +
> +	return 0;
> +}

