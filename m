Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.95.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286995;
	b=mBQpkjAJxFAAN+OQbDoclQ4NGNqYd6zq7KLWHQ+82hr0e3xhlskggfEIMVEgy1noJtgG
	 POxoDf7iOeCJr78D/rh+Gf4d+q+DLQVX2rJcqGKt6bu+yn+X3oPaBth2i3jQFlkNv4Tzk
	 mpyrqtx9lVpuCGvJImXutURq79+B3zVPUcC+hUKilwlBjimOyMuqnvgg9ihDGw7vT4B0Q
	 aVnv3jjbUx8sTXE78eXTyd68zxE6AVlzFhuw0V37SrPsZOwTLxYr3hgbstuI7jhkwQK9d
	 JeHhzkIFrPfKrh3clfE2b+1uzmIyNtvsZ2itKrjEy3uq6tSgkYtzi8tJjdto3ETx9Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286995;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cXkeMODZP1pLWtY1AbCZoQSy1nCmetJf0s0HQQt8h+0=;
	b=djKx8cj/uixNEHh3wO8wuF7zruKtBExd84EjTQNZjx9kLYXA4/bVw9NjYHiZTJbMZ35D
	 nqqrezu98VlHPUs8WuLHTvkLUys8Nd4KMDNZ56BXWFdr9700E11bnK+OGsaBWktgCZ98m
	 BcwkWGsh3Z80PtmVK04mP/v5CWD7OI/wHvxClfT3egZY7TWHTOuJQTZB5+mQQ+rYDlpdI
	 rHL51ItkKcceYlthPuW5XMI7QHoH3ES4SAGH7DachPNG0Vd6A//Lhyy51XN8aYIkYhWH3
	 b+fpmWvb/ry2v5vdIj1eJW790dQEKGQBp+AKlDKW8hXlYWPWdrBDq0Z+igIyDJn6e0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.95.204
Received: from mailout1.hostsharing.net (mailout1.hostsharing.net [83.223.95.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02E5606A322;
	Thu,  3 Dec 2026 08:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D02E5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout1.hostsharing.net (Postfix) with ESMTPS id AF0E32591;
	Thu, 03 Dec 2026 09:36:32 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 976E2600E1C3; Thu,  3 Dec 2026 09:36:32 +0100 (CET)
Date: Thu, 3 Dec 2026 09:36:32 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Brett Creeley <brett.creeley@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Eric Joyner <eric.joyner@amd.com>,
	"Nikhil P. Rao" <nikhil.rao@amd.com>
Subject: Re: [PATCH RFC 1/3] PCI: Add PCI_VENDOR_ID_PENSANDO
Message-ID: <axEqENpuce1nDzsV@wunner.de>
References: <20261202-b4-pci-link-up-timeout-v1-0-04fba0824d63@amd.com>
 <20261202-b4-pci-link-up-timeout-v1-1-04fba0824d63@amd.com>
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
In-Reply-To: <20261202-b4-pci-link-up-timeout-v1-1-04fba0824d63@amd.com>

On Wed, Dec 02, 2026 at 04:43:26PM -0800, Brett Creeley wrote:
> The AMD Pensando vendor ID is defined locally by the ionic, pds_core
> and pds-vfio-pci drivers.  Add it to pci_ids.h so the PCI core can use
> it for a quirk.

Please delete it from drivers/net/ethernet/pensando/ionic/ionic.h
and drivers/vfio/pci/pds/pci_drv.c as part of this patch.

Thanks,

Lukas
