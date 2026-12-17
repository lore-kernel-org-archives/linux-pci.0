Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524864;
	b=kiPaT+fsNTAKL8Y/ZaGLEXrMkGnHks03E09pMZGmZKAcUXqHCJEkPQ18i5jW2VLuW6mi
	 SlM5Mf3+PVh7KkU9Y7a6aMzg3YCZeEjopsggMik75VBXc2OSjnYIeT2wYvpWweoJjks9w
	 stZBT9oasW8/GoDNdLvNeOlWVoCMr7cd/o8Lo3nKp+7XqgTd8LuLCDvc17X4DF4nI0yUR
	 nm6lBnwg6Ae9X6XzJs5Y4hU2869nDEu7kxC1aL7L2fxrXMPD6QeBFJuz/N4MX7ndGey35
	 2roM1etqH/KuM97E5VT+BvgkZ++nCSxmpXY9gWVA23Sbg7jdRWI5GD2BHQIacrnyTSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524864;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6UAtOsEzwsJIgkHVOErvqSUBmTYmZ63uKA/eV63pfcA=;
	b=wAS0ewufcjsen8fSAfx2a1WQUFtBtPcE3ZD0gvhA6BT7xp6YqIvuLBgAUGX4b1CzF/OY
	 AFPBcq2c6HpDvhw5XnJmEXz2mi19I5QbQZTqR/c0JNV/f+yYoEcJqpMnSLvtJtb8D7VTr
	 bE+6ETynP4hnolZ7Z4ay7IlKb5NXNd3N3Z1KRfG4u/UyzTcH/xYpppjzodGTXLQpbPHap
	 Krxgb58nWmKFT7NrjrDhVRlX0PvKCV/wyy9cejeedXJyRbLgp8BmcY3sEgdWs05SVC9XT
	 BoPtph6HcgQN3oqox2B63NLZQhBbLVG3gv6vnLuGx6ctgn5lL5AcFLGIf+qsUuCSOVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TpkXpelt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F77D606A32C;
	Thu, 17 Dec 2026 16:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TpkXpelt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7464B1F000DC;
	Thu, 17 Dec 2026 16:27:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524863;
	bh=6UAtOsEzwsJIgkHVOErvqSUBmTYmZ63uKA/eV63pfcA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=TpkXpeltDRkC5EA+iZDoTXzYVDcxordRKYHQV5CbQXP2PILLa7KdF3c80xhXG6gSe
	 AUWGwHILWdzUK8XaafU7xcYJq10zRX16IHLYK4E7ief/oul9Ur2I5BKKu729F0+WDb
	 MmZtkLGvovlP0QXRIZS80izW80ywdyd74djQleSptzJ9VD80qaVpg2WceZHYkKi+M9
	 iUX2lS5Xl8WdCvN5WyNdcaOj7bvIaKohs1nMAOs+iRj4y9eiZA+2dAMsTXCMx21b6D
	 UOrfS6BLgbdVFXcdhz53JNAkKmrsZR8WlTq3d2U/ryxSkrWcbtbJOLpKt3GqnzmAQy
	 UA4s1a8mcWiFQ==
Date: Thu, 17 Dec 2026 16:27:33 +0000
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
Subject: Re: [PATCH v4 08/25] dmaengine: sdxi: Introduce submission queue
Message-ID: <20261217162733.748dc111@jic23-hlaptop>
In-Reply-To: <20261103-sdxi-base-v4-8-3668ccc7aab8@amd.com>
References: <20261103-sdxi-base-v4-0-3668ccc7aab8@amd.com>
	<20261103-sdxi-base-v4-8-3668ccc7aab8@amd.com>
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

On Tue, 03 Nov 2026 20:49:49 -0600
Nathan Lynch via B4 Relay <devnull+nathan.lynch.amd.com@kernel.org> wrote:

> From: Nathan Lynch <nathan.lynch@amd.com>
> 
> Add the sdxi_sq (submission queue) type and APIs that act on it. The
> sq contains three control structures shared with hardware: descriptor
> ring, write index, and context status block (which contains the read
> index). Define the hardware context-status and generic descriptor
> layouts, including assertions for their sizes.
> 
> The descriptor ring requires only 64-byte alignment, so it's practical
> to implement it as a flexible array member. The write index and context
> status are small enough to place in the struct as well, so we have a
> single DMA coherent allocation to manage.
> 
> Signed-off-by: Nathan Lynch <nathan.lynch@amd.com>

Hi Nathan,

I'm either misreading this (if I am I blame jet lag) or some host side
stuff is getting exposed to the device that it shouldn't be able to see.

Jonathan

> +
>  #endif /* DMA_SDXI_HW_H */
> diff --git a/drivers/dma/sdxi/submission.h b/drivers/dma/sdxi/submission.h
> new file mode 100644
> index 000000000000..d60897a373c9
> --- /dev/null
> +++ b/drivers/dma/sdxi/submission.h
> @@ -0,0 +1,66 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/* Copyright Advanced Micro Devices, Inc. */
> +#ifndef DMA_SDXI_SUBMISSION_H
> +#define DMA_SDXI_SUBMISSION_H
> +
> +#include <linux/cache.h>
> +#include <linux/compiler_attributes.h>
> +#include <linux/dma-mapping.h>
> +#include <linux/overflow.h>
> +#include <linux/types.h>
> +
> +#include "hw.h"
> +#include "sdxi.h"
> +
> +/*
> + * Submission queue: one DMA-coherent allocation holding the
> + * descriptor ring, write index, and context status (which includes
> + * the read index). cxt_sts gets its own cache line to avoid sharing
> + * with write_index.

I'm a little confused by this.  Are that first set actually things we want
to expose to the device?   Superficially means we are trusting the device
a lot more than we need to.

> + */
> +struct sdxi_sq {
> +	dma_addr_t handle;
> +	void __iomem *doorbell;
> +	__le64 write_index;

This you call out as visible to device.

> +	u32 count;
> +	struct sdxi_cxt_sts cxt_sts ____cacheline_aligned;

and this

> +	struct sdxi_desc ring[] __counted_by(count);

and this, so what about the rest? handle in particular bothers me give
it is used to find the various DMA buffers.

> +};
> +
> +static inline struct sdxi_sq *sdxi_sq_alloc(struct sdxi_dev *sdxi, unsigned int count)
> +{
> +	dma_addr_t handle;
> +	struct sdxi_sq *sq;
> +	size_t sz = struct_size(sq, ring, count);
> +
> +	sq = dma_alloc_coherent(sdxi->dev, sz, &handle, GFP_KERNEL);
> +	if (!sq)
> +		return NULL;
> +
> +	sq->count = count;
> +	sq->handle = handle;
> +	return sq;
> +}
> +
> +static inline void sdxi_sq_free(struct sdxi_dev *sdxi, struct sdxi_sq *sq)
> +{
> +	dma_free_coherent(sdxi->dev, struct_size(sq, ring, sq->count), sq,
> +			  sq->handle);
> +}
> +
> +static inline dma_addr_t sdxi_sq_ring_dma(const struct sdxi_sq *sq)
> +{
> +	return sq->handle + struct_offset(sq, ring);
> +}
> +
> +static inline dma_addr_t sdxi_sq_write_index_dma(const struct sdxi_sq *sq)
> +{
> +	return sq->handle + struct_offset(sq, write_index);
> +}
> +
> +static inline dma_addr_t sdxi_sq_cxt_sts_dma(const struct sdxi_sq *sq)
> +{
> +	return sq->handle + struct_offset(sq, cxt_sts);
> +}
> +
> +#endif /* DMA_SDXI_SUBMISSION_H */
> 

