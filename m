Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511794;
	b=3ioP78pj67qZgqdmxCHdvPsOAwojeVBrRGvAwnl8vPua4yCfhlCjsGyu/Djv2JSKosBW
	 JGWwKzqR/PQCZLhLtqCn2mxs7JK5MRA8JSDp0i9zIolWwIKQHQOr+07AdinemyMChM8JE
	 C9EtS10TKj2locZF/jBXMvzOP4bxMd0i8sl/ViCnq2+9unge/lSQmd48WwCCgzzXLAOow
	 5QS5UJZIhfmeSKlJ9JIIN2NpSeROZIndKoV+pQvXwlvEMRdeBZ47wCiILibCNJVwEefdT
	 zaH4RPz4JWfOvsHJRETDfycfCAqkB+0MRT06vhz/fzfY9bbbYDOT886FMxTP14Yjnsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511794;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+m4R8WpkAoAetWxzX+1m4AnmMMU4yLgjykD2wYfm/Xk=;
	b=oxSuSlSwDvEBr0ju7KIgksLcpjd9WTgJlJN0g9TXGfIH64uik9Yznv3Z73ZJ75491uWm
	 R5pt/km2OOMzFD/gPPyhV7QmBricQKJF+BQ11QrarrtwUujXAl89UOz9/2aFg0tux5sSH
	 ByeHQb/N5dFV95qX4UeYyjvRngqLeknl4sBmvafsCEQQ0HRGKvGFvhA+nTVcOjaXd/5TV
	 ojsm/5cL27P8lHcNDo+g/ZJw1XwNS+RU650EQ0ZGrlJD8yu66vrAG1tlfl/CSyydnfnwS
	 av+NNKO8YtCHbtwzC8zWrvrOefvfUHNQt7i67b1CK02Glpcpp1KY/ZMUwIzhkIEU/pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IvMJ25X4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15287606A336;
	Thu, 17 Dec 2026 12:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IvMJ25X4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A16731F01565;
	Thu, 17 Dec 2026 12:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511793;
	bh=+m4R8WpkAoAetWxzX+1m4AnmMMU4yLgjykD2wYfm/Xk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IvMJ25X43VtU1/jn9Q4M9lEo+fu3W4Js2TbUXhjHaEpUX7VT4dM6P/8Ydo3LM4zDr
	 kI/MpoBigjKCnuU/1//O8F5IXs26h++doqkhe/H6mUhDXFAuBfsoemEGo7Gwf0ewgO
	 /3NqXQ6HstF8XnmmZFPnp8lCcwM6EVo8Jr27L4boVfLTn+/6FbuCUTLKaEDICF5mKt
	 z/jQNYwHAJ/PoSOGq7B8P9t/a615rwaI+6WUuL6KVXfPzT3mPsgXX4S+ANnXt/hOnx
	 1bDV3pY+pZ3Thk8eBpHFFUslEcbwwca5TjbUNvnNve9c/La7L2l+lpRZBmY4kfbQ0M
	 QXDUV56NG86lQ==
Message-ID: <sashiko-outbox-275258@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/12] clk: sophgo: sg2042: Watch the input divider for
 rate changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Han Gao" <gaohan@iscas.ac.cn>
Cc: devicetree@vger.kernel.org, linux-pci@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-sg2042-pisces-v1-4-f0466c2bda53@iscas.ac.cn>
References: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
 <20261216-sg2042-pisces-v1-4-f0466c2bda53@iscas.ac.cn>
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
Date: Thu, 17 Dec 2026 12:49:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: sophgo: flag-space collision on BIT(3) in
  sg2042_clk_register_muxs()
--

commit e7e82a0be6da0d7c6fd854197692ca7224e3d62f
Author: Han Gao <gaohan@iscas.ac.cn>

clk: sophgo: sg2042: Watch the input divider for rate changes

This commit moves the SG2042 mux rate-change notifier from the mux clock
itself to its primary input divider, restores the parent only if the
notifier switched it, and passes CLK_MUX_READ_ONLY to the mux helper for
read-only muxes.

> diff --git a/drivers/clk/sophgo/clk-sg2042-clkgen.c b/drivers/clk/sophgo/=
clk-sg2042-clkgen.c
> index 6abc2c973c490..8a381dca24ead 100644
> --- a/drivers/clk/sophgo/clk-sg2042-clkgen.c
> +++ b/drivers/clk/sophgo/clk-sg2042-clkgen.c

[ ... ]

> @@ -979,15 +976,18 @@ static int sg2042_mux_notifier_cb(struct notifier_b=
lock *nb,
> =20
>  static int sg2042_clk_register_muxs(struct device *dev,
>  				    struct sg2042_clk_data *clk_data,
> -				    struct sg2042_mux_clock mux_clks[],
> +				    const struct sg2042_mux_clock mux_clks[],
>  				    int num_mux_clks)
>  {
> -	struct sg2042_mux_clock *mux;
> +	const struct sg2042_mux_clock *mux;
>  	struct clk_hw *hw;
>  	int i, ret =3D 0;
> =20
>  	for (i =3D 0; i < num_mux_clks; i++) {
> +		unsigned long flags;
> +
>  		mux =3D &mux_clks[i];
> +		flags =3D mux->hw.init->flags;
> =20
>  		hw =3D __devm_clk_hw_register_mux
>  			(dev,
> @@ -997,11 +997,11 @@ static int sg2042_clk_register_muxs(struct device *=
dev,
>  			 NULL,
>  			 mux->hw.init->parent_hws,
>  			 NULL,
> -			 mux->hw.init->flags,
> +			 flags & ~CLK_MUX_READ_ONLY,
>  			 clk_data->iobase + mux->offset_select,
>  			 mux->shift,
>  			 BIT(mux->width) - 1,
> -			 0,
> +			 flags & CLK_MUX_READ_ONLY,
>  			 sg2042_mux_table,
>  			 &sg2042_clk_lock);

[Severity: Low]
Does splitting CLK_MUX_READ_ONLY out of mux->hw.init->flags collide with
CLK_IGNORE_UNUSED?

Both CLK_IGNORE_UNUSED (a core clk flag) and CLK_MUX_READ_ONLY (a
clk_mux_flags bit) are defined as BIT(3) in include/linux/clk-provider.h.
If CLK_IGNORE_UNUSED is set on an SG2042 mux entry, this masking will
silently drop it, register the mux read-only, and skip its notifier.

Keeping mux flags in a separate u8 mux_flags field in struct
sg2042_mux_clock, matching div_flags in struct sg2042_divider_clock,
would avoid mixing the two flag spaces.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-sg2042-pis=
ces-v1-0-f0466c2bda53@iscas.ac.cn?part=3D4
