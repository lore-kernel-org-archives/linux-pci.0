Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612575;
	b=iNiuDhROODaUq8Z7GHUomTdORq3e2c1VSCM31daFu27E6CD7+XTXAAEffmVV2ZoxUJO4
	 /fNOm0HLKgmpT6J7oSE6CAY/k/FCE7NzworoNkhZHxYvukgsruwrPgtEbt94u2sB67ywJ
	 ZcJ2BKi/uDCl5k8Dynbj2ARpLrtL3TUViQQvRSiHE7cHprUq1kVXOHEEhptQRlvi6FrwW
	 2B6elHGbQ0B7ieZKtI4lzhGB8u0TwwEVtfzuPSsepoZkazvBHnyXy0Y/jxwd6roh1HPBB
	 KTJZNZ8c63XxY8fno5l+7nZwlcAQXmmv6LXit1JYb5ND+uvAHEvkQf4BEmUG95KX1Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612575;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8YS6Y0QRiYyd1Hulqetk2Ds/3V/NN0/4CAL9vVl408w=;
	b=IQVudGMrGpsP50EsAyC6YmwlgWWy+GhLBuUoMi7Fchc3qyf5S1VfziWcu4vYDWxZT5g5
	 AB7h3Bs8Xp7KGgT16lZIFEEvF4KBsGjVDX4+Da+qRQsZZmIMyD1kBVeCwgnda/RBzJy/P
	 4pcVNX2A88mHbpNwIyJYUU2G6QbGlLWhXJGMpLu63MIym5q91nz3V8C30sHHgdCnrHCIV
	 9iJtn3XsM7pZoT7JUKGObR3/8sAdejDGE1u2A5lVxI594NXQUBvm8Z35oICaRNnTKmQn8
	 fqnZ6uyTFLHQ1FAAU0FNUWt0HsmohzmWrHSW3zrbqduL3S9JasU6BGPxVyCuPez5CLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=or9CiJ1m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A786606A32D;
	Fri, 18 Dec 2026 16:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=or9CiJ1m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DE6C1F000DB;
	Fri, 18 Dec 2026 16:49:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612575;
	bh=8YS6Y0QRiYyd1Hulqetk2Ds/3V/NN0/4CAL9vVl408w=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=or9CiJ1muw68py6WsqCgguJxOOeiEeBOZqG7PjaxYfInf9O6am7v9/V9SnMq1z8sU
	 ytXjSnS+O991FdLJ8cANvWrq9ZS6vrOzsVXTsmXWMZniUcs/ZycOFRWjfhPIIAPuEo
	 CmHqwd+mgZwdKH4CkFNZ6/ky/NU0hLZefj+1J5/di3JE3qGbP/arpNUkFSc9Wqb+5T
	 25uNggsFMF42D17HKPqDLiKCp3YgtRLENO05NuSmDOXrVvXPz6ugO+iRM2i3MEZFgJ
	 cFf3R/5FUGWOif6b8MTB5SRGBGGE6XfIE5WF6YIGwnM6MYrO++DrExb7LOWfXIPPR8
	 YWELS1K21S+8A==
Date: Fri, 18 Dec 2026 16:49:24 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Wei Huang <wei.huang2@amd.com>
Cc: <dmaengine@vger.kernel.org>, <vkoul@kernel.org>, <Frank.Li@kernel.org>,
 <shuah@kernel.org>, <nathan.lynch@amd.com>, <mario.limonciello@amd.com>,
 <Stephen.Bates@amd.com>, <tycho@kernel.org>,
 <suravee.suthikulpanit@amd.com>, <rientjes@google.com>,
 <John.Kariuki@amd.com>, <weixugc@google.com>, <bhelgaas@google.com>,
 <Shyam.Iyer@dell.com>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-pci@vger.kernel.org>
Subject: Re: [PATCH v1 05/44] dmaengine: sdxi: support timeout-aware
 completion waits
Message-ID: <20261218164924.65b8da79@jic23-hlaptop>
In-Reply-To: <20261119202321.1734355-6-wei.huang2@amd.com>
References: <20261119202321.1734355-1-wei.huang2@amd.com>
	<20261119202321.1734355-6-wei.huang2@amd.com>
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

On Thu, 19 Nov 2026 14:22:41 -0600
Wei Huang <wei.huang2@amd.com> wrote:

> Extend the completion status block API with interruptible and
> non-interruptible timeout waits and raw flag access. These extensions
> will be used by the descriptor submission code added later. In the
> meanhile, keep existing CQ ownership and simple completion mode
> unchanged.
> 
> Co-developed-by: Nathan Lynch <nathan.lynch@amd.com>
> Signed-off-by: Nathan Lynch <nathan.lynch@amd.com>
> Signed-off-by: Wei Huang <wei.huang2@amd.com>
> ---
>  drivers/dma/sdxi/completion.c | 37 ++++++++++++++++++++++++++++-------
>  drivers/dma/sdxi/completion.h |  4 ++++
>  2 files changed, 34 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/dma/sdxi/completion.c b/drivers/dma/sdxi/completion.c
> index dacd1cac6303..555a24c31341 100644
> --- a/drivers/dma/sdxi/completion.c
> +++ b/drivers/dma/sdxi/completion.c
> @@ -7,8 +7,10 @@
>  #include <kunit/visibility.h>
>  #include <linux/bitfield.h>
>  #include <linux/bitmap.h>
> +#include <linux/delay.h>
>  #include <linux/dma-mapping.h>
> -#include <linux/iopoll.h>
> +#include <linux/jiffies.h>
> +#include <linux/sched/signal.h>
>  #include <linux/slab.h>
>  #include <linux/spinlock.h>
>  #include <linux/wait.h>
> @@ -176,14 +178,35 @@ enum sdxi_completion_state sdxi_cst_blk_check(const struct sdxi_cst_blk *cst)
>  
>  int sdxi_cst_blk_poll(const struct sdxi_cst_blk *cst)
>  {
> +	return sdxi_cst_blk_wait_timeout(cst, USEC_PER_SEC / USEC_PER_MSEC,
> +					 false);
> +}

I'd flip the order of these two as not good to have the first function calling
the one defined after it and there seems be little necessity for that.


> +
> +int sdxi_cst_blk_wait_timeout(const struct sdxi_cst_blk *cst,
> +			      unsigned int timeout_ms, bool interruptible)
> +{
> +	unsigned long deadline = 0;
>  	enum sdxi_completion_state state;
> -	int ret;
>  
> -	ret = read_poll_timeout(sdxi_cst_blk_check, state,
> -				state != SDXI_COMPLETION_PENDING,
> -				10, USEC_PER_SEC, false, cst);
> -	if (ret)
> -		return ret;		/* -ETIMEDOUT */
> +	if (timeout_ms)
> +		deadline = jiffies + msecs_to_jiffies(timeout_ms);
> +
> +	for (;;) {
> +		state = sdxi_cst_blk_check(cst);
> +		if (state != SDXI_COMPLETION_PENDING)
> +			break;
> +		if (interruptible && signal_pending(current))
> +			return -ERESTARTSYS;
> +		if (timeout_ms && time_after(jiffies, deadline))
> +			return -ETIMEDOUT;
> +		usleep_range(50, 200);

I'd use fsleep() as then don't need to worry about slack given.

> +	}
>  
>  	return state == SDXI_COMPLETION_ERROR ? -EIO : 0;
>  }
> +
> +u32 sdxi_cst_blk_flags(const struct sdxi_cst_blk *cst)
> +{
> +	dma_rmb();
> +	return le32_to_cpu(READ_ONCE(cst->flags));
> +}
> diff --git a/drivers/dma/sdxi/completion.h b/drivers/dma/sdxi/completion.h
> index 18c89701d1d6..9a7a0838bb3d 100644
> --- a/drivers/dma/sdxi/completion.h
> +++ b/drivers/dma/sdxi/completion.h
> @@ -47,6 +47,10 @@ static inline void sdxi_cst_blk_init(struct sdxi_cst_blk *cst)
>  }
>  
>  int __must_check sdxi_cst_blk_poll(const struct sdxi_cst_blk *cst);
> +int __must_check sdxi_cst_blk_wait_timeout(const struct sdxi_cst_blk *cst,
> +					   unsigned int timeout_ms,
> +					   bool interruptible);
>  enum sdxi_completion_state sdxi_cst_blk_check(const struct sdxi_cst_blk *cst);
> +u32 sdxi_cst_blk_flags(const struct sdxi_cst_blk *cst);
>  
>  #endif /* DMA_SDXI_COMPLETION_H */

