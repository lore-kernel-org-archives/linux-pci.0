Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.78.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442660;
	b=s5Q/axpTnCLJs8veF+RiVqUcJUlMvGZmZQOTkoxMGyNN/baJd7FTla8W3l2BbIIDLlw7
	 d0HS4JpmUIuD/S+/Et7oj7TZawKSoTdIr9d/HkynJMZIVjAAbpzJTP4IfppTNTjcPhjv1
	 qp8AQkhFheWztA9WAuZ7u4NL8ktgDM3xnpt5TYenItX9kCI5ZD7WycplQg3jpcaAx0dro
	 xLFPjZuy9b2JL21zWlmDdWvtGrXx3prCE9gQ1fl/YxD//EPsNWP6ZmbCVP68AjdpF1mwh
	 mfOGzEjbU2EiBVTFVIhO28WF98ImS43OdRqPa6A+/Mdgzvh25t9WH8jqpTmIUD9KZ7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442660;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0KZgbStofRFHuMRcCe/OWHf8b74P6uTt9nkz8dvR8tA=;
	b=C4Kv3rGRaHzHJmDIM8/NvwPp+Ats/OFL6uC6rbb0M24sVwC7m+glCLRj7Nv2wOKyKG+j
	 w1UUDKjlmjUuuqTA7jG74CNFI+gODqMegw9OnFOghMp47CD7m6IIzWgd5n8vJnpb2K6k8
	 uRrhdwbni1VyHsZPQ7v30vJ6cQg86ls585cS/kIV03viCSB1VSZacuWtX/G5CBUNVoNqN
	 n7DkZgqyJnv9gh38fjb7bwi0lvvfs2qDD/Gfnw4QsK65GusTBEj/5VJ9te6eYKMp+T+qL
	 kdcWzhV6xPtEJGgwxsy9vK69qiKRqJn2cL81DOfLJRBc3T0AOfWn7Sg01pzJDxPubAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.78.233
Received: from mailout2.hostsharing.net (mailout2.hostsharing.net [83.223.78.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0092606A31D
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 17:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0092606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout2.hostsharing.net (Postfix) with ESMTPS id C8B4410627;
	Wed, 16 Dec 2026 18:37:37 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id B0E73603E03F; Wed, 16 Dec 2026 18:37:37 +0100 (CET)
Date: Wed, 16 Dec 2026 18:37:37 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-pci@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	gregory.clement@bootlin.com, maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com
Subject: Re: [PATCH 2/4] PCI: pciehp: Re-enable notifications after slot reset
Message-ID: <ayLMYRfudi3j_iwN@wunner.de>
References: <20261216115906.103709-1-paul.cercueil@bootlin.com>
 <20261216115906.103709-3-paul.cercueil@bootlin.com>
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
In-Reply-To: <20261216115906.103709-3-paul.cercueil@bootlin.com>

On Wed, Dec 16, 2026 at 12:59:03PM +0100, Paul Cercueil wrote:
> pci_restore_state() after a Root Port reset can restore a stale Slot
> Control value captured while hotplug interrupts were disabled, for
> example during runtime suspend.  Unlike pciehp_resume(), the slot reset
> path did not re-apply the notification enables, so subsequent hotplug
> events such as card insertion were never signaled.
> 
> Re-apply the notification enables after the secondary bus reset, before
> unignoring link changes.

There is a patch pending which calls pci_save_state() prior to
invocation of ->reset_root_port():

https://lore.kernel.org/r/20261210234128.373447-2-rosenp@gmail.com/

Does it fix the issue you're seeing?  If it does, could you work
together with the patch submitter to get it upstream?

Thanks,

Lukas
