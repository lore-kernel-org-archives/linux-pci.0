Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011134;
	b=FWNTrdl7I/mRcAa0BBwg0FVwpVKCydUGE/V9RaCZOJ9qEv8ZSqqkL+oKjfssOJ2qCTKW
	 R6kUpN5QxzQ82r5OtIrrPtCC7wRRJYftSX0nMOU7tvO2iUIiafvI8zbHevbY44lHrx0Rg
	 LOwRyFOPrwsL0YrapNj2Ss3jyQ4Jl25225Oo//JKXzItIwf90BzYD7IUPMYK2mh+KgoE4
	 SUTUi9RcNKpHsO1i+utJHbjok6lwF0GqxQZHEYipG4NMo4h+HQKl7s4z0jtVVS84Efjg7
	 blMtNRNB6YJeAcLdvmgvBDKFO75Z2RJepU8W7Vt8FpxHsIrtO6pqLb5jw0vWaKpKu5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011134;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=XGPbUiW38s/LrkG87jYAYW19aUcq0tWNs8NT/2M0EcA=;
	b=c5iUyNHu2YNpVa+mLvieljqjxp5UppbA9B7ULe/nqrleAvLIFyCvE9caYDx1TaCmLXEW
	 MJ+EKGTSZRmWKLfWV1rpIPTqdMxvrIm9igxci20CIRGGimZPvZlsGoiRgDkXfXgh+n+dJ
	 v8jOss7K/TTPRsHpBJXvzjzpwMD6AUtICah6JiTYubwZ5lRJaQsG4lNucfreRssbQMch7
	 MrQ1a1gB/DZBXdzolqqyRNG5wh/caLR5I75Map5Fz7/iHQ9/23WEEvVWn2wJZfai7DvOW
	 CM0HHQyY8mqjk/zb/M6J2mkgcaOp9XAOrlhq7KmGW7BChdhpO3pg0rlGjE7alNuv+yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n1a4DDBd;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8FE4606A33A
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 17:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8FE4606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n1a4DDBd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797011134; x=1828547134;
  h=date:from:to:cc:subject:message-id;
  bh=XGPbUiW38s/LrkG87jYAYW19aUcq0tWNs8NT/2M0EcA=;
  b=n1a4DDBdrmVHw3j1BqTNowzYpnCiCCZZ//om36zcNw9aGLbOVf7TQaQz
   xQ9pH5qbZ1w4CzxZm8RE5ykjJ7GBgfIVVMxj2hCWrXERySsrIbLTtyssv
   uYeegD0a1xnILlEZx+KEOH9Vmx7N3+MZ7/X8yOoOhMhT+jlqXFqDfkiIj
   CyIq7ghfVM9RLjJAfAQJJzTs5yWmGaLycWdmVbwzUHSxN3+2iITiF+0/q
   KxTinjbHI2engoWX5j3gif/pkHfA6eKQQ3aWnFbXz3kvJuw2B682QdcKm
   jp8C8FaDEdb6UCDY+mCHuu3GeYe6RLzMffxPGFsvlafEeLhxoINOPeXsK
   Q==;
X-CSE-ConnectionGUID: H6JSyzCIRzqbXkfYTD4aOA==
X-CSE-MsgGUID: jeQkipHiRnWq5mq3wzUtiQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5963189"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5963189"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:45:33 -0800
X-CSE-ConnectionGUID: M0Z3jyxnSwGmUWOZiIJ/ng==
X-CSE-MsgGUID: ZoLpzWVDSlmWnblaR8aInQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16335341"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa006.fm.intel.com with ESMTP; 11 Dec 2026 09:45:32 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xc4gT-00000000AXb-2epD;
	Fri, 11 Dec 2026 17:45:29 +0000
Date: Sat, 12 Dec 2026 01:44:57 +0800
From: kernel test robot <lkp@intel.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
Subject: [pci:controller:dwc] BUILD SUCCESS
 03cd0b63ec9e8b4e9bfe8178a9c8a467b3431c89
Message-ID: <20261212014457.SBJsmYC3-lkp@intel.com>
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
branch HEAD: 03cd0b63ec9e8b4e9bfe8178a9c8a467b3431c89  PCI: dwc: Skip suspend if the 'pci->suspended' flag is set

elapsed time: 1571m

configs tested: 291
configs skipped: 8

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                                defconfig    gcc-14
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261210    gcc-12.5.0
alpha                 randconfig-2001-20261210    gcc-12.5.0
alpha                 randconfig-2200-20261210    gcc-16.2.0 smatch
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                                  defconfig    gcc-14
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-2000-20261210    gcc-16.2.0
arc                   randconfig-2001-20261210    gcc-16.2.0
arc                   randconfig-2002-20261210    gcc-16.2.0
arc                   randconfig-2003-20261210    gcc-16.2.0
arc                   randconfig-2004-20261210    gcc-16.2.0
arc                   randconfig-2005-20261210    gcc-16.2.0
arc                   randconfig-2006-20261210    gcc-16.2.0
arc                   randconfig-2007-20261210    gcc-16.2.0
arc                   randconfig-2200-20261210    gcc-12.5.0 smatch
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-14
arm                                  defconfig    gcc-16.2.0
arm                           ep93xx_defconfig    clang-24
arm                   randconfig-2000-20261210    clang-24
arm                   randconfig-2001-20261210    clang-24
arm                   randconfig-2002-20261210    clang-24
arm                   randconfig-2003-20261210    gcc-16.2.0
arm                   randconfig-2004-20261210    gcc-16.2.0
arm                   randconfig-2005-20261210    gcc-16.2.0
arm                   randconfig-2006-20261210    gcc-16.2.0
arm                   randconfig-2200-20261210    gcc-14.4.0 smatch
arm                  randconfig-r2302-20261210    gcc-15.3.0 sparse
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-14
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261210    clang-24
arm64                 randconfig-2001-20261210    clang-24
arm64                 randconfig-2002-20261210    clang-24
arm64                 randconfig-2003-20261210    gcc-16.2.0
arm64                 randconfig-2004-20261210    gcc-16.2.0
arm64                 randconfig-2005-20261210    gcc-16.2.0
arm64                 randconfig-2006-20261210    gcc-16.2.0
arm64                 randconfig-2200-20261210    gcc-8.5.0  smatch
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-14
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261210    gcc-16.2.0
csky                  randconfig-2001-20261210    gcc-16.2.0
csky                  randconfig-2002-20261210    gcc-16.2.0
csky                  randconfig-2003-20261210    gcc-16.2.0
csky                  randconfig-2200-20261210    gcc-16.2.0 smatch
csky                 randconfig-r2100-20261210    gcc-13.5.0 cocci
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-14
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261210    gcc-16.2.0
hexagon               randconfig-2001-20261210    gcc-16.2.0
hexagon               randconfig-2002-20261210    clang-24
hexagon               randconfig-2003-20261210    clang-24
hexagon               randconfig-2200-20261210    clang-17   smatch
hexagon              randconfig-r2111-20261210    gcc-12.5.0 cocci
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261211    gcc-14
i386        buildonly-randconfig-1001-20261211    gcc-14
i386        buildonly-randconfig-1002-20261211    gcc-14
i386        buildonly-randconfig-1003-20261211    gcc-14
i386        buildonly-randconfig-1004-20261211    gcc-14
i386        buildonly-randconfig-1005-20261211    gcc-14
i386                                 defconfig    gcc-14
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261210    gcc-14
i386                  randconfig-2001-20261210    gcc-14
i386                  randconfig-2002-20261210    gcc-14
i386                  randconfig-2003-20261210    gcc-14
i386                  randconfig-2004-20261210    gcc-14
i386                  randconfig-2005-20261210    gcc-14
i386                  randconfig-2006-20261210    gcc-14
i386                  randconfig-2007-20261210    gcc-14
i386                  randconfig-2008-20261210    gcc-14
i386                  randconfig-2009-20261210    gcc-14
i386                  randconfig-2010-20261210    gcc-14
i386                  randconfig-2011-20261210    gcc-14
i386                  randconfig-2012-20261210    gcc-14
i386                  randconfig-2100-20261210    gcc-14     cocci
i386                  randconfig-2101-20261210    gcc-14     cocci
i386                  randconfig-2102-20261210    gcc-14     cocci
i386                  randconfig-2103-20261210    gcc-14     cocci
i386                  randconfig-2104-20261210    gcc-14     cocci
i386                  randconfig-2105-20261210    gcc-14     cocci
i386                  randconfig-2200-20261210    gcc-12     smatch
i386                  randconfig-2301-20261210    gcc-14     sparse
i386                 randconfig-r2107-20261210    gcc-12.5.0 cocci
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-2000-20261210    gcc-8.5.0
loongarch             randconfig-2001-20261210    gcc-8.5.0
loongarch             randconfig-2002-20261210    clang-24
loongarch             randconfig-2003-20261210    clang-24
loongarch             randconfig-2200-20261210    gcc-16.2.0 smatch
loongarch            randconfig-r2104-20261210    gcc-13.5.0 cocci
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261210    gcc-12.5.0
m68k                  randconfig-2001-20261210    gcc-12.5.0
m68k                  randconfig-2200-20261210    gcc-13.5.0 smatch
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261210    gcc-12.5.0
microblaze            randconfig-2001-20261210    gcc-12.5.0
microblaze            randconfig-2200-20261210    gcc-8.5.0  smatch
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                            ci20_defconfig    clang-24
mips                  randconfig-2000-20261210    gcc-8.5.0
mips                  randconfig-2001-20261210    gcc-8.5.0
mips                  randconfig-2002-20261210    gcc-8.5.0
mips                  randconfig-2200-20261210    gcc-8.5.0  smatch
mips                 randconfig-r2303-20261210    gcc-15.3.0 sparse
mips                 randconfig-r2304-20261210    gcc-15.3.0 sparse
mips                         vocore2_defconfig    clang-24
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261210    gcc-8.5.0
nios2                 randconfig-2001-20261210    gcc-8.5.0
nios2                 randconfig-2002-20261210    clang-24
nios2                 randconfig-2003-20261210    clang-24
nios2                 randconfig-2200-20261210    gcc-11.5.0 smatch
nios2                randconfig-r2110-20261210    gcc-12.5.0 cocci
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261210    gcc-8.5.0
openrisc              randconfig-2001-20261210    gcc-8.5.0
openrisc              randconfig-2002-20261210    gcc-8.5.0
openrisc              randconfig-2200-20261210    gcc-16.2.0 smatch
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-2000-20261210    gcc-8.5.0
parisc                randconfig-2001-20261210    gcc-8.5.0
parisc                randconfig-2002-20261210    gcc-15.3.0
parisc                randconfig-2003-20261210    gcc-15.3.0
parisc                randconfig-2200-20261210    gcc-8.5.0  smatch
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc               randconfig-2000-20261210    gcc-10.5.0
powerpc               randconfig-2001-20261210    gcc-10.5.0
powerpc               randconfig-2002-20261210    gcc-10.5.0
powerpc               randconfig-2003-20261210    gcc-15.3.0
powerpc               randconfig-2004-20261210    gcc-15.3.0
powerpc               randconfig-2200-20261210    clang-17   smatch
powerpc                   storcenter_defconfig    clang-24
powerpc64             randconfig-2000-20261210    gcc-10.5.0
powerpc64             randconfig-2001-20261210    gcc-10.5.0
powerpc64             randconfig-2002-20261210    gcc-10.5.0
powerpc64             randconfig-2003-20261210    gcc-15.3.0
powerpc64             randconfig-2004-20261210    gcc-15.3.0
powerpc64             randconfig-2200-20261210    gcc-11.5.0 smatch
powerpc64            randconfig-r2101-20261210    gcc-13.5.0 cocci
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261210    gcc-13.5.0
riscv                 randconfig-2001-20261210    gcc-13.5.0
riscv                 randconfig-2002-20261210    gcc-13.5.0
riscv                 randconfig-2003-20261210    gcc-13.5.0
riscv                 randconfig-2004-20261210    gcc-13.5.0
riscv                 randconfig-2005-20261210    gcc-13.5.0
riscv                 randconfig-2006-20261210    clang-24
riscv                 randconfig-2007-20261210    clang-24
riscv                 randconfig-2200-20261210    clang-24   smatch
riscv                randconfig-r2102-20261210    gcc-13.5.0 cocci
riscv                randconfig-r2106-20261210    gcc-12.5.0 cocci
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261210    gcc-11.5.0
s390                  randconfig-2001-20261210    gcc-11.5.0
s390                  randconfig-2002-20261210    gcc-11.5.0
s390                  randconfig-2003-20261210    gcc-11.5.0
s390                  randconfig-2004-20261210    gcc-11.5.0
s390                  randconfig-2005-20261210    gcc-11.5.0
s390                  randconfig-2006-20261210    clang-24
s390                  randconfig-2007-20261210    clang-24
s390                  randconfig-2200-20261210    clang-18   smatch
s390                 randconfig-r2301-20261210    gcc-15.3.0 sparse
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                    randconfig-2000-20261210    gcc-10.5.0
sh                    randconfig-2001-20261210    gcc-10.5.0
sh                    randconfig-2002-20261210    gcc-10.5.0
sh                    randconfig-2003-20261210    gcc-10.5.0
sh                    randconfig-2004-20261210    gcc-10.5.0
sh                    randconfig-2005-20261210    gcc-10.5.0
sh                    randconfig-2006-20261210    clang-24
sh                    randconfig-2007-20261210    clang-24
sh                    randconfig-2200-20261210    gcc-16.2.0 smatch
sh                   randconfig-r2109-20261210    gcc-12.5.0 cocci
sh                           rsk7264_defconfig    clang-24
sh                           sdk7786_defconfig    clang-24
sh                    sh7724_generic_defconfig    clang-24
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261210    gcc-11.5.0
sparc                 randconfig-2001-20261210    gcc-11.5.0
sparc                 randconfig-2002-20261210    clang-17
sparc                 randconfig-2003-20261210    clang-17
sparc                 randconfig-2200-20261210    gcc-12.5.0 smatch
sparc                randconfig-r2300-20261210    gcc-15.3.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261210    gcc-11.5.0
sparc64               randconfig-2001-20261210    gcc-11.5.0
sparc64               randconfig-2002-20261210    clang-17
sparc64               randconfig-2003-20261210    clang-17
sparc64               randconfig-2200-20261210    clang-24   smatch
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261210    gcc-11.5.0
um                    randconfig-2001-20261210    gcc-11.5.0
um                    randconfig-2002-20261210    clang-17
um                    randconfig-2003-20261210    clang-17
um                    randconfig-2200-20261210    clang-24   smatch
um                            x86_64_defconfig    gcc-14
x86_64                             allnoconfig    clang-24
x86_64      buildonly-randconfig-1000-20261211    gcc-14
x86_64      buildonly-randconfig-1001-20261211    gcc-14
x86_64      buildonly-randconfig-1002-20261211    gcc-14
x86_64      buildonly-randconfig-1003-20261211    gcc-14
x86_64      buildonly-randconfig-1004-20261211    gcc-14
x86_64      buildonly-randconfig-1005-20261211    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-2000-20261210    gcc-14
x86_64                randconfig-2001-20261210    gcc-14
x86_64                randconfig-2002-20261210    gcc-14
x86_64                randconfig-2003-20261210    gcc-14
x86_64                randconfig-2004-20261210    gcc-14
x86_64                randconfig-2005-20261210    gcc-14
x86_64                randconfig-2006-20261210    clang-22
x86_64                randconfig-2007-20261210    clang-22
x86_64                randconfig-2008-20261210    clang-22
x86_64                randconfig-2009-20261210    clang-22
x86_64                randconfig-2010-20261210    clang-22
x86_64                randconfig-2011-20261210    clang-22
x86_64                randconfig-2100-20261210    clang-22   cocci
x86_64                randconfig-2101-20261210    clang-22   cocci
x86_64                randconfig-2102-20261210    clang-22   cocci
x86_64                randconfig-2103-20261210    clang-22   cocci
x86_64                randconfig-2104-20261210    clang-22   cocci
x86_64                randconfig-2105-20261210    clang-22   cocci
x86_64                randconfig-2200-20261210    gcc-14     smatch
x86_64                randconfig-2300-20261210    gcc-14     sparse
x86_64                randconfig-2301-20261210    gcc-14     sparse
x86_64                randconfig-2302-20261210    gcc-14     sparse
x86_64               randconfig-r2103-20261210    gcc-13.5.0 cocci
x86_64               randconfig-r2105-20261210    gcc-13.5.0 cocci
x86_64               randconfig-r2108-20261210    gcc-12.5.0 cocci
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
xtensa                randconfig-2000-20261210    gcc-16.2.0
xtensa                randconfig-2001-20261210    gcc-16.2.0
xtensa                randconfig-2002-20261210    clang-17
xtensa                randconfig-2003-20261210    clang-17
xtensa                randconfig-2200-20261210    gcc-8.5.0  smatch

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
