Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605952;
	b=OxRPWMOed/hES/irMqLWRadoBaPgrm7Uutlq6I1lDI8AAvjdlcyHjKhKuWjdLKAsTpT6
	 yhxOmR26qxK7cKedc5TBjj9USqMQDFlm15WePs341l+2cKWgKUFvRZm8kGJDKzwTKl9bO
	 OllujCPgBKXjR9YJiFecWU0wOw+6aqYY1/xLwiKvSgGm4gxKXWcOdTtAck1X4JqqBMIgu
	 rKTMrP62KTPes5Ay8AN3IS/OI/qsqKo0x1dNCKPKCxszd51h4uavfMghEIDsZrw5oBQYy
	 c0d12+unPTl5AAxTVq0xu3WuAoG2SR62PcdwxaYl6j1HY6ShRFRYBAzcSq2hECF8oTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605952;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=oOKmbN9w+11ptM/msoa9w6EBXaX7gOWShk76gWy/y0w=;
	b=IdzM318Ex7JXwJFhg1dIUhQpmASuiGoUIRVXEALEQJhqlLvImgcAFpjTf0tXF9U+gy0C
	 rKKuPJCdr8ZCQ7EnNIdZbh+tYj/VbEXqy8llulPAlOyETWLRmqdUz9gcsJh07VEzfIDI7
	 O7f99eqY0XXhtYCv2cI4oSYFaCwSoBZLszzBQAn6iffPdKcw9fKanNvB50NRqijPIvZqX
	 c/3eMKlrv4HWq5l1HTMg7xD66QAS+dWfMHKb3r1Id5S0drKsQHVGlyyh9pKHt2VGH+8Ge
	 K8UTORcqn6TUBnVkoYxGS/kfBmgqryaGQpRcZP6PTeqnLzRC9ew9HW1LjC7/u36+g1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UGwwxa6w;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 298E7606A324
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 01:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 298E7606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UGwwxa6w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796605952; x=1828141952;
  h=date:from:to:cc:subject:message-id;
  bh=oOKmbN9w+11ptM/msoa9w6EBXaX7gOWShk76gWy/y0w=;
  b=UGwwxa6wxrwxES8g5FdGmfzLUIeJ2uXW9L/Zbzie5BSiJaJr0fuVUPzp
   vKZ3Chffc56w1JryZAxKuHMHFZNIgKX9vXz9BACfAvgyvk4hI7AgSdwyd
   83jBkd8mHVSw1W6ZP/Ge9vcoA/+/CW0dvxku3CcPsXhf6Mf6ufc7ZGnMY
   8hkf9WBMvmaGnnai+idin41qmiYTh2YYw3dajyZ4YWzT62Ios5yhkfuxz
   C1+93CO8kgKdF6UiG/wBnZ2Ft0UVGAN9SCKj+FLmvg5WLLyRouB9/02JP
   Oy0mV2fJ4YufATlIpRIJlyOX+j9ik6qgzVF4LfuivhkrLqKbU7ev6pSA7
   A==;
X-CSE-ConnectionGUID: dhPbfOqQQJibQaPId8X7gA==
X-CSE-MsgGUID: qYSwNormS/i0J1Xo+bwwgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5413205"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5413205"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 17:12:31 -0800
X-CSE-ConnectionGUID: oYKV621+TY2T8LHf2zem/A==
X-CSE-MsgGUID: H06KUf0SRfKx0TUDnpfF9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14773838"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa001.jf.intel.com with ESMTP; 06 Dec 2026 17:12:29 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaNHH-00000001oe7-12bP;
	Mon, 07 Dec 2026 01:12:27 +0000
Date: Mon, 07 Dec 2026 09:11:56 +0800
From: kernel test robot <lkp@intel.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org
Subject: [pci:pm] BUILD SUCCESS
 86ac6bb68b57bc09f38bd80556d80111661b58ff
Message-ID: <20261207091156.vaqL8b0N-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git pm
branch HEAD: 86ac6bb68b57bc09f38bd80556d80111661b58ff  PCI/PME: Resume Catlow Lake Root Ports on PME with PME Status clear

elapsed time: 760m

configs tested: 290
configs skipped: 3

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2200-20261206    gcc-11.5.0 smatch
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
i386                  randconfig-2200-20261206    clang-22   smatch
i386                 randconfig-r2100-20261206    clang-24   cocci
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
m68k                  randconfig-2200-20261206    gcc-10.5.0 smatch
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2200-20261206    gcc-15.3.0 smatch
microblaze           randconfig-r2104-20261206    clang-24   cocci
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                       loongson1_defconfig    gcc-16.2.0
mips                       malta_kvm_defconfig    clang-17
mips                       maltaaprp_defconfig    clang-17
mips                  randconfig-2200-20261206    clang-21   smatch
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261206    gcc-10.5.0
nios2                 randconfig-1000-20261207    gcc-11.5.0
nios2                 randconfig-1001-20261206    gcc-10.5.0
nios2                 randconfig-1001-20261207    gcc-11.5.0
nios2                 randconfig-2200-20261206    gcc-11.5.0 smatch
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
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
powerpc               randconfig-2200-20261206    gcc-8.5.0  smatch
powerpc                      skiroot_defconfig    gcc-16.2.0
powerpc64             randconfig-1000-20261206    gcc-8.5.0
powerpc64             randconfig-1000-20261207    clang-24
powerpc64             randconfig-1001-20261206    gcc-8.5.0
powerpc64             randconfig-1001-20261207    clang-24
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
sparc                randconfig-r2111-20261206    gcc-12.5.0 cocci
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
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    gcc-14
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
