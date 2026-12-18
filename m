Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612913;
	b=n3rZx4SJO5Taxk1cmf+7FRboeOjk84C8K4dNou2WvUEsKoC9ZvQZGq05WnBCH4OFbu+2
	 mFnWkSYXoHKfLq0KIQBDAh/Aw1IH49k80P7n+fdW8LkRoyFlxzB9xQ5zScRyWhugfW1iG
	 slhlTZa3HJBv+kK7hTHpcLoiDs3UTCGhqBgw1YpcxfkeA51eS6T9XvoSv+pQVgi08Y6tm
	 i9RKFL21jaDWd826nsEwbvg2oW1n1WJOp0lsKXRcI4/JNa0LIKO5QAzN2gfNdsSNm/u/A
	 C51ySZgwhMRxdD2Q9R2VbG8FAvAcbwoelQSujMPRFiTZ0g9Lykk8N5WMuL5ej5d6pyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612913;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9BUYgtzpKxNDqvSkU23KRG9j8js13TSbxs/53Gb28og=;
	b=m3jjSgWOLNqE5iba8LsKtvoGSC7+6hlFffTI14shi9AedE6w4lsshikrwcpKmmslg+hw
	 m2EzHT/RroHDrZlZzf4AfgIjaWkY2FXrTvlQqCwx0vpZFz8d+2ClOqZXw/O8fpmrsg4mg
	 2HGf9sboQeKvxJf9KZxz+fnbBUr2Bk3toEcmnhKDOCvbLej6pepQAtJBDJrIwxYYWtOjx
	 zc70Me149VduBivdbkVSAVPvqdzeMNQCuE4igLxrd2SU+QQQkXSbLEx3yf5XMoetlK9Ih
	 39xTbi5kCS3+rEoIpfyvWZ81kW/DD1LZ8HBUq1uu99BkTJKTepTah67bYjmUk3DP2gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zcvwu1s1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75BA8606A333;
	Fri, 18 Dec 2026 16:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zcvwu1s1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6C241F000DB;
	Fri, 18 Dec 2026 16:55:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612913;
	bh=9BUYgtzpKxNDqvSkU23KRG9j8js13TSbxs/53Gb28og=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Zcvwu1s1LXXexCLv9giamJX+INir+nNP5pmhJpeHkILmv/Q/bp52kyUMgpgZ5RQTt
	 976vnExiyXj0WKTLRNZeHm4kyorOW007YXWsfLI+rTJR4Zf81RK4z+tfBmFX6Nsjco
	 lg5XsoXzTgHG1SNzjoqAonePxZa3WBR7sG+ksQLeo71rFRMk8nP3MsIysJxo8Hf3A2
	 QGZ4+jf990Nqtm0QSOsA+0Q1g8+krP/siuTuXuct4BmvDeNHngUxhfGgegu7fEgWCL
	 7FjW+2AKgd42q4Gp0IzzNKxIBUG7J0YyHaTrSdEE+NX3dIY9PdR0AIvO4ABMiSP/ie
	 yWqorxPg+2axw==
Date: Fri, 18 Dec 2026 16:55:01 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Wei Huang <wei.huang2@amd.com>
Cc: <dmaengine@vger.kernel.org>, <vkoul@kernel.org>, <Frank.Li@kernel.org>,
 <shuah@kernel.org>, <nathan.lynch@amd.com>, <mario.limonciello@amd.com>,
 <Stephen.Bates@amd.com>, <tycho@kernel.org>,
 <suravee.suthikulpanit@amd.com>, <rientjes@google.com>,
 <John.Kariuki@amd.com>, <weixugc@google.com>, <bhelgaas@google.com>,
 <Shyam.Iyer@dell.com>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-pci@vger.kernel.org>
Subject: Re: [PATCH v1 06/44] dmaengine: sdxi: support the full context
 table hierarchy
Message-ID: <20261218165501.15c1aaa8@jic23-hlaptop>
In-Reply-To: <20261119202321.1734355-7-wei.huang2@amd.com>
References: <20261119202321.1734355-1-wei.huang2@amd.com>
	<20261119202321.1734355-7-wei.huang2@amd.com>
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

On Thu, 19 Nov 2026 14:22:42 -0600
Wei Huang <wei.huang2@amd.com> wrote:

> Remove the single-L1-table context limit and allocate hardware L1 tables
> on demand for the full context ID range reported by the function. Keep
> the existing xarray as the authoritative context registry, and serialize
> table publication and teardown separately.
> 
> Co-developed-by: Nathan Lynch <nathan.lynch@amd.com>
> Signed-off-by: Nathan Lynch <nathan.lynch@amd.com>
> Signed-off-by: Wei Huang <wei.huang2@amd.com>
> ---
>  drivers/dma/sdxi/context.c | 78 +++++++++++++++++++++++++++++++++++---
>  drivers/dma/sdxi/device.c  | 28 ++------------
>  drivers/dma/sdxi/sdxi.h    | 11 ++++--
>  3 files changed, 84 insertions(+), 33 deletions(-)
> 
> diff --git a/drivers/dma/sdxi/context.c b/drivers/dma/sdxi/context.c
> index 0979fa35346b..d75668e89e61 100644
> --- a/drivers/dma/sdxi/context.c
> +++ b/drivers/dma/sdxi/context.c

...

>  
>  static void free_admin_cxt(void *ptr)
> @@ -561,7 +614,9 @@ void sdxi_cxt_submit(struct sdxi_cxt *cxt, struct sdxi_slot slot,
>  int sdxi_cxt_exit(struct sdxi_cxt *cxt)
>  {
>  	struct sdxi_dev *sdxi = cxt->sdxi;
> -	struct sdxi_cxt_L1_ent *ent;
> +	struct sdxi_cxt_L1_table *L1_table;
> +	u16 l2_idx = ID_TO_L2_INDEX(cxt->id);
> +	u8 l1_idx = ID_TO_L1_INDEX(cxt->id);
>  	u8 state;
>  	int err;
>  
> @@ -572,9 +627,15 @@ int sdxi_cxt_exit(struct sdxi_cxt *cxt)
>  	if (state != CXTV_STOP_SW && state != CXTV_STOP_FN && state != CXTV_ERR_FN)
>  		return -EBUSY;
>  
> -	ent = &sdxi->L1_table->entry[ID_TO_L1_INDEX(cxt->id)];
> -	invalidate_L1_entry(ent);
> +	mutex_lock(&sdxi->cxt_lock);

Maybe a good usecase for scoped_guard().

> +	L1_table = sdxi->L1_tables[l2_idx];
> +	if (WARN_ON_ONCE(!L1_table)) {
> +		mutex_unlock(&sdxi->cxt_lock);
> +		return -EIO;
> +	}
> +	invalidate_L1_entry(&L1_table->entry[l1_idx]);
>  	invalidate_cxt_ctl(cxt->cxt_ctl);
> +	mutex_unlock(&sdxi->cxt_lock);
>  
>  	err = sdxi_cxt_update(cxt);
>  	if (err) {
> @@ -584,6 +645,11 @@ int sdxi_cxt_exit(struct sdxi_cxt *cxt)
>  		return err;
>  	}
>  
> +	mutex_lock(&sdxi->cxt_lock);
> +	if (!WARN_ON_ONCE(!sdxi->L1_users[l2_idx]))
> +		sdxi->L1_users[l2_idx]--;
> +	mutex_unlock(&sdxi->cxt_lock);
> +
>  	sdxi_free_cxt(cxt);
>  	return 0;
>  }
> diff --git a/drivers/dma/sdxi/device.c b/drivers/dma/sdxi/device.c
> index e3fa39ee9988..c5b5b39a7fe5 100644
> --- a/drivers/dma/sdxi/device.c
> +++ b/drivers/dma/sdxi/device.c
> @@ -321,8 +321,7 @@ static int sdxi_fn_prepare(struct sdxi_dev *sdxi)
>   */
>  static int sdxi_fn_activate(struct sdxi_dev *sdxi)
>  {

> @@ -445,6 +424,7 @@ int sdxi_register(struct device *dev, const struct sdxi_bus_ops *ops)
>  	sdxi->bus_ops = ops;
>  	ida_init(&sdxi->vectors);
>  	xa_init_flags(&sdxi->client_cxts, XA_FLAGS_ALLOC1);
> +	mutex_init(&sdxi->cxt_lock);

Maybe 
	err = devm_mutex_init();
Small advantage but then it's cheap to add.

>  	dev_set_drvdata(dev, sdxi);
>  
>  	err = sdxi->bus_ops->init(sdxi);
> diff --git a/drivers/dma/sdxi/sdxi.h b/drivers/dma/sdxi/sdxi.h
> index 0bc08fc6ae75..6d2b9ba88182 100644
> --- a/drivers/dma/sdxi/sdxi.h
> +++ b/drivers/dma/sdxi/sdxi.h
> @@ -13,13 +13,16 @@
>  #include <linux/dev_printk.h>
>  #include <linux/idr.h>
>  #include <linux/io.h>
> +#include <linux/mutex.h>
>  #include <linux/types.h>
>  #include <linux/xarray.h>
>  
> +#include "hw.h"
>  #include "mmio.h"
>  #include "version.h"
>  
> -#define ID_TO_L1_INDEX(id)	((id) & 0x7F)
> +#define ID_TO_L2_INDEX(id)	(((id) >> 7) & 0x1ff)

Feels like perhaps a mask and FIELD_GET() might be clearer?
Not that important though.

> +#define ID_TO_L1_INDEX(id)	((id) & 0x7f)

If you want to use lowercase, fix this is in the earlier patch set.
If not, leave it alone here.

>  
>  #define DESC_RING_BASE_PTR_SHIFT	6
>  #define CXT_STATUS_PTR_SHIFT		4
> @@ -77,8 +80,10 @@ struct sdxi_dev {
>  
>  	struct sdxi_cxt_L2_table *L2_table;
>  	dma_addr_t L2_dma;
> -	struct sdxi_cxt_L1_table *L1_table;
> -	dma_addr_t L1_dma;
> +	struct sdxi_cxt_L1_table *L1_tables[SDXI_L2_TABLE_ENTRIES];
> +	dma_addr_t L1_dma[SDXI_L2_TABLE_ENTRIES];
> +	u16 L1_users[SDXI_L2_TABLE_ENTRIES];
> +	struct mutex cxt_lock;		/* context table serialization */
>  
>  	struct dma_pool *cxt_ctl_pool;
>  

