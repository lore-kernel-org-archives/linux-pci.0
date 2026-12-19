Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797651376;
	b=IOLND/ALq5y40s02xZ8SpTxOeKFnAin8MXTp7AlHTH+txVmcCkAD8eRYJJmxcopDUJM7
	 KMsSfFi2SMoXiSWqGp4sUjlGwYbWcpl+v6sWaWkwc3bsjQRY+UA/BGbo2kaoz5XkRvR+B
	 Pe8UMutHbznrU8yaHCNggLRHfvMr1pfjxTVKKxPzT8vaud9P3kgAfJgck3oByxIjA+ygk
	 0NACUsZng1jL15wUDROtmYsTI9vLyYd2noNqamWPlQ27QtXZvfOPOxO14wUiiLAxh8fEx
	 bprToeSNa1Hbo3fGVyhSdf6qVJZMuh5KQNLp1YF4g1w0b2BCocPme08jzSyQ/dZrOpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797651376;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=S/kY9aensSJEAtVM8N59mxwosNWdviT15QXu5Ki88sc=;
	b=H/V2gVGR+kXk5p6hwxrPu+QYi6xpke3TZEhdFKl9upZLZWk7v51xvAkQ2Del1DqoadtH
	 2LAX4qfvU6VySgr2ww4F4JecSqSsaB4xPbDA18SbGwbBatCLO8dUiH6iSN0QfVcfi1uac
	 RqGA7Ag/PbEhFv1WEv3qZvyi2Spy4o9m6Fa4Det15uPuGOdbQz9SvFQADOiTVhdYTloMS
	 Bg7ZmRXHl9ZnzzosATGB4xOYwOndx7lDX3K3U4EE0oypCVLz3s2pgYra7yz7UrdP/DAK9
	 WGQUI3ivftm9GN5R4NgCpGQ80BcuXwB1CMrFI774dEGq6gXJ5IX4ndqhzg2tr00aPBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JnAZba7w;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E1D606A32D
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 03:36:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34E1D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JnAZba7w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797651375; x=1829187375;
  h=date:from:to:cc:subject:message-id;
  bh=JfDHjR0ku5c2FKW96yca5sDmBwDxFPrqBQlzbvw7vII=;
  b=JnAZba7wH2X7SJkZQWsbWyeaq1a9fxCX3UDr2+37faufE+LtTTvHIKBR
   3sCV07ASAc548iq3rLYyDdD4oRtzrlCfRi5zNuwne9kRssV92Ozd6Plbl
   qo5V6CdDhgZcplbDJLwCgLb/7Gn3EfnASz4/SVxCjaRzJi3Uu2JL45nNo
   EuTpwcTyvIUoFcETDOlTgQV3KSQidbt6IhFZgEdHe9XYwb3oVN1GloIfe
   O376iJZTqYdbKAnaZ1g400wOc6P6GGjoN26d2hNV1QktcuU28asKAvHUK
   /01uQeEbpIX6WMfEMfjBHRvbeHRzREPKl3xSkfcNL67ip6cOXTEej2Bwk
   g==;
X-CSE-ConnectionGUID: sA0SHTMGQi+c68jb1nicig==
X-CSE-MsgGUID: pIzhvK0bS3+OBtoRUWAEog==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="1576225"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="1576225"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 19:36:15 -0800
X-CSE-ConnectionGUID: JLMOjBq3SaObboWZdyQc4g==
X-CSE-MsgGUID: 5rz2ECSNSF+1haP7rZSBGg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18467251"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa007.fm.intel.com with ESMTP; 18 Dec 2026 19:36:13 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xelEw-00000000SPD-3rgI;
	Sat, 19 Dec 2026 03:36:10 +0000
Date: Sat, 19 Dec 2026 11:35:50 +0800
From: kernel test robot <lkp@intel.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
Subject: [pci:controller:mediatek-gen3] BUILD SUCCESS
 78b62050105a27f8a7cef9834334b6ba0f2d2f0e
Message-ID: <20261219113550.YJgtSo2j-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git controller/mediatek-gen3
branch HEAD: 78b62050105a27f8a7cef9834334b6ba0f2d2f0e  PCI: mediatek-gen3: Fix inverted max-link-speed comparison

elapsed time: 2191m

configs tested: 463
configs skipped: 5

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261218    gcc-16.2.0
alpha        randconfig-2001-20261218    gcc-16.2.0
alpha        randconfig-2200-20261218    gcc-12.5.0 smatch
alpha        randconfig-2200-20261219    gcc-13.5.0 smatch
alpha       randconfig-r2102-20261218    clang-17   cocci
alpha       randconfig-r2104-20261218    gcc-14     cocci
alpha       randconfig-r2107-20261218    clang-24   cocci
alpha       randconfig-r2107-20261218    gcc-13     cocci
alpha       randconfig-r2109-20261218    clang-24   cocci
alpha       randconfig-r2307-20261218    clang-24   sparse
alpha       randconfig-r2308-20261218    gcc-13.5.0 sparse
arc                  axs103_defconfig    gcc-16.2.0
arc              axs103_smp_defconfig    gcc-16.2.0
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261218    gcc-8.5.0
arc          randconfig-2000-20261219    gcc-13.5.0
arc          randconfig-2001-20261218    gcc-8.5.0
arc          randconfig-2001-20261219    gcc-13.5.0
arc          randconfig-2002-20261218    gcc-8.5.0
arc          randconfig-2002-20261219    gcc-13.5.0
arc          randconfig-2003-20261218    gcc-8.5.0
arc          randconfig-2003-20261219    gcc-13.5.0
arc          randconfig-2004-20261218    gcc-8.5.0
arc          randconfig-2004-20261219    gcc-13.5.0
arc          randconfig-2005-20261218    gcc-8.5.0
arc          randconfig-2005-20261219    gcc-13.5.0
arc          randconfig-2006-20261218    clang-24
arc          randconfig-2007-20261218    clang-24
arc          randconfig-2200-20261218    gcc-12.5.0 smatch
arc          randconfig-2200-20261219    gcc-13.5.0 smatch
arc         randconfig-r2100-20261218    gcc-13.5.0 cocci
arc         randconfig-r2103-20261218    clang-18   cocci
arc         randconfig-r2104-20261218    clang-17   cocci
arc         randconfig-r2107-20261218    gcc-11.5.0 cocci
arc         randconfig-r2303-20261218    gcc-14     sparse
arc         randconfig-r2305-20261218    gcc-14     sparse
arc                   tb10x_defconfig    gcc-16.2.0
arm               aspeed_g4_defconfig    clang-17
arm                         defconfig    gcc-16.2.0
arm                keystone_defconfig    clang-17
arm                 lpc18xx_defconfig    gcc-16.2.0
arm                 orion5x_defconfig    gcc-16.2.0
arm                     pxa_defconfig    gcc-16.2.0
arm          randconfig-2000-20261218    clang-18
arm          randconfig-2001-20261218    clang-18
arm          randconfig-2002-20261218    clang-18
arm          randconfig-2003-20261218    clang-24
arm          randconfig-2004-20261218    clang-24
arm          randconfig-2005-20261218    clang-24
arm          randconfig-2006-20261218    clang-24
arm          randconfig-2200-20261218    gcc-10.5.0 smatch
arm          randconfig-2200-20261219    gcc-15.3.0 smatch
arm         randconfig-r2106-20261218    clang-24   cocci
arm         randconfig-r2108-20261218    clang-24   cocci
arm         randconfig-r2109-20261218    gcc-11.5.0 cocci
arm         randconfig-r2305-20261218    gcc-13.5.0 sparse
arm         randconfig-r2307-20261218    clang-24   sparse
arm                 socfpga_defconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261218    clang-18
arm64        randconfig-2001-20261218    clang-18
arm64        randconfig-2002-20261218    clang-18
arm64        randconfig-2003-20261218    gcc-16.2.0
arm64        randconfig-2004-20261218    gcc-16.2.0
arm64        randconfig-2005-20261218    gcc-16.2.0
arm64        randconfig-2006-20261218    gcc-16.2.0
arm64        randconfig-2200-20261218    gcc-11.5.0 smatch
arm64        randconfig-2200-20261219    clang-17   smatch
arm64       randconfig-r2106-20261218    clang-24   cocci
arm64       randconfig-r2108-20261218    clang-24   cocci
arm64       randconfig-r2109-20261218    gcc-8.5.0  cocci
arm64       randconfig-r2300-20261218    gcc-13.5.0 sparse
arm64       randconfig-r2303-20261218    gcc-13.5.0 sparse
arm64       randconfig-r2307-20261218    gcc-13.5.0 sparse
arm64       randconfig-r2308-20261218    gcc-13.5.0 sparse
arm64       randconfig-r2311-20261218    clang-24   sparse
csky                        defconfig    clang-24
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261218    gcc-16.2.0
csky         randconfig-2000-20261219    gcc-15.3.0
csky         randconfig-2001-20261218    gcc-16.2.0
csky         randconfig-2001-20261219    gcc-15.3.0
csky         randconfig-2002-20261218    gcc-16.2.0
csky         randconfig-2003-20261218    gcc-16.2.0
csky         randconfig-2200-20261218    gcc-16.2.0 smatch
csky         randconfig-2200-20261219    gcc-13.5.0 smatch
csky        randconfig-r2101-20261218    gcc-14     cocci
csky        randconfig-r2109-20261218    clang-24   cocci
csky        randconfig-r2304-20261218    gcc-13.5.0 sparse
csky        randconfig-r2306-20261218    gcc-16.2.0 sparse
hexagon                  alldefconfig    clang-17
hexagon                  alldefconfig    gcc-16.2.0
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261218    gcc-16.2.0
hexagon      randconfig-2000-20261219    gcc-15.3.0
hexagon      randconfig-2001-20261218    gcc-16.2.0
hexagon      randconfig-2001-20261219    gcc-15.3.0
hexagon      randconfig-2002-20261218    clang-24
hexagon      randconfig-2003-20261218    clang-24
hexagon      randconfig-2200-20261218    clang-24   smatch
hexagon      randconfig-2200-20261219    clang-23   smatch
hexagon     randconfig-r2101-20261218    clang-17   cocci
hexagon     randconfig-r2104-20261218    clang-18   cocci
hexagon     randconfig-r2311-20261218    clang-24   sparse
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261218    clang-23
i386         randconfig-2001-20261218    clang-23
i386         randconfig-2002-20261218    clang-23
i386         randconfig-2003-20261218    clang-23
i386         randconfig-2004-20261218    clang-23
i386         randconfig-2005-20261218    clang-23
i386         randconfig-2006-20261218    gcc-14
i386         randconfig-2007-20261218    gcc-14
i386         randconfig-2008-20261218    gcc-14
i386         randconfig-2009-20261218    gcc-14
i386         randconfig-2010-20261218    gcc-14
i386         randconfig-2011-20261218    gcc-14
i386         randconfig-2012-20261218    gcc-14
i386         randconfig-2100-20261218    clang-23   cocci
i386         randconfig-2101-20261218    clang-23   cocci
i386         randconfig-2102-20261218    clang-23   cocci
i386         randconfig-2103-20261218    clang-23   cocci
i386         randconfig-2104-20261218    clang-23   cocci
i386         randconfig-2105-20261218    clang-23   cocci
i386         randconfig-2200-20261218    gcc-14     smatch
i386         randconfig-2200-20261219    clang-23   smatch
i386         randconfig-2300-20261218    clang-23   sparse
i386         randconfig-2301-20261218    clang-23   sparse
i386         randconfig-2302-20261218    clang-23   sparse
i386        randconfig-r2105-20261219    clang-24   cocci
i386        randconfig-r2106-20261218    gcc-11.5.0 cocci
i386        randconfig-r2110-20261218    clang-24   cocci
i386        randconfig-r2111-20261218    clang-24   cocci
i386        randconfig-r2301-20261218    gcc-14     sparse
i386        randconfig-r2302-20261218    gcc-14     sparse
i386        randconfig-r2304-20261218    gcc-14     sparse
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261218    gcc-12.5.0
loongarch    randconfig-2000-20261219    gcc-15.3.0
loongarch    randconfig-2001-20261218    gcc-12.5.0
loongarch    randconfig-2001-20261219    gcc-15.3.0
loongarch    randconfig-2002-20261218    clang-24
loongarch    randconfig-2003-20261218    clang-24
loongarch    randconfig-2200-20261218    gcc-16.2.0 smatch
loongarch    randconfig-2200-20261219    clang-21   smatch
loongarch   randconfig-r2103-20261218    gcc-13.5.0 cocci
loongarch   randconfig-r2108-20261218    gcc-11.5.0 cocci
loongarch   randconfig-r2301-20261218    gcc-13.5.0 sparse
loongarch   randconfig-r2309-20261218    gcc-13.5.0 sparse
m68k                 amcore_defconfig    gcc-16.2.0
m68k                        defconfig    clang-22
m68k                m5407c3_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261218    gcc-16.2.0
m68k         randconfig-2001-20261218    gcc-16.2.0
m68k         randconfig-2200-20261218    gcc-13.5.0 smatch
m68k         randconfig-2200-20261219    gcc-16.2.0 smatch
m68k        randconfig-r2101-20261218    clang-18   cocci
m68k        randconfig-r2102-20261218    gcc-14     cocci
m68k        randconfig-r2102-20261219    clang-24   cocci
m68k        randconfig-r2105-20261218    gcc-13.5.0 cocci
m68k        randconfig-r2108-20261218    gcc-13     cocci
m68k        randconfig-r2111-20261218    clang-24   cocci
m68k        randconfig-r2303-20261218    gcc-14     sparse
m68k        randconfig-r2306-20261218    clang-24   sparse
m68k        randconfig-r2309-20261218    gcc-16.2.0 sparse
m68k                   sun3_defconfig    clang-24
microblaze                  defconfig    clang-22
microblaze   randconfig-2000-20261218    gcc-16.2.0
microblaze   randconfig-2001-20261218    gcc-16.2.0
microblaze   randconfig-2200-20261219    gcc-9.5.0  smatch
microblaze  randconfig-r2100-20261218    clang-17   cocci
microblaze  randconfig-r2303-20261218    gcc-10.5.0 sparse
microblaze  randconfig-r2309-20261218    clang-24   sparse
microblaze  randconfig-r2310-20261218    gcc-13.5.0 sparse
microblaze  randconfig-r2311-20261218    gcc-16.2.0 sparse
mips          cavium_octeon_defconfig    gcc-16.2.0
mips                  eyeq6_defconfig    clang-17
mips                   ip27_defconfig    gcc-16.2.0
mips                   ip32_defconfig    gcc-16.2.0
mips               lemote2f_defconfig    gcc-16.2.0
mips              loongson1_defconfig    clang-17
mips             loongson2k_defconfig    clang-17
mips              loongson3_defconfig    gcc-16.2.0
mips                  malta_defconfig    clang-17
mips              maltaaprp_defconfig    clang-24
mips                maltaup_defconfig    gcc-16.2.0
mips         randconfig-2000-20261218    clang-24
mips         randconfig-2001-20261218    clang-24
mips         randconfig-2002-20261218    clang-24
mips         randconfig-2200-20261218    clang-21   smatch
mips        randconfig-r2103-20261218    clang-17   cocci
nios2                 10m50_defconfig    gcc-16.2.0
nios2                     allnoconfig    clang-19
nios2                       defconfig    clang-22
nios2        randconfig-2000-20261218    gcc-12.5.0
nios2        randconfig-2000-20261219    gcc-15.3.0
nios2        randconfig-2001-20261218    gcc-12.5.0
nios2        randconfig-2001-20261219    gcc-15.3.0
nios2        randconfig-2002-20261218    clang-24
nios2        randconfig-2003-20261218    clang-24
nios2        randconfig-2200-20261218    gcc-8.5.0  smatch
nios2        randconfig-2200-20261219    gcc-8.5.0  smatch
nios2       randconfig-r2101-20261218    gcc-11.5.0 cocci
nios2       randconfig-r2102-20261218    gcc-13.5.0 cocci
nios2       randconfig-r2106-20261218    gcc-13     cocci
nios2       randconfig-r2110-20261218    gcc-11.5.0 cocci
nios2       randconfig-r2300-20261218    gcc-14     sparse
nios2       randconfig-r2302-20261218    gcc-13.5.0 sparse
nios2       randconfig-r2306-20261218    gcc-13.5.0 sparse
nios2       randconfig-r2307-20261218    gcc-13.5.0 sparse
nios2       randconfig-r2308-20261218    clang-24   sparse
openrisc                  allnoconfig    clang-19
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261218    clang-24
openrisc     randconfig-2001-20261218    clang-24
openrisc     randconfig-2002-20261218    clang-24
openrisc     randconfig-2200-20261218    gcc-12.5.0 smatch
openrisc     randconfig-2200-20261219    gcc-16.2.0 smatch
openrisc    randconfig-r2103-20261218    gcc-11.5.0 cocci
openrisc    randconfig-r2104-20261219    clang-24   cocci
openrisc    randconfig-r2105-20261218    clang-18   cocci
openrisc    randconfig-r2105-20261218    gcc-11.5.0 cocci
openrisc    randconfig-r2110-20261218    clang-24   cocci
openrisc    randconfig-r2301-20261218    gcc-14     sparse
openrisc    randconfig-r2302-20261218    gcc-10.5.0 sparse
openrisc    randconfig-r2303-20261218    gcc-14     sparse
openrisc         simple_smp_defconfig    gcc-16.2.0
parisc                    allnoconfig    clang-19
parisc                      defconfig    gcc-16.2.0
parisc        generic-64bit_defconfig    gcc-16.2.0
parisc       randconfig-2000-20261218    gcc-12.5.0
parisc       randconfig-2000-20261219    gcc-15.3.0
parisc       randconfig-2001-20261218    gcc-12.5.0
parisc       randconfig-2001-20261219    gcc-15.3.0
parisc       randconfig-2002-20261218    clang-18
parisc       randconfig-2003-20261218    clang-18
parisc       randconfig-2200-20261218    gcc-8.5.0  smatch
parisc64                    defconfig    clang-22
powerpc                   allnoconfig    clang-19
powerpc              bamboo_defconfig    gcc-16.2.0
powerpc              ep88xc_defconfig    gcc-16.2.0
powerpc                  g5_defconfig    gcc-16.2.0
powerpc             mpc512x_defconfig    clang-24
powerpc      randconfig-2000-20261218    gcc-8.5.0
powerpc      randconfig-2001-20261218    gcc-8.5.0
powerpc      randconfig-2002-20261218    gcc-8.5.0
powerpc      randconfig-2003-20261218    clang-18
powerpc      randconfig-2004-20261218    clang-18
powerpc      randconfig-2200-20261218    clang-24   smatch
powerpc      randconfig-2200-20261219    clang-23   smatch
powerpc     randconfig-r2102-20261218    gcc-11.5.0 cocci
powerpc     randconfig-r2300-20261218    gcc-10.5.0 sparse
powerpc     randconfig-r2300-20261218    gcc-14     sparse
powerpc     randconfig-r2308-20261218    gcc-16.2.0 sparse
powerpc     randconfig-r2310-20261218    clang-24   sparse
powerpc             sequoia_defconfig    gcc-16.2.0
powerpc             taishan_defconfig    gcc-16.2.0
powerpc                warp_defconfig    clang-17
powerpc                warp_defconfig    clang-24
powerpc                warp_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261218    gcc-8.5.0
powerpc64    randconfig-2001-20261218    gcc-8.5.0
powerpc64    randconfig-2002-20261218    gcc-8.5.0
powerpc64    randconfig-2003-20261218    clang-18
powerpc64    randconfig-2004-20261218    clang-18
powerpc64    randconfig-2200-20261218    gcc-8.5.0  smatch
powerpc64    randconfig-2200-20261219    clang-21   smatch
powerpc64   randconfig-r2100-20261218    clang-18   cocci
powerpc64   randconfig-r2102-20261218    clang-18   cocci
powerpc64   randconfig-r2106-20261218    gcc-8.5.0  cocci
powerpc64   randconfig-r2109-20261218    gcc-13     cocci
powerpc64   randconfig-r2111-20261218    clang-24   cocci
powerpc64   randconfig-r2304-20261218    gcc-14     sparse
powerpc64   randconfig-r2307-20261218    gcc-16.2.0 sparse
powerpc64   randconfig-r2310-20261218    clang-24   sparse
riscv                    alldefconfig    gcc-16.2.0
riscv                     allnoconfig    clang-19
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261218    clang-17
riscv        randconfig-2001-20261218    clang-17
riscv        randconfig-2002-20261218    clang-17
riscv        randconfig-2003-20261218    clang-17
riscv        randconfig-2004-20261218    clang-17
riscv        randconfig-2005-20261218    clang-17
riscv        randconfig-2006-20261218    gcc-9.5.0
riscv        randconfig-2006-20261219    gcc-16.2.0
riscv        randconfig-2007-20261218    gcc-9.5.0
riscv        randconfig-2007-20261219    gcc-16.2.0
riscv        randconfig-2200-20261218    clang-17   smatch
riscv        randconfig-2200-20261219    gcc-12.5.0 smatch
riscv       randconfig-r2107-20261218    gcc-8.5.0  cocci
riscv       randconfig-r2301-20261218    gcc-10.5.0 sparse
riscv       randconfig-r2310-20261218    gcc-13.5.0 sparse
s390                      allnoconfig    clang-19
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261218    clang-24
s390         randconfig-2000-20261219    gcc-12.5.0
s390         randconfig-2001-20261218    clang-24
s390         randconfig-2001-20261219    gcc-12.5.0
s390         randconfig-2002-20261218    clang-24
s390         randconfig-2002-20261219    gcc-12.5.0
s390         randconfig-2003-20261218    clang-24
s390         randconfig-2003-20261219    gcc-12.5.0
s390         randconfig-2004-20261218    clang-24
s390         randconfig-2004-20261219    gcc-12.5.0
s390         randconfig-2005-20261218    clang-24
s390         randconfig-2005-20261219    gcc-12.5.0
s390         randconfig-2006-20261218    gcc-9.5.0
s390         randconfig-2006-20261219    gcc-16.2.0
s390         randconfig-2007-20261218    gcc-9.5.0
s390         randconfig-2007-20261219    gcc-16.2.0
s390         randconfig-2200-20261218    clang-17   smatch
s390         randconfig-2200-20261219    clang-17   smatch
s390        randconfig-r2103-20261219    clang-24   cocci
s390        randconfig-r2104-20261218    gcc-13.5.0 cocci
s390        randconfig-r2105-20261218    gcc-13.5.0 cocci
s390        randconfig-r2302-20261218    gcc-14     sparse
s390        randconfig-r2305-20261218    gcc-10.5.0 sparse
s390        randconfig-r2305-20261218    gcc-14     sparse
s390        randconfig-r2309-20261218    clang-24   sparse
sh                        allnoconfig    clang-19
sh                          defconfig    gcc-14
sh                edosk7705_defconfig    gcc-16.2.0
sh                     espt_defconfig    gcc-16.2.0
sh                  kfr2r09_defconfig    gcc-16.2.0
sh                  landisk_defconfig    gcc-16.2.0
sh           randconfig-2000-20261218    gcc-10.5.0
sh           randconfig-2001-20261218    gcc-10.5.0
sh           randconfig-2002-20261218    gcc-10.5.0
sh           randconfig-2003-20261218    gcc-10.5.0
sh           randconfig-2004-20261218    gcc-10.5.0
sh           randconfig-2005-20261218    gcc-10.5.0
sh           randconfig-2006-20261218    gcc-9.5.0
sh           randconfig-2006-20261219    gcc-16.2.0
sh           randconfig-2007-20261218    gcc-9.5.0
sh           randconfig-2007-20261219    gcc-16.2.0
sh           randconfig-2200-20261218    gcc-16.2.0 smatch
sh           randconfig-2200-20261219    gcc-13.5.0 smatch
sh          randconfig-r2106-20261218    clang-24   cocci
sh          randconfig-r2110-20261218    gcc-8.5.0  cocci
sh          randconfig-r2111-20261218    gcc-13     cocci
sh          randconfig-r2311-20261218    gcc-13.5.0 sparse
sh                  rsk7201_defconfig    gcc-16.2.0
sh                   se7206_defconfig    gcc-16.2.0
sh           secureedge5410_defconfig    gcc-16.2.0
sh                sh7763rdp_defconfig    clang-24
sparc                     allnoconfig    clang-19
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261218    clang-22
sparc        randconfig-2000-20261219    gcc-14
sparc        randconfig-2001-20261218    clang-22
sparc        randconfig-2001-20261219    gcc-14
sparc        randconfig-2002-20261218    clang-17
sparc        randconfig-2002-20261219    gcc-15.3.0
sparc        randconfig-2003-20261218    clang-17
sparc        randconfig-2003-20261219    gcc-15.3.0
sparc        randconfig-2200-20261218    gcc-8.5.0  smatch
sparc       randconfig-r2100-20261218    gcc-13.5.0 cocci
sparc       randconfig-r2101-20261218    gcc-13.5.0 cocci
sparc       randconfig-r2108-20261218    gcc-8.5.0  cocci
sparc       randconfig-r2109-20261218    clang-24   cocci
sparc       randconfig-r2110-20261218    clang-24   cocci
sparc       randconfig-r2309-20261218    gcc-13.5.0 sparse
sparc               sparc64_defconfig    clang-24
sparc               sparc64_defconfig    gcc-16.2.0
sparc64                  alldefconfig    clang-24
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261218    clang-22
sparc64      randconfig-2000-20261219    gcc-14
sparc64      randconfig-2001-20261218    clang-22
sparc64      randconfig-2001-20261219    gcc-14
sparc64      randconfig-2002-20261218    clang-17
sparc64      randconfig-2002-20261219    gcc-15.3.0
sparc64      randconfig-2003-20261218    clang-17
sparc64      randconfig-2003-20261219    gcc-15.3.0
sparc64      randconfig-2200-20261218    gcc-8.5.0  smatch
sparc64      randconfig-2200-20261219    clang-24   smatch
sparc64     randconfig-r2101-20261219    clang-24   cocci
sparc64     randconfig-r2310-20261218    gcc-16.2.0 sparse
um                        allnoconfig    clang-19
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261218    clang-22
um           randconfig-2000-20261219    gcc-14
um           randconfig-2001-20261218    clang-22
um           randconfig-2001-20261219    gcc-14
um           randconfig-2002-20261218    clang-17
um           randconfig-2002-20261219    gcc-15.3.0
um           randconfig-2003-20261218    clang-17
um           randconfig-2003-20261219    gcc-15.3.0
um           randconfig-2200-20261218    clang-17   smatch
um           randconfig-2200-20261219    gcc-14     smatch
um          randconfig-r2100-20261218    gcc-14     cocci
um          randconfig-r2100-20261219    clang-24   cocci
um          randconfig-r2102-20261218    gcc-13.5.0 cocci
um          randconfig-r2107-20261218    clang-24   cocci
um          randconfig-r2110-20261218    gcc-13     cocci
um          randconfig-r2111-20261218    gcc-11.5.0 cocci
um          randconfig-r2301-20261218    gcc-14     sparse
um          randconfig-r2304-20261218    gcc-10.5.0 sparse
um                   x86_64_defconfig    gcc-14
x86_64                    allnoconfig    clang-19
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261218    clang-23
x86_64       randconfig-2001-20261218    clang-23
x86_64       randconfig-2002-20261218    clang-23
x86_64       randconfig-2003-20261218    clang-23
x86_64       randconfig-2004-20261218    clang-23
x86_64       randconfig-2005-20261218    clang-23
x86_64       randconfig-2006-20261218    gcc-14
x86_64       randconfig-2007-20261218    gcc-14
x86_64       randconfig-2008-20261218    gcc-14
x86_64       randconfig-2009-20261218    gcc-14
x86_64       randconfig-2010-20261218    gcc-14
x86_64       randconfig-2011-20261218    gcc-14
x86_64       randconfig-2100-20261218    clang-23   cocci
x86_64       randconfig-2101-20261218    clang-23   cocci
x86_64       randconfig-2102-20261218    clang-23   cocci
x86_64       randconfig-2103-20261218    clang-23   cocci
x86_64       randconfig-2104-20261218    clang-23   cocci
x86_64       randconfig-2105-20261218    clang-23   cocci
x86_64       randconfig-2200-20261218    clang-23   smatch
x86_64       randconfig-2200-20261219    clang-23   smatch
x86_64       randconfig-2300-20261218    clang-23   sparse
x86_64       randconfig-2301-20261218    clang-23   sparse
x86_64       randconfig-2302-20261218    clang-23   sparse
x86_64      randconfig-r2100-20261218    gcc-11.5.0 cocci
x86_64      randconfig-r2103-20261218    gcc-14     cocci
x86_64      randconfig-r2105-20261218    clang-17   cocci
x86_64      randconfig-r2105-20261218    gcc-14     cocci
x86_64      randconfig-r2107-20261218    clang-24   cocci
x86_64      randconfig-r2300-20261218    gcc-14     sparse
x86_64      randconfig-r2302-20261218    gcc-14     sparse
x86_64      randconfig-r2304-20261218    gcc-14     sparse
x86_64      randconfig-r2305-20261218    gcc-14     sparse
x86_64      randconfig-r2306-20261218    gcc-13.5.0 sparse
x86_64                       rhel-9.4    clang-23
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    clang-23
x86_64            rhel-9.4-kselftests    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa                    allnoconfig    clang-19
xtensa        generic_kc705_defconfig    gcc-16.2.0
xtensa                  iss_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261218    gcc-16.2.0
xtensa       randconfig-2000-20261219    gcc-15.3.0
xtensa       randconfig-2001-20261218    gcc-16.2.0
xtensa       randconfig-2001-20261219    gcc-15.3.0
xtensa       randconfig-2002-20261218    clang-17
xtensa       randconfig-2002-20261219    gcc-15.3.0
xtensa       randconfig-2003-20261218    clang-17
xtensa       randconfig-2003-20261219    gcc-15.3.0
xtensa       randconfig-2200-20261218    gcc-8.5.0  smatch
xtensa       randconfig-2200-20261219    gcc-8.5.0  smatch
xtensa      randconfig-r2103-20261218    gcc-13.5.0 cocci
xtensa      randconfig-r2104-20261218    gcc-11.5.0 cocci
xtensa      randconfig-r2104-20261218    gcc-13.5.0 cocci
xtensa      randconfig-r2111-20261218    gcc-8.5.0  cocci
xtensa            smp_lx200_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
