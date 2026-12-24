Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798140976;
	b=OuMZCgqs8CYry3utEIxwf0L0ZLHKOPghYoc0p9eN7gy3haidOFkBcjuvvAv3SRRxvQ+x
	 1BBlUtxcfF8Ax+xrE8mTtWppcmocI0aKP69zw7g7lU6GaitIN4uH9QkKdplrqE9uMxBua
	 OPKMBUgJeVpXvm5TRKtyQ6lAdOOXeknOVEHSZ9Zk0pVGdBGGlQ0v1WcCMu6lew+t9ARRQ
	 1DkI0z6nXcPkpzXRFqHLYMF+JMXg+3IDUs9V7K+ZJJ30PMOPVURXGyVRAdijjMU+Iqykz
	 7sgrKtE6JfUMaiXnj1lru8wfmnpjw4V0d6kiguRSnBhmgxMX8CUajrhyDJws3nODcOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798140976;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=KTZ2zDPJXMZfUhwvr6x4HgotJrAJFIAg3edB9kU6HZE=;
	b=BrBnpRkOoVQlXleOK3ab0v4Ikk9V+zRXPtJfcjd86bgkduRJvw2t2Si2YVGliN98JCD8
	 5JmQvhQenfaYLJiUMWfZnbDrYZ0kXJDLUCmsjp703DVOkzOomg2X1hjcxeS+eH2ZEtW2i
	 lOlplHS7pS1utPCzBI9oyrwf+22VvvFGyDzFzwx2iUJyaxuLVNivmOKqbJGgA3rowcm+G
	 vBN9Uc4l3ZU+O0EO/kujXFH03mCI5vcSFKXET95dUt07ip8eLa7XSi97FiFQh2a0+ZYvg
	 MAJna+4yH3xgZ1lAT7TPur7Imsff94JQRWMdFX4QQYdRJ5KcknGr75qtAvEJuA4rc1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GlI1oS9E;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08AE4606A31A
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 19:36:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08AE4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GlI1oS9E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798140976; x=1829676976;
  h=date:from:to:cc:subject:message-id;
  bh=KTZ2zDPJXMZfUhwvr6x4HgotJrAJFIAg3edB9kU6HZE=;
  b=GlI1oS9EEFgBkIF88Npsvrhfrbx1F1kDakVRkXdOWkUWh7GereeXs1/O
   YfMq9UvCHhJWyb0rBPVUokfQ46vQpNYZ3TN+NmxMI6RhSP3Cr3UjuI8cB
   I804Rt0/dJ49qycJ5IGE66c84cH4ZBvLvyfh4u/F9ddnGXHXQx2AxyWnc
   k75Mp5hwgXviGHrt59VSPWc+3PuNNaRhk2TZQQqOrLMbGAypZu/JvocH1
   VkfclSJ+suNQyZDZxidWUgr5doUe72ypr9d0+H+/2/bPTx0mYl3E83s8C
   o22pPZV1KfQzBYDey+VO1sJu7Ir1nMrRQs7kFtQvxf28F9XzYxxqGxYpu
   g==;
X-CSE-ConnectionGUID: fLc8NfqXRAW9xEjReDE2hg==
X-CSE-MsgGUID: BThbkJoKQkWHxXCZ/fkVlA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7167744"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7167744"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 11:36:16 -0800
X-CSE-ConnectionGUID: OepQiQXiRRiuvlcZ/yECpg==
X-CSE-MsgGUID: 54x0WK5kTrKLwwbYbPxifA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="16422163"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by fmviesa003.fm.intel.com with ESMTP; 24 Dec 2026 11:36:14 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgobj-000000008vn-1V8S;
	Thu, 24 Dec 2026 19:36:11 +0000
Date: Fri, 25 Dec 2026 03:35:18 +0800
From: kernel test robot <lkp@intel.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org
Subject: [pci:enumeration] BUILD SUCCESS
 6c0838fa163316fc5a07d8904635c1de86dbcd5d
Message-ID: <20261225033518.2PZQfdY5-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git enumeration
branch HEAD: 6c0838fa163316fc5a07d8904635c1de86dbcd5d  PCI: meson: Rename meson_size_to_payload() to meson_size_to_mrrs()

elapsed time: 2902m

configs tested: 353
configs skipped: 6

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                       defconfig    clang-22
alpha        randconfig-2000-20261224    gcc-10.5.0
alpha        randconfig-2001-20261224    gcc-10.5.0
alpha        randconfig-2200-20261224    gcc-10.5.0 smatch
alpha       randconfig-r2104-20261224    gcc-16.2.0 cocci
alpha       randconfig-r2111-20261224    clang-24   cocci
alpha       randconfig-r2111-20261224    gcc-8.5.0  cocci
alpha       randconfig-r2308-20261223    gcc-13.5.0 sparse
alpha       randconfig-r2311-20261224    gcc-8.5.0  sparse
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
arc          randconfig-2007-20261224    clang-17
arc          randconfig-2200-20261224    gcc-14.4.0 smatch
arc         randconfig-r2301-20261224    gcc-13.5.0 sparse
arm                       allnoconfig    gcc-16.2.0
arm                         defconfig    clang-22
arm               imx_v4_v5_defconfig    gcc-16.2.0
arm                mvebu_v5_defconfig    gcc-16.2.0
arm                  pxa168_defconfig    gcc-16.2.0
arm                  pxa910_defconfig    gcc-16.2.0
arm          randconfig-2000-20261224    gcc-8.5.0
arm          randconfig-2001-20261224    gcc-8.5.0
arm          randconfig-2002-20261224    gcc-8.5.0
arm          randconfig-2003-20261224    clang-17
arm          randconfig-2004-20261224    clang-17
arm          randconfig-2005-20261224    clang-17
arm          randconfig-2006-20261224    clang-17
arm          randconfig-2200-20261224    clang-17   smatch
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
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    clang-22
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261224    gcc-12.5.0
csky         randconfig-2001-20261224    gcc-12.5.0
csky         randconfig-2002-20261224    gcc-14.4.0
csky         randconfig-2003-20261224    gcc-14.4.0
csky         randconfig-2200-20261224    gcc-14.4.0 smatch
csky        randconfig-r2103-20261224    gcc-16.2.0 cocci
csky        randconfig-r2107-20261224    gcc-11.5.0 cocci
csky        randconfig-r2110-20261224    clang-24   cocci
csky        randconfig-r2110-20261224    gcc-11.5.0 cocci
csky        randconfig-r2304-20261224    gcc-16.2.0 sparse
csky        randconfig-r2307-20261224    gcc-14.4.0 sparse
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261224    gcc-12.5.0
hexagon      randconfig-2001-20261224    gcc-12.5.0
hexagon      randconfig-2002-20261224    gcc-11.5.0
hexagon      randconfig-2003-20261224    gcc-11.5.0
hexagon      randconfig-2200-20261224    clang-24   smatch
i386                      allnoconfig    gcc-16.2.0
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
i386        randconfig-r2109-20261224    gcc-11.5.0 cocci
i386        randconfig-r2308-20261224    gcc-14.4.0 sparse
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    gcc-16.2.0
loongarch    randconfig-2000-20261224    gcc-12.5.0
loongarch    randconfig-2001-20261224    gcc-12.5.0
loongarch    randconfig-2002-20261224    gcc-11.5.0
loongarch    randconfig-2003-20261224    gcc-11.5.0
loongarch    randconfig-2200-20261224    clang-24   smatch
loongarch   randconfig-r2106-20261224    clang-24   cocci
loongarch   randconfig-r2309-20261224    gcc-8.5.0  sparse
m68k                      allnoconfig    gcc-16.2.0
m68k                        defconfig    gcc-16.2.0
m68k                  hp300_defconfig    gcc-16.2.0
m68k                    q40_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261224    gcc-10.5.0
m68k         randconfig-2001-20261224    gcc-10.5.0
m68k         randconfig-2200-20261224    gcc-15.3.0 smatch
m68k        randconfig-r2107-20261224    gcc-8.5.0  cocci
m68k        randconfig-r2302-20261224    gcc-16.2.0 sparse
m68k        randconfig-r2310-20261223    gcc-8.5.0  sparse
microblaze                allnoconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261224    gcc-10.5.0
microblaze   randconfig-2001-20261224    gcc-10.5.0
microblaze   randconfig-2200-20261224    gcc-14.4.0 smatch
microblaze  randconfig-r2104-20261224    gcc-8.5.0  cocci
microblaze  randconfig-r2307-20261223    gcc-11.5.0 sparse
mips                      allnoconfig    gcc-16.2.0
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
mips        randconfig-r2105-20261224    gcc-10.5.0 cocci
mips        randconfig-r2108-20261224    gcc-8.5.0  cocci
mips        randconfig-r2304-20261224    gcc-8.5.0  sparse
mips               rbtx49xx_defconfig    gcc-16.2.0
nios2                    allmodconfig    gcc-16.2.0
nios2                     allnoconfig    gcc-16.2.0
nios2                       defconfig    gcc-16.2.0
nios2        randconfig-2000-20261224    gcc-12.5.0
nios2        randconfig-2001-20261224    gcc-12.5.0
nios2        randconfig-2002-20261224    gcc-11.5.0
nios2        randconfig-2003-20261224    gcc-11.5.0
nios2        randconfig-2200-20261223    gcc-9.5.0  smatch
nios2        randconfig-2200-20261224    gcc-10.5.0 smatch
nios2       randconfig-r2101-20261224    gcc-8.5.0  cocci
nios2       randconfig-r2102-20261224    gcc-8.5.0  cocci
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
openrisc    randconfig-r2102-20261224    gcc-10.5.0 cocci
openrisc    randconfig-r2106-20261224    gcc-11.5.0 cocci
openrisc    randconfig-r2108-20261224    clang-24   cocci
openrisc    randconfig-r2302-20261224    gcc-8.5.0  sparse
openrisc    randconfig-r2306-20261223    gcc-10.5.0 sparse
parisc                    allnoconfig    gcc-16.2.0
parisc                      defconfig    gcc-16.2.0
parisc        generic-64bit_defconfig    gcc-16.2.0
parisc       randconfig-2000-20261224    gcc-12.5.0
parisc       randconfig-2001-20261224    gcc-12.5.0
parisc       randconfig-2002-20261224    clang-24
parisc       randconfig-2003-20261224    clang-24
parisc       randconfig-2200-20261224    gcc-12.5.0 smatch
parisc      randconfig-r2100-20261224    gcc-16.2.0 cocci
parisc      randconfig-r2300-20261224    gcc-13.5.0 sparse
parisc      randconfig-r2303-20261224    gcc-13.5.0 sparse
parisc      randconfig-r2305-20261224    gcc-16.2.0 sparse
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
powerpc     randconfig-r2100-20261224    gcc-10.5.0 cocci
powerpc     randconfig-r2106-20261224    clang-24   cocci
powerpc     randconfig-r2107-20261224    clang-24   cocci
powerpc     randconfig-r2306-20261224    gcc-8.5.0  sparse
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
powerpc64   randconfig-r2105-20261224    gcc-16.2.0 cocci
powerpc64   randconfig-r2306-20261224    clang-17   sparse
riscv                     allnoconfig    gcc-16.2.0
riscv                       defconfig    gcc-16.2.0
riscv            nommu_k210_defconfig    clang-19
riscv        randconfig-2000-20261224    gcc-8.5.0
riscv        randconfig-2001-20261224    gcc-8.5.0
riscv        randconfig-2002-20261224    gcc-8.5.0
riscv        randconfig-2003-20261224    gcc-8.5.0
riscv        randconfig-2004-20261224    gcc-8.5.0
riscv        randconfig-2005-20261224    gcc-8.5.0
riscv        randconfig-2006-20261224    gcc-10.5.0
riscv        randconfig-2007-20261224    gcc-10.5.0
riscv        randconfig-2200-20261224    gcc-8.5.0  smatch
riscv       randconfig-r2103-20261224    gcc-14     cocci
riscv       randconfig-r2104-20261224    gcc-10.5.0 cocci
riscv       randconfig-r2104-20261224    gcc-14     cocci
riscv       randconfig-r2109-20261224    clang-24   cocci
riscv       randconfig-r2300-20261224    gcc-8.5.0  sparse
riscv       randconfig-r2303-20261224    gcc-16.2.0 sparse
riscv       randconfig-r2303-20261224    gcc-8.5.0  sparse
s390                      allnoconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261224    gcc-8.5.0
s390         randconfig-2001-20261224    gcc-8.5.0
s390         randconfig-2002-20261224    gcc-8.5.0
s390         randconfig-2003-20261224    gcc-8.5.0
s390         randconfig-2004-20261224    gcc-8.5.0
s390         randconfig-2005-20261224    gcc-8.5.0
s390         randconfig-2006-20261224    gcc-10.5.0
s390         randconfig-2007-20261224    gcc-10.5.0
s390         randconfig-2200-20261224    gcc-11.5.0 smatch
s390        randconfig-r2102-20261224    gcc-14     cocci
s390        randconfig-r2103-20261224    gcc-10.5.0 cocci
s390        randconfig-r2110-20261224    clang-24   cocci
s390        randconfig-r2309-20261224    clang-17   sparse
s390        randconfig-r2311-20261224    clang-17   sparse
sh                        allnoconfig    gcc-16.2.0
sh                          defconfig    clang-24
sh                 ecovec24_defconfig    gcc-16.2.0
sh           randconfig-2000-20261224    gcc-10.5.0
sh           randconfig-2001-20261224    gcc-10.5.0
sh           randconfig-2002-20261224    gcc-10.5.0
sh           randconfig-2003-20261224    gcc-10.5.0
sh           randconfig-2004-20261224    gcc-10.5.0
sh           randconfig-2005-20261224    gcc-10.5.0
sh           randconfig-2006-20261224    gcc-10.5.0
sh           randconfig-2007-20261224    gcc-10.5.0
sh           randconfig-2200-20261224    gcc-16.2.0 smatch
sh          randconfig-r2101-20261224    gcc-10.5.0 cocci
sh          randconfig-r2101-20261224    gcc-14     cocci
sh          randconfig-r2102-20261224    gcc-16.2.0 cocci
sh          randconfig-r2105-20261224    gcc-8.5.0  cocci
sh          randconfig-r2108-20261224    clang-24   cocci
sh          randconfig-r2110-20261224    gcc-8.5.0  cocci
sh                  rsk7269_defconfig    gcc-16.2.0
sh                   se7705_defconfig    gcc-16.2.0
sh                     shx3_defconfig    gcc-16.2.0
sparc                     allnoconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261224    clang-19
sparc        randconfig-2001-20261224    clang-19
sparc        randconfig-2002-20261224    gcc-16.2.0
sparc        randconfig-2003-20261224    gcc-16.2.0
sparc        randconfig-2200-20261224    gcc-8.5.0  smatch
sparc       randconfig-r2103-20261224    gcc-8.5.0  cocci
sparc       randconfig-r2105-20261224    gcc-14     cocci
sparc       randconfig-r2106-20261224    gcc-8.5.0  cocci
sparc       randconfig-r2300-20261224    gcc-16.2.0 sparse
sparc64                  allmodconfig    gcc-16.2.0
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261224    clang-19
sparc64      randconfig-2001-20261224    clang-19
sparc64      randconfig-2002-20261224    gcc-16.2.0
sparc64      randconfig-2003-20261224    gcc-16.2.0
sparc64      randconfig-2200-20261224    gcc-8.5.0  smatch
sparc64     randconfig-r2111-20261224    clang-24   cocci
sparc64     randconfig-r2305-20261224    gcc-8.5.0  sparse
sparc64     randconfig-r2306-20261224    gcc-14.4.0 sparse
sparc64     randconfig-r2309-20261223    clang-24   sparse
sparc64     randconfig-r2310-20261224    gcc-8.5.0  sparse
um                        allnoconfig    gcc-16.2.0
um                          defconfig    clang-24
um                     i386_defconfig    clang-24
um           randconfig-2000-20261224    clang-19
um           randconfig-2001-20261224    clang-19
um           randconfig-2002-20261224    gcc-16.2.0
um           randconfig-2003-20261224    gcc-16.2.0
um           randconfig-2200-20261224    clang-23   smatch
um          randconfig-r2100-20261224    gcc-14     cocci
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
x86_64       randconfig-2300-20261224    clang-23   sparse
x86_64       randconfig-2301-20261224    clang-23   sparse
x86_64       randconfig-2302-20261224    clang-23   sparse
x86_64      randconfig-r2101-20261224    gcc-16.2.0 cocci
x86_64      randconfig-r2108-20261224    gcc-11.5.0 cocci
x86_64      randconfig-r2109-20261224    clang-24   cocci
x86_64      randconfig-r2111-20261224    gcc-11.5.0 cocci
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
xtensa       randconfig-2001-20261224    gcc-12.5.0
xtensa       randconfig-2002-20261224    gcc-16.2.0
xtensa       randconfig-2003-20261224    gcc-16.2.0
xtensa       randconfig-2200-20261224    gcc-16.2.0 smatch
xtensa      randconfig-r2301-20261224    gcc-8.5.0  sparse
xtensa      randconfig-r2308-20261224    gcc-8.5.0  sparse
xtensa      randconfig-r2310-20261224    gcc-14.4.0 sparse
xtensa      randconfig-r2311-20261223    gcc-15.3.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
