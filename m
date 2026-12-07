Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641243;
	b=yDTroTvG8z+AOl17Bj1T3lmNmm1R1l549hSr2ZCW9tx6L4TnkcQq1ll139Cmqm9mIMpE
	 MWrL1cyJfZ1jgydc/ko6ua0aH1HR5KYNAEnArNkS/F+i01I2pJPkzj8KZ0HsA4SIpjmcl
	 m3j7/Z5cdwsPGAsQsVbEaXQun8YBqQXISV1YqKs2dCLqe783kLB4de00F16hNcZJQM1iw
	 vCOw7h3mRL6m70kBIPJO5nZrlUSJuyGon4M4f56qVEGqy4E/1PTQV56wRv+s0nTMsPzJJ
	 4CaGcwRTy3tTjKA7Zgv7vMtSBcBCVoM6gu46mkP0qdPNq0ZYuX/ED8ziWKK85D0x9Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641243;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=w/GvFNRGncdbK5GYnXB40qqtRbWljMzAKLImVBdIi9k=;
	b=4rSCdWBGcI4MV/dqGSngOx/Y2vN89oXOV/VF7Y8iX1V2B3aLncjotWdrw6d868BPwiwV
	 lS+LIVQ8W38GJDKry/TDMJbX6fJC3cYSXEXiXH8i00YTGEgyd+TWvWsNb8rpD6YhCUVah
	 Bo/qyis71cV5wmaHo9aIsqI14RpL+RIWZtDh7tjBhgezZ/5xs5WEx2V16cPiVczdhVeHW
	 kcRS0eJOFiLtVS5q5SykBoZjN8QvbOs+DYuSI7OOv68rWVjxaFRd49VIn3X6eA7GLWMSf
	 oCjL+ITZO/1EKu5U7B2j4K365lSs/VoGQ2EOSddbzw2me64ruzOOhNIZaBny1OEiOeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xu8ipdrh;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A595606A31D
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 11:00:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A595606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xu8ipdrh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796641243; x=1828177243;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=w/GvFNRGncdbK5GYnXB40qqtRbWljMzAKLImVBdIi9k=;
  b=Xu8ipdrhYAiNvzWTqFpP0GR8kQ+21fRCxDXfRF+v2ovB+W7W3GEQwSjQ
   lLupPaXMKNxxNMJGgGIx3Ofn57yA3czVaFg/ynNLVBBV8DKIZyADC8hU+
   9IPIyAUGTNjgaUwnpFdNVZaHqJfoLUThX8qFzGwpuIGmnV2SSTtv+G8gi
   GCs4u/5zVHamiWt0TcF70V/90RjXpod3QcZYnzSNxzaBGaas0ezA26+FI
   7KPWq5AAft1nsv2XKMPZOTymMG+ym9BdqYfF2fagPKfw4g2mc2LrL8eW3
   y5KOCv8h+S1hSnoUY+9wWS1nTuKzECRvmz6SBKAJEVmf0JPnnnlVa25XG
   Q==;
X-CSE-ConnectionGUID: rmq30KgyQhW3/HpeADTXZQ==
X-CSE-MsgGUID: PW2Lm+4pS2Ob/u1/9dMQ+w==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5623000"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5623000"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:00:43 -0800
X-CSE-ConnectionGUID: uHRYWJJWQF+OV1TF6r/gEQ==
X-CSE-MsgGUID: UxS+meY6Sr+Kbq53sFPvZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15143889"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 07 Dec 2026 03:00:41 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaWSU-000000005UW-3Ld8;
	Mon, 07 Dec 2026 11:00:38 +0000
Date: Mon, 07 Dec 2026 12:00:08 +0100
From: kernel test robot <lkp@intel.com>
To: "Ilpo =?utf-8?Q?J=C3=A4rvinen"?= <ilpo.jarvinen@linux.intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-pci@vger.kernel.org,
 Bjorn Helgaas <helgaas@kernel.org>
Subject: [pci:resource 23/31] drivers/edac/i82875p_edac.c:293:3:
 error: call to undeclared function 'pci_bus_assign_resources'; ISO C99 and
 later do not support implicit function declarations
Message-ID: <20261207115452.zT4HvVSA-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git resource
head:   f3e72ae65605707d433fa96e87afc3594eafe7a1
commit: 970e8e3c8ee834ff713fabc71dc1d3ac3cf7708c [23/31] PCI: Remove pci_bu=
s_assign_resources()
config: i386-randconfig-2102-20261207 (https://download.01.org/0day-ci/arch=
ive/20261207/20261207115452.zT4HvVSA-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933=
e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261207/20261207115452.zT4HvVSA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261207115452.zT4HvVSA-lkp=
@intel.com/

All errors (new ones prefixed by >>):

>> drivers/edac/i82875p_edac.c:293:3: error: call to undeclared function 'p=
ci_bus_assign_resources'; ISO C99 and later do not support implicit functio=
n declarations [-Wimplicit-function-declaration]
     293 |                 pci_bus_assign_resources(dev->bus);
         |                 ^
   1 error generated.


vim +/pci_bus_assign_resources +293 drivers/edac/i82875p_edac.c

0d88a10e566d46b Alan Cox                           2006-01-18  268 =20
1318952514d5651 Doug Thompson                      2006-06-30  269  /* Retu=
rn 0 on success or 1 on failure. */
1318952514d5651 Doug Thompson                      2006-06-30  270  static =
int i82875p_setup_overfl_dev(struct pci_dev *pdev,
466b71d58413a51 Dave Jiang                         2007-07-19  271  				str=
uct pci_dev **ovrfl_pdev,
466b71d58413a51 Dave Jiang                         2007-07-19  272  				voi=
d __iomem **ovrfl_window)
0d88a10e566d46b Alan Cox                           2006-01-18  273  {
1318952514d5651 Doug Thompson                      2006-06-30  274  	struct=
 pci_dev *dev;
1318952514d5651 Doug Thompson                      2006-06-30  275  	void _=
_iomem *window;
0d88a10e566d46b Alan Cox                           2006-01-18  276 =20
1318952514d5651 Doug Thompson                      2006-06-30  277  	*ovrfl=
_pdev =3D NULL;
1318952514d5651 Doug Thompson                      2006-06-30  278  	*ovrfl=
_window =3D NULL;
78d86a71de6ea70 Uwe Kleine-K=C3=B6nig (The Capable Hub  2026-05-27  279) 	d=
ev =3D pci_get_device(PCI_VENDOR_ID_INTEL, PCI_DEVICE_ID_INTEL_82875_6, NUL=
L);
0d88a10e566d46b Alan Cox                           2006-01-18  280 =20
1318952514d5651 Doug Thompson                      2006-06-30  281  	if (de=
v =3D=3D NULL) {
1318952514d5651 Doug Thompson                      2006-06-30  282  		/* In=
tel tells BIOS developers to hide device 6 which
0d88a10e566d46b Alan Cox                           2006-01-18  283  		 * co=
nfigures the overflow device access containing
0d88a10e566d46b Alan Cox                           2006-01-18  284  		 * th=
e DRBs - this is where we expose device 6.
0d88a10e566d46b Alan Cox                           2006-01-18  285  		 * ht=
tp://www.x86-secret.com/articles/tweak/pat/patsecrets-2.htm
0d88a10e566d46b Alan Cox                           2006-01-18  286  		 */
0d88a10e566d46b Alan Cox                           2006-01-18  287  		pci_w=
rite_bits8(pdev, 0xf4, 0x2, 0x2);
1318952514d5651 Doug Thompson                      2006-06-30  288  		dev =
=3D pci_scan_single_device(pdev->bus, PCI_DEVFN(6, 0));
e7ecd8910293564 Dave Peterson                      2006-03-26  289 =20
1318952514d5651 Doug Thompson                      2006-06-30  290  		if (d=
ev =3D=3D NULL)
1318952514d5651 Doug Thompson                      2006-06-30  291  			retu=
rn 1;
62456726d715042 John Feeney                        2007-05-08  292 =20
307d114441f905e Jarkko Lavinen                     2008-12-01 @293  		pci_b=
us_assign_resources(dev->bus);
617b4157a5c82ab Bjorn Helgaas                      2014-05-30  294  		pci_b=
us_add_device(dev);
0d88a10e566d46b Alan Cox                           2006-01-18  295  	}
e7ecd8910293564 Dave Peterson                      2006-03-26  296 =20
1318952514d5651 Doug Thompson                      2006-06-30  297  	*ovrfl=
_pdev =3D dev;
1318952514d5651 Doug Thompson                      2006-06-30  298 =20
1318952514d5651 Doug Thompson                      2006-06-30  299  	if (pc=
i_enable_device(dev)) {
1318952514d5651 Doug Thompson                      2006-06-30  300  		i8287=
5p_printk(KERN_ERR, "%s(): Failed to enable overflow "
1318952514d5651 Doug Thompson                      2006-06-30  301  			"dev=
ice\n", __func__);
1318952514d5651 Doug Thompson                      2006-06-30  302  		retur=
n 1;
0d88a10e566d46b Alan Cox                           2006-01-18  303  	}
0d88a10e566d46b Alan Cox                           2006-01-18  304 =20
1318952514d5651 Doug Thompson                      2006-06-30  305  	if (pc=
i_request_regions(dev, pci_name(dev))) {
0d88a10e566d46b Alan Cox                           2006-01-18  306  #ifdef =
CORRECT_BIOS
637beb697b8dc7b Dave Peterson                      2006-03-26  307  		goto =
fail0;
0d88a10e566d46b Alan Cox                           2006-01-18  308  #endif
0d88a10e566d46b Alan Cox                           2006-01-18  309  	}
e7ecd8910293564 Dave Peterson                      2006-03-26  310 =20
0d88a10e566d46b Alan Cox                           2006-01-18  311  	/* cac=
he is irrelevant for PCI bus reads/writes */
1dca00bd028e96d Arjan van de Ven                   2009-01-06  312  	window=
 =3D pci_ioremap_bar(dev, 0);
1318952514d5651 Doug Thompson                      2006-06-30  313  	if (wi=
ndow =3D=3D NULL) {
537fba28928c01b Dave Peterson                      2006-03-26  314  		i8287=
5p_printk(KERN_ERR, "%s(): Failed to ioremap bar6\n",
537fba28928c01b Dave Peterson                      2006-03-26  315  			__fu=
nc__);
637beb697b8dc7b Dave Peterson                      2006-03-26  316  		goto =
fail1;
0d88a10e566d46b Alan Cox                           2006-01-18  317  	}
0d88a10e566d46b Alan Cox                           2006-01-18  318 =20
1318952514d5651 Doug Thompson                      2006-06-30  319  	*ovrfl=
_window =3D window;
1318952514d5651 Doug Thompson                      2006-06-30  320  	return=
 0;
0d88a10e566d46b Alan Cox                           2006-01-18  321 =20
1318952514d5651 Doug Thompson                      2006-06-30  322  fail1:
1318952514d5651 Doug Thompson                      2006-06-30  323  	pci_re=
lease_regions(dev);
0d88a10e566d46b Alan Cox                           2006-01-18  324 =20

:::::: The code at line 293 was first introduced by commit
:::::: 307d114441f905e4576871ff28d06408a1af1a7e i82875p_edac: fix overflow =
device resource setup

:::::: TO: Jarkko Lavinen <jlavi@iki.fi>
:::::: CC: Linus Torvalds <torvalds@linux-foundation.org>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
