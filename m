Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237473;
	b=o0cVIL2zmnTe3QcVaDLXZLvamQhoowaHxb8unr51JGqrxJlBrl2jDgzIATpSVNObxnQQ
	 L9OQGfDZ3BZT4uWqbdlk3d2GrniWHqZjhXSlGbNwLXB/UGpHSqaIM/EQGlklxbM7EecbT
	 BZmGuuFyFD7lnKohqo9oltt1W9LWz/cMRn/LAcinv4hKY0CECYPvVjZfzCHB9KppQfFbV
	 wIWFxyo2anEE227N3FjFiXIomjcTM65gPIrL6TJjtgehUPIl9f6nepqosJJYhwItGGW70
	 6pS752MahNsZWfSvHLzEOYTJZLPBozq6AhLXMaAlYvTRKrfrbW3Sun9VhBocn+0vvdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237473;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=Byhb6aYwjU1Eta6Ev+FXdXFJkPQFOHMKmPKfug4EaIY=;
	b=id/1WdC5Gmu0c1BDoRZFEaFxU5mflcCH6pmDcJRzZR+YChn8B6/7N9MRaYAcvock0ZB/
	 DJB1kEPW9R+PZ3QSan1Dt/W7g25GL3ZgqGX9/vgp7+tUiCM10KI6gtqmgKuC/CIa9Owou
	 AJwINzJX53w1hJIjSl2HHIYGT7cI2VJaMAgEYu2xolPOERocGFPScwjuVd+ghO+xOW7Kl
	 3159Bgm4PoNB7OF0+aqRlK//s9Bsud7oVckoVtIwCyvQR3Ed5Ioag8H9KeJSzqIYse+hf
	 nne3p8oCYYaUt3JhcWa8hQ9aGcYWGY+xXlZ0LH/qu60LBbsCFzJ1LWi0H+5b9z1FpRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YB6U4+qk;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D69606A691
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 18:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6D69606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YB6U4+qk
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id CED37C01338;
	Wed,  2 Dec 2026 18:51:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B314D6075F;
	Wed,  2 Dec 2026 18:51:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9E51711EA05CD;
	Wed, 02 Dec 2026 19:50:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796237463; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=Byhb6aYwjU1Eta6Ev+FXdXFJkPQFOHMKmPKfug4EaIY=;
	b=YB6U4+qk0n8STnyOs4RYtB0Z1hX83e6I+A6uswaWet58zAB9RxEoy8HEnBsLURs4TlMvtQ
	+Sr439ilBDbS07LlGpXqrIkS/afbXaoaW4V4ruyd5+YxLzE4mWrb3LPPl/vC3qXK2Py1Zn
	GWEWFH0pTp3hcXm+bcnr7wTaTwZNknDcMZ4DjBpMlk6h0FMAQhEH2CAJ9hW3fgLd2yanMB
	A01Ai6q02sPTf9u6Cx0H1jnasndHZ+Fo8IAXLTVJyzjuqA4no3FB8Fh6QrxBCTXunVWz5x
	30LcFeY6VIrHT72S2/ne3sEKU9hNLeNtB7xtcmZZMKuvnY9C9T54qI/Uhx1Bmw==
Message-ID: <84a0c06b-134d-44be-865e-dc7c8d072b4a@bootlin.com>
Date: Wed, 2 Dec 2026 19:50:56 +0100
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: stmmac: intel: Do not call pcim_enable_device()
 on resume
To: arina.kharlamova@mbzuai.ac.ae, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Bjorn Helgaas <bhelgaas@google.com>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Philipp Stanner <phasta@kernel.org>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-pci@vger.kernel.org
References: <20261201-s2p-d103-v1-1-4304d05f8af8@mbzuai.ac.ae>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261201-s2p-d103-v1-1-4304d05f8af8@mbzuai.ac.ae>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/1/26 20:14, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> intel_eth_pci_resume() calls pcim_enable_device() although the device
> is enabled in probe and intel_eth_pci_suspend() does not disable it.
> Since commit 77f79ac8de0f ("PCI: Remove struct pci_devres.enabled
> status bit") each call raises the enable count. Since commit
> f748a07a0b64 ("PCI: Remove legacy pcim_release()") each call also adds
> a pcim_disable_device() devres action. Both pile up with every
> suspend and resume until the device is unbound. The call does not
> touch the hardware, because the enable count is already above zero
> there.
> 
> The device stays enabled across suspend, so drop the call.
> 
> Fixes: 77f79ac8de0f ("PCI: Remove struct pci_devres.enabled status bit")
> Fixes: f748a07a0b64 ("PCI: Remove legacy pcim_release()")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---
> I found this while checking the other drivers that call
> pcim_enable_device() again on resume, after the discussion of the t7xx
> fix:
> https://lore.kernel.org/all/20261201-s2p-d64-v1-1-c9147b2eedb0@mbzuai.ac.ae/
> 
> With the help of an AI coding assistant (Claude); I reviewed the
> analysis and the fix. Not triggered at runtime. Compile-tested only,
> not tested on hardware.

I _think_ this is correct with my limited PCI knowledge, however can
you audit as well the stmmac_pci_plat_resume() call ? [0]

It does the same thing but with pci_enable_device instead of
pcim_enable_device(), and maybe the right way is to get the generic
stmmac helper correct and use it in the intel glue ? Just an idea.

[0]: https://elixir.bootlin.com/linux/v7.4-rc2/source/drivers/net/ethernet/stmicro/stmmac/stmmac_libpci.c#L28

Maxime

> ---
>  drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c | 6 ------
>  1 file changed, 6 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c
> index fcd8008545c2..d624f61a35d9 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c
> @@ -1269,15 +1269,9 @@ static int intel_eth_pci_suspend(struct device *dev, void *bsp_priv)
>  static int intel_eth_pci_resume(struct device *dev, void *bsp_priv)
>  {
>  	struct pci_dev *pdev = to_pci_dev(dev);
> -	int ret;
>  
>  	pci_restore_state(pdev);
>  	pci_set_power_state(pdev, PCI_D0);
> -
> -	ret = pcim_enable_device(pdev);
> -	if (ret)
> -		return ret;
> -
>  	pci_set_master(pdev);
>  
>  	return 0;
> 
> ---
> base-commit: c712df600d056cc35ef7621e43c8e12513bae886
> change-id: 20261201-s2p-d103-40aa9498b98d
> 
> Best regards,
> --  
> Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

