Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057459;
	b=HmOEHDaj5AVTgqR1ZJ+ZSwzHy3lT439hAd/aII/56GHdea8zuVd+rrVBLPVWWo8I+4BQ
	 YP/ZdqFWcYGNc6mCX3YtxMYQqujaplRCFcudUMC+BhqVA99JaSq+IUMPTj85IF0H/zPMM
	 ggnSaPBHBKtshp57bG7NeB+JRVMTK1Neyv9w/Sj6jDE2n6hr8Z9R03i7Fv92msO/I7619
	 sB2VO1gwAtQlTFHVTha26Vg72dxn+9wPAJSL5YY93tCGx7XP7/GHdilWYGzwBTKWuKjQg
	 OrgsEq8noP8kc3maeWZ+z1o5jl7kxPrbH89OxpNuq1kJRX0kcJD93HhtazpxRP640Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057459;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=/VJIO46B03c0pWHoblP6xpWomXu0WLITEALlQ3d9bJs=;
	b=NqRqBjhP6wf8SlmTwqvnY6QbTzRjKRaT0AkPxEJzFFAv6rNSDC2ose8WUI2p9s52sSDR
	 5/QkJh/NKPlQP+hcqpIhDWs9nghuq+BYStJ9Cmo61QzNidA/l3yYqbisvJ6npfjn7ycOH
	 I1ME+Hh3U9yOUpFXTuwH3oSr/1Wo5D1PEFUVOovt/ihrXFqeMgJIiVr107FcpqWWG5aCl
	 Mo1GnP7Ud3kY/m3SlgQvHN0tBTmi4CqMv6f0TcAsauVaX7IH1KbjmA4iYPabDOXo5ifWL
	 g+7g49lyEYXvovkdDGFxOZyku46jXKUNIf2ODBGFFM1pwqcWY1bTYZa45JOujMNy7Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jAyNZpXg;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2E1606A333
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 20:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E2E1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jAyNZpXg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798057460; x=1829593460;
  h=date:from:to:cc:subject:message-id;
  bh=/VJIO46B03c0pWHoblP6xpWomXu0WLITEALlQ3d9bJs=;
  b=jAyNZpXgpldwfv7tT+CF7oH0pDEu4hmuqhXaKIIEtQ0Ro/b8vRLrviDR
   KYYdRDg9FtRCmQ9Z5+aUt5K85QquDs/hKZFNp18RGw/6ZMZTDIoaT8iTU
   gCyYGuYyyEz1nadu6Ib+ow5oiIOwlRSe+YNLQPVqPp1elxEEHdBP97mjU
   ggw156ts74oY/4cg8+RHDwPgpLYV436dJKE/Ie1yxTgwo9BoEDQQc/B1P
   /ugBOuofJ26AcjLUkiGpGUfwi0C/lKFoHRxuNq8j0rxpb+f5FtdOivI1j
   LMfm6crbBqpCbQtyXdx4GmqpOFA5AxZWM8wIWOsk9DF4Ps8bagONMQtaK
   A==;
X-CSE-ConnectionGUID: KpfBkdJIQlW6pvOxlpK8sA==
X-CSE-MsgGUID: 7+cuhSoNRFG7p848cqDh0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7039652"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7039652"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 12:24:18 -0800
X-CSE-ConnectionGUID: dtPmZDaXR2e2QAaZeHX3PA==
X-CSE-MsgGUID: TvALEDi1QHKholrRIc5N3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19282051"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 23 Dec 2026 12:24:17 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgSsg-000000006yd-0YxT;
	Wed, 23 Dec 2026 20:24:14 +0000
Date: Thu, 24 Dec 2026 04:23:22 +0800
From: kernel test robot <lkp@intel.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org
Subject: [pci:cardbus] BUILD SUCCESS
 2adc0765abf12004c615672320d12a73d9f2a93e
Message-ID: <20261224042322.SwyD6CzF-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git cardbus
branch HEAD: 2adc0765abf12004c615672320d12a73d9f2a93e  PCI: Move CardBus resource names to setup-cardbus.c

elapsed time: 1511m

configs tested: 283
configs skipped: 3

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                       defconfig    clang-22
alpha        randconfig-2000-20261223    gcc-9.5.0
alpha        randconfig-2001-20261223    gcc-9.5.0
alpha        randconfig-2200-20261223    gcc-9.5.0  smatch
alpha       randconfig-r2100-20261223    gcc-12.5.0 cocci
alpha       randconfig-r2300-20261223    gcc-16.2.0 sparse
alpha       randconfig-r2302-20261223    gcc-16.2.0 sparse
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
arm                       allnoconfig    gcc-16.2.0
arm                      allyesconfig    clang-24
arm                         defconfig    clang-22
arm                  gemini_defconfig    clang-24
arm                multi_v7_defconfig    gcc-16.2.0
arm          randconfig-2000-20261223    clang-23
arm          randconfig-2001-20261223    clang-23
arm          randconfig-2002-20261223    clang-23
arm          randconfig-2003-20261223    gcc-10.5.0
arm          randconfig-2004-20261223    gcc-10.5.0
arm          randconfig-2005-20261223    gcc-10.5.0
arm          randconfig-2006-20261223    gcc-10.5.0
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    clang-22
arm64        randconfig-2000-20261223    clang-23
arm64        randconfig-2001-20261223    clang-23
arm64        randconfig-2002-20261223    clang-23
arm64        randconfig-2003-20261223    gcc-13.5.0
arm64        randconfig-2004-20261223    gcc-13.5.0
arm64        randconfig-2005-20261223    gcc-13.5.0
arm64        randconfig-2006-20261223    gcc-13.5.0
arm64        randconfig-2200-20261223    gcc-10.5.0 smatch
csky                     allmodconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    clang-22
csky         randconfig-2000-20261223    gcc-11.5.0
csky         randconfig-2001-20261223    gcc-11.5.0
csky         randconfig-2002-20261223    gcc-13.5.0
csky         randconfig-2003-20261223    gcc-13.5.0
csky         randconfig-2200-20261223    gcc-13.5.0 smatch
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261223    gcc-11.5.0
hexagon      randconfig-2001-20261223    gcc-11.5.0
hexagon      randconfig-2002-20261223    gcc-9.5.0
hexagon      randconfig-2003-20261223    gcc-9.5.0
hexagon      randconfig-2200-20261223    clang-17   smatch
hexagon     randconfig-r2105-20261223    gcc-12.5.0 cocci
i386                     allmodconfig    gcc-14
i386                      allnoconfig    gcc-16.2.0
i386                     allyesconfig    gcc-14
i386                        defconfig    clang-22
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
i386        randconfig-r2108-20261223    gcc-12.5.0 cocci
i386        randconfig-r2111-20261223    gcc-12.5.0 cocci
loongarch                allmodconfig    clang-24
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    gcc-16.2.0
loongarch    randconfig-2000-20261223    gcc-11.5.0
loongarch    randconfig-2001-20261223    gcc-11.5.0
loongarch    randconfig-2002-20261223    gcc-9.5.0
loongarch    randconfig-2003-20261223    gcc-9.5.0
loongarch    randconfig-2200-20261223    clang-24   smatch
loongarch   randconfig-r2106-20261223    gcc-12.5.0 cocci
loongarch   randconfig-r2304-20261223    gcc-16.2.0 sparse
m68k                     allmodconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
m68k                     allyesconfig    clang-24
m68k                        defconfig    gcc-16.2.0
m68k                m5307c3_defconfig    clang-24
m68k               m5329evb_defconfig    clang-24
m68k                    q40_defconfig    clang-24
m68k         randconfig-2000-20261223    gcc-9.5.0
m68k         randconfig-2001-20261223    gcc-9.5.0
m68k         randconfig-2200-20261223    gcc-16.2.0 smatch
m68k                  sun3x_defconfig    gcc-16.2.0
microblaze                allnoconfig    gcc-16.2.0
microblaze               allyesconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261223    gcc-9.5.0
microblaze   randconfig-2001-20261223    gcc-9.5.0
microblaze   randconfig-2200-20261223    gcc-8.5.0  smatch
mips                     allmodconfig    gcc-16.2.0
mips                      allnoconfig    gcc-16.2.0
mips                     allyesconfig    gcc-16.2.0
mips                   ip27_defconfig    clang-24
mips         randconfig-2000-20261223    gcc-15.3.0
mips         randconfig-2001-20261223    gcc-15.3.0
mips         randconfig-2002-20261223    gcc-15.3.0
mips         randconfig-2200-20261223    clang-24   smatch
mips        randconfig-r2103-20261223    gcc-12.5.0 cocci
mips        randconfig-r2301-20261223    gcc-16.2.0 sparse
nios2                    allmodconfig    gcc-16.2.0
nios2                     allnoconfig    gcc-16.2.0
nios2                       defconfig    gcc-16.2.0
nios2        randconfig-2000-20261223    gcc-11.5.0
nios2        randconfig-2001-20261223    gcc-11.5.0
nios2        randconfig-2002-20261223    gcc-9.5.0
nios2        randconfig-2003-20261223    gcc-9.5.0
nios2        randconfig-2200-20261223    gcc-9.5.0  smatch
nios2       randconfig-r2109-20261223    gcc-12.5.0 cocci
openrisc                 allmodconfig    gcc-16.2.0
openrisc                  allnoconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261223    gcc-15.3.0
openrisc     randconfig-2001-20261223    gcc-15.3.0
openrisc     randconfig-2002-20261223    gcc-15.3.0
openrisc     randconfig-2200-20261223    gcc-16.2.0 smatch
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
powerpc              arches_defconfig    gcc-16.2.0
powerpc                  g5_defconfig    clang-24
powerpc             ksi8560_defconfig    clang-24
powerpc              pcm030_defconfig    clang-24
powerpc      randconfig-2000-20261223    gcc-8.5.0
powerpc      randconfig-2001-20261223    gcc-8.5.0
powerpc      randconfig-2002-20261223    gcc-8.5.0
powerpc      randconfig-2003-20261223    clang-17
powerpc      randconfig-2004-20261223    clang-17
powerpc      randconfig-2200-20261223    gcc-8.5.0  smatch
powerpc         xes_mpc85xx_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261223    gcc-8.5.0
powerpc64    randconfig-2001-20261223    gcc-8.5.0
powerpc64    randconfig-2002-20261223    gcc-8.5.0
powerpc64    randconfig-2003-20261223    clang-17
powerpc64    randconfig-2004-20261223    clang-17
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
s390        randconfig-r2107-20261223    gcc-12.5.0 cocci
sh                        allnoconfig    gcc-16.2.0
sh                       allyesconfig    clang-24
sh                          defconfig    clang-24
sh           randconfig-2000-20261223    gcc-13.5.0
sh           randconfig-2001-20261223    gcc-13.5.0
sh           randconfig-2002-20261223    gcc-13.5.0
sh           randconfig-2003-20261223    gcc-13.5.0
sh           randconfig-2004-20261223    gcc-13.5.0
sh           randconfig-2005-20261223    gcc-13.5.0
sh           randconfig-2006-20261223    gcc-13.5.0
sh           randconfig-2007-20261223    gcc-13.5.0
sh           randconfig-2200-20261223    gcc-16.2.0 smatch
sh          randconfig-r2110-20261223    gcc-12.5.0 cocci
sh          randconfig-r2303-20261223    gcc-16.2.0 sparse
sparc                     allnoconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261223    clang-17
sparc        randconfig-2001-20261223    clang-17
sparc        randconfig-2002-20261223    gcc-15.3.0
sparc        randconfig-2003-20261223    gcc-15.3.0
sparc        randconfig-2200-20261223    gcc-16.2.0 smatch
sparc64                  allmodconfig    gcc-16.2.0
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261223    clang-17
sparc64      randconfig-2001-20261223    clang-17
sparc64      randconfig-2002-20261223    gcc-15.3.0
sparc64      randconfig-2003-20261223    gcc-15.3.0
sparc64      randconfig-2200-20261223    clang-24   smatch
um                       allmodconfig    clang-24
um                        allnoconfig    gcc-16.2.0
um                          defconfig    clang-24
um                     i386_defconfig    clang-24
um           randconfig-2000-20261223    clang-17
um           randconfig-2001-20261223    clang-17
um           randconfig-2002-20261223    gcc-15.3.0
um           randconfig-2003-20261223    gcc-15.3.0
um           randconfig-2200-20261223    clang-24   smatch
um                   x86_64_defconfig    clang-24
x86_64                   allmodconfig    gcc-14
x86_64                    allnoconfig    gcc-16.2.0
x86_64                   allyesconfig    gcc-14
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
x86_64      randconfig-r2102-20261223    gcc-12.5.0 cocci
x86_64                       rhel-9.9    gcc-14
x86_64                   rhel-9.9-bpf    clang-23
x86_64                  rhel-9.9-func    gcc-14
x86_64            rhel-9.9-kselftests    gcc-14
x86_64                 rhel-9.9-kunit    clang-23
x86_64                   rhel-9.9-ltp    clang-23
x86_64                  rhel-9.9-rust    clang-23
xtensa                    allnoconfig    gcc-16.2.0
xtensa                   allyesconfig    gcc-16.2.0
xtensa       randconfig-2000-20261223    gcc-11.5.0
xtensa       randconfig-2001-20261223    gcc-11.5.0
xtensa       randconfig-2002-20261223    gcc-15.3.0
xtensa       randconfig-2003-20261223    gcc-15.3.0
xtensa       randconfig-2200-20261223    gcc-15.3.0 smatch
xtensa      randconfig-r2104-20261223    gcc-12.5.0 cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
