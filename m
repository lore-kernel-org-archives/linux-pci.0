Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613819;
	b=kgnOsw2hxrQJJh8zP/uxKDBw8T0q27HFY2fPVGXM+N6/tAX4BCIocuDYuv1S4w95VX18
	 HKtFYy5yJK50zmhfaCcnhoHffW1GktwtkIYwVA05Fm+DEoG2Tffv9w5aA3YV0S9yrDt6G
	 aKcS0Z/0lxSthtzC/l0A1pqy1cHSAoi05+jRbzZ5DzL/Xx/it3BY35nzuVxdQB66pR0og
	 PQDWu9UZOxiajYp6L0FHfAUnyPqys2EIeOZqqKC7KoOI+bCsDlPjq8Q4Ebj64BpgMo1+V
	 nw+g7di1lBjCdefA1Q8bCpYy5OPlGYLuZhG+d/hy9j3CaxnI0eJK2Kz+2NUaKpe1lJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613819;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4HiDRsUM1a709fbc0ocm/Z9MdCMB+RSrVnu0RjDS1Ug=;
	b=XHCWRvuG2zcrbYRaKqsZGtLEVKHmyfCx/AQ8cddC9etZWW9r3GFQ0cU2ZV/xLaB7x5AU
	 WVgq44Kd9LrPDtBGXIb8dwuT5roSECh+d05AaF2K8UbIz6msjqp4zA1h8w7u7P8O8XjBk
	 dowz4b9+nUInshb+y2uw4mlKKAyXg/FDUvSwALKaIw+we2YlWD0EneMBBCCcKlK/4xjEf
	 fwqYBIBqCxEPUNGvqTH08rko5+PZRmjQCrItarue10/wiZz0/wzh8X+TB6aWxPsV4Amk4
	 Rgrl64yPb1GOFWb2Iy3jxgDXkpB1x+OJdrvf+Ps1XrlmCte0rpjR0khLo3DYM2HxpbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b1wfpVO2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4D01606A33D;
	Fri, 18 Dec 2026 17:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b1wfpVO2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A17351F000DB;
	Fri, 18 Dec 2026 17:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613819;
	bh=4HiDRsUM1a709fbc0ocm/Z9MdCMB+RSrVnu0RjDS1Ug=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=b1wfpVO2EAcF0ShNB/u/BLW7nLvY8872Zm9De5myvRwfI6MQREuYzxrcpK+kOJa0s
	 EVHVhYB/bHPncWzinrTFvJF+qBOB7NG3fhc4TIpsDHOqD4KNDSNCpbbUt+/exnynUO
	 p5kxQJaHtOdcTQVzDiEdioq/fvCA1MufBiK+m0hBgiO6ilV8+E1NzRX7EdE3OmbOSe
	 9uJdvYC+go4NUZoDthB3xh7WHM9FWxnOXC3+MGqtza4NhlfFNZUcV35yxqXCKYDPLF
	 x5hG7FzBKnKfmu7Z8qmkFb8/zu1VwKamSqMdNhKle0ptV2gD1mxXFm1HeBEXEGF5Ya
	 4/mAQS3S874bA==
Date: Fri, 18 Dec 2026 17:10:07 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Wei Huang <wei.huang2@amd.com>
Cc: <dmaengine@vger.kernel.org>, <vkoul@kernel.org>, <Frank.Li@kernel.org>,
 <shuah@kernel.org>, <nathan.lynch@amd.com>, <mario.limonciello@amd.com>,
 <Stephen.Bates@amd.com>, <tycho@kernel.org>,
 <suravee.suthikulpanit@amd.com>, <rientjes@google.com>,
 <John.Kariuki@amd.com>, <weixugc@google.com>, <bhelgaas@google.com>,
 <Shyam.Iyer@dell.com>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-pci@vger.kernel.org>
Subject: Re: [PATCH v1 07/44] dmaengine: sdxi: implement synchronous admin
 operations
Message-ID: <20261218171007.7056a631@jic23-hlaptop>
In-Reply-To: <20261119202321.1734355-8-wei.huang2@amd.com>
References: <20261119202321.1734355-1-wei.huang2@amd.com>
	<20261119202321.1734355-8-wei.huang2@amd.com>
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

On Thu, 19 Nov 2026 14:22:43 -0600
Wei Huang <wei.huang2@amd.com> wrote:

> Move context start and stop submission out of existing context
> management code into new admin management files, and build the final
> AdminGrp helper layer on the existing submission queue and completion
> queue. Implement AKey and RKey sync helpers as part of AdminGrp. To
> support vendor modules that will be introduced later, a discovery
> operations plus a generic exported descriptor path are also added.
> 
> Co-developed-by: Nathan Lynch <nathan.lynch@amd.com>
> Signed-off-by: Nathan Lynch <nathan.lynch@amd.com>
> Signed-off-by: Wei Huang <wei.huang2@amd.com>

Feels like the code reorg could be trivially rolled into the precursor
set without effecting tags given (as it is just a move) then reducing what
we have here somewhat. 

If not, move in one patch, new stuff and refactors in another.
This is complex to unwind as a reviewer.  Maybe worth pushing some
of the rework back into that earlier series.  I appreciate however
that you want to land that.  Assuming it missed this cycle though you
have plenty of time to tidy up the two series.

> ---
>  drivers/dma/sdxi/Makefile  |   1 +
>  drivers/dma/sdxi/admin.c   | 281 +++++++++++++++++++++++++++++++++++++
>  drivers/dma/sdxi/admin.h   |  45 ++++++
>  drivers/dma/sdxi/context.c | 136 +-----------------
>  drivers/dma/sdxi/context.h |  13 --
>  drivers/dma/sdxi/device.c  |  33 +++++
>  drivers/dma/sdxi/dma.c     |  22 ++-
>  drivers/dma/sdxi/pci.c     |  16 +++
>  drivers/dma/sdxi/sdxi.h    |   8 ++
>  9 files changed, 402 insertions(+), 153 deletions(-)
>  create mode 100644 drivers/dma/sdxi/admin.c
>  create mode 100644 drivers/dma/sdxi/admin.h
> 
> diff --git a/drivers/dma/sdxi/Makefile b/drivers/dma/sdxi/Makefile
> index 3a1d36997b44..bddd1278096c 100644
> --- a/drivers/dma/sdxi/Makefile
> +++ b/drivers/dma/sdxi/Makefile
> @@ -1,6 +1,7 @@
>  # SPDX-License-Identifier: GPL-2.0
>  obj-$(CONFIG_SDXI_CORE) += sdxi-core.o
>  sdxi-core-y := \
> +	admin.o       \
>  	completion.o  \
>  	context.o     \
>  	descriptor.o  \
> diff --git a/drivers/dma/sdxi/admin.c b/drivers/dma/sdxi/admin.c
> new file mode 100644
> index 000000000000..ed3890de8cc1
> --- /dev/null
> +++ b/drivers/dma/sdxi/admin.c
> @@ -0,0 +1,281 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * SDXI administrative command submission.
> + *
> + * Copyright Advanced Micro Devices, Inc.
> + */
> +
> +#include <linux/export.h>
> +#include <linux/kernel.h>
> +#include <linux/types.h>
> +
> +#include "admin.h"
> +#include "completion.h"
> +#include "descriptor.h"
> +#include "ring.h"
> +
> +#define SDXI_ADMIN_DEFAULT_TIMEOUT_MS	5000U
> +#define SDXI_ADMIN_DRAIN_TIMEOUT_MS	1000U
> +
> +static int sdxi_adm_submit(struct sdxi_cxt *adm,
> +			   const struct sdxi_desc *descs, size_t nr_descs,
> +			   unsigned int timeout_ms, u32 *cst_flags,
> +			   bool interruptible)
> +{
> +	struct sdxi_ring_resv resv;
> +	struct sdxi_completion comp;
> +	struct sdxi_slot slot;
> +	bool completed = false;
> +	int wait_ret;
> +	size_t i;
> +	int ret;
> +
> +	if (!adm || !sdxi_cxt_is_admin(adm) || !adm->ring_state)
> +		return -ENODEV;
> +	if (!nr_descs)
> +		return -EINVAL;
> +
> +	/* Keep reservations from becoming visible before they are populated. */
> +	mutex_lock(&adm->sdxi->admin_lock);

Near perfect place to use guard(). I guess maybe some later
patch makes that harder though as I haven't read on yet.


> +	if (adm->sdxi->admin_dead) {
> +		ret = -EIO;
> +		goto out_unlock;
> +	}
> +	ret = sdxi_cst_pool_get_wait(adm->cst_pool, &comp);
> +	if (ret)
> +		goto out_unlock;
> +	ret = sdxi_ring_reserve(adm->ring_state, nr_descs, &resv);
> +	if (ret) {
> +		sdxi_cst_pool_put(adm->cst_pool, comp.cst_blk);
> +		goto out_unlock;
> +	}
> +
> +	for (i = 0; i < nr_descs; i++) {

	for (size_t i = 0;

> +		slot = sdxi_ring_resv_slot(&resv, i);
> +		*sdxi_slot_desc(slot) = descs[i];
> +		if (i + 1 == nr_descs)
> +			sdxi_cxt_submit(adm, slot, &comp, SDXI_CXT_SUBMIT_KICK);
> +		else
> +			sdxi_cxt_submit(adm, slot, NULL, 0);
> +	}
> +
> +	ret = sdxi_cst_blk_wait_timeout(comp.cst_blk, timeout_ms, interruptible);
> +	if (ret == -ETIMEDOUT || ret == -ERESTARTSYS) {
> +		/*
> +		 * The descriptor can still access caller-owned DMA memory after
> +		 * a timed or interrupted wait. Drain it before returning so the
> +		 * caller can safely release any associated mappings.
> +		 */
> +		wait_ret = sdxi_cst_blk_wait_timeout(comp.cst_blk,
> +						 SDXI_ADMIN_DRAIN_TIMEOUT_MS,
> +						 false);
> +		if (wait_ret == 0 || wait_ret == -EIO) {
> +			completed = true;
> +			if (cst_flags)
> +				*cst_flags = sdxi_cst_blk_flags(comp.cst_blk);
> +		}
> +		if (wait_ret == -ETIMEDOUT) {
> +			adm->sdxi->admin_dead = true;
> +			dev_err(adm->sdxi->dev,
> +				"admin command did not drain; quiescing function\n");
> +			sdxi_dev_force_quiesce(adm->sdxi);
> +		}
> +	}
> +	if (!ret || ret == -EIO) {
> +		completed = true;
> +		if (cst_flags)
> +			*cst_flags = sdxi_cst_blk_flags(comp.cst_blk);
> +	}
> +	if (completed)
> +		sdxi_cst_pool_put(adm->cst_pool, comp.cst_blk);
> +	sdxi_ring_wake_up(adm->ring_state);
> +
> +out_unlock:
> +	mutex_unlock(&adm->sdxi->admin_lock);
> +	return ret;
> +}


> +
> +int sdxi_adm_rkey_update_sync(struct sdxi_dev *sdxi, u16 rkey_start,
> +			      u16 rkey_end, unsigned int timeout_ms,
> +			      u32 *cst_flags)
> +{
> +	struct sdxi_desc descs[2] = {};
> +	int ret;
> +
> +	if (!sdxi)
> +		return -ENODEV;
> +
> +	ret = sdxi_encode_rkey_upd(&descs[0], &(const struct sdxi_rkey_upd) {
> +			.rkey_start = rkey_start,
> +			.rkey_end = rkey_end,
> +		});
> +	if (ret)
> +		return ret;

This got called out by Tycho of the precursor. A load of these functions can't
fail.  I guess that will fall out naturally when they get updated to return
void.

That will make this look more like the original code.


> +
> +	ret = sdxi_encode_sync(&descs[1], &(const struct sdxi_sync) {
> +			.filter = SDXI_SYNC_FLT_RKEY,
> +			.key_start = rkey_start,
> +			.key_end = rkey_end,
> +		});
> +	if (ret)
> +		return ret;
> +
> +	return sdxi_adm_submit(sdxi->admin_cxt, descs, ARRAY_SIZE(descs),
> +			       timeout_ms, cst_flags, false);
> +}


