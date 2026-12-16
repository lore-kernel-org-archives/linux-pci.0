Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.95.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418326;
	b=t8xAKTIFkh3Fh72S/InJ7l2pbWKFvmpB+80i23r9aqVfYf4spvDrZ8q1NjMZKQgAOwOM
	 t4wm3+vhcE6pv7mimYAoLkXfZSnaIsvYAy5J1jsg/tJ8E/kfiC+eXbt2AkcUbppIfhzb6
	 6UIGXf/zWRu8mEFdKtaskmdsxgRVVC0iUuCj+vtoOeIvAG43MCtPXng8Q2yrK9aJLre4x
	 StwJVeQMwOGHY2q1sPQNieLvHftkJXMdZu6SrGH5WyAG3Ysn6oLvJEvf8YO8Mewd7Tczs
	 akI/A8HfOY3sh7L7LvhWwKmtpTeddeT9nX8VODgriAkaeQ69vmLrUVEbfMFWFGOTw6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418326;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3ayCDMRdSzUzfKdEsZS0m9W1JFaEYc+sZjLEMb/I+Hg=;
	b=t4pGblnP5SZ+ekoymYH3VI+oSKd5I+l5RYgWMhAdG3DSxWCiCAyvXWVafdM+MYRtLRoN
	 leBb6p5tcnPesWJl+zO1xssehOFdm1FY9MesDnhR4hzNc2rWrbvzA3nKxA8/tp/BEbKWP
	 OnNcERQl46yc3iSY3oA1yBN2hzu5N6I4vJ9PvSFiYRY7KVeqWnDfQHsIbJVAw+GczLDBw
	 pIeOpVgQvddkcSzrDLgxk0wmld/jqhI9vilu89+0mgz5SWbenEDXPDZdVCBEMkdiBf8YD
	 BuoILpWavfXKbRZcnaHMsYmOQl4TfOD4xXnsxLSaiq6QjshhH+06i4h9nbdicrHJjdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.95.204
Received: from mailout1.hostsharing.net (mailout1.hostsharing.net [83.223.95.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18815606A320;
	Wed, 16 Dec 2026 10:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18815606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout1.hostsharing.net (Postfix) with ESMTPS id BE619F5F;
	Wed, 16 Dec 2026 11:52:03 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id A8332603E03F; Wed, 16 Dec 2026 11:52:03 +0100 (CET)
Date: Wed, 16 Dec 2026 11:52:03 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>,
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI/DPC: Avoid NULL pointer dereference if Root Port has
 no subordinate bus
Message-ID: <ayJtUyhQTkdEKJKw@wunner.de>
References: <20261216040921.1060098-2-rathodpriyank@google.com>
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
In-Reply-To: <20261216040921.1060098-2-rathodpriyank@google.com>

On Wed, Dec 16, 2026 at 04:09:22AM +0000, Priyank Rathod wrote:
> dpc_process_rp_pio_error() dereferences pdev->subordinate to determine
> whether the TLP log was captured in Flit mode.  A Root Port may have no
> subordinate bus, e.g. when bus number allocation failed during
> enumeration, in which case an RP PIO error dereferences a NULL pointer.
> 
> - Treat the TLP log as non-Flit if there is no subordinate bus.

This means that an incorrect TLP Log may be dumped if allocation of
struct pci_bus failed.  I guess that's better than crashing, but I'm
wondering if it should be dumped at all in such situations?  Is a
TLP Log useful if its correctness isn't guaranteed?  (Honest question.)

Thanks,

Lukas
