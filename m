Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.133.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120410;
	b=xPTFKOr2PWXFOgyJxQY67BWKzms5JLR/oDX7qaBe9SVJn/FZLULn1G6uuk958ncSy8LP
	 YOh66h4b/rnbNoodBwUJ8SW0mE9rjyR3xOhg0IOwFolCC8x81YSvQZH7DZBV+ukikPX77
	 fvABhHhc2PF3Ft4GuYAT6KtulsAXZ8TNVQJNMtU+8+Ce2ztXOlITk7YFCxfX4VFTgrhek
	 /AQzjRw4C859fVkSmw6HY7/mgHujAgzsNm3Jx9q2yeYT9j4t/87z9ddLrDIlcXagh8ng0
	 3e7V3MFcYz83adNeEtvD4KeBq2ibo31xdCyYPxcfiuEY1EozGXleFCRwjzy9e3aZC0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120410;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=od6KD4fXaFHczV/qYyx7oe1lWUqgQCdDgHA0SBSgRBU=;
	b=fHlqkNVtBgQQWYTaEjJJqAIfmefDbhp6PZg91+v4FyYwIHrXF8wwQhtJrYk3ZZM6JkT0
	 U0Co0CF4X8NmEasSJ5KA11uxleNe4LIUv/0ytMVx0X1uqaLtCEC6fmjrc5f6iOj9rS3Xz
	 TKrfZ1vQNS4vgnvzSG5aW7BBuFreEYcCbLyKrv8esyOnliMshecPVgZ9AJU+LgmxsGSez
	 tak2LwymidWCJyzxHk8RwI6Ve2UP4jatkfMVqWM3OuEF5jOFlN7c+OBQdk+MLOjQPvvt9
	 qP0apVvTAIclDjRkFi3pawDeiQziPOOtVJHmYcoYaJHabCvrDE5/lw8cK/QJgh3PN0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=144.76.133.104
Received: from mailout3.hostsharing.net (mailout3.hostsharing.net [144.76.133.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD297606A31A;
	Tue,  1 Dec 2026 10:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD297606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout3.hostsharing.net (Postfix) with ESMTPS id D031DC26;
	Tue, 01 Dec 2026 11:20:07 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 85A39602095E; Tue,  1 Dec 2026 11:20:07 +0100 (CET)
Date: Tue, 1 Dec 2026 11:20:07 +0100
From: Lukas Wunner <lukas@wunner.de>
To: xianhutan@asrmicro.com
Cc: linux-pci@vger.kernel.org, bhelgaas@google.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI/PM: Reject invalid PMCSR when checking PME status
Message-ID: <aw6fVxkpUjuD3zV5@wunner.de>
References: <20261201072501.2340605-1-xianhutan@asrmicro.com>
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
In-Reply-To: <20261201072501.2340605-1-xianhutan@asrmicro.com>

On Tue, Dec 01, 2026 at 03:25:01PM +0800, xianhutan@asrmicro.com wrote:
> +++ b/drivers/pci/pci.c
> @@ -2323,6 +2323,7 @@ void pcie_clear_root_pme_status(struct pci_dev *dev)
>  bool pci_check_pme_status(struct pci_dev *dev)
>  {
>  	int pmcsr_pos;
> +	int rc;
>  	u16 pmcsr;
>  	bool ret = false;
>  
> @@ -2330,7 +2331,10 @@ bool pci_check_pme_status(struct pci_dev *dev)
>  		return false;
>  
>  	pmcsr_pos = dev->pm_cap + PCI_PM_CTRL;
> -	pci_read_config_word(dev, pmcsr_pos, &pmcsr);
> +	rc = pci_read_config_word(dev, pmcsr_pos, &pmcsr);
> +	if (rc != PCIBIOS_SUCCESSFUL || pmcsr == 0xffff)
> +		return false;
> +

You can just use PCI_POSSIBLE_ERROR() instead of checking for 0xffff.

I'm not sure whether checking the return value is necessary or useful,
usually checking for PCI_POSSIBLE_ERROR() is sufficient.

Thanks,

Lukas
