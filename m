Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383128;
	b=3ZBiC7mHE00l1m3FBT2lyfIj/Da1liIELPYwQ13hA81GCRGSWocs9Pin5kawkRdkOGXB
	 3upfwQtl/IoE28JQnSu0dai0+FaqVcq0S6GxudUFrN1L0pZivP9kDNzCR4RHPvGs8TGQ0
	 ES89dDUFAb8VeXJNCZduAzzZTgI2gUDFbVuLBW+3kP9sLP6bwKbNmtltXaDfRt8WRuUp2
	 0F5qbIw12+Vx4QouVCWpRQjEjBqSmEHn8lxdstH3fx7AdCdhR9hZIU1mbAZSlqMalanRp
	 0OVoHASIKhajcbbJ7NWRHNPDKATNPmL2ERmcmrxekR+96mF4OzCK2SmLeQPTh9QeY8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383128;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ctGJ4r/Ps7XFWAvI03KDcYNrVHmedoe/T+LEp0PjieE=;
	b=QV2Q9hZs/MY2Mgde1so9kkw/sUFkk0kEigFnjXQOOxZXV/xYZqiN0zBDceTlP2QD+OvH
	 qQUneJDzTxfpD4bkfpjF9E3ECcSP8eC9EtFhTxCEyZ9GeW/L3NoSVA9hKxT3HW8Prjuw9
	 K+t273+DrM3DxQz9EjHLNbIUY+52D1k+muhFzKgvVf1eW2+7uzNozRZeQu5Xcsf5zlV5o
	 hs+e7aYF/9zGF3N4t+xZGRH31ldVf3S2zyP6qy1Mcr15Hr+HYj8Uj/gMn5kj1E+ahC+Ui
	 txZP+kGKPeTQwqkS34+vvtWsz2/je+U3Gcs9U9x0aNeb4Zc6ySg5dYpRIXq08+Pie/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gaXB3Spa;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF621606A31D
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 01:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF621606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gaXB3Spa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797383126; x=1828919126;
  h=date:from:to:cc:subject:message-id;
  bh=ctGJ4r/Ps7XFWAvI03KDcYNrVHmedoe/T+LEp0PjieE=;
  b=gaXB3Spa577duapVVKDVjALyP+eL9STAhNt6xEeReuLyPDci1A9KsTsr
   hL+w7KCqwbIPdzF+Hjcb6gHseP5vYcYO0I7MtLU9FCxIvSXeJ/0HGCtUn
   iv+U9pekSv2UMH00Hr0x/V+pnAjtqkuN5B79uCDqY1zdQWE3RftnAZl3S
   gRFhHbstPGlZ+IvY9HFjRX71DJF/84JyTLGmpyPSfI3uiC3bAwFnKKCYw
   Vl+QD86QZXuHOwAwdFKfOs27BbQCPSTDH988D8yVD/sv/VcYbxW7gvXbi
   Lybvoc9My2orTxGT9XLAlQUG7lKXNEzFb4iIRrAitqbKKKRhE+xzmBeGK
   w==;
X-CSE-ConnectionGUID: Pl6FW/cjQxy6DQ4Zlt67wQ==
X-CSE-MsgGUID: qUe3TG1rRC2zjoIoFFonAg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6481209"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6481209"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 17:05:26 -0800
X-CSE-ConnectionGUID: qvDFVJSVTyCGAKNiQEAiBg==
X-CSE-MsgGUID: S1E5/0xjT32aNXzYNLpNCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17388750"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa007.fm.intel.com with ESMTP; 15 Dec 2026 17:05:24 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xddSL-00000000K8E-29ow;
	Wed, 16 Dec 2026 01:05:21 +0000
Date: Wed, 16 Dec 2026 09:04:43 +0800
From: kernel test robot <lkp@intel.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org
Subject: [pci:for-linus] BUILD SUCCESS
 a51a9aa8c9a7a1305daec97bbb62604de4f7cbdf
Message-ID: <20261216090443.XVt4Pibe-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git for-linus
branch HEAD: a51a9aa8c9a7a1305daec97bbb62604de4f7cbdf  dt-bindings: PCI: rcar-gen4-pci-host: Fix R-Car X5H PCIe4 interrupt-names

elapsed time: 1617m

configs tested: 662
configs skipped: 5

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                         defconfig    gcc-16.2.0
alpha          randconfig-2000-20261214    gcc-13.5.0
alpha          randconfig-2000-20261215    gcc-13.5.0
alpha          randconfig-2001-20261214    gcc-13.5.0
alpha          randconfig-2001-20261215    gcc-13.5.0
alpha          randconfig-2200-20261214    gcc-12.5.0 smatch
alpha          randconfig-2200-20261215    gcc-13.5.0 smatch
alpha         randconfig-r2100-20261215    gcc-9.5.0  cocci
alpha         randconfig-r2101-20261215    gcc-8.5.0  cocci
alpha         randconfig-r2103-20261215    gcc-9.5.0  cocci
alpha         randconfig-r2104-20261215    gcc-14.4.0 cocci
alpha         randconfig-r2105-20261215    gcc-9.5.0  cocci
alpha         randconfig-r2106-20261215    gcc-13.5.0 cocci
alpha         randconfig-r2106-20261215    gcc-9.5.0  cocci
alpha         randconfig-r2108-20261215    gcc-8.5.0  cocci
alpha         randconfig-r2110-20261214    gcc-11.5.0 cocci
alpha         randconfig-r2300-20261215    clang-23   sparse
alpha         randconfig-r2301-20261215    clang-21   sparse
alpha         randconfig-r2301-20261215    gcc-15.3.0 sparse
alpha         randconfig-r2307-20261215    gcc-11.5.0 sparse
alpha         randconfig-r2307-20261215    gcc-16.2.0 sparse
arc                    axs101_defconfig    gcc-16.2.0
arc                           defconfig    gcc-16.2.0
arc                      hsdk_defconfig    gcc-16.2.0
arc                  nsim_700_defconfig    gcc-16.2.0
arc            randconfig-2000-20261214    gcc-8.5.0
arc            randconfig-2000-20261215    gcc-13.5.0
arc            randconfig-2001-20261214    gcc-8.5.0
arc            randconfig-2001-20261215    gcc-13.5.0
arc            randconfig-2002-20261214    gcc-8.5.0
arc            randconfig-2002-20261215    gcc-13.5.0
arc            randconfig-2003-20261214    gcc-8.5.0
arc            randconfig-2003-20261215    gcc-13.5.0
arc            randconfig-2004-20261214    gcc-8.5.0
arc            randconfig-2004-20261215    gcc-13.5.0
arc            randconfig-2005-20261214    gcc-8.5.0
arc            randconfig-2005-20261215    gcc-13.5.0
arc            randconfig-2006-20261214    gcc-8.5.0
arc            randconfig-2006-20261215    clang-17
arc            randconfig-2007-20261214    gcc-8.5.0
arc            randconfig-2007-20261215    clang-17
arc            randconfig-2200-20261214    gcc-16.2.0 smatch
arc            randconfig-2200-20261215    gcc-9.5.0  smatch
arc           randconfig-r2102-20261215    gcc-8.5.0  cocci
arc           randconfig-r2103-20261215    clang-24   cocci
arc           randconfig-r2105-20261214    gcc-10.5.0 cocci
arc           randconfig-r2106-20261215    gcc-14.4.0 cocci
arc           randconfig-r2301-20261214    gcc-11.5.0 sparse
arc           randconfig-r2302-20261215    gcc-8.5.0  sparse
arc           randconfig-r2308-20261215    clang-17   sparse
arc           randconfig-r2310-20261215    clang-17   sparse
arc           randconfig-r2310-20261215    gcc-10.5.0 sparse
arm                   axm55xx_defconfig    clang-24
arm                  clps711x_defconfig    gcc-16.2.0
arm                           defconfig    gcc-16.2.0
arm                    exynos_defconfig    gcc-16.2.0
arm                integrator_defconfig    gcc-16.2.0
arm                    pxa168_defconfig    clang-24
arm                    pxa168_defconfig    gcc-16.2.0
arm                    pxa3xx_defconfig    gcc-16.2.0
arm            randconfig-2000-20261214    gcc-11.5.0
arm            randconfig-2000-20261215    clang-24
arm            randconfig-2001-20261214    gcc-11.5.0
arm            randconfig-2001-20261215    clang-24
arm            randconfig-2002-20261214    gcc-11.5.0
arm            randconfig-2002-20261215    clang-24
arm            randconfig-2003-20261214    gcc-8.5.0
arm            randconfig-2003-20261215    clang-17
arm            randconfig-2004-20261214    gcc-8.5.0
arm            randconfig-2004-20261215    clang-17
arm            randconfig-2005-20261214    gcc-8.5.0
arm            randconfig-2005-20261215    clang-17
arm            randconfig-2006-20261214    gcc-8.5.0
arm            randconfig-2006-20261215    clang-17
arm            randconfig-2200-20261214    gcc-8.5.0  smatch
arm            randconfig-2200-20261215    clang-17   smatch
arm           randconfig-r2105-20261215    gcc-11.5.0 cocci
arm           randconfig-r2108-20261215    clang-17   cocci
arm           randconfig-r2109-20261214    gcc-11.5.0 cocci
arm           randconfig-r2110-20261215    gcc-9.5.0  cocci
arm           randconfig-r2111-20261215    gcc-8.5.0  cocci
arm           randconfig-r2300-20261215    clang-21   sparse
arm           randconfig-r2301-20261214    clang-20   sparse
arm           randconfig-r2301-20261215    gcc-8.5.0  sparse
arm           randconfig-r2308-20261215    gcc-9.5.0  sparse
arm           randconfig-r2309-20261215    gcc-10.5.0 sparse
arm           randconfig-r2310-20261215    gcc-9.5.0  sparse
arm                       rpc_defconfig    gcc-16.2.0
arm                     stm32_defconfig    gcc-16.2.0
arm                   wpcm450_defconfig    gcc-16.2.0
arm64                         defconfig    gcc-16.2.0
arm64          randconfig-2000-20261214    gcc-11.5.0
arm64          randconfig-2000-20261215    clang-24
arm64          randconfig-2001-20261214    gcc-11.5.0
arm64          randconfig-2001-20261215    clang-24
arm64          randconfig-2002-20261214    gcc-11.5.0
arm64          randconfig-2002-20261215    clang-24
arm64          randconfig-2003-20261214    gcc-16.2.0
arm64          randconfig-2003-20261215    gcc-16.2.0
arm64          randconfig-2004-20261214    gcc-16.2.0
arm64          randconfig-2004-20261215    gcc-16.2.0
arm64          randconfig-2005-20261214    gcc-16.2.0
arm64          randconfig-2005-20261215    gcc-16.2.0
arm64          randconfig-2006-20261214    gcc-16.2.0
arm64          randconfig-2006-20261215    gcc-16.2.0
arm64          randconfig-2200-20261215    clang-21   smatch
arm64         randconfig-r2105-20261215    gcc-10.5.0 cocci
arm64         randconfig-r2105-20261215    gcc-8.5.0  cocci
arm64         randconfig-r2108-20261215    gcc-16.2.0 cocci
arm64         randconfig-r2111-20261215    gcc-9.5.0  cocci
arm64         randconfig-r2303-20261214    gcc-11.5.0 sparse
arm64         randconfig-r2303-20261215    gcc-8.5.0  sparse
arm64         randconfig-r2304-20261215    clang-23   sparse
arm64         randconfig-r2304-20261215    gcc-8.5.0  sparse
arm64         randconfig-r2305-20261215    clang-17   sparse
arm64         randconfig-r2306-20261215    gcc-9.5.0  sparse
arm64         randconfig-r2309-20261214    clang-24   sparse
arm64         randconfig-r2310-20261214    clang-24   sparse
csky                          defconfig    gcc-16.2.0
csky           randconfig-2000-20261214    gcc-14.4.0
csky           randconfig-2000-20261215    gcc-15.3.0
csky           randconfig-2001-20261214    gcc-14.4.0
csky           randconfig-2001-20261215    gcc-15.3.0
csky           randconfig-2002-20261214    gcc-16.2.0
csky           randconfig-2002-20261215    gcc-16.2.0
csky           randconfig-2003-20261214    gcc-16.2.0
csky           randconfig-2003-20261215    gcc-16.2.0
csky           randconfig-2200-20261214    gcc-12.5.0 smatch
csky           randconfig-2200-20261215    gcc-9.5.0  smatch
csky          randconfig-r2100-20261214    gcc-10.5.0 cocci
csky          randconfig-r2100-20261215    gcc-9.5.0  cocci
csky          randconfig-r2104-20261215    clang-24   cocci
csky          randconfig-r2107-20261214    gcc-11.5.0 cocci
csky          randconfig-r2302-20261215    gcc-12.5.0 sparse
csky          randconfig-r2302-20261215    gcc-8.5.0  sparse
csky          randconfig-r2304-20261215    clang-17   sparse
csky          randconfig-r2304-20261215    gcc-15.3.0 sparse
csky          randconfig-r2307-20261215    gcc-9.5.0  sparse
csky          randconfig-r2309-20261215    gcc-9.5.0  sparse
csky          randconfig-r2311-20261215    gcc-10.5.0 sparse
hexagon                       defconfig    gcc-16.2.0
hexagon        randconfig-2000-20261214    gcc-14.4.0
hexagon        randconfig-2000-20261215    gcc-15.3.0
hexagon        randconfig-2001-20261214    gcc-14.4.0
hexagon        randconfig-2001-20261215    gcc-15.3.0
hexagon        randconfig-2002-20261214    clang-18
hexagon        randconfig-2002-20261215    clang-17
hexagon        randconfig-2003-20261214    clang-18
hexagon        randconfig-2003-20261215    clang-17
hexagon        randconfig-2200-20261214    clang-24   smatch
hexagon        randconfig-2200-20261215    clang-24   smatch
hexagon       randconfig-r2102-20261214    gcc-10.5.0 cocci
hexagon       randconfig-r2105-20261215    gcc-16.2.0 cocci
hexagon       randconfig-r2106-20261214    gcc-11.5.0 cocci
hexagon       randconfig-r2108-20261214    gcc-11.5.0 cocci
hexagon       randconfig-r2303-20261215    clang-23   sparse
hexagon       randconfig-r2303-20261215    gcc-12.5.0 sparse
hexagon       randconfig-r2307-20261215    clang-24   sparse
hexagon       randconfig-r2308-20261215    clang-24   sparse
hexagon       randconfig-r2309-20261214    gcc-8.5.0  sparse
i386                          defconfig    gcc-16.2.0
i386           randconfig-2000-20261214    gcc-14
i386           randconfig-2000-20261215    clang-23
i386           randconfig-2001-20261214    gcc-14
i386           randconfig-2001-20261215    clang-23
i386           randconfig-2002-20261214    gcc-14
i386           randconfig-2002-20261215    clang-23
i386           randconfig-2003-20261214    gcc-14
i386           randconfig-2003-20261215    clang-23
i386           randconfig-2004-20261214    gcc-14
i386           randconfig-2004-20261215    clang-23
i386           randconfig-2005-20261214    gcc-14
i386           randconfig-2005-20261215    clang-23
i386           randconfig-2006-20261214    gcc-14
i386           randconfig-2006-20261215    clang-23
i386           randconfig-2007-20261214    gcc-14
i386           randconfig-2007-20261215    clang-23
i386           randconfig-2008-20261214    gcc-14
i386           randconfig-2008-20261215    clang-23
i386           randconfig-2009-20261214    gcc-14
i386           randconfig-2009-20261215    clang-23
i386           randconfig-2010-20261214    gcc-14
i386           randconfig-2010-20261215    clang-23
i386           randconfig-2011-20261214    gcc-14
i386           randconfig-2011-20261215    clang-23
i386           randconfig-2012-20261214    gcc-14
i386           randconfig-2012-20261215    clang-23
i386           randconfig-2100-20261214    clang-23   cocci
i386           randconfig-2100-20261215    clang-23   cocci
i386           randconfig-2101-20261214    clang-23   cocci
i386           randconfig-2101-20261215    clang-23   cocci
i386           randconfig-2102-20261214    clang-23   cocci
i386           randconfig-2102-20261215    clang-23   cocci
i386           randconfig-2103-20261214    clang-23   cocci
i386           randconfig-2103-20261215    clang-23   cocci
i386           randconfig-2104-20261214    clang-23   cocci
i386           randconfig-2104-20261215    clang-23   cocci
i386           randconfig-2105-20261214    clang-23   cocci
i386           randconfig-2105-20261215    clang-23   cocci
i386           randconfig-2200-20261215    gcc-14     smatch
i386           randconfig-2300-20261214    clang-23   sparse
i386           randconfig-2300-20261215    clang-23   sparse
i386           randconfig-2301-20261214    clang-23   sparse
i386           randconfig-2301-20261215    clang-23   sparse
i386           randconfig-2302-20261214    clang-23   sparse
i386           randconfig-2302-20261215    clang-23   sparse
i386          randconfig-r2103-20261214    gcc-10.5.0 cocci
i386          randconfig-r2105-20261214    gcc-12.5.0 cocci
i386          randconfig-r2109-20261214    gcc-14.4.0 cocci
i386          randconfig-r2109-20261215    gcc-9.5.0  cocci
i386          randconfig-r2301-20261215    clang-17   sparse
i386          randconfig-r2303-20261215    clang-17   sparse
i386          randconfig-r2303-20261215    gcc-14     sparse
i386          randconfig-r2304-20261215    gcc-14     sparse
i386          randconfig-r2305-20261215    gcc-15.3.0 sparse
i386          randconfig-r2307-20261215    gcc-8.5.0  sparse
loongarch                  alldefconfig    clang-17
loongarch                     defconfig    clang-22
loongarch      randconfig-2000-20261214    gcc-8.5.0
loongarch      randconfig-2000-20261215    gcc-9.5.0
loongarch      randconfig-2001-20261214    gcc-8.5.0
loongarch      randconfig-2001-20261215    gcc-9.5.0
loongarch      randconfig-2002-20261214    clang-18
loongarch      randconfig-2002-20261215    clang-17
loongarch      randconfig-2003-20261214    clang-18
loongarch      randconfig-2003-20261215    clang-17
loongarch      randconfig-2200-20261215    clang-18   smatch
loongarch     randconfig-r2100-20261215    gcc-14.4.0 cocci
loongarch     randconfig-r2101-20261215    clang-24   cocci
loongarch     randconfig-r2103-20261215    gcc-11.5.0 cocci
loongarch     randconfig-r2104-20261215    gcc-9.5.0  cocci
loongarch     randconfig-r2107-20261214    gcc-14.4.0 cocci
loongarch     randconfig-r2111-20261215    gcc-14.4.0 cocci
loongarch     randconfig-r2300-20261215    gcc-14     sparse
loongarch     randconfig-r2300-20261215    gcc-8.5.0  sparse
loongarch     randconfig-r2301-20261215    gcc-12.5.0 sparse
loongarch     randconfig-r2309-20261215    clang-17   sparse
loongarch     randconfig-r2310-20261215    gcc-9.5.0  sparse
m68k                          defconfig    clang-22
m68k                 m5235evb_defconfig    gcc-16.2.0
m68k                 m5329evb_defconfig    gcc-16.2.0
m68k                  mvme147_defconfig    gcc-16.2.0
m68k           randconfig-2000-20261214    gcc-13.5.0
m68k           randconfig-2000-20261215    gcc-13.5.0
m68k           randconfig-2001-20261214    gcc-13.5.0
m68k           randconfig-2001-20261215    gcc-13.5.0
m68k           randconfig-2200-20261214    gcc-13.5.0 smatch
m68k           randconfig-2200-20261215    gcc-12.5.0 smatch
m68k          randconfig-r2100-20261214    gcc-12.5.0 cocci
m68k          randconfig-r2101-20261215    gcc-9.5.0  cocci
m68k          randconfig-r2103-20261215    gcc-10.5.0 cocci
m68k          randconfig-r2110-20261215    clang-17   cocci
m68k          randconfig-r2110-20261215    gcc-16.2.0 cocci
m68k          randconfig-r2110-20261215    gcc-9.5.0  cocci
m68k          randconfig-r2111-20261215    gcc-13.5.0 cocci
m68k          randconfig-r2302-20261214    gcc-11.5.0 sparse
m68k          randconfig-r2310-20261215    clang-24   sparse
microblaze                    defconfig    clang-22
microblaze     randconfig-2000-20261214    gcc-13.5.0
microblaze     randconfig-2000-20261215    gcc-13.5.0
microblaze     randconfig-2001-20261215    gcc-13.5.0
microblaze     randconfig-2200-20261214    gcc-12.5.0 smatch
microblaze     randconfig-2200-20261215    gcc-8.5.0  smatch
microblaze    randconfig-r2102-20261215    clang-24   cocci
microblaze    randconfig-r2104-20261214    gcc-14.4.0 cocci
microblaze    randconfig-r2109-20261215    gcc-9.5.0  cocci
microblaze    randconfig-r2111-20261214    gcc-14.4.0 cocci
microblaze    randconfig-r2303-20261215    gcc-15.3.0 sparse
microblaze    randconfig-r2305-20261214    gcc-11.5.0 sparse
microblaze    randconfig-r2306-20261214    clang-24   sparse
microblaze    randconfig-r2308-20261215    gcc-11.5.0 sparse
microblaze    randconfig-r2309-20261215    clang-24   sparse
microblaze    randconfig-r2309-20261215    gcc-9.5.0  sparse
microblaze    randconfig-r2310-20261215    gcc-11.5.0 sparse
mips                    ath79_defconfig    clang-17
mips                  bcm47xx_defconfig    clang-17
mips            cavium_octeon_defconfig    gcc-16.2.0
mips               decstation_defconfig    gcc-16.2.0
mips                    eyeq5_defconfig    gcc-16.2.0
mips                     ip30_defconfig    gcc-16.2.0
mips                maltaaprp_defconfig    clang-24
mips            maltasmvp_eva_defconfig    gcc-16.2.0
mips              maltaup_xpa_defconfig    clang-24
mips                pic32mzda_defconfig    clang-17
mips           randconfig-2000-20261214    clang-17
mips           randconfig-2000-20261215    gcc-8.5.0
mips           randconfig-2001-20261214    clang-17
mips           randconfig-2001-20261215    gcc-8.5.0
mips           randconfig-2002-20261214    clang-17
mips           randconfig-2002-20261215    gcc-8.5.0
mips           randconfig-2200-20261215    clang-17   smatch
mips          randconfig-r2101-20261215    gcc-14.4.0 cocci
mips          randconfig-r2101-20261215    gcc-16.2.0 cocci
mips          randconfig-r2104-20261214    gcc-10.5.0 cocci
mips          randconfig-r2104-20261215    gcc-10.5.0 cocci
mips          randconfig-r2105-20261215    gcc-9.5.0  cocci
mips          randconfig-r2106-20261214    gcc-14.4.0 cocci
mips          randconfig-r2111-20261215    gcc-9.5.0  cocci
mips          randconfig-r2300-20261215    gcc-15.3.0 sparse
mips          randconfig-r2301-20261215    gcc-14     sparse
mips          randconfig-r2306-20261215    clang-17   sparse
mips          randconfig-r2306-20261215    gcc-12.5.0 sparse
mips          randconfig-r2308-20261214    clang-24   sparse
mips          randconfig-r2308-20261214    gcc-8.5.0  sparse
mips          randconfig-r2311-20261214    gcc-8.5.0  sparse
mips          randconfig-r2311-20261215    clang-17   sparse
mips          randconfig-r2311-20261215    clang-24   sparse
nios2                         defconfig    clang-22
nios2          randconfig-2000-20261214    gcc-8.5.0
nios2          randconfig-2000-20261215    gcc-9.5.0
nios2          randconfig-2001-20261214    gcc-8.5.0
nios2          randconfig-2001-20261215    gcc-9.5.0
nios2          randconfig-2002-20261214    clang-18
nios2          randconfig-2002-20261215    clang-17
nios2          randconfig-2003-20261214    clang-18
nios2          randconfig-2003-20261215    clang-17
nios2          randconfig-2200-20261214    gcc-8.5.0  smatch
nios2          randconfig-2200-20261215    gcc-9.5.0  smatch
nios2         randconfig-r2100-20261215    gcc-10.5.0 cocci
nios2         randconfig-r2104-20261214    gcc-12.5.0 cocci
nios2         randconfig-r2106-20261215    gcc-16.2.0 cocci
nios2         randconfig-r2111-20261214    gcc-14.4.0 cocci
nios2         randconfig-r2303-20261215    gcc-8.5.0  sparse
nios2         randconfig-r2305-20261215    gcc-14     sparse
nios2         randconfig-r2308-20261215    gcc-8.5.0  sparse
nios2         randconfig-r2311-20261215    gcc-9.5.0  sparse
openrisc             de0_nano_defconfig    gcc-16.2.0
openrisc                      defconfig    gcc-16.2.0
openrisc       randconfig-2000-20261214    clang-17
openrisc       randconfig-2000-20261215    gcc-8.5.0
openrisc       randconfig-2001-20261214    clang-17
openrisc       randconfig-2001-20261215    gcc-8.5.0
openrisc       randconfig-2002-20261214    clang-17
openrisc       randconfig-2002-20261215    gcc-8.5.0
openrisc       randconfig-2200-20261215    gcc-9.5.0  smatch
openrisc      randconfig-r2100-20261215    clang-24   cocci
openrisc      randconfig-r2100-20261215    gcc-16.2.0 cocci
openrisc      randconfig-r2102-20261215    gcc-9.5.0  cocci
openrisc      randconfig-r2104-20261215    gcc-11.5.0 cocci
openrisc      randconfig-r2105-20261215    gcc-9.5.0  cocci
openrisc      randconfig-r2109-20261215    gcc-8.5.0  cocci
openrisc      randconfig-r2111-20261215    clang-17   cocci
openrisc      randconfig-r2301-20261215    gcc-8.5.0  sparse
openrisc      randconfig-r2304-20261214    gcc-11.5.0 sparse
openrisc      randconfig-r2307-20261215    gcc-9.5.0  sparse
openrisc      randconfig-r2309-20261215    gcc-16.2.0 sparse
parisc                        defconfig    gcc-16.2.0
parisc         randconfig-2000-20261214    gcc-8.5.0
parisc         randconfig-2000-20261215    gcc-9.5.0
parisc         randconfig-2001-20261214    gcc-8.5.0
parisc         randconfig-2001-20261215    gcc-9.5.0
parisc         randconfig-2002-20261214    gcc-8.5.0
parisc         randconfig-2002-20261215    gcc-10.5.0
parisc         randconfig-2003-20261214    gcc-8.5.0
parisc         randconfig-2003-20261215    gcc-10.5.0
parisc         randconfig-2200-20261215    gcc-11.5.0 smatch
parisc        randconfig-r2100-20261215    gcc-8.5.0  cocci
parisc        randconfig-r2109-20261215    gcc-13.5.0 cocci
parisc        randconfig-r2109-20261215    gcc-14.4.0 cocci
parisc        randconfig-r2110-20261215    gcc-13.5.0 cocci
parisc        randconfig-r2111-20261215    gcc-16.2.0 cocci
parisc        randconfig-r2301-20261215    clang-23   sparse
parisc        randconfig-r2304-20261215    clang-21   sparse
parisc        randconfig-r2304-20261215    gcc-12.5.0 sparse
parisc        randconfig-r2306-20261215    clang-24   sparse
parisc        randconfig-r2306-20261215    gcc-8.5.0  sparse
parisc        randconfig-r2311-20261215    gcc-12.5.0 sparse
parisc64                      defconfig    clang-22
powerpc           linkstation_defconfig    clang-17
powerpc               powernv_defconfig    gcc-16.2.0
powerpc               rainier_defconfig    gcc-16.2.0
powerpc        randconfig-2000-20261214    gcc-8.5.0
powerpc        randconfig-2000-20261215    clang-23
powerpc        randconfig-2001-20261214    gcc-8.5.0
powerpc        randconfig-2001-20261215    clang-23
powerpc        randconfig-2002-20261214    gcc-8.5.0
powerpc        randconfig-2002-20261215    clang-23
powerpc        randconfig-2003-20261214    gcc-8.5.0
powerpc        randconfig-2003-20261215    gcc-10.5.0
powerpc        randconfig-2004-20261214    gcc-8.5.0
powerpc        randconfig-2004-20261215    gcc-10.5.0
powerpc        randconfig-2200-20261214    gcc-9.5.0  smatch
powerpc        randconfig-2200-20261215    gcc-12.5.0 smatch
powerpc       randconfig-r2101-20261215    gcc-11.5.0 cocci
powerpc       randconfig-r2102-20261215    gcc-14.4.0 cocci
powerpc       randconfig-r2107-20261215    gcc-14.4.0 cocci
powerpc       randconfig-r2302-20261215    clang-17   sparse
powerpc       randconfig-r2305-20261215    clang-23   sparse
powerpc       randconfig-r2306-20261215    gcc-10.5.0 sparse
powerpc       randconfig-r2307-20261214    clang-24   sparse
powerpc       randconfig-r2308-20261215    gcc-10.5.0 sparse
powerpc       randconfig-r2311-20261215    gcc-11.5.0 sparse
powerpc              sam440ep_defconfig    clang-24
powerpc              socrates_defconfig    gcc-16.2.0
powerpc               stx_gp3_defconfig    gcc-16.2.0
powerpc               tqm8540_defconfig    gcc-16.2.0
powerpc               tqm8548_defconfig    gcc-16.2.0
powerpc64      randconfig-2000-20261214    gcc-8.5.0
powerpc64      randconfig-2000-20261215    clang-23
powerpc64      randconfig-2001-20261214    gcc-8.5.0
powerpc64      randconfig-2001-20261215    clang-23
powerpc64      randconfig-2002-20261214    gcc-8.5.0
powerpc64      randconfig-2002-20261215    clang-23
powerpc64      randconfig-2003-20261214    gcc-8.5.0
powerpc64      randconfig-2003-20261215    gcc-10.5.0
powerpc64      randconfig-2004-20261214    gcc-8.5.0
powerpc64      randconfig-2004-20261215    gcc-10.5.0
powerpc64      randconfig-2200-20261215    clang-17   smatch
powerpc64     randconfig-r2101-20261214    gcc-10.5.0 cocci
powerpc64     randconfig-r2103-20261215    gcc-8.5.0  cocci
powerpc64     randconfig-r2104-20261215    gcc-8.5.0  cocci
powerpc64     randconfig-r2104-20261215    gcc-9.5.0  cocci
powerpc64     randconfig-r2107-20261214    gcc-14.4.0 cocci
powerpc64     randconfig-r2107-20261215    clang-17   cocci
powerpc64     randconfig-r2108-20261215    gcc-9.5.0  cocci
powerpc64     randconfig-r2109-20261215    clang-17   cocci
powerpc64     randconfig-r2303-20261215    clang-21   sparse
powerpc64     randconfig-r2306-20261215    gcc-16.2.0 sparse
powerpc64     randconfig-r2306-20261215    gcc-9.5.0  sparse
powerpc64     randconfig-r2307-20261215    clang-17   sparse
powerpc64     randconfig-r2309-20261215    gcc-9.5.0  sparse
powerpc64     randconfig-r2310-20261215    gcc-9.5.0  sparse
riscv                         defconfig    gcc-16.2.0
riscv          randconfig-2000-20261214    clang-20
riscv          randconfig-2000-20261215    clang-24
riscv          randconfig-2001-20261214    clang-20
riscv          randconfig-2001-20261215    clang-24
riscv          randconfig-2002-20261214    clang-20
riscv          randconfig-2002-20261215    clang-24
riscv          randconfig-2003-20261214    clang-20
riscv          randconfig-2003-20261215    clang-24
riscv          randconfig-2004-20261214    clang-20
riscv          randconfig-2004-20261215    clang-24
riscv          randconfig-2005-20261214    clang-20
riscv          randconfig-2005-20261215    clang-24
riscv          randconfig-2006-20261214    gcc-13.5.0
riscv          randconfig-2006-20261215    gcc-8.5.0
riscv          randconfig-2007-20261214    gcc-13.5.0
riscv          randconfig-2007-20261215    gcc-8.5.0
riscv          randconfig-2200-20261214    gcc-8.5.0  smatch
riscv          randconfig-2200-20261215    gcc-12.5.0 smatch
riscv         randconfig-r2100-20261215    gcc-9.5.0  cocci
riscv         randconfig-r2103-20261214    gcc-14.4.0 cocci
riscv         randconfig-r2103-20261215    gcc-14.4.0 cocci
riscv         randconfig-r2103-20261215    gcc-9.5.0  cocci
riscv         randconfig-r2106-20261215    gcc-8.5.0  cocci
riscv         randconfig-r2107-20261215    gcc-9.5.0  cocci
riscv         randconfig-r2108-20261215    gcc-13.5.0 cocci
riscv         randconfig-r2109-20261214    gcc-14.4.0 cocci
riscv         randconfig-r2110-20261214    gcc-14.4.0 cocci
riscv         randconfig-r2307-20261214    gcc-8.5.0  sparse
riscv         randconfig-r2311-20261215    gcc-8.5.0  sparse
s390                    debug_defconfig    clang-17
s390                          defconfig    gcc-16.2.0
s390           randconfig-2000-20261214    clang-24
s390           randconfig-2000-20261215    gcc-10.5.0
s390           randconfig-2001-20261214    clang-24
s390           randconfig-2001-20261215    gcc-10.5.0
s390           randconfig-2002-20261214    clang-24
s390           randconfig-2002-20261215    gcc-10.5.0
s390           randconfig-2003-20261214    clang-24
s390           randconfig-2003-20261215    gcc-10.5.0
s390           randconfig-2004-20261214    clang-24
s390           randconfig-2004-20261215    gcc-10.5.0
s390           randconfig-2005-20261214    clang-24
s390           randconfig-2005-20261215    gcc-10.5.0
s390           randconfig-2006-20261214    gcc-13.5.0
s390           randconfig-2006-20261215    gcc-8.5.0
s390           randconfig-2007-20261214    gcc-13.5.0
s390           randconfig-2007-20261215    gcc-8.5.0
s390           randconfig-2200-20261215    gcc-8.5.0  smatch
s390          randconfig-r2101-20261215    gcc-10.5.0 cocci
s390          randconfig-r2101-20261215    gcc-9.5.0  cocci
s390          randconfig-r2105-20261215    clang-24   cocci
s390          randconfig-r2107-20261215    gcc-8.5.0  cocci
s390          randconfig-r2109-20261215    gcc-16.2.0 cocci
s390          randconfig-r2110-20261215    gcc-14.4.0 cocci
s390          randconfig-r2300-20261214    clang-20   sparse
s390          randconfig-r2302-20261215    clang-21   sparse
s390          randconfig-r2304-20261215    gcc-8.5.0  sparse
s390          randconfig-r2305-20261215    gcc-12.5.0 sparse
s390          randconfig-r2306-20261215    gcc-11.5.0 sparse
s390          randconfig-r2309-20261215    gcc-8.5.0  sparse
s390          randconfig-r2311-20261214    clang-24   sparse
s390          randconfig-r2311-20261215    gcc-9.5.0  sparse
s390                 zfcpdump_defconfig    gcc-16.2.0
sh                            defconfig    gcc-14
sh                  dreamcast_defconfig    gcc-16.2.0
sh          ecovec24-romimage_defconfig    gcc-16.2.0
sh                       espt_defconfig    clang-24
sh                      hp6xx_defconfig    gcc-16.2.0
sh                      migor_defconfig    gcc-16.2.0
sh                    r7785rp_defconfig    clang-24
sh             randconfig-2000-20261215    gcc-15.3.0
sh             randconfig-2001-20261215    gcc-15.3.0
sh             randconfig-2002-20261215    gcc-15.3.0
sh             randconfig-2003-20261215    gcc-15.3.0
sh             randconfig-2004-20261215    gcc-15.3.0
sh             randconfig-2005-20261215    gcc-15.3.0
sh             randconfig-2006-20261214    gcc-13.5.0
sh             randconfig-2006-20261215    gcc-8.5.0
sh             randconfig-2007-20261214    gcc-13.5.0
sh             randconfig-2007-20261215    gcc-8.5.0
sh             randconfig-2200-20261215    gcc-13.5.0 smatch
sh            randconfig-r2101-20261214    gcc-12.5.0 cocci
sh            randconfig-r2101-20261215    gcc-9.5.0  cocci
sh            randconfig-r2102-20261214    gcc-12.5.0 cocci
sh            randconfig-r2102-20261215    gcc-11.5.0 cocci
sh            randconfig-r2107-20261215    gcc-9.5.0  cocci
sh            randconfig-r2108-20261214    gcc-14.4.0 cocci
sh            randconfig-r2108-20261215    gcc-9.5.0  cocci
sh            randconfig-r2300-20261215    clang-17   sparse
sh            randconfig-r2300-20261215    gcc-12.5.0 sparse
sh            randconfig-r2305-20261214    clang-20   sparse
sh            randconfig-r2307-20261215    gcc-9.5.0  sparse
sh            randconfig-r2308-20261215    gcc-9.5.0  sparse
sh            randconfig-r2310-20261215    gcc-16.2.0 sparse
sh                     se7206_defconfig    clang-17
sh                      shmin_defconfig    gcc-16.2.0
sh                       shx3_defconfig    clang-17
sparc                         defconfig    gcc-16.2.0
sparc          randconfig-2000-20261214    clang-20
sparc          randconfig-2000-20261215    clang-21
sparc          randconfig-2001-20261214    clang-20
sparc          randconfig-2001-20261215    clang-21
sparc          randconfig-2002-20261214    gcc-14
sparc          randconfig-2002-20261215    gcc-14
sparc          randconfig-2003-20261214    gcc-14
sparc          randconfig-2003-20261215    gcc-14
sparc          randconfig-2200-20261215    gcc-8.5.0  smatch
sparc         randconfig-r2103-20261214    gcc-12.5.0 cocci
sparc         randconfig-r2108-20261214    gcc-14.4.0 cocci
sparc         randconfig-r2110-20261215    gcc-8.5.0  cocci
sparc         randconfig-r2300-20261215    gcc-8.5.0  sparse
sparc         randconfig-r2302-20261215    clang-23   sparse
sparc         randconfig-r2302-20261215    gcc-15.3.0 sparse
sparc         randconfig-r2307-20261215    gcc-12.5.0 sparse
sparc         randconfig-r2308-20261215    gcc-16.2.0 sparse
sparc         randconfig-r2309-20261215    gcc-11.5.0 sparse
sparc64                       defconfig    gcc-14
sparc64        randconfig-2000-20261214    clang-20
sparc64        randconfig-2000-20261215    clang-21
sparc64        randconfig-2001-20261214    clang-20
sparc64        randconfig-2001-20261215    clang-21
sparc64        randconfig-2002-20261214    gcc-14
sparc64        randconfig-2002-20261215    gcc-14
sparc64        randconfig-2003-20261214    gcc-14
sparc64        randconfig-2003-20261215    gcc-14
sparc64        randconfig-2200-20261214    gcc-8.5.0  smatch
sparc64        randconfig-2200-20261215    gcc-16.2.0 smatch
sparc64       randconfig-r2102-20261215    gcc-9.5.0  cocci
sparc64       randconfig-r2107-20261215    gcc-16.2.0 cocci
sparc64       randconfig-r2111-20261214    gcc-11.5.0 cocci
sparc64       randconfig-r2300-20261214    gcc-11.5.0 sparse
sparc64       randconfig-r2305-20261215    gcc-8.5.0  sparse
sparc64       randconfig-r2307-20261215    gcc-10.5.0 sparse
sparc64       randconfig-r2310-20261214    gcc-8.5.0  sparse
um                            defconfig    gcc-14
um                       i386_defconfig    gcc-14
um             randconfig-2000-20261214    clang-20
um             randconfig-2000-20261215    clang-21
um             randconfig-2001-20261214    clang-20
um             randconfig-2001-20261215    clang-21
um             randconfig-2002-20261214    gcc-14
um             randconfig-2002-20261215    gcc-14
um             randconfig-2003-20261214    gcc-14
um             randconfig-2003-20261215    gcc-14
um             randconfig-2200-20261215    gcc-14     smatch
um            randconfig-r2102-20261214    gcc-14.4.0 cocci
um            randconfig-r2106-20261215    clang-17   cocci
um            randconfig-r2106-20261215    gcc-9.5.0  cocci
um            randconfig-r2304-20261214    clang-20   sparse
um            randconfig-r2305-20261215    clang-21   sparse
um            randconfig-r2306-20261215    gcc-9.5.0  sparse
um            randconfig-r2308-20261215    gcc-9.5.0  sparse
um            randconfig-r2311-20261215    gcc-16.2.0 sparse
um                     x86_64_defconfig    gcc-14
x86_64                        defconfig    gcc-14
x86_64                            kexec    clang-23
x86_64         randconfig-2000-20261214    gcc-14
x86_64         randconfig-2000-20261215    gcc-14
x86_64         randconfig-2001-20261214    gcc-14
x86_64         randconfig-2001-20261215    gcc-14
x86_64         randconfig-2002-20261214    gcc-14
x86_64         randconfig-2002-20261215    gcc-14
x86_64         randconfig-2003-20261214    gcc-14
x86_64         randconfig-2003-20261215    gcc-14
x86_64         randconfig-2004-20261214    gcc-14
x86_64         randconfig-2004-20261215    gcc-14
x86_64         randconfig-2005-20261214    gcc-14
x86_64         randconfig-2005-20261215    gcc-14
x86_64         randconfig-2006-20261214    gcc-14
x86_64         randconfig-2006-20261215    gcc-14
x86_64         randconfig-2007-20261214    gcc-14
x86_64         randconfig-2007-20261215    gcc-14
x86_64         randconfig-2008-20261214    gcc-14
x86_64         randconfig-2008-20261215    gcc-14
x86_64         randconfig-2009-20261214    gcc-14
x86_64         randconfig-2009-20261215    gcc-14
x86_64         randconfig-2010-20261214    gcc-14
x86_64         randconfig-2010-20261215    gcc-14
x86_64         randconfig-2011-20261214    gcc-14
x86_64         randconfig-2011-20261215    gcc-14
x86_64         randconfig-2100-20261214    clang-23   cocci
x86_64         randconfig-2100-20261215    gcc-14     cocci
x86_64         randconfig-2101-20261214    clang-23   cocci
x86_64         randconfig-2101-20261215    gcc-14     cocci
x86_64         randconfig-2102-20261214    clang-23   cocci
x86_64         randconfig-2102-20261215    gcc-14     cocci
x86_64         randconfig-2103-20261214    clang-23   cocci
x86_64         randconfig-2103-20261215    gcc-14     cocci
x86_64         randconfig-2104-20261214    clang-23   cocci
x86_64         randconfig-2104-20261215    gcc-14     cocci
x86_64         randconfig-2105-20261214    clang-23   cocci
x86_64         randconfig-2105-20261215    gcc-14     cocci
x86_64         randconfig-2200-20261214    gcc-14     smatch
x86_64         randconfig-2200-20261215    clang-23   smatch
x86_64         randconfig-2300-20261214    clang-23   sparse
x86_64         randconfig-2300-20261215    clang-23   sparse
x86_64         randconfig-2301-20261214    clang-23   sparse
x86_64         randconfig-2301-20261215    clang-23   sparse
x86_64         randconfig-2302-20261214    clang-23   sparse
x86_64         randconfig-2302-20261215    clang-23   sparse
x86_64        randconfig-r2101-20261214    gcc-14.4.0 cocci
x86_64        randconfig-r2102-20261215    gcc-10.5.0 cocci
x86_64        randconfig-r2105-20261214    gcc-14.4.0 cocci
x86_64        randconfig-r2105-20261215    gcc-14.4.0 cocci
x86_64        randconfig-r2106-20261214    gcc-14.4.0 cocci
x86_64        randconfig-r2107-20261215    gcc-13.5.0 cocci
x86_64        randconfig-r2303-20261214    clang-20   sparse
x86_64        randconfig-r2305-20261215    gcc-8.5.0  sparse
x86_64        randconfig-r2308-20261215    gcc-12.5.0 sparse
x86_64        randconfig-r2310-20261215    gcc-12.5.0 sparse
x86_64                         rhel-9.4    clang-23
x86_64                     rhel-9.4-bpf    clang-23
x86_64                    rhel-9.4-func    clang-23
x86_64              rhel-9.4-kselftests    clang-23
x86_64                   rhel-9.4-kunit    clang-23
x86_64                     rhel-9.4-ltp    clang-23
x86_64                    rhel-9.4-rust    clang-23
xtensa            cadence_csp_defconfig    clang-24
xtensa         randconfig-2000-20261214    gcc-14.4.0
xtensa         randconfig-2000-20261215    gcc-15.3.0
xtensa         randconfig-2001-20261214    gcc-14.4.0
xtensa         randconfig-2001-20261215    gcc-15.3.0
xtensa         randconfig-2002-20261214    gcc-14
xtensa         randconfig-2002-20261215    gcc-14
xtensa         randconfig-2003-20261214    gcc-14
xtensa         randconfig-2003-20261215    gcc-14
xtensa         randconfig-2200-20261215    gcc-11.5.0 smatch
xtensa        randconfig-r2100-20261214    gcc-14.4.0 cocci
xtensa        randconfig-r2100-20261215    gcc-11.5.0 cocci
xtensa        randconfig-r2102-20261215    gcc-16.2.0 cocci
xtensa        randconfig-r2103-20261215    gcc-16.2.0 cocci
xtensa        randconfig-r2104-20261215    gcc-16.2.0 cocci
xtensa        randconfig-r2108-20261215    gcc-14.4.0 cocci
xtensa        randconfig-r2110-20261214    gcc-14.4.0 cocci
xtensa        randconfig-r2302-20261214    clang-20   sparse
xtensa        randconfig-r2302-20261215    gcc-14     sparse
xtensa        randconfig-r2306-20261214    gcc-8.5.0  sparse
xtensa        randconfig-r2309-20261215    gcc-12.5.0 sparse
xtensa        randconfig-r2310-20261215    gcc-8.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
