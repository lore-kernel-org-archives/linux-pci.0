Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.95.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438886;
	b=GZTA5VHqb17Ik/9M79Gbkpg0NdZ0g6adY4HxIzA0QsqzZZYThDMDJrPJshc046q8HDI3
	 UU/Zfr2Vqa8H7+M4Mlos4mjRnXRkMRb8tbQuMyNRqHCwizMu9ouB6ViJZeasXoSGG//S8
	 N4i/IbWIIx/g7FMjb/gWB6mfs6q2RwO5GHR6osZGc9IAVXKEIVy6mELY2+PdOCvXlzhVL
	 zBogz6X8N/J3ojGCAj+El18suaXOw5NwJaqVl3hr8fZStBy5JTnd5p5JJa8lhj4FoTKLb
	 5vo+0d5/wFRNq42RNAjTq3wektrgb9XrHVSvhB9v81cneuP4PfG2UllF2cgCV6mSITA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438886;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FtK4tRrSSbO6iFLKD4VTyu1glu/lIETh4R0UC5YnKWk=;
	b=IBvnVFKAh/tIgElR8WYJlmEBuer+yhLZ8vpiPE4GPLInm8A4LR7J0wATd+WjwDGgWNna
	 H8h5ArwDVweJJbz4pbeIhXtWP/YbLe8n357E3hkZK6TiMtg0vat6MxjMzjG5AqkeGE0eB
	 jJnLndmSC0R5GjUKO5pTaRNbGye2X8gEIwxrlNcUCedqJMBmQ545HEMKQxgYivwClIXUA
	 cQZYM6rSiuC5+kpBUL8Qd4HgatMCcbhZSf6CtPA7T4iDsOE+PMjOhWDnGHxzT3Xv89ErV
	 K32OlxS1nDBZMUEMS9wQzVdWm3E6ThhMzd1vIKSQsGGHqEWvu8VlGtGhFvrLveKAC0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.95.204
Received: from mailout1.hostsharing.net (mailout1.hostsharing.net [83.223.95.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6474606A31F
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 06:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6474606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout1.hostsharing.net (Postfix) with ESMTPS id 5C0E539E;
	Mon, 28 Dec 2026 07:21:17 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 42D086010EAF; Mon, 28 Dec 2026 07:21:17 +0100 (CET)
Date: Mon, 28 Dec 2026 07:21:17 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Lokanadha M R <lokanadha.r@oss.qualcomm.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Brian Norris <briannorris@chromium.org>,
	Manivannan Sadhasivam <mani@kernel.org>, linux-pci@vger.kernel.org,
	venkata.kakani@oss.qualcomm.com,
	ganapatrao.kulkarni@oss.qualcomm.com, trilok.soni@oss.qualcomm.com,
	jonathan.cameron@oss.qualcomm.com, ashok.raj@oss.qualcomm.com,
	rathodpriyank@google.com
Subject: Re: [PATCH v3] PCI/portdrv: Don't clear bus mastering enabled before
 probe
Message-ID: <azH_3apYE3UXsaGo@wunner.de>
References: <20261228-portdrv-keep-bus-master-v3-1-92af953ba2cd@oss.qualcomm.com>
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
In-Reply-To: <20261228-portdrv-keep-bus-master-v3-1-92af953ba2cd@oss.qualcomm.com>

On Mon, Dec 28, 2026 at 10:26:49AM +0530, Lokanadha M R wrote:
> +++ b/drivers/pci/pcie/portdrv.c
> @@ -364,12 +369,14 @@ static int pcie_port_device_register(struct pci_dev *dev)
>  
>  out:
>  	/*
> -	 * With no child services, we shouldn't need bus mastering or any IRQ
> -	 * vectors we allocated.
> +	 * With no child services, we shouldn't need any IRQ vectors we
> +	 * allocated. Clear bus mastering only if it wasn't already enabled
> +	 * before probe.
>  	 */
>  	if (!capabilities) {
>  		pci_free_irq_vectors(dev);
> -		pci_clear_master(dev);
> +		if (!bme_set)
> +			pci_clear_master(dev);
>  	}

This looks more complicated than necessary.  You want to keep BME set
if there are child devices, so just use:

		if (list_empty(dev->subordinate->devices))
			pci_clear_master(dev);

Then you don't need a register read or the bme_set variable,
the intention of the if-condition becomes obvious and
the probe order becomes irrelevant.

Thanks,

Lukas
