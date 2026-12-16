Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463083;
	b=xrejl1jOVxWkLsCqd6UHD7Rj1soEfwqB/ZT9ril/OuuAFwMToFDfJxSB4XNF8sjZMqNw
	 w9scAWT5tUV56zkbl6DPAfFYxRYN2gxJi38OLWmyXpYZPHEKTh7yvG5ZxPX/U8ZOuCP1n
	 EgQ8FwHjHEWoztehdXXr+kohGCKMhnuDctID/eHcFhfK9YYedP0d+/k5rDjTt4aJuKTVW
	 NHqRH1LvOeJ6wMZVsX7fbeRzPt8taUTTGEUbZYrWMHmbVawthd77YLIUbOJ4BIZb4EqlD
	 6DtWqdttaa7cEnYNLW9CkpQs681lPZPiqq2AXKgMZNjjkKXhNfpq0+aIAJi1jSI6Wuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463083;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=jiQvbtwIQXYw0xxr9XUNXA6CU0GMvZ6i6RKCXKF113o=;
	b=D83UvbmJ7ICo+C/pLtLb3RvmLsGjqd9QXAUfVmLYpYQ1u4UWUv2UKt/MFBjMI4AT743B
	 blmpabtCY2vgyQNdKaaAtWE0TEKaURiKheci7OjaJOIIR4Ez6paD4xr/yMPw9XjwWYcAe
	 spS5sCYhwSigpuuTe98lyZQJc0wAdb9xKBhkQWGoDe23SXZa9SG2DTNjXOdQ3qbaDh5Ah
	 t2K0QQzQLmjsUZ1JEdbmUMCU5+ifbcv1p7CtjzK9YL6Xi1xYG3dN0SYhepcuAmbtt+ieC
	 wMpTjd8wQLnfV89c5dtczAQ+Q1hRkH359OqjrgSxxZPvvf0xg0ePt21rU4/3ROICcFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j2x3SKHp;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC7DD606A31D;
	Wed, 16 Dec 2026 23:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC7DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j2x3SKHp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797463082; x=1828999082;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=jiQvbtwIQXYw0xxr9XUNXA6CU0GMvZ6i6RKCXKF113o=;
  b=j2x3SKHpJInEfKtQyjaKl/n1srYkgvmEtkImTg913qO3w6nhbW1yvSlJ
   GJ0g+hOelFJE5lcLAB4dik56ATT//AQq/bUItfmivzcrM5BMvAa1k3RKq
   3CaDUDXFVJDx9LBw1lwVuoncY0/S3UsMeVdom3rLBAijLdcfLuUXLjjqY
   iN/gJ8+a3y+6Zjen2Mk4yyKlW2x9l6QOCEWOBgO+9P/KyJQ9E1/XJarlO
   pTxYHDKBjm1gNqZlfZT/E5PCj/E9Loodng3BC1mBKmTZowrB4KprfpgSQ
   xC8KMCUbPEHXBq4gFXG6FuXuUpz/MqUI7wKdBTR1Z2n+jsAS021/eY6tS
   Q==;
X-CSE-ConnectionGUID: g7bRgmnNQ+WgAW/ihT3V6Q==
X-CSE-MsgGUID: Fp1/SF8vSi25X5c4NYyS9w==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6496824"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6496824"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 15:18:01 -0800
X-CSE-ConnectionGUID: Cx3rEt5/Ta6pBQukJ2xpvQ==
X-CSE-MsgGUID: dd1PzYvxQ4SgDSe8kN2ZfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18192070"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.9])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 15:17:58 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Thu, 17 Dec 2026 01:17:54 +0200 (EET)
To: Bjorn Helgaas <helgaas@kernel.org>
cc: Sasha Levin <sashal@kernel.org>, Mark Brown <broonie@kernel.org>, 
    Arnd Bergmann <arnd@arndb.de>, Imre Kaloz <kaloz@kernel.org>, 
    Florian Fainelli <f.fainelli@gmail.com>, 
    Thomas Bogendoerfer <tsbogend@alpha.franken.de>, linux-pci@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
Subject: Re: [PATCH v1] ARM: orion5x: convert to
 pci_assign_unassigned_bus_resources()
In-Reply-To: <20261216225804.GA2721816@bhelgaas>
Message-ID: <d61e7f2b-a335-0873-943d-dcd62cbef828@linux.intel.com>
References: <20261216225804.GA2721816@bhelgaas>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-1230069945-1797463074=:1179"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-1230069945-1797463074=:1179
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Wed, 16 Dec 2026, Bjorn Helgaas wrote:

> On Thu, Dec 17, 2026 at 12:46:45AM +0200, Ilpo J=C3=A4rvinen wrote:
> > On Tue, 15 Dec 2026, Bjorn Helgaas wrote:
> > > On Sat, Dec 12, 2026 at 11:21:21AM -0500, Sasha Levin wrote:
> > > > On Fri, Dec 11, 2026 at 06:32:27PM -0600, Bjorn Helgaas wrote:
> > > > > @@ -1013,7 +1013,7 @@ void pci_common_init(struct hw_pci *hw)
> > > > >  =09=09=09struct pci_bus *child;
> > > > >
> > > > >  =09=09=09pci_bus_size_bridges(bus);
> > > > > -=09=09=09pci_bus_assign_resources(bus);
> > > > > +=09=09=09pci_assign_unassigned_bus_resources(bus);
> > > >=20
> > > > This is pci_common_init_dev() from bios32.c. 316c5d0daac1 ("ARM: or=
ion5x: fold
> > > > plat-orion/pcie.c and hw_pci into pci.c") moved it to orion5x, and =
c72fca32f8d1
> > > > ("PCI: Add pci_bus_size_and_assign_resources()") had already conver=
ted it in
> > > > bios32.c:
> > > >=20
> > > > -=09=09=09pci_bus_size_bridges(bus);
> > > > -=09=09=09pci_bus_assign_resources(bus);
> > > > +=09=09=09pci_bus_size_and_assign_resources(bus);
> > > >=20
> > > > The function is gone from bios32.c after the move, so the merge dro=
ps that hunk
> > > > and orion5x needs the same change. With pci_bus_size_bridges() left=
 in, the
> > > > buses below get sized there and then once more in
> > > > pci_assign_unassigned_bus_resources().
> > > >=20
> > > > It's the fixup I sent Mark on Tuesday, and next-20261210 had it:
> > > >=20
> > > > https://lore.kernel.org/all/20261208182013.3354589-1-sashal@kernel.=
org/
> > > >=20
> > > > The xtalk-bridge one is here, it isn't in mips-next yet:
> > > >=20
> > > > https://lore.kernel.org/all/20261208182024.3355014-1-sashal@kernel.=
org/
> > >=20
> > > pci_assign_unassigned_bus_resources() is a drop-in replacement for
> > > pci_bus_assign_resources() after the preceding patches queued on
> > > pci/resource,
> >=20
> > Yes and no. pci_bus_size_and_assign_resources() is 1:1 replacement for=
=20
> > the combination of those two calls.
> >=20
> > > but I'm not 100% sure that's true *without* those patches.
> >=20
> > These are not the same:
> >=20
> > void pci_assign_unassigned_slot_resources(struct pci_bus *bus, u16 slot=
)
> > =09...
> >         __pci_bus_assign_resources(bus, &add_list, NULL);
> >=20
> > void pci_bus_size_and_assign_resources(struct pci_bus *bus)
> > =09...
> >         __pci_bus_assign_resources(bus, NULL, NULL);
> >=20
> > (Also, pci_bus_size_and_assign_resources() sizes the bus itself.)
> >=20
> >=20
> > That add_list difference is half-dead already though.
> >=20
> > Once all its deps have been accepted first (a few more series to send=
=20
> > still besides the already inflight ones ;-)), my pending work already h=
as=20
> > a nice little 35 patch (currently) series that rewrites the fitting and=
=20
> > assignment passes (finally making it somewhat tractable for mere mortal=
s).
> >=20
> > In that process also the NULL add_list is eliminated entirely.
>=20
> So is it OK if I drop this:
>=20
> > >   2a132cd3f0ca ("PCI: Remove pci_bus_assign_resources()")
>=20
> and let you sort it out in the next cycle?

Lets drop it, its too much hassle for the merge window otherwise.

(I ASSUMED nobody would be touching these code paths but apparently I was=
=20
very very wrong.)

--=20
 i.

--8323328-1230069945-1797463074=:1179--
