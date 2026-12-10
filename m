Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891175;
	b=vWvYq2JIkQ3BU+fasD/799Ul/5J+e7vZnUIeWZn3sheEn+wG2Zp1IV7T//7D2Ag1tzho
	 xWU2EEeJBQrhFmWR/ax7eBzHNpH4oC4Tw0hTjggQBRrSjj8RDmthLGsgex/LWnKArVtnm
	 SKfIWDaCPSYwRXTYCiUKVRB2Lt7V6q/xfa15Hr20E+S/0zUPWxGyjdAdfygh5MELQIwSX
	 4wrC+bfqrmFqIDDcBA7NuQw9CMkLePO9THhlOqofylyzGU+4S40ypwJANmoTre8cy4qsK
	 cpiTFtpu7bk0FAwfyX2fPjLCrdD4jgfMPeiD0hoVpfDSN+fMZyghFafAVk/BJ7eVOIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891175;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=7Jz6PiaDDwzQArR4XRYYNrmRN4AFecMSpbsD4/BGGnI=;
	b=wjhfiVO+bzhuBEe0myPonTJtrnX4/4CxgJeBnS/m1P8AgiUX4yzWzxQNRtkNEPJW/ujP
	 ut5mgWNPZ7j6AH1iOm5wd3hdGaZMDrC6RltELZ0vgWSDM4Rhap+OVzGHri7bebi+y6loE
	 gaN+GJCO4WObT35ouK++SNrnhTkky5XaYR6iJR6r7/8IArDIWnYEFuGHEhhCtINN+4MU0
	 1bOD2csePbbnSTNtCsa+NdU4bXEvSJsv9mgy7V61pVBxVk/720KL06H5jF0NtlP07Ptca
	 NBqRyFFx6wLSTt8m2P0+RhhveKle8disb9RiQaz2Nkw2GY03ghlP3WZETJMNrfjMaug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ela3DtSd;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EBF7606A31A
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 08:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EBF7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ela3DtSd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796891175; x=1828427175;
  h=date:from:to:cc:subject:message-id;
  bh=7Jz6PiaDDwzQArR4XRYYNrmRN4AFecMSpbsD4/BGGnI=;
  b=ela3DtSdamKvRzuav+Ed27YgUgy3Vb2Ej++RDLmU5PDyOQYEE/ziS/Rv
   3kYnlg/Gtd1okX76JQvYR8zojjOvq2MOCAVj7ue/oDGAZs1SyEVUSfDtt
   YbqMCFgNxGrvjZFQ1EsqTJDsjenyidCjQhweBXFB+7/Hvi6jI00lN3LN7
   CiRZ9cYUeCOgvdkR59kkHwc9zbObzW0irCuw3iNgC5M378AFg/BwXyEfm
   W59ZkPsBKHNkPSPj8yvqYyMs0vANeZ/ET5hw57hdXiWJNeX8ddN70xslq
   cEU9wGG/QYJUNfcFLHielyveVu4v5OzgxQyyU5v+FiCbPdQ6Okc+GFnJu
   A==;
X-CSE-ConnectionGUID: fUrZ7JdsRQa5c93oP9pbXQ==
X-CSE-MsgGUID: IO7rE83zStauS9aFJFY2vg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5957603"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5957603"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 00:26:14 -0800
X-CSE-ConnectionGUID: KO6085bETxKLuaSvlHzz8Q==
X-CSE-MsgGUID: QEW4v9MoRQKfps7d2cGs+A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15330288"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa004.jf.intel.com with ESMTP; 10 Dec 2026 00:26:12 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbZTe-000000005HV-1e9n;
	Thu, 10 Dec 2026 08:26:10 +0000
Date: Thu, 10 Dec 2026 16:25:17 +0800
From: kernel test robot <lkp@intel.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
Subject: [pci:controller:dwc-rockchip] BUILD SUCCESS
 0aa81a7d231155a03b6210379b58596fee19d747
Message-ID: <20261210162517.LEEaOFug-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git controller/dwc-rockchip
branch HEAD: 0aa81a7d231155a03b6210379b58596fee19d747  PCI: dwc: Check the 'dw_pcie_host_ops->pme_turn_off' callback return value

elapsed time: 1110m

configs tested: 382
configs skipped: 22

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261209    gcc-16.2.0
alpha                 randconfig-2001-20261209    gcc-16.2.0
alpha                 randconfig-2200-20261209    gcc-8.5.0  smatch
alpha                randconfig-r2300-20261209    gcc-15.3.0 sparse
alpha                randconfig-r2304-20261209    clang-24   sparse
arc                               allmodconfig    clang-24
arc                               allmodconfig    gcc-16.2.0
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                               allyesconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-2000-20261209    gcc-8.5.0
arc                   randconfig-2001-20261209    gcc-8.5.0
arc                   randconfig-2002-20261209    gcc-8.5.0
arc                   randconfig-2003-20261209    gcc-8.5.0
arc                   randconfig-2004-20261209    gcc-8.5.0
arc                   randconfig-2005-20261209    gcc-8.5.0
arc                   randconfig-2006-20261209    gcc-8.5.0
arc                   randconfig-2007-20261209    gcc-8.5.0
arc                   randconfig-2200-20261209    gcc-8.5.0  smatch
arc                  randconfig-r2104-20261209    gcc-12.5.0 cocci
arc                  randconfig-r2106-20261209    clang-17   cocci
arc                  randconfig-r2304-20261209    gcc-13.5.0 sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                      davinci_all_defconfig    gcc-16.2.0
arm                                  defconfig    gcc-16.2.0
arm                         neponset_defconfig    gcc-16.2.0
arm                   randconfig-2000-20261209    clang-24
arm                   randconfig-2001-20261209    clang-24
arm                   randconfig-2002-20261209    clang-24
arm                   randconfig-2003-20261209    gcc-8.5.0
arm                   randconfig-2004-20261209    gcc-8.5.0
arm                   randconfig-2005-20261209    gcc-8.5.0
arm                   randconfig-2006-20261209    gcc-8.5.0
arm                   randconfig-2200-20261209    gcc-10.5.0 smatch
arm                  randconfig-r2104-20261209    gcc-16.2.0 cocci
arm                  randconfig-r2105-20261209    gcc-8.5.0  cocci
arm                  randconfig-r2108-20261209    clang-17   cocci
arm                  randconfig-r2310-20261209    gcc-10.5.0 sparse
arm                  randconfig-r2311-20261209    gcc-14     sparse
arm                          wpcm450_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261209    clang-24
arm64                 randconfig-2001-20261209    clang-24
arm64                 randconfig-2002-20261209    clang-24
arm64                 randconfig-2003-20261209    gcc-11.5.0
arm64                 randconfig-2004-20261209    gcc-11.5.0
arm64                 randconfig-2005-20261209    gcc-11.5.0
arm64                 randconfig-2006-20261209    gcc-11.5.0
arm64                randconfig-r2107-20261209    gcc-9.5.0  cocci
arm64                randconfig-r2110-20261209    clang-17   cocci
arm64                randconfig-r2306-20261209    gcc-10.5.0 sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261209    clang-24
csky                  randconfig-2001-20261209    clang-24
csky                  randconfig-2002-20261209    gcc-11.5.0
csky                  randconfig-2003-20261209    gcc-11.5.0
csky                  randconfig-2200-20261209    gcc-12.5.0 smatch
csky                 randconfig-r2101-20261209    gcc-16.2.0 cocci
csky                 randconfig-r2107-20261209    clang-17   cocci
csky                 randconfig-r2108-20261209    gcc-15.3.0 cocci
csky                 randconfig-r2111-20261209    gcc-14.4.0 cocci
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261209    clang-24
hexagon               randconfig-2001-20261209    clang-24
hexagon               randconfig-2002-20261209    gcc-11.5.0
hexagon               randconfig-2003-20261209    gcc-11.5.0
hexagon               randconfig-2200-20261209    clang-24   smatch
hexagon              randconfig-r2100-20261209    gcc-16.2.0 cocci
hexagon              randconfig-r2305-20261209    clang-24   sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261209    clang-22
i386                  randconfig-2001-20261209    clang-22
i386                  randconfig-2002-20261209    clang-22
i386                  randconfig-2003-20261209    clang-22
i386                  randconfig-2004-20261209    clang-22
i386                  randconfig-2005-20261209    clang-22
i386                  randconfig-2006-20261209    gcc-14
i386                  randconfig-2007-20261209    gcc-14
i386                  randconfig-2008-20261209    gcc-14
i386                  randconfig-2009-20261209    gcc-14
i386                  randconfig-2010-20261209    gcc-14
i386                  randconfig-2011-20261209    gcc-14
i386                  randconfig-2012-20261209    gcc-14
i386                  randconfig-2100-20261209    clang-22   cocci
i386                  randconfig-2101-20261209    clang-22   cocci
i386                  randconfig-2102-20261209    clang-22   cocci
i386                  randconfig-2103-20261209    clang-22   cocci
i386                  randconfig-2104-20261209    clang-22   cocci
i386                  randconfig-2105-20261209    clang-22   cocci
i386                  randconfig-2200-20261209    gcc-14     smatch
i386                  randconfig-2300-20261209    clang-22   sparse
i386                  randconfig-2301-20261209    clang-22   sparse
i386                  randconfig-2302-20261209    clang-22   sparse
i386                 randconfig-r2105-20261209    gcc-16.2.0 cocci
i386                 randconfig-r2300-20261209    gcc-14     sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-2000-20261209    clang-19
loongarch             randconfig-2001-20261209    clang-19
loongarch             randconfig-2002-20261209    gcc-11.5.0
loongarch             randconfig-2003-20261209    gcc-11.5.0
loongarch             randconfig-2200-20261209    gcc-15.3.0 smatch
loongarch            randconfig-r2101-20261209    gcc-8.5.0  cocci
loongarch            randconfig-r2106-20261209    gcc-14.4.0 cocci
loongarch            randconfig-r2109-20261209    gcc-14.4.0 cocci
loongarch            randconfig-r2111-20261209    gcc-15.3.0 cocci
loongarch            randconfig-r2111-20261209    gcc-9.5.0  cocci
loongarch            randconfig-r2301-20261209    gcc-15.3.0 sparse
loongarch            randconfig-r2302-20261209    gcc-13.5.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                              allyesconfig    gcc-16.2.0
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261209    gcc-16.2.0
m68k                  randconfig-2001-20261209    gcc-16.2.0
m68k                  randconfig-2200-20261209    gcc-8.5.0  smatch
m68k                 randconfig-r2101-20261209    gcc-12.5.0 cocci
m68k                 randconfig-r2103-20261209    gcc-12.5.0 cocci
m68k                 randconfig-r2107-20261209    gcc-14.4.0 cocci
m68k                 randconfig-r2110-20261209    gcc-9.5.0  cocci
m68k                 randconfig-r2301-20261209    gcc-13.5.0 sparse
m68k                 randconfig-r2305-20261209    gcc-13.5.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261209    gcc-16.2.0
microblaze            randconfig-2001-20261209    gcc-16.2.0
microblaze            randconfig-2200-20261209    gcc-12.5.0 smatch
microblaze           randconfig-r2104-20261209    gcc-8.5.0  cocci
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                        bmips_be_defconfig    gcc-16.2.0
mips                      eyeq6lplus_defconfig    gcc-16.2.0
mips                       loongson1_defconfig    gcc-16.2.0
mips                            mtx1_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261209    gcc-10.5.0
mips                  randconfig-2001-20261209    gcc-10.5.0
mips                  randconfig-2002-20261209    gcc-10.5.0
mips                  randconfig-2200-20261209    clang-17   smatch
mips                 randconfig-r2103-20261209    gcc-16.2.0 cocci
mips                 randconfig-r2308-20261209    gcc-14     sparse
mips                            rs90_defconfig    gcc-16.2.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-19
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261209    clang-19
nios2                 randconfig-2001-20261209    clang-19
nios2                 randconfig-2002-20261209    gcc-11.5.0
nios2                 randconfig-2003-20261209    gcc-11.5.0
nios2                 randconfig-2200-20261209    gcc-8.5.0  smatch
nios2                randconfig-r2100-20261209    gcc-8.5.0  cocci
nios2                randconfig-r2103-20261209    gcc-8.5.0  cocci
nios2                randconfig-r2105-20261209    gcc-12.5.0 cocci
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-19
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261209    gcc-10.5.0
openrisc              randconfig-2001-20261209    gcc-10.5.0
openrisc              randconfig-2002-20261209    gcc-10.5.0
openrisc              randconfig-2200-20261209    gcc-12.5.0 smatch
openrisc             randconfig-r2106-20261209    gcc-9.5.0  cocci
openrisc             randconfig-r2302-20261209    clang-24   sparse
openrisc             randconfig-r2309-20261209    gcc-14     sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-19
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                            allyesconfig    gcc-16.2.0
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-2000-20261209    clang-19
parisc                randconfig-2001-20261209    clang-19
parisc                randconfig-2002-20261209    gcc-12.5.0
parisc                randconfig-2003-20261209    gcc-12.5.0
parisc                randconfig-2200-20261209    gcc-8.5.0  smatch
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-19
powerpc                            allnoconfig    clang-24
powerpc                    bluestone_defconfig    gcc-16.2.0
powerpc                        eiger_defconfig    gcc-16.2.0
powerpc                    lite5200b_defconfig    gcc-16.2.0
powerpc                  mpc8313_rdb_defconfig    gcc-16.2.0
powerpc                  mpc834x_itx_defconfig    gcc-16.2.0
powerpc                     mvme5100_defconfig    gcc-16.2.0
powerpc                       ppc6xx_defconfig    gcc-16.2.0
powerpc               randconfig-2000-20261209    gcc-13.5.0
powerpc               randconfig-2001-20261209    gcc-13.5.0
powerpc               randconfig-2002-20261209    gcc-13.5.0
powerpc               randconfig-2003-20261209    gcc-12.5.0
powerpc               randconfig-2004-20261209    gcc-12.5.0
powerpc               randconfig-2200-20261209    gcc-9.5.0  smatch
powerpc              randconfig-r2109-20261209    clang-17   cocci
powerpc              randconfig-r2110-20261209    gcc-15.3.0 cocci
powerpc              randconfig-r2300-20261209    clang-24   sparse
powerpc              randconfig-r2303-20261209    gcc-13.5.0 sparse
powerpc              randconfig-r2304-20261209    gcc-14     sparse
powerpc              randconfig-r2305-20261209    gcc-14     sparse
powerpc              randconfig-r2309-20261209    gcc-14     sparse
powerpc                      redwood_defconfig    gcc-16.2.0
powerpc                      tqm8555_defconfig    gcc-16.2.0
powerpc                  xes_mpc85xx_defconfig    gcc-16.2.0
powerpc64             randconfig-2000-20261209    gcc-13.5.0
powerpc64             randconfig-2001-20261209    gcc-13.5.0
powerpc64             randconfig-2002-20261209    gcc-13.5.0
powerpc64             randconfig-2003-20261209    gcc-12.5.0
powerpc64             randconfig-2004-20261209    gcc-12.5.0
powerpc64             randconfig-2200-20261209    clang-22   smatch
powerpc64             randconfig-2200-20261209    clang-24   smatch
powerpc64            randconfig-r2306-20261209    gcc-14     sparse
powerpc64            randconfig-r2308-20261209    gcc-10.5.0 sparse
powerpc64            randconfig-r2311-20261209    gcc-14     sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-19
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261209    clang-24
riscv                 randconfig-2001-20261209    clang-24
riscv                 randconfig-2002-20261209    clang-24
riscv                 randconfig-2003-20261209    clang-24
riscv                 randconfig-2004-20261209    clang-24
riscv                 randconfig-2005-20261209    clang-24
riscv                 randconfig-2006-20261209    gcc-16.2.0
riscv                 randconfig-2007-20261209    gcc-16.2.0
riscv                 randconfig-2200-20261209    clang-17   smatch
riscv                randconfig-r2102-20261209    gcc-12.5.0 cocci
riscv                randconfig-r2301-20261209    clang-24   sparse
riscv                randconfig-r2308-20261209    gcc-14     sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-19
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261209    gcc-13.5.0
s390                  randconfig-2001-20261209    gcc-13.5.0
s390                  randconfig-2002-20261209    gcc-13.5.0
s390                  randconfig-2003-20261209    gcc-13.5.0
s390                  randconfig-2004-20261209    gcc-13.5.0
s390                  randconfig-2005-20261209    gcc-13.5.0
s390                  randconfig-2006-20261209    gcc-16.2.0
s390                  randconfig-2007-20261209    gcc-16.2.0
s390                  randconfig-2200-20261209    clang-24   smatch
s390                 randconfig-r2108-20261209    gcc-9.5.0  cocci
s390                 randconfig-r2110-20261209    gcc-14.4.0 cocci
s390                 randconfig-r2300-20261209    gcc-13.5.0 sparse
s390                 randconfig-r2301-20261209    gcc-14     sparse
s390                 randconfig-r2302-20261209    gcc-15.3.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-19
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                allyesconfig    gcc-16.2.0
sh                         apsh4ad0a_defconfig    gcc-16.2.0
sh                                   defconfig    gcc-14
sh                    randconfig-2000-20261209    gcc-14.4.0
sh                    randconfig-2001-20261209    gcc-14.4.0
sh                    randconfig-2002-20261209    gcc-14.4.0
sh                    randconfig-2003-20261209    gcc-14.4.0
sh                    randconfig-2004-20261209    gcc-14.4.0
sh                    randconfig-2005-20261209    gcc-14.4.0
sh                    randconfig-2006-20261209    gcc-16.2.0
sh                    randconfig-2007-20261209    gcc-16.2.0
sh                    randconfig-2200-20261209    gcc-12.5.0 smatch
sh                    sh7724_generic_defconfig    gcc-16.2.0
sh                         sh7757lcr_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-19
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261209    gcc-14
sparc                 randconfig-2001-20261209    gcc-14
sparc                 randconfig-2002-20261209    gcc-10.5.0
sparc                 randconfig-2003-20261209    gcc-10.5.0
sparc                 randconfig-2200-20261209    gcc-8.5.0  smatch
sparc                randconfig-r2102-20261209    gcc-8.5.0  cocci
sparc                randconfig-r2108-20261209    gcc-14.4.0 cocci
sparc                randconfig-r2303-20261209    gcc-14     sparse
sparc64                           alldefconfig    gcc-16.2.0
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261209    gcc-14
sparc64               randconfig-2001-20261209    gcc-14
sparc64               randconfig-2002-20261209    gcc-10.5.0
sparc64               randconfig-2003-20261209    gcc-10.5.0
sparc64               randconfig-2200-20261209    clang-20   smatch
sparc64              randconfig-r2100-20261209    gcc-12.5.0 cocci
sparc64              randconfig-r2106-20261209    gcc-15.3.0 cocci
sparc64              randconfig-r2302-20261209    gcc-14     sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-19
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261209    gcc-14
um                    randconfig-2001-20261209    gcc-14
um                    randconfig-2002-20261209    gcc-10.5.0
um                    randconfig-2003-20261209    gcc-10.5.0
um                    randconfig-2200-20261209    gcc-14     smatch
um                   randconfig-r2102-20261209    gcc-16.2.0 cocci
um                   randconfig-r2307-20261209    gcc-14     sparse
um                            x86_64_defconfig    gcc-14
x86_64                             allnoconfig    clang-19
x86_64                             allnoconfig    clang-24
x86_64      buildonly-randconfig-1000-20261210    gcc-13
x86_64      buildonly-randconfig-1001-20261210    gcc-13
x86_64      buildonly-randconfig-1002-20261210    gcc-13
x86_64      buildonly-randconfig-1003-20261210    gcc-13
x86_64      buildonly-randconfig-1004-20261210    gcc-13
x86_64      buildonly-randconfig-1005-20261210    gcc-13
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-2000-20261209    gcc-14
x86_64                randconfig-2001-20261209    gcc-14
x86_64                randconfig-2002-20261209    gcc-14
x86_64                randconfig-2003-20261209    gcc-14
x86_64                randconfig-2004-20261209    gcc-14
x86_64                randconfig-2005-20261209    gcc-14
x86_64                randconfig-2006-20261209    gcc-12
x86_64                randconfig-2007-20261209    gcc-12
x86_64                randconfig-2008-20261209    gcc-12
x86_64                randconfig-2009-20261209    gcc-12
x86_64                randconfig-2010-20261209    gcc-12
x86_64                randconfig-2011-20261209    gcc-12
x86_64                randconfig-2100-20261209    gcc-13     cocci
x86_64                randconfig-2101-20261209    gcc-13     cocci
x86_64                randconfig-2102-20261209    gcc-13     cocci
x86_64                randconfig-2103-20261209    gcc-13     cocci
x86_64                randconfig-2104-20261209    gcc-13     cocci
x86_64                randconfig-2105-20261209    gcc-13     cocci
x86_64                randconfig-2200-20261209    gcc-14     smatch
x86_64                randconfig-2300-20261209    clang-22   sparse
x86_64                randconfig-2301-20261209    clang-22   sparse
x86_64                randconfig-2302-20261209    clang-22   sparse
x86_64               randconfig-r2107-20261209    gcc-15.3.0 cocci
x86_64               randconfig-r2109-20261209    gcc-9.5.0  cocci
x86_64               randconfig-r2111-20261209    clang-17   cocci
x86_64               randconfig-r2307-20261209    gcc-14     sparse
x86_64               randconfig-r2310-20261209    gcc-14     sparse
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    clang-23
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    clang-23
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    clang-23
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-23
xtensa                             allnoconfig    clang-19
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-2000-20261209    clang-24
xtensa                randconfig-2001-20261209    clang-24
xtensa                randconfig-2002-20261209    gcc-10.5.0
xtensa                randconfig-2003-20261209    gcc-10.5.0
xtensa                randconfig-2200-20261209    gcc-10.5.0 smatch
xtensa               randconfig-r2109-20261209    gcc-15.3.0 cocci
xtensa               randconfig-r2304-20261209    gcc-15.3.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
