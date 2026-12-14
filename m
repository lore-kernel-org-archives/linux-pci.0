Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269841;
	b=EtWEcsgibp3RQXOYu2bftdZL0SgYpjBGxarioxor94f9o4tWO7vJA0T4VL3oYG7hElJc
	 A8iqgU5FBZraPi9MuTdgTGumnHfhMdb/y8I1LM48ETxYiqwso24LmjFBMwfqjTrYKJDHL
	 sPlRSsCQjylZXqLh9zqbedEq6JXS+7fH7e8vhv8OZ2StYn8RF5HFyiWWfqiCCo1qHzf87
	 WdqQYJwtH56m1Y8eC6Yn7DXOhD7A8F7qKgE4fD2ULeWp0hafi+h4I6h0ldecAFN+VriMP
	 iS+/pv7+neLagwySMHjHG69qrHWgfW1/XkcNtbhYJ0N1Z4x2s0ppzi+4G6Wo4bbjtxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269841;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=nk8+GsegqTcZyx81p+XRfinU/djKU3xboCRn8h7YdFQ=;
	b=V35u7k9sE0xp2YL+EniCUP3nkyazUU+fTYHnDO636QDOdUgVTxpJV85C6xR0bP7XpPiK
	 ar796kFrIzBgoaH2hIboZlKu4wAoEis6CGtXsiH9W70jhM/VOVcTUQbzr/PlqvvMEGJFr
	 scWoWjYuJwfgk3U15bD+aj0KrXz2UzX+3+jGS7NjKiUUEIY5mPL1wVvMdeeyEwiHwpXQa
	 c/V2zCNrC0P4at+1B97rTqIReNxCzgDaTBbYmfacW2S6OfA6qElt194Wge8gM5EyX6a/F
	 t0NejWteYg7FFo2H3qvsVLasiIIQLLiaECNhoPPXGyGXgJx6ZYbwmXnoq9T+Gh3i3kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DvSaiC5Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F084D606A31D;
	Mon, 14 Dec 2026 17:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DvSaiC5Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D73F1F00936;
	Mon, 14 Dec 2026 17:37:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269840;
	bh=nk8+GsegqTcZyx81p+XRfinU/djKU3xboCRn8h7YdFQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=DvSaiC5QKXX/rxIZfXWToc1D+J4LK4Es/lEiZVtPB6heyZt6rL+jQuuBjJHceie6U
	 F5KLaSO02QPoyj4wH2w9LU6lPux2+wGOv3T1MuWXAdsggZ/joNhQ7X0fXVQKhWZ8qf
	 7+ZRZO9Zec5MNSSBGp/6wtheXXcF033iWDU78bojRcwnHwxzP7VV8J0UBV3un2WeAV
	 fg0n4jw3Cn4ulwHh1gL2vJncKkLgSFixeiZzuLIPjgTsSQz6l1C2n4DCSnU0zPYv9G
	 vmRAT6q5+jVDAMH2hGFhcJ6jlBXZQGBDLXy/0dUeSuNIrEhco3Ws5d92Sx2foFEDct
	 rTV9Dk1SEZL+w==
Date: Mon, 14 Dec 2026 11:37:19 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	Yang Siyuan <hsyysy@163.com>
Subject: Re: [PATCH 1/1] PCI: Restore resource when firmware address is
 outside bridge windows
Message-ID: <20261214173719.GA2471756@bhelgaas>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209235848.2707-1-ilpo.jarvinen@linux.intel.com>

On Thu, Dec 10, 2026 at 01:58:47AM +0200, Ilpo Järvinen wrote:
> pci_revert_fw_address() moves the resource to the firmware address and
> clears IORESOURCE_UNSET before looking for a parent resource. When the
> device is behind a bridge and no bridge window contains the firmware
> address, it returns -ENXIO and leaves the resource at the firmware
> address without IORESOURCE_UNSET, although nothing was assigned. Only
> the conflict path restores the resource.
> 
> Restore the original range and IORESOURCE_UNSET on both failure paths.
> 
> Fixes: 0e3281839742 ("PCI: Sanitise firmware BAR assignments behind a PCI-PCI bridge")
> Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
> Cc: stable@vger.kernel.org

Applied to pci/resource for v7.5, thank you!

> ---
> 
> Cc: Yang Siyuan <hsyysy@163.com>
> 
>  drivers/pci/setup-res.c | 19 +++++++++++++------
>  1 file changed, 13 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/pci/setup-res.c b/drivers/pci/setup-res.c
> index 376f09630a4a..0aed0cdca1af 100644
> --- a/drivers/pci/setup-res.c
> +++ b/drivers/pci/setup-res.c
> @@ -206,6 +206,7 @@ static int pci_revert_fw_address(struct resource *res, struct pci_dev *dev,
>  	struct resource *root, *conflict;
>  	resource_size_t fw_addr, start, end;
>  	const char *res_name = pci_resource_name(dev, resno);
> +	int ret;
>  
>  	fw_addr = pcibios_retrieve_fw_addr(dev, resno);
>  	if (!fw_addr)
> @@ -222,8 +223,10 @@ static int pci_revert_fw_address(struct resource *res, struct pci_dev *dev,
>  		 * If dev is behind a bridge, accesses will only reach it
>  		 * if res is inside the relevant bridge window.
>  		 */
> -		if (pci_upstream_bridge(dev))
> -			return -ENXIO;
> +		if (pci_upstream_bridge(dev)) {
> +			ret = -ENXIO;
> +			goto restore;
> +		}
>  
>  		/*
>  		 * On the root bus, assume the host bridge will forward
> @@ -240,12 +243,16 @@ static int pci_revert_fw_address(struct resource *res, struct pci_dev *dev,
>  	if (conflict) {
>  		pci_info(dev, "%s %pR: conflicts with %s %pR\n", res_name, res,
>  			 conflict->name, conflict);
> -		res->start = start;
> -		res->end = end;
> -		res->flags |= IORESOURCE_UNSET;
> -		return -EBUSY;
> +		ret = -EBUSY;
> +		goto restore;
>  	}
>  	return 0;
> +
> +restore:
> +	res->start = start;
> +	res->end = end;
> +	res->flags |= IORESOURCE_UNSET;
> +	return ret;
>  }
>  
>  resource_size_t pci_resource_alignment(const struct pci_dev *dev,
> 
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> -- 
> 2.47.3
> 
