Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772698;
	b=CAQUneqrIcNNR3NSpC2Tfrt25S+XMXNR/t67JH/XILSLlEIAd6b//zIdjAdoyQXA9kyD
	 TUChuJI0KINggxfZywSBFxCb0M6hdJGgEqA+zWvkAjxf35TD4v6WBwwTeuixZVwhIKunf
	 jFh4XBZxRBvxY8BAYM++kqqb9iion0rep6qFNIbmug4bJpUX0nhH5mGbrm2olRIqwH5rF
	 YaUMaR/p11ElObSnm6XBT0FE0V+LEcuwYp8vhNGrz/Dx9bZMWtsIfq0A2uveLiudSGIb8
	 CmvFCpxySE0XUoAEPnaj4QknBSsUY8oNvMGOYQ/AjjsZ3C932xLNpvjCAJenAT44VZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772698;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vXccMsG8wESfsGbtTtOZWUlwegHVXw1fj9xCCIutAR4=;
	b=nrHlIm08Yhge2LEVR1JD6xmjI4djFKDxdLaWEknJxKfMzTmrwK4hFAh5N1UQdlPXxcn1
	 6Y4RRwEJUI1TIuZNs/VIj8sVEFu800ZAxgN8QghA/ev4emgqoWhnXfTjznTThjx6STmik
	 mI6aJqTFd3/bphZh3LCLOKTd02WdZp6dtumur0YAXix4ZX0KPeGIGk46uBNQ9WVf/zjYt
	 Ig2xTEwLDmHRKxvraws2/p2YwutM5l44pD93QtatCtUFVNXf9s331NXRSDzWCsHuX7c/h
	 7KQgDkaEQMaeucN1GqyyEwrgmwtkYdPQtjFUTI+HcTlLtlknyO3XT0h1Bsnzf7aWg3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdHW4y+M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8629606A31D;
	Tue,  8 Dec 2026 23:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdHW4y+M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D69E1F00936;
	Tue,  8 Dec 2026 23:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796772697;
	bh=vXccMsG8wESfsGbtTtOZWUlwegHVXw1fj9xCCIutAR4=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=GdHW4y+MCSAPWnfuI1epBin0+4KxoxuHMx3G2sEq5tbXRFER3pFEMpMqHfpoysB8h
	 4HgWq29sXdiPEatRa/lsGbHHg82dT2tw1qzz6/M9fyGxsYbay8ynRfDOGkYfCFTl2G
	 RuwDqNdf8u2jgqNNZtOy2rwXsMvY8C9oACiDO5pSthhVppy5clLZi6LQkS7DVOWqfg
	 QiYOBBVBxXgT/Agg9Fu1tD6yCr5trzdMA/q2BLB8y+NqhHZnw5TQtl6d8c5qad7tfO
	 ZSjiguGIQR5mAw+w5PMj5K9p19S0Q4FsCruHeaM0q9DTA8Gxc4uff+WwRepDMtz4RO
	 TD81+A/fwpxXg==
Date: Tue, 8 Dec 2026 17:31:36 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Mikko Perttunen <mperttunen@nvidia.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org,
	devicetree@vger.kernel.org,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v2 1/5] PCI/pwrctrl: Enable pwrctrl for devices powered
 by a power domain
Message-ID: <20261208233136.GA1610699@bhelgaas>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-b4-t264-igpu-pci-v2-1-e36cd85f4778@nvidia.com>

On Fri, Dec 04, 2026 at 12:05:13PM +0900, Mikko Perttunen wrote:
> Update pci_pwrctrl_is_required to return true for devices that require a
> power domain specified by the power-domains property, such as the
> integrated GPU on Tegra264.

Add () on pci_pwrctrl_is_required() above.

> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>

Acked-by: Bjorn Helgaas <bhelgaas@google.com>

Most of this series is pcie-tegra264.c stuff, so I assume Mani will
handle it.

> ---
>  drivers/pci/pwrctrl/core.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/pci/pwrctrl/core.c b/drivers/pci/pwrctrl/core.c
> index 0e2387cf4657..437507699beb 100644
> --- a/drivers/pci/pwrctrl/core.c
> +++ b/drivers/pci/pwrctrl/core.c
> @@ -146,8 +146,8 @@ EXPORT_SYMBOL_GPL(devm_pci_pwrctrl_device_set_ready);
>   * 1. Presence of compatible property with "pci" prefix to match against the
>   *    pwrctrl driver (AND)
>   * 2. At least one of the power supplies defined in the devicetree node of the
> - *    device (OR) in the remote endpoint parent node to indicate pwrctrl
> - *    requirement.
> + *    device (OR) in the remote endpoint parent node (OR) a power-domains
> + *    property in the device node to indicate pwrctrl requirement.
>   */
>  static bool pci_pwrctrl_is_required(struct device_node *np)
>  {
> @@ -165,6 +165,9 @@ static bool pci_pwrctrl_is_required(struct device_node *np)
>  	if (of_pci_supply_present(np))
>  		return true;
>  
> +	if (of_property_present(np, "power-domains"))
> +		return true;
> +
>  	if (of_graph_is_present(np)) {
>  		for_each_endpoint_of_node(np, endpoint) {
>  			struct device_node *remote __free(device_node) =
> 
> -- 
> 2.56.1
> 
