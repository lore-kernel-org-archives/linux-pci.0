Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.133.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527017;
	b=YEJ+UbNIFB29cx1fTH7UgSVFl0kyu8xSLBGesa3+sq2FTWkVcLH1nm3nxmYFEZwg98Ib
	 BMt3rDpIGpcEbh8iVhgWUwZnkus5g9GIbV5CvnSUiGW6H/Y4DdKl/GAQAlwKgAnxWL5ig
	 kOncNS1rXAwEmLk1HobMjWbAHy4HmXPay/OjgHyU4SPe0oGJkBANQcAUkanGoZiURtpsB
	 CN6WA+E1t6Z7y8lEbZXvr6Dk5ZLrP3ZltnpCge9DYF0M06lO4OEO6cD8BMrKZW22OdXjE
	 ucPYmdSc1kILQSnQ6KDaRyRqTKsctUVStizk85/oKfo2p7qEupSJHvsBvZkh+jvP+7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527017;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SgYXq7f4nT/n2WoH8QJm6wUGQczyKVXv+X06rBzRK4Y=;
	b=WRVmING+UtqaSjW5X1D7hZiH2q+ELUTMtETkTL6njd+cpQT4N/lXweDWCYgdvq90/UIv
	 ZsdislNKPVfbfNPEDovWy7cXWHC8WM1dL1VltLVEmnDWjb9ruVB9gBMBBb6tOjQler0lQ
	 yWJxN+yctrUvWjofh0jR6Di7wRAPlko01sJk527eZP1ivRHexEttWT6VIuePr9TzKhEob
	 MqXd279q73KIsfqriBaZeasa9Reo8BIZxCOaCq86hj9qgoHm59Md1zHweN5ZGUQaE4F/T
	 Pm5UsBf7WZS3YeNp+qJKEr4/fVxMBm9EibRdwUoKCStOKzX2bHu/pFeUxE/2Ip/YkNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=144.76.133.104
Received: from mailout3.hostsharing.net (mailout3.hostsharing.net [144.76.133.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E61606A877;
	Thu, 17 Dec 2026 17:03:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75E61606A877
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout3.hostsharing.net (Postfix) with ESMTPS id 0FCE6C17;
	Thu, 17 Dec 2026 18:03:32 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id D7DC66011B0F; Thu, 17 Dec 2026 18:03:31 +0100 (CET)
Date: Thu, 17 Dec 2026 18:03:31 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Aviv Bakal <avivb@amazon.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>,
	Bjoern Doebel <doebel@amazon.de>, Zeev Zilberman <zeev@amazon.com>,
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 2/3] PCI/PM: Let EARLY fixups mark PME from
 D3hot/D3cold as broken
Message-ID: <ayQV49uCJgU0KOXb@wunner.de>
References: <20261216120436.3025160-1-avivb@amazon.com>
 <20261216120436.3025160-3-avivb@amazon.com>
 <ayLYXZGcceXwQGdg@wunner.de>
 <20261217162008.4060010-1-avivb@amazon.com>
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
In-Reply-To: <20261217162008.4060010-1-avivb@amazon.com>

On Thu, Dec 17, 2026 at 06:20:08PM +0200, Aviv Bakal wrote:
> On Wed, Dec 16, 2026 at 07:28:45PM +0100, Lukas Wunner wrote:
> > Could you try using a final fixup and recompute bridge_d3 either with
> >
> > 	pdev->bridge_d3 = pci_bridge_d3_possible(pdev);
> >
> > or maybe pci_bridge_d3_update().  (The latter is actually called for
> > Endpoints below the bridge.)
> >
> > That would avoid the need for the no_pme_d3 flag.
> 
> That would work in practice, since nothing else calls
> pci_bridge_d3_possible() between pci_pm_init() and the final fixup.
> But its return value would still change after pci_pm_init() has
> called it, which contradicts its kernel-doc ("constant across the
> entire lifetime of the bridge"). Marking the device in an early fixup
> keeps it constant from the first call, so I'd prefer to keep that, at
> the cost of one bit in struct pci_dev.
> 
> If you still prefer the final fixup, I'll switch to it in v4.

I'd prefer the final fixup.

Thanks,

Lukas
