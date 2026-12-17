Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511795;
	b=fihF7LS7usAA3fgJVXOa5Z1DwrPOe8Qrd+Ip2WL2mhAuvRWuhCM2FHnImaGnTzv/j3Jw
	 ezBvNV311y0XQMb/7YY7a3Jo6MDhO8TIfirgeXD49pHJm388PcGJ1q62F1NbBZMjTGwl1
	 D84ibkQHbLxhpQJ858MhEiufX9y+Qj4B1c4WvOQZdTXlAlv1h+WsPOlpQ4fFAT86lbw/n
	 OKSe8waVjnmdE3/tlXDFLsalaQKmsQ9boUqn1MkvSuZhKYSlv6QjLsu68s9Z64n6/nS0Q
	 mQNBr6TYfpm3vEI8XwsBuP2KP+pmjb4bLblI5kg6vaO2TcGs5JorCHUOdqHBytsPm1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511795;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=svqmD2h/of1qk0ACPMgrOhaGMMIZuAGjzAd1KRvsXUE=;
	b=MsL75mbwuWuX+IiMAasVmpZxW4ZA3a+JJYM//qvLr4+GfWOmPQFSqZrzqWWQMa+ZxsV1
	 NNpxMEk6+dZkQY2+tzq0sq5JRFamBgCvxBxYEVao3gDSWF3jIEpM8zLxKCuRVq24rp+0e
	 /MMXDWU7lp3aNoSVGaBJg019COyp4ehhMzsEgfCmQW5NKJjhXGMb+wMgZ2rB4mjqp81MK
	 8lWY2SAQ5BeTo3PabnQkRRxzttAYA+KXLEji7jWPX/AOab6sNcxsThDmdzvfou5CeI+t1
	 7ztAM/C5cvh3ceQVFnfBt9Fy6l8fF9Mx4DxFSG/o9NUELd9j7XnyWv2/RBFhrg/1weQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=asR7vfdV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE861606A338;
	Thu, 17 Dec 2026 12:49:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=asR7vfdV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34E991F01564;
	Thu, 17 Dec 2026 12:49:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511795;
	bh=svqmD2h/of1qk0ACPMgrOhaGMMIZuAGjzAd1KRvsXUE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=asR7vfdVeOSZXDl7lU9VTa8UDDy4h9DWMIxECLv+2fiQO8J/kqtDes/AWSShfzR2S
	 ANsMC2Fli5l0xJrowTeoGRDLIH7O/oDVMY8iOy6qnAPvSeN0vk0AHtZf7BGkraA3+G
	 D3qC3TJU74KuH4myoRWbWZ8/J1hYQathihLDBedT7NjLZYjmBwwq/4ttL0vLh80Gh9
	 I6n3ui12S9Dmaunt9kjhXJAU2U7/NsOJRGFr+nT8fMt9Vds3Xb/PdXxaFSWigETVLD
	 Mj9aC3x/jXMJo4ZuGQRLTMn4i6a0KKKMcKj6Lq9xgH7o6R6KvNjqP6dOpuon/wPila
	 qA/mhiKLpYgDA==
Message-ID: <sashiko-outbox-275261@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/12] clk: sophgo: sg2042: Prefix the clock names of
 the second socket
Reply-To: sashiko-reviews@lists.linux.dev
To: "Han Gao" <gaohan@iscas.ac.cn>
Cc: devicetree@vger.kernel.org, linux-pci@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-sg2042-pisces-v1-7-f0466c2bda53@iscas.ac.cn>
References: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
 <20261216-sg2042-pisces-v1-7-f0466c2bda53@iscas.ac.cn>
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
Date: Thu, 17 Dec 2026 12:49:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: sophgo: permanent retention of unused devm_kasprintf()
  clock names
--

commit a1db69b3cf30f818f765a8dc7547948c8178337f
Author: Han Gao <gaohan@iscas.ac.cn>

clk: sophgo: sg2042: Prefix the clock names of the second socket

This commit detects second-socket SG2042 clock controllers from their
register base address and prefixes their clock names with "s1-" so that
clock names remain unique on dual-socket systems.

> diff --git a/drivers/clk/sophgo/clk-sg2042.h b/drivers/clk/sophgo/clk-sg2=
042.h
> index ed06beb6f7b72..b77467a0a7f6c 100644
> --- a/drivers/clk/sophgo/clk-sg2042.h
> +++ b/drivers/clk/sophgo/clk-sg2042.h

[ ... ]

> +/*
> + * Clock names must be unique, so prefix the names of the second socket.
> + * If the allocation fails, the NULL name makes the registration fail.
> + */
> +static inline const char *sg2042_clk_name(struct device *dev,
> +					  const struct sg2042_clk_data *data,
> +					  const char *name)
> +{
> +	if (!data->socket1)
> +		return name;
> +
> +	return devm_kasprintf(dev, GFP_KERNEL, "s1-%s", name);
> +}

[Severity: Low]
Does devm_kasprintf() keep these temporary clock name buffers pinned for
the lifetime of the system?

__clk_register() copies init->name via kstrdup_const() (which duplicates
heap strings with kstrdup()) and clears hw->init, so the devm_kasprintf()
buffer is unused once registration returns.

Because all three SG2042 clock drivers set .suppress_bind_attrs =3D true and
have no remove callback, these devres allocations remain pinned for
system uptime on dual-socket machines.

Formatting into a small stack buffer or freeing a kasprintf() buffer right
after registration (for example with __free(kfree)) would avoid retaining
the unused allocations after probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-sg2042-pis=
ces-v1-0-f0466c2bda53@iscas.ac.cn?part=3D7
