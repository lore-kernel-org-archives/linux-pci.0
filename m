Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716843;
	b=ErIcMKnO7g/xbS68LDRdCIse23iPIS51ABvMYAQk9MzxpMMOR/K2VR2XExEr6SKFjFXh
	 8JSUxFCO3/A91NGGCQ8Q+nwXhMfCUZmyhQVjnjSoUnOkzzmZdxd0m4KYYBfnOS4K+rsj1
	 G9OTrmLPZy/YJkb8pKI3C9gQhY1ELUlVawhr/G9u4Ewd4DVQMqfE6JhZT35yU65xCRESO
	 124xKiiratmIkwS/d6ESDotxeDQa9sEM5jHrlSQ8GNfl2iHu7qTvnstHQBl0BTFUXeP/n
	 cX05Dop4fIKt84lQ49SytNH17mh04dvgYilDvluCN2xgEQBPEAjuS/i3SfZOpLSzp4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716843;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=M2CW1DDAxh2YY/AFz7p+5Tw5DJrLVJ98QZDecQSFh+c=;
	b=Dv68Uu4mTm3U6Hw3sP0obgHgij3wRRBWUZeNkfi6kDR9Vv+3s5hIxkO76taejKOhm6+P
	 Z8q9biB6YtzTalKs8Wx7bknftkW4SIXdbDKhcUobbk/k8hIu5P3iWtDVZ6wqR4/7odtXR
	 sNMuXb/Lpb+v6GHm2WAUd+I+qFRcEk0EOhRkCZvlR/w6Th/ig61tBIBFCUQSpg/YCbc5t
	 mvD1YTDhrfzMYNXUAT27zoWepzLybJ8U/JS4ZawvXPlooxr3eqF8B1oJJOyQF+bWznxDL
	 yNTUSIXq3eJyLZLWqFm+EYXw5B5EHxLlhyulqcDCg4OwhCZ4oUcqOSehn8BziGiQWww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R6ZGxCEm;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22740606A32F
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 21:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22740606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R6ZGxCEm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797716842; x=1829252842;
  h=date:from:to:cc:subject:message-id;
  bh=M2CW1DDAxh2YY/AFz7p+5Tw5DJrLVJ98QZDecQSFh+c=;
  b=R6ZGxCEmQOE5abpdMvn0BrETfK6YKJBajfkUxEWcPoobUY1TSlddpSp9
   MKPx2iXNWM8tEyNPaCacVlewd1EvzDWAjlJLqKDXkBY4q2bllcQFEtf/k
   R034GveU1Gpsh8pDLgg/aMFbrX1utsGHXqD1ublODkjYYV+tzTxdUXNYY
   gIdQUzc5QxloJJUS8yo11WV/edM0pLfbQO8qgAofIr66Uvyqm2DKpTLhY
   +VUhA5hSqoDFqEbjHJrn7ffl237vEFZo34d0frqZh/X/2yXnvvpnerOWM
   COTNsRF9OswM9rA1SGFthvzujvV5m+ur9/l+pOn32XYax33zfvpeGTkjO
   w==;
X-CSE-ConnectionGUID: 3hY6+l1QQfWULrSMR+Xxdw==
X-CSE-MsgGUID: lPFI2t+BSc6K+ONUDUkWEw==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6767287"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6767287"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 13:47:21 -0800
X-CSE-ConnectionGUID: jjaXkl8mSd6ijiMWVIiTIA==
X-CSE-MsgGUID: ogqSzKAUSxyHKfUOF2xTGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18244199"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa008.fm.intel.com with ESMTP; 19 Dec 2026 13:47:20 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xf2Gr-00000000U1k-3lQl;
	Sat, 19 Dec 2026 21:47:17 +0000
Date: Sun, 20 Dec 2026 05:46:44 +0800
From: kernel test robot <lkp@intel.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org
Subject: [pci:controller:dwc-qcom] BUILD SUCCESS
 902d517ba14610c02e9f9f615f7d693e1926ba5a
Message-ID: <20261220054643.oQDsnxlz-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git controller/dwc-qcom
branch HEAD: 902d517ba14610c02e9f9f615f7d693e1926ba5a  PCI: qcom-ep: Set initial interconnect bandwidth before enabling clocks

elapsed time: 1527m

configs tested: 333
configs skipped: 2

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       allnoconfig    gcc-16.2.0
alpha                      allyesconfig    gcc-14
alpha                         defconfig    clang-22
alpha          randconfig-2000-20261219    gcc-13.5.0
alpha          randconfig-2001-20261219    gcc-13.5.0
alpha          randconfig-2200-20261219    gcc-13.5.0 smatch
alpha         randconfig-r2305-20261219    gcc-10.5.0 sparse
arc                        allmodconfig    clang-24
arc                         allnoconfig    gcc-16.2.0
arc                        allyesconfig    clang-24
arc                    axs103_defconfig    gcc-16.2.0
arc                           defconfig    clang-22
arc            randconfig-2000-20261219    gcc-13.5.0
arc            randconfig-2001-20261219    gcc-13.5.0
arc            randconfig-2002-20261219    gcc-13.5.0
arc            randconfig-2003-20261219    gcc-13.5.0
arc            randconfig-2004-20261219    gcc-13.5.0
arc            randconfig-2005-20261219    gcc-13.5.0
arc            randconfig-2006-20261219    gcc-8.5.0
arc            randconfig-2007-20261219    gcc-8.5.0
arc            randconfig-2200-20261219    gcc-13.5.0 smatch
arc           randconfig-r2103-20261219    gcc-16.2.0 cocci
arc           randconfig-r2106-20261219    gcc-12.5.0 cocci
arc           randconfig-r2107-20261219    gcc-8.5.0  cocci
arc           randconfig-r2110-20261219    gcc-12.5.0 cocci
arc           randconfig-r2110-20261219    gcc-8.5.0  cocci
arc           randconfig-r2302-20261219    gcc-10.5.0 sparse
arm                         allnoconfig    gcc-16.2.0
arm                        allyesconfig    clang-24
arm               am200epdkit_defconfig    clang-24
arm                           defconfig    clang-22
arm                footbridge_defconfig    clang-24
arm            randconfig-2000-20261219    gcc-16.2.0
arm            randconfig-2001-20261219    gcc-16.2.0
arm            randconfig-2002-20261219    gcc-16.2.0
arm            randconfig-2003-20261219    gcc-8.5.0
arm            randconfig-2004-20261219    gcc-8.5.0
arm            randconfig-2005-20261219    gcc-8.5.0
arm            randconfig-2006-20261219    gcc-8.5.0
arm            randconfig-2200-20261219    gcc-15.3.0 smatch
arm64                      allmodconfig    clang-24
arm64                       allnoconfig    gcc-16.2.0
arm64                         defconfig    clang-22
arm64          randconfig-2000-20261219    gcc-16.2.0
arm64          randconfig-2001-20261219    gcc-16.2.0
arm64          randconfig-2002-20261219    gcc-16.2.0
arm64          randconfig-2003-20261219    gcc-9.5.0
arm64          randconfig-2004-20261219    gcc-9.5.0
arm64          randconfig-2005-20261219    gcc-9.5.0
arm64          randconfig-2006-20261219    gcc-9.5.0
arm64          randconfig-2200-20261219    clang-17   smatch
arm64         randconfig-r2101-20261219    gcc-16.2.0 cocci
arm64         randconfig-r2308-20261219    gcc-16.2.0 sparse
csky                       allmodconfig    gcc-16.2.0
csky                        allnoconfig    gcc-16.2.0
csky                          defconfig    clang-22
csky           randconfig-2000-20261219    gcc-15.3.0
csky           randconfig-2001-20261219    gcc-15.3.0
csky           randconfig-2002-20261219    gcc-9.5.0
csky           randconfig-2003-20261219    gcc-9.5.0
csky           randconfig-2200-20261219    gcc-13.5.0 smatch
csky          randconfig-r2100-20261219    gcc-16.2.0 cocci
csky          randconfig-r2102-20261219    gcc-16.2.0 cocci
csky          randconfig-r2106-20261219    gcc-8.5.0  cocci
hexagon                    allmodconfig    gcc-14
hexagon                     allnoconfig    gcc-16.2.0
hexagon                       defconfig    clang-22
hexagon        randconfig-2000-20261219    gcc-15.3.0
hexagon        randconfig-2001-20261219    gcc-15.3.0
hexagon        randconfig-2002-20261219    gcc-8.5.0
hexagon        randconfig-2003-20261219    gcc-8.5.0
hexagon        randconfig-2200-20261219    clang-23   smatch
hexagon       randconfig-r2101-20261219    gcc-16.2.0 cocci
hexagon       randconfig-r2101-20261219    gcc-8.5.0  cocci
hexagon       randconfig-r2305-20261219    gcc-8.5.0  sparse
i386                       allmodconfig    gcc-14
i386                        allnoconfig    gcc-16.2.0
i386                       allyesconfig    gcc-14
i386                          defconfig    clang-22
i386           randconfig-2000-20261219    gcc-14
i386           randconfig-2001-20261219    gcc-14
i386           randconfig-2002-20261219    gcc-14
i386           randconfig-2003-20261219    gcc-14
i386           randconfig-2004-20261219    gcc-14
i386           randconfig-2005-20261219    gcc-14
i386           randconfig-2006-20261219    clang-23
i386           randconfig-2007-20261219    clang-23
i386           randconfig-2008-20261219    clang-23
i386           randconfig-2009-20261219    clang-23
i386           randconfig-2010-20261219    clang-23
i386           randconfig-2011-20261219    clang-23
i386           randconfig-2012-20261219    clang-23
i386           randconfig-2100-20261219    gcc-14     cocci
i386           randconfig-2101-20261219    gcc-14     cocci
i386           randconfig-2102-20261219    gcc-14     cocci
i386           randconfig-2103-20261219    gcc-14     cocci
i386           randconfig-2104-20261219    gcc-14     cocci
i386           randconfig-2105-20261219    gcc-14     cocci
i386           randconfig-2200-20261219    clang-23   smatch
i386           randconfig-2300-20261219    gcc-14     sparse
i386           randconfig-2301-20261219    gcc-14     sparse
i386           randconfig-2302-20261219    gcc-14     sparse
i386          randconfig-r2107-20261219    gcc-12.5.0 cocci
i386          randconfig-r2301-20261219    gcc-10.5.0 sparse
i386          randconfig-r2307-20261219    gcc-16.2.0 sparse
loongarch                  allmodconfig    clang-24
loongarch                   allnoconfig    gcc-16.2.0
loongarch                     defconfig    gcc-16.2.0
loongarch      randconfig-2000-20261219    gcc-15.3.0
loongarch      randconfig-2001-20261219    gcc-15.3.0
loongarch      randconfig-2002-20261219    gcc-8.5.0
loongarch      randconfig-2003-20261219    gcc-8.5.0
loongarch      randconfig-2200-20261219    clang-21   smatch
loongarch     randconfig-r2310-20261219    gcc-16.2.0 sparse
m68k                       allmodconfig    gcc-16.2.0
m68k                        allnoconfig    gcc-16.2.0
m68k                       allyesconfig    clang-24
m68k                          defconfig    gcc-16.2.0
m68k                   nettel_defconfig    gcc-16.2.0
m68k           randconfig-2000-20261219    gcc-13.5.0
m68k           randconfig-2001-20261219    gcc-13.5.0
m68k           randconfig-2200-20261219    gcc-16.2.0 smatch
m68k          randconfig-r2109-20261219    gcc-8.5.0  cocci
m68k          randconfig-r2301-20261219    gcc-8.5.0  sparse
m68k          randconfig-r2311-20261219    gcc-16.2.0 sparse
m68k                     virt_defconfig    gcc-16.2.0
microblaze                  allnoconfig    gcc-16.2.0
microblaze                 allyesconfig    gcc-16.2.0
microblaze                    defconfig    gcc-16.2.0
microblaze     randconfig-2000-20261219    gcc-13.5.0
microblaze     randconfig-2001-20261219    gcc-13.5.0
microblaze     randconfig-2200-20261219    gcc-9.5.0  smatch
mips                       allmodconfig    gcc-16.2.0
mips                        allnoconfig    gcc-16.2.0
mips                       allyesconfig    gcc-16.2.0
mips                  bcm63xx_defconfig    clang-24
mips               cu1000-neo_defconfig    gcc-16.2.0
mips                 lemote2f_defconfig    gcc-16.2.0
mips                    malta_defconfig    gcc-16.2.0
mips                maltasmvp_defconfig    gcc-16.2.0
mips           randconfig-2000-20261219    gcc-11.5.0
mips           randconfig-2001-20261219    gcc-11.5.0
mips           randconfig-2002-20261219    gcc-11.5.0
mips           randconfig-2200-20261219    gcc-8.5.0  smatch
mips          randconfig-r2304-20261219    gcc-8.5.0  sparse
nios2                      alldefconfig    clang-24
nios2                      allmodconfig    gcc-16.2.0
nios2                       allnoconfig    gcc-16.2.0
nios2                         defconfig    gcc-16.2.0
nios2          randconfig-2000-20261219    gcc-15.3.0
nios2          randconfig-2001-20261219    gcc-15.3.0
nios2          randconfig-2002-20261219    gcc-8.5.0
nios2          randconfig-2003-20261219    gcc-8.5.0
nios2          randconfig-2200-20261219    gcc-8.5.0  smatch
nios2         randconfig-r2300-20261219    gcc-8.5.0  sparse
openrisc                   allmodconfig    gcc-16.2.0
openrisc                    allnoconfig    gcc-16.2.0
openrisc                      defconfig    gcc-16.2.0
openrisc       randconfig-2000-20261219    gcc-11.5.0
openrisc       randconfig-2001-20261219    gcc-11.5.0
openrisc       randconfig-2002-20261219    gcc-11.5.0
openrisc       randconfig-2200-20261219    gcc-16.2.0 smatch
openrisc      randconfig-r2104-20261219    gcc-16.2.0 cocci
openrisc      randconfig-r2111-20261219    gcc-12.5.0 cocci
openrisc      randconfig-r2306-20261219    gcc-16.2.0 sparse
openrisc      randconfig-r2307-20261219    gcc-16.2.0 sparse
openrisc           simple_smp_defconfig    gcc-16.2.0
parisc                     allmodconfig    gcc-16.2.0
parisc                      allnoconfig    gcc-16.2.0
parisc                     allyesconfig    clang-24
parisc                        defconfig    gcc-16.2.0
parisc         randconfig-2000-20261219    gcc-15.3.0
parisc         randconfig-2001-20261219    gcc-15.3.0
parisc         randconfig-2002-20261219    clang-23
parisc         randconfig-2003-20261219    clang-23
parisc         randconfig-2200-20261219    gcc-15.3.0 smatch
parisc        randconfig-r2103-20261219    gcc-8.5.0  cocci
parisc        randconfig-r2105-20261219    gcc-16.2.0 cocci
parisc        randconfig-r2304-20261219    gcc-10.5.0 sparse
parisc64                      defconfig    gcc-16.2.0
powerpc                    allmodconfig    gcc-16.2.0
powerpc                     allnoconfig    gcc-16.2.0
powerpc                bamboo_defconfig    gcc-16.2.0
powerpc               mpc5200_defconfig    clang-24
powerpc            mpc866_ads_defconfig    clang-24
powerpc        randconfig-2000-20261219    clang-24
powerpc        randconfig-2001-20261219    clang-24
powerpc        randconfig-2002-20261219    clang-24
powerpc        randconfig-2003-20261219    clang-23
powerpc        randconfig-2004-20261219    clang-23
powerpc        randconfig-2200-20261219    clang-23   smatch
powerpc       randconfig-r2108-20261219    gcc-8.5.0  cocci
powerpc       randconfig-r2109-20261219    gcc-12.5.0 cocci
powerpc                  warp_defconfig    gcc-16.2.0
powerpc64      randconfig-2000-20261219    clang-24
powerpc64      randconfig-2001-20261219    clang-24
powerpc64      randconfig-2002-20261219    clang-24
powerpc64      randconfig-2003-20261219    clang-23
powerpc64      randconfig-2004-20261219    clang-23
powerpc64      randconfig-2200-20261219    clang-21   smatch
powerpc64     randconfig-r2105-20261219    gcc-8.5.0  cocci
riscv                      allmodconfig    clang-24
riscv                       allnoconfig    gcc-16.2.0
riscv                      allyesconfig    clang-24
riscv                         defconfig    gcc-16.2.0
riscv          randconfig-2000-20261219    gcc-16.2.0
riscv          randconfig-2001-20261219    gcc-16.2.0
riscv          randconfig-2002-20261219    gcc-16.2.0
riscv          randconfig-2003-20261219    gcc-16.2.0
riscv          randconfig-2004-20261219    gcc-16.2.0
riscv          randconfig-2005-20261219    gcc-16.2.0
riscv          randconfig-2006-20261219    gcc-16.2.0
riscv          randconfig-2007-20261219    gcc-16.2.0
riscv          randconfig-2200-20261219    gcc-12.5.0 smatch
riscv         randconfig-r2111-20261219    gcc-8.5.0  cocci
riscv         randconfig-r2300-20261219    gcc-10.5.0 sparse
riscv         randconfig-r2303-20261219    gcc-8.5.0  sparse
riscv         randconfig-r2306-20261219    gcc-16.2.0 sparse
riscv         randconfig-r2308-20261219    gcc-16.2.0 sparse
s390                       allmodconfig    clang-24
s390                        allnoconfig    gcc-16.2.0
s390                       allyesconfig    gcc-16.2.0
s390                          defconfig    gcc-16.2.0
s390           randconfig-2000-20261219    gcc-12.5.0
s390           randconfig-2001-20261219    gcc-12.5.0
s390           randconfig-2002-20261219    gcc-12.5.0
s390           randconfig-2003-20261219    gcc-12.5.0
s390           randconfig-2004-20261219    gcc-12.5.0
s390           randconfig-2005-20261219    gcc-12.5.0
s390           randconfig-2006-20261219    gcc-16.2.0
s390           randconfig-2007-20261219    gcc-16.2.0
s390           randconfig-2200-20261219    clang-17   smatch
s390          randconfig-r2100-20261219    gcc-16.2.0 cocci
s390          randconfig-r2100-20261219    gcc-8.5.0  cocci
s390          randconfig-r2311-20261219    gcc-16.2.0 sparse
sh                         allmodconfig    gcc-14
sh                          allnoconfig    gcc-16.2.0
sh                         allyesconfig    clang-24
sh                            defconfig    clang-24
sh          ecovec24-romimage_defconfig    gcc-16.2.0
sh                  edosk7705_defconfig    gcc-16.2.0
sh                    kfr2r09_defconfig    gcc-16.2.0
sh                    landisk_defconfig    gcc-16.2.0
sh             randconfig-2000-20261219    gcc-16.2.0
sh             randconfig-2001-20261219    gcc-16.2.0
sh             randconfig-2002-20261219    gcc-16.2.0
sh             randconfig-2003-20261219    gcc-16.2.0
sh             randconfig-2004-20261219    gcc-16.2.0
sh             randconfig-2005-20261219    gcc-16.2.0
sh             randconfig-2006-20261219    gcc-16.2.0
sh             randconfig-2007-20261219    gcc-16.2.0
sh             randconfig-2200-20261219    gcc-13.5.0 smatch
sh            randconfig-r2104-20261219    gcc-16.2.0 cocci
sh                     se7750_defconfig    clang-24
sh                     se7750_defconfig    gcc-16.2.0
sh                     se7780_defconfig    gcc-16.2.0
sparc                       allnoconfig    gcc-16.2.0
sparc                         defconfig    gcc-16.2.0
sparc          randconfig-2000-20261219    gcc-14
sparc          randconfig-2001-20261219    gcc-14
sparc          randconfig-2002-20261219    gcc-15.3.0
sparc          randconfig-2003-20261219    gcc-15.3.0
sparc          randconfig-2200-20261219    gcc-16.2.0 smatch
sparc         randconfig-r2102-20261219    gcc-16.2.0 cocci
sparc         randconfig-r2103-20261219    gcc-16.2.0 cocci
sparc         randconfig-r2105-20261219    gcc-16.2.0 cocci
sparc64                    allmodconfig    gcc-16.2.0
sparc64                       defconfig    clang-24
sparc64        randconfig-2000-20261219    gcc-14
sparc64        randconfig-2001-20261219    gcc-14
sparc64        randconfig-2002-20261219    gcc-15.3.0
sparc64        randconfig-2003-20261219    gcc-15.3.0
sparc64        randconfig-2200-20261219    clang-24   smatch
um                         allmodconfig    clang-24
um                          allnoconfig    gcc-16.2.0
um                         allyesconfig    gcc-14
um                            defconfig    clang-24
um                       i386_defconfig    clang-24
um             randconfig-2000-20261219    gcc-14
um             randconfig-2001-20261219    gcc-14
um             randconfig-2002-20261219    gcc-15.3.0
um             randconfig-2003-20261219    gcc-15.3.0
um             randconfig-2200-20261219    gcc-14     smatch
um                     x86_64_defconfig    clang-24
um                     x86_64_defconfig    clang-24
x86_64                     allmodconfig    gcc-14
x86_64                      allnoconfig    gcc-16.2.0
x86_64                     allyesconfig    gcc-14
x86_64                        defconfig    clang-24
x86_64                            kexec    gcc-14
x86_64         randconfig-2000-20261219    gcc-14
x86_64         randconfig-2001-20261219    gcc-14
x86_64         randconfig-2002-20261219    gcc-14
x86_64         randconfig-2003-20261219    gcc-14
x86_64         randconfig-2004-20261219    gcc-14
x86_64         randconfig-2005-20261219    gcc-14
x86_64         randconfig-2006-20261219    gcc-14
x86_64         randconfig-2007-20261219    gcc-14
x86_64         randconfig-2008-20261219    gcc-14
x86_64         randconfig-2009-20261219    gcc-14
x86_64         randconfig-2010-20261219    gcc-14
x86_64         randconfig-2011-20261219    gcc-14
x86_64         randconfig-2100-20261219    gcc-14     cocci
x86_64         randconfig-2101-20261219    gcc-14     cocci
x86_64         randconfig-2102-20261219    gcc-14     cocci
x86_64         randconfig-2103-20261219    gcc-14     cocci
x86_64         randconfig-2104-20261219    gcc-14     cocci
x86_64         randconfig-2105-20261219    gcc-14     cocci
x86_64         randconfig-2200-20261219    clang-23   smatch
x86_64         randconfig-2300-20261219    gcc-14     sparse
x86_64         randconfig-2301-20261219    gcc-14     sparse
x86_64         randconfig-2302-20261219    gcc-14     sparse
x86_64        randconfig-r2102-20261219    gcc-8.5.0  cocci
x86_64        randconfig-r2303-20261219    gcc-10.5.0 sparse
x86_64        randconfig-r2310-20261219    gcc-16.2.0 sparse
x86_64                         rhel-9.4    gcc-14
x86_64                     rhel-9.4-bpf    clang-23
x86_64                    rhel-9.4-func    gcc-14
x86_64              rhel-9.4-kselftests    gcc-14
x86_64                   rhel-9.4-kunit    clang-23
x86_64                     rhel-9.4-ltp    clang-23
x86_64                    rhel-9.4-rust    clang-23
xtensa                      allnoconfig    gcc-16.2.0
xtensa                     allyesconfig    gcc-16.2.0
xtensa         randconfig-2000-20261219    gcc-15.3.0
xtensa         randconfig-2001-20261219    gcc-15.3.0
xtensa         randconfig-2002-20261219    gcc-15.3.0
xtensa         randconfig-2003-20261219    gcc-15.3.0
xtensa         randconfig-2200-20261219    gcc-8.5.0  smatch
xtensa        randconfig-r2104-20261219    gcc-8.5.0  cocci
xtensa        randconfig-r2108-20261219    gcc-12.5.0 cocci
xtensa        randconfig-r2302-20261219    gcc-8.5.0  sparse
xtensa        randconfig-r2309-20261219    gcc-16.2.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
