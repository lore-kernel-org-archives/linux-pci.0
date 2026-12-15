Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376435;
	b=PpOm9lQjM2Ix9JTeF+/Qylc8HvHNR80kjgmS0mrnkASgidAOAQ3EjpO//skIsoWDbvSB
	 g8I3GZFWWZvW6pWwZ3h+A6mellmLdpiBKvz+leTVy09QphvRwhDuaFAJPVm8rMK2wBhTd
	 cOLMBABXCKhsZn4PP4SnwZ9HBEH8Mc2Kbk3bZ9wA89OIjuD5FjnZbUY8IvK6Cmscq94Tm
	 qWM9mt1JP/UzEfCMEvtGy6TRBYJNuoCqm/6WxjKWBWLIz+YpffHiSyCv5sqlJddhGCjA5
	 zVISUmhMlIY9xc+qZiIYGjntprnL3wkOhAJlSooa5Sz6qbbdAk3g8EVyhNTjJOf+rTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376435;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w/CBMEfmK2vhCjkFSkM4S+LjU88kFoBZX29EQXfBt8g=;
	b=zcIoNcyGbZW36xgHp83EoyK+mP94r+tnPFaEu+H3PYn2gCLAGVdM0hrzIlm5xR6K93s9
	 nF4orEnSEfS0gQQIeQgJ8LNABm5NWQMiK2KA0l9U/UUKwbDcqNxL3U9Q+6fYUEfUuRRw2
	 UU0xlfMmaCwKk0PpPd8dIiVXW3ugvLwif3Xs2lzdq4CRrA2aaz32aKsxXEnB06Wo4Lga5
	 tKwRucmjThhNULuJNloKuxDNy3sQQ95B3ni/wujUiieN7ZKTNw2u3PW6Agrrunv9hfPrB
	 ZcqAGOjVkWHUoe4DBWpvCLimigFTBF9w1Ey/9XBCNqmiFaxDWQDzQH/ohZMFlpVIZpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8u6feu6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B10606A31D;
	Tue, 15 Dec 2026 23:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8u6feu6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33D691F00936;
	Tue, 15 Dec 2026 23:13:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797376434;
	bh=w/CBMEfmK2vhCjkFSkM4S+LjU88kFoBZX29EQXfBt8g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g8u6feu6z6KwWBxL0Y+DdYgJWr4+0sbAp1xSr2W2OVSGPACek+/zRzcgcQZP2mU1H
	 hLqq7UVtyjEQ4sdpPoRSND/iUu/R2zc+36jYmvOtIQM5c2qyWKaIk5L1ZGXg8BM9Xa
	 iqIdCx+7PAS9UaEXYG9UxmS2D1df4QoXNO33DEbQOBRsuyY6vPqg2Ad1MvSOiJ56gH
	 11ZfBxxilShl5Cd9YCUVdpGrvm9iRX90FL5LOgTjMKKJWpSfoeT9AmmeXHhJ5ph8xK
	 /1DX5WAFyuegI77m6ApB+SGiBxK82ovbJOiOa6V76h2o5M6DXWk+c6rBAzaKN5n0om
	 DWvkRRL1Xc+rQ==
Message-ID: <sashiko-outbox-271574@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/7] PCI: meson: add T7 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261215230037.460215-6-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
 <20261215230037.460215-6-tanure@linux.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 23:13:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] PCI: meson: missing DMA_RESTRICTED_POOL check for T7 DMA
  window
- [Medium] PCI: meson: missing shutdown callback leaks T7 DMA window
  across kexec
- [Low] PCI: meson: incomplete 32-bit DMA window validation before T7
  SMC32 call
--

commit 9784d9035b58dfe00e69a43e4f719fdd4425d7e6
Author: Lucas Tanure <tanure@linux.com>

PCI: meson: add T7 support

This commit adds Amlogic T7 support to the Meson PCIe host driver, using
SMC calls to open a firmware DMA window over the device's reserved memory
region at probe and close it on removal.

> diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/control=
ler/dwc/pci-meson.c
> index edf9670783897..eb0fbc9f66ac5 100644
> --- a/drivers/pci/controller/dwc/pci-meson.c
> +++ b/drivers/pci/controller/dwc/pci-meson.c

[ ... ]

> @@ -378,6 +385,39 @@ static const struct dw_pcie_ops dw_pcie_ops =3D {
>  	.start_link =3D meson_pcie_start_link,
>  };
> =20
> +static void meson_pcie_t7_close_dma_window(void *data)
> +{
> +	struct arm_smccc_res smc;
> +
> +	arm_smccc_smc(MESON_T7_SMC_UNPROTECT_MEM, (unsigned long)data,
> +		      0, 0, 0, 0, 0, 0, &smc);
> +}
> +
> +static int meson_pcie_t7_open_dma_window(struct device *dev)
> +{
> +	struct arm_smccc_res smc;
> +	struct resource res;
> +	int ret;
> +
> +	ret =3D of_reserved_mem_region_to_resource(dev->of_node, 0, &res);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "no DMA memory-region\n");

[Severity: Medium]
Should this check that CONFIG_DMA_RESTRICTED_POOL is enabled and that the
restricted DMA pool actually attached to dev?

PCI_MESON neither selects nor implies DMA_RESTRICTED_POOL, which defaults
to n.  When it is disabled, or when of_dma_set_restricted_buffer() fails to
attach the pool, of_dma_configure() still succeeds and
of_reserved_mem_region_to_resource() still returns the reserved region.

Probe then succeeds and opens the firmware window while PCIe endpoints DMA
to general system RAM, where the memory controller drops their transfers.
Checking IS_ENABLED(CONFIG_DMA_RESTRICTED_POOL) and
is_swiotlb_for_alloc(dev) (as in drivers/net/wwan/qcom_bam_dmux.c), along
with selecting or implying DMA_RESTRICTED_POOL in Kconfig, would prevent
this.

> +
> +	if (upper_32_bits(res.end))
> +		return dev_err_probe(dev, -EINVAL,
> +				     "DMA window %pR above 4 GiB\n", &res);
> +
> +	arm_smccc_smc(MESON_T7_SMC_PROTECT_MEM_BY_TYPE, MESON_T7_MEM_TYPE_PCIE,
> +		      res.start, resource_size(&res), 0, 0, 0, 0, &smc);

[Severity: Low]
Can resource_size(&res) still overflow 32 bits before the SMC32 call?

MESON_T7_SMC_PROTECT_MEM_BY_TYPE (0xb200e023) is an SMC32 call with 32-bit
arguments.  Because struct resource has an inclusive end, a region spanning
[0x0, 0xffffffff] passes upper_32_bits(res.end) while resource_size(&res) is
0x100000000, truncating to 0.

Validating that res.end >=3D res.start and that res.start, res.end, and
resource_size(&res) all fit in 32 bits avoids passing a truncated range to
firmware.

> +	if (smc.a0)
> +		return dev_err_probe(dev, -EIO,
> +				     "firmware refused DMA window %pR: 0x%lx\n",
> +				     &res, smc.a0);
> +
> +	return devm_add_action_or_reset(dev, meson_pcie_t7_close_dma_window,
> +					(void *)smc.a1);
> +}

[Severity: Medium]
Does relying only on devm_add_action_or_reset() leak the firmware DMA window
across kexec?

meson_pcie_driver has no .shutdown callback, and platform_shutdown() does
not run .remove() or devres actions.  Because EL3 firmware state persists
across kexec, MESON_T7_SMC_UNPROTECT_MEM is never called, which can cause
the next kernel to fail opening its DMA window.

Also, meson_pcie_t7_close_dma_window() discards smc.a0 without logging a
warning if firmware refuses to close the window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215230037.4602=
15-1-tanure@linux.com?part=3D5
