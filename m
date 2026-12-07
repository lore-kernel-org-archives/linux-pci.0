Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605891;
	b=kwDgkoA59kdfy3fHTYorqTwpCmr4bqZyikG6pMhYt6anPqL1TRTsYnKryV6FrSLF8qox
	 qU5/2ku8Q05jUnuWJnGqr8EErP8blzTcXIye3sGdOEW6xrv8em8Go/7PbVJw+1f/gx7ex
	 LWfV78VDIRJvU+6A3QsmGP7dk0C4Y57tvl8p7jmukuDQ0++4i6FCYiAgeeFqroZEIiIcF
	 cYmYdgjcttXIX4tLejNQfpfAd1CXNtgx416+fHTBs2W4SqqhZNf9LDxYil1tmfzxyDY1w
	 qDJES8t3wzc9KWpJL++wV5z/mYkW8H25rZ/iw167JE7+5+ixWGOtLAlhesza7gznhbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605891;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=m21zRuf0En92+oUZ/zrcdNkvo5+df1kxCLR2gOwk+TU=;
	b=aP6vq8P4WRoM0L7R5YXPjJRaWFNiO00g83wm7/JLMi69zZba2A95tkpSRYq3CYNVxv/j
	 VGTCVtLDyFrxJp1q8MJTiMfzouHfS8h7WN2R5tJRlYUCvP8CbU8FrGQrDH3jixrcYVebG
	 VFn16rfD2tVgMyYBEAKAhZ4oJMLPb7LPJJhlCy4ru/nmPKjFDLyNBQKPG1e6XOCUxJvao
	 OHLLj89fS89PDcO6tHRXrH5AIaQc1hQ/CxEPjAbvbz1DYXfEMtnSClI1wmWWirt4f4cJm
	 ZoAZ5khX5z2Ib6y+rONxO/YEKCe3MX1Zt8n65tsIdM5JBFRylZVdV7hXbaMSPoG1WxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZgBzdzjZ;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E9D2606A31F
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 01:11:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E9D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZgBzdzjZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796605891; x=1828141891;
  h=date:from:to:cc:subject:message-id;
  bh=m21zRuf0En92+oUZ/zrcdNkvo5+df1kxCLR2gOwk+TU=;
  b=ZgBzdzjZZOWRO1+qcMRGxeo3KY6a/8G5ol6WJL3hjd8fxZ0i9BHDoGme
   QoWntlXkj9QxxN769UoAMctjTg2L1EbRu6lato8BBRtNZqsdYMCIY959S
   0aprMWKbLK+T/7E3aaIQ/JonfIXrLypUK27etZhTRpXZjLKF9HHXQaQpA
   xTXkzr9Q9hm/wUJi5QCpe5WkfAwlYyxHElacwvj+Lmmu8oiETX2pkP8ap
   73J/jwTzKqM3wLlGRA9m69C1vb3xQLKS4AFSQAbup5L1A6sGNZNUfOyzv
   H7BaaACvNHUYZ6nEWn3ApcevPAuCdRqdJnQlnUZselka+IN05YucLU6hg
   Q==;
X-CSE-ConnectionGUID: 641JDo99R6yD8OQ0Z56VDg==
X-CSE-MsgGUID: /HWNX4T4QhejftoIoqbjsg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5583838"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5583838"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 17:11:31 -0800
X-CSE-ConnectionGUID: Bvqtzhb1QHiR8W6wzbZJAA==
X-CSE-MsgGUID: DH+0+36iR6G9Zu2TQuc0eA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14379564"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa005.jf.intel.com with ESMTP; 06 Dec 2026 17:11:29 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaNGJ-00000001odz-0p8z;
	Mon, 07 Dec 2026 01:11:27 +0000
Date: Mon, 07 Dec 2026 09:11:21 +0800
From: kernel test robot <lkp@intel.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org
Subject: [pci:enumeration] BUILD SUCCESS
 098c9acc76b1bbf3970f0413052719c6fc30ad1e
Message-ID: <20261207091121.tQjp36Jr-lkp@intel.com>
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
branch HEAD: 098c9acc76b1bbf3970f0413052719c6fc30ad1e  PCI: Don't read config space of disconnected devices in ext cap search

elapsed time: 759m

configs tested: 355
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
alpha                randconfig-r2305-20261206    gcc-8.5.0  sparse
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
arc                  randconfig-r2301-20261206    gcc-8.5.0  sparse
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
arm                  randconfig-r2302-20261206    gcc-8.5.0  sparse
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
hexagon              randconfig-r2303-20261206    gcc-8.5.0  sparse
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
i386                 randconfig-r2104-20261206    clang-24   cocci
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
microblaze           randconfig-r2102-20261206    clang-24   cocci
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
openrisc             randconfig-r2304-20261206    gcc-8.5.0  sparse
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
s390                 randconfig-r2105-20261206    clang-24   cocci
s390                 randconfig-r2300-20261206    gcc-8.5.0  sparse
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
sh                   randconfig-r2100-20261206    clang-24   cocci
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
um                   randconfig-r2101-20261206    clang-24   cocci
um                   randconfig-r2102-20261206    clang-24   cocci
um                   randconfig-r2103-20261206    clang-24   cocci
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
