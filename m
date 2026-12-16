Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.133.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444884;
	b=YyfQ1KNVU4mUq00HaFm7Z1E5k/v6FVHPdopGkjMyYZz2FzTnumhAbDfPhI7VxaV1etl+
	 MdxMebfJFkpRJbNEcJ/98pjVREU95r0sF5v5Cmvqo8XqNX8H6MWqPlKZQgy95NRJYxg8E
	 3zPq4sA/0o0T6h9iw5H16bJg0a2R0drAsSyRBG9lpVzLe1/sYjkDyNKVVQFR57X/RDQh8
	 wI9h2iZlbVvp3xMyB1q7QydC18Z5edx+lD8Nc9AYGg9lMha7Cp8IDXSCCBhzspz169msE
	 FCxh/2ICxjnLgz8yGMQ8ZnQJMGhIggTBcxlE79eR4tCFCfQp8kv1fPpgN9m7lWm0B3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444884;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9a9dw7h3vGcvY0TJ9Or5Iap8vCx6T6hqFe28ojqzLJc=;
	b=osG1WrlWLHtVrAWXU1o9FVBOy1eXiIoOaFJC25gb7a4py7Dnfx9hE5jdwLfoRzvpjLlZ
	 Kp6ucQ2/C/CzLIrJOiQtsnSMXm6BvUq897e+kRrmcWjA8LmHTHLYghqwfThlU9HTkQhHT
	 G3Jgi6z6HWyffL4TkcN4yRkXp2V32hD0fF99722frCNi3RndGnfGR2DR+AD1xmsQ6oZXY
	 sb98mRll49hND2y32VnY1F3PPOdawcMBHS5JrwHiytkaFIh2NSfX0utz2k8kPP9hUmHj2
	 X8IMueTfwX2KSlnW+U5lkN50abq5Z8WjgXoueT8jkO9ATUjKbjaFE5TVoh+qXVT/leg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=144.76.133.104
Received: from mailout3.hostsharing.net (mailout3.hostsharing.net [144.76.133.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B74AF606A339;
	Wed, 16 Dec 2026 18:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B74AF606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout3.hostsharing.net (Postfix) with ESMTPS id C3BCFC1D;
	Wed, 16 Dec 2026 19:14:35 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 88BA1603E03F; Wed, 16 Dec 2026 19:14:35 +0100 (CET)
Date: Wed, 16 Dec 2026 19:14:35 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>,
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI/DPC: Avoid NULL pointer dereference if Root Port has
 no subordinate bus
Message-ID: <ayLVC6jv00w-EuxJ@wunner.de>
References: <20261216040921.1060098-2-rathodpriyank@google.com>
 <ayJtUyhQTkdEKJKw@wunner.de>
 <f7a5807c-a63c-595c-7454-88a11b11253f@linux.intel.com>
 <20261216180703.3046975-1-rathodpriyank@google.com>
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
In-Reply-To: <20261216180703.3046975-1-rathodpriyank@google.com>

On Wed, Dec 16, 2026 at 06:07:03PM +0000, Priyank Rathod wrote:
> For v2, I'll check !pdev->subordinate first, log that the RP PIO TLP
> Header Log is skipped, and jump to clear_status so RP_PIO_STATUS is still
> cleared. Does that look good?

The user already gets a splat on allocation failure of the pci_bus
and thus knows that functionality will be degraded.  Hence I don't
think an extra message is needed that the TLP Header Log is not
emitted.  I'd just fail silently instead.

Thanks,

Lukas
