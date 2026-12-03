Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.95.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287054;
	b=YR8Z0wfslLeAdrvJHa1ZK2hp6MERKkZgZ0kRmYEwVOydzX1BZq6MkF+lSAYV3tvSrkYV
	 lopsF18GA1qkEDq1oaSMQ0Z0eaVAwKwEQAo4MipstY3hHASlw8Y+y0Lh9KAzr2afot+7z
	 gwOwTuO6qFyKaFc++dMxuqaY2aQ5mJ/Z29vmGMApHOhCUD1X3jqyoA5i6Z1rOrGlgbzg8
	 BrwXreNWkj++EP82FUgLM7e0B+QMB4NjL30u54D1KUYdsY4bQRyIyJVCohDmQQmRigfly
	 XmpSF9TRweKMamjTrSQDMYrvQ6+QWb+D/bN6GkASxQIHWyX6AdRgllPbj36dZ2dd++g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287054;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LeFpRBIIdepqGRBsb5HdgsVBlMbjbDvUMbGul7VpdIg=;
	b=PspiWNBFsWbFlogen/gklipMPuXo+1rLfcXD3jRUZVr6xKoY10IqEzVvm35CtKKR/12t
	 C6tORhQgr1qCJOEOU0aqCwobK9gdv+ArEXdCUmxASvZFz2FVqdAopQeK3zCEQRch4fsu+
	 lyeTSe9gdvHjPT1Ki5bsb9Awn1W5n67BuYIeXJMkoVrcTn5fL0s7WKrOQWGvmC7z5BOJ0
	 P49BsC709tk1yaO9FI8YMyo5ax4MZc2EkWbH0pWzaX65OTC5WyqyBuN/vw0mSHZtrwxz2
	 FA9gapjACYsmdx1RWpw2krKCyyRDznjnOU/KD/yiYIbWhYutncHENpqPpm9aiyl9PFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.95.204
Received: from mailout1.hostsharing.net (mailout1.hostsharing.net [83.223.95.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF1AF606A322;
	Thu,  3 Dec 2026 08:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF1AF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout1.hostsharing.net (Postfix) with ESMTPS id 2D7722591;
	Thu, 03 Dec 2026 09:37:32 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 28715600E1C3; Thu,  3 Dec 2026 09:37:32 +0100 (CET)
Date: Thu, 3 Dec 2026 09:37:32 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Brett Creeley <brett.creeley@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Eric Joyner <eric.joyner@amd.com>,
	"Nikhil P. Rao" <nikhil.rao@amd.com>
Subject: Re: [PATCH RFC 3/3] PCI: Extend link-up timeout for AMD Pensando
 Vulcano upstream port
Message-ID: <axEqTO8ZA7iiEYky@wunner.de>
References: <20261202-b4-pci-link-up-timeout-v1-0-04fba0824d63@amd.com>
 <20261202-b4-pci-link-up-timeout-v1-3-04fba0824d63@amd.com>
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
In-Reply-To: <20261202-b4-pci-link-up-timeout-v1-3-04fba0824d63@amd.com>

On Wed, Dec 02, 2026 at 04:43:28PM -0800, Brett Creeley wrote:
> +/*
> + * The AMD Pensando Vulcano 800 AI NIC's link can stay down for up to ~12
> + * seconds after the card's SoC is reset.
> + */
> +static void pci_fixup_pensando_link_up_timeout(struct pci_dev *pdev)
> +{
> +	pdev->link_up_timeout = 20000;

Why 20 sec if only ~12 are needed?

Thanks,

Lukas
