Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612209;
	b=E7DoDac1QQNsspGPaHphRr/ieePVYPVyj0crXSSfmrZ8o3dirh9G5dwVZF2dMthYR6C2
	 Md6KiG9KnV9vftOQ/QFlVMinnzHLAiFwTZyCuPlNz7m1377Igr6jZIP/rfvzGUGLQv8ww
	 b/5urtbGVXAhyz4wJuP2Prz7DbK+Lye7E7ENPjhtFyRetW4rSn0CmGyPz8aPFGWCvB+5f
	 5Q8hS07wPJxpfT5LH3LrwwQEYYlXGBBgXsrqXn/dLiZh0rTjxvyP8gZvG1ZkGWPEksSKB
	 tJ0D5U+EgCXI7I1IVwJCL+J2zoDnwCb46ovwSfXOWOoGOoSFAXPX+2+dB9QbBu1Ra2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612209;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=D2KJgwBa+Ytc2RlYckMyclCyhABG0NevTxW//krTJKs=;
	b=bTImWKAFilWxccXTWm0FS6YNjBuppwEfeBbOOoWGk1LVDSqqDxFGZGKrd2e665ZWrUo5
	 yxaWIKIpnXjdzA6xd84XTHnITz1S9xRufYdbjvzK5mmwJRomMpGTCTsE8clIqfIEDP3Ke
	 Ie2RhZ85T0hgNkUKz6i8VWl5ikUD95hJRXaz9+oWiYft21uTkHy0b+amXCx41/Wlk1J89
	 or1GLEESt5x0fQxeTjHfsMDdLheeGu38n5JXPb2D2JjHElSIwjCiWbdLfqU9llT+3eRj5
	 CLNmsM32rtlXTy9POTji2WNZR2XucUfrALaSzQWAK/tUZ8uzf/G2UkodWqTidj9YfIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jq7cpp21;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B35606A339;
	Fri, 18 Dec 2026 16:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jq7cpp21
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF77A1F000DB;
	Fri, 18 Dec 2026 16:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612209;
	bh=D2KJgwBa+Ytc2RlYckMyclCyhABG0NevTxW//krTJKs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Jq7cpp21QG67PYtgCTVPIdKI/nkNqOXIqSib39Q6XGC6U3+ZtHzw1Ca4yboMKnnTe
	 HQ9GYzdqn9t2GcXsyfceQJQeoHTvlv1d3aVc35nvaobAAAWVXpJvAuPI8nIi8gktE8
	 Dpyioa7KqMpkXRghKiz+qpCyB7eE1B91FWxkyIihLZgg1KsA6GUpQZNY5EnJcOlmMn
	 /5dB5T0Cvkx+tnFs89p5UzfLrjn3C3Md1ZmKEqDA+vlYmDxM4wueLZCHBIFhsWE86M
	 4aSZAc+bmxjd6cCKd7qOs8+BluNRy5T4nlKTgwX3NDJx0EZ5VMzmzz/3X3lGYmsNKs
	 ZyOLQACkfcWmQ==
Date: Fri, 18 Dec 2026 16:43:17 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Wei Huang <wei.huang2@amd.com>
Cc: <dmaengine@vger.kernel.org>, <vkoul@kernel.org>, <Frank.Li@kernel.org>,
 <shuah@kernel.org>, <nathan.lynch@amd.com>, <mario.limonciello@amd.com>,
 <Stephen.Bates@amd.com>, <tycho@kernel.org>,
 <suravee.suthikulpanit@amd.com>, <rientjes@google.com>,
 <John.Kariuki@amd.com>, <weixugc@google.com>, <bhelgaas@google.com>,
 <Shyam.Iyer@dell.com>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-pci@vger.kernel.org>
Subject: Re: [PATCH v1 02/44] dmaengine: sdxi: define key and error MMIO
 registers
Message-ID: <20261218164317.1a269d31@jic23-hlaptop>
In-Reply-To: <20261119202321.1734355-3-wei.huang2@amd.com>
References: <20261119202321.1734355-1-wei.huang2@amd.com>
	<20261119202321.1734355-3-wei.huang2@amd.com>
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

On Thu, 19 Nov 2026 14:22:38 -0600
Wei Huang <wei.huang2@amd.com> wrote:

> Add the MMIO offsets and fields required for SDXI RKey management,
> error logging, function identity, and VF reporting. Keep the
> definitions limited to registers consumed by subsequent driver patches.
> 
> Co-developed-by: Nathan Lynch <nathan.lynch@amd.com>
> Signed-off-by: Nathan Lynch <nathan.lynch@amd.com>
> Signed-off-by: Wei Huang <wei.huang2@amd.com>
Hi Nathan, Wei

This is really feeding forward from comments on the earlier series.
A few small tweaks and the churn will be reduce, resulting in more
reviewable patch series.

Jonathan

> ---
>  drivers/dma/sdxi/mmio.h | 27 ++++++++++++++++++---------
>  1 file changed, 18 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/dma/sdxi/mmio.h b/drivers/dma/sdxi/mmio.h
> index b040d2283fb2..d1d0c9ff1058 100644
> --- a/drivers/dma/sdxi/mmio.h
> +++ b/drivers/dma/sdxi/mmio.h
> @@ -40,6 +40,7 @@ enum sdxi_reg {
>  #define SDXI_MMIO_CTL0_FN_PASID_VL    BIT_ULL(2)
>  #define SDXI_MMIO_CTL0_FN_ERR_INTR_EN BIT_ULL(4)
>  #define SDXI_MMIO_CTL0_FN_PASID       GENMASK_ULL(27, 8)
> +#define SDXI_MMIO_CTL0_FN_GRP_ID      GENMASK_ULL(63, 32)
>  
>  /* SDXI 1.0 Table 9-4: MMIO_CTL2 */
>  #define SDXI_MMIO_CTL2_MAX_BUFFER  GENMASK_ULL(3, 0)
> @@ -52,17 +53,18 @@ enum sdxi_reg {
>  
>  /* SDXI 1.0 Table 9-6: MMIO_CAP0 */
>  #define SDXI_MMIO_CAP0_SFUNC          GENMASK_ULL(15, 0)
> +#define SDXI_MMIO_CAP0_VF             BIT_ULL(16)
>  #define SDXI_MMIO_CAP0_DB_STRIDE      GENMASK_ULL(22, 20)
>  #define SDXI_MMIO_CAP0_MAX_DS_RING_SZ GENMASK_ULL(28, 24)
>  
>  /* SDXI 1.0 Table 9-7: MMIO_CAP1 */
> -#define SDXI_MMIO_CAP1_MAX_BUFFER  GENMASK_ULL(3, 0)
> -#define SDXI_MMIO_CAP1_RKEY_CAP    BIT_ULL(4)
> -#define SDXI_MMIO_CAP1_MMIO64      BIT_ULL(6)
> -#define SDXI_MMIO_CAP1_MAX_AKEY_SZ GENMASK_ULL(15, 12)
> -#define SDXI_MMIO_CAP1_MAX_CXT     GENMASK_ULL(31, 16)

This reflects a comment I made on the precursor series.
Choose an indent for these and make it consistent such that you
never need to do this.

An alternative is always fully define the fields in a given block
when it is originally introduced rather than as each field becomes
used.

> -
> -#define SDXI_MMIO_CAP1_OPB_000_CAP GENMASK_ULL(63, 32)
> +#define SDXI_MMIO_CAP1_MAX_BUFFER    GENMASK_ULL(3, 0)
> +#define SDXI_MMIO_CAP1_RKEY_CAP      BIT_ULL(4)
> +#define SDXI_MMIO_CAP1_MMIO64        BIT_ULL(6)
> +#define SDXI_MMIO_CAP1_MAX_ERRLOG_SZ GENMASK_ULL(11, 8)
> +#define SDXI_MMIO_CAP1_MAX_AKEY_SZ   GENMASK_ULL(15, 12)
> +#define SDXI_MMIO_CAP1_MAX_CXT       GENMASK_ULL(31, 16)
> +#define SDXI_MMIO_CAP1_OPB_000_CAP   GENMASK_ULL(63, 32)
>  
>  /* SDXI 1.0 Table 9-8: MMIO_VERSION */
>  #define SDXI_MMIO_VERSION_MINOR GENMASK_ULL(7, 0)
> @@ -72,7 +74,12 @@ enum sdxi_reg {
>  #define SDXI_MMIO_CXT_L2_PTR GENMASK_ULL(63, 12)
>  
>  /* SDXI 1.0 Table 9-10: MMIO_RKEY */
> -#define SDXI_MMIO_RKEY_EN BIT_ULL(0)
> +#define SDXI_MMIO_RKEY_EN  BIT_ULL(0)
> +#define SDXI_MMIO_RKEY_SZ  GENMASK_ULL(4, 1)
> +#define SDXI_MMIO_RKEY_PTR GENMASK_ULL(63, 12)
> +
> +/* SDXI 1.0 Table 9-11: MMIO_ERR_CTL */
> +#define SDXI_MMIO_ERR_CTL_EN BIT_ULL(0)
>  
>  /* SDXI 1.0 Table 9-12: MMIO_ERR_STS (write one to clear) */
>  #define SDXI_MMIO_ERR_STS_STS_BIT BIT_ULL(0)
> @@ -80,6 +87,8 @@ enum sdxi_reg {
>  #define SDXI_MMIO_ERR_STS_ERR_BIT BIT_ULL(3)
>  
>  /* SDXI 1.0 Table 9-13: MMIO_ERR_CFG */
> -#define SDXI_MMIO_ERR_CFG_EN BIT_ULL(0)
> +#define SDXI_MMIO_ERR_CFG_EN  BIT_ULL(0)
> +#define SDXI_MMIO_ERR_CFG_SZ  GENMASK_ULL(5, 1)
> +#define SDXI_MMIO_ERR_CFG_PTR GENMASK_ULL(63, 12)
>  
>  #endif  /* DMA_SDXI_MMIO_H */

