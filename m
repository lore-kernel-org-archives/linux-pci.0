Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648703;
	b=kQFYa2uKYB0CCyxaFmW3iAJZ1LJVPifPvwCgvYUw8pPiHY9FeyMEzd2LYLrv74/7155r
	 vgzjULdxQZSXzW4KvVl7WxYKUhqRPV7iy3F+NDHiX+rfdF4j8K8y00xqChgnZe55X5k7j
	 Ojezj3qWzqbGHmjbeaWIEPcDmNasH4+Xif63ikBPnFxfV915x44GwuaAYKrKGBMZHPutt
	 aMEOTf279LQMv0jITbN74Gq9GjKZnkS9GtUOxGJsXVXDA4hZmJz4AiaLBkYcti5E3C/8V
	 CQ2fAy3xhcG4WS3qH+5i30ol1EUE0UIN5xbg22JUUE249e2mYa9jWTd7VsMwnZEPZ2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648703;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type:
	 Content-ID;
	bh=oB7PlWYeVfCU9XRoeF26pPrS/YRUW9lyLOFAkBAWki4=;
	b=HpJcpaPbSn+WxcHvYSECqC5go64Xszq1EtFzUmtK0yh01IRtWFFUSwY6zAvh4BloF7Zp
	 uFf93KwhZnAt+XOtQjIh50vePJNK6EnVPnBqa3ljd3T5Muiibp69WZlvMpAAQhZvqN5kG
	 Qbd7/rGimusIFD/vs6dhg3Wg0B7EhxQPrPeRMba6TEcG7wxeXV7Sy/bGQ7+mv5g5zepnk
	 xpAinpy81dNCLty+TZrnrTEpz7Mk2gR/2xi6vZA8+nIghOeNe/oyZRkMuzw/cC3tzqmQL
	 Kl/klKY19vyi56PC65dFUx4gJNRLeCr2h9uO9+LsIlhxn3rx/TYU9F+M/bNH02TMJBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gSLCDDeN;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3976606A31F
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 13:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3976606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gSLCDDeN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796648702; x=1828184702;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version:content-id;
  bh=oB7PlWYeVfCU9XRoeF26pPrS/YRUW9lyLOFAkBAWki4=;
  b=gSLCDDeNY37V4Y3v5XDN42fXA3vW9WKOWxh6xH3eii+M+9hIDNbX6Pma
   e6OMWktd7fMXipU1aflONmXeC/4/FAoDfW8+P1SOGrMnkOFRn7LL+mN9E
   XTr9mBB7ouYEPPr3yf4OJBmD7r6vTnDsjz6sm43a1Yq55i6qkIXva7j+X
   LWOo4AnS5IwTYMl5vmELg/cf+WA8USZdGs61ih0NQGavL+vTsU9eRrcGj
   8bBUtXGu5NE6TZgR0Nm+2CDbbevITUXYCs7saaUjtVKbKacsJnNoIU91l
   oYNnJnZT7auqlO1CYv0fiZmeLUTz8fDRJyP1H4/Gg8393+xdYSMi2EP77
   A==;
X-CSE-ConnectionGUID: tzLCQEzyQvCySNHe3+UPdQ==
X-CSE-MsgGUID: s/7awIKERGiv7HSg1xmi/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5447796"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5447796"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 05:05:02 -0800
X-CSE-ConnectionGUID: 9rdRh8fqRJOgsmUnrvEtag==
X-CSE-MsgGUID: DtSDDQnJTqWtatPNnxx4uQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15050233"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.41])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 05:04:59 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 7 Dec 2026 15:04:54 +0200 (EET)
To: kernel test robot <lkp@intel.com>, Borislav Petkov <bp@alien8.de>, 
    Bjorn Helgaas <helgaas@kernel.org>
cc: oe-kbuild-all@lists.linux.dev, linux-pci@vger.kernel.org
Subject: Re: [pci:resource 23/31] drivers/edac/i82875p_edac.c:293:17: error:
 implicit declaration of function 'pci_bus_assign_resources'; did you mean
 'pci_bus_claim_resources'?
In-Reply-To: <20261207092922.9M12Bv7u-lkp@intel.com>
Message-ID: <2b200af7-b981-1094-a518-454918d1973c@linux.intel.com>
References: <20261207092922.9M12Bv7u-lkp@intel.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; BOUNDARY="8323328-1238912917-1796647746=:1155"
Content-ID: <39514b85-a293-b6ce-b3c0-c56d42d601e7@linux.intel.com>

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-1238912917-1796647746=:1155
Content-Type: text/plain; CHARSET=ISO-8859-15
Content-Transfer-Encoding: QUOTED-PRINTABLE
Content-ID: <ee463006-17c7-43d3-1ad8-61a9e50f1b1f@linux.intel.com>

On Mon, 7 Dec 2026, kernel test robot wrote:

> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git resou=
rce
> head:   f3e72ae65605707d433fa96e87afc3594eafe7a1
> commit: 970e8e3c8ee834ff713fabc71dc1d3ac3cf7708c [23/31] PCI: Remove pci_=
bus_assign_resources()
> config: i386-randconfig-2105-20261207 (https://download.01.org/0day-ci/ar=
chive/20261207/20261207092922.9M12Bv7u-lkp@intel.com/config)
> compiler: gcc-13 (Debian 13.3.0-16) 13.3.0
> reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archi=
ve/20261207/20261207092922.9M12Bv7u-lkp@intel.com/reproduce)
>=20
> If you fix the issue in a separate patch/commit (i.e. not just a new vers=
ion of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261207092922.9M12Bv7u-l=
kp@intel.com/
>=20
> All errors (new ones prefixed by >>):
>=20
>    drivers/edac/i82875p_edac.c: In function 'i82875p_setup_overfl_dev':
> >> drivers/edac/i82875p_edac.c:293:17: error: implicit declaration of fun=
ction 'pci_bus_assign_resources'; did you mean 'pci_bus_claim_resources'? [=
-Werror=3Dimplicit-function-declaration]
>      293 |                 pci_bus_assign_resources(dev->bus);
>          |                 ^~~~~~~~~~~~~~~~~~~~~~~~
>          |                 pci_bus_claim_resources
>    cc1: some warnings being treated as errors

So now that i82875p patch went to the edac tree so of course the remove=20
patch breaks.

Bjorn, so either arrange with Boris to have the patch here or drop the=20
remove patch until the next cycle.

--=20
 i.

> vim +293 drivers/edac/i82875p_edac.c
>=20
> 0d88a10e566d46 Alan Cox                           2006-01-18  268 =20
> 1318952514d565 Doug Thompson                      2006-06-30  269  /* Ret=
urn 0 on success or 1 on failure. */
> 1318952514d565 Doug Thompson                      2006-06-30  270  static=
 int i82875p_setup_overfl_dev(struct pci_dev *pdev,
> 466b71d58413a5 Dave Jiang                         2007-07-19  271  =09=09=
=09=09struct pci_dev **ovrfl_pdev,
> 466b71d58413a5 Dave Jiang                         2007-07-19  272  =09=09=
=09=09void __iomem **ovrfl_window)
> 0d88a10e566d46 Alan Cox                           2006-01-18  273  {
> 1318952514d565 Doug Thompson                      2006-06-30  274  =09str=
uct pci_dev *dev;
> 1318952514d565 Doug Thompson                      2006-06-30  275  =09voi=
d __iomem *window;
> 0d88a10e566d46 Alan Cox                           2006-01-18  276 =20
> 1318952514d565 Doug Thompson                      2006-06-30  277  =09*ov=
rfl_pdev =3D NULL;
> 1318952514d565 Doug Thompson                      2006-06-30  278  =09*ov=
rfl_window =3D NULL;
> 78d86a71de6ea7 Uwe Kleine-K=F6nig (The Capable Hub  2026-05-27  279) =09d=
ev =3D pci_get_device(PCI_VENDOR_ID_INTEL, PCI_DEVICE_ID_INTEL_82875_6, NUL=
L);
> 0d88a10e566d46 Alan Cox                           2006-01-18  280 =20
> 1318952514d565 Doug Thompson                      2006-06-30  281  =09if =
(dev =3D=3D NULL) {
> 1318952514d565 Doug Thompson                      2006-06-30  282  =09=09=
/* Intel tells BIOS developers to hide device 6 which
> 0d88a10e566d46 Alan Cox                           2006-01-18  283  =09=09=
 * configures the overflow device access containing
> 0d88a10e566d46 Alan Cox                           2006-01-18  284  =09=09=
 * the DRBs - this is where we expose device 6.
> 0d88a10e566d46 Alan Cox                           2006-01-18  285  =09=09=
 * http://www.x86-secret.com/articles/tweak/pat/patsecrets-2.htm
> 0d88a10e566d46 Alan Cox                           2006-01-18  286  =09=09=
 */
> 0d88a10e566d46 Alan Cox                           2006-01-18  287  =09=09=
pci_write_bits8(pdev, 0xf4, 0x2, 0x2);
> 1318952514d565 Doug Thompson                      2006-06-30  288  =09=09=
dev =3D pci_scan_single_device(pdev->bus, PCI_DEVFN(6, 0));
> e7ecd891029356 Dave Peterson                      2006-03-26  289 =20
> 1318952514d565 Doug Thompson                      2006-06-30  290  =09=09=
if (dev =3D=3D NULL)
> 1318952514d565 Doug Thompson                      2006-06-30  291  =09=09=
=09return 1;
> 62456726d71504 John Feeney                        2007-05-08  292 =20
> 307d114441f905 Jarkko Lavinen                     2008-12-01 @293  =09=09=
pci_bus_assign_resources(dev->bus);
> 617b4157a5c82a Bjorn Helgaas                      2014-05-30  294  =09=09=
pci_bus_add_device(dev);
> 0d88a10e566d46 Alan Cox                           2006-01-18  295  =09}
> e7ecd891029356 Dave Peterson                      2006-03-26  296 =20
> 1318952514d565 Doug Thompson                      2006-06-30  297  =09*ov=
rfl_pdev =3D dev;
> 1318952514d565 Doug Thompson                      2006-06-30  298 =20
> 1318952514d565 Doug Thompson                      2006-06-30  299  =09if =
(pci_enable_device(dev)) {
> 1318952514d565 Doug Thompson                      2006-06-30  300  =09=09=
i82875p_printk(KERN_ERR, "%s(): Failed to enable overflow "
> 1318952514d565 Doug Thompson                      2006-06-30  301  =09=09=
=09"device\n", __func__);
> 1318952514d565 Doug Thompson                      2006-06-30  302  =09=09=
return 1;
> 0d88a10e566d46 Alan Cox                           2006-01-18  303  =09}
> 0d88a10e566d46 Alan Cox                           2006-01-18  304 =20
> 1318952514d565 Doug Thompson                      2006-06-30  305  =09if =
(pci_request_regions(dev, pci_name(dev))) {
> 0d88a10e566d46 Alan Cox                           2006-01-18  306  #ifdef=
 CORRECT_BIOS
> 637beb697b8dc7 Dave Peterson                      2006-03-26  307  =09=09=
goto fail0;
> 0d88a10e566d46 Alan Cox                           2006-01-18  308  #endif
> 0d88a10e566d46 Alan Cox                           2006-01-18  309  =09}
> e7ecd891029356 Dave Peterson                      2006-03-26  310 =20
> 0d88a10e566d46 Alan Cox                           2006-01-18  311  =09/* =
cache is irrelevant for PCI bus reads/writes */
> 1dca00bd028e96 Arjan van de Ven                   2009-01-06  312  =09win=
dow =3D pci_ioremap_bar(dev, 0);
> 1318952514d565 Doug Thompson                      2006-06-30  313  =09if =
(window =3D=3D NULL) {
> 537fba28928c01 Dave Peterson                      2006-03-26  314  =09=09=
i82875p_printk(KERN_ERR, "%s(): Failed to ioremap bar6\n",
> 537fba28928c01 Dave Peterson                      2006-03-26  315  =09=09=
=09__func__);
> 637beb697b8dc7 Dave Peterson                      2006-03-26  316  =09=09=
goto fail1;
> 0d88a10e566d46 Alan Cox                           2006-01-18  317  =09}
> 0d88a10e566d46 Alan Cox                           2006-01-18  318 =20
> 1318952514d565 Doug Thompson                      2006-06-30  319  =09*ov=
rfl_window =3D window;
> 1318952514d565 Doug Thompson                      2006-06-30  320  =09ret=
urn 0;
> 0d88a10e566d46 Alan Cox                           2006-01-18  321 =20
> 1318952514d565 Doug Thompson                      2006-06-30  322  fail1:
> 1318952514d565 Doug Thompson                      2006-06-30  323  =09pci=
_release_regions(dev);
> 0d88a10e566d46 Alan Cox                           2006-01-18  324 =20
>=20
> :::::: The code at line 293 was first introduced by commit
> :::::: 307d114441f905e4576871ff28d06408a1af1a7e i82875p_edac: fix overflo=
w device resource setup
>=20
> :::::: TO: Jarkko Lavinen <jlavi@iki.fi>
> :::::: CC: Linus Torvalds <torvalds@linux-foundation.org>
>=20
>=20
--8323328-1238912917-1796647746=:1155--
