Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547265;
	b=KlB4NkFSZYr1C6q3fUF0O2qppSy3JCTNOsJjbtpNi7MBxxSpYnQrpfplNdi3FDJAuiD1
	 NAwtpLzRAOYZ/yIqLau5mVntOH31ACwcZwldFfi4+D1p/WqvYDtqEgm+wjlJ771tB2OYM
	 GfzuZ1/mpLaueL8XHCmOUEnndK1v4bt3J4kIPma+skyiOhSdATvUak8QF3moehk9KQWGy
	 6xaqF9tE/jjnZldwwqm88ornA4plH7+3o0QK3M9Vs7bTwwasq2ZBw0HtJSunFHjKcZ7qg
	 ta+GxJHFNfa3+6dn+bdalf8IeW98Vx9dFwGgzraPZmryDMNUMJ4eUCaP//vaCKq6++Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547265;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tEanl2MnxrBK4/y6jAU4TRQaJ3JdkL9E9dvJJq1eGgc=;
	b=VaqpU9hwmRf5ztdMYtwpW8bdckgbPw2G7X20Vu9fPGxcSEGjM89L6EMfKgZ1QBzw2rMc
	 k9Eq7xTNkOKm4D7sp/EGfmt81yMWMXCiSuL76uUaxIHImGfzk3Z81UHiYr6ndkb99CTe9
	 vAKhMV8GAClanIDetI9FXWLDA9h1nCz1JTW8MTXibOhSMFGsnXloRB6HrdxF0NOTZO2pZ
	 EzHu7ROOtwTuh7oupZ69Bd2mYH5uC22AuQ6neGLPB9uQG+ao45Bl4cLeQnFZnJhadLl8W
	 ZbCWDi4mWo7wnqVpoYvERRI1PSemdeeRe+Yb0/P2ANZS3L2gim18kFInUoUB94xi+lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jr9gP2i6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A585A606A31D;
	Thu, 17 Dec 2026 22:41:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jr9gP2i6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 184711F000D9;
	Thu, 17 Dec 2026 22:41:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797547265;
	bh=tEanl2MnxrBK4/y6jAU4TRQaJ3JdkL9E9dvJJq1eGgc=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=jr9gP2i6IWFkG5wg153c1ytvYmmPzFICoYOyfN/bbSKvS/i9njw9+Px4pVUOzigtn
	 4IQrqi8afyGThAOdZVClO/TFxayKQUwEJFmjvZFfp6CmCL2JwJJxyMImDtgT3K4Pna
	 xAj4wYdZXCt0l234jN56vNcpeGrlqfimWBEimdfJN3kFlr309w90UQKqk9LPHbz1zL
	 nhYUcKkilnUA4BScWNlgjk5TEP8IcUcTdArzs0bL98+dp784HYLrQrl1N5swbQkl06
	 zkmKcTyBZp+HktnPfmXNLbB9yIcSRYFLg/yqEcnBNoFYWN4e3BJYXK3gDHGMdQjPXe
	 nQ5FEPBaHVHvA==
Date: Thu, 17 Dec 2026 16:41:03 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Yanghan Ye <yyh94306@gmail.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org, linux-mediatek@lists.infradead.org,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH] PCI: mediatek-gen3: Fix inverted max-link-speed
 comparison
Message-ID: <20261217224103.GA2783223@bhelgaas>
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
In-Reply-To: <20261211014906.2957119-1-yyh94306@gmail.com>

On Thu, Dec 10, 2026 at 05:49:06PM -0800, Yanghan Ye wrote:
> In mtk_pcie_setup(), the controller capability check tests
> `max_speed <= err` instead of `err <= max_speed`. As a result, a valid
> max-link-speed limit lower than the controller maximum (such as Gen2 on
> a Gen3 controller) is silently ignored, while a speed higher than the
> controller maximum is accepted and programmed into pcie->max_link_speed.
> 
> Invert the comparison to `err <= max_speed` so pcie->max_link_speed is
> only overridden when the requested link speed is within the controller's
> supported capability.
> 
> Fixes: ade7da14954a ("PCI: mediatek-gen3: Add support for setting max-link-speed limit")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
> ---
>  drivers/pci/controller/pcie-mediatek-gen3.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/pci/controller/pcie-mediatek-gen3.c b/drivers/pci/controller/pcie-mediatek-gen3.c
> index e2fb6e372..970efdcf1 100644
> --- a/drivers/pci/controller/pcie-mediatek-gen3.c
> +++ b/drivers/pci/controller/pcie-mediatek-gen3.c
> @@ -1205,7 +1205,7 @@ static int mtk_pcie_setup(struct mtk_gen3_pcie *pcie)

More context:

        err = of_pci_get_max_link_speed(pcie->dev->of_node);
        if (pcie_get_link_speed(err) != PCI_SPEED_UNKNOWN) {
                /* Get the maximum speed supported by the controller */

>  		max_speed = mtk_pcie_get_controller_max_link_speed(pcie);
>  
>  		/* Set max_link_speed only if the controller supports it */
> -		if (max_speed >= 0 && max_speed <= err) {
> +		if (max_speed >= 0 && err <= max_speed) {
>  			pcie->max_link_speed = err;

I think this is still somewhat broken.

"err" is an unfortunate naming choice for the DT 'max-link-speed'
value, especially since we don't explicitly check whether
of_pci_get_max_link_speed() returned an error.

of_pci_get_max_link_speed() returns "int".  Documented as "Return:
Maximum link speed value on success, errno on failure."  In fact, it
returns a *negative* errno on failures.

We implicitly check it because pcie_get_link_speed() takes "unsigned
int", and passing a negative error value is interpreted as being >=
ARRAY_SIZE(pcie_link_speed), so it returns PCI_SPEED_UNKNOWN.

I think this is the only place this driver sets pcie->max_link_speed,
so I guess it's zero unless DT has a valid 'max-link-speed'?  And
pci_host_common_link_train_delay() gets a speed that might or might
not be accurate?

I guess this is an improvement on what we had before.  But this all
seems pretty ugly.

>  			dev_info(pcie->dev,
>  				 "maximum controller link speed Gen%d, overriding to Gen%u",
> -- 
> 2.43.0
> 
