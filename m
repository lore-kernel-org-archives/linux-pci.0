Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796700521;
	b=vUTQ/Z4sqzdVw3jU4ZJfh2YKyh4T90RBopK735fgjex224vUnE+9PBl3wx10RuHIXOVk
	 ylPJ0+l+9IdIZHQT8xniWlhO9LE4TuoAU/ZE3Qvuu+6hfq/LqaKhtiZ1bYM8cDThZviTP
	 iHDqZE77jVXO0Hdv7Sc2yoL6r33SHvg3wIDsf9Q8ErjF5VgOfXC9bXV9fwY2AwURuTvUI
	 PIAlKbE2RBdQ+eVfdrhJX9fDpgUGNTGSBSJf9O+IxjqfExYz/ksKM1lGPB1VY/KUsgT1D
	 09QCuMaO4nzpoCNRtUemEv0kkC+eRlgt+mEm8Z9BEkhtbCIyxWmMF6NA34BKqZ4Ry4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700521;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=yAZ+dr1XtZy3X71nNKN3RrYkI9EiqthFQr1J7+9KeBc=;
	b=Jrl58DhEbdmHxw3ZTCIJ73M9JSpPruGV7rC9kv69wI9exhBYibeW0jmW+slQ6/u65nod
	 CqyPI9NBL6pN+e1W4xtwEqWEa0nh+dpmb+ENmLpyWaqedfg6mcCEPCSVSpdwlH9CqPIz5
	 zawYkJ6JgHEHwUVVJn8E+PCvXo/Ur+EkqMqJAzJtkiG6zbQbimvvWLv6X3j3hwnM/P29p
	 uHVyOXJ+peVRvYDKyENgyqkb9d5cmirrNL+TKVjPzXAiCVGSkJrtrO+ViAKq60h80fW/x
	 mgotVlxwMNETks5Sow3vbtgWD5KsQDfOOQucxs9FPMS0gmUVQamp83GwJ5sBya3Ovrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cO8GGDeS;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC237606A31D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 03:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC237606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cO8GGDeS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796700520; x=1828236520;
  h=date:from:to:cc:subject:message-id;
  bh=yAZ+dr1XtZy3X71nNKN3RrYkI9EiqthFQr1J7+9KeBc=;
  b=cO8GGDeSp7e+IGaRbR5659cPBXWFwYuafqV2MYKJJi7sjpOvFokZlksH
   1Qr1UH2Pw4rM+/eebu6MOYtRDnCYF9DJuTvwdzUnBsYecFdLgnfBG1LHD
   BpAkb5X9eOuFwxyl2MyXsifllh8rq3yC342psPerVq0+fU/snCxdaubtj
   gIu4pBitZ889s9k7vCbpLIDz5HOjvSFX2KEYpS2iFjS3+en3zuXXmZ5M5
   aBrGgoqMW16nKt7CTIHz1ARTKq4OXZrc3lqjIy4ysP+7HQE3W05Cw2KJ2
   iMWC4NPbAb6MhiS//FhM/gKIzEjBu/PjUv9dGXyH/L7w8lbppMqSJsB/h
   g==;
X-CSE-ConnectionGUID: 3lSkpuVmSIW4uITVHcOFMQ==
X-CSE-MsgGUID: cGAXxW0sRvKSh0KBu1ru5Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5654238"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5654238"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 19:28:35 -0800
X-CSE-ConnectionGUID: yUjruvMcQ7aIrwCE8hfxKw==
X-CSE-MsgGUID: J1O5+SkAQN+xkp1YL+GKrw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14900230"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 07 Dec 2026 19:28:33 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xalsV-00000001r2X-19oq;
	Tue, 08 Dec 2026 03:28:31 +0000
Date: Tue, 08 Dec 2026 11:28:12 +0800
From: kernel test robot <lkp@intel.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org
Subject: [pci:cardbus] BUILD SUCCESS
 53a2d0b07dd00e8999feb3babb0595bc289fc992
Message-ID: <20261208112812.pMllTg4O-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git cardbus
branch HEAD: 53a2d0b07dd00e8999feb3babb0595bc289fc992  PCI: Move CardBus resource names to setup-cardbus.c

elapsed time: 1074m

configs tested: 480
configs skipped: 17

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                 randconfig-2000-20261206    gcc-15.3.0
alpha                 randconfig-2000-20261207    gcc-10.5.0
alpha                 randconfig-2001-20261206    gcc-15.3.0
alpha                 randconfig-2001-20261207    gcc-10.5.0
alpha                 randconfig-2200-20261206    gcc-11.5.0 smatch
alpha                 randconfig-2200-20261207    gcc-10.5.0 smatch
alpha                randconfig-r2102-20261207    gcc-15.3.0 cocci
alpha                randconfig-r2102-20261207    gcc-8.5.0  cocci
alpha                randconfig-r2106-20261207    clang-24   cocci
alpha                randconfig-r2305-20261207    gcc-12.5.0 sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                   randconfig-2000-20261207    gcc-12.5.0
arc                   randconfig-2001-20261207    gcc-12.5.0
arc                   randconfig-2002-20261207    gcc-12.5.0
arc                   randconfig-2003-20261207    gcc-12.5.0
arc                   randconfig-2004-20261207    gcc-12.5.0
arc                   randconfig-2005-20261207    gcc-12.5.0
arc                   randconfig-2200-20261206    gcc-15.3.0 smatch
arc                   randconfig-2200-20261207    gcc-8.5.0  smatch
arc                  randconfig-r2101-20261207    gcc-16.2.0 cocci
arc                  randconfig-r2101-20261207    gcc-8.5.0  cocci
arc                  randconfig-r2102-20261207    gcc-16.2.0 cocci
arc                  randconfig-r2104-20261206    clang-17   cocci
arc                  randconfig-r2109-20261207    clang-24   cocci
arc                  randconfig-r2111-20261207    clang-24   cocci
arc                  randconfig-r2305-20261207    gcc-15.3.0 sparse
arc                  randconfig-r2309-20261207    gcc-14     sparse
arc                  randconfig-r2311-20261207    gcc-16.2.0 sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                   randconfig-2000-20261206    clang-17
arm                   randconfig-2000-20261207    clang-24
arm                   randconfig-2001-20261206    clang-17
arm                   randconfig-2001-20261207    clang-24
arm                   randconfig-2002-20261206    clang-17
arm                   randconfig-2002-20261207    clang-24
arm                   randconfig-2200-20261206    clang-24   smatch
arm                   randconfig-2200-20261207    clang-24   smatch
arm                  randconfig-r2103-20261207    gcc-8.5.0  cocci
arm                  randconfig-r2105-20261207    gcc-16.2.0 cocci
arm                  randconfig-r2106-20261207    gcc-11.5.0 cocci
arm                  randconfig-r2107-20261207    gcc-16.2.0 cocci
arm                  randconfig-r2109-20261207    gcc-12     cocci
arm                  randconfig-r2304-20261207    clang-24   sparse
arm                  randconfig-r2309-20261207    gcc-11.5.0 sparse
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                 randconfig-1000-20261207    gcc-10.5.0
arm64                 randconfig-1001-20261207    gcc-10.5.0
arm64                 randconfig-1002-20261207    gcc-10.5.0
arm64                 randconfig-1003-20261207    gcc-10.5.0
arm64                 randconfig-2000-20261206    clang-17
arm64                 randconfig-2000-20261207    clang-24
arm64                 randconfig-2001-20261206    clang-17
arm64                 randconfig-2001-20261207    clang-24
arm64                 randconfig-2002-20261206    clang-17
arm64                 randconfig-2002-20261207    clang-24
arm64                 randconfig-2200-20261206    clang-24   smatch
arm64                 randconfig-2200-20261207    gcc-8.5.0  smatch
arm64                randconfig-r2103-20261206    clang-17   cocci
arm64                randconfig-r2103-20261207    gcc-15.3.0 cocci
arm64                randconfig-r2104-20261207    gcc-8.5.0  cocci
arm64                randconfig-r2109-20261207    clang-24   cocci
arm64                randconfig-r2301-20261207    clang-24   sparse
arm64                randconfig-r2302-20261207    clang-24   sparse
arm64                randconfig-r2303-20261207    gcc-12.5.0 sparse
arm64                randconfig-r2306-20261207    gcc-14     sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                  randconfig-1000-20261207    gcc-10.5.0
csky                  randconfig-1001-20261207    gcc-10.5.0
csky                  randconfig-2000-20261206    clang-17
csky                  randconfig-2000-20261207    clang-17
csky                  randconfig-2001-20261206    clang-17
csky                  randconfig-2001-20261207    clang-17
csky                  randconfig-2200-20261206    gcc-15.3.0 smatch
csky                  randconfig-2200-20261207    gcc-14.4.0 smatch
csky                 randconfig-r2107-20261207    gcc-11.5.0 cocci
csky                 randconfig-r2107-20261207    gcc-8.5.0  cocci
csky                 randconfig-r2111-20261207    clang-24   cocci
csky                 randconfig-r2306-20261207    gcc-14     sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon               randconfig-2000-20261206    clang-17
hexagon               randconfig-2000-20261207    clang-17
hexagon               randconfig-2001-20261206    clang-17
hexagon               randconfig-2001-20261207    clang-17
hexagon               randconfig-2200-20261206    clang-17   smatch
hexagon               randconfig-2200-20261207    clang-17   smatch
hexagon              randconfig-r2100-20261207    gcc-15.3.0 cocci
hexagon              randconfig-r2100-20261207    gcc-16.2.0 cocci
hexagon              randconfig-r2101-20261206    clang-17   cocci
hexagon              randconfig-r2108-20261207    gcc-16.2.0 cocci
hexagon              randconfig-r2110-20261207    gcc-16.2.0 cocci
hexagon              randconfig-r2111-20261207    gcc-12     cocci
hexagon              randconfig-r2300-20261207    gcc-12.5.0 sparse
hexagon              randconfig-r2302-20261207    gcc-12.5.0 sparse
hexagon              randconfig-r2311-20261207    gcc-16.2.0 sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386                  randconfig-1000-20261207    gcc-14
i386                  randconfig-1001-20261207    gcc-14
i386                  randconfig-1002-20261207    gcc-14
i386                  randconfig-1003-20261207    gcc-14
i386                  randconfig-1004-20261207    gcc-14
i386                  randconfig-1005-20261207    gcc-14
i386                  randconfig-1006-20261207    gcc-14
i386                  randconfig-2000-20261206    clang-22
i386                  randconfig-2000-20261207    gcc-14
i386                  randconfig-2001-20261206    clang-22
i386                  randconfig-2001-20261207    gcc-14
i386                  randconfig-2002-20261206    clang-22
i386                  randconfig-2002-20261207    gcc-14
i386                  randconfig-2003-20261206    clang-22
i386                  randconfig-2003-20261207    gcc-14
i386                  randconfig-2004-20261206    clang-22
i386                  randconfig-2004-20261207    gcc-14
i386                  randconfig-2005-20261206    clang-22
i386                  randconfig-2005-20261207    gcc-14
i386                  randconfig-2100-20261206    gcc-14     cocci
i386                  randconfig-2100-20261207    clang-22   cocci
i386                  randconfig-2101-20261206    gcc-14     cocci
i386                  randconfig-2101-20261207    clang-22   cocci
i386                  randconfig-2102-20261206    gcc-14     cocci
i386                  randconfig-2102-20261207    clang-22   cocci
i386                  randconfig-2103-20261206    gcc-14     cocci
i386                  randconfig-2103-20261207    clang-22   cocci
i386                  randconfig-2104-20261206    gcc-14     cocci
i386                  randconfig-2104-20261207    clang-22   cocci
i386                  randconfig-2105-20261206    gcc-14     cocci
i386                  randconfig-2105-20261207    clang-22   cocci
i386                  randconfig-2200-20261206    clang-22   smatch
i386                  randconfig-2200-20261207    clang-22   smatch
i386                  randconfig-2300-20261207    clang-22   sparse
i386                  randconfig-2301-20261207    clang-22   sparse
i386                  randconfig-2302-20261207    clang-22   sparse
i386                 randconfig-r2100-20261207    gcc-16.2.0 cocci
i386                 randconfig-r2103-20261207    gcc-16.2.0 cocci
i386                 randconfig-r2106-20261207    gcc-16.2.0 cocci
i386                 randconfig-r2107-20261207    clang-24   cocci
i386                 randconfig-r2111-20261207    gcc-16.2.0 cocci
i386                 randconfig-r2310-20261207    gcc-14     sparse
i386                 randconfig-r2310-20261207    gcc-16.2.0 sparse
i386                 randconfig-r2311-20261207    gcc-11.5.0 sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-2000-20261206    clang-19
loongarch             randconfig-2000-20261207    gcc-16.2.0
loongarch             randconfig-2001-20261206    clang-19
loongarch             randconfig-2001-20261207    gcc-16.2.0
loongarch             randconfig-2200-20261206    gcc-16.2.0 smatch
loongarch             randconfig-2200-20261207    clang-24   smatch
loongarch            randconfig-r2105-20261207    gcc-8.5.0  cocci
loongarch            randconfig-r2106-20261207    gcc-12     cocci
loongarch            randconfig-r2107-20261207    gcc-16.2.0 cocci
loongarch            randconfig-r2108-20261207    clang-24   cocci
loongarch            randconfig-r2108-20261207    gcc-8.5.0  cocci
loongarch            randconfig-r2109-20261207    gcc-14     cocci
loongarch            randconfig-r2310-20261207    gcc-8.5.0  sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261206    gcc-15.3.0
m68k                  randconfig-2000-20261207    gcc-10.5.0
m68k                  randconfig-2001-20261206    gcc-15.3.0
m68k                  randconfig-2001-20261207    gcc-10.5.0
m68k                  randconfig-2200-20261206    gcc-10.5.0 smatch
m68k                  randconfig-2200-20261207    gcc-11.5.0 smatch
m68k                 randconfig-r2102-20261207    gcc-16.2.0 cocci
m68k                 randconfig-r2106-20261207    clang-24   cocci
m68k                 randconfig-r2302-20261207    gcc-15.3.0 sparse
m68k                 randconfig-r2309-20261207    gcc-16.2.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261206    gcc-15.3.0
microblaze            randconfig-2000-20261207    gcc-10.5.0
microblaze            randconfig-2001-20261206    gcc-15.3.0
microblaze            randconfig-2001-20261207    gcc-10.5.0
microblaze            randconfig-2200-20261206    gcc-15.3.0 smatch
microblaze            randconfig-2200-20261207    gcc-14.4.0 smatch
microblaze           randconfig-r2107-20261207    gcc-12     cocci
microblaze           randconfig-r2108-20261207    gcc-16.2.0 cocci
microblaze           randconfig-r2110-20261207    gcc-8.5.0  cocci
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                  randconfig-2000-20261207    gcc-16.2.0
mips                  randconfig-2001-20261207    gcc-16.2.0
mips                  randconfig-2002-20261207    gcc-16.2.0
mips                  randconfig-2200-20261206    clang-21   smatch
mips                  randconfig-2200-20261207    gcc-8.5.0  smatch
mips                 randconfig-r2100-20261207    gcc-16.2.0 cocci
mips                 randconfig-r2102-20261207    gcc-16.2.0 cocci
mips                 randconfig-r2103-20261207    gcc-16.2.0 cocci
mips                 randconfig-r2104-20261207    gcc-15.3.0 cocci
mips                 randconfig-r2106-20261207    gcc-14     cocci
mips                 randconfig-r2110-20261206    clang-24   cocci
mips                 randconfig-r2111-20261207    gcc-8.5.0  cocci
mips                 randconfig-r2309-20261207    gcc-8.5.0  sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261206    clang-19
nios2                 randconfig-2000-20261207    gcc-16.2.0
nios2                 randconfig-2001-20261206    clang-19
nios2                 randconfig-2001-20261207    gcc-16.2.0
nios2                 randconfig-2200-20261206    gcc-11.5.0 smatch
nios2                 randconfig-2200-20261207    gcc-8.5.0  smatch
nios2                randconfig-r2104-20261207    clang-17   cocci
nios2                randconfig-r2106-20261207    gcc-8.5.0  cocci
nios2                randconfig-r2107-20261207    clang-17   cocci
nios2                randconfig-r2110-20261207    gcc-11.5.0 cocci
nios2                randconfig-r2110-20261207    gcc-16.2.0 cocci
nios2                randconfig-r2300-20261207    gcc-13.5.0 sparse
nios2                randconfig-r2300-20261207    gcc-15.3.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc              randconfig-2000-20261207    gcc-16.2.0
openrisc              randconfig-2001-20261207    gcc-16.2.0
openrisc              randconfig-2002-20261207    gcc-16.2.0
openrisc              randconfig-2200-20261206    gcc-11.5.0 smatch
openrisc              randconfig-2200-20261207    gcc-16.2.0 smatch
openrisc             randconfig-r2102-20261206    clang-17   cocci
openrisc             randconfig-r2103-20261207    gcc-8.5.0  cocci
openrisc             randconfig-r2104-20261207    gcc-16.2.0 cocci
openrisc             randconfig-r2105-20261207    gcc-8.5.0  cocci
openrisc             randconfig-r2305-20261207    gcc-13.5.0 sparse
openrisc             randconfig-r2308-20261207    gcc-14     sparse
openrisc             randconfig-r2308-20261207    gcc-16.2.0 sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                            allyesconfig    gcc-16.2.0
parisc                randconfig-2000-20261206    clang-19
parisc                randconfig-2000-20261207    gcc-16.2.0
parisc                randconfig-2001-20261206    clang-19
parisc                randconfig-2001-20261207    gcc-16.2.0
parisc                randconfig-2200-20261206    gcc-9.5.0  smatch
parisc                randconfig-2200-20261207    gcc-16.2.0 smatch
parisc               randconfig-r2106-20261207    clang-17   cocci
parisc               randconfig-r2107-20261206    clang-24   cocci
parisc               randconfig-r2109-20261207    gcc-11.5.0 cocci
parisc               randconfig-r2300-20261207    gcc-15.3.0 sparse
parisc               randconfig-r2305-20261207    clang-24   sparse
parisc               randconfig-r2306-20261207    gcc-8.5.0  sparse
parisc               randconfig-r2309-20261207    gcc-14     sparse
parisc               randconfig-r2309-20261207    gcc-16.2.0 sparse
parisc               randconfig-r2311-20261207    gcc-14     sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc               randconfig-2000-20261206    gcc-8.5.0
powerpc               randconfig-2000-20261207    gcc-8.5.0
powerpc               randconfig-2001-20261206    gcc-8.5.0
powerpc               randconfig-2001-20261207    gcc-8.5.0
powerpc               randconfig-2002-20261206    gcc-8.5.0
powerpc               randconfig-2002-20261207    gcc-8.5.0
powerpc               randconfig-2200-20261206    gcc-8.5.0  smatch
powerpc               randconfig-2200-20261207    gcc-8.5.0  smatch
powerpc              randconfig-r2101-20261207    gcc-8.5.0  cocci
powerpc              randconfig-r2106-20261206    clang-24   cocci
powerpc              randconfig-r2108-20261206    clang-24   cocci
powerpc              randconfig-r2111-20261206    clang-24   cocci
powerpc              randconfig-r2111-20261207    gcc-11.5.0 cocci
powerpc              randconfig-r2111-20261207    gcc-14     cocci
powerpc              randconfig-r2307-20261207    gcc-14     sparse
powerpc              randconfig-r2307-20261207    gcc-8.5.0  sparse
powerpc              randconfig-r2308-20261207    gcc-8.5.0  sparse
powerpc              randconfig-r2311-20261207    gcc-14     sparse
powerpc64             randconfig-2000-20261206    gcc-8.5.0
powerpc64             randconfig-2000-20261207    gcc-8.5.0
powerpc64             randconfig-2001-20261206    gcc-8.5.0
powerpc64             randconfig-2001-20261207    gcc-8.5.0
powerpc64             randconfig-2002-20261206    gcc-8.5.0
powerpc64             randconfig-2002-20261207    gcc-8.5.0
powerpc64             randconfig-2200-20261206    clang-24   smatch
powerpc64             randconfig-2200-20261207    gcc-8.5.0  smatch
powerpc64            randconfig-r2101-20261207    gcc-15.3.0 cocci
powerpc64            randconfig-r2102-20261207    gcc-8.5.0  cocci
powerpc64            randconfig-r2108-20261207    clang-24   cocci
powerpc64            randconfig-r2110-20261207    clang-24   cocci
powerpc64            randconfig-r2110-20261207    gcc-12     cocci
powerpc64            randconfig-r2302-20261207    gcc-15.3.0 sparse
powerpc64            randconfig-r2306-20261207    gcc-16.2.0 sparse
powerpc64            randconfig-r2310-20261207    gcc-11.5.0 sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                 randconfig-1000-20261207    gcc-13.5.0
riscv                 randconfig-1001-20261207    gcc-13.5.0
riscv                 randconfig-2000-20261207    gcc-13.5.0
riscv                 randconfig-2001-20261207    gcc-13.5.0
riscv                 randconfig-2002-20261207    gcc-13.5.0
riscv                 randconfig-2003-20261207    gcc-13.5.0
riscv                 randconfig-2004-20261207    gcc-13.5.0
riscv                 randconfig-2005-20261207    gcc-13.5.0
riscv                 randconfig-2200-20261206    gcc-10.5.0 smatch
riscv                 randconfig-2200-20261207    gcc-8.5.0  smatch
riscv                randconfig-r2105-20261206    clang-17   cocci
riscv                randconfig-r2108-20261207    clang-17   cocci
riscv                randconfig-r2110-20261207    clang-17   cocci
riscv                randconfig-r2110-20261207    clang-24   cocci
riscv                randconfig-r2301-20261207    gcc-15.3.0 sparse
riscv                randconfig-r2308-20261207    gcc-11.5.0 sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                  randconfig-1000-20261207    gcc-13.5.0
s390                  randconfig-1001-20261207    gcc-13.5.0
s390                  randconfig-2000-20261206    clang-18
s390                  randconfig-2000-20261207    gcc-8.5.0
s390                  randconfig-2001-20261206    clang-18
s390                  randconfig-2001-20261207    gcc-8.5.0
s390                  randconfig-2002-20261206    clang-18
s390                  randconfig-2002-20261207    gcc-8.5.0
s390                  randconfig-2003-20261206    clang-18
s390                  randconfig-2003-20261207    gcc-8.5.0
s390                  randconfig-2004-20261206    clang-18
s390                  randconfig-2004-20261207    gcc-8.5.0
s390                  randconfig-2005-20261206    clang-18
s390                  randconfig-2005-20261207    gcc-8.5.0
s390                  randconfig-2200-20261207    gcc-11.5.0 smatch
s390                 randconfig-r2100-20261206    clang-17   cocci
s390                 randconfig-r2100-20261207    clang-17   cocci
s390                 randconfig-r2100-20261207    gcc-8.5.0  cocci
s390                 randconfig-r2108-20261207    gcc-11.5.0 cocci
s390                 randconfig-r2111-20261207    clang-17   cocci
s390                 randconfig-r2310-20261207    gcc-16.2.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                allyesconfig    gcc-16.2.0
sh                    randconfig-1000-20261207    gcc-13.5.0
sh                    randconfig-1001-20261207    gcc-13.5.0
sh                    randconfig-2000-20261207    gcc-16.2.0
sh                    randconfig-2001-20261207    gcc-16.2.0
sh                    randconfig-2002-20261207    gcc-16.2.0
sh                    randconfig-2003-20261207    gcc-16.2.0
sh                    randconfig-2004-20261207    gcc-16.2.0
sh                    randconfig-2005-20261207    gcc-16.2.0
sh                    randconfig-2200-20261206    gcc-15.3.0 smatch
sh                    randconfig-2200-20261207    gcc-10.5.0 smatch
sh                   randconfig-r2101-20261207    clang-17   cocci
sh                   randconfig-r2104-20261207    gcc-16.2.0 cocci
sh                   randconfig-r2110-20261207    gcc-14     cocci
sh                   randconfig-r2304-20261207    gcc-12.5.0 sparse
sh                   randconfig-r2304-20261207    gcc-15.3.0 sparse
sh                   randconfig-r2307-20261207    gcc-14     sparse
sparc                              allnoconfig    clang-24
sparc                 randconfig-1000-20261207    clang-17
sparc                 randconfig-1001-20261207    clang-17
sparc                 randconfig-2000-20261206    gcc-14
sparc                 randconfig-2000-20261207    gcc-14
sparc                 randconfig-2001-20261206    gcc-14
sparc                 randconfig-2001-20261207    gcc-14
sparc                 randconfig-2200-20261207    gcc-14.4.0 smatch
sparc                randconfig-r2102-20261207    gcc-8.5.0  cocci
sparc                randconfig-r2103-20261207    gcc-8.5.0  cocci
sparc                randconfig-r2104-20261207    gcc-8.5.0  cocci
sparc                randconfig-r2105-20261207    gcc-16.2.0 cocci
sparc                randconfig-r2106-20261207    gcc-16.2.0 cocci
sparc                randconfig-r2109-20261206    clang-24   cocci
sparc                randconfig-r2111-20261207    gcc-16.2.0 cocci
sparc                randconfig-r2302-20261207    gcc-13.5.0 sparse
sparc                randconfig-r2306-20261207    gcc-16.2.0 sparse
sparc                randconfig-r2308-20261207    gcc-16.2.0 sparse
sparc64                           allmodconfig    clang-20
sparc64               randconfig-1000-20261207    clang-17
sparc64               randconfig-1001-20261207    clang-17
sparc64               randconfig-2000-20261206    gcc-14
sparc64               randconfig-2000-20261207    gcc-14
sparc64               randconfig-2001-20261206    gcc-14
sparc64               randconfig-2001-20261207    gcc-14
sparc64               randconfig-2200-20261206    clang-20   smatch
sparc64               randconfig-2200-20261207    gcc-15.3.0 smatch
sparc64              randconfig-r2100-20261207    gcc-8.5.0  cocci
sparc64              randconfig-r2101-20261207    gcc-8.5.0  cocci
sparc64              randconfig-r2103-20261207    gcc-16.2.0 cocci
sparc64              randconfig-r2104-20261207    gcc-8.5.0  cocci
sparc64              randconfig-r2105-20261207    clang-17   cocci
sparc64              randconfig-r2105-20261207    gcc-15.3.0 cocci
sparc64              randconfig-r2107-20261207    clang-24   cocci
sparc64              randconfig-r2303-20261207    clang-24   sparse
sparc64              randconfig-r2303-20261207    gcc-13.5.0 sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                    randconfig-1000-20261207    clang-17
um                    randconfig-1001-20261207    clang-17
um                    randconfig-2000-20261206    gcc-14
um                    randconfig-2000-20261207    gcc-14
um                    randconfig-2001-20261206    gcc-14
um                    randconfig-2001-20261207    gcc-14
um                    randconfig-2200-20261207    clang-24   smatch
um                   randconfig-r2103-20261207    clang-17   cocci
um                   randconfig-r2108-20261207    gcc-14     cocci
um                   randconfig-r2109-20261207    clang-17   cocci
um                   randconfig-r2109-20261207    gcc-16.2.0 cocci
um                   randconfig-r2109-20261207    gcc-8.5.0  cocci
um                   randconfig-r2306-20261207    gcc-11.5.0 sparse
um                   randconfig-r2307-20261207    gcc-16.2.0 sparse
um                   randconfig-r2311-20261207    gcc-8.5.0  sparse
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261208    gcc-14
x86_64      buildonly-randconfig-1001-20261208    gcc-14
x86_64      buildonly-randconfig-1002-20261208    gcc-14
x86_64      buildonly-randconfig-1003-20261208    gcc-14
x86_64      buildonly-randconfig-1004-20261208    gcc-14
x86_64      buildonly-randconfig-1005-20261208    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-2000-20261206    clang-22
x86_64                randconfig-2000-20261207    gcc-14
x86_64                randconfig-2001-20261206    clang-22
x86_64                randconfig-2001-20261207    gcc-14
x86_64                randconfig-2002-20261206    clang-22
x86_64                randconfig-2002-20261207    gcc-14
x86_64                randconfig-2003-20261206    clang-22
x86_64                randconfig-2003-20261207    gcc-14
x86_64                randconfig-2004-20261206    clang-22
x86_64                randconfig-2004-20261207    gcc-14
x86_64                randconfig-2005-20261206    clang-22
x86_64                randconfig-2005-20261207    gcc-14
x86_64                randconfig-2100-20261206    clang-22   cocci
x86_64                randconfig-2100-20261207    gcc-13     cocci
x86_64                randconfig-2101-20261206    clang-22   cocci
x86_64                randconfig-2101-20261207    gcc-13     cocci
x86_64                randconfig-2102-20261206    clang-22   cocci
x86_64                randconfig-2102-20261207    gcc-13     cocci
x86_64                randconfig-2103-20261206    clang-22   cocci
x86_64                randconfig-2103-20261207    gcc-13     cocci
x86_64                randconfig-2104-20261206    clang-22   cocci
x86_64                randconfig-2104-20261207    gcc-13     cocci
x86_64                randconfig-2105-20261206    clang-22   cocci
x86_64                randconfig-2105-20261207    gcc-13     cocci
x86_64                randconfig-2200-20261207    gcc-14     smatch
x86_64                randconfig-2300-20261207    clang-22   sparse
x86_64                randconfig-2301-20261207    clang-22   sparse
x86_64                randconfig-2302-20261207    clang-22   sparse
x86_64               randconfig-r2107-20261207    gcc-14     cocci
x86_64               randconfig-r2108-20261207    gcc-12     cocci
x86_64               randconfig-r2303-20261207    gcc-15.3.0 sparse
x86_64               randconfig-r2310-20261207    gcc-14     sparse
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
xtensa                randconfig-1000-20261207    clang-17
xtensa                randconfig-1001-20261207    clang-17
xtensa                randconfig-2000-20261206    clang-17
xtensa                randconfig-2000-20261207    clang-17
xtensa                randconfig-2001-20261206    clang-17
xtensa                randconfig-2001-20261207    clang-17
xtensa                randconfig-2200-20261206    gcc-13.5.0 smatch
xtensa                randconfig-2200-20261207    gcc-16.2.0 smatch
xtensa               randconfig-r2101-20261207    gcc-16.2.0 cocci
xtensa               randconfig-r2102-20261207    clang-17   cocci
xtensa               randconfig-r2104-20261207    gcc-16.2.0 cocci
xtensa               randconfig-r2109-20261207    gcc-16.2.0 cocci
xtensa               randconfig-r2301-20261207    gcc-12.5.0 sparse
xtensa               randconfig-r2303-20261207    gcc-15.3.0 sparse
xtensa               randconfig-r2304-20261207    gcc-13.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
