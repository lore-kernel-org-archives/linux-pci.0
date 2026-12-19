Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696060;
	b=sV09f9jqgyDdeHbBYTnEShRWixrfHer9O9jKUVoRSQctAg3PLhwdUmHndqAsOi0mpOXj
	 uw1fwHXPXL72wyvTjiltQQnfMSOu3SnUvzFyCWCCF+rZ1PyM1eNpvrHy3v2NwYs2sg83M
	 U7eQ+Ex+JXz595lEZ/zTLJcijKotLT/YopalFbAh8rrys8MAdaHiT5AYlHa2r1zBEA5gy
	 ETUPVW+tLs9XvS0ggikVxKZ/Jj0dFX6HkrZdU2sh8kzyK+eqciRQyfIjCm6/c2SCqj8JA
	 2/XETL7gW70UWsJEyqNdVhlmtQLaBF0rt0UZUsVhPKKwlQxtasLpqqggA6g26E7sfWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696060;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=jCIQ748YfB0A64AJlrZfw4xx2/bmfnK2wAYdd1bAaVg=;
	b=ipGM7uT7ZvW+B3HZcISwCZ6FkVYFpFgqIGr1atkrFoqCZluAWEhmt0pHS31qV/v08kP+
	 gjNLEKWSImVNo0uGQJOfdF5wcoLsrPI3oyLTmZ5SF9pEUR5CXv648eAQdGqZI2LZEeBUq
	 LTqnk/hboYnd+8HTS+3XUnQs+j5kf0IaikRNfV2/Av6ET40oMP67ZEHAPu44LGJzIlqeM
	 UEKe8l2L/+Ly85TpXOrhG+i0Q/lS2e0RZZ5tAMI0vh/RDs4vy2UXiHUlM9eG0NkNxDWUh
	 xgqq/8eDxOZMKUkmh1dHuXoXlpi325qczuuD1miPC6H/HcVXFPbhvR9KG+K3wL8aakQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j4L21e3C;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFEBA606A32F
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 16:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFEBA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j4L21e3C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797696060; x=1829232060;
  h=date:from:to:cc:subject:message-id;
  bh=jCIQ748YfB0A64AJlrZfw4xx2/bmfnK2wAYdd1bAaVg=;
  b=j4L21e3CrY0J6iSxJGbDiWXec881alqhnzHLXE0OoWAyBxY9sBeHA5zR
   Xqfyk6tPQlcN5iuvUn/ZnkFut9cYtF8Rnw/RRGwR9FkQclWrIZx/i7kNv
   mq6CReGRY1JGvD+rkOvXrasR2yxtBOfi/deQptlxyhcNi3XQ0d7GPlaFw
   dal2buX8T7Lr3FyQSSldyh5vtwpSvVIabBwF2GDUUlIhtSqMvYxUwf2Ew
   /EREybtTLsk0muRGjuboe3znDfRGtAjAbOtv2/xCxVkA98oEGVTfVqtCI
   21LPn+1zzmB4hRoNXLmK3AfKb7Np6fezZRDCAOUAG1qMSljYlbyqrU3GK
   w==;
X-CSE-ConnectionGUID: hde51gUPQA+0+BE/4FZ7fg==
X-CSE-MsgGUID: qhe+0seVTZmWnhyb/4SXXw==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6757982"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6757982"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 08:00:59 -0800
X-CSE-ConnectionGUID: lkpmwIg1RBKZP71Z320sKw==
X-CSE-MsgGUID: SB7R4xUdT/WCTEOWFz9iLQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18304211"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa004.fm.intel.com with ESMTP; 19 Dec 2026 08:00:58 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xewrf-00000000TVh-2EmU;
	Sat, 19 Dec 2026 16:00:55 +0000
Date: Sun, 20 Dec 2026 00:00:16 +0800
From: kernel test robot <lkp@intel.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
Subject: [pci:controller:dwc] BUILD SUCCESS
 ea1523b95aef84076fcd674a6254cfa2626ba1fe
Message-ID: <20261220000016.cQmCGTQN-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git controller/dwc
branch HEAD: ea1523b95aef84076fcd674a6254cfa2626ba1fe  PCI: dwc: Synchronise in-flight MSI handlers after clearing chained handlers

elapsed time: 2936m

configs tested: 233
configs skipped: 3

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261217    gcc-8.5.0
alpha        randconfig-2001-20261217    gcc-8.5.0
alpha        randconfig-2200-20261217    gcc-15.3.0 smatch
alpha       randconfig-r2108-20261217    gcc-8.5.0  cocci
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261217    gcc-11.5.0
arc          randconfig-2001-20261217    gcc-11.5.0
arc          randconfig-2002-20261217    gcc-11.5.0
arc          randconfig-2003-20261217    gcc-11.5.0
arc          randconfig-2004-20261217    gcc-11.5.0
arc          randconfig-2005-20261217    gcc-11.5.0
arc          randconfig-2006-20261217    clang-24
arc          randconfig-2007-20261217    clang-24
arc          randconfig-2200-20261217    gcc-8.5.0  smatch
arc         randconfig-r2306-20261217    gcc-12.5.0 sparse
arm                         defconfig    gcc-16.2.0
arm                    hisi_defconfig    clang-24
arm          randconfig-2000-20261217    clang-17
arm          randconfig-2001-20261217    clang-17
arm          randconfig-2002-20261217    clang-17
arm          randconfig-2003-20261217    clang-24
arm          randconfig-2004-20261217    clang-24
arm          randconfig-2005-20261217    clang-24
arm          randconfig-2006-20261217    clang-24
arm          randconfig-2200-20261217    gcc-13.5.0 smatch
arm                 wpcm450_defconfig    clang-24
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261217    clang-17
arm64        randconfig-2001-20261217    clang-17
arm64        randconfig-2002-20261217    clang-17
arm64        randconfig-2003-20261217    gcc-16.2.0
arm64        randconfig-2004-20261217    gcc-16.2.0
arm64        randconfig-2005-20261217    gcc-16.2.0
arm64        randconfig-2006-20261217    gcc-16.2.0
arm64        randconfig-2200-20261217    gcc-12.5.0 smatch
arm64       randconfig-r2103-20261217    clang-17   cocci
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261217    gcc-13.5.0
csky         randconfig-2001-20261217    gcc-13.5.0
csky         randconfig-2002-20261217    gcc-16.2.0
csky         randconfig-2003-20261217    gcc-16.2.0
csky         randconfig-2200-20261217    gcc-11.5.0 smatch
csky        randconfig-r2101-20261217    clang-17   cocci
csky        randconfig-r2307-20261217    gcc-12.5.0 sparse
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261217    gcc-13.5.0
hexagon      randconfig-2001-20261217    gcc-13.5.0
hexagon      randconfig-2002-20261217    clang-24
hexagon      randconfig-2003-20261217    clang-24
hexagon      randconfig-2200-20261217    clang-24   smatch
hexagon     randconfig-r2107-20261217    gcc-8.5.0  cocci
hexagon     randconfig-r2109-20261217    gcc-8.5.0  cocci
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261217    gcc-14
i386         randconfig-2001-20261217    gcc-14
i386         randconfig-2002-20261217    gcc-14
i386         randconfig-2003-20261217    gcc-14
i386         randconfig-2004-20261217    gcc-14
i386         randconfig-2005-20261217    gcc-14
i386         randconfig-2006-20261217    gcc-14
i386         randconfig-2007-20261217    gcc-14
i386         randconfig-2008-20261217    gcc-14
i386         randconfig-2009-20261217    gcc-14
i386         randconfig-2010-20261217    gcc-14
i386         randconfig-2011-20261217    gcc-14
i386         randconfig-2012-20261217    gcc-14
i386         randconfig-2100-20261217    gcc-14     cocci
i386         randconfig-2101-20261217    gcc-14     cocci
i386         randconfig-2102-20261217    gcc-14     cocci
i386         randconfig-2103-20261217    gcc-14     cocci
i386         randconfig-2104-20261217    gcc-14     cocci
i386         randconfig-2105-20261217    gcc-14     cocci
i386         randconfig-2200-20261217    gcc-14     smatch
i386         randconfig-2300-20261217    gcc-14     sparse
i386         randconfig-2301-20261217    gcc-14     sparse
i386         randconfig-2302-20261217    gcc-14     sparse
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261217    gcc-8.5.0
loongarch    randconfig-2001-20261217    gcc-8.5.0
loongarch    randconfig-2002-20261217    clang-24
loongarch    randconfig-2003-20261217    clang-24
loongarch    randconfig-2200-20261217    gcc-16.2.0 smatch
loongarch   randconfig-r2302-20261217    clang-24   sparse
m68k                        defconfig    clang-22
m68k         randconfig-2000-20261217    gcc-8.5.0
m68k         randconfig-2001-20261217    gcc-8.5.0
m68k         randconfig-2200-20261217    gcc-10.5.0 smatch
microblaze                  defconfig    clang-22
microblaze   randconfig-2000-20261217    gcc-8.5.0
microblaze   randconfig-2001-20261217    gcc-8.5.0
microblaze   randconfig-2200-20261217    gcc-15.3.0 smatch
microblaze  randconfig-r2300-20261217    clang-24   sparse
mips                 cobalt_defconfig    clang-24
mips         randconfig-2000-20261217    gcc-9.5.0
mips         randconfig-2001-20261217    gcc-9.5.0
mips         randconfig-2002-20261217    gcc-9.5.0
mips         randconfig-2200-20261217    clang-24   smatch
mips        randconfig-r2100-20261217    clang-17   cocci
mips        randconfig-r2111-20261217    gcc-8.5.0  cocci
mips        randconfig-r2305-20261217    clang-24   sparse
mips                   xway_defconfig    clang-24
nios2                       defconfig    clang-22
nios2        randconfig-2000-20261217    gcc-8.5.0
nios2        randconfig-2001-20261217    gcc-8.5.0
nios2        randconfig-2002-20261217    clang-24
nios2        randconfig-2003-20261217    clang-24
nios2        randconfig-2200-20261217    gcc-8.5.0  smatch
nios2       randconfig-r2104-20261217    clang-17   cocci
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261217    gcc-9.5.0
openrisc     randconfig-2001-20261217    gcc-9.5.0
openrisc     randconfig-2002-20261217    gcc-9.5.0
openrisc     randconfig-2200-20261217    gcc-15.3.0 smatch
openrisc    randconfig-r2303-20261217    clang-24   sparse
openrisc    randconfig-r2309-20261217    gcc-12.5.0 sparse
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261217    gcc-8.5.0
parisc       randconfig-2001-20261217    gcc-8.5.0
parisc       randconfig-2002-20261217    clang-24
parisc       randconfig-2003-20261217    clang-24
parisc       randconfig-2200-20261217    gcc-13.5.0 smatch
parisc      randconfig-r2304-20261217    clang-24   sparse
parisc64                    defconfig    clang-22
powerpc                fsp2_defconfig    clang-24
powerpc         mpc836x_rdk_defconfig    clang-24
powerpc      randconfig-2000-20261217    clang-17
powerpc      randconfig-2001-20261217    clang-17
powerpc      randconfig-2002-20261217    clang-17
powerpc      randconfig-2003-20261217    clang-24
powerpc      randconfig-2004-20261217    clang-24
powerpc      randconfig-2200-20261217    clang-21   smatch
powerpc     randconfig-r2106-20261217    gcc-8.5.0  cocci
powerpc     randconfig-r2308-20261217    gcc-12.5.0 sparse
powerpc     randconfig-r2310-20261217    gcc-12.5.0 sparse
powerpc64    randconfig-2000-20261217    clang-17
powerpc64    randconfig-2001-20261217    clang-17
powerpc64    randconfig-2002-20261217    clang-17
powerpc64    randconfig-2003-20261217    clang-24
powerpc64    randconfig-2004-20261217    clang-24
powerpc64    randconfig-2200-20261217    clang-17   smatch
powerpc64   randconfig-r2105-20261217    clang-17   cocci
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261217    gcc-8.5.0
riscv        randconfig-2001-20261217    gcc-8.5.0
riscv        randconfig-2002-20261217    gcc-8.5.0
riscv        randconfig-2003-20261217    gcc-8.5.0
riscv        randconfig-2004-20261217    gcc-8.5.0
riscv        randconfig-2005-20261217    gcc-8.5.0
riscv        randconfig-2006-20261217    clang-21
riscv        randconfig-2007-20261217    clang-21
riscv        randconfig-2200-20261217    clang-21   smatch
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261217    gcc-8.5.0
s390         randconfig-2001-20261217    gcc-8.5.0
s390         randconfig-2002-20261217    gcc-8.5.0
s390         randconfig-2003-20261217    gcc-8.5.0
s390         randconfig-2004-20261217    gcc-8.5.0
s390         randconfig-2005-20261217    gcc-8.5.0
s390         randconfig-2006-20261217    clang-21
s390         randconfig-2007-20261217    clang-21
s390         randconfig-2200-20261217    gcc-10.5.0 smatch
sh                 ap325rxa_defconfig    clang-24
sh                          defconfig    gcc-14
sh           randconfig-2000-20261217    gcc-9.5.0
sh           randconfig-2001-20261217    gcc-9.5.0
sh           randconfig-2002-20261217    gcc-9.5.0
sh           randconfig-2003-20261217    gcc-9.5.0
sh           randconfig-2004-20261217    gcc-9.5.0
sh           randconfig-2005-20261217    gcc-9.5.0
sh           randconfig-2006-20261217    clang-21
sh           randconfig-2007-20261217    clang-21
sh           randconfig-2200-20261217    gcc-16.2.0 smatch
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261217    clang-24
sparc        randconfig-2001-20261217    clang-24
sparc        randconfig-2002-20261217    gcc-14
sparc        randconfig-2003-20261217    gcc-14
sparc        randconfig-2200-20261217    gcc-11.5.0 smatch
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261217    clang-24
sparc64      randconfig-2001-20261217    clang-24
sparc64      randconfig-2002-20261217    gcc-14
sparc64      randconfig-2003-20261217    gcc-14
sparc64      randconfig-2200-20261217    gcc-14.4.0 smatch
sparc64     randconfig-r2301-20261217    clang-24   sparse
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261217    clang-24
um           randconfig-2001-20261217    clang-24
um           randconfig-2002-20261217    gcc-14
um           randconfig-2003-20261217    gcc-14
um           randconfig-2200-20261217    gcc-14     smatch
um          randconfig-r2102-20261217    clang-17   cocci
um          randconfig-r2110-20261217    gcc-8.5.0  cocci
um                   x86_64_defconfig    gcc-14
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261217    clang-23
x86_64       randconfig-2001-20261217    clang-23
x86_64       randconfig-2002-20261217    clang-23
x86_64       randconfig-2003-20261217    clang-23
x86_64       randconfig-2004-20261217    clang-23
x86_64       randconfig-2005-20261217    clang-23
x86_64       randconfig-2006-20261217    gcc-14
x86_64       randconfig-2007-20261217    gcc-14
x86_64       randconfig-2008-20261217    gcc-14
x86_64       randconfig-2009-20261217    gcc-14
x86_64       randconfig-2010-20261217    gcc-14
x86_64       randconfig-2011-20261217    gcc-14
x86_64       randconfig-2100-20261217    gcc-12     cocci
x86_64       randconfig-2101-20261217    gcc-12     cocci
x86_64       randconfig-2102-20261217    gcc-12     cocci
x86_64       randconfig-2103-20261217    gcc-12     cocci
x86_64       randconfig-2104-20261217    gcc-12     cocci
x86_64       randconfig-2105-20261217    gcc-12     cocci
x86_64       randconfig-2200-20261217    clang-23   smatch
x86_64       randconfig-2300-20261217    gcc-14     sparse
x86_64       randconfig-2301-20261217    gcc-14     sparse
x86_64       randconfig-2302-20261217    gcc-14     sparse
x86_64      randconfig-r2311-20261217    gcc-12.5.0 sparse
x86_64                       rhel-9.4    clang-23
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    clang-23
x86_64            rhel-9.4-kselftests    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa       randconfig-2000-20261217    gcc-13.5.0
xtensa       randconfig-2001-20261217    gcc-13.5.0
xtensa       randconfig-2002-20261217    gcc-14
xtensa       randconfig-2003-20261217    gcc-14
xtensa       randconfig-2200-20261217    gcc-13.5.0 smatch

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
