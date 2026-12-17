Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527425;
	b=DyfnZp+Ihi/mDVZ8bXnZl6SE+4+CKjbDh8wxlQDSRbFZF9h7CkLU7kssInhdB8KJkBRa
	 d+jjA3DzVsQinzFdvSfGFe9SbReUka2Bl8FiBBfhSSe0tgp3HpzJov1fFsqVctUaHE/xZ
	 iYIIMKF2DjgGVsMtX8rOhUP5LYza3tkpzBuvSZ2AM4DqM5zZ1dLXjUf3T/2Rr2ugC0R+3
	 9IWjMSbBcundMyt2QBankjbPgRBFbJiZdF7/VuFUr8kCzG2+ljo7vfa9spnRbAeT6zFSn
	 iz8UecbRzf4BNIuoBRV+eJnOcN3BVD79zxuWymc20AmuYRHqmPJRqfui5A6O1fxNxTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527425;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mne0vEZWpIIrykoKaRNg4wrra0XD6jJQpwW/iM8FhYU=;
	b=lPQmt5tshgiqj9kbVQKxKB4dptwg4/5nfc37sc2Z7dpj6h8fekUDADclPZLUY6JKZUHs
	 efXJiUpf3taIBdoXhB8JjneC7jM8krDa/L6j8DjBESUSLaDAL8vcje12gcF5gVuuKEFKr
	 4GssN6Xy5bdj6d2eWywdh2Gbezpzf2T+/hgeVd1UyrMR8hvmT+L+WLASgcLyfOZG9ekrz
	 Brck2XnenKJgNdo2OHu254NdfpODtUxR0hkRBytVgGldz4FEBK1WGKbKOhQOu9z8hd2SJ
	 VQ5OOhi2Dh97Xzw7rHTUdC9q/ceTPR/dThA0d9d1b/pyAgBPdmdwXSSrWLxxAZ1n0xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMw3B78w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 103CB606A32C;
	Thu, 17 Dec 2026 17:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMw3B78w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99F1E1F000DA;
	Thu, 17 Dec 2026 17:10:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527424;
	bh=mne0vEZWpIIrykoKaRNg4wrra0XD6jJQpwW/iM8FhYU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=mMw3B78wCn4CzAb7Kh7DC1WeBIU52TyJa1V7wi5rWge5ZZM4tPQfQNlYRtPhhPaVy
	 0XKp3/dD7YgjE3ZSe/rqF2CzsWuzNU6nvNTI4j2ueslWvzpC6CiZNqpjw4YfUBKb0c
	 OXZ1QqWsPP3G7oqKqdBqMlaNEA2GW5VuvIWYP6g2f09dpqjsqyYUHd1LWjYXU6zhBQ
	 0tJGX8QtGE7D/PqI3WxWqqA2ES/dtlqWyuAKsvFhR/Y8xo5IidZgdKApIAQQwJjQlA
	 wT65omSvEQ6iLPjb+dda9xIkFNMKSYNIegs/rLvaf/Y3xh8j0vO5D37N+1dWWCH2I1
	 nk7QRwL7ttGBQ==
Date: Thu, 17 Dec 2026 17:10:13 +0000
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
Subject: Re: [PATCH v4 10/25] dmaengine: sdxi: Install administrative
 context
Message-ID: <20261217171013.42a54197@jic23-hlaptop>
In-Reply-To: <20261103-sdxi-base-v4-10-3668ccc7aab8@amd.com>
References: <20261103-sdxi-base-v4-0-3668ccc7aab8@amd.com>
	<20261103-sdxi-base-v4-10-3668ccc7aab8@amd.com>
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

On Tue, 03 Nov 2026 20:49:51 -0600
Nathan Lynch via B4 Relay <devnull+nathan.lynch.amd.com@kernel.org> wrote:

> From: Nathan Lynch <nathan.lynch@amd.com>
> 
> Serialize the context control block, akey table, and L1 entry for the
> admin context, making its descriptor ring, write index, and context
> status block visible to the SDXI implementation once it is activated.
> 
> Co-developed-by: Wei Huang <wei.huang2@amd.com>
> Signed-off-by: Wei Huang <wei.huang2@amd.com>
> Signed-off-by: Nathan Lynch <nathan.lynch@amd.com>
> ---
>  drivers/dma/sdxi/context.c | 149 +++++++++++++++++++++++++++++++++++++++++++++
>  drivers/dma/sdxi/context.h |   7 +++
>  drivers/dma/sdxi/hw.h      |  15 +++++
>  drivers/dma/sdxi/sdxi.h    |   9 +++
>  4 files changed, 180 insertions(+)
> 
> diff --git a/drivers/dma/sdxi/context.c b/drivers/dma/sdxi/context.c
> index 4132618ae17a..ebce30dc462a 100644
> --- a/drivers/dma/sdxi/context.c
> +++ b/drivers/dma/sdxi/context.c

>  static void free_admin_cxt(void *ptr)
>  {
>  	struct sdxi_dev *sdxi = ptr;
> @@ -88,13 +227,23 @@ static void free_admin_cxt(void *ptr)
>  
>  int sdxi_admin_cxt_init(struct sdxi_dev *sdxi)
>  {
> +	int err;
> +	struct sdxi_sq *sq;
> +
>  	struct sdxi_cxt *cxt __free(sdxi_cxt) = sdxi_alloc_cxt(sdxi);
>  	if (!cxt)
>  		return -ENOMEM;
>  
> +	sq = cxt->sq;
> +	/* SDXI 1.0 4.1.8.4.b: Set CXT_STS.state to CXTV_RUN. */
> +	sq->cxt_sts.state = FIELD_PREP(SDXI_CXT_STS_STATE, CXTV_RUN);
>  	cxt->id = SDXI_ADMIN_CXT_ID;
>  	cxt->sq->doorbell = sdxi->dbs + cxt->id * sdxi->db_stride;
>  
> +	err = sdxi_publish_cxt(cxt);
> +	if (err)
> +		return err;
> +

I guess if we fail after this it doesn't matter that we leave a bunch
of descriptors in those tables as they'll get cleaned up soon enough.
Perhaps a comment would reinforce that?  publish something always
feels like there should be an unpublish on the tear down path.

>  	sdxi->admin_cxt = no_free_ptr(cxt);
>  
>  	return devm_add_action_or_reset(sdxi->dev, free_admin_cxt, sdxi);
