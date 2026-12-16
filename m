Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.95.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445550;
	b=lSY22cYJ/T7etUfb1KfRysm1cNjUbdHlKy1oj4IZ4E+eElbK4Km5127DzjE8d9Fj7H3U
	 63mS/d1VJmYkx+dMtgV+bjwhsJnATGa6jWoqRf4SC/w9ULpLODR/qjIq2ePyssmJaA6Kq
	 4kHg33a5YZap6RODeJdVJe2J8W4/CaxG/TmxuPJMXzbxS0MeL8XpH5i/ZWz86+TWuY72C
	 wlpmYRXjNlPYcpuY1d8Q1BVPH/WRQswFTy/L/RPV/oKUoVSJFFWKugsGS2ymG8saRB1Y4
	 jxWXzest0njXe+8OGE2KpQrU82vgFk2Vgv6nI9/J1Co+WTVBHetoil49SqeuRWGCgLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445550;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hsqYwmsLE4e10SnLpoZD+hvnCjeGr9uIcKOT5zdj3dU=;
	b=SUPshr+8dLuaGRlZyRUrf9IVmxwG6oTCgfnVS99WciUKSj/z5I8a9ofnXz09p7o5LBO/
	 juhV8nD3HM3KXDoUlahASNUBLrJFlGvI/79Tj8OHot6q1oYLwxq4EfUu8p02q2dmjZxe7
	 fysX5LfBVQO/egrJEDMLq7dYLb3QsrosKwZMI3jcqfXrMtqqdSxPhIoFPbahQ0w3cnzWJ
	 dDBKl4eFDvVpMxGFDlamgSl6mGHCkHN4InjN+xeIbE9Nifg7rbGNWb0YnGMCC4EYsBBso
	 SyToeI8w7Qp9TgTnKxH41PcOjzPt+eGWCvgd3UMqXli7WYNQSxodx1eZa2sN+En3LyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.95.204
Received: from mailout1.hostsharing.net (mailout1.hostsharing.net [83.223.95.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 533A6606A321;
	Wed, 16 Dec 2026 18:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 533A6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout1.hostsharing.net (Postfix) with ESMTPS id 13C401819;
	Wed, 16 Dec 2026 19:25:47 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id F1413603E03F; Wed, 16 Dec 2026 19:25:46 +0100 (CET)
Date: Wed, 16 Dec 2026 19:25:46 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Aviv Bakal <avivb@amazon.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>,
	Bjoern Doebel <doebel@amazon.de>, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, Zeev Zilberman <zeev@amazon.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 1/3] PCI/PM: Keep hotplug ports out of D3 if they
 can't signal PME from D3hot
Message-ID: <ayLXqjD6qCCPVuUr@wunner.de>
References: <20261216120436.3025160-1-avivb@amazon.com>
 <20261216120436.3025160-2-avivb@amazon.com>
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
In-Reply-To: <20261216120436.3025160-2-avivb@amazon.com>

On Wed, Dec 16, 2026 at 02:04:34PM +0200, Aviv Bakal wrote:
> +++ b/drivers/pci/pci.c
> @@ -3077,6 +3077,14 @@ bool pci_bridge_d3_possible(struct pci_dev *bridge)
>  		if (platform_pci_bridge_d3(bridge))
>  			return true;
>  
> +		/*
> +		 * pciehp masks the hotplug interrupt on runtime suspend and
> +		 * relies on PME to resume the port on a slot event. A port
> +		 * that cannot signal PME from D3hot is not resumed.
> +		 */
> +		if (bridge->is_pciehp && !pci_pme_capable(bridge, PCI_D3hot))
> +			return false;
> +

Is this really pciehp-specific?  If a bridge can't signal PME from
D3hot, it probably shouldn't be put into that state irrespective
whether it's hotplug-capable.  It might want to signal wakeup
for other reasons than a hotplug event.

> @@ -3279,6 +3286,9 @@ void pci_pm_init(struct pci_dev *dev)
>  		pci_pme_active(dev, false);
>  	}
>  
> +	/* pci_bridge_d3_possible() looks at pme_support */
> +	dev->bridge_d3 = pci_bridge_d3_possible(dev);
> +

I'd drop the code comment.

Thanks,

Lukas
