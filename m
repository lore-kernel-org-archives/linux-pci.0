Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790718;
	b=3JogjnnEx1PaTqFuzjmrzizJ50yHWd/z6qc9HXqMqLHtzSLpKdlsVALolwmvpy1RrKyd
	 Giwx8KHPK3myfjIrJe3OBh7JUvgR2s59xcFCliPAQrXaO2aqd9c1fX/SsEw6TyUOkmtS5
	 auXfw5yzQslCGI0Q2Inc/+cOH9PHsrnn6xIxrthuOz1TbJAam7lErLvcKWUY2dMOxbrMV
	 JAhwhSrsIXPa6obzky9y3FufmBKHOXpTMK2BNEku1p8pnQujo1YdA6hV0/SxfT1ZGAIs0
	 7bPyaKSfPwYxHDs2PUzEXYel1onFl2tXK5BJtrKD5hPIRh3Gwo3zsFfQWDL/05O6jLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790718;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=1gVNAYLi5sV5P13S4hFA+XahvkGwXqqm3w3uUHPIvBw=;
	b=d+mg5RIoWDGGzVPeyuyr4c5s4CJCOX51BZ9L1N45Ki/kNyKdeNZhjcdnepQmqjs3C5la
	 vxzU9C0qygrnole+B8mpuc+tKVuNRzakcD+H/25yVQRYoWcFJHIJzxoXhVZwloiiFIuXL
	 EOVYEGDaobQUXWqrhdzLy7EtmmDx3iC3ia/HX9L9RByxyG1PM1peZ9t3d0l3SaReeoBb2
	 wlM8ZDvcaN3+aPYcO89gZGGr3thLRbi4TAg1aItCGBzt8BjSdwr2OrBxtK7rN/8mHTUOI
	 KxhXR+t1uTMac+3qMFKaW2d4mhA/C/64nrm6zEOOAszaMMd2AJZZQHW1PXchJbFTRiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EWvxgMit;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0594B606A31D
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 04:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0594B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EWvxgMit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796790718; x=1828326718;
  h=date:from:to:cc:subject:message-id;
  bh=1gVNAYLi5sV5P13S4hFA+XahvkGwXqqm3w3uUHPIvBw=;
  b=EWvxgMit5sJtA/EgU0Hb55Zf4/vMkZBfn8u0Dh3EM5tmjh8I6KpgGsCS
   RV2BQ8eNZYZZ7cead0Yu/E4UeZWWssFVbULncUk+fKIe/U8rXIAkX7KZo
   J1B8+j+imooedDVzUojfxKstNoQQ07qWW79aqdgfrX4CdSn/Xrnz6pBt6
   gWPFFZhJ714EJjeJFJM3PNxgthPEyanhxRC1K8S84/ogXy9XIWWYXol6c
   gC2u2gdISSzv1eH/Aqb/n7J0KB2PMiZZGsUs31G8gorCLik1gqkePOiOH
   DW2IMZwguWhFP0/H/pe0w4Ydn9n6KEzHsXoKDqUtSzA1Z9ZmOvi4a7OOD
   w==;
X-CSE-ConnectionGUID: 215ABb/jQM+0voaH0Fjr/w==
X-CSE-MsgGUID: w8wADzxBTy+sq0NAvUX3qQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5733106"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5733106"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 20:31:57 -0800
X-CSE-ConnectionGUID: of0HinR/R/61w/9AE6CVRg==
X-CSE-MsgGUID: KMV3Cpa4QROYWuFk3umx2w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15309616"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa009.fm.intel.com with ESMTP; 08 Dec 2026 20:31:56 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb9LN-000000001kr-2nFP;
	Wed, 09 Dec 2026 04:31:53 +0000
Date: Wed, 09 Dec 2026 12:31:41 +0800
From: kernel test robot <lkp@intel.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org
Subject: [pci:pm] BUILD SUCCESS
 85658db5ce934b11de19ad24cc5e04fdc690e141
Message-ID: <20261209123141.j5oSREGw-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git pm
branch HEAD: 85658db5ce934b11de19ad24cc5e04fdc690e141  PCI/PME: Reject invalid PMCSR when checking PME status

elapsed time: 769m

configs tested: 564
configs skipped: 16

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261208    gcc-8.5.0
alpha                 randconfig-2001-20261208    gcc-8.5.0
alpha                 randconfig-2200-20261208    gcc-9.5.0  smatch
alpha                randconfig-r2100-20261208    gcc-12.5.0 cocci
alpha                randconfig-r2102-20261208    clang-24   cocci
alpha                randconfig-r2103-20261208    gcc-12.5.0 cocci
alpha                randconfig-r2107-20261208    gcc-8.5.0  cocci
alpha                randconfig-r2108-20261208    gcc-16.2.0 cocci
alpha                randconfig-r2109-20261208    clang-22   cocci
alpha                randconfig-r2110-20261208    gcc-16.2.0 cocci
alpha                randconfig-r2306-20261208    gcc-14.4.0 sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                      haps_hs_smp_defconfig    gcc-16.2.0
arc                         nsim_700_defconfig    clang-24
arc                   randconfig-2000-20261208    gcc-8.5.0
arc                   randconfig-2001-20261208    gcc-8.5.0
arc                   randconfig-2002-20261208    gcc-8.5.0
arc                   randconfig-2003-20261208    gcc-8.5.0
arc                   randconfig-2004-20261208    gcc-8.5.0
arc                   randconfig-2005-20261208    gcc-8.5.0
arc                   randconfig-2006-20261208    gcc-15.3.0
arc                   randconfig-2007-20261208    gcc-15.3.0
arc                   randconfig-2200-20261208    gcc-9.5.0  smatch
arc                  randconfig-r2101-20261208    gcc-16.2.0 cocci
arc                  randconfig-r2109-20261208    gcc-12.5.0 cocci
arc                  randconfig-r2110-20261208    gcc-16.2.0 cocci
arc                  randconfig-r2111-20261208    gcc-8.5.0  cocci
arc                  randconfig-r2302-20261208    gcc-8.5.0  sparse
arc                  randconfig-r2303-20261208    gcc-12.5.0 sparse
arc                  randconfig-r2305-20261208    gcc-8.5.0  sparse
arc                            tb10x_defconfig    clang-19
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                             mmp2_defconfig    clang-19
arm                           moxart_defconfig    clang-19
arm                           moxart_defconfig    clang-24
arm                        multi_v4t_defconfig    clang-19
arm                         multi_v7_defconfig    clang-17
arm                          mv78xx0_defconfig    gcc-16.2.0
arm                         mvebu_v7_defconfig    gcc-16.2.0
arm                          orion5x_defconfig    clang-21
arm                           pxa3xx_defconfig    clang-24
arm                           pxa910_defconfig    clang-24
arm                              pxa_defconfig    clang-17
arm                              pxa_defconfig    clang-24
arm                   randconfig-2000-20261208    gcc-15.3.0
arm                   randconfig-2001-20261208    gcc-15.3.0
arm                   randconfig-2002-20261208    gcc-15.3.0
arm                   randconfig-2003-20261208    gcc-15.3.0
arm                   randconfig-2004-20261208    gcc-15.3.0
arm                   randconfig-2005-20261208    gcc-15.3.0
arm                   randconfig-2006-20261208    gcc-15.3.0
arm                   randconfig-2200-20261208    gcc-8.5.0  smatch
arm                  randconfig-r2102-20261208    gcc-12.5.0 cocci
arm                  randconfig-r2104-20261208    gcc-16.2.0 cocci
arm                  randconfig-r2105-20261208    clang-17   cocci
arm                  randconfig-r2105-20261208    gcc-16.2.0 cocci
arm                  randconfig-r2107-20261208    clang-18   cocci
arm                  randconfig-r2107-20261208    clang-21   cocci
arm                  randconfig-r2110-20261208    clang-22   cocci
arm                  randconfig-r2111-20261208    gcc-11.5.0 cocci
arm                  randconfig-r2111-20261208    gcc-12.5.0 cocci
arm                  randconfig-r2111-20261208    gcc-8.5.0  cocci
arm                  randconfig-r2300-20261208    clang-24   sparse
arm                  randconfig-r2303-20261208    gcc-8.5.0  sparse
arm                  randconfig-r2307-20261208    clang-24   sparse
arm                  randconfig-r2308-20261208    clang-24   sparse
arm                          s5pv210_defconfig    clang-17
arm                        spear13xx_defconfig    clang-17
arm                         spear3xx_defconfig    gcc-16.2.0
arm                         vexpress_defconfig    clang-24
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261208    gcc-15.3.0
arm64                 randconfig-2001-20261208    gcc-15.3.0
arm64                 randconfig-2002-20261208    gcc-15.3.0
arm64                 randconfig-2003-20261208    gcc-10.5.0
arm64                 randconfig-2004-20261208    gcc-10.5.0
arm64                 randconfig-2005-20261208    gcc-10.5.0
arm64                 randconfig-2006-20261208    gcc-10.5.0
arm64                 randconfig-2200-20261208    gcc-10.5.0 smatch
arm64                randconfig-r2103-20261208    clang-17   cocci
arm64                randconfig-r2106-20261208    clang-22   cocci
arm64                randconfig-r2108-20261208    gcc-8.5.0  cocci
arm64                randconfig-r2109-20261208    gcc-8.5.0  cocci
arm64                randconfig-r2300-20261208    gcc-8.5.0  sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261208    clang-19
csky                  randconfig-2000-20261208    clang-24
csky                  randconfig-2001-20261208    clang-19
csky                  randconfig-2001-20261208    clang-24
csky                  randconfig-2002-20261208    gcc-10.5.0
csky                  randconfig-2003-20261208    gcc-10.5.0
csky                  randconfig-2200-20261208    gcc-13.5.0 smatch
csky                 randconfig-r2100-20261208    gcc-16.2.0 cocci
csky                 randconfig-r2102-20261208    clang-17   cocci
csky                 randconfig-r2102-20261208    gcc-12.5.0 cocci
csky                 randconfig-r2103-20261208    gcc-14     cocci
csky                 randconfig-r2105-20261208    gcc-12.5.0 cocci
csky                 randconfig-r2106-20261208    gcc-10.5.0 cocci
csky                 randconfig-r2107-20261208    gcc-8.5.0  cocci
csky                 randconfig-r2108-20261208    clang-22   cocci
csky                 randconfig-r2108-20261208    gcc-12.5.0 cocci
csky                 randconfig-r2109-20261208    gcc-16.2.0 cocci
csky                 randconfig-r2302-20261208    gcc-8.5.0  sparse
csky                 randconfig-r2303-20261208    gcc-8.5.0  sparse
csky                 randconfig-r2308-20261208    gcc-16.2.0 sparse
csky                 randconfig-r2311-20261208    gcc-13.5.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261208    clang-19
hexagon               randconfig-2000-20261208    clang-24
hexagon               randconfig-2001-20261208    clang-19
hexagon               randconfig-2001-20261208    clang-24
hexagon               randconfig-2002-20261208    gcc-9.5.0
hexagon               randconfig-2003-20261208    gcc-9.5.0
hexagon               randconfig-2200-20261208    clang-24   smatch
hexagon              randconfig-r2101-20261208    clang-24   cocci
hexagon              randconfig-r2103-20261208    clang-24   cocci
hexagon              randconfig-r2103-20261208    gcc-12.5.0 cocci
hexagon              randconfig-r2106-20261208    gcc-11.5.0 cocci
hexagon              randconfig-r2111-20261208    clang-22   cocci
hexagon              randconfig-r2300-20261208    gcc-8.5.0  sparse
hexagon              randconfig-r2301-20261208    gcc-11.5.0 sparse
hexagon              randconfig-r2301-20261208    gcc-8.5.0  sparse
hexagon              randconfig-r2306-20261208    clang-24   sparse
hexagon              randconfig-r2307-20261208    gcc-14.4.0 sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261209    clang-22
i386        buildonly-randconfig-1001-20261209    clang-22
i386        buildonly-randconfig-1002-20261209    clang-22
i386        buildonly-randconfig-1003-20261209    clang-22
i386        buildonly-randconfig-1004-20261209    clang-22
i386        buildonly-randconfig-1005-20261209    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261208    gcc-14
i386                  randconfig-2001-20261208    gcc-14
i386                  randconfig-2002-20261208    gcc-14
i386                  randconfig-2003-20261208    gcc-14
i386                  randconfig-2004-20261208    gcc-14
i386                  randconfig-2005-20261208    gcc-14
i386                  randconfig-2006-20261208    gcc-14
i386                  randconfig-2007-20261208    gcc-14
i386                  randconfig-2008-20261208    gcc-14
i386                  randconfig-2009-20261208    gcc-14
i386                  randconfig-2010-20261208    gcc-14
i386                  randconfig-2011-20261208    gcc-14
i386                  randconfig-2012-20261208    gcc-14
i386                  randconfig-2100-20261208    clang-22   cocci
i386                  randconfig-2101-20261208    clang-22   cocci
i386                  randconfig-2102-20261208    clang-22   cocci
i386                  randconfig-2103-20261208    clang-22   cocci
i386                  randconfig-2104-20261208    clang-22   cocci
i386                  randconfig-2105-20261208    clang-22   cocci
i386                  randconfig-2200-20261208    clang-22   smatch
i386                  randconfig-2300-20261208    clang-22   sparse
i386                  randconfig-2301-20261208    clang-22   sparse
i386                  randconfig-2302-20261208    clang-22   sparse
i386                 randconfig-r2101-20261208    gcc-12.5.0 cocci
i386                 randconfig-r2104-20261208    clang-17   cocci
i386                 randconfig-r2301-20261208    clang-24   sparse
i386                 randconfig-r2303-20261208    gcc-11.5.0 sparse
i386                 randconfig-r2305-20261208    gcc-8.5.0  sparse
i386                 randconfig-r2309-20261208    gcc-13.5.0 sparse
i386                 randconfig-r2311-20261208    clang-24   sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-22
loongarch                            defconfig    clang-24
loongarch             randconfig-2000-20261208    gcc-16.2.0
loongarch             randconfig-2001-20261208    gcc-16.2.0
loongarch             randconfig-2002-20261208    gcc-9.5.0
loongarch             randconfig-2003-20261208    gcc-9.5.0
loongarch             randconfig-2200-20261208    clang-18   smatch
loongarch             randconfig-2200-20261208    clang-21   smatch
loongarch            randconfig-r2104-20261208    gcc-12.5.0 cocci
loongarch            randconfig-r2107-20261208    gcc-16.2.0 cocci
loongarch            randconfig-r2108-20261208    gcc-11.5.0 cocci
loongarch            randconfig-r2109-20261208    clang-18   cocci
loongarch            randconfig-r2110-20261208    clang-21   cocci
loongarch            randconfig-r2110-20261208    gcc-8.5.0  cocci
loongarch            randconfig-r2302-20261208    gcc-11.5.0 sparse
loongarch            randconfig-r2305-20261208    gcc-11.5.0 sparse
loongarch            randconfig-r2307-20261208    clang-24   sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                           amiga_defconfig    gcc-16.2.0
m68k                          apollo_defconfig    clang-19
m68k                          apollo_defconfig    clang-24
m68k                                 defconfig    clang-22
m68k                                 defconfig    clang-24
m68k                         m5272c3_defconfig    clang-19
m68k                         m5272c3_defconfig    gcc-16.2.0
m68k                       m54418evb_defconfig    clang-17
m68k                         mvme147_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261208    gcc-8.5.0
m68k                  randconfig-2001-20261208    gcc-8.5.0
m68k                  randconfig-2200-20261208    gcc-8.5.0  smatch
m68k                 randconfig-r2100-20261208    clang-24   cocci
m68k                 randconfig-r2100-20261208    gcc-12.5.0 cocci
m68k                 randconfig-r2101-20261208    gcc-13.5.0 cocci
m68k                 randconfig-r2105-20261208    clang-24   cocci
m68k                 randconfig-r2106-20261208    gcc-8.5.0  cocci
m68k                 randconfig-r2107-20261208    gcc-8.5.0  cocci
m68k                 randconfig-r2108-20261208    clang-18   cocci
m68k                 randconfig-r2108-20261208    clang-21   cocci
m68k                 randconfig-r2301-20261208    gcc-8.5.0  sparse
m68k                 randconfig-r2303-20261208    gcc-8.5.0  sparse
m68k                 randconfig-r2304-20261208    gcc-12.5.0 sparse
m68k                 randconfig-r2308-20261208    gcc-13.5.0 sparse
m68k                 randconfig-r2308-20261208    gcc-9.5.0  sparse
m68k                           sun3x_defconfig    gcc-16.2.0
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-22
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261208    gcc-8.5.0
microblaze            randconfig-2001-20261208    gcc-8.5.0
microblaze            randconfig-2200-20261208    gcc-9.5.0  smatch
microblaze           randconfig-r2108-20261208    gcc-10.5.0 cocci
microblaze           randconfig-r2109-20261208    gcc-10.5.0 cocci
microblaze           randconfig-r2300-20261208    gcc-8.5.0  sparse
microblaze           randconfig-r2305-20261208    gcc-14     sparse
microblaze           randconfig-r2306-20261208    gcc-9.5.0  sparse
microblaze           randconfig-r2307-20261208    clang-24   sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                      decstation_defconfig    gcc-16.2.0
mips                           eyeq6_defconfig    clang-21
mips                      loongson2k_defconfig    clang-19
mips                       maltaaprp_defconfig    clang-17
mips                         maltaup_defconfig    clang-21
mips                  randconfig-2000-20261208    gcc-15.3.0
mips                  randconfig-2001-20261208    gcc-15.3.0
mips                  randconfig-2002-20261208    gcc-15.3.0
mips                  randconfig-2200-20261208    clang-17   smatch
mips                 randconfig-r2101-20261208    gcc-12.5.0 cocci
mips                 randconfig-r2102-20261208    gcc-16.2.0 cocci
mips                 randconfig-r2300-20261208    gcc-12.5.0 sparse
mips                 randconfig-r2302-20261208    gcc-8.5.0  sparse
mips                 randconfig-r2308-20261208    gcc-13.5.0 sparse
mips                 randconfig-r2311-20261208    gcc-13.5.0 sparse
mips                           rm200_defconfig    clang-24
mips                           rm200_defconfig    gcc-16.2.0
mips                    sb1250_swarm_defconfig    gcc-16.2.0
nios2                             alldefconfig    gcc-16.2.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-22
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261208    gcc-16.2.0
nios2                 randconfig-2001-20261208    gcc-16.2.0
nios2                 randconfig-2002-20261208    gcc-9.5.0
nios2                 randconfig-2003-20261208    gcc-9.5.0
nios2                 randconfig-2200-20261208    gcc-11.5.0 smatch
nios2                randconfig-r2101-20261208    clang-17   cocci
nios2                randconfig-r2101-20261208    gcc-12.5.0 cocci
nios2                randconfig-r2104-20261208    gcc-12.5.0 cocci
nios2                randconfig-r2107-20261208    gcc-10.5.0 cocci
nios2                randconfig-r2108-20261208    gcc-16.2.0 cocci
nios2                randconfig-r2110-20261208    gcc-11.5.0 cocci
nios2                randconfig-r2302-20261208    gcc-11.5.0 sparse
nios2                randconfig-r2304-20261208    gcc-11.5.0 sparse
nios2                randconfig-r2305-20261208    clang-24   sparse
nios2                randconfig-r2306-20261208    clang-24   sparse
nios2                randconfig-r2309-20261208    clang-24   sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261208    gcc-15.3.0
openrisc              randconfig-2001-20261208    gcc-15.3.0
openrisc              randconfig-2002-20261208    gcc-15.3.0
openrisc              randconfig-2200-20261208    gcc-13.5.0 smatch
openrisc             randconfig-r2103-20261208    gcc-12.5.0 cocci
openrisc             randconfig-r2106-20261208    gcc-12.5.0 cocci
openrisc             randconfig-r2301-20261208    gcc-12.5.0 sparse
openrisc             randconfig-r2310-20261208    gcc-9.5.0  sparse
openrisc                  simple_smp_defconfig    clang-17
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-2000-20261208    gcc-16.2.0
parisc                randconfig-2001-20261208    gcc-16.2.0
parisc                randconfig-2002-20261208    gcc-13.5.0
parisc                randconfig-2003-20261208    gcc-13.5.0
parisc                randconfig-2200-20261208    gcc-8.5.0  smatch
parisc               randconfig-r2101-20261208    gcc-12.5.0 cocci
parisc               randconfig-r2102-20261208    gcc-13.5.0 cocci
parisc               randconfig-r2105-20261208    gcc-12.5.0 cocci
parisc               randconfig-r2106-20261208    clang-21   cocci
parisc               randconfig-r2106-20261208    gcc-16.2.0 cocci
parisc               randconfig-r2106-20261208    gcc-8.5.0  cocci
parisc               randconfig-r2108-20261208    gcc-8.5.0  cocci
parisc               randconfig-r2109-20261208    gcc-8.5.0  cocci
parisc               randconfig-r2302-20261208    gcc-12.5.0 sparse
parisc               randconfig-r2304-20261208    gcc-11.5.0 sparse
parisc               randconfig-r2306-20261208    clang-24   sparse
parisc               randconfig-r2306-20261208    gcc-16.2.0 sparse
parisc               randconfig-r2310-20261208    clang-24   sparse
parisc64                             defconfig    clang-22
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                     amigaone_defconfig    clang-24
powerpc                      mpc5200_defconfig    clang-24
powerpc                  mpc8313_rdb_defconfig    clang-17
powerpc                  mpc832x_rdb_defconfig    gcc-16.2.0
powerpc                  mpc834x_itx_defconfig    gcc-16.2.0
powerpc                   mpc885_ads_defconfig    gcc-16.2.0
powerpc                       pcm030_defconfig    clang-21
powerpc                       pcm030_defconfig    gcc-16.2.0
powerpc                      ppa8548_defconfig    gcc-16.2.0
powerpc                        ppc64_defconfig    gcc-16.2.0
powerpc               randconfig-2000-20261208    clang-24
powerpc               randconfig-2001-20261208    clang-24
powerpc               randconfig-2002-20261208    clang-24
powerpc               randconfig-2003-20261208    gcc-13.5.0
powerpc               randconfig-2004-20261208    gcc-13.5.0
powerpc               randconfig-2200-20261208    gcc-12.5.0 smatch
powerpc              randconfig-r2100-20261208    gcc-12.5.0 cocci
powerpc              randconfig-r2104-20261208    clang-24   cocci
powerpc              randconfig-r2109-20261208    gcc-8.5.0  cocci
powerpc              randconfig-r2110-20261208    gcc-8.5.0  cocci
powerpc              randconfig-r2111-20261208    clang-21   cocci
powerpc              randconfig-r2304-20261208    clang-24   sparse
powerpc              randconfig-r2304-20261208    gcc-8.5.0  sparse
powerpc              randconfig-r2311-20261208    gcc-9.5.0  sparse
powerpc                      taishan_defconfig    clang-19
powerpc                      tqm8541_defconfig    gcc-16.2.0
powerpc                      tqm8555_defconfig    gcc-16.2.0
powerpc64             randconfig-2000-20261208    clang-24
powerpc64             randconfig-2001-20261208    clang-24
powerpc64             randconfig-2002-20261208    clang-24
powerpc64             randconfig-2003-20261208    gcc-13.5.0
powerpc64             randconfig-2004-20261208    gcc-13.5.0
powerpc64             randconfig-2200-20261208    gcc-10.5.0 smatch
powerpc64            randconfig-r2101-20261208    gcc-14     cocci
powerpc64            randconfig-r2103-20261208    gcc-13.5.0 cocci
powerpc64            randconfig-r2110-20261208    gcc-8.5.0  cocci
powerpc64            randconfig-r2301-20261208    gcc-11.5.0 sparse
powerpc64            randconfig-r2301-20261208    gcc-14     sparse
powerpc64            randconfig-r2301-20261208    gcc-8.5.0  sparse
powerpc64            randconfig-r2304-20261208    gcc-14     sparse
powerpc64            randconfig-r2309-20261208    clang-24   sparse
powerpc64            randconfig-r2309-20261208    gcc-13.5.0 sparse
powerpc64            randconfig-r2309-20261208    gcc-9.5.0  sparse
powerpc64            randconfig-r2310-20261208    clang-24   sparse
powerpc64            randconfig-r2310-20261208    gcc-14.4.0 sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261208    clang-17
riscv                 randconfig-2000-20261208    clang-24
riscv                 randconfig-2001-20261208    clang-17
riscv                 randconfig-2001-20261208    clang-24
riscv                 randconfig-2002-20261208    clang-17
riscv                 randconfig-2002-20261208    clang-24
riscv                 randconfig-2003-20261208    clang-17
riscv                 randconfig-2003-20261208    clang-24
riscv                 randconfig-2004-20261208    clang-17
riscv                 randconfig-2004-20261208    clang-24
riscv                 randconfig-2005-20261208    clang-17
riscv                 randconfig-2005-20261208    clang-24
riscv                 randconfig-2006-20261208    gcc-11.5.0
riscv                 randconfig-2007-20261208    gcc-11.5.0
riscv                 randconfig-2200-20261208    gcc-12.5.0 smatch
riscv                randconfig-r2109-20261208    gcc-11.5.0 cocci
riscv                randconfig-r2110-20261208    gcc-12.5.0 cocci
riscv                randconfig-r2302-20261208    clang-24   sparse
riscv                randconfig-r2306-20261208    gcc-13.5.0 sparse
riscv                randconfig-r2308-20261208    gcc-14.4.0 sparse
riscv                randconfig-r2310-20261208    gcc-13.5.0 sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    clang-21
s390                                 defconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261208    clang-17
s390                  randconfig-2001-20261208    clang-17
s390                  randconfig-2002-20261208    clang-17
s390                  randconfig-2003-20261208    clang-17
s390                  randconfig-2004-20261208    clang-17
s390                  randconfig-2005-20261208    clang-17
s390                  randconfig-2006-20261208    gcc-11.5.0
s390                  randconfig-2007-20261208    gcc-11.5.0
s390                  randconfig-2200-20261208    clang-24   smatch
s390                 randconfig-r2100-20261208    clang-17   cocci
s390                 randconfig-r2105-20261208    gcc-12.5.0 cocci
s390                 randconfig-r2107-20261208    gcc-11.5.0 cocci
s390                 randconfig-r2109-20261208    gcc-16.2.0 cocci
s390                 randconfig-r2303-20261208    gcc-11.5.0 sparse
s390                 randconfig-r2308-20261208    clang-24   sparse
s390                 randconfig-r2309-20261208    clang-24   sparse
s390                 randconfig-r2309-20261208    gcc-14.4.0 sparse
sh                                alldefconfig    gcc-16.2.0
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                          ecovec24_defconfig    gcc-16.2.0
sh                           lboxre2_defconfig    gcc-16.2.0
sh                      magicpanelr2_defconfig    gcc-16.2.0
sh                           r7785rp_defconfig    gcc-16.2.0
sh                    randconfig-2000-20261208    gcc-11.5.0
sh                    randconfig-2001-20261208    gcc-11.5.0
sh                    randconfig-2002-20261208    gcc-11.5.0
sh                    randconfig-2003-20261208    gcc-11.5.0
sh                    randconfig-2004-20261208    gcc-11.5.0
sh                    randconfig-2005-20261208    gcc-11.5.0
sh                    randconfig-2006-20261208    gcc-11.5.0
sh                    randconfig-2007-20261208    gcc-11.5.0
sh                    randconfig-2200-20261208    gcc-13.5.0 smatch
sh                   randconfig-r2102-20261208    gcc-14     cocci
sh                   randconfig-r2104-20261208    gcc-13.5.0 cocci
sh                   randconfig-r2105-20261208    gcc-13.5.0 cocci
sh                   randconfig-r2106-20261208    clang-18   cocci
sh                   randconfig-r2107-20261208    gcc-12.5.0 cocci
sh                   randconfig-r2109-20261208    clang-21   cocci
sh                   randconfig-r2111-20261208    gcc-16.2.0 cocci
sh                   randconfig-r2302-20261208    gcc-14     sparse
sh                   randconfig-r2305-20261208    gcc-12.5.0 sparse
sh                   randconfig-r2306-20261208    gcc-13.5.0 sparse
sh                           rsk7201_defconfig    gcc-16.2.0
sh                           rsk7203_defconfig    clang-21
sh                    rts7751r2dplus_defconfig    gcc-16.2.0
sh                            se7206_defconfig    gcc-16.2.0
sh                            se7724_defconfig    gcc-16.2.0
sh                            se7780_defconfig    clang-21
sh                    secureedge5410_defconfig    clang-24
sh                   sh7785lcr_32bit_defconfig    clang-21
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261208    clang-20
sparc                 randconfig-2001-20261208    clang-20
sparc                 randconfig-2002-20261208    gcc-11.5.0
sparc                 randconfig-2003-20261208    gcc-11.5.0
sparc                 randconfig-2200-20261208    gcc-16.2.0 smatch
sparc                randconfig-r2100-20261208    gcc-13.5.0 cocci
sparc                randconfig-r2103-20261208    gcc-16.2.0 cocci
sparc                randconfig-r2104-20261208    gcc-14     cocci
sparc                randconfig-r2105-20261208    gcc-12.5.0 cocci
sparc                randconfig-r2110-20261208    clang-18   cocci
sparc                randconfig-r2303-20261208    clang-24   sparse
sparc                randconfig-r2309-20261208    gcc-16.2.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261208    clang-20
sparc64               randconfig-2001-20261208    clang-20
sparc64               randconfig-2002-20261208    gcc-11.5.0
sparc64               randconfig-2003-20261208    gcc-11.5.0
sparc64               randconfig-2200-20261208    clang-24   smatch
sparc64              randconfig-r2103-20261208    gcc-12.5.0 cocci
sparc64              randconfig-r2104-20261208    gcc-12.5.0 cocci
sparc64              randconfig-r2111-20261208    gcc-10.5.0 cocci
sparc64              randconfig-r2111-20261208    gcc-16.2.0 cocci
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261208    clang-20
um                    randconfig-2001-20261208    clang-20
um                    randconfig-2002-20261208    gcc-11.5.0
um                    randconfig-2003-20261208    gcc-11.5.0
um                    randconfig-2200-20261208    gcc-14     smatch
um                   randconfig-r2100-20261208    gcc-12.5.0 cocci
um                   randconfig-r2100-20261208    gcc-14     cocci
um                   randconfig-r2104-20261208    gcc-12.5.0 cocci
um                   randconfig-r2106-20261208    gcc-8.5.0  cocci
um                   randconfig-r2107-20261208    gcc-16.2.0 cocci
um                   randconfig-r2300-20261208    gcc-14     sparse
um                   randconfig-r2305-20261208    gcc-11.5.0 sparse
um                   randconfig-r2310-20261208    clang-24   sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261209    clang-22
x86_64      buildonly-randconfig-1001-20261209    clang-22
x86_64      buildonly-randconfig-1002-20261209    clang-22
x86_64      buildonly-randconfig-1003-20261209    clang-22
x86_64      buildonly-randconfig-1004-20261209    clang-22
x86_64      buildonly-randconfig-1005-20261209    clang-22
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-2000-20261208    clang-22
x86_64                randconfig-2000-20261208    clang-23
x86_64                randconfig-2001-20261208    clang-22
x86_64                randconfig-2001-20261208    clang-23
x86_64                randconfig-2002-20261208    clang-22
x86_64                randconfig-2002-20261208    clang-23
x86_64                randconfig-2003-20261208    clang-22
x86_64                randconfig-2003-20261208    clang-23
x86_64                randconfig-2004-20261208    clang-22
x86_64                randconfig-2004-20261208    clang-23
x86_64                randconfig-2005-20261208    clang-22
x86_64                randconfig-2005-20261208    clang-23
x86_64                randconfig-2006-20261208    clang-22
x86_64                randconfig-2007-20261208    clang-22
x86_64                randconfig-2008-20261208    clang-22
x86_64                randconfig-2009-20261208    clang-22
x86_64                randconfig-2010-20261208    clang-22
x86_64                randconfig-2011-20261208    clang-22
x86_64                randconfig-2100-20261208    gcc-14     cocci
x86_64                randconfig-2101-20261208    gcc-14     cocci
x86_64                randconfig-2102-20261208    gcc-14     cocci
x86_64                randconfig-2103-20261208    gcc-14     cocci
x86_64                randconfig-2104-20261208    gcc-14     cocci
x86_64                randconfig-2105-20261208    gcc-14     cocci
x86_64                randconfig-2200-20261208    gcc-14     smatch
x86_64                randconfig-2300-20261208    clang-22   sparse
x86_64                randconfig-2301-20261208    clang-22   sparse
x86_64                randconfig-2302-20261208    clang-22   sparse
x86_64               randconfig-r2105-20261208    gcc-14     cocci
x86_64               randconfig-r2106-20261208    gcc-16.2.0 cocci
x86_64               randconfig-r2107-20261208    clang-22   cocci
x86_64               randconfig-r2111-20261208    clang-18   cocci
x86_64               randconfig-r2300-20261208    gcc-11.5.0 sparse
x86_64               randconfig-r2311-20261208    gcc-14.4.0 sparse
x86_64               randconfig-r2311-20261208    gcc-16.2.0 sparse
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-2000-20261208    clang-19
xtensa                randconfig-2000-20261208    clang-24
xtensa                randconfig-2001-20261208    clang-19
xtensa                randconfig-2001-20261208    clang-24
xtensa                randconfig-2002-20261208    gcc-11.5.0
xtensa                randconfig-2003-20261208    gcc-11.5.0
xtensa                randconfig-2200-20261208    gcc-11.5.0 smatch
xtensa               randconfig-r2102-20261208    gcc-12.5.0 cocci
xtensa               randconfig-r2108-20261208    gcc-8.5.0  cocci
xtensa               randconfig-r2110-20261208    gcc-10.5.0 cocci
xtensa               randconfig-r2111-20261208    gcc-8.5.0  cocci
xtensa               randconfig-r2304-20261208    gcc-8.5.0  sparse
xtensa               randconfig-r2307-20261208    gcc-13.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
