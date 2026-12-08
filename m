Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703927;
	b=OAJG1XvuW/hjdXbfE7bYAc35WORvvp2ZOT2ZImNojEbDSvMQGZ4sWFf5uB8NX60S0ycG
	 UFdGTVU8+i+ygF1suIRoiVsFLYj03zZIkk7mX0YNToUajKtHmoNsZbuoLOWPkBIuo0iN9
	 hSbXyiIIEiEUhFbV8zbmwoHlOVoKMsHOr7U1FsL5L3vWnXlhDGCgVr4YEYjX0Q4Wn0P7c
	 svA8fR66LK1Y2xcKEB1xkrQpeE22mraeKgEHZnQbnCB3DgWhxo6+qs8DQa+7OJzta/TEK
	 0jGbZC+PU9eizzL53p4NalJYyL46NpgN27KrkgpTg1bYOHLJvFGcWKd9wglt5UjQ+3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703927;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qRvidA7nNPiqkf8GostArzkBiDD+HIU93uqbeDrnOCE=;
	b=VIt2R5vOTHqUJoUYi9qw7M/Nhyj4QjDWxWTP0nYCVlZE7N6qk1LIaAwezO5aEThBBv/A
	 uNjaBfz6qSRJUeBjhnL696VlcLjKXwbSDbg8OZGqM5LMk4fUxRzNfDmCJb6dA/9HZTE+h
	 pKtWYSpoFZUKfvlH3TWiunuXpSeyzzckD2te9PKbO1NyPVWeTtVzrVxWiKJrjMzU5AKiN
	 hne5gFbLKpUVFhwl8RRVYAUuGTCmjq67XPdNODiXRQmlao0wPdhn7e+k0Dv/AkNc/PT2W
	 85zRsgt0mleMr+OfRUWO0IxZ2FKzxH6WB+8xDtsH3Ql5i4433pYE6RXjKymdpuMxKyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBp13AqE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F8BF606A31D;
	Tue,  8 Dec 2026 04:25:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBp13AqE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 439A01F00936;
	Tue,  8 Dec 2026 04:25:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796703926;
	bh=qRvidA7nNPiqkf8GostArzkBiDD+HIU93uqbeDrnOCE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HBp13AqEk3txz82/S55y9JSJ+lUWr7Jyuu42pvaseRCT42XVGinaSSv1FCMHly5oi
	 e9+yNUMunXKVjOVn2g/jlaZbqoybDrKo4FaG6EN57gsFTg7ASFKVP1LPNye3y8AQfh
	 r8ANCqeYMP3DyvwSUj29fQHU4yHg3To+cswY+Rk99f/6tZel5Z+XKZYt4eC1jDfNWb
	 s7QqIQ8yKpLQblldwHyM18Ikjfti/qrHwR3jF0AkKX0y+BylZzhKgejYJdwd95sO5z
	 DLfDJTYgJ0qPIo584A7bXVe7yx9PKOU37UrY9dgVkeq7OGoWVc5J85h6UVzofWyOfj
	 CxYQQsDVDCzYA==
Message-ID: <sashiko-outbox-255736@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/9] clk: qcom: gdsc: Use GenPD hwmode to keep GDSC
 enabled across suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, linux-pci@vger.kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-1-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-1-9d9ef2e48434@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 04:25:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: qcom: gdsc: stale hw_stay_on across device detach and
  provider rebind
- [Low] clk: qcom: gdsc: missing kernel-doc for hw_stay_on in struct
  gdsc
--

commit f5c282cf6accad697fc0bcf3f00e7413db628938
Author: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

clk: qcom: gdsc: Use GenPD hwmode to keep GDSC enabled across suspend

This commit adds a hw_stay_on flag to struct gdsc and exports
gdsc_set_hw_stay_on() as a GenPD set_hwmode_dev callback so consumers can
request that gdsc_disable() skip powering down the GDSC across suspend.

> diff --git a/drivers/clk/qcom/gdsc.c b/drivers/clk/qcom/gdsc.c
> index be9c14eb7b064..7b2b9ad0485e6 100644
> --- a/drivers/clk/qcom/gdsc.c
> +++ b/drivers/clk/qcom/gdsc.c

[ ... ]

> @@ -746,3 +753,17 @@ int gdsc_gx_disable(struct generic_pm_domain *domain)
>  	return 0;
>  }
>  EXPORT_SYMBOL_GPL(gdsc_gx_disable);
> +
> +/*
> + * set_hwmode_dev callback for GDSCs that let a consumer request that the
> + * GDSC stay powered in HW across suspend, instead of being torn down.
> + */
> +int gdsc_set_hw_stay_on(struct generic_pm_domain *domain, struct device =
*dev, bool enable)
> +{
> +	struct gdsc *sc =3D domain_to_gdsc(domain);
> +
> +	sc->hw_stay_on =3D enable;
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(gdsc_set_hw_stay_on);

[Severity: Medium]
Can sc->hw_stay_on stay stuck true across a consumer unbind/rebind?

genpd_remove_device() does not call set_hwmode_dev(genpd, dev, false) on
detach, so unbinding a consumer while hw_stay_on is set leaves
sc->hw_stay_on true.

When the device later re-attaches, genpd_add_device() initializes
gpd_data->hw_mode to false because get_hwmode_dev is unset.  Subsequent
dev_pm_genpd_set_hwmode(dev, false) calls then short-circuit, leaving the
GDSC unable to power off when unused.

Similarly, gdsc_init() does not reset sc->hw_stay_on, so rebinding a clock
provider with static struct gdsc instances inherits a stale true value.
Clearing hw_stay_on on detach (or providing get_hwmode_dev) and resetting
it in gdsc_init() would keep the state in sync.

> diff --git a/drivers/clk/qcom/gdsc.h b/drivers/clk/qcom/gdsc.h
> index 2f9665b664e60..12bf74a1b2a43 100644
> --- a/drivers/clk/qcom/gdsc.h
> +++ b/drivers/clk/qcom/gdsc.h
> @@ -79,6 +79,7 @@ struct gdsc {
>  	bool				needs_icc;
>  	unsigned int			icc_path_index;
>  	struct icc_path			*icc_path;
> +	bool				hw_stay_on;
>  };

[Severity: Low]
struct gdsc has a kernel-doc comment block above it, so adding hw_stay_on
without an @hw_stay_on description triggers a W=3D1 / scripts/kernel-doc
warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-usb-pcie-g=
dsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com?part=3D1
