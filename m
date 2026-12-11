Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006917;
	b=Y9aGQaZE/tFlzGKRWkdCWm3Vilx4LYfhfMdR9NzVb7ccyY9TxZ4FDJdvtMLGnUXk0ENF
	 ZLMVZbD0LvXXdSEHsOcnJ+U61fZL/EBIFEG2WtZ2COb2tGnxH51d6zapgp2SzlWoPRlPr
	 /pK5iNVqJO0bKKwed/rgRNl4sWyIXydW7HqDCBnaNBhYB50JKvE6yiJOHd9rGUxpJEI7p
	 LN7FMpf7cqztL5OSME55WSIY+ffVQCG7fbVX8luwmALkD5OVd3QnFPNS45DTyW2N4WNbg
	 t71LoaqCYvfvesjIGzz0BekwfBWPe/gzgQ+32x+QAXr10Z+TUs2tAh17ECw5aInzYDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006917;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=m6kJXabciytVglhLqZ/MSo/9ZPlv453YQ4LAPhBFKEo=;
	b=Utkz06HT949CvLnt6pSuuCSOOUAtznD58xhaGyJcbvp0L13EuCIV9C/v99U8zLWxuVBv
	 sOSO4aLvsHCrBWI13nwEorNdokVzuVWvBrpciGD0bCzs3twtaHM1Z4HxFz5kKOR8bPzys
	 Cvt2kVvAt4bvAqbCoG3qnM54I0JqUjFmxM75ELERriBsgB+YSlfhYPjFEpJ+RU177glEp
	 XqM32MkIrUr5KfGDW2ilq0CZ3wuBjQJo5KfqfUD8egJ9JG6zMv09VnL2OFUqIftkF7YRW
	 L1zFyUpBKDj0MI4My2hsy0fjk7oNCC6VoeGdyIYlbBnP40QEhzE6+dYrLIcrkeJACFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mNReBrRG;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D585606A31D
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 16:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D585606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mNReBrRG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797006916; x=1828542916;
  h=date:from:to:cc:subject:message-id;
  bh=m6kJXabciytVglhLqZ/MSo/9ZPlv453YQ4LAPhBFKEo=;
  b=mNReBrRGwQBSt1S1FOeOE/5JEjgTTMBq+372ve6IINfSD8UniQ1f6/+B
   /KyxvUt5qNuO3YgW6EGJTjlFnV5JhihZnSSCCaC9vFnE+XZABMzAMMdif
   ryN0TnQE4ntzSyRzCzdRmhg7m71B+NZMugLOzsDmTI9zXRZzNtIlWxBb2
   /vUuY0leoxx1I3L2cokFA410oOcrIORhPRrWTEU2vP7ozwFD9caFKbTLv
   +tHKdJIFnfyWkLX8NFplaUqIpJY2hx4Hq8kR67h0TyQ0xfK24DLJz91IX
   pE0my5FYtyrX9AR9Qnbmv1X85+tKKalVfqCB5eRhWUwskt8gJYvvBflc8
   w==;
X-CSE-ConnectionGUID: g3WeV6fhRRWDqqKeMhhkpQ==
X-CSE-MsgGUID: zxfDLbydR0eBRgcNlhv6kg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6049560"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6049560"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:35:16 -0800
X-CSE-ConnectionGUID: 2e0hXlP4SCmN9EyecY/OpQ==
X-CSE-MsgGUID: 069Y6SotQlu+9gfTePkBrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15671127"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 11 Dec 2026 08:35:14 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xc3aS-00000000AAZ-1Dyi;
	Fri, 11 Dec 2026 16:35:12 +0000
Date: Sat, 12 Dec 2026 00:34:54 +0800
From: kernel test robot <lkp@intel.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org
Subject: [pci:aer] BUILD SUCCESS
 a8ef41db75c4c66a625ff146418339be9bc24f35
Message-ID: <20261212003454.tebjElUP-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git aer
branch HEAD: a8ef41db75c4c66a625ff146418339be9bc24f35  Documentation: PCI: Document aer_inject's aer_mask_override parameter

elapsed time: 1351m

configs tested: 732
configs skipped: 34

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                      alldefconfig    gcc-16.2.0
alpha                       allnoconfig    gcc-16.2.0
alpha                      allyesconfig    gcc-16.2.0
alpha                         defconfig    gcc-16.2.0
alpha          randconfig-2000-20261210    gcc-12.5.0
alpha          randconfig-2000-20261211    gcc-8.5.0
alpha          randconfig-2001-20261210    gcc-12.5.0
alpha          randconfig-2001-20261211    gcc-8.5.0
alpha          randconfig-2200-20261210    gcc-16.2.0 smatch
alpha          randconfig-2200-20261211    gcc-8.5.0  smatch
alpha         randconfig-r2100-20261210    gcc-9.5.0  cocci
alpha         randconfig-r2102-20261211    clang-24   cocci
alpha         randconfig-r2106-20261210    gcc-12.5.0 cocci
alpha         randconfig-r2108-20261211    gcc-8.5.0  cocci
alpha         randconfig-r2110-20261210    gcc-8.5.0  cocci
alpha         randconfig-r2300-20261211    gcc-12.5.0 sparse
alpha         randconfig-r2302-20261211    gcc-11.5.0 sparse
alpha         randconfig-r2302-20261211    gcc-8.5.0  sparse
alpha         randconfig-r2304-20261211    gcc-13.5.0 sparse
alpha         randconfig-r2310-20261210    gcc-15.3.0 sparse
arc                        alldefconfig    gcc-16.2.0
arc                        allmodconfig    clang-24
arc                        allmodconfig    gcc-16.2.0
arc                         allnoconfig    gcc-16.2.0
arc                        allyesconfig    gcc-16.2.0
arc                    axs101_defconfig    gcc-16.2.0
arc                    axs103_defconfig    gcc-16.2.0
arc                axs103_smp_defconfig    gcc-16.2.0
arc                           defconfig    gcc-16.2.0
arc               haps_hs_smp_defconfig    gcc-16.2.0
arc            randconfig-2000-20261210    gcc-16.2.0
arc            randconfig-2000-20261211    gcc-8.5.0
arc            randconfig-2001-20261210    gcc-16.2.0
arc            randconfig-2001-20261211    gcc-8.5.0
arc            randconfig-2002-20261210    gcc-16.2.0
arc            randconfig-2002-20261211    gcc-8.5.0
arc            randconfig-2003-20261210    gcc-16.2.0
arc            randconfig-2003-20261211    gcc-8.5.0
arc            randconfig-2004-20261210    gcc-16.2.0
arc            randconfig-2004-20261211    gcc-8.5.0
arc            randconfig-2005-20261210    gcc-16.2.0
arc            randconfig-2005-20261211    gcc-8.5.0
arc            randconfig-2006-20261210    gcc-16.2.0
arc            randconfig-2006-20261211    clang-19
arc            randconfig-2007-20261210    gcc-16.2.0
arc            randconfig-2007-20261211    clang-19
arc            randconfig-2200-20261210    gcc-12.5.0 smatch
arc            randconfig-2200-20261211    gcc-9.5.0  smatch
arc           randconfig-r2100-20261211    clang-24   cocci
arc           randconfig-r2105-20261211    gcc-9.5.0  cocci
arc           randconfig-r2302-20261211    gcc-13.5.0 sparse
arc           randconfig-r2303-20261210    gcc-12     sparse
arm                         allnoconfig    gcc-16.2.0
arm                        allyesconfig    clang-24
arm                   at91_dt_defconfig    clang-17
arm               davinci_all_defconfig    clang-24
arm                           defconfig    gcc-16.2.0
arm                  keystone_defconfig    gcc-16.2.0
arm                  mvebu_v5_defconfig    clang-24
arm                    pxa3xx_defconfig    gcc-16.2.0
arm                    pxa910_defconfig    clang-24
arm            randconfig-2000-20261210    clang-24
arm            randconfig-2000-20261211    clang-21
arm            randconfig-2000-20261211    clang-24
arm            randconfig-2001-20261210    clang-24
arm            randconfig-2001-20261211    clang-21
arm            randconfig-2001-20261211    clang-24
arm            randconfig-2002-20261210    clang-24
arm            randconfig-2002-20261211    clang-21
arm            randconfig-2002-20261211    clang-24
arm            randconfig-2003-20261210    gcc-16.2.0
arm            randconfig-2003-20261211    clang-19
arm            randconfig-2004-20261210    gcc-16.2.0
arm            randconfig-2004-20261211    clang-19
arm            randconfig-2005-20261210    gcc-16.2.0
arm            randconfig-2005-20261211    clang-19
arm            randconfig-2006-20261210    gcc-16.2.0
arm            randconfig-2006-20261211    clang-19
arm            randconfig-2200-20261210    gcc-14.4.0 smatch
arm            randconfig-2200-20261211    gcc-8.5.0  smatch
arm           randconfig-r2102-20261210    gcc-9.5.0  cocci
arm           randconfig-r2103-20261211    gcc-15.3.0 cocci
arm           randconfig-r2106-20261210    clang-20   cocci
arm           randconfig-r2106-20261211    gcc-15.3.0 cocci
arm           randconfig-r2300-20261211    gcc-11.5.0 sparse
arm           randconfig-r2307-20261211    clang-17   sparse
arm                  shmobile_defconfig    clang-24
arm                 spear13xx_defconfig    gcc-16.2.0
arm                  spear3xx_defconfig    gcc-16.2.0
arm                  spear6xx_defconfig    gcc-16.2.0
arm                 versatile_defconfig    gcc-16.2.0
arm64                       allnoconfig    gcc-16.2.0
arm64                         defconfig    gcc-16.2.0
arm64                         defconfig    gcc-16.2.0
arm64          randconfig-2000-20261210    clang-24
arm64          randconfig-2000-20261211    clang-21
arm64          randconfig-2000-20261211    clang-24
arm64          randconfig-2001-20261210    clang-24
arm64          randconfig-2001-20261211    clang-21
arm64          randconfig-2001-20261211    clang-24
arm64          randconfig-2002-20261210    clang-24
arm64          randconfig-2002-20261211    clang-21
arm64          randconfig-2002-20261211    clang-24
arm64          randconfig-2003-20261210    gcc-16.2.0
arm64          randconfig-2003-20261211    gcc-9.5.0
arm64          randconfig-2004-20261210    gcc-16.2.0
arm64          randconfig-2004-20261211    gcc-9.5.0
arm64          randconfig-2005-20261210    gcc-16.2.0
arm64          randconfig-2005-20261211    gcc-9.5.0
arm64          randconfig-2006-20261210    gcc-16.2.0
arm64          randconfig-2006-20261211    gcc-9.5.0
arm64          randconfig-2200-20261210    gcc-8.5.0  smatch
arm64         randconfig-r2100-20261210    gcc-9.5.0  cocci
arm64         randconfig-r2103-20261211    clang-24   cocci
arm64         randconfig-r2104-20261210    clang-18   cocci
arm64         randconfig-r2105-20261210    clang-18   cocci
arm64         randconfig-r2106-20261211    clang-17   cocci
arm64         randconfig-r2111-20261210    gcc-12.5.0 cocci
arm64         randconfig-r2301-20261211    gcc-11.5.0 sparse
arm64         randconfig-r2303-20261211    gcc-16.2.0 sparse
arm64         randconfig-r2305-20261211    gcc-16.2.0 sparse
arm64         randconfig-r2306-20261211    gcc-10.5.0 sparse
arm64         randconfig-r2311-20261210    gcc-10.5.0 sparse
csky                       allmodconfig    gcc-16.2.0
csky                        allnoconfig    gcc-16.2.0
csky                          defconfig    gcc-16.2.0
csky           randconfig-2000-20261210    gcc-16.2.0
csky           randconfig-2000-20261211    gcc-11.5.0
csky           randconfig-2001-20261210    gcc-16.2.0
csky           randconfig-2001-20261211    gcc-11.5.0
csky           randconfig-2002-20261210    gcc-16.2.0
csky           randconfig-2002-20261211    gcc-9.5.0
csky           randconfig-2003-20261210    gcc-16.2.0
csky           randconfig-2003-20261211    gcc-9.5.0
csky           randconfig-2200-20261210    gcc-16.2.0 smatch
csky           randconfig-2200-20261211    gcc-9.5.0  smatch
csky          randconfig-r2102-20261211    gcc-15.3.0 cocci
hexagon                    allmodconfig    gcc-16.2.0
hexagon                     allnoconfig    gcc-16.2.0
hexagon                       defconfig    gcc-16.2.0
hexagon        randconfig-2000-20261210    gcc-16.2.0
hexagon        randconfig-2000-20261211    gcc-11.5.0
hexagon        randconfig-2001-20261210    gcc-16.2.0
hexagon        randconfig-2001-20261211    gcc-11.5.0
hexagon        randconfig-2002-20261210    clang-24
hexagon        randconfig-2002-20261211    clang-24
hexagon        randconfig-2003-20261210    clang-24
hexagon        randconfig-2003-20261211    clang-24
hexagon        randconfig-2200-20261210    clang-17   smatch
hexagon        randconfig-2200-20261210    clang-24   smatch
hexagon        randconfig-2200-20261211    clang-20   smatch
hexagon       randconfig-r2100-20261211    clang-24   cocci
hexagon       randconfig-r2102-20261210    clang-18   cocci
hexagon       randconfig-r2102-20261211    clang-24   cocci
hexagon       randconfig-r2104-20261211    clang-24   cocci
hexagon       randconfig-r2107-20261211    gcc-8.5.0  cocci
hexagon       randconfig-r2307-20261211    gcc-10.5.0 sparse
hexagon       randconfig-r2308-20261211    gcc-10.5.0 sparse
hexagon       randconfig-r2310-20261210    clang-24   sparse
i386                       allmodconfig    clang-22
i386                        allnoconfig    gcc-16.2.0
i386                       allyesconfig    clang-22
i386                          defconfig    gcc-16.2.0
i386           randconfig-2000-20261210    gcc-14
i386           randconfig-2000-20261211    clang-22
i386           randconfig-2001-20261210    gcc-14
i386           randconfig-2001-20261211    clang-22
i386           randconfig-2002-20261210    gcc-14
i386           randconfig-2002-20261211    clang-22
i386           randconfig-2003-20261210    gcc-14
i386           randconfig-2003-20261211    clang-22
i386           randconfig-2004-20261210    gcc-14
i386           randconfig-2004-20261211    clang-22
i386           randconfig-2005-20261210    gcc-14
i386           randconfig-2005-20261211    clang-22
i386           randconfig-2006-20261210    gcc-14
i386           randconfig-2006-20261211    gcc-14
i386           randconfig-2007-20261210    gcc-14
i386           randconfig-2007-20261211    gcc-14
i386           randconfig-2008-20261210    gcc-14
i386           randconfig-2008-20261211    gcc-14
i386           randconfig-2009-20261210    gcc-14
i386           randconfig-2009-20261211    gcc-14
i386           randconfig-2010-20261210    gcc-14
i386           randconfig-2010-20261211    gcc-14
i386           randconfig-2011-20261210    gcc-14
i386           randconfig-2011-20261211    gcc-14
i386           randconfig-2012-20261210    gcc-14
i386           randconfig-2012-20261211    gcc-14
i386           randconfig-2100-20261210    gcc-14     cocci
i386           randconfig-2100-20261211    clang-22   cocci
i386           randconfig-2100-20261211    clang-23   cocci
i386           randconfig-2101-20261210    gcc-14     cocci
i386           randconfig-2101-20261211    clang-22   cocci
i386           randconfig-2101-20261211    clang-23   cocci
i386           randconfig-2102-20261210    gcc-14     cocci
i386           randconfig-2102-20261211    clang-22   cocci
i386           randconfig-2102-20261211    clang-23   cocci
i386           randconfig-2103-20261210    gcc-14     cocci
i386           randconfig-2103-20261211    clang-22   cocci
i386           randconfig-2103-20261211    clang-23   cocci
i386           randconfig-2104-20261210    gcc-14     cocci
i386           randconfig-2104-20261211    clang-22   cocci
i386           randconfig-2104-20261211    clang-23   cocci
i386           randconfig-2105-20261210    gcc-14     cocci
i386           randconfig-2105-20261211    clang-22   cocci
i386           randconfig-2105-20261211    clang-23   cocci
i386           randconfig-2200-20261210    gcc-12     smatch
i386           randconfig-2200-20261211    clang-22   smatch
i386           randconfig-2200-20261211    clang-23   smatch
i386           randconfig-2300-20261211    gcc-14     sparse
i386           randconfig-2301-20261210    gcc-14     sparse
i386           randconfig-2301-20261211    gcc-14     sparse
i386           randconfig-2302-20261211    gcc-14     sparse
i386          randconfig-r2100-20261211    clang-24   cocci
i386          randconfig-r2107-20261211    clang-17   cocci
i386          randconfig-r2107-20261211    gcc-15.3.0 cocci
i386          randconfig-r2108-20261211    gcc-8.5.0  cocci
i386          randconfig-r2111-20261210    gcc-12.5.0 cocci
i386          randconfig-r2311-20261211    clang-17   sparse
loongarch                   allnoconfig    gcc-16.2.0
loongarch                     defconfig    clang-24
loongarch      randconfig-2000-20261210    gcc-8.5.0
loongarch      randconfig-2000-20261211    gcc-9.5.0
loongarch      randconfig-2001-20261210    gcc-8.5.0
loongarch      randconfig-2001-20261211    gcc-9.5.0
loongarch      randconfig-2002-20261210    clang-24
loongarch      randconfig-2002-20261211    clang-24
loongarch      randconfig-2003-20261210    clang-24
loongarch      randconfig-2003-20261211    clang-24
loongarch      randconfig-2200-20261210    gcc-16.2.0 smatch
loongarch      randconfig-2200-20261211    clang-21   smatch
loongarch     randconfig-r2100-20261211    clang-24   cocci
loongarch     randconfig-r2101-20261211    clang-24   cocci
loongarch     randconfig-r2104-20261211    gcc-16.2.0 cocci
loongarch     randconfig-r2106-20261211    gcc-16.2.0 cocci
loongarch     randconfig-r2106-20261211    gcc-8.5.0  cocci
loongarch     randconfig-r2109-20261211    gcc-16.2.0 cocci
loongarch     randconfig-r2111-20261210    gcc-8.5.0  cocci
loongarch     randconfig-r2300-20261211    gcc-16.2.0 sparse
loongarch     randconfig-r2303-20261211    gcc-12.5.0 sparse
loongarch     randconfig-r2305-20261210    gcc-12     sparse
loongarch     randconfig-r2308-20261210    clang-24   sparse
m68k                       allmodconfig    gcc-16.2.0
m68k                        allnoconfig    gcc-16.2.0
m68k                       allyesconfig    clang-24
m68k                       allyesconfig    gcc-16.2.0
m68k                    amiga_defconfig    clang-24
m68k                          defconfig    clang-24
m68k                 m5235evb_defconfig    clang-17
m68k                  m5272c3_defconfig    clang-17
m68k                 m5275evb_defconfig    gcc-16.2.0
m68k                m54418evb_defconfig    clang-17
m68k                  mvme147_defconfig    gcc-16.2.0
m68k           randconfig-2000-20261210    gcc-12.5.0
m68k           randconfig-2000-20261211    gcc-8.5.0
m68k           randconfig-2001-20261210    gcc-12.5.0
m68k           randconfig-2001-20261211    gcc-8.5.0
m68k           randconfig-2200-20261210    gcc-13.5.0 smatch
m68k           randconfig-2200-20261211    gcc-16.2.0 smatch
m68k          randconfig-r2100-20261211    gcc-16.2.0 cocci
m68k          randconfig-r2105-20261210    gcc-9.5.0  cocci
m68k          randconfig-r2105-20261211    gcc-15.3.0 cocci
m68k          randconfig-r2106-20261210    gcc-8.5.0  cocci
m68k          randconfig-r2108-20261210    gcc-8.5.0  cocci
m68k          randconfig-r2109-20261211    gcc-15.3.0 cocci
m68k          randconfig-r2301-20261210    clang-22   sparse
m68k          randconfig-r2302-20261210    clang-22   sparse
m68k          randconfig-r2302-20261210    gcc-12     sparse
microblaze                 alldefconfig    gcc-16.2.0
microblaze                  allnoconfig    gcc-16.2.0
microblaze                 allyesconfig    gcc-16.2.0
microblaze                    defconfig    clang-24
microblaze     randconfig-2000-20261210    gcc-12.5.0
microblaze     randconfig-2000-20261211    gcc-8.5.0
microblaze     randconfig-2001-20261210    gcc-12.5.0
microblaze     randconfig-2001-20261211    gcc-8.5.0
microblaze     randconfig-2200-20261210    gcc-8.5.0  smatch
microblaze     randconfig-2200-20261211    gcc-9.5.0  smatch
microblaze    randconfig-r2104-20261211    gcc-15.3.0 cocci
microblaze    randconfig-r2109-20261210    clang-20   cocci
microblaze    randconfig-r2109-20261211    clang-17   cocci
microblaze    randconfig-r2110-20261211    gcc-8.5.0  cocci
microblaze    randconfig-r2300-20261210    gcc-12     sparse
microblaze    randconfig-r2301-20261210    gcc-12     sparse
microblaze    randconfig-r2308-20261210    gcc-10.5.0 sparse
mips                       allmodconfig    gcc-16.2.0
mips                        allnoconfig    gcc-16.2.0
mips                       allyesconfig    gcc-16.2.0
mips                  bcm47xx_defconfig    gcc-16.2.0
mips               cu1000-neo_defconfig    gcc-16.2.0
mips               cu1830-neo_defconfig    gcc-16.2.0
mips                   db1xxx_defconfig    gcc-16.2.0
mips               decstation_defconfig    gcc-16.2.0
mips           decstation_r4k_defconfig    gcc-16.2.0
mips                     gcw0_defconfig    clang-24
mips                     ip30_defconfig    clang-24
mips                     ip32_defconfig    clang-17
mips                malta_kvm_defconfig    gcc-16.2.0
mips            maltasmvp_eva_defconfig    gcc-16.2.0
mips           randconfig-2000-20261210    gcc-8.5.0
mips           randconfig-2000-20261211    gcc-15.3.0
mips           randconfig-2001-20261210    gcc-8.5.0
mips           randconfig-2001-20261211    gcc-15.3.0
mips           randconfig-2002-20261210    gcc-8.5.0
mips           randconfig-2002-20261211    gcc-15.3.0
mips           randconfig-2200-20261210    gcc-8.5.0  smatch
mips           randconfig-2200-20261211    clang-18   smatch
mips           randconfig-2200-20261211    clang-24   smatch
mips          randconfig-r2105-20261211    clang-24   cocci
mips          randconfig-r2111-20261211    gcc-16.2.0 cocci
mips          randconfig-r2307-20261211    clang-19   sparse
mips          randconfig-r2309-20261211    clang-19   sparse
mips          randconfig-r2311-20261211    clang-19   sparse
mips                     xway_defconfig    clang-17
nios2                      allmodconfig    clang-20
nios2                       allnoconfig    clang-19
nios2                       allnoconfig    clang-24
nios2                         defconfig    clang-24
nios2          randconfig-2000-20261210    gcc-8.5.0
nios2          randconfig-2000-20261211    gcc-9.5.0
nios2          randconfig-2001-20261210    gcc-8.5.0
nios2          randconfig-2001-20261211    gcc-9.5.0
nios2          randconfig-2002-20261210    clang-24
nios2          randconfig-2002-20261211    clang-24
nios2          randconfig-2003-20261210    clang-24
nios2          randconfig-2003-20261211    clang-24
nios2          randconfig-2200-20261210    gcc-11.5.0 smatch
nios2          randconfig-2200-20261211    gcc-8.5.0  smatch
nios2         randconfig-r2103-20261211    clang-24   cocci
nios2         randconfig-r2104-20261211    clang-24   cocci
nios2         randconfig-r2107-20261210    gcc-12.5.0 cocci
nios2         randconfig-r2109-20261211    gcc-8.5.0  cocci
nios2         randconfig-r2110-20261210    clang-20   cocci
nios2         randconfig-r2111-20261211    gcc-15.3.0 cocci
nios2         randconfig-r2301-20261211    gcc-12.5.0 sparse
openrisc                   allmodconfig    clang-20
openrisc                    allnoconfig    clang-19
openrisc                    allnoconfig    clang-24
openrisc                      defconfig    gcc-16.2.0
openrisc       randconfig-2000-20261210    gcc-8.5.0
openrisc       randconfig-2000-20261211    gcc-15.3.0
openrisc       randconfig-2001-20261210    gcc-8.5.0
openrisc       randconfig-2001-20261211    gcc-15.3.0
openrisc       randconfig-2002-20261210    gcc-8.5.0
openrisc       randconfig-2002-20261211    gcc-15.3.0
openrisc       randconfig-2200-20261210    gcc-16.2.0 smatch
openrisc       randconfig-2200-20261211    gcc-9.5.0  smatch
openrisc      randconfig-r2100-20261211    gcc-9.5.0  cocci
openrisc      randconfig-r2101-20261211    clang-24   cocci
openrisc      randconfig-r2101-20261211    gcc-15.3.0 cocci
openrisc      randconfig-r2102-20261211    gcc-9.5.0  cocci
openrisc      randconfig-r2103-20261210    gcc-9.5.0  cocci
openrisc      randconfig-r2104-20261211    clang-24   cocci
openrisc      randconfig-r2107-20261211    gcc-8.5.0  cocci
openrisc      randconfig-r2108-20261210    clang-20   cocci
openrisc      randconfig-r2108-20261210    gcc-12.5.0 cocci
openrisc      randconfig-r2108-20261211    gcc-16.2.0 cocci
parisc                     allmodconfig    gcc-16.2.0
parisc                      allnoconfig    clang-19
parisc                      allnoconfig    clang-24
parisc                     allyesconfig    clang-17
parisc                     allyesconfig    clang-24
parisc                        defconfig    gcc-16.2.0
parisc         randconfig-2000-20261210    gcc-8.5.0
parisc         randconfig-2000-20261211    gcc-9.5.0
parisc         randconfig-2001-20261210    gcc-8.5.0
parisc         randconfig-2001-20261211    gcc-9.5.0
parisc         randconfig-2002-20261210    gcc-15.3.0
parisc         randconfig-2002-20261211    gcc-10.5.0
parisc         randconfig-2003-20261210    gcc-15.3.0
parisc         randconfig-2003-20261211    gcc-10.5.0
parisc         randconfig-2200-20261210    gcc-8.5.0  smatch
parisc         randconfig-2200-20261211    gcc-15.3.0 smatch
parisc        randconfig-r2100-20261211    gcc-15.3.0 cocci
parisc        randconfig-r2101-20261211    gcc-16.2.0 cocci
parisc        randconfig-r2103-20261210    clang-18   cocci
parisc        randconfig-r2104-20261211    clang-24   cocci
parisc        randconfig-r2105-20261211    gcc-16.2.0 cocci
parisc        randconfig-r2107-20261210    gcc-8.5.0  cocci
parisc        randconfig-r2107-20261211    gcc-16.2.0 cocci
parisc        randconfig-r2108-20261210    gcc-12.5.0 cocci
parisc        randconfig-r2110-20261210    gcc-12.5.0 cocci
parisc        randconfig-r2110-20261211    gcc-8.5.0  cocci
parisc        randconfig-r2111-20261211    gcc-8.5.0  cocci
parisc        randconfig-r2304-20261211    gcc-12.5.0 sparse
parisc64                      defconfig    clang-24
powerpc              adder875_defconfig    clang-24
powerpc                    allmodconfig    gcc-16.2.0
powerpc                     allnoconfig    clang-19
powerpc                     allnoconfig    clang-24
powerpc              amigaone_defconfig    gcc-16.2.0
powerpc                bamboo_defconfig    gcc-16.2.0
powerpc             bluestone_defconfig    gcc-16.2.0
powerpc                cm5200_defconfig    clang-24
powerpc                ep88xc_defconfig    clang-24
powerpc                katmai_defconfig    clang-24
powerpc               ksi8560_defconfig    gcc-16.2.0
powerpc               mpc5200_defconfig    clang-17
powerpc           mpc834x_itx_defconfig    clang-24
powerpc           mpc837x_rdb_defconfig    clang-24
powerpc            mpc866_ads_defconfig    gcc-16.2.0
powerpc            mpc885_ads_defconfig    clang-24
powerpc               ppa8548_defconfig    gcc-16.2.0
powerpc        randconfig-2000-20261210    gcc-10.5.0
powerpc        randconfig-2000-20261211    gcc-16.2.0
powerpc        randconfig-2001-20261210    gcc-10.5.0
powerpc        randconfig-2001-20261211    gcc-16.2.0
powerpc        randconfig-2002-20261210    gcc-10.5.0
powerpc        randconfig-2002-20261211    gcc-16.2.0
powerpc        randconfig-2003-20261210    gcc-15.3.0
powerpc        randconfig-2003-20261211    gcc-10.5.0
powerpc        randconfig-2004-20261210    gcc-15.3.0
powerpc        randconfig-2004-20261211    gcc-10.5.0
powerpc        randconfig-2200-20261210    clang-17   smatch
powerpc        randconfig-2200-20261210    clang-24   smatch
powerpc        randconfig-2200-20261211    clang-17   smatch
powerpc       randconfig-r2101-20261211    clang-24   cocci
powerpc       randconfig-r2108-20261211    gcc-15.3.0 cocci
powerpc       randconfig-r2111-20261210    clang-20   cocci
powerpc       randconfig-r2111-20261211    clang-17   cocci
powerpc       randconfig-r2111-20261211    gcc-8.5.0  cocci
powerpc               redwood_defconfig    gcc-16.2.0
powerpc               tqm8548_defconfig    clang-24
powerpc               tqm8560_defconfig    clang-24
powerpc               tqm8560_defconfig    gcc-16.2.0
powerpc                tqm8xx_defconfig    gcc-16.2.0
powerpc64      randconfig-2000-20261210    gcc-10.5.0
powerpc64      randconfig-2000-20261211    gcc-16.2.0
powerpc64      randconfig-2001-20261210    gcc-10.5.0
powerpc64      randconfig-2001-20261211    gcc-16.2.0
powerpc64      randconfig-2002-20261210    gcc-10.5.0
powerpc64      randconfig-2002-20261211    gcc-16.2.0
powerpc64      randconfig-2003-20261210    gcc-15.3.0
powerpc64      randconfig-2003-20261211    gcc-10.5.0
powerpc64      randconfig-2004-20261210    gcc-15.3.0
powerpc64      randconfig-2004-20261211    gcc-10.5.0
powerpc64      randconfig-2200-20261210    gcc-11.5.0 smatch
powerpc64      randconfig-2200-20261211    clang-24   smatch
powerpc64     randconfig-r2101-20261210    gcc-9.5.0  cocci
powerpc64     randconfig-r2103-20261211    clang-24   cocci
powerpc64     randconfig-r2110-20261211    clang-17   cocci
powerpc64     randconfig-r2303-20261211    gcc-8.5.0  sparse
riscv                       allnoconfig    clang-19
riscv                       allnoconfig    clang-24
riscv                      allyesconfig    clang-24
riscv                         defconfig    gcc-16.2.0
riscv              nommu_k210_defconfig    clang-24
riscv          randconfig-2000-20261210    gcc-13.5.0
riscv          randconfig-2000-20261211    clang-24
riscv          randconfig-2001-20261210    gcc-13.5.0
riscv          randconfig-2001-20261211    clang-24
riscv          randconfig-2002-20261210    gcc-13.5.0
riscv          randconfig-2002-20261211    clang-24
riscv          randconfig-2003-20261210    gcc-13.5.0
riscv          randconfig-2003-20261211    clang-24
riscv          randconfig-2004-20261210    gcc-13.5.0
riscv          randconfig-2004-20261211    clang-24
riscv          randconfig-2005-20261210    gcc-13.5.0
riscv          randconfig-2005-20261211    clang-24
riscv          randconfig-2006-20261210    clang-24
riscv          randconfig-2006-20261211    clang-24
riscv          randconfig-2007-20261210    clang-24
riscv          randconfig-2007-20261211    clang-24
riscv          randconfig-2200-20261210    clang-24   smatch
riscv          randconfig-2200-20261211    gcc-12.5.0 smatch
riscv         randconfig-r2101-20261211    clang-24   cocci
riscv         randconfig-r2104-20261210    gcc-9.5.0  cocci
riscv         randconfig-r2105-20261210    gcc-9.5.0  cocci
riscv         randconfig-r2109-20261210    gcc-12.5.0 cocci
riscv         randconfig-r2300-20261210    clang-22   sparse
riscv         randconfig-r2301-20261211    gcc-13.5.0 sparse
riscv         randconfig-r2305-20261211    gcc-13.5.0 sparse
riscv         randconfig-r2305-20261211    gcc-8.5.0  sparse
riscv         randconfig-r2306-20261211    clang-17   sparse
s390                       allmodconfig    clang-17
s390                       allmodconfig    clang-24
s390                        allnoconfig    clang-19
s390                        allnoconfig    clang-24
s390                       allyesconfig    gcc-16.2.0
s390                          defconfig    gcc-16.2.0
s390                          defconfig    gcc-16.2.0
s390           randconfig-2000-20261210    gcc-11.5.0
s390           randconfig-2000-20261211    gcc-14.4.0
s390           randconfig-2001-20261210    gcc-11.5.0
s390           randconfig-2001-20261211    gcc-14.4.0
s390           randconfig-2002-20261210    gcc-11.5.0
s390           randconfig-2002-20261211    gcc-14.4.0
s390           randconfig-2003-20261210    gcc-11.5.0
s390           randconfig-2003-20261211    gcc-14.4.0
s390           randconfig-2004-20261210    gcc-11.5.0
s390           randconfig-2004-20261211    gcc-14.4.0
s390           randconfig-2005-20261210    gcc-11.5.0
s390           randconfig-2005-20261211    gcc-14.4.0
s390           randconfig-2006-20261210    clang-24
s390           randconfig-2006-20261211    clang-24
s390           randconfig-2007-20261210    clang-24
s390           randconfig-2007-20261211    clang-24
s390           randconfig-2200-20261210    clang-18   smatch
s390           randconfig-2200-20261211    gcc-8.5.0  smatch
s390          randconfig-r2102-20261211    clang-24   cocci
s390          randconfig-r2103-20261211    gcc-16.2.0 cocci
s390          randconfig-r2300-20261211    gcc-8.5.0  sparse
s390          randconfig-r2308-20261211    clang-19   sparse
sh                         allmodconfig    gcc-16.2.0
sh                          allnoconfig    clang-19
sh                          allnoconfig    clang-24
sh                         allyesconfig    clang-17
sh                         allyesconfig    clang-24
sh                            defconfig    gcc-14
sh          ecovec24-romimage_defconfig    clang-24
sh                       espt_defconfig    gcc-16.2.0
sh                      hp6xx_defconfig    gcc-16.2.0
sh                      migor_defconfig    clang-24
sh                      migor_defconfig    gcc-16.2.0
sh                    r7785rp_defconfig    clang-17
sh             randconfig-2000-20261210    gcc-10.5.0
sh             randconfig-2000-20261211    gcc-16.2.0
sh             randconfig-2001-20261210    gcc-10.5.0
sh             randconfig-2001-20261211    gcc-16.2.0
sh             randconfig-2002-20261210    gcc-10.5.0
sh             randconfig-2002-20261211    gcc-16.2.0
sh             randconfig-2003-20261210    gcc-10.5.0
sh             randconfig-2003-20261211    gcc-16.2.0
sh             randconfig-2004-20261210    gcc-10.5.0
sh             randconfig-2004-20261211    gcc-16.2.0
sh             randconfig-2005-20261210    gcc-10.5.0
sh             randconfig-2005-20261211    gcc-16.2.0
sh             randconfig-2006-20261210    clang-24
sh             randconfig-2006-20261211    clang-24
sh             randconfig-2007-20261210    clang-24
sh             randconfig-2007-20261211    clang-24
sh             randconfig-2200-20261210    gcc-16.2.0 smatch
sh             randconfig-2200-20261211    gcc-13.5.0 smatch
sh            randconfig-r2101-20261210    gcc-9.5.0  cocci
sh            randconfig-r2103-20261211    gcc-9.5.0  cocci
sh            randconfig-r2300-20261211    gcc-13.5.0 sparse
sh            randconfig-r2303-20261211    gcc-11.5.0 sparse
sh            randconfig-r2303-20261211    gcc-13.5.0 sparse
sh            randconfig-r2307-20261210    clang-24   sparse
sh            randconfig-r2309-20261210    gcc-10.5.0 sparse
sh            randconfig-r2310-20261211    gcc-10.5.0 sparse
sh                    rsk7201_defconfig    clang-24
sh                    rsk7269_defconfig    clang-24
sh                rts7751r2d1_defconfig    gcc-16.2.0
sh             rts7751r2dplus_defconfig    clang-24
sh                    sdk7780_defconfig    gcc-16.2.0
sh                     se7721_defconfig    gcc-16.2.0
sh                       shx3_defconfig    clang-24
sh                        ul2_defconfig    gcc-16.2.0
sparc                       allnoconfig    clang-19
sparc                       allnoconfig    clang-24
sparc                         defconfig    gcc-16.2.0
sparc          randconfig-2000-20261210    gcc-11.5.0
sparc          randconfig-2000-20261211    clang-24
sparc          randconfig-2001-20261210    gcc-11.5.0
sparc          randconfig-2001-20261211    clang-24
sparc          randconfig-2002-20261210    clang-17
sparc          randconfig-2002-20261211    clang-18
sparc          randconfig-2002-20261211    clang-24
sparc          randconfig-2003-20261210    clang-17
sparc          randconfig-2003-20261211    clang-18
sparc          randconfig-2003-20261211    clang-24
sparc          randconfig-2200-20261210    gcc-12.5.0 smatch
sparc          randconfig-2200-20261211    gcc-13.5.0 smatch
sparc         randconfig-r2101-20261211    gcc-9.5.0  cocci
sparc         randconfig-r2102-20261211    gcc-16.2.0 cocci
sparc         randconfig-r2110-20261211    gcc-16.2.0 cocci
sparc         randconfig-r2302-20261211    gcc-16.2.0 sparse
sparc         randconfig-r2303-20261210    clang-22   sparse
sparc         randconfig-r2304-20261211    gcc-8.5.0  sparse
sparc         randconfig-r2305-20261211    gcc-11.5.0 sparse
sparc         randconfig-r2308-20261210    gcc-15.3.0 sparse
sparc         randconfig-r2309-20261211    gcc-10.5.0 sparse
sparc                 sparc32_defconfig    gcc-16.2.0
sparc64                    allmodconfig    clang-20
sparc64                       defconfig    gcc-14
sparc64        randconfig-2000-20261210    gcc-11.5.0
sparc64        randconfig-2000-20261211    clang-24
sparc64        randconfig-2001-20261210    gcc-11.5.0
sparc64        randconfig-2001-20261211    clang-24
sparc64        randconfig-2002-20261210    clang-17
sparc64        randconfig-2002-20261211    clang-18
sparc64        randconfig-2002-20261211    clang-24
sparc64        randconfig-2003-20261210    clang-17
sparc64        randconfig-2003-20261211    clang-18
sparc64        randconfig-2003-20261211    clang-24
sparc64        randconfig-2200-20261210    clang-24   smatch
sparc64        randconfig-2200-20261211    gcc-16.2.0 smatch
sparc64       randconfig-r2100-20261210    clang-18   cocci
sparc64       randconfig-r2105-20261211    clang-24   cocci
sparc64       randconfig-r2108-20261211    clang-17   cocci
sparc64       randconfig-r2306-20261210    gcc-15.3.0 sparse
sparc64       randconfig-r2307-20261210    gcc-10.5.0 sparse
um                         allmodconfig    clang-17
um                         allmodconfig    clang-24
um                          allnoconfig    clang-19
um                          allnoconfig    clang-24
um                         allyesconfig    gcc-16.2.0
um                            defconfig    gcc-14
um                       i386_defconfig    gcc-14
um             randconfig-2000-20261210    gcc-11.5.0
um             randconfig-2000-20261211    clang-24
um             randconfig-2001-20261210    gcc-11.5.0
um             randconfig-2001-20261211    clang-24
um             randconfig-2002-20261210    clang-17
um             randconfig-2002-20261211    clang-18
um             randconfig-2002-20261211    clang-24
um             randconfig-2003-20261210    clang-17
um             randconfig-2003-20261211    clang-18
um             randconfig-2003-20261211    clang-24
um             randconfig-2200-20261210    clang-24   smatch
um             randconfig-2200-20261211    gcc-14     smatch
um            randconfig-r2102-20261210    gcc-9.5.0  cocci
um            randconfig-r2102-20261211    clang-24   cocci
um            randconfig-r2105-20261211    clang-24   cocci
um            randconfig-r2106-20261210    gcc-12.5.0 cocci
um            randconfig-r2107-20261210    clang-20   cocci
um            randconfig-r2107-20261210    gcc-12.5.0 cocci
um            randconfig-r2109-20261210    gcc-8.5.0  cocci
um            randconfig-r2306-20261210    clang-24   sparse
um            randconfig-r2311-20261210    gcc-15.3.0 sparse
um                     x86_64_defconfig    gcc-14
x86_64                      allnoconfig    clang-19
x86_64                      allnoconfig    clang-24
x86_64                        defconfig    gcc-14
x86_64                            kexec    clang-22
x86_64                            kexec    clang-23
x86_64         randconfig-2000-20261210    gcc-14
x86_64         randconfig-2000-20261211    gcc-14
x86_64         randconfig-2001-20261210    gcc-14
x86_64         randconfig-2001-20261211    gcc-14
x86_64         randconfig-2002-20261210    gcc-14
x86_64         randconfig-2002-20261211    gcc-14
x86_64         randconfig-2003-20261210    gcc-14
x86_64         randconfig-2003-20261211    gcc-14
x86_64         randconfig-2004-20261210    gcc-14
x86_64         randconfig-2004-20261211    gcc-14
x86_64         randconfig-2005-20261210    gcc-14
x86_64         randconfig-2005-20261211    gcc-14
x86_64         randconfig-2006-20261210    clang-23
x86_64         randconfig-2006-20261211    clang-22
x86_64         randconfig-2006-20261211    clang-23
x86_64         randconfig-2007-20261210    clang-23
x86_64         randconfig-2007-20261211    clang-22
x86_64         randconfig-2007-20261211    clang-23
x86_64         randconfig-2008-20261210    clang-23
x86_64         randconfig-2008-20261211    clang-22
x86_64         randconfig-2008-20261211    clang-23
x86_64         randconfig-2009-20261210    clang-23
x86_64         randconfig-2009-20261211    clang-22
x86_64         randconfig-2009-20261211    clang-23
x86_64         randconfig-2010-20261210    clang-23
x86_64         randconfig-2010-20261211    clang-22
x86_64         randconfig-2010-20261211    clang-23
x86_64         randconfig-2011-20261210    clang-23
x86_64         randconfig-2011-20261211    clang-22
x86_64         randconfig-2011-20261211    clang-23
x86_64         randconfig-2100-20261210    clang-22   cocci
x86_64         randconfig-2100-20261210    clang-23   cocci
x86_64         randconfig-2100-20261211    gcc-14     cocci
x86_64         randconfig-2101-20261210    clang-22   cocci
x86_64         randconfig-2101-20261210    clang-23   cocci
x86_64         randconfig-2101-20261211    gcc-14     cocci
x86_64         randconfig-2102-20261210    clang-22   cocci
x86_64         randconfig-2102-20261210    clang-23   cocci
x86_64         randconfig-2102-20261211    gcc-14     cocci
x86_64         randconfig-2103-20261210    clang-22   cocci
x86_64         randconfig-2103-20261210    clang-23   cocci
x86_64         randconfig-2103-20261211    gcc-14     cocci
x86_64         randconfig-2104-20261210    clang-22   cocci
x86_64         randconfig-2104-20261210    clang-23   cocci
x86_64         randconfig-2104-20261211    gcc-14     cocci
x86_64         randconfig-2105-20261210    clang-22   cocci
x86_64         randconfig-2105-20261210    clang-23   cocci
x86_64         randconfig-2105-20261211    gcc-14     cocci
x86_64         randconfig-2200-20261210    gcc-14     smatch
x86_64         randconfig-2200-20261211    gcc-14     smatch
x86_64         randconfig-2300-20261210    gcc-14     sparse
x86_64         randconfig-2300-20261211    gcc-14     sparse
x86_64         randconfig-2301-20261210    gcc-14     sparse
x86_64         randconfig-2301-20261211    gcc-14     sparse
x86_64         randconfig-2302-20261210    gcc-14     sparse
x86_64         randconfig-2302-20261211    gcc-14     sparse
x86_64        randconfig-r2101-20261210    clang-18   cocci
x86_64        randconfig-r2103-20261210    gcc-9.5.0  cocci
x86_64        randconfig-r2103-20261211    clang-24   cocci
x86_64        randconfig-r2104-20261211    gcc-9.5.0  cocci
x86_64        randconfig-r2304-20261210    gcc-12     sparse
x86_64        randconfig-r2305-20261210    clang-22   sparse
x86_64        randconfig-r2311-20261211    gcc-10.5.0 sparse
x86_64                         rhel-9.4    clang-22
x86_64                         rhel-9.4    clang-23
x86_64                     rhel-9.4-bpf    clang-22
x86_64                     rhel-9.4-bpf    clang-23
x86_64                     rhel-9.4-bpf    gcc-14
x86_64                    rhel-9.4-func    clang-22
x86_64                    rhel-9.4-func    clang-23
x86_64              rhel-9.4-kselftests    clang-22
x86_64              rhel-9.4-kselftests    clang-23
x86_64                   rhel-9.4-kunit    clang-22
x86_64                   rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-kunit    gcc-14
x86_64                     rhel-9.4-ltp    clang-22
x86_64                     rhel-9.4-ltp    clang-23
x86_64                     rhel-9.4-ltp    gcc-14
x86_64                    rhel-9.4-rust    clang-22
x86_64                    rhel-9.4-rust    clang-22
x86_64                    rhel-9.4-rust    clang-23
xtensa                      allnoconfig    clang-19
xtensa                      allnoconfig    clang-24
xtensa                     allyesconfig    clang-20
xtensa         randconfig-2000-20261210    gcc-16.2.0
xtensa         randconfig-2000-20261211    gcc-11.5.0
xtensa         randconfig-2001-20261210    gcc-16.2.0
xtensa         randconfig-2001-20261211    gcc-11.5.0
xtensa         randconfig-2002-20261210    clang-17
xtensa         randconfig-2002-20261211    clang-18
xtensa         randconfig-2002-20261211    clang-24
xtensa         randconfig-2003-20261210    clang-17
xtensa         randconfig-2003-20261211    clang-18
xtensa         randconfig-2003-20261211    clang-24
xtensa         randconfig-2200-20261210    gcc-8.5.0  smatch
xtensa         randconfig-2200-20261211    gcc-8.5.0  smatch
xtensa        randconfig-r2106-20261211    gcc-8.5.0  cocci
xtensa        randconfig-r2109-20261210    gcc-12.5.0 cocci
xtensa        randconfig-r2109-20261211    gcc-8.5.0  cocci
xtensa        randconfig-r2110-20261211    gcc-15.3.0 cocci
xtensa        randconfig-r2304-20261211    gcc-16.2.0 sparse
xtensa        randconfig-r2306-20261210    gcc-10.5.0 sparse
xtensa        randconfig-r2307-20261210    gcc-15.3.0 sparse
xtensa        randconfig-r2308-20261211    clang-17   sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
