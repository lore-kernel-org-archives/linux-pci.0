Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033918;
	b=HOyRNB8X7widETrQkeE5nMIYGsepDujyctOOrPLtlDooPm2T7mEpLmcZjK9HBYJL2KdZ
	 DwErR+I3SHiUMLvC0kjPpYhgrxpbrpiHlKeiqgJKa23+LFgYkVYdd7zUevfvaKu/TV8/H
	 8IdfPtufU/VZQEFyIv2mvRxYVSFZJzCXxIJf97kynnOtcegMPRU7zdXNIDMRiHcPA4J/i
	 6OhBF0EPc0aX4TDgzBLUanZCRz9gbVM3oxLsQBbJfurgawO5HXHl2CqsOksW03mRPxhvd
	 kClI1m5n5rasmqClsnQJ0ucxzktqZ/jAL1eW7rzVeCym8XTDAgKWa7pWlDbZgeperiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033918;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=AnPC87H4Y37jif7/iK41GHaapKZvORRy/eGXELHibys=;
	b=4Hy/6N21IJXltAr0sGuluy4m80C2xYG3b1wXN4HUrfq3RiR8c86yPz5wCGaL7vgj9CFD
	 3mf87xr0mhLwd1GQmfVm77864yBUrvs/ukMFQeyLuBUVSCSkQJ8/2py5St54ZcMxoUvAs
	 3zcBS6fCr2+CHBM0EwpSkAWg+1JVBYdQ3DNp3EbcaVTQfcvRNBzYjWnSaAEZRfmXwDpDG
	 7xOxacaydqbTDH/FpEPa/SGC5E2WUZe8fGfE2eopmkrpJFkTetl4LNHOG1zoSLmpLz/yC
	 2NfnLgzMEJ7/8O53y54eNsBhdUR2WTGuVBmL7aY2DNdOk7FT/yoBMjXXYceje25QMqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Abvb11x7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A336606A31A
	for <linux-pci@vger.kernel.org>; Sat, 12 Dec 2026 00:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Abvb11x7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 851A61F00936;
	Sat, 12 Dec 2026 00:05:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797033917;
	bh=AnPC87H4Y37jif7/iK41GHaapKZvORRy/eGXELHibys=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Abvb11x7/t9ATq9ul8ZQ6PNyO45qOxgojz14fHwmkizWGsmeHduvmSDDSciW7FBqT
	 VhK+iSW+9MMPESchHXDlwu7P56U3eP9ku6c8KZiF5vfTgkjH4400ZsCoszh/IRgUWB
	 Nz4ZCXz4hSf3Jtlsdu+WNJThTUqeOjVm9ykEHRgklF5O+dheL+GKRrTIG8I+XDxiie
	 5wVkhyD1H/4DDTHwb5LUdCztZKQU8jQaDhxVYIT/3hb0yDvlkeOfgLF+yjh9Y0ulCK
	 XxfAJd1SD4oKPihiItQdkJdcIQgwkKnvzUl47Nv+1fSG1vG4nKtuhKgkt1rkg8LhJv
	 p4Ehh11qQdtCA==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id D908837223F6; Sat, 12 Dec 2026 00:05:11 +0000 (GMT)
Date: Sat, 12 Dec 2026 00:05:11 +0000
From: Mark Brown <broonie@kernel.org>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Arnd Bergmann <arnd@arndb.de>, Imre Kaloz <kaloz@kernel.org>,
	Florian Fainelli <f.fainelli@gmail.com>, linux-pci@vger.kernel.org
Subject: Re: silent linux-next pci_bus_assign_resources() merge conflict
Message-ID: <14fb7101-30f7-4791-ad26-4d365e66541f@sirena.org.uk>
References: <20261211212713.kErTrPVT-lkp@intel.com>
 <20261211235038.GA2137682@bhelgaas>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="/ZbbqFUtuKDGynHX"
Content-Disposition: inline
In-Reply-To: <20261211235038.GA2137682@bhelgaas>
X-Cookie: snafu = Situation Normal All F%$*ed up


--/ZbbqFUtuKDGynHX
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 11, 2026 at 05:50:38PM -0600, Bjorn Helgaas wrote:
> On Fri, Dec 11, 2026 at 09:36:17PM +0100, kernel test robot wrote:
> [see https://lore.kernel.org/all/20261211212713.kErTrPVT-lkp@intel.com]

> >      820 |         pci_bus_assign_resources(ppb->subordinate);
> >          |         ^~~~~~~~~~~~~~~~~~~~~~~~
> >          |         pci_bus_claim_resources

> This is a silent conflict with the PCI tree that affects both mips and
> arm.

> The PCI tree, which linux-next got via [1], removes
> pci_bus_assign_resources() after converting all the current callers to
> use pci_assign_unassigned_bus_resources() instead.

> But mips added a new pci_bus_assign_resources() use in
> arch/mips/pci/pci-xtalk-bridge.c via [2].

> And arm added a new pci_bus_assign_resources() use in
> arch/arm/mach-orion5x/pci.c via [3].

> pci_assign_unassigned_bus_resources() already exists upstream:
> https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/drivers/pci/setup-bus.c?id=v7.3#n2481,
> and I *think* it should be safe to amend all callers like this:

>   -       pci_bus_assign_resources(bus);
>   +       pci_assign_unassigned_bus_resources(bus);

> If that's not feasible, we can keep pci_bus_assign_resources() around
> for this cycle and deal with it later.  Opinions?

If you send me a patch I can carry it, Sasha sent me at least one of
those which I coincidentally picked up today (the MIPS one).  It needs
to also get to Linus though.

--/ZbbqFUtuKDGynHX
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCaxyPtAAKCRAv73Ows9A4
iah3AQDI2/L/zkLgBNFuaTYKeD4QclsbZbdFI3cIYREBItz2VQD7Bo3sU1OPM2Pr
jb+pb52D3yB+J85qsnH713Ovwl+tDAk=
=/jkc
-----END PGP SIGNATURE-----

--/ZbbqFUtuKDGynHX--
