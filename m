Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.95.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491470;
	b=AhtjqFU75KRSpJPJ4iHYj3ImM9y3y+XQYv+MTqfS7ngK6/rZl14GrfaHGbjAj3jhcf0P
	 PZiKUhvnNUDih8wfEQWR5p5Mv6AyMKXUPm3ymreZPuMtdEBVuTydmOIRvzfRtjkmtth3S
	 3wE62ob5ehEpLrpUsqGtyVycRkgIQx/v8bza05/0PHz2Bbtgs14AP9KrNpthxb+jlYSl3
	 s9xVMSxqtd8PlETpkSOWaFSbR60jwF4y899R2o6WluAACZRv5/fEepjqqea22KQJVQmxd
	 78ltjfDIwnujNBrVkfshkI6sDH99nArmfR+wYb2QfGlR1LUHOK8DvVJKwu30HFzazUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491470;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cZBwkrLoJmskII2PFuQTPXXE2aDzaNcnW8ytx7/fs1c=;
	b=EqylO7P9lqLaYu+cBfQZQAvF/nWfRru4/EarwJ/YoeAJ7/uuwpVp/5+RzHSGo/UJ1MCG
	 v44X1uNRA6JZeWUqkPczqCTcAS9Jbjht7nnaajVW2ZSrImV4AWXIINhblTojOC3BkGaYG
	 S2CPyQncwQ6hMuY6DL4/dY4vj5q6oWsbTGSP+XqeCTxSVIoLRtiu6DZ8/0WNr6qpQ7WEm
	 T+4NICx+yDpy/ugBRvXmr3+DRl+iaKOv1+XtSED5B7AkYBc54+MtKbBm7RKFXG5+MVzU/
	 NHkKvOr47IDBUDEdjva5OZX5/JmEFVZw0X7EWEYC4tBuDStoyRClc4+wGhWgbQ9oabQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.95.204
Received: from mailout1.hostsharing.net (mailout1.hostsharing.net [83.223.95.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFCF606A31F;
	Mon, 28 Dec 2026 20:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AFCF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout1.hostsharing.net (Postfix) with ESMTPS id 349BB133;
	Mon, 28 Dec 2026 21:57:46 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 1B33A6000334; Mon, 28 Dec 2026 21:57:46 +0100 (CET)
Date: Mon, 28 Dec 2026 21:57:46 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Szymon Durawa <szymon.durawa@linux.intel.com>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Len Brown <lenb@kernel.org>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Nirmal Patel <nirmal.patel@linux.intel.com>,
	linux-acpi@vger.kernel.org, linux-pci@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] ACPI: PM: Honour StorageD3Enable for devices below
 VMD
Message-ID: <azLNSteL5rkusuI1@wunner.de>
References: <20261228231133.337933-1-szymon.durawa@linux.intel.com>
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
In-Reply-To: <20261228231133.337933-1-szymon.durawa@linux.intel.com>

On Mon, Dec 28, 2026 at 11:11:31PM +0000, Szymon Durawa wrote:
> Storage devices below Intel VMD have no ACPI companion of their own, so
> acpi_storage_d3() ignores the StorageD3Enable property that firmware
> puts on the VMD controller, and the drives stay in D0 in s2idle.
> 
> Patch 2 reads the property from the companion of pci_real_dma_dev().
> Patch 1 adds a !CONFIG_PCI stub for it, so patch 2 needs no #ifdef.
> Patch 2 depends on patch 1, so it would be easiest to take both through
> the ACPI tree.
> 
> Szymon Durawa (2):
>   PCI: Add pci_real_dma_dev() stub for CONFIG_PCI=n
>   ACPI: PM: Honour StorageD3Enable of the DMA device for devices below
>     VMD

Reviewed-by: Lukas Wunner <lukas@wunner.de>
