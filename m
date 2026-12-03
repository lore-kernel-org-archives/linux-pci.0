Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.78.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288179;
	b=cpPbuki/4YNBPqgWaWBJUbDF+B4AP+Iu+Tg3A3zccjrzeQ34ioT/kU9wor7m3sxnnL1M
	 BJQkV2IiQ/6ZoXS4rjwo7I7PyzAce2y5kEJmgjZGL5Vm6GKX3fANZKEjyTgH8Q2AiVpKG
	 p3uRXGwUcSGEPiONG05YLhUyhxWzKLJosRarnZSkF+HtuyxY/GVHtMXw+QTRpSqBBQx/v
	 c0ZyYjpySZSVVnFU1YpG5MYYQzAgsny912Ctjucl5v0WyjYv/eMEi9rHFJJaI75NrcEVa
	 MHX8eKKJ/ppQi+Ryx1XKU+DRAFYWFpRp0VlqHwMN3acl+h2J/sB0CAQS5NWRLv4YM5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288179;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=shwnyD8i4m1+2Q9GyIBoyOBBX0io17m/e2r8viY1Tqw=;
	b=ixWR3zlkGxPKGXsvD7rC9BX1MZ+BcKxZ/qbPesSTMkRf+uweHJWkiCjMNceTMm3rK1bD
	 A7r1qHDPlJXNELpFHtm2/DuAQ4PEGP3a5RAi88l8z7pKZL8mR5ffjCRXjKfvE/08fCgfD
	 AzlptFrROxn0JznXJDGvsrEa0ucJXAq6TB+5/ugdynwmwlksA/RaGH6BzPJ32Fzb4Czox
	 5vviOILfk4X5w9g+VRkA/NjKirsBeHEL+ShMDYpcuTpHegKKFduwrr9wdHGSrUF/YUitZ
	 ivURRND6fC5ZBq5Ix1fnppqzF/VBPtMO+a8KwYpxncGEsNHTwMc7RkdrT5ONzdv0bAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.78.233
Received: from mailout2.hostsharing.net (mailout2.hostsharing.net [83.223.78.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA94606A322
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 08:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DA94606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout2.hostsharing.net (Postfix) with ESMTPS id 5F63378EB;
	Thu, 03 Dec 2026 09:56:17 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 4372560CFB50; Thu,  3 Dec 2026 09:56:17 +0100 (CET)
Date: Thu, 3 Dec 2026 09:56:17 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Yazen Ghannam <yazen.ghannam@amd.com>
Cc: Bjorn Helgaas <helgaas@kernel.org>, linux-pci@vger.kernel.org,
	Smita Koralahalli <Smita.KoralahalliChannabasappa@amd.com>,
	Sathyanarayanan Kuppuswamy <sathyanarayanan.kuppuswamy@linux.intel.com>,
	Keith Busch <kbusch@kernel.org>,
	Maciej Grochowski <Maciej.Grochowski@sony.com>,
	Sizhe Liu <liusizhe5@huawei.com>,
	Yicong Yang <yangyicong@hisilicon.com>,
	Sourabh Jain <sourabhjain@linux.ibm.com>,
	Oliver OHalloran <oohall@gmail.com>, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH] PCI/DPC: Document spec update on Surprise Down errors
Message-ID: <axEusX-2CN2VEmjM@wunner.de>
References: <b52d25c02c4268d2f832b74c1abbcb20a01691f3.1796212287.git.lukas@wunner.de>
 <20261202202612.GA10528@yaz-khff2.amd.com>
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
In-Reply-To: <20261202202612.GA10528@yaz-khff2.amd.com>

On Wed, Dec 02, 2026 at 03:26:12PM -0500, Yazen Ghannam wrote:
> On Wed, Dec 02, 2026 at 01:04:00PM +0100, Lukas Wunner wrote:
> > The PWG recently approved the
> > following new language for sec 6.7.6 as erratum B157, which will appear in
> > the next revision, either r7.1.1 or r7.2:
> > 
> >    "Async removal may result in a transition from DL_Active to DL_Inactive
> >     in the Downstream Port.  Error handling for this transition is defined
> >     in Section 3.2.1."
[...]
> > Document the spec update in the code comment introduced by the commit to
> > make it clear that the old spec language should not be followed by new
> > hardware implementations.
[...]
> > Fixes: 2ae8fbbe1cd4 ("PCI/DPC: Ignore Surprise Down error on hot removal")
> > Signed-off-by: Lukas Wunner <lukas@wunner.de>
> > Cc: stable@vger.kernel.org # v6.9+
> 
> Why does a code comment change need to be backported as a fix?

It doesn't have to be, I don't mind if the Fixes and Cc tag are stripped
if/when the patch is applied.

One motivation for the stable designation is that I've seen silicon
validation engineers use older kernels.  If they see the old code
comment, they'll probably go "this is fine" when observing the
legacy behavior of sec 6.7.6.  Not a strong argument I guess. :)

Another motivation was that I expected sashiko to flag a missing
stable designation.  Not a strong argument either. :)

Thanks,

Lukas
