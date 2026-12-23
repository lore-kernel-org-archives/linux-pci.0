Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057520;
	b=IvnLaEP0zIBEhILCZfglbaxoKDMcLPMqOjZK9ZGX8p2yoA6AE5U+s49g5Trg6BnjTvnh
	 opwAyVO2MxQKcFiyjM9fqtIjFjISEcJg0OxaC2Xp31tcckDjKmKw8QBhs0CF7imqodsMA
	 lH1EOydYr7+co9lPcjQ3CVyUDFJBMFO20EbJ/M1gGRZowPaL+V3mnj4RlvvtLDtP4H+Dq
	 Y1iTkFbCABabkvX9sQMOeXnsRtX6ndcPheZdtRBwBO6z+rN8r7hxWHtMPxCM1a0Rd4ZqE
	 L+vCp3r9o8VjEk5NKBkKXjbpoiqBu6E8lnAnYo6gh2CHDv1eKTzVLNQpgWC5KqdhVbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057520;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=NGtNgcIy1aCdj1VwShCIot/u2yLE+ydbhqMryhtBE+Q=;
	b=RXW5ERwelQzfVT9wmcJRFgTNroBoV3SojGNbaKi2nrCVlJzI3Q2WjJkEGiKFg35slniP
	 BFsaCFXhVyL8hSYRdoc/RixWfySiV7UOcSD2SRngRJqT8+iRHpBURffNQtRAe8JNy4xsb
	 lB7TkEgh4jh0VoRhzmtVZoq+KocwsgLMQOKlM8+1frPzvtMmPEnvUqiK20yullflB9UB8
	 a361uevYeLmi2HJURbZMHOEMTyKdx5PzUBb3DlIEfc/5dpd9jbPBI/UlPhHuXj5JvJoyl
	 L+KVaA9CxNHijxEBHMqr3LNFEyzD1+nFQIyexbUnd3K7sFR/bYJbWQazH0+lsDO1XJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I34FbTQH;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C16606A695
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 20:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9C16606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I34FbTQH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798057519; x=1829593519;
  h=date:from:to:cc:subject:message-id;
  bh=NGtNgcIy1aCdj1VwShCIot/u2yLE+ydbhqMryhtBE+Q=;
  b=I34FbTQH53Os/20NuIoWRe3aDw7l1OOwpiGoyrCWPEldahdmg4b2k5av
   qfpcmcsKlaa+yMrgxzw3a9lSFIPXRGLvOrxnF4CHdMg+Z0SCyWJqSH+6n
   ABqNzczakpDwVesxEmU6kxBn/9+5OCrLrkJu5u3wizVrr8tUYIZbeiuEa
   GGXhyVRT6WTNYmscMdV9VL81ETrusxEoZ0Qf5wjbrc82IbzHMW4uDqr18
   YA2bRRlJdIQMCPMIv9jqHkEoJJyAsgv3eJ3rGjH021+2eXUfZLw9DdEm5
   e/uOA2Afk2dExe76Z/d6Zsi07GbMxgtM06Imjshl76lpSlTo108fMCwn7
   A==;
X-CSE-ConnectionGUID: gl1QxrmlR8qTC9pzKHR2mQ==
X-CSE-MsgGUID: 4cmauSN+RGuERrapTJIOJw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7114760"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7114760"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 12:25:19 -0800
X-CSE-ConnectionGUID: Ai6MYmd/R0Gx5Nu61L8Q5g==
X-CSE-MsgGUID: N5gEfKrzQ2WVBHn36hYs/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="16204159"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by fmviesa003.fm.intel.com with ESMTP; 23 Dec 2026 12:25:17 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgSte-000000006z5-2SGE;
	Wed, 23 Dec 2026 20:25:14 +0000
Date: Thu, 24 Dec 2026 04:24:43 +0800
From: kernel test robot <lkp@intel.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org
Subject: [pci:misc] BUILD SUCCESS
 4b3f034886815b625ff550b4e1392b6afe706b67
Message-ID: <20261224042443.GrRTIL48-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git misc
branch HEAD: 4b3f034886815b625ff550b4e1392b6afe706b67  PCI: Make pcie_link_speed[] private to probe.c

elapsed time: 1512m

configs tested: 384
configs skipped: 10

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                    allyesconfig    gcc-14
alpha                       defconfig    clang-22
alpha        randconfig-2000-20261223    gcc-9.5.0
alpha        randconfig-2001-20261223    gcc-9.5.0
alpha        randconfig-2200-20261223    gcc-9.5.0  smatch
alpha       randconfig-r2100-20261223    gcc-12.5.0 cocci
alpha       randconfig-r2300-20261223    gcc-16.2.0 sparse
alpha       randconfig-r2302-20261223    gcc-16.2.0 sparse
alpha       randconfig-r2310-20261223    clang-24   sparse
arc                      allmodconfig    clang-24
arc                       allnoconfig    gcc-16.2.0
arc                      allyesconfig    clang-24
arc                         defconfig    clang-22
arc          randconfig-2000-20261223    gcc-13.5.0
arc          randconfig-2001-20261223    gcc-13.5.0
arc          randconfig-2002-20261223    gcc-13.5.0
arc          randconfig-2003-20261223    gcc-13.5.0
arc          randconfig-2004-20261223    gcc-13.5.0
arc          randconfig-2005-20261223    gcc-13.5.0
arc          randconfig-2006-20261223    gcc-10.5.0
arc          randconfig-2007-20261223    gcc-10.5.0
arc          randconfig-2200-20261223    gcc-13.5.0 smatch
arc         randconfig-r2103-20261223    clang-17   cocci
arc         randconfig-r2110-20261223    gcc-15.3.0 cocci
arc         randconfig-r2301-20261223    clang-24   sparse
arc         randconfig-r2301-20261223    gcc-8.5.0  sparse
arc         randconfig-r2304-20261223    clang-24   sparse
arm                       allnoconfig    gcc-16.2.0
arm                      allyesconfig    clang-24
arm                         defconfig    clang-22
arm                  gemini_defconfig    clang-24
arm          randconfig-2000-20261223    clang-23
arm          randconfig-2001-20261223    clang-23
arm          randconfig-2002-20261223    clang-23
arm          randconfig-2003-20261223    gcc-10.5.0
arm          randconfig-2004-20261223    gcc-10.5.0
arm          randconfig-2005-20261223    gcc-10.5.0
arm          randconfig-2006-20261223    gcc-10.5.0
arm          randconfig-2200-20261223    clang-24   smatch
arm         randconfig-r2101-20261223    clang-24   cocci
arm         randconfig-r2106-20261223    clang-17   cocci
arm         randconfig-r2107-20261223    gcc-15.3.0 cocci
arm         randconfig-r2108-20261223    gcc-16.2.0 cocci
arm         randconfig-r2111-20261223    gcc-16.2.0 cocci
arm         randconfig-r2308-20261223    clang-24   sparse
arm                spear3xx_defconfig    gcc-16.2.0
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    clang-22
arm64        randconfig-2000-20261223    clang-23
arm64        randconfig-2001-20261223    clang-23
arm64        randconfig-2002-20261223    clang-23
arm64        randconfig-2003-20261223    clang-24
arm64        randconfig-2004-20261223    gcc-8.5.0
arm64        randconfig-2005-20261223    clang-24
arm64        randconfig-2006-20261223    gcc-8.5.0
arm64        randconfig-2200-20261223    gcc-10.5.0 smatch
arm64       randconfig-r2100-20261223    clang-17   cocci
arm64       randconfig-r2104-20261223    clang-17   cocci
arm64       randconfig-r2108-20261223    gcc-15.3.0 cocci
arm64       randconfig-r2305-20261223    clang-24   sparse
csky                     allmodconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    clang-22
csky         randconfig-2000-20261223    gcc-11.5.0
csky         randconfig-2001-20261223    gcc-11.5.0
csky         randconfig-2002-20261223    gcc-11.5.0
csky         randconfig-2003-20261223    gcc-13.5.0
csky         randconfig-2200-20261223    gcc-13.5.0 smatch
csky        randconfig-r2101-20261223    clang-24   cocci
csky        randconfig-r2300-20261223    gcc-16.2.0 sparse
csky        randconfig-r2302-20261223    clang-24   sparse
hexagon                  allmodconfig    gcc-14
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261223    gcc-11.5.0
hexagon      randconfig-2001-20261223    gcc-11.5.0
hexagon      randconfig-2002-20261223    gcc-9.5.0
hexagon      randconfig-2003-20261223    gcc-9.5.0
hexagon      randconfig-2200-20261223    clang-17   smatch
hexagon     randconfig-r2105-20261223    gcc-12.5.0 cocci
hexagon     randconfig-r2304-20261223    gcc-16.2.0 sparse
hexagon     randconfig-r2307-20261223    clang-24   sparse
i386                     allmodconfig    gcc-14
i386                      allnoconfig    gcc-16.2.0
i386                     allyesconfig    gcc-14
i386                        defconfig    clang-22
i386         randconfig-1000-20261223    gcc-14
i386         randconfig-1001-20261223    gcc-14
i386         randconfig-1002-20261223    gcc-14
i386         randconfig-1003-20261223    gcc-14
i386         randconfig-2000-20261223    gcc-14
i386         randconfig-2001-20261223    gcc-14
i386         randconfig-2002-20261223    gcc-14
i386         randconfig-2003-20261223    gcc-14
i386         randconfig-2004-20261223    gcc-14
i386         randconfig-2005-20261223    gcc-14
i386         randconfig-2006-20261223    clang-23
i386         randconfig-2007-20261223    clang-23
i386         randconfig-2008-20261223    clang-23
i386         randconfig-2009-20261223    clang-23
i386         randconfig-2010-20261223    clang-23
i386         randconfig-2011-20261223    clang-23
i386         randconfig-2012-20261223    clang-23
i386         randconfig-2100-20261223    clang-23   cocci
i386         randconfig-2101-20261223    clang-23   cocci
i386         randconfig-2102-20261223    clang-23   cocci
i386         randconfig-2103-20261223    clang-23   cocci
i386         randconfig-2104-20261223    clang-23   cocci
i386         randconfig-2105-20261223    clang-23   cocci
i386         randconfig-2200-20261223    gcc-14     smatch
i386         randconfig-2300-20261223    gcc-14     sparse
i386         randconfig-2301-20261223    gcc-14     sparse
i386         randconfig-2302-20261223    gcc-14     sparse
i386        randconfig-r2105-20261223    clang-24   cocci
i386        randconfig-r2108-20261223    gcc-12.5.0 cocci
i386        randconfig-r2111-20261223    gcc-12.5.0 cocci
i386        randconfig-r2301-20261223    gcc-16.2.0 sparse
loongarch                alldefconfig    gcc-16.2.0
loongarch                allmodconfig    clang-24
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    clang-22
loongarch        loongson64_defconfig    gcc-16.2.0
loongarch    randconfig-2000-20261223    gcc-11.5.0
loongarch    randconfig-2001-20261223    gcc-11.5.0
loongarch    randconfig-2002-20261223    gcc-9.5.0
loongarch    randconfig-2003-20261223    gcc-9.5.0
loongarch    randconfig-2200-20261223    clang-24   smatch
loongarch   randconfig-r2106-20261223    gcc-12.5.0 cocci
loongarch   randconfig-r2109-20261223    gcc-15.3.0 cocci
loongarch   randconfig-r2304-20261223    gcc-16.2.0 sparse
loongarch   randconfig-r2307-20261223    gcc-8.5.0  sparse
m68k                     allmodconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
m68k                     allyesconfig    clang-24
m68k                        defconfig    gcc-16.2.0
m68k                m5307c3_defconfig    clang-24
m68k               m5329evb_defconfig    clang-24
m68k                    q40_defconfig    clang-24
m68k                    q40_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261223    gcc-9.5.0
m68k         randconfig-2001-20261223    gcc-9.5.0
m68k         randconfig-2200-20261223    gcc-16.2.0 smatch
m68k        randconfig-r2110-20261223    gcc-16.2.0 cocci
m68k        randconfig-r2309-20261223    clang-24   sparse
microblaze                allnoconfig    gcc-16.2.0
microblaze               allyesconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261223    gcc-9.5.0
microblaze   randconfig-2001-20261223    gcc-9.5.0
microblaze   randconfig-2200-20261223    gcc-8.5.0  smatch
microblaze  randconfig-r2107-20261223    gcc-16.2.0 cocci
mips                     allmodconfig    gcc-16.2.0
mips                      allnoconfig    gcc-16.2.0
mips                     allyesconfig    gcc-16.2.0
mips              bmips_stb_defconfig    gcc-16.2.0
mips             cu1000-neo_defconfig    gcc-16.2.0
mips          decstation_64_defconfig    gcc-16.2.0
mips             eyeq6lplus_defconfig    gcc-16.2.0
mips                   ip27_defconfig    clang-24
mips              malta_kvm_defconfig    gcc-16.2.0
mips              pic32mzda_defconfig    gcc-16.2.0
mips         randconfig-2000-20261223    gcc-13.5.0
mips         randconfig-2001-20261223    gcc-15.3.0
mips         randconfig-2002-20261223    gcc-8.5.0
mips         randconfig-2200-20261223    clang-24   smatch
mips        randconfig-r2103-20261223    gcc-12.5.0 cocci
mips        randconfig-r2104-20261223    clang-24   cocci
mips        randconfig-r2301-20261223    gcc-16.2.0 sparse
mips                  rb532_defconfig    gcc-16.2.0
nios2                    allmodconfig    gcc-16.2.0
nios2                     allnoconfig    gcc-16.2.0
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261223    gcc-11.5.0
nios2        randconfig-2001-20261223    gcc-11.5.0
nios2        randconfig-2002-20261223    gcc-9.5.0
nios2        randconfig-2003-20261223    gcc-9.5.0
nios2        randconfig-2200-20261223    gcc-9.5.0  smatch
nios2       randconfig-r2101-20261223    gcc-12.5.0 cocci
nios2       randconfig-r2109-20261223    gcc-12.5.0 cocci
nios2       randconfig-r2111-20261223    gcc-11.5.0 cocci
nios2       randconfig-r2302-20261223    gcc-8.5.0  sparse
nios2       randconfig-r2303-20261223    gcc-8.5.0  sparse
nios2       randconfig-r2305-20261223    gcc-8.5.0  sparse
nios2       randconfig-r2308-20261223    gcc-8.5.0  sparse
openrisc                 allmodconfig    gcc-16.2.0
openrisc                  allnoconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc            or1ksim_defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261223    gcc-15.3.0
openrisc     randconfig-2001-20261223    gcc-13.5.0
openrisc     randconfig-2002-20261223    gcc-15.3.0
openrisc     randconfig-2200-20261223    gcc-16.2.0 smatch
openrisc    randconfig-r2106-20261223    gcc-15.3.0 cocci
openrisc    randconfig-r2108-20261223    gcc-12.5.0 cocci
openrisc    randconfig-r2302-20261223    gcc-16.2.0 sparse
parisc                   allmodconfig    gcc-16.2.0
parisc                    allnoconfig    gcc-16.2.0
parisc                   allyesconfig    clang-24
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261223    gcc-11.5.0
parisc       randconfig-2001-20261223    gcc-11.5.0
parisc       randconfig-2002-20261223    clang-17
parisc       randconfig-2003-20261223    clang-17
parisc       randconfig-2200-20261223    gcc-11.5.0 smatch
parisc      randconfig-r2305-20261223    gcc-16.2.0 sparse
parisc64                    defconfig    gcc-16.2.0
powerpc                  allmodconfig    gcc-16.2.0
powerpc                   allnoconfig    gcc-16.2.0
powerpc           bluestone_defconfig    gcc-16.2.0
powerpc           currituck_defconfig    gcc-16.2.0
powerpc                  g5_defconfig    clang-24
powerpc                icon_defconfig    gcc-16.2.0
powerpc             ksi8560_defconfig    clang-24
powerpc         linkstation_defconfig    gcc-16.2.0
powerpc           microwatt_defconfig    gcc-16.2.0
powerpc          mpc866_ads_defconfig    gcc-16.2.0
powerpc              pcm030_defconfig    clang-24
powerpc             powernv_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261223    gcc-8.5.0
powerpc      randconfig-2001-20261223    gcc-8.5.0
powerpc      randconfig-2002-20261223    gcc-8.5.0
powerpc      randconfig-2003-20261223    clang-17
powerpc      randconfig-2004-20261223    clang-17
powerpc      randconfig-2200-20261223    gcc-8.5.0  smatch
powerpc     randconfig-r2100-20261223    clang-24   cocci
powerpc     randconfig-r2101-20261223    clang-17   cocci
powerpc     randconfig-r2300-20261223    gcc-8.5.0  sparse
powerpc     randconfig-r2311-20261223    clang-24   sparse
powerpc     randconfig-r2311-20261223    gcc-8.5.0  sparse
powerpc             skiroot_defconfig    gcc-16.2.0
powerpc            socrates_defconfig    gcc-16.2.0
powerpc             tqm8541_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261223    gcc-8.5.0
powerpc64    randconfig-2001-20261223    gcc-8.5.0
powerpc64    randconfig-2002-20261223    gcc-8.5.0
powerpc64    randconfig-2003-20261223    clang-17
powerpc64    randconfig-2004-20261223    clang-17
powerpc64   randconfig-r2100-20261223    gcc-12.5.0 cocci
powerpc64   randconfig-r2101-20261223    gcc-12.5.0 cocci
riscv                    allmodconfig    clang-24
riscv                     allnoconfig    gcc-16.2.0
riscv                    allyesconfig    clang-24
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261223    gcc-8.5.0
riscv        randconfig-2001-20261223    gcc-8.5.0
riscv        randconfig-2002-20261223    gcc-8.5.0
riscv        randconfig-2003-20261223    gcc-8.5.0
riscv        randconfig-2004-20261223    gcc-8.5.0
riscv        randconfig-2005-20261223    gcc-8.5.0
riscv        randconfig-2006-20261223    gcc-13.5.0
riscv        randconfig-2007-20261223    gcc-13.5.0
riscv        randconfig-2200-20261223    clang-24   smatch
riscv       randconfig-r2107-20261223    clang-24   cocci
riscv       randconfig-r2310-20261223    gcc-8.5.0  sparse
s390                     allmodconfig    clang-24
s390                      allnoconfig    gcc-16.2.0
s390                     allyesconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261223    clang-24
s390         randconfig-2001-20261223    clang-24
s390         randconfig-2002-20261223    clang-24
s390         randconfig-2003-20261223    clang-24
s390         randconfig-2004-20261223    clang-24
s390         randconfig-2005-20261223    clang-24
s390         randconfig-2006-20261223    gcc-13.5.0
s390         randconfig-2007-20261223    gcc-13.5.0
s390         randconfig-2200-20261223    clang-23   smatch
s390        randconfig-r2105-20261223    clang-17   cocci
s390        randconfig-r2107-20261223    gcc-12.5.0 cocci
s390        randconfig-r2109-20261223    gcc-16.2.0 cocci
s390        randconfig-r2111-20261223    gcc-15.3.0 cocci
s390        randconfig-r2309-20261223    gcc-8.5.0  sparse
sh                       allmodconfig    gcc-14
sh                        allnoconfig    gcc-16.2.0
sh                       allyesconfig    clang-24
sh                          defconfig    clang-24
sh                       j2_defconfig    gcc-16.2.0
sh           randconfig-2000-20261223    gcc-13.5.0
sh           randconfig-2001-20261223    gcc-13.5.0
sh           randconfig-2002-20261223    gcc-13.5.0
sh           randconfig-2003-20261223    gcc-13.5.0
sh           randconfig-2004-20261223    gcc-13.5.0
sh           randconfig-2005-20261223    gcc-13.5.0
sh           randconfig-2006-20261223    gcc-13.5.0
sh           randconfig-2007-20261223    gcc-13.5.0
sh           randconfig-2200-20261223    gcc-16.2.0 smatch
sh          randconfig-r2104-20261223    clang-24   cocci
sh          randconfig-r2110-20261223    gcc-12.5.0 cocci
sh          randconfig-r2300-20261223    clang-24   sparse
sh          randconfig-r2303-20261223    gcc-16.2.0 sparse
sh                   se7721_defconfig    gcc-16.2.0
sh                   se7724_defconfig    gcc-16.2.0
sh                  urquell_defconfig    gcc-16.2.0
sparc                     allnoconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261223    clang-17
sparc        randconfig-2001-20261223    clang-17
sparc        randconfig-2002-20261223    gcc-15.3.0
sparc        randconfig-2003-20261223    gcc-15.3.0
sparc        randconfig-2200-20261223    gcc-16.2.0 smatch
sparc       randconfig-r2102-20261223    clang-24   cocci
sparc       randconfig-r2105-20261223    clang-24   cocci
sparc64                  allmodconfig    gcc-16.2.0
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261223    clang-17
sparc64      randconfig-2001-20261223    clang-17
sparc64      randconfig-2002-20261223    gcc-15.3.0
sparc64      randconfig-2003-20261223    gcc-15.3.0
sparc64      randconfig-2200-20261223    clang-24   smatch
sparc64     randconfig-r2100-20261223    clang-24   cocci
sparc64     randconfig-r2105-20261223    gcc-12.5.0 cocci
sparc64     randconfig-r2109-20261223    gcc-16.2.0 cocci
sparc64     randconfig-r2304-20261223    gcc-8.5.0  sparse
sparc64     randconfig-r2306-20261223    gcc-8.5.0  sparse
um                       allmodconfig    clang-24
um                        allnoconfig    gcc-16.2.0
um                          defconfig    clang-24
um                     i386_defconfig    clang-24
um           randconfig-2000-20261223    clang-17
um           randconfig-2001-20261223    clang-17
um           randconfig-2002-20261223    gcc-15.3.0
um           randconfig-2003-20261223    gcc-15.3.0
um           randconfig-2200-20261223    clang-24   smatch
um          randconfig-r2103-20261223    clang-24   cocci
um          randconfig-r2303-20261223    clang-24   sparse
um                   x86_64_defconfig    clang-24
x86_64                    allnoconfig    gcc-16.2.0
x86_64                      defconfig    clang-24
x86_64                          kexec    gcc-14
x86_64       randconfig-1000-20261223    gcc-14
x86_64       randconfig-1001-20261223    gcc-14
x86_64       randconfig-1002-20261223    gcc-14
x86_64       randconfig-1003-20261223    gcc-14
x86_64       randconfig-2000-20261223    clang-23
x86_64       randconfig-2001-20261223    clang-23
x86_64       randconfig-2002-20261223    clang-23
x86_64       randconfig-2003-20261223    clang-23
x86_64       randconfig-2004-20261223    clang-23
x86_64       randconfig-2005-20261223    clang-23
x86_64       randconfig-2006-20261223    gcc-14
x86_64       randconfig-2007-20261223    gcc-14
x86_64       randconfig-2008-20261223    gcc-14
x86_64       randconfig-2009-20261223    gcc-14
x86_64       randconfig-2010-20261223    gcc-14
x86_64       randconfig-2011-20261223    gcc-14
x86_64       randconfig-2100-20261223    gcc-14     cocci
x86_64       randconfig-2101-20261223    gcc-14     cocci
x86_64       randconfig-2102-20261223    gcc-14     cocci
x86_64       randconfig-2103-20261223    gcc-14     cocci
x86_64       randconfig-2104-20261223    gcc-14     cocci
x86_64       randconfig-2105-20261223    gcc-14     cocci
x86_64       randconfig-2200-20261223    gcc-14     smatch
x86_64       randconfig-2300-20261223    gcc-14     sparse
x86_64       randconfig-2301-20261223    gcc-14     sparse
x86_64       randconfig-2302-20261223    gcc-14     sparse
x86_64      randconfig-r2102-20261223    clang-17   cocci
x86_64      randconfig-r2102-20261223    clang-24   cocci
x86_64      randconfig-r2102-20261223    gcc-12.5.0 cocci
x86_64      randconfig-r2306-20261223    clang-24   sparse
x86_64                   rhel-9.4-bpf    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
x86_64                       rhel-9.9    gcc-14
x86_64                   rhel-9.9-bpf    clang-23
x86_64                  rhel-9.9-func    gcc-14
x86_64            rhel-9.9-kselftests    gcc-14
x86_64                 rhel-9.9-kunit    clang-23
x86_64                   rhel-9.9-ltp    clang-23
x86_64                  rhel-9.9-rust    clang-23
xtensa                    allnoconfig    gcc-16.2.0
xtensa                   allyesconfig    gcc-16.2.0
xtensa        generic_kc705_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261223    gcc-11.5.0
xtensa       randconfig-2001-20261223    gcc-11.5.0
xtensa       randconfig-2002-20261223    gcc-15.3.0
xtensa       randconfig-2003-20261223    gcc-15.3.0
xtensa       randconfig-2200-20261223    gcc-15.3.0 smatch
xtensa      randconfig-r2104-20261223    gcc-12.5.0 cocci
xtensa      randconfig-r2106-20261223    gcc-16.2.0 cocci
xtensa      randconfig-r2303-20261223    gcc-16.2.0 sparse
xtensa      randconfig-r2305-20261223    gcc-16.2.0 sparse
xtensa                 virt_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
