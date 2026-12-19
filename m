Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797651436;
	b=AEkd9ljMMvj1qYT2PHUa11+wfYOOg7k18j6bmrdh0Lr+dGWmm9KsRm0BHkgH6fIWx54Q
	 WKWafIvxF+WrYzG+qK/abSHPSDQE1BefTunjUKMyKCz3QW6Emga1trJhM+MtsFW+Hznx7
	 Ye9/LeWo1TLkzvXCkZAMcJHrjB0+u00sSbMyEwBuKNZOQI7v30guZtt1PiTS/T7wAejbF
	 teIF2ju8D6Kj2RmViZxToHdgmT3fgN+nZ76JC284cQkXpZypruE5XtAnrXgXnCHcH8Dxc
	 dWZQEkf8zUwH0G5IoK0jzx4F5xAxTizubWxP/kyxhgJQf8sVHeij8I876X2J/AMYMEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797651436;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=+/CKVv9CpbU6ia8hA21u1PMoAy3DiWkHoFGymhM7xrM=;
	b=SFfTYtLDzphQEnN7oonYp/6icVwAmJ+VXYQu4XCahOOlIopd3eMQ43A3Q/vMfTWVnmLf
	 u3fvbEGAQtmB/psrfzow1jH1Ihbw3jxYeODRgrjaAX9hCG1+thq7G9wgQ9rvHSFvhwUbv
	 U0o8FZOvVP735ZsVrJLB7VNTodXIiO2T8KcojDccUXlEW8G3sHMo92R68tvCQsPZRFssD
	 zg8O/8CIfhOg5Qhgt3MC/KeE5bESxhNGB4Ot7SbgJPt8dsrggL6T1bV+09zpZ0vt+KF2h
	 NPgF8Zc3Tdnd36DcAw68vaphYCC+taMsSlTrpfRd3jdNeiYFruqTUCR/1MMdoIEJkXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=my93oisZ;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D3A4606A32D
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 03:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D3A4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=my93oisZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797651436; x=1829187436;
  h=date:from:to:cc:subject:message-id;
  bh=+/CKVv9CpbU6ia8hA21u1PMoAy3DiWkHoFGymhM7xrM=;
  b=my93oisZRl8sDEnir+w4fShKcDNY55iaLBrT/mJEi3SG6v3LABVZMgda
   pEBJFjqrLsIWeqctW+qbpzmi3VF9zxpLNX1MAuNvWIJmX34WFVq9m8iwI
   txBR4I5kLH20ErsZhLvh1siwnCF3TvWCV5QPggG+x4BLF4/t963IbilG6
   jHrf/S3SG62tGqjRWXAK0bfiqrnEu33Xh0eR7j2pVLz95N66KpRmy4u+r
   op3zE/huRlQbmdoaUiCtBg04cBVd98wEjPUsHKP1kJECgLI6DmU8UEBVn
   Tr2/jwljLyoH51NzaX8xhKe2qu3JPw8PxMVQvbNympgRmJekjdIdPAruL
   A==;
X-CSE-ConnectionGUID: tlVudqILTc+TPMrW4UXaLA==
X-CSE-MsgGUID: MgJndztlQHOlbsEXdSQ58g==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6677452"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6677452"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 19:37:15 -0800
X-CSE-ConnectionGUID: 1JbRzpkZS5mNAd8NfFrH8w==
X-CSE-MsgGUID: eQ3DWmNlT3uFYp6QEHZXWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="17957615"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa004.jf.intel.com with ESMTP; 18 Dec 2026 19:37:13 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xelFv-00000000SPR-03Io;
	Sat, 19 Dec 2026 03:37:11 +0000
Date: Sat, 19 Dec 2026 11:36:19 +0800
From: kernel test robot <lkp@intel.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
Subject: [pci:controller:dwc-layerscape] BUILD SUCCESS
 34bb50ce3411bafda7cd9011ec7867cde91aaeda
Message-ID: <20261219113619.IeIzAbUc-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git controller/dwc-layerscape
branch HEAD: 34bb50ce3411bafda7cd9011ec7867cde91aaeda  PCI: layerscape-ep: Use threaded IRQ for PME event handler

elapsed time: 2162m

configs tested: 474
configs skipped: 5

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261218    gcc-16.2.0
alpha        randconfig-2001-20261218    gcc-16.2.0
alpha        randconfig-2200-20261218    gcc-12.5.0 smatch
alpha        randconfig-2200-20261219    gcc-13.5.0 smatch
alpha       randconfig-r2102-20261218    clang-17   cocci
alpha       randconfig-r2104-20261218    gcc-14     cocci
alpha       randconfig-r2107-20261218    clang-24   cocci
alpha       randconfig-r2107-20261218    gcc-13     cocci
alpha       randconfig-r2109-20261218    clang-24   cocci
alpha       randconfig-r2307-20261218    clang-24   sparse
alpha       randconfig-r2308-20261218    gcc-13.5.0 sparse
arc                       allnoconfig    gcc-16.2.0
arc                  axs103_defconfig    gcc-16.2.0
arc              axs103_smp_defconfig    gcc-16.2.0
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261218    gcc-8.5.0
arc          randconfig-2000-20261219    gcc-13.5.0
arc          randconfig-2001-20261218    gcc-8.5.0
arc          randconfig-2001-20261219    gcc-13.5.0
arc          randconfig-2002-20261218    gcc-8.5.0
arc          randconfig-2002-20261219    gcc-13.5.0
arc          randconfig-2003-20261218    gcc-8.5.0
arc          randconfig-2003-20261219    gcc-13.5.0
arc          randconfig-2004-20261218    gcc-8.5.0
arc          randconfig-2004-20261219    gcc-13.5.0
arc          randconfig-2005-20261218    gcc-8.5.0
arc          randconfig-2005-20261219    gcc-13.5.0
arc          randconfig-2006-20261218    clang-24
arc          randconfig-2007-20261218    clang-24
arc          randconfig-2200-20261218    gcc-12.5.0 smatch
arc          randconfig-2200-20261219    gcc-13.5.0 smatch
arc         randconfig-r2100-20261218    gcc-13.5.0 cocci
arc         randconfig-r2103-20261218    clang-18   cocci
arc         randconfig-r2104-20261218    clang-17   cocci
arc         randconfig-r2107-20261218    gcc-11.5.0 cocci
arc         randconfig-r2303-20261218    gcc-14     sparse
arc         randconfig-r2305-20261218    gcc-14     sparse
arc                   tb10x_defconfig    gcc-16.2.0
arm                       allnoconfig    gcc-16.2.0
arm               aspeed_g4_defconfig    clang-17
arm                         defconfig    gcc-16.2.0
arm                keystone_defconfig    clang-17
arm                 lpc18xx_defconfig    gcc-16.2.0
arm                 orion5x_defconfig    gcc-16.2.0
arm                     pxa_defconfig    gcc-16.2.0
arm          randconfig-2000-20261218    clang-18
arm          randconfig-2001-20261218    clang-18
arm          randconfig-2002-20261218    clang-18
arm          randconfig-2003-20261218    clang-24
arm          randconfig-2004-20261218    clang-24
arm          randconfig-2005-20261218    clang-24
arm          randconfig-2006-20261218    clang-24
arm          randconfig-2200-20261218    gcc-10.5.0 smatch
arm          randconfig-2200-20261219    gcc-15.3.0 smatch
arm         randconfig-r2106-20261218    clang-24   cocci
arm         randconfig-r2108-20261218    clang-24   cocci
arm         randconfig-r2109-20261218    gcc-11.5.0 cocci
arm         randconfig-r2305-20261218    gcc-13.5.0 sparse
arm         randconfig-r2307-20261218    clang-24   sparse
arm                 socfpga_defconfig    gcc-16.2.0
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261218    clang-18
arm64        randconfig-2001-20261218    clang-18
arm64        randconfig-2002-20261218    clang-18
arm64        randconfig-2003-20261218    gcc-16.2.0
arm64        randconfig-2004-20261218    gcc-16.2.0
arm64        randconfig-2005-20261218    gcc-16.2.0
arm64        randconfig-2006-20261218    gcc-16.2.0
arm64        randconfig-2200-20261218    gcc-11.5.0 smatch
arm64        randconfig-2200-20261219    clang-17   smatch
arm64       randconfig-r2106-20261218    clang-24   cocci
arm64       randconfig-r2108-20261218    clang-24   cocci
arm64       randconfig-r2109-20261218    gcc-8.5.0  cocci
arm64       randconfig-r2300-20261218    gcc-13.5.0 sparse
arm64       randconfig-r2303-20261218    gcc-13.5.0 sparse
arm64       randconfig-r2307-20261218    gcc-13.5.0 sparse
arm64       randconfig-r2308-20261218    gcc-13.5.0 sparse
arm64       randconfig-r2311-20261218    clang-24   sparse
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    clang-24
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261218    gcc-16.2.0
csky         randconfig-2000-20261219    gcc-15.3.0
csky         randconfig-2001-20261218    gcc-16.2.0
csky         randconfig-2001-20261219    gcc-15.3.0
csky         randconfig-2002-20261218    gcc-16.2.0
csky         randconfig-2003-20261218    gcc-16.2.0
csky         randconfig-2200-20261218    gcc-16.2.0 smatch
csky         randconfig-2200-20261219    gcc-13.5.0 smatch
csky        randconfig-r2101-20261218    gcc-14     cocci
csky        randconfig-r2109-20261218    clang-24   cocci
csky        randconfig-r2304-20261218    gcc-13.5.0 sparse
csky        randconfig-r2306-20261218    gcc-16.2.0 sparse
hexagon                  alldefconfig    clang-17
hexagon                  alldefconfig    gcc-16.2.0
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261218    gcc-16.2.0
hexagon      randconfig-2000-20261219    gcc-15.3.0
hexagon      randconfig-2001-20261218    gcc-16.2.0
hexagon      randconfig-2001-20261219    gcc-15.3.0
hexagon      randconfig-2002-20261218    clang-24
hexagon      randconfig-2003-20261218    clang-24
hexagon      randconfig-2200-20261218    clang-24   smatch
hexagon      randconfig-2200-20261219    clang-23   smatch
hexagon     randconfig-r2101-20261218    clang-17   cocci
hexagon     randconfig-r2104-20261218    clang-18   cocci
hexagon     randconfig-r2311-20261218    clang-24   sparse
i386                      allnoconfig    gcc-16.2.0
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261218    clang-23
i386         randconfig-2001-20261218    clang-23
i386         randconfig-2002-20261218    clang-23
i386         randconfig-2003-20261218    clang-23
i386         randconfig-2004-20261218    clang-23
i386         randconfig-2005-20261218    clang-23
i386         randconfig-2006-20261218    gcc-14
i386         randconfig-2007-20261218    gcc-14
i386         randconfig-2008-20261218    gcc-14
i386         randconfig-2009-20261218    gcc-14
i386         randconfig-2010-20261218    gcc-14
i386         randconfig-2011-20261218    gcc-14
i386         randconfig-2012-20261218    gcc-14
i386         randconfig-2100-20261218    clang-23   cocci
i386         randconfig-2101-20261218    clang-23   cocci
i386         randconfig-2102-20261218    clang-23   cocci
i386         randconfig-2103-20261218    clang-23   cocci
i386         randconfig-2104-20261218    clang-23   cocci
i386         randconfig-2105-20261218    clang-23   cocci
i386         randconfig-2200-20261218    gcc-14     smatch
i386         randconfig-2200-20261219    clang-23   smatch
i386         randconfig-2300-20261218    clang-23   sparse
i386         randconfig-2301-20261218    clang-23   sparse
i386         randconfig-2302-20261218    clang-23   sparse
i386        randconfig-r2105-20261219    clang-24   cocci
i386        randconfig-r2106-20261218    gcc-11.5.0 cocci
i386        randconfig-r2110-20261218    clang-24   cocci
i386        randconfig-r2111-20261218    clang-24   cocci
i386        randconfig-r2301-20261218    gcc-14     sparse
i386        randconfig-r2302-20261218    gcc-14     sparse
i386        randconfig-r2304-20261218    gcc-14     sparse
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261218    gcc-12.5.0
loongarch    randconfig-2000-20261219    gcc-15.3.0
loongarch    randconfig-2001-20261218    gcc-12.5.0
loongarch    randconfig-2001-20261219    gcc-15.3.0
loongarch    randconfig-2002-20261218    clang-24
loongarch    randconfig-2003-20261218    clang-24
loongarch    randconfig-2200-20261218    gcc-16.2.0 smatch
loongarch    randconfig-2200-20261219    clang-21   smatch
loongarch   randconfig-r2103-20261218    gcc-13.5.0 cocci
loongarch   randconfig-r2108-20261218    gcc-11.5.0 cocci
loongarch   randconfig-r2301-20261218    gcc-13.5.0 sparse
loongarch   randconfig-r2309-20261218    gcc-13.5.0 sparse
m68k                      allnoconfig    gcc-16.2.0
m68k                 amcore_defconfig    gcc-16.2.0
m68k                        defconfig    clang-22
m68k                m5407c3_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261218    gcc-16.2.0
m68k         randconfig-2001-20261218    gcc-16.2.0
m68k         randconfig-2200-20261218    gcc-13.5.0 smatch
m68k         randconfig-2200-20261219    gcc-16.2.0 smatch
m68k        randconfig-r2101-20261218    clang-18   cocci
m68k        randconfig-r2102-20261218    gcc-14     cocci
m68k        randconfig-r2102-20261219    clang-24   cocci
m68k        randconfig-r2105-20261218    gcc-13.5.0 cocci
m68k        randconfig-r2108-20261218    gcc-13     cocci
m68k        randconfig-r2111-20261218    clang-24   cocci
m68k        randconfig-r2303-20261218    gcc-14     sparse
m68k        randconfig-r2306-20261218    clang-24   sparse
m68k        randconfig-r2309-20261218    gcc-16.2.0 sparse
m68k                   sun3_defconfig    clang-24
microblaze                allnoconfig    gcc-16.2.0
microblaze                  defconfig    clang-22
microblaze   randconfig-2000-20261218    gcc-16.2.0
microblaze   randconfig-2001-20261218    gcc-16.2.0
microblaze   randconfig-2200-20261219    gcc-9.5.0  smatch
microblaze  randconfig-r2100-20261218    clang-17   cocci
microblaze  randconfig-r2303-20261218    gcc-10.5.0 sparse
microblaze  randconfig-r2309-20261218    clang-24   sparse
microblaze  randconfig-r2310-20261218    gcc-13.5.0 sparse
microblaze  randconfig-r2311-20261218    gcc-16.2.0 sparse
mips                      allnoconfig    gcc-16.2.0
mips          cavium_octeon_defconfig    gcc-16.2.0
mips                  eyeq6_defconfig    clang-17
mips                   ip27_defconfig    gcc-16.2.0
mips                   ip32_defconfig    gcc-16.2.0
mips               lemote2f_defconfig    gcc-16.2.0
mips              loongson1_defconfig    clang-17
mips             loongson2k_defconfig    clang-17
mips              loongson3_defconfig    gcc-16.2.0
mips                  malta_defconfig    clang-17
mips              maltaaprp_defconfig    clang-24
mips                maltaup_defconfig    gcc-16.2.0
mips         randconfig-2000-20261218    clang-24
mips         randconfig-2001-20261218    clang-24
mips         randconfig-2002-20261218    clang-24
mips         randconfig-2200-20261218    clang-21   smatch
mips        randconfig-r2103-20261218    clang-17   cocci
nios2                 10m50_defconfig    gcc-16.2.0
nios2                     allnoconfig    clang-19
nios2                       defconfig    clang-22
nios2        randconfig-2000-20261218    gcc-12.5.0
nios2        randconfig-2000-20261219    gcc-15.3.0
nios2        randconfig-2001-20261218    gcc-12.5.0
nios2        randconfig-2001-20261219    gcc-15.3.0
nios2        randconfig-2002-20261218    clang-24
nios2        randconfig-2003-20261218    clang-24
nios2        randconfig-2200-20261218    gcc-8.5.0  smatch
nios2        randconfig-2200-20261219    gcc-8.5.0  smatch
nios2       randconfig-r2101-20261218    gcc-11.5.0 cocci
nios2       randconfig-r2102-20261218    gcc-13.5.0 cocci
nios2       randconfig-r2106-20261218    gcc-13     cocci
nios2       randconfig-r2110-20261218    gcc-11.5.0 cocci
nios2       randconfig-r2300-20261218    gcc-14     sparse
nios2       randconfig-r2302-20261218    gcc-13.5.0 sparse
nios2       randconfig-r2306-20261218    gcc-13.5.0 sparse
nios2       randconfig-r2307-20261218    gcc-13.5.0 sparse
nios2       randconfig-r2308-20261218    clang-24   sparse
openrisc                  allnoconfig    clang-19
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261218    clang-24
openrisc     randconfig-2001-20261218    clang-24
openrisc     randconfig-2002-20261218    clang-24
openrisc     randconfig-2200-20261218    gcc-12.5.0 smatch
openrisc     randconfig-2200-20261219    gcc-16.2.0 smatch
openrisc    randconfig-r2103-20261218    gcc-11.5.0 cocci
openrisc    randconfig-r2104-20261219    clang-24   cocci
openrisc    randconfig-r2105-20261218    clang-18   cocci
openrisc    randconfig-r2105-20261218    gcc-11.5.0 cocci
openrisc    randconfig-r2110-20261218    clang-24   cocci
openrisc    randconfig-r2301-20261218    gcc-14     sparse
openrisc    randconfig-r2302-20261218    gcc-10.5.0 sparse
openrisc    randconfig-r2303-20261218    gcc-14     sparse
openrisc         simple_smp_defconfig    gcc-16.2.0
parisc                    allnoconfig    clang-19
parisc                      defconfig    gcc-16.2.0
parisc        generic-64bit_defconfig    gcc-16.2.0
parisc       randconfig-2000-20261218    gcc-12.5.0
parisc       randconfig-2000-20261219    gcc-15.3.0
parisc       randconfig-2001-20261218    gcc-12.5.0
parisc       randconfig-2001-20261219    gcc-15.3.0
parisc       randconfig-2002-20261218    clang-18
parisc       randconfig-2003-20261218    clang-18
parisc       randconfig-2200-20261218    gcc-8.5.0  smatch
parisc64                    defconfig    clang-22
powerpc                   allnoconfig    clang-19
powerpc              bamboo_defconfig    gcc-16.2.0
powerpc              ep88xc_defconfig    gcc-16.2.0
powerpc                  g5_defconfig    gcc-16.2.0
powerpc             mpc512x_defconfig    clang-24
powerpc      randconfig-2000-20261218    gcc-8.5.0
powerpc      randconfig-2001-20261218    gcc-8.5.0
powerpc      randconfig-2002-20261218    gcc-8.5.0
powerpc      randconfig-2003-20261218    clang-18
powerpc      randconfig-2004-20261218    clang-18
powerpc      randconfig-2200-20261218    clang-24   smatch
powerpc      randconfig-2200-20261219    clang-23   smatch
powerpc     randconfig-r2102-20261218    gcc-11.5.0 cocci
powerpc     randconfig-r2300-20261218    gcc-10.5.0 sparse
powerpc     randconfig-r2300-20261218    gcc-14     sparse
powerpc     randconfig-r2308-20261218    gcc-16.2.0 sparse
powerpc     randconfig-r2310-20261218    clang-24   sparse
powerpc             sequoia_defconfig    gcc-16.2.0
powerpc             taishan_defconfig    gcc-16.2.0
powerpc                warp_defconfig    clang-17
powerpc                warp_defconfig    clang-24
powerpc                warp_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261218    gcc-8.5.0
powerpc64    randconfig-2001-20261218    gcc-8.5.0
powerpc64    randconfig-2002-20261218    gcc-8.5.0
powerpc64    randconfig-2003-20261218    clang-18
powerpc64    randconfig-2004-20261218    clang-18
powerpc64    randconfig-2200-20261218    gcc-8.5.0  smatch
powerpc64    randconfig-2200-20261219    clang-21   smatch
powerpc64   randconfig-r2100-20261218    clang-18   cocci
powerpc64   randconfig-r2102-20261218    clang-18   cocci
powerpc64   randconfig-r2106-20261218    gcc-8.5.0  cocci
powerpc64   randconfig-r2109-20261218    gcc-13     cocci
powerpc64   randconfig-r2111-20261218    clang-24   cocci
powerpc64   randconfig-r2304-20261218    gcc-14     sparse
powerpc64   randconfig-r2307-20261218    gcc-16.2.0 sparse
powerpc64   randconfig-r2310-20261218    clang-24   sparse
riscv                    alldefconfig    gcc-16.2.0
riscv                     allnoconfig    clang-19
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261218    clang-17
riscv        randconfig-2001-20261218    clang-17
riscv        randconfig-2002-20261218    clang-17
riscv        randconfig-2003-20261218    clang-17
riscv        randconfig-2004-20261218    clang-17
riscv        randconfig-2005-20261218    clang-17
riscv        randconfig-2006-20261218    gcc-9.5.0
riscv        randconfig-2006-20261219    gcc-16.2.0
riscv        randconfig-2007-20261218    gcc-9.5.0
riscv        randconfig-2007-20261219    gcc-16.2.0
riscv        randconfig-2200-20261218    clang-17   smatch
riscv        randconfig-2200-20261219    gcc-12.5.0 smatch
riscv       randconfig-r2107-20261218    gcc-8.5.0  cocci
riscv       randconfig-r2301-20261218    gcc-10.5.0 sparse
riscv       randconfig-r2310-20261218    gcc-13.5.0 sparse
s390                      allnoconfig    clang-19
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261218    clang-24
s390         randconfig-2000-20261219    gcc-12.5.0
s390         randconfig-2001-20261218    clang-24
s390         randconfig-2001-20261219    gcc-12.5.0
s390         randconfig-2002-20261218    clang-24
s390         randconfig-2002-20261219    gcc-12.5.0
s390         randconfig-2003-20261218    clang-24
s390         randconfig-2003-20261219    gcc-12.5.0
s390         randconfig-2004-20261218    clang-24
s390         randconfig-2004-20261219    gcc-12.5.0
s390         randconfig-2005-20261218    clang-24
s390         randconfig-2005-20261219    gcc-12.5.0
s390         randconfig-2006-20261218    gcc-9.5.0
s390         randconfig-2006-20261219    gcc-16.2.0
s390         randconfig-2007-20261218    gcc-9.5.0
s390         randconfig-2007-20261219    gcc-16.2.0
s390         randconfig-2200-20261218    clang-17   smatch
s390         randconfig-2200-20261219    clang-17   smatch
s390        randconfig-r2103-20261219    clang-24   cocci
s390        randconfig-r2104-20261218    gcc-13.5.0 cocci
s390        randconfig-r2105-20261218    gcc-13.5.0 cocci
s390        randconfig-r2302-20261218    gcc-14     sparse
s390        randconfig-r2305-20261218    gcc-10.5.0 sparse
s390        randconfig-r2305-20261218    gcc-14     sparse
s390        randconfig-r2309-20261218    clang-24   sparse
sh                        allnoconfig    clang-19
sh                          defconfig    gcc-14
sh                edosk7705_defconfig    gcc-16.2.0
sh                     espt_defconfig    gcc-16.2.0
sh                  kfr2r09_defconfig    gcc-16.2.0
sh                  landisk_defconfig    gcc-16.2.0
sh           randconfig-2000-20261218    gcc-10.5.0
sh           randconfig-2001-20261218    gcc-10.5.0
sh           randconfig-2002-20261218    gcc-10.5.0
sh           randconfig-2003-20261218    gcc-10.5.0
sh           randconfig-2004-20261218    gcc-10.5.0
sh           randconfig-2005-20261218    gcc-10.5.0
sh           randconfig-2006-20261218    gcc-9.5.0
sh           randconfig-2006-20261219    gcc-16.2.0
sh           randconfig-2007-20261218    gcc-9.5.0
sh           randconfig-2007-20261219    gcc-16.2.0
sh           randconfig-2200-20261218    gcc-16.2.0 smatch
sh           randconfig-2200-20261219    gcc-13.5.0 smatch
sh          randconfig-r2106-20261218    clang-24   cocci
sh          randconfig-r2110-20261218    gcc-8.5.0  cocci
sh          randconfig-r2111-20261218    gcc-13     cocci
sh          randconfig-r2311-20261218    gcc-13.5.0 sparse
sh                  rsk7201_defconfig    gcc-16.2.0
sh                   se7206_defconfig    gcc-16.2.0
sh           secureedge5410_defconfig    gcc-16.2.0
sh                sh7763rdp_defconfig    clang-24
sparc                     allnoconfig    clang-19
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261218    clang-22
sparc        randconfig-2000-20261219    gcc-14
sparc        randconfig-2001-20261218    clang-22
sparc        randconfig-2001-20261219    gcc-14
sparc        randconfig-2002-20261218    clang-17
sparc        randconfig-2002-20261219    gcc-15.3.0
sparc        randconfig-2003-20261218    clang-17
sparc        randconfig-2003-20261219    gcc-15.3.0
sparc        randconfig-2200-20261218    gcc-8.5.0  smatch
sparc       randconfig-r2100-20261218    gcc-13.5.0 cocci
sparc       randconfig-r2101-20261218    gcc-13.5.0 cocci
sparc       randconfig-r2108-20261218    gcc-8.5.0  cocci
sparc       randconfig-r2109-20261218    clang-24   cocci
sparc       randconfig-r2110-20261218    clang-24   cocci
sparc       randconfig-r2309-20261218    gcc-13.5.0 sparse
sparc               sparc64_defconfig    clang-24
sparc               sparc64_defconfig    gcc-16.2.0
sparc64                  alldefconfig    clang-24
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261218    clang-22
sparc64      randconfig-2000-20261219    gcc-14
sparc64      randconfig-2001-20261218    clang-22
sparc64      randconfig-2001-20261219    gcc-14
sparc64      randconfig-2002-20261218    clang-17
sparc64      randconfig-2002-20261219    gcc-15.3.0
sparc64      randconfig-2003-20261218    clang-17
sparc64      randconfig-2003-20261219    gcc-15.3.0
sparc64      randconfig-2200-20261218    gcc-8.5.0  smatch
sparc64      randconfig-2200-20261219    clang-24   smatch
sparc64     randconfig-r2101-20261219    clang-24   cocci
sparc64     randconfig-r2310-20261218    gcc-16.2.0 sparse
um                        allnoconfig    clang-19
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261218    clang-22
um           randconfig-2000-20261219    gcc-14
um           randconfig-2001-20261218    clang-22
um           randconfig-2001-20261219    gcc-14
um           randconfig-2002-20261218    clang-17
um           randconfig-2002-20261219    gcc-15.3.0
um           randconfig-2003-20261218    clang-17
um           randconfig-2003-20261219    gcc-15.3.0
um           randconfig-2200-20261218    clang-17   smatch
um           randconfig-2200-20261219    gcc-14     smatch
um          randconfig-r2100-20261218    gcc-14     cocci
um          randconfig-r2100-20261219    clang-24   cocci
um          randconfig-r2102-20261218    gcc-13.5.0 cocci
um          randconfig-r2107-20261218    clang-24   cocci
um          randconfig-r2110-20261218    gcc-13     cocci
um          randconfig-r2111-20261218    gcc-11.5.0 cocci
um          randconfig-r2301-20261218    gcc-14     sparse
um          randconfig-r2304-20261218    gcc-10.5.0 sparse
um                   x86_64_defconfig    gcc-14
x86_64                    allnoconfig    clang-19
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261218    clang-23
x86_64       randconfig-2001-20261218    clang-23
x86_64       randconfig-2002-20261218    clang-23
x86_64       randconfig-2003-20261218    clang-23
x86_64       randconfig-2004-20261218    clang-23
x86_64       randconfig-2005-20261218    clang-23
x86_64       randconfig-2006-20261218    gcc-14
x86_64       randconfig-2007-20261218    gcc-14
x86_64       randconfig-2008-20261218    gcc-14
x86_64       randconfig-2009-20261218    gcc-14
x86_64       randconfig-2010-20261218    gcc-14
x86_64       randconfig-2011-20261218    gcc-14
x86_64       randconfig-2100-20261218    clang-23   cocci
x86_64       randconfig-2101-20261218    clang-23   cocci
x86_64       randconfig-2102-20261218    clang-23   cocci
x86_64       randconfig-2103-20261218    clang-23   cocci
x86_64       randconfig-2104-20261218    clang-23   cocci
x86_64       randconfig-2105-20261218    clang-23   cocci
x86_64       randconfig-2200-20261218    clang-23   smatch
x86_64       randconfig-2200-20261219    clang-23   smatch
x86_64       randconfig-2300-20261218    clang-23   sparse
x86_64       randconfig-2301-20261218    clang-23   sparse
x86_64       randconfig-2302-20261218    clang-23   sparse
x86_64      randconfig-r2100-20261218    gcc-11.5.0 cocci
x86_64      randconfig-r2103-20261218    gcc-14     cocci
x86_64      randconfig-r2105-20261218    clang-17   cocci
x86_64      randconfig-r2105-20261218    gcc-14     cocci
x86_64      randconfig-r2107-20261218    clang-24   cocci
x86_64      randconfig-r2300-20261218    gcc-14     sparse
x86_64      randconfig-r2302-20261218    gcc-14     sparse
x86_64      randconfig-r2304-20261218    gcc-14     sparse
x86_64      randconfig-r2305-20261218    gcc-14     sparse
x86_64      randconfig-r2306-20261218    gcc-13.5.0 sparse
x86_64                       rhel-9.4    clang-23
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    clang-23
x86_64            rhel-9.4-kselftests    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa                    allnoconfig    clang-19
xtensa        generic_kc705_defconfig    gcc-16.2.0
xtensa                  iss_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261218    gcc-16.2.0
xtensa       randconfig-2000-20261219    gcc-15.3.0
xtensa       randconfig-2001-20261218    gcc-16.2.0
xtensa       randconfig-2001-20261219    gcc-15.3.0
xtensa       randconfig-2002-20261218    clang-17
xtensa       randconfig-2002-20261219    gcc-15.3.0
xtensa       randconfig-2003-20261218    clang-17
xtensa       randconfig-2003-20261219    gcc-15.3.0
xtensa       randconfig-2200-20261218    gcc-8.5.0  smatch
xtensa       randconfig-2200-20261219    gcc-8.5.0  smatch
xtensa      randconfig-r2103-20261218    gcc-13.5.0 cocci
xtensa      randconfig-r2104-20261218    gcc-11.5.0 cocci
xtensa      randconfig-r2104-20261218    gcc-13.5.0 cocci
xtensa      randconfig-r2111-20261218    gcc-8.5.0  cocci
xtensa            smp_lx200_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
