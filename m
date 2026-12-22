Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934736;
	b=IpVNwD5YQvI3XF0aeLvHPkLT1oJGOxeLca7tLeQXSWTgj/XEJn27NyqybWv1R9NB44AQ
	 u0fMJJfyFNSSe6ZkZ2T3KjmEmaoRDt4OlYkwNUa2E3rC1F6CA5z0ykxyFBe+acxlghQBV
	 ptHeoUCHv715FsNXWP/6d/lMHBo3R1mwnvs7SQeK/0KTQNJsM0NmjC5VO6EOywo+GcTSe
	 4mCtVJQ+2qSGpp2wGMUJV1JO25R165o6RKT0gsiMYnT5J9xsMOxuIM5WFAAJ9yk2zRmow
	 n1WzsM86+9D/okAejIVCjfJzwdKIXalcoHpAun7bo3cLPRvuoXtNtimDx8s2P+okVHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934736;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=p2/junZIirseepf94ELMiG9sTtI887+EhfPmBZu4ZEQ=;
	b=1wXT6MMWQVIKYTQNkS1+kCQwsIesqmeROGvp2dAdLaX0t322NPHNAwfqzQSTrYCwHxoF
	 LsjKpcFqX367XTeZbTOaONLSLJjPHr/om4PFdjc23/vUCYtm6Q5KEPvaYqECbu0nfqym/
	 ieRKWuukKI0bH44mnuUpNqwp6dVY8m8dzwzPRlVNAT1hi1e/PdbMRZ9oIaj2DxsJOIWc4
	 4Nh2VOcUCduoE4q9Af3IIABBv2B+2bPrfHQCcuUzEc5CIeH8mn9ChIn6xPaKtXm+7euHB
	 g9uQ4CIki+ezrKydpLF/7WldeGExKzppQQ7Qi5KS+b1AWI6W4pSBKNpFN/F1Njju0yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6oRTcKE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F490606A31A;
	Tue, 22 Dec 2026 10:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6oRTcKE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 723BF1F000D9;
	Tue, 22 Dec 2026 10:18:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797934736;
	bh=p2/junZIirseepf94ELMiG9sTtI887+EhfPmBZu4ZEQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=h6oRTcKEfRcnHjo6ALrekambQLMthXHNg+6ksmyPL/Y/J27gFY0TG16l5KJuJ8lVb
	 G9LBBII3cP5tQrNm428CxLEMW25EvCTYX+pRHxOqW6yE6PXovvx6fs3en4g3QE6Vm6
	 xPsS3PZC3AF5hR8pdGLDeF3qO3OpJ5dMrd/AZStYDMTDuBit7KUKM6ZSaqZk5RbZ9d
	 457gIJAPvq33QXAhEVzPsXIc9ML4oQqjn8SOOAfpZ4NBd3Zw0nJTVdszLXM7hNLYCv
	 5i4Wf1frxEuf2s4UtI29a58SpPoCvoOjQYVRNC4uP2AEMjfQOu+ptksxHl5Nj559Ed
	 af/c1rONCFOlw==
Date: Tue, 22 Dec 2026 11:18:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Lucas Tanure <tanure@linux.com>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Yue Wang <yue.wang@amlogic.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Jian Hu <jian.hu@amlogic.com>, Igor Velkov <iav@iav.lv>, linux-pci@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH 5/7] PCI: meson: add T7 support
Message-ID: <20261222-abstract-parakeet-of-charisma-fa9ff7@quoll>
References: <20261215230037.460215-1-tanure@linux.com>
 <20261215230037.460215-6-tanure@linux.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215230037.460215-6-tanure@linux.com>

On Tue, Dec 15, 2026 at 11:00:35PM +0000, Lucas Tanure wrote:
> +	if (device_get_match_data(dev)) {
> +		ret = meson_pcie_t7_open_dma_window(dev);
> +		if (ret)
> +			goto err_phy;
> +	}
> +
>  	platform_set_drvdata(pdev, mp);
>  
>  	ret = dw_pcie_host_init(&pci->pp);
> @@ -467,6 +513,10 @@ static const struct of_device_id meson_pcie_of_match[] = {
>  	{
>  		.compatible = "amlogic,g12a-pcie",
>  	},
> +	{
> +		.compatible = "amlogic,t7-pcie",
> +		.data = (void *)true,

This scales poor and is not really readable. Use some simple enum for
variants recognition in match data.

Best regards,
Krzysztof

