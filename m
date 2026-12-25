Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798165729;
	b=tacmTSo0V3LEGQo1lDcmjI6XK0cgWCqXP0DhfKbqXvjMLxSFKZI3IWwzn9IIOwxe57MJ
	 Z6HfgFyM4EtNJyZGGku6ZrdYHBk1+CxTKGtPg8RXh8BAnyH50rr6kdcSMaLjnsPH8Jl3C
	 LdC+90WwFGuP5W/Mr5ybs27jy0UpaduX4t7RShSoHX1jj4q6QiS0T40rqh0KYkVS0riWb
	 RMSouink1+cz4EZWNdcG7pUflMVXtQTOoueKBODXzEe1+7+jBYljcgB2LXV8BAxMAbHaP
	 oFP0KhSr/k96ulfmkaKRMGTYXcqaJQF/ZAIdAuOgEAozEwl1DvyKpXyaJXb7Gorq+8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798165729;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=3pPyoPitmycAPHAR0IpiVDvvbgHH6Jymz2/nVKg9UHo=;
	b=mjSZ4xajOJEBC6ANJsbgt3SEPc8K7CzL6DnMHqyKdlMUKotOaDX6PGdZeXONYRJJBgwF
	 kJzmbm3AaZduvEX3rmUDWEJdyS8fGQiyzrhnSqtM1n6lgakc0XOE0sQm9uMeCFTPYev7H
	 U2FpwacTEey9zyV8wx6+0aatEB7htmCPigfNseBfmYvpzgLzfSAOixUhZFzfguPhMULLS
	 b8QI5aYQdB8Y30jvm2EdkUs+jT6GF+EG38nOFHyrUUr0eDfQrvPVkVe2JQsFU5D/KCCjS
	 sHMoFKKQpYqeU5VJZk5C0tNi9vJ6IQdB7DovRYf65OCZsoBeq3D3YSpBG8cME7ibYkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bavQcOEb;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B2F606A33D
	for <linux-pci@vger.kernel.org>; Fri, 25 Dec 2026 02:28:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02B2F606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bavQcOEb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798165727; x=1829701727;
  h=date:from:to:cc:subject:message-id;
  bh=3pPyoPitmycAPHAR0IpiVDvvbgHH6Jymz2/nVKg9UHo=;
  b=bavQcOEb1R9Pkk0u4qfBYCGxHtA4WJzY+zS/JefHW/yTfjKTqBl+YjAy
   kLodEVMqyIuKeoK6HrGOvVRHYty6Ukt7vjyj7CqJtHVMc2u8LfQqz/ATJ
   xvmZpafBzlPpotTavGqXLYDdryk9i6lo0pgGkdVUk8jigUlLTEq/1Unax
   lmm4/kZEix7lzY7w6qZTFJJnydT7Juzulsqkl+/rJXXcPeysUf8IGVS5a
   hD9YF8J6Pim7JQ8Uk+eNw6jEF34ixzfedmfWEErqxXxSD7FVJVAQuuUB0
   UGz/xpA+RPC4k2jBukDOEdSHFpK3i5xUZhyguInHmcHUYlK8dXvtOEJb3
   A==;
X-CSE-ConnectionGUID: ea4LPnccR9KjiQSH+Ir6nA==
X-CSE-MsgGUID: 21EwzH2zQGmJvUoJjm8WrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7259881"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7259881"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 18:28:46 -0800
X-CSE-ConnectionGUID: SplKU4OYQwGf4W2+ED6MKA==
X-CSE-MsgGUID: K0ceaashReCnesRugRUhFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19957548"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by fmviesa009.fm.intel.com with ESMTP; 24 Dec 2026 18:28:44 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgv2w-000000009KH-23xk;
	Fri, 25 Dec 2026 02:28:42 +0000
Date: Fri, 25 Dec 2026 10:28:37 +0800
From: kernel test robot <lkp@intel.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org
Subject: [pci:v7.5-merge] BUILD SUCCESS
 d236cb1ce2ab630a968dcae6bf07a90b497e9ac6
Message-ID: <20261225102837.kRsQbfcQ-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git v7.5-merge
branch HEAD: d236cb1ce2ab630a968dcae6bf07a90b497e9ac6  Merge tag 'tags/pci-v7.5-changes' into v7.5-merge

elapsed time: 1748m

configs tested: 444
configs skipped: 12

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                    allyesconfig    gcc-14
alpha                       defconfig    clang-22
alpha        randconfig-2000-20261224    gcc-10.5.0
alpha        randconfig-2001-20261224    gcc-10.5.0
alpha        randconfig-2200-20261224    gcc-10.5.0 smatch
alpha       randconfig-r2104-20261224    gcc-16.2.0 cocci
alpha       randconfig-r2111-20261224    clang-24   cocci
alpha       randconfig-r2111-20261224    gcc-8.5.0  cocci
alpha       randconfig-r2303-20261224    gcc-8.5.0  sparse
alpha       randconfig-r2311-20261224    gcc-8.5.0  sparse
arc                      allmodconfig    clang-24
arc                       allnoconfig    gcc-16.2.0
arc                  axs103_defconfig    gcc-16.2.0
arc                         defconfig    clang-22
arc             nsimosci_hs_defconfig    gcc-16.2.0
arc          randconfig-2000-20261224    gcc-8.5.0
arc          randconfig-2001-20261224    gcc-8.5.0
arc          randconfig-2002-20261224    gcc-8.5.0
arc          randconfig-2003-20261224    gcc-8.5.0
arc          randconfig-2004-20261224    gcc-8.5.0
arc          randconfig-2005-20261224    gcc-8.5.0
arc          randconfig-2006-20261224    clang-17
arc          randconfig-2006-20261225    clang-17
arc          randconfig-2007-20261224    clang-17
arc          randconfig-2007-20261225    clang-17
arc          randconfig-2200-20261224    gcc-14.4.0 smatch
arc          randconfig-2200-20261225    gcc-15.3.0 smatch
arc         randconfig-r2102-20261224    clang-24   cocci
arc         randconfig-r2301-20261224    gcc-13.5.0 sparse
arc         randconfig-r2309-20261224    clang-24   sparse
arm                       allnoconfig    gcc-16.2.0
arm                      allyesconfig    clang-24
arm                         defconfig    clang-22
arm               imx_v4_v5_defconfig    gcc-16.2.0
arm                mvebu_v5_defconfig    gcc-16.2.0
arm                  pxa168_defconfig    gcc-16.2.0
arm                  pxa910_defconfig    gcc-16.2.0
arm          randconfig-2000-20261224    gcc-8.5.0
arm          randconfig-2001-20261224    gcc-8.5.0
arm          randconfig-2002-20261224    gcc-8.5.0
arm          randconfig-2003-20261224    clang-17
arm          randconfig-2003-20261225    clang-17
arm          randconfig-2004-20261224    clang-17
arm          randconfig-2004-20261225    clang-17
arm          randconfig-2005-20261224    clang-17
arm          randconfig-2005-20261225    clang-17
arm          randconfig-2006-20261224    clang-17
arm          randconfig-2006-20261225    clang-17
arm          randconfig-2200-20261224    clang-17   smatch
arm          randconfig-2200-20261225    gcc-10.5.0 smatch
arm         randconfig-r2108-20261224    clang-19   cocci
arm         randconfig-r2109-20261224    gcc-8.5.0  cocci
arm         randconfig-r2301-20261224    gcc-16.2.0 sparse
arm         randconfig-r2309-20261224    gcc-14.4.0 sparse
arm                realview_defconfig    gcc-16.2.0
arm                 s3c6400_defconfig    gcc-16.2.0
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    clang-22
arm64        randconfig-2000-20261224    gcc-8.5.0
arm64        randconfig-2001-20261224    gcc-8.5.0
arm64        randconfig-2002-20261224    gcc-8.5.0
arm64        randconfig-2003-20261224    gcc-14.4.0
arm64        randconfig-2004-20261224    gcc-14.4.0
arm64        randconfig-2005-20261224    gcc-14.4.0
arm64        randconfig-2006-20261224    gcc-14.4.0
arm64        randconfig-2200-20261224    gcc-8.5.0  smatch
arm64       randconfig-r2100-20261224    gcc-8.5.0  cocci
csky                     allmodconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    clang-22
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261224    gcc-12.5.0
csky         randconfig-2000-20261225    gcc-8.5.0
csky         randconfig-2001-20261224    gcc-12.5.0
csky         randconfig-2001-20261225    gcc-8.5.0
csky         randconfig-2002-20261224    gcc-14.4.0
csky         randconfig-2003-20261224    gcc-14.4.0
csky         randconfig-2200-20261224    gcc-14.4.0 smatch
csky        randconfig-r2103-20261224    gcc-16.2.0 cocci
csky        randconfig-r2107-20261224    gcc-11.5.0 cocci
csky        randconfig-r2110-20261224    clang-24   cocci
csky        randconfig-r2110-20261224    gcc-11.5.0 cocci
csky        randconfig-r2304-20261224    gcc-16.2.0 sparse
csky        randconfig-r2307-20261224    gcc-14.4.0 sparse
hexagon                  allmodconfig    gcc-14
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261224    gcc-12.5.0
hexagon      randconfig-2000-20261225    gcc-8.5.0
hexagon      randconfig-2001-20261224    gcc-12.5.0
hexagon      randconfig-2001-20261225    gcc-8.5.0
hexagon      randconfig-2002-20261224    gcc-11.5.0
hexagon      randconfig-2003-20261224    gcc-11.5.0
hexagon      randconfig-2200-20261224    clang-24   smatch
hexagon      randconfig-2200-20261225    clang-21   smatch
hexagon     randconfig-r2100-20261224    clang-24   cocci
hexagon     randconfig-r2306-20261224    clang-24   sparse
i386                     allmodconfig    gcc-14
i386                      allnoconfig    gcc-16.2.0
i386                     allyesconfig    gcc-14
i386                        defconfig    clang-22
i386         randconfig-2000-20261224    gcc-14
i386         randconfig-2001-20261224    gcc-14
i386         randconfig-2002-20261224    gcc-14
i386         randconfig-2003-20261224    gcc-14
i386         randconfig-2004-20261224    gcc-14
i386         randconfig-2005-20261224    gcc-14
i386         randconfig-2006-20261224    clang-23
i386         randconfig-2007-20261224    clang-23
i386         randconfig-2008-20261224    clang-23
i386         randconfig-2009-20261224    clang-23
i386         randconfig-2010-20261224    clang-23
i386         randconfig-2011-20261224    clang-23
i386         randconfig-2012-20261224    clang-23
i386         randconfig-2100-20261224    clang-23   cocci
i386         randconfig-2101-20261224    clang-23   cocci
i386         randconfig-2102-20261224    clang-23   cocci
i386         randconfig-2103-20261224    clang-23   cocci
i386         randconfig-2104-20261224    clang-23   cocci
i386         randconfig-2105-20261224    clang-23   cocci
i386         randconfig-2200-20261224    gcc-14     smatch
i386         randconfig-2300-20261224    clang-23   sparse
i386         randconfig-2301-20261224    clang-23   sparse
i386         randconfig-2302-20261224    clang-23   sparse
i386        randconfig-r2106-20261224    clang-19   cocci
i386        randconfig-r2109-20261224    gcc-11.5.0 cocci
i386        randconfig-r2308-20261224    gcc-14.4.0 sparse
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    gcc-16.2.0
loongarch    randconfig-2000-20261224    gcc-12.5.0
loongarch    randconfig-2001-20261224    gcc-12.5.0
loongarch    randconfig-2002-20261224    gcc-11.5.0
loongarch    randconfig-2003-20261224    gcc-11.5.0
loongarch    randconfig-2200-20261224    clang-24   smatch
loongarch    randconfig-2200-20261225    gcc-16.2.0 smatch
loongarch   randconfig-r2106-20261224    clang-24   cocci
loongarch   randconfig-r2308-20261224    clang-24   sparse
loongarch   randconfig-r2309-20261224    clang-24   sparse
loongarch   randconfig-r2309-20261224    gcc-8.5.0  sparse
m68k                     allmodconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
m68k                     allyesconfig    clang-24
m68k                        defconfig    gcc-16.2.0
m68k                  hp300_defconfig    gcc-16.2.0
m68k                    q40_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261224    gcc-10.5.0
m68k         randconfig-2001-20261224    gcc-10.5.0
m68k         randconfig-2200-20261224    gcc-15.3.0 smatch
m68k         randconfig-2200-20261225    gcc-8.5.0  smatch
m68k        randconfig-r2107-20261224    gcc-8.5.0  cocci
m68k        randconfig-r2302-20261224    gcc-16.2.0 sparse
m68k        randconfig-r2307-20261224    clang-24   sparse
microblaze                allnoconfig    gcc-16.2.0
microblaze               allyesconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261224    gcc-10.5.0
microblaze   randconfig-2001-20261224    gcc-10.5.0
microblaze   randconfig-2200-20261224    gcc-14.4.0 smatch
microblaze   randconfig-2200-20261225    gcc-8.5.0  smatch
microblaze  randconfig-r2104-20261224    gcc-8.5.0  cocci
microblaze  randconfig-r2107-20261224    clang-19   cocci
mips                      allnoconfig    gcc-16.2.0
mips                     allyesconfig    gcc-16.2.0
mips             cu1830-neo_defconfig    gcc-16.2.0
mips          decstation_64_defconfig    clang-19
mips             decstation_defconfig    gcc-16.2.0
mips             eyeq6lplus_defconfig    gcc-16.2.0
mips              fuloong2e_defconfig    gcc-16.2.0
mips             loongson2k_defconfig    clang-19
mips         randconfig-2000-20261224    gcc-16.2.0
mips         randconfig-2001-20261224    gcc-16.2.0
mips         randconfig-2002-20261224    gcc-16.2.0
mips         randconfig-2200-20261224    gcc-12.5.0 smatch
mips         randconfig-2200-20261225    gcc-13.5.0 smatch
mips        randconfig-r2105-20261224    gcc-10.5.0 cocci
mips        randconfig-r2108-20261224    gcc-8.5.0  cocci
mips        randconfig-r2301-20261224    gcc-8.5.0  sparse
mips        randconfig-r2302-20261224    gcc-8.5.0  sparse
mips        randconfig-r2304-20261224    gcc-8.5.0  sparse
mips               rbtx49xx_defconfig    gcc-16.2.0
nios2                    allmodconfig    gcc-16.2.0
nios2                     allnoconfig    gcc-16.2.0
nios2                       defconfig    gcc-16.2.0
nios2        randconfig-2000-20261224    gcc-12.5.0
nios2        randconfig-2001-20261224    gcc-12.5.0
nios2        randconfig-2002-20261224    gcc-11.5.0
nios2        randconfig-2003-20261224    gcc-11.5.0
nios2        randconfig-2200-20261224    gcc-10.5.0 smatch
nios2        randconfig-2200-20261225    gcc-11.5.0 smatch
nios2       randconfig-r2101-20261224    gcc-8.5.0  cocci
nios2       randconfig-r2102-20261224    gcc-8.5.0  cocci
nios2       randconfig-r2105-20261224    clang-24   cocci
nios2       randconfig-r2302-20261224    gcc-13.5.0 sparse
nios2       randconfig-r2304-20261224    gcc-13.5.0 sparse
nios2       randconfig-r2307-20261224    gcc-8.5.0  sparse
nios2       randconfig-r2311-20261224    gcc-14.4.0 sparse
openrisc                 allmodconfig    gcc-16.2.0
openrisc                  allnoconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261224    gcc-16.2.0
openrisc     randconfig-2001-20261224    gcc-16.2.0
openrisc     randconfig-2002-20261224    gcc-16.2.0
openrisc     randconfig-2200-20261224    gcc-14.4.0 smatch
openrisc     randconfig-2200-20261225    gcc-15.3.0 smatch
openrisc    randconfig-r2102-20261224    gcc-10.5.0 cocci
openrisc    randconfig-r2106-20261224    gcc-11.5.0 cocci
openrisc    randconfig-r2108-20261224    clang-24   cocci
openrisc    randconfig-r2302-20261224    gcc-8.5.0  sparse
parisc                    allnoconfig    gcc-16.2.0
parisc                   allyesconfig    clang-24
parisc                      defconfig    gcc-16.2.0
parisc        generic-64bit_defconfig    gcc-16.2.0
parisc       randconfig-2000-20261224    gcc-12.5.0
parisc       randconfig-2001-20261224    gcc-12.5.0
parisc       randconfig-2002-20261224    clang-24
parisc       randconfig-2003-20261224    clang-24
parisc       randconfig-2200-20261224    gcc-12.5.0 smatch
parisc      randconfig-r2100-20261224    gcc-16.2.0 cocci
parisc      randconfig-r2300-20261224    gcc-13.5.0 sparse
parisc      randconfig-r2300-20261224    gcc-8.5.0  sparse
parisc      randconfig-r2303-20261224    gcc-13.5.0 sparse
parisc      randconfig-r2305-20261224    gcc-16.2.0 sparse
parisc      randconfig-r2306-20261224    clang-24   sparse
parisc      randconfig-r2311-20261224    clang-24   sparse
parisc64                    defconfig    gcc-16.2.0
powerpc                   allnoconfig    gcc-16.2.0
powerpc                icon_defconfig    gcc-16.2.0
powerpc         linkstation_defconfig    gcc-16.2.0
powerpc             mpc5200_defconfig    clang-19
powerpc         mpc8315_rdb_defconfig    gcc-16.2.0
powerpc         mpc834x_itx_defconfig    gcc-16.2.0
powerpc              pasemi_defconfig    clang-19
powerpc                 ps3_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261224    gcc-15.3.0
powerpc      randconfig-2001-20261224    gcc-15.3.0
powerpc      randconfig-2002-20261224    gcc-15.3.0
powerpc      randconfig-2003-20261224    clang-24
powerpc      randconfig-2004-20261224    clang-24
powerpc      randconfig-2200-20261224    gcc-15.3.0 smatch
powerpc      randconfig-2200-20261225    gcc-8.5.0  smatch
powerpc     randconfig-r2100-20261224    gcc-10.5.0 cocci
powerpc     randconfig-r2101-20261224    clang-24   cocci
powerpc     randconfig-r2106-20261224    clang-24   cocci
powerpc     randconfig-r2107-20261224    clang-24   cocci
powerpc     randconfig-r2304-20261224    gcc-8.5.0  sparse
powerpc     randconfig-r2306-20261224    gcc-8.5.0  sparse
powerpc     randconfig-r2307-20261224    clang-24   sparse
powerpc     randconfig-r2308-20261224    clang-17   sparse
powerpc     randconfig-r2310-20261224    clang-17   sparse
powerpc          storcenter_defconfig    gcc-16.2.0
powerpc             tqm8560_defconfig    gcc-16.2.0
powerpc                 wii_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261224    gcc-15.3.0
powerpc64    randconfig-2001-20261224    gcc-15.3.0
powerpc64    randconfig-2002-20261224    gcc-15.3.0
powerpc64    randconfig-2003-20261224    clang-24
powerpc64    randconfig-2004-20261224    clang-24
powerpc64    randconfig-2200-20261224    clang-24   smatch
powerpc64    randconfig-2200-20261225    gcc-16.2.0 smatch
powerpc64   randconfig-r2105-20261224    gcc-16.2.0 cocci
powerpc64   randconfig-r2109-20261224    clang-19   cocci
powerpc64   randconfig-r2110-20261224    clang-19   cocci
powerpc64   randconfig-r2306-20261224    clang-17   sparse
powerpc64   randconfig-r2310-20261224    clang-24   sparse
riscv                     allnoconfig    gcc-16.2.0
riscv                    allyesconfig    clang-24
riscv                       defconfig    gcc-16.2.0
riscv            nommu_k210_defconfig    clang-19
riscv        randconfig-2000-20261224    gcc-8.5.0
riscv        randconfig-2001-20261224    gcc-8.5.0
riscv        randconfig-2002-20261224    gcc-8.5.0
riscv        randconfig-2003-20261224    gcc-8.5.0
riscv        randconfig-2004-20261224    gcc-8.5.0
riscv        randconfig-2005-20261224    gcc-8.5.0
riscv        randconfig-2006-20261224    gcc-10.5.0
riscv        randconfig-2006-20261225    gcc-16.2.0
riscv        randconfig-2007-20261224    gcc-10.5.0
riscv        randconfig-2007-20261225    gcc-16.2.0
riscv        randconfig-2200-20261224    gcc-8.5.0  smatch
riscv        randconfig-2200-20261225    clang-17   smatch
riscv       randconfig-r2103-20261224    gcc-14     cocci
riscv       randconfig-r2104-20261224    gcc-10.5.0 cocci
riscv       randconfig-r2104-20261224    gcc-14     cocci
riscv       randconfig-r2109-20261224    clang-24   cocci
riscv       randconfig-r2300-20261224    gcc-8.5.0  sparse
riscv       randconfig-r2303-20261224    gcc-16.2.0 sparse
riscv       randconfig-r2303-20261224    gcc-8.5.0  sparse
s390                     allmodconfig    clang-24
s390                      allnoconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261224    gcc-8.5.0
s390         randconfig-2001-20261224    gcc-8.5.0
s390         randconfig-2002-20261224    gcc-8.5.0
s390         randconfig-2003-20261224    gcc-8.5.0
s390         randconfig-2004-20261224    gcc-8.5.0
s390         randconfig-2005-20261224    gcc-8.5.0
s390         randconfig-2006-20261224    gcc-10.5.0
s390         randconfig-2006-20261225    gcc-16.2.0
s390         randconfig-2007-20261224    gcc-10.5.0
s390         randconfig-2007-20261225    gcc-16.2.0
s390         randconfig-2200-20261224    gcc-11.5.0 smatch
s390         randconfig-2200-20261225    clang-21   smatch
s390        randconfig-r2102-20261224    gcc-14     cocci
s390        randconfig-r2103-20261224    gcc-10.5.0 cocci
s390        randconfig-r2110-20261224    clang-24   cocci
s390        randconfig-r2309-20261224    clang-17   sparse
s390        randconfig-r2311-20261224    clang-17   sparse
sh                       allmodconfig    gcc-14
sh                        allnoconfig    gcc-16.2.0
sh                       allyesconfig    clang-24
sh                          defconfig    clang-24
sh                 ecovec24_defconfig    gcc-16.2.0
sh           randconfig-2000-20261224    gcc-10.5.0
sh           randconfig-2000-20261225    gcc-11.5.0
sh           randconfig-2001-20261224    gcc-10.5.0
sh           randconfig-2001-20261225    gcc-11.5.0
sh           randconfig-2002-20261224    gcc-10.5.0
sh           randconfig-2002-20261225    gcc-11.5.0
sh           randconfig-2003-20261224    gcc-10.5.0
sh           randconfig-2003-20261225    gcc-11.5.0
sh           randconfig-2004-20261224    gcc-10.5.0
sh           randconfig-2004-20261225    gcc-11.5.0
sh           randconfig-2005-20261224    gcc-10.5.0
sh           randconfig-2005-20261225    gcc-11.5.0
sh           randconfig-2006-20261224    gcc-10.5.0
sh           randconfig-2006-20261225    gcc-16.2.0
sh           randconfig-2007-20261224    gcc-10.5.0
sh           randconfig-2007-20261225    gcc-16.2.0
sh           randconfig-2200-20261224    gcc-16.2.0 smatch
sh           randconfig-2200-20261225    gcc-16.2.0 smatch
sh          randconfig-r2101-20261224    gcc-10.5.0 cocci
sh          randconfig-r2101-20261224    gcc-14     cocci
sh          randconfig-r2102-20261224    gcc-16.2.0 cocci
sh          randconfig-r2105-20261224    gcc-8.5.0  cocci
sh          randconfig-r2108-20261224    clang-24   cocci
sh          randconfig-r2110-20261224    gcc-8.5.0  cocci
sh          randconfig-r2303-20261224    clang-20   sparse
sh          randconfig-r2304-20261224    clang-20   sparse
sh          randconfig-r2310-20261224    clang-24   sparse
sh                  rsk7269_defconfig    gcc-16.2.0
sh                   se7705_defconfig    gcc-16.2.0
sh                     shx3_defconfig    gcc-16.2.0
sparc                     allnoconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261224    clang-19
sparc        randconfig-2000-20261225    gcc-14
sparc        randconfig-2001-20261224    clang-19
sparc        randconfig-2001-20261225    gcc-14
sparc        randconfig-2002-20261224    gcc-16.2.0
sparc        randconfig-2003-20261224    gcc-16.2.0
sparc        randconfig-2200-20261224    gcc-8.5.0  smatch
sparc        randconfig-2200-20261225    gcc-15.3.0 smatch
sparc       randconfig-r2103-20261224    gcc-8.5.0  cocci
sparc       randconfig-r2105-20261224    gcc-14     cocci
sparc       randconfig-r2106-20261224    gcc-8.5.0  cocci
sparc       randconfig-r2300-20261224    gcc-16.2.0 sparse
sparc64                  allmodconfig    gcc-16.2.0
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261224    clang-19
sparc64      randconfig-2000-20261225    gcc-14
sparc64      randconfig-2001-20261224    clang-19
sparc64      randconfig-2001-20261225    gcc-14
sparc64      randconfig-2002-20261224    gcc-16.2.0
sparc64      randconfig-2003-20261224    gcc-16.2.0
sparc64      randconfig-2200-20261224    gcc-8.5.0  smatch
sparc64      randconfig-2200-20261225    clang-24   smatch
sparc64     randconfig-r2111-20261224    clang-24   cocci
sparc64     randconfig-r2300-20261224    clang-20   sparse
sparc64     randconfig-r2305-20261224    gcc-8.5.0  sparse
sparc64     randconfig-r2306-20261224    gcc-14.4.0 sparse
sparc64     randconfig-r2308-20261224    clang-24   sparse
sparc64     randconfig-r2310-20261224    gcc-8.5.0  sparse
um                        allnoconfig    gcc-16.2.0
um                          defconfig    clang-24
um                     i386_defconfig    clang-24
um           randconfig-2000-20261224    clang-19
um           randconfig-2000-20261225    gcc-14
um           randconfig-2001-20261224    clang-19
um           randconfig-2001-20261225    gcc-14
um           randconfig-2002-20261224    gcc-16.2.0
um           randconfig-2003-20261224    gcc-16.2.0
um           randconfig-2200-20261224    clang-23   smatch
um           randconfig-2200-20261225    clang-24   smatch
um          randconfig-r2100-20261224    gcc-14     cocci
um          randconfig-r2111-20261224    clang-19   cocci
um          randconfig-r2301-20261224    clang-20   sparse
um                   x86_64_defconfig    clang-24
x86_64                   alldefconfig    clang-19
x86_64                    allnoconfig    gcc-16.2.0
x86_64                      defconfig    clang-24
x86_64                          kexec    gcc-14
x86_64       randconfig-2000-20261224    gcc-14
x86_64       randconfig-2001-20261224    gcc-14
x86_64       randconfig-2002-20261224    gcc-14
x86_64       randconfig-2003-20261224    gcc-14
x86_64       randconfig-2004-20261224    gcc-14
x86_64       randconfig-2005-20261224    gcc-14
x86_64       randconfig-2006-20261224    clang-23
x86_64       randconfig-2007-20261224    clang-23
x86_64       randconfig-2008-20261224    clang-23
x86_64       randconfig-2009-20261224    clang-23
x86_64       randconfig-2010-20261224    clang-23
x86_64       randconfig-2011-20261224    clang-23
x86_64       randconfig-2100-20261224    gcc-14     cocci
x86_64       randconfig-2101-20261224    gcc-14     cocci
x86_64       randconfig-2102-20261224    gcc-14     cocci
x86_64       randconfig-2103-20261224    gcc-14     cocci
x86_64       randconfig-2104-20261224    gcc-14     cocci
x86_64       randconfig-2105-20261224    gcc-14     cocci
x86_64       randconfig-2200-20261224    gcc-12     smatch
x86_64       randconfig-2200-20261225    clang-23   smatch
x86_64       randconfig-2300-20261224    clang-23   sparse
x86_64       randconfig-2301-20261224    clang-23   sparse
x86_64       randconfig-2302-20261224    clang-23   sparse
x86_64      randconfig-r2101-20261224    gcc-16.2.0 cocci
x86_64      randconfig-r2103-20261224    clang-24   cocci
x86_64      randconfig-r2104-20261224    clang-24   cocci
x86_64      randconfig-r2108-20261224    gcc-11.5.0 cocci
x86_64      randconfig-r2109-20261224    clang-24   cocci
x86_64      randconfig-r2111-20261224    gcc-11.5.0 cocci
x86_64      randconfig-r2305-20261224    clang-20   sparse
x86_64      randconfig-r2305-20261224    gcc-13.5.0 sparse
x86_64      randconfig-r2307-20261224    clang-17   sparse
x86_64                       rhel-9.9    gcc-14
x86_64                   rhel-9.9-bpf    clang-23
x86_64                  rhel-9.9-func    gcc-14
x86_64            rhel-9.9-kselftests    gcc-14
x86_64                 rhel-9.9-kunit    clang-23
x86_64                   rhel-9.9-ltp    clang-23
x86_64                  rhel-9.9-rust    clang-23
xtensa                    allnoconfig    gcc-16.2.0
xtensa                   allyesconfig    gcc-16.2.0
xtensa       randconfig-2000-20261224    gcc-12.5.0
xtensa       randconfig-2000-20261225    gcc-8.5.0
xtensa       randconfig-2001-20261224    gcc-12.5.0
xtensa       randconfig-2001-20261225    gcc-8.5.0
xtensa       randconfig-2002-20261224    gcc-16.2.0
xtensa       randconfig-2003-20261224    gcc-16.2.0
xtensa       randconfig-2200-20261224    gcc-16.2.0 smatch
xtensa      randconfig-r2301-20261224    gcc-8.5.0  sparse
xtensa      randconfig-r2305-20261224    gcc-8.5.0  sparse
xtensa      randconfig-r2308-20261224    gcc-8.5.0  sparse
xtensa      randconfig-r2310-20261224    gcc-14.4.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
