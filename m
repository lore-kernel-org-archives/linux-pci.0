Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742995;
	b=Lr07rYuGEkFa1KN86wPLl5Zlpw81dts2HFcmoshsiSCV08L1obf/RcxWV/fahzUqgP9x
	 tpuuXgIbZHBeOpDIEhb4+StbqQDwNUEvbqMX8BEV4qB+qEZDWYROzvWP9TZYxqGPF2ipT
	 VIrszwYaiVbnnh20frasbiZ+bzAoq0IicSRmJIxKJ0qhjGdXEvx9fTKSKMV9jBK0RzRBD
	 plvNvt31MvEUcI/wKsDBOrQ9vODY/f1kweEKZccCc7ZIHU+VC24BOWwZghl0t+U/TyA98
	 oxpQJEItYHKdjImOxO0vemL3GzfmcLJeAyU5nvOAO4AfqUgQqi6BpoHr5GAx6HUdzfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742995;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=sD/lkkN1epyIgBdlC0/oWoIQjU+0DG7IO86JXK1oVas=;
	b=0FHrPHD+d95vIfYQblFABsJo2qmXpeNOpd3UZHT4wFDRvt2XBQAJlPa1oK0dYN8xi2BB
	 nvp746kHNeHTA5C/5PBLk9fHr5DlM5vDfWIHmyqZpvWG7HWYHZJDSvgmj/eNlsCklNunf
	 pyEPKtKs173sB86yvoCixaABRyBmOc4CCRbolV5cqd/4DxSgYH6USQhnfpWveiZVwnqhl
	 WL6u7fybBkEM/+QpNy0yIcP+BwrZ9dM/MlEqFoRcyf4ZyQEgUv8DRPzaT5hzxpazfD94O
	 g2BZ1UkNiM4UT+lqMwkZ7WFEQH6qqbt19mQ1TqFg/4YoX+KNDd2k5keDFQ/uL6EqMHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MdpQGL4Y;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE9D606A31D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 15:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BE9D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MdpQGL4Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796742995; x=1828278995;
  h=date:from:to:cc:subject:message-id;
  bh=sD/lkkN1epyIgBdlC0/oWoIQjU+0DG7IO86JXK1oVas=;
  b=MdpQGL4YDc62cenDNlBV7FwYZ+Q9tB/J/um1jUzDxQutCFn3wQt5q3i/
   UoimE/foe1ilrnLKgGRl2I9uE3SQfMIFb8h1Ndu/W0/+NYGxkBX9FHokU
   +SXyvfjerxySB1aZtk4U9f20bwVyDMrj/+EhL2TWhIV6lAqQfUuKbKN0T
   d7WNEz79P7oQPP+vg0kbEuwolvnxlnK6Fu+PDlN+eJRMsJP22snso8KoT
   G6EMzPAQYXRbtcuFhu2HryT90TWmq+QITCHcdcTIwqnBiTUpDwTIABSvm
   qiSSL5AjM4ljTTiWnSChtjJ0jR36Na29d+aCqMkdbK39R0J2Q2WHx0lG4
   A==;
X-CSE-ConnectionGUID: RNlyKSycS4GUFRqyBAw+SQ==
X-CSE-MsgGUID: k+nMjRomSj+MEs4RwZbogQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5707442"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5707442"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 07:16:34 -0800
X-CSE-ConnectionGUID: XURTo3gMTAGytTImDKb7Kw==
X-CSE-MsgGUID: mt/L7AiCR1WVTdHsItmIgQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="6492060"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa010.jf.intel.com with ESMTP; 08 Dec 2026 07:16:33 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xawve-000000000QZ-2Ena;
	Tue, 08 Dec 2026 15:16:30 +0000
Date: Tue, 08 Dec 2026 23:15:30 +0800
From: kernel test robot <lkp@intel.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org
Subject: [pci:resource] BUILD REGRESSION
 f3e72ae65605707d433fa96e87afc3594eafe7a1
Message-ID: <20261208231530.FiW01E3I-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git resource
branch HEAD: f3e72ae65605707d433fa96e87afc3594eafe7a1  PCI: Honor alignment overrides

Error/Warning (recently discovered and may have been fixed):

    https://lore.kernel.org/oe-kbuild-all/20261207092922.9M12Bv7u-lkp@intel.com
    https://lore.kernel.org/oe-kbuild-all/20261207115452.zT4HvVSA-lkp@intel.com

    drivers/edac/i82875p_edac.c:293:17: error: implicit declaration of function 'pci_bus_assign_resources'; did you mean 'pci_bus_claim_resources'? [-Werror=implicit-function-declaration]
    drivers/edac/i82875p_edac.c:293:3: error: call to undeclared function 'pci_bus_assign_resources'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]

Error/Warning ids grouped by kconfigs:

recent_errors
|-- i386-randconfig-2102-20261207
|   `-- drivers-edac-i82875p_edac.c:error:call-to-undeclared-function-pci_bus_assign_resources-ISO-C99-and-later-do-not-support-implicit-function-declarations
`-- i386-randconfig-2105-20261207
    `-- drivers-edac-i82875p_edac.c:error:implicit-declaration-of-function-pci_bus_assign_resources

elapsed time: 1781m

configs tested: 326
configs skipped: 19

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    clang-22
alpha                 randconfig-2000-20261207    gcc-10.5.0
alpha                 randconfig-2000-20261207    gcc-16.2.0
alpha                 randconfig-2001-20261207    gcc-10.5.0
alpha                 randconfig-2200-20261207    gcc-10.5.0 smatch
alpha                randconfig-r2102-20261207    gcc-15.3.0 cocci
alpha                randconfig-r2305-20261207    gcc-12.5.0 sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    clang-22
arc                   randconfig-2000-20261207    gcc-12.5.0
arc                   randconfig-2001-20261207    gcc-12.5.0
arc                   randconfig-2002-20261207    gcc-12.5.0
arc                   randconfig-2003-20261207    gcc-12.5.0
arc                   randconfig-2004-20261207    gcc-12.5.0
arc                   randconfig-2005-20261207    gcc-12.5.0
arc                   randconfig-2200-20261207    gcc-8.5.0  smatch
arc                  randconfig-r2105-20261207    clang-20   cocci
arc                  randconfig-r2109-20261207    gcc-8.5.0  cocci
arc                  randconfig-r2302-20261207    clang-24   sparse
arc                  randconfig-r2311-20261207    gcc-16.2.0 sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    clang-22
arm                   randconfig-2000-20261207    clang-24
arm                   randconfig-2000-20261207    gcc-8.5.0
arm                   randconfig-2001-20261207    clang-24
arm                   randconfig-2002-20261207    clang-24
arm                  randconfig-r2102-20261207    gcc-15.3.0 cocci
arm                  randconfig-r2106-20261207    gcc-11.5.0 cocci
arm                  randconfig-r2107-20261207    gcc-8.5.0  cocci
arm                  randconfig-r2109-20261207    gcc-8.5.0  cocci
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    clang-22
arm64                 randconfig-2000-20261207    clang-24
arm64                 randconfig-2001-20261207    clang-21
arm64                 randconfig-2001-20261207    clang-24
arm64                 randconfig-2002-20261207    clang-17
arm64                 randconfig-2002-20261207    clang-24
arm64                 randconfig-2200-20261207    gcc-8.5.0  smatch
arm64                randconfig-r2103-20261207    gcc-15.3.0 cocci
arm64                randconfig-r2104-20261207    clang-20   cocci
arm64                randconfig-r2104-20261207    gcc-8.5.0  cocci
arm64                randconfig-r2303-20261207    gcc-12.5.0 sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    clang-22
csky                  randconfig-2000-20261207    clang-17
csky                  randconfig-2000-20261207    gcc-16.2.0
csky                  randconfig-2001-20261207    clang-17
csky                  randconfig-2001-20261207    gcc-10.5.0
csky                  randconfig-2200-20261207    gcc-14.4.0 smatch
csky                 randconfig-r2107-20261207    gcc-11.5.0 cocci
csky                 randconfig-r2107-20261207    gcc-8.5.0  cocci
csky                 randconfig-r2111-20261207    gcc-16.2.0 cocci
csky                 randconfig-r2305-20261207    clang-19   sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    clang-22
hexagon               randconfig-2000-20261207    clang-17
hexagon               randconfig-2000-20261207    clang-24
hexagon               randconfig-2001-20261207    clang-17
hexagon               randconfig-2200-20261207    clang-17   smatch
hexagon              randconfig-r2100-20261207    gcc-15.3.0 cocci
hexagon              randconfig-r2104-20261207    gcc-15.3.0 cocci
hexagon              randconfig-r2110-20261207    clang-20   cocci
hexagon              randconfig-r2300-20261207    gcc-12.5.0 sparse
hexagon              randconfig-r2302-20261207    gcc-12.5.0 sparse
hexagon              randconfig-r2311-20261207    gcc-16.2.0 sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261208    clang-22
i386        buildonly-randconfig-1001-20261208    clang-22
i386        buildonly-randconfig-1002-20261208    clang-22
i386        buildonly-randconfig-1003-20261208    clang-22
i386        buildonly-randconfig-1004-20261208    clang-22
i386        buildonly-randconfig-1005-20261208    clang-22
i386                                 defconfig    clang-22
i386                  randconfig-2000-20261207    clang-22
i386                  randconfig-2000-20261207    gcc-14
i386                  randconfig-2001-20261207    clang-22
i386                  randconfig-2001-20261207    gcc-14
i386                  randconfig-2002-20261207    clang-22
i386                  randconfig-2002-20261207    gcc-14
i386                  randconfig-2003-20261207    gcc-14
i386                  randconfig-2004-20261207    gcc-14
i386                  randconfig-2005-20261207    clang-22
i386                  randconfig-2005-20261207    gcc-14
i386                  randconfig-2100-20261207    clang-22   cocci
i386                  randconfig-2101-20261207    clang-22   cocci
i386                  randconfig-2102-20261207    clang-22   cocci
i386                  randconfig-2103-20261207    clang-22   cocci
i386                  randconfig-2104-20261207    clang-22   cocci
i386                  randconfig-2105-20261207    clang-22   cocci
i386                  randconfig-2200-20261207    clang-22   smatch
i386                  randconfig-2300-20261207    clang-22   sparse
i386                  randconfig-2301-20261207    clang-22   sparse
i386                  randconfig-2302-20261207    clang-22   sparse
i386                 randconfig-r2310-20261207    gcc-16.2.0 sparse
i386                 randconfig-r2311-20261207    gcc-11.5.0 sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch             randconfig-2000-20261207    clang-24
loongarch             randconfig-2000-20261207    gcc-16.2.0
loongarch             randconfig-2001-20261207    gcc-16.2.0
loongarch             randconfig-2200-20261207    clang-24   smatch
loongarch            randconfig-r2100-20261207    clang-20   cocci
loongarch            randconfig-r2105-20261207    gcc-8.5.0  cocci
loongarch            randconfig-r2108-20261207    gcc-8.5.0  cocci
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                  randconfig-2000-20261207    gcc-10.5.0
m68k                  randconfig-2000-20261207    gcc-13.5.0
m68k                  randconfig-2001-20261207    gcc-10.5.0
m68k                  randconfig-2001-20261207    gcc-8.5.0
m68k                  randconfig-2200-20261207    gcc-11.5.0 smatch
m68k                 randconfig-r2102-20261207    clang-20   cocci
m68k                 randconfig-r2106-20261207    gcc-16.2.0 cocci
m68k                 randconfig-r2111-20261207    gcc-8.5.0  cocci
m68k                 randconfig-r2309-20261207    gcc-16.2.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze            randconfig-2000-20261207    gcc-10.5.0
microblaze            randconfig-2000-20261207    gcc-12.5.0
microblaze            randconfig-2001-20261207    gcc-10.5.0
microblaze           randconfig-r2100-20261207    gcc-15.3.0 cocci
microblaze           randconfig-r2106-20261207    gcc-8.5.0  cocci
microblaze           randconfig-r2109-20261207    gcc-8.5.0  cocci
microblaze           randconfig-r2110-20261207    gcc-8.5.0  cocci
microblaze           randconfig-r2300-20261207    clang-24   sparse
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                  randconfig-2000-20261207    gcc-10.5.0
mips                  randconfig-2000-20261207    gcc-16.2.0
mips                  randconfig-2001-20261207    clang-24
mips                  randconfig-2001-20261207    gcc-16.2.0
mips                  randconfig-2002-20261207    clang-21
mips                  randconfig-2002-20261207    gcc-16.2.0
mips                  randconfig-2200-20261207    gcc-8.5.0  smatch
mips                 randconfig-r2104-20261207    gcc-15.3.0 cocci
mips                 randconfig-r2111-20261207    gcc-8.5.0  cocci
nios2                              allnoconfig    clang-24
nios2                 randconfig-2000-20261207    gcc-16.2.0
nios2                 randconfig-2000-20261207    gcc-8.5.0
nios2                 randconfig-2001-20261207    gcc-10.5.0
nios2                 randconfig-2001-20261207    gcc-16.2.0
nios2                 randconfig-2200-20261207    gcc-8.5.0  smatch
nios2                randconfig-r2101-20261207    gcc-15.3.0 cocci
nios2                randconfig-r2106-20261207    gcc-8.5.0  cocci
nios2                randconfig-r2110-20261207    gcc-11.5.0 cocci
openrisc                           allnoconfig    clang-24
openrisc              randconfig-2000-20261207    gcc-16.2.0
openrisc              randconfig-2001-20261207    gcc-10.5.0
openrisc              randconfig-2001-20261207    gcc-16.2.0
openrisc              randconfig-2002-20261207    gcc-16.2.0
openrisc              randconfig-2200-20261207    gcc-16.2.0 smatch
openrisc             randconfig-r2103-20261207    gcc-15.3.0 cocci
openrisc             randconfig-r2103-20261207    gcc-8.5.0  cocci
openrisc             randconfig-r2110-20261207    gcc-8.5.0  cocci
openrisc             randconfig-r2308-20261207    gcc-16.2.0 sparse
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                            allyesconfig    clang-24
parisc                randconfig-2000-20261207    gcc-10.5.0
parisc                randconfig-2000-20261207    gcc-16.2.0
parisc                randconfig-2001-20261207    gcc-16.2.0
parisc                randconfig-2200-20261207    gcc-16.2.0 smatch
parisc               randconfig-r2109-20261207    gcc-11.5.0 cocci
parisc               randconfig-r2307-20261207    clang-21   sparse
parisc               randconfig-r2309-20261207    gcc-16.2.0 sparse
powerpc                            allnoconfig    clang-24
powerpc               randconfig-2000-20261207    clang-24
powerpc               randconfig-2000-20261207    gcc-8.5.0
powerpc               randconfig-2001-20261207    clang-24
powerpc               randconfig-2001-20261207    gcc-8.5.0
powerpc               randconfig-2002-20261207    gcc-8.5.0
powerpc               randconfig-2002-20261207    gcc-9.5.0
powerpc               randconfig-2200-20261207    gcc-8.5.0  smatch
powerpc              randconfig-r2101-20261207    clang-20   cocci
powerpc              randconfig-r2111-20261207    gcc-11.5.0 cocci
powerpc              randconfig-r2302-20261207    gcc-12     sparse
powerpc64             randconfig-2000-20261207    gcc-8.5.0
powerpc64             randconfig-2001-20261207    gcc-8.5.0
powerpc64             randconfig-2002-20261207    clang-17
powerpc64             randconfig-2002-20261207    gcc-8.5.0
powerpc64             randconfig-2200-20261207    gcc-8.5.0  smatch
powerpc64            randconfig-r2101-20261207    gcc-15.3.0 cocci
powerpc64            randconfig-r2300-20261207    clang-19   sparse
powerpc64            randconfig-r2306-20261207    gcc-16.2.0 sparse
powerpc64            randconfig-r2310-20261207    gcc-11.5.0 sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                 randconfig-2000-20261207    clang-17
riscv                 randconfig-2000-20261207    gcc-13.5.0
riscv                 randconfig-2001-20261207    gcc-13.5.0
riscv                 randconfig-2001-20261207    gcc-8.5.0
riscv                 randconfig-2002-20261207    gcc-13.5.0
riscv                 randconfig-2002-20261207    gcc-8.5.0
riscv                 randconfig-2004-20261207    gcc-13.5.0
riscv                 randconfig-2005-20261207    clang-24
riscv                 randconfig-2005-20261207    gcc-13.5.0
riscv                 randconfig-2200-20261207    gcc-8.5.0  smatch
riscv                randconfig-r2108-20261207    clang-17   cocci
riscv                randconfig-r2304-20261207    clang-19   sparse
riscv                randconfig-r2306-20261207    clang-21   sparse
riscv                randconfig-r2309-20261207    clang-21   sparse
s390                              allmodconfig    clang-17
s390                              allmodconfig    clang-24
s390                               allnoconfig    clang-24
s390                  randconfig-2000-20261207    clang-17
s390                  randconfig-2000-20261207    gcc-8.5.0
s390                  randconfig-2001-20261207    gcc-11.5.0
s390                  randconfig-2001-20261207    gcc-8.5.0
s390                  randconfig-2002-20261207    gcc-8.5.0
s390                  randconfig-2003-20261207    gcc-8.5.0
s390                  randconfig-2004-20261207    clang-24
s390                  randconfig-2004-20261207    gcc-8.5.0
s390                  randconfig-2005-20261207    gcc-15.3.0
s390                  randconfig-2005-20261207    gcc-8.5.0
s390                  randconfig-2200-20261207    gcc-11.5.0 smatch
s390                 randconfig-r2100-20261207    gcc-8.5.0  cocci
s390                 randconfig-r2108-20261207    gcc-11.5.0 cocci
s390                 randconfig-r2303-20261207    gcc-12     sparse
s390                 randconfig-r2308-20261207    gcc-11.5.0 sparse
s390                 randconfig-r2310-20261207    gcc-16.2.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                allyesconfig    clang-24
sh                    randconfig-2000-20261207    gcc-16.2.0
sh                    randconfig-2001-20261207    gcc-16.2.0
sh                    randconfig-2002-20261207    gcc-16.2.0
sh                    randconfig-2003-20261207    gcc-10.5.0
sh                    randconfig-2003-20261207    gcc-16.2.0
sh                    randconfig-2004-20261207    gcc-16.2.0
sh                    randconfig-2005-20261207    gcc-16.2.0
sh                    randconfig-2200-20261207    gcc-10.5.0 smatch
sh                   randconfig-r2107-20261207    gcc-16.2.0 cocci
sh                   randconfig-r2302-20261207    clang-19   sparse
sh                   randconfig-r2304-20261207    gcc-12.5.0 sparse
sh                   randconfig-r2305-20261207    gcc-12     sparse
sparc                              allnoconfig    clang-24
sparc                 randconfig-2000-20261207    gcc-14
sparc                 randconfig-2001-20261207    gcc-14
sparc                 randconfig-2200-20261207    gcc-14.4.0 smatch
sparc                randconfig-r2102-20261207    gcc-8.5.0  cocci
sparc                randconfig-r2108-20261207    gcc-8.5.0  cocci
sparc                randconfig-r2306-20261207    gcc-16.2.0 sparse
sparc                randconfig-r2308-20261207    gcc-16.2.0 sparse
sparc64               randconfig-2000-20261207    gcc-14
sparc64               randconfig-2001-20261207    gcc-14
sparc64               randconfig-2200-20261207    gcc-15.3.0 smatch
sparc64              randconfig-r2101-20261207    gcc-8.5.0  cocci
sparc64              randconfig-r2103-20261207    clang-20   cocci
sparc64              randconfig-r2105-20261207    gcc-15.3.0 cocci
sparc64              randconfig-r2107-20261207    gcc-8.5.0  cocci
sparc64              randconfig-r2301-20261207    clang-24   sparse
sparc64              randconfig-r2305-20261207    clang-24   sparse
um                                allmodconfig    clang-17
um                                allmodconfig    clang-24
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                    randconfig-2000-20261207    gcc-14
um                    randconfig-2001-20261207    gcc-14
um                    randconfig-2200-20261207    clang-24   smatch
um                   randconfig-r2109-20261207    gcc-8.5.0  cocci
um                   randconfig-r2111-20261207    gcc-8.5.0  cocci
um                   randconfig-r2307-20261207    gcc-16.2.0 sparse
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64                                   kexec    clang-22
x86_64                randconfig-2000-20261207    clang-22
x86_64                randconfig-2000-20261207    gcc-14
x86_64                randconfig-2001-20261207    clang-22
x86_64                randconfig-2001-20261207    gcc-14
x86_64                randconfig-2002-20261207    gcc-14
x86_64                randconfig-2003-20261207    gcc-14
x86_64                randconfig-2004-20261207    clang-22
x86_64                randconfig-2004-20261207    gcc-14
x86_64                randconfig-2005-20261207    gcc-14
x86_64                randconfig-2100-20261207    gcc-13     cocci
x86_64                randconfig-2101-20261207    clang-22   cocci
x86_64                randconfig-2101-20261207    gcc-13     cocci
x86_64                randconfig-2102-20261207    clang-22   cocci
x86_64                randconfig-2102-20261207    gcc-13     cocci
x86_64                randconfig-2103-20261207    clang-22   cocci
x86_64                randconfig-2103-20261207    gcc-13     cocci
x86_64                randconfig-2104-20261207    gcc-13     cocci
x86_64                randconfig-2104-20261207    gcc-14     cocci
x86_64                randconfig-2105-20261207    clang-22   cocci
x86_64                randconfig-2105-20261207    gcc-13     cocci
x86_64                randconfig-2200-20261207    gcc-14     smatch
x86_64                randconfig-2300-20261207    clang-22   sparse
x86_64                randconfig-2301-20261207    clang-22   sparse
x86_64                randconfig-2302-20261207    clang-22   sparse
x86_64               randconfig-r2106-20261207    gcc-8.5.0  cocci
x86_64               randconfig-r2300-20261207    gcc-12     sparse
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
xtensa                randconfig-2000-20261207    clang-17
xtensa                randconfig-2000-20261207    gcc-8.5.0
xtensa                randconfig-2001-20261207    clang-17
xtensa                randconfig-2001-20261207    gcc-12.5.0
xtensa                randconfig-2200-20261207    gcc-16.2.0 smatch
xtensa               randconfig-r2108-20261207    gcc-8.5.0  cocci
xtensa               randconfig-r2301-20261207    gcc-12.5.0 sparse
xtensa               randconfig-r2307-20261207    gcc-11.5.0 sparse
xtensa               randconfig-r2310-20261207    clang-21   sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
