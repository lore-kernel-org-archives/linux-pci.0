Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527049;
	b=zvnDVFeCfu8903jz65f1b7/+zKiTCYQjzSob49O/w6XH2JDVMfvpSJD4XIMM1RMbqbBz
	 if17VzvzKE+kauU3umTgkP1LfllUbgwNiEI/pZ+DzSejN7g/a9wMZukdvEj4+m27O+fDl
	 CWdsNgP0+9qFLHPwl0lDgKMjQpTdpRo2XRORXvYU5Xv76Ni6kFrylSK1u250dhA01Keej
	 5tgV9ubj8wLeU27+Mk3V/6eeAjTktxtDZpi/aoZSaYtLVrmHYyc2erUbDtP/dnL+iEChn
	 dqX6b/mg9sc8/CcGHmJykbOt4fefteBUYZD0l3tvtZm2gXr14/10ZkSSko9gTcKVnIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527049;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6a/qhkFXFXr473h9p2nflw5gl9oxNDxy5BlkH4YsLBY=;
	b=DDtA2ot6xVdyesc8XK2V/cpBqt4MtI3l1ItD+bq5aSZiPZD2MXQj7TD9a/p1D3z2gCrH
	 d2qDrGO0MszEOtGQHxNPFQHXbRYv431Rg6Zyw5C3xwTdXbCiZ4eRRhAW54KiFtBG0ZeXW
	 M3f9b92/vMy3bR+iJ1Q5fohqdgKyR+nnBUk12++FiquFkR+m40EMtfb4Xex61N+CEAkpF
	 2gWOLV4KzjwJy/zl3EeSEqqX4k5ndby8qByresw317c+i+fsC930orl50mMNK4Lvw1hJk
	 B/Xl5XlX6IFSxbXKk2yXSOnqJ76rsUi2KSYagrIcF3B9sMZQsNwBnL1mcTqKQ2eSS1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYfG4hV9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BDA6606A336;
	Thu, 17 Dec 2026 17:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYfG4hV9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32C6C1F000DC;
	Thu, 17 Dec 2026 17:04:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527048;
	bh=6a/qhkFXFXr473h9p2nflw5gl9oxNDxy5BlkH4YsLBY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=fYfG4hV9rIav9w1Wv8tfD4pyRl6CYaAvOqv60WCkx/sig2yJmjzZ7FKh36KtshYlc
	 CdCPwUAUzyxIF8nk9ofAsKBXWL+AvjSDM+WJP3B4XBynu6b3M8yceGMwUtAzPqlLOq
	 NQGi5aBAtHf6YZ5rs50UIxS8zG6pEPz1/oeIG5CnSw7HrpP3fhgVZ4aW6HMMzymWTL
	 WR9w+21Y2dxC1A8F+sJIsPU1OOzP/E/71F7NORs3jQ6wmwlDapvGwQOFV4Lh38RJdc
	 J/PnpFfxPtTZQXZ3VQtMgOC+3G8z4b8iWk32axEkzYE4ipZKfuBVzxzu/bgeOOKKdn
	 YC94CJVh+loRg==
Date: Thu, 17 Dec 2026 17:03:55 +0000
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
Subject: Re: [PATCH v4 09/25] dmaengine: sdxi: Allocate administrative
 context
Message-ID: <20261217170355.3f3e5cc7@jic23-hlaptop>
In-Reply-To: <20261103-sdxi-base-v4-9-3668ccc7aab8@amd.com>
References: <20261103-sdxi-base-v4-0-3668ccc7aab8@amd.com>
	<20261103-sdxi-base-v4-9-3668ccc7aab8@amd.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tue, 03 Nov 2026 20:49:50 -0600
Nathan Lynch via B4 Relay <devnull+nathan.lynch.amd.com@kernel.org> wrote:

> From: Nathan Lynch <nathan.lynch@amd.com>
>=20
> Allocate the administrative context=E2=80=99s control structures and regi=
ster
> device-managed cleanup.
>=20
> Co-developed-by: Wei Huang <wei.huang2@amd.com>
> Signed-off-by: Wei Huang <wei.huang2@amd.com>
> Signed-off-by: Nathan Lynch <nathan.lynch@amd.com>

Some minor stuff inline.

> ---
>  drivers/dma/sdxi/Makefile  |   4 +-
>  drivers/dma/sdxi/context.c | 101 +++++++++++++++++++++++++++++++++++++++=
++++++
>  drivers/dma/sdxi/context.h |  36 ++++++++++++++++
>  drivers/dma/sdxi/device.c  |  12 ++++++
>  drivers/dma/sdxi/hw.h      |  27 ++++++++++++
>  drivers/dma/sdxi/sdxi.h    |   2 +
>  6 files changed, 181 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/dma/sdxi/Makefile b/drivers/dma/sdxi/Makefile
> index 0006edf74d86..cdf8a455077b 100644
> --- a/drivers/dma/sdxi/Makefile
> +++ b/drivers/dma/sdxi/Makefile
> @@ -1,6 +1,8 @@
>  # SPDX-License-Identifier: GPL-2.0
>  obj-$(CONFIG_SDXI_CORE) +=3D sdxi-core.o
> -sdxi-core-y :=3D device.o
> +sdxi-core-y :=3D \
> +	context.o     \
> +	device.o

Another trivial place to avoid churn.

> =20
>  obj-$(CONFIG_SDXI_PCI) +=3D sdxi-pci.o
>  sdxi-pci-y :=3D pci.o
> diff --git a/drivers/dma/sdxi/context.c b/drivers/dma/sdxi/context.c
> new file mode 100644
> index 000000000000..4132618ae17a
> --- /dev/null
> +++ b/drivers/dma/sdxi/context.c

> +
> +DEFINE_FREE(sdxi_cxt, struct sdxi_cxt *, if (_T) sdxi_free_cxt(_T))
> +
> +/* Allocate a context and its control structure hierarchy in memory. */
> +static struct sdxi_cxt *sdxi_alloc_cxt(struct sdxi_dev *sdxi)
> +{
> +	struct device *dev =3D sdxi->dev;
> +	struct sdxi_cxt *cxt __free(sdxi_cxt) =3D kzalloc(sizeof(*cxt), GFP_KER=
NEL);

kzalloc_obj()

> +
> +	if (!cxt)
> +		return NULL;
> +
> +	cxt->sdxi =3D sdxi;
> +
> +	cxt->sq =3D sdxi_sq_alloc(sdxi, DEFAULT_DESC_RING_ENTRIES);
> +	if (!cxt->sq)
> +		return NULL;
> +
> +	cxt->akey_table =3D dma_alloc_coherent(dev, sizeof(*cxt->akey_table),
> +					     &cxt->akey_table_dma, GFP_KERNEL);
> +	if (!cxt->akey_table)
> +		return NULL;
> +
> +	cxt->cxt_ctl =3D dma_pool_zalloc(sdxi->cxt_ctl_pool, GFP_KERNEL,
> +				       &cxt->cxt_ctl_dma);
> +	if (!cxt->cxt_ctl)
> +		return NULL;
> +
> +	return_ptr(cxt);
> +}


