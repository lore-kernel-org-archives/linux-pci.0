Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605952;
	b=nhN8cuHS//FkeGgyTcEa898BKZ5ajpZEfuRyPgFJscKwVtsvZP84YtldbIJHRY19Vv1d
	 GytaGOeMkL7UmQH0JgbgrqTXRDLLeilof/7sF97MaJE0SwcQNoypQg/HO0EQArIWZtgrv
	 kknl4GawiUGbJ1wM/WPI/sxgTsz8mV1sFIzeDVNmkz95vYlH9bRziIv2siq+Pw+bFO4ng
	 NjLjYmfG8QH4B94bhGIRKilgvunGEeW48PmO6E38xoCBBwhcyCBU8G2e+RkPTswUiZoFP
	 76kXDP+JjSwepDE1q8FK0XMmNm66juuNKaKmlm6mqc2zmefdXPiG9gpo07zLRkVEwdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605952;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=tpMsrH6WWsVksXIN8Ze8IvtbDAbxgkhEagGQ/IFy62w=;
	b=o/5xxUOaOwGK/IApuXBFf6ebm7+4V/+LwxvUhDJChU3oaV7yJCST55neP8ZTWEYcHEOd
	 M6mlv0p8krcqh9e+xJokNESVZRrAp6AKrVK7ozNkI3gZ40Lj93mu1g7+koxJ3+kblFNWv
	 mgEza5Ty6fVUQggk5LNLd+v3ViYU1PklKgOId/eaOqWVO0kiuiX6ryy3pokTrJXQFm/Hx
	 zFpE0Htw9XV8/c2+FAgBk+SjdmN3uNCph8IqPKw+b20rilJrmmYZO67uXgEim62IGNMEv
	 Je8MMvzEOpi+SY1kTFcsTbCpb+msBjxlNnFLXIzca/6+hQ298H+apsuxvNfBpGgK/3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cm5DQVwE;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 790A4606A321
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 01:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 790A4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cm5DQVwE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796605952; x=1828141952;
  h=date:from:to:cc:subject:message-id;
  bh=tpMsrH6WWsVksXIN8Ze8IvtbDAbxgkhEagGQ/IFy62w=;
  b=cm5DQVwEY9t2MpaSR4uLSwGPagngJN17TP06pwCfupVOAwYOEto8FF35
   QIBl4fACGSOp6JRT4d54YYKF7Pl168ywj4T2d/XJYoddTpbdtd8TMng5f
   e5o3+gaIXHNHCjBz/Uh5ZlVsXQ+5finLiooxSfKs01h721qMT3koF70FL
   h1vX83InU0fXhnVqM8rNk+1UN8uccjuJpZwcq7WqCHkw8CQZApmPlwh5a
   hE6ZR+UiFTlPGNmkHSjZ4HFuuy0FgPhXltFJVZ0tC6v+dS9JPCJWPcCcG
   A5XpSNjw8BAFa3uAEbqc5LG6CfMA1ItT+hg8Zr5jNcRnJd0F9BjS49W7E
   w==;
X-CSE-ConnectionGUID: 68pVDctaR1G0jWChOjT+iQ==
X-CSE-MsgGUID: p8Fv0LD2TqOJ4/0RFgpjTg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5413203"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5413203"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 17:12:31 -0800
X-CSE-ConnectionGUID: AUm4ikb/Tb6R+bsITyuRcg==
X-CSE-MsgGUID: 1rZ7DAh+QiW4/cO5abTK1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14773836"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa001.jf.intel.com with ESMTP; 06 Dec 2026 17:12:29 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaNHH-00000001oe5-0ueO;
	Mon, 07 Dec 2026 01:12:27 +0000
Date: Mon, 07 Dec 2026 09:11:33 +0800
From: kernel test robot <lkp@intel.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org
Subject: [pci:of] BUILD SUCCESS
 c5454b5b632a736d78a64e47671dc5ba5953131b
Message-ID: <20261207091133.oYSPeFrF-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git of
branch HEAD: c5454b5b632a736d78a64e47671dc5ba5953131b  PCI: of: Warn on invalid 'pci' or 'pciex' usage

elapsed time: 759m

configs tested: 343
configs skipped: 3

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261206    gcc-15.3.0
alpha                 randconfig-2001-20261206    gcc-15.3.0
alpha                 randconfig-2200-20261206    gcc-11.5.0 smatch
alpha                randconfig-r2108-20261206    clang-24   cocci
alpha                randconfig-r2109-20261206    clang-24   cocci
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                           axs101_defconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261206    gcc-8.5.0
arc                   randconfig-1000-20261207    gcc-8.5.0
arc                   randconfig-1001-20261206    gcc-8.5.0
arc                   randconfig-1001-20261207    gcc-8.5.0
arc                   randconfig-2000-20261206    gcc-9.5.0
arc                   randconfig-2001-20261206    gcc-9.5.0
arc                   randconfig-2002-20261206    gcc-9.5.0
arc                   randconfig-2003-20261206    gcc-9.5.0
arc                   randconfig-2004-20261206    gcc-9.5.0
arc                   randconfig-2005-20261206    gcc-9.5.0
arc                   randconfig-2200-20261206    gcc-15.3.0 smatch
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                   randconfig-1000-20261206    gcc-8.5.0
arm                   randconfig-1000-20261207    gcc-8.5.0
arm                   randconfig-1001-20261206    gcc-8.5.0
arm                   randconfig-1001-20261207    gcc-8.5.0
arm                   randconfig-1002-20261206    gcc-8.5.0
arm                   randconfig-1002-20261207    gcc-8.5.0
arm                   randconfig-1003-20261206    gcc-8.5.0
arm                   randconfig-1003-20261207    gcc-8.5.0
arm                   randconfig-2000-20261206    clang-17
arm                   randconfig-2001-20261206    clang-17
arm                   randconfig-2002-20261206    clang-17
arm                  randconfig-r2309-20261206    gcc-10.5.0 sparse
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261206    gcc-11.5.0
arm64                 randconfig-1000-20261207    gcc-10.5.0
arm64                 randconfig-1001-20261206    gcc-11.5.0
arm64                 randconfig-1001-20261207    gcc-10.5.0
arm64                 randconfig-1002-20261206    gcc-11.5.0
arm64                 randconfig-1002-20261207    gcc-10.5.0
arm64                 randconfig-1003-20261206    gcc-11.5.0
arm64                 randconfig-1003-20261207    gcc-10.5.0
arm64                 randconfig-2000-20261206    clang-17
arm64                 randconfig-2001-20261206    clang-17
arm64                 randconfig-2002-20261206    clang-17
arm64                 randconfig-2200-20261206    clang-24   smatch
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261206    gcc-11.5.0
csky                  randconfig-1000-20261207    gcc-10.5.0
csky                  randconfig-1001-20261206    gcc-11.5.0
csky                  randconfig-1001-20261207    gcc-10.5.0
csky                  randconfig-2000-20261206    clang-17
csky                  randconfig-2001-20261206    clang-17
csky                  randconfig-2200-20261206    gcc-15.3.0 smatch
csky                 randconfig-r2107-20261206    clang-24   cocci
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261206    gcc-10.5.0
hexagon               randconfig-1000-20261207    gcc-11.5.0
hexagon               randconfig-1001-20261206    gcc-10.5.0
hexagon               randconfig-1001-20261207    gcc-11.5.0
hexagon               randconfig-2000-20261206    clang-17
hexagon               randconfig-2001-20261206    clang-17
hexagon               randconfig-2200-20261206    clang-17   smatch
hexagon              randconfig-r2105-20261206    clang-24   cocci
hexagon              randconfig-r2307-20261206    gcc-10.5.0 sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261206    clang-22
i386        buildonly-randconfig-1000-20261207    clang-22
i386        buildonly-randconfig-1001-20261206    clang-22
i386        buildonly-randconfig-1001-20261207    clang-22
i386        buildonly-randconfig-1002-20261206    clang-22
i386        buildonly-randconfig-1002-20261207    clang-22
i386        buildonly-randconfig-1003-20261206    clang-22
i386        buildonly-randconfig-1003-20261207    clang-22
i386        buildonly-randconfig-1004-20261206    clang-22
i386        buildonly-randconfig-1004-20261207    clang-22
i386        buildonly-randconfig-1005-20261206    clang-22
i386        buildonly-randconfig-1005-20261207    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261206    gcc-12
i386                  randconfig-1000-20261207    gcc-14
i386                  randconfig-1001-20261206    gcc-12
i386                  randconfig-1001-20261207    gcc-14
i386                  randconfig-1002-20261206    gcc-12
i386                  randconfig-1002-20261207    gcc-14
i386                  randconfig-1003-20261206    gcc-12
i386                  randconfig-1003-20261207    gcc-14
i386                  randconfig-1004-20261206    gcc-12
i386                  randconfig-1004-20261207    gcc-14
i386                  randconfig-1005-20261206    gcc-12
i386                  randconfig-1005-20261207    gcc-14
i386                  randconfig-1006-20261206    gcc-12
i386                  randconfig-1006-20261207    gcc-14
i386                  randconfig-2000-20261206    clang-22
i386                  randconfig-2001-20261206    clang-22
i386                  randconfig-2002-20261206    clang-22
i386                  randconfig-2003-20261206    clang-22
i386                  randconfig-2004-20261206    clang-22
i386                  randconfig-2005-20261206    clang-22
i386                  randconfig-2100-20261206    gcc-14     cocci
i386                  randconfig-2101-20261206    gcc-14     cocci
i386                  randconfig-2102-20261206    gcc-14     cocci
i386                  randconfig-2103-20261206    gcc-14     cocci
i386                  randconfig-2104-20261206    gcc-14     cocci
i386                  randconfig-2105-20261206    gcc-14     cocci
i386                  randconfig-2200-20261206    clang-22   smatch
i386                 randconfig-r2100-20261206    clang-24   cocci
i386                 randconfig-r2310-20261206    gcc-10.5.0 sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261206    gcc-10.5.0
loongarch             randconfig-1000-20261207    gcc-11.5.0
loongarch             randconfig-1001-20261206    gcc-10.5.0
loongarch             randconfig-1001-20261207    gcc-11.5.0
loongarch             randconfig-2200-20261206    gcc-16.2.0 smatch
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261206    gcc-15.3.0
m68k                  randconfig-2001-20261206    gcc-15.3.0
m68k                  randconfig-2200-20261206    gcc-10.5.0 smatch
m68k                 randconfig-r2110-20261206    clang-24   cocci
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261206    gcc-15.3.0
microblaze            randconfig-2001-20261206    gcc-15.3.0
microblaze            randconfig-2200-20261206    gcc-15.3.0 smatch
microblaze           randconfig-r2104-20261206    clang-24   cocci
microblaze           randconfig-r2308-20261206    gcc-10.5.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                       loongson1_defconfig    gcc-16.2.0
mips                       malta_kvm_defconfig    clang-17
mips                       maltaaprp_defconfig    clang-17
mips                  randconfig-2000-20261206    gcc-13.5.0
mips                  randconfig-2001-20261206    gcc-13.5.0
mips                  randconfig-2002-20261206    gcc-13.5.0
mips                  randconfig-2200-20261206    clang-21   smatch
mips                 randconfig-r2311-20261206    gcc-10.5.0 sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261206    gcc-10.5.0
nios2                 randconfig-1000-20261207    gcc-11.5.0
nios2                 randconfig-1001-20261206    gcc-10.5.0
nios2                 randconfig-1001-20261207    gcc-11.5.0
nios2                 randconfig-2200-20261206    gcc-11.5.0 smatch
nios2                randconfig-r2111-20261206    clang-24   cocci
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261206    gcc-13.5.0
openrisc              randconfig-2001-20261206    gcc-13.5.0
openrisc              randconfig-2002-20261206    gcc-13.5.0
openrisc              randconfig-2200-20261206    gcc-11.5.0 smatch
parisc                            alldefconfig    clang-17
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                 generic-32bit_defconfig    clang-17
parisc                randconfig-1000-20261206    gcc-8.5.0
parisc                randconfig-1000-20261207    clang-24
parisc                randconfig-1001-20261206    gcc-8.5.0
parisc                randconfig-1001-20261207    clang-24
parisc                randconfig-2200-20261206    gcc-9.5.0  smatch
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                      asp8347_defconfig    gcc-16.2.0
powerpc                         icon_defconfig    clang-17
powerpc               randconfig-1000-20261206    gcc-8.5.0
powerpc               randconfig-1000-20261207    clang-24
powerpc               randconfig-1001-20261206    gcc-8.5.0
powerpc               randconfig-1001-20261207    clang-24
powerpc               randconfig-2000-20261206    gcc-8.5.0
powerpc               randconfig-2001-20261206    gcc-8.5.0
powerpc               randconfig-2002-20261206    gcc-8.5.0
powerpc               randconfig-2200-20261206    gcc-8.5.0  smatch
powerpc                      skiroot_defconfig    gcc-16.2.0
powerpc64             randconfig-1000-20261206    gcc-8.5.0
powerpc64             randconfig-1000-20261207    clang-24
powerpc64             randconfig-1001-20261206    gcc-8.5.0
powerpc64             randconfig-1001-20261207    clang-24
powerpc64             randconfig-2000-20261206    gcc-8.5.0
powerpc64             randconfig-2001-20261206    gcc-8.5.0
powerpc64             randconfig-2002-20261206    gcc-8.5.0
powerpc64             randconfig-2200-20261206    clang-24   smatch
powerpc64            randconfig-r2103-20261206    clang-24   cocci
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                     nommu_virt_defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261206    gcc-16.2.0
riscv                 randconfig-1000-20261207    gcc-13.5.0
riscv                 randconfig-1001-20261206    gcc-16.2.0
riscv                 randconfig-1001-20261207    gcc-13.5.0
riscv                 randconfig-2000-20261206    clang-24
riscv                 randconfig-2001-20261206    clang-24
riscv                 randconfig-2002-20261206    clang-24
riscv                 randconfig-2003-20261206    clang-24
riscv                 randconfig-2004-20261206    clang-24
riscv                 randconfig-2005-20261206    clang-24
riscv                 randconfig-2200-20261206    gcc-10.5.0 smatch
riscv                randconfig-r2106-20261206    clang-24   cocci
riscv                randconfig-r2108-20261206    gcc-12.5.0 cocci
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261206    gcc-16.2.0
s390                  randconfig-1000-20261207    gcc-13.5.0
s390                  randconfig-1001-20261206    gcc-16.2.0
s390                  randconfig-1001-20261207    gcc-13.5.0
s390                  randconfig-2000-20261206    clang-18
s390                  randconfig-2001-20261206    clang-18
s390                  randconfig-2002-20261206    clang-18
s390                  randconfig-2003-20261206    clang-18
s390                  randconfig-2004-20261206    clang-18
s390                  randconfig-2005-20261206    clang-18
s390                  randconfig-2200-20261206    gcc-14.4.0 smatch
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                           lboxre2_defconfig    gcc-16.2.0
sh                           polaris_defconfig    clang-17
sh                    randconfig-1000-20261206    gcc-16.2.0
sh                    randconfig-1000-20261207    gcc-13.5.0
sh                    randconfig-1001-20261206    gcc-16.2.0
sh                    randconfig-1001-20261207    gcc-13.5.0
sh                    randconfig-2000-20261206    gcc-16.2.0
sh                    randconfig-2001-20261206    gcc-16.2.0
sh                    randconfig-2002-20261206    gcc-16.2.0
sh                    randconfig-2003-20261206    gcc-16.2.0
sh                    randconfig-2004-20261206    gcc-16.2.0
sh                    randconfig-2005-20261206    gcc-16.2.0
sh                    randconfig-2200-20261206    gcc-15.3.0 smatch
sh                            sh2007_defconfig    clang-17
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261206    clang-17
sparc                 randconfig-1000-20261207    clang-17
sparc                 randconfig-1001-20261206    clang-17
sparc                 randconfig-1001-20261207    clang-17
sparc                 randconfig-2000-20261206    gcc-14
sparc                 randconfig-2001-20261206    gcc-14
sparc                 randconfig-2200-20261206    gcc-8.5.0  smatch
sparc                randconfig-r2111-20261206    gcc-12.5.0 cocci
sparc                randconfig-r2306-20261206    gcc-10.5.0 sparse
sparc                        sparc64_defconfig    gcc-16.2.0
sparc64                           alldefconfig    gcc-16.2.0
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261206    clang-17
sparc64               randconfig-1000-20261207    clang-17
sparc64               randconfig-1001-20261206    clang-17
sparc64               randconfig-1001-20261207    clang-17
sparc64               randconfig-2000-20261206    gcc-14
sparc64               randconfig-2001-20261206    gcc-14
sparc64               randconfig-2200-20261206    clang-20   smatch
sparc64              randconfig-r2101-20261206    clang-24   cocci
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261206    clang-17
um                    randconfig-1000-20261207    clang-17
um                    randconfig-1001-20261206    clang-17
um                    randconfig-1001-20261207    clang-17
um                    randconfig-2000-20261206    gcc-14
um                    randconfig-2001-20261206    gcc-14
um                    randconfig-2200-20261206    clang-24   smatch
um                   randconfig-r2102-20261206    clang-24   cocci
um                   randconfig-r2107-20261206    gcc-12.5.0 cocci
um                   randconfig-r2110-20261206    gcc-12.5.0 cocci
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261206    gcc-12
x86_64      buildonly-randconfig-1000-20261207    clang-22
x86_64      buildonly-randconfig-1001-20261206    gcc-12
x86_64      buildonly-randconfig-1001-20261207    clang-22
x86_64      buildonly-randconfig-1002-20261206    gcc-12
x86_64      buildonly-randconfig-1002-20261207    clang-22
x86_64      buildonly-randconfig-1003-20261206    gcc-12
x86_64      buildonly-randconfig-1003-20261207    clang-22
x86_64      buildonly-randconfig-1004-20261206    gcc-12
x86_64      buildonly-randconfig-1004-20261207    clang-22
x86_64      buildonly-randconfig-1005-20261206    gcc-12
x86_64      buildonly-randconfig-1005-20261207    clang-22
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261207    clang-22
x86_64                randconfig-1001-20261207    clang-22
x86_64                randconfig-1002-20261207    clang-22
x86_64                randconfig-1003-20261207    clang-22
x86_64                randconfig-1004-20261207    clang-22
x86_64                randconfig-1005-20261207    clang-22
x86_64                randconfig-2200-20261206    gcc-14     smatch
x86_64               randconfig-r2106-20261206    gcc-12.5.0 cocci
x86_64               randconfig-r2109-20261206    gcc-12.5.0 cocci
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
xtensa                randconfig-1000-20261206    clang-17
xtensa                randconfig-1000-20261207    clang-17
xtensa                randconfig-1001-20261206    clang-17
xtensa                randconfig-1001-20261207    clang-17
xtensa                randconfig-2000-20261206    clang-17
xtensa                randconfig-2001-20261206    clang-17
xtensa                randconfig-2200-20261206    gcc-13.5.0 smatch

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
