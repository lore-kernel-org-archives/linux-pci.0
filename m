Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.133.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798050388;
	b=lfIvMbkzqEyJGNHDuJG9lP5Fzidgm17NYdCmbDtViPzaLxEAg0rvVx1lyJgtJT5VB28z
	 Ul8hfgaSEL+2yhAeO03Mb2qr0EM5x7SWaI+FvZig7H6XZCE6QR2+LuHISwZuwLttxzeUR
	 gq4CJDiEds7DaU9+0ivXPAovlVVWvV67JMtJEwYIacZgOV/Izk1Ohi9I7LtKdp/deul1e
	 Z6/Vu/C/Z0WMZm/sOG6ZZI7VjRzANTELkDdu5xwu2uW6LNQoMg1MoEyQ5BbNbSKHX0gcU
	 fy4qn5xsMY0X7/104DZEo12aRDDtGD02fFFYfhWt+ynfKeUd0ykJ8M98zccoo0bLdzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798050388;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KDYJnrn/luDCZgSeFiLi9pun4vl058XfsLQM0Q+i8oQ=;
	b=lfpPiUfjI4joZTjEN6uMmBuhKQN0y1XqgEMbk0diZyRjjTzUvpYtpAP6b1KNZs1aek4g
	 BQt/3M6uCO8m3risQXT4fI7UONt5yJQMAQSRFN90iB9mPvRbgB5oekJeAlrER4crJ7+Fu
	 61tJEGfPeeUEr0ezwFhASq6Xy8GEK6Nyp4Zo+fLMcj78JRet5CgOZAAhLnavbiuBPMdBo
	 goCshUVjgXs8QeE2tHDPD9LbXQXo6wysEh/WIw57TKTnxBemf1DW605GylujK53CnM8Wb
	 2P6f89ihXjTdQSCOKxPRqLnqF0NKVkvpT15e8U7vUo4Vzva9V3EK1S1VLa4mOaqmRwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=144.76.133.104
Received: from mailout3.hostsharing.net (mailout3.hostsharing.net [144.76.133.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4872A606A31A;
	Wed, 23 Dec 2026 18:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4872A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout3.hostsharing.net (Postfix) with ESMTPS id B6802D6D;
	Wed, 23 Dec 2026 19:26:23 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 6FEA96017A60; Wed, 23 Dec 2026 19:26:23 +0100 (CET)
Date: Wed, 23 Dec 2026 19:26:23 +0100
From: Lukas Wunner <lukas@wunner.de>
To: joshua.s.warren@gmail.com
Cc: Sukhdeep Singh <sukhdeeps@marvell.com>,
	Igor Russkikh <irusskikh@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>, linux-pci@vger.kernel.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net v4] net: atlantic: drop redundant PCI state restore
 in atl_resume_common
Message-ID: <aywST1ORDjfDVKUr@wunner.de>
References: <20261223-atlantic-net-v4-v4-1-ede15a635648@gmail.com>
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
In-Reply-To: <20261223-atlantic-net-v4-v4-1-ede15a635648@gmail.com>

On Wed, Dec 23, 2026 at 11:59:19AM -0600, Joshua Warren via B4 Relay wrote:
> +++ b/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
> @@ -400,17 +400,11 @@ static int aq_suspend_common(struct device *dev)
>  
>  static int atl_resume_common(struct device *dev)
>  {
> -	struct pci_dev *pdev = to_pci_dev(dev);
> -	struct aq_nic_s *nic;
> +	struct aq_nic_s *nic = pci_get_drvdata(to_pci_dev(dev));

More succinctly:

	struct aq_nic_s *nic = dev_get_drvdata(dev);

>  	int ret = 0;
>  
> -	nic = pci_get_drvdata(pdev);
> -
>  	rtnl_lock();
>  
> -	pci_set_power_state(pdev, PCI_D0);
> -	pci_restore_state(pdev);
> -
>  	if (netif_running(nic->ndev)) {
>  		ret = aq_nic_init(nic);
>  		if (ret)

Reviewed-by: Lukas Wunner <lukas@wunner.de>

Thanks for fixing this and sorry for the breakage!

Lukas
