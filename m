Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794197;
	b=f6y8Rbx3uP0Xxyzw0m+lxbaavqGH2A9vuNz1FFnb6UsHogCzakfOmDpO4dQgFm/8kOtr
	 63H9aZvSdNfcVZ9semWMFvHlVBI44EpCqxJChyHCMCfWsIoJdWwCN3qoUJisWasEpCEKp
	 wyotPGud0HjnIo4reOYPZ3IbpRXBLaldwF0mj6RNNUpYoXyfQdZArgsE04HmVlHjio/p6
	 fBVvYm0M1yPo3QM7KEPGSe/DCyxswgvWz8abcqfHrq1smAJIy6oGYX2bwYEKEWOAVd9ng
	 4x18c58EyBXvSvAyoLFHHMk/C0aOWtqmR1DTxScRhCG4bluUrfQ4reCEh9zi61adypw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794197;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=p2NPMydog3J+SRJ9Hf0MnPHsos1KarDjOjukGczVa9w=;
	b=ga6edy4ukoLHaNp1EhYgBE+4lo8eDTGy7Bfj5EYqpVkkCH5eEAwWCs4Yp8xIj6+3BxnU
	 eQQ5B/4WxgwH1GgGsUtWCZzrEs0A8H1iKgtxFAHJip+sElYq/A2clU3TU3+H7DPLfPp98
	 fJsmcddlh6CbECVHBSfXOUsfYYewL3N/6A8CQbip0gITfveKERD+U0hYV6jV8rzDC6R9b
	 XTgstPzKpEhNloxN9KrHhwXIG0ShJL7Baxsbn6LOF5gEzgWW/LR5UpQwk+U6ot+ke4OSW
	 tXcolRMoYb9zj5b5ME1xsYcgGdntvqRPhSf2CnANBCjvjOF+A2QpReyXt6C3YJE4dHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="KWVi/knY";
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF11606A31A
	for <linux-pci@vger.kernel.org>; Sun, 20 Dec 2026 19:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AF11606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KWVi/knY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797794195; x=1829330195;
  h=date:from:to:cc:subject:message-id;
  bh=p2NPMydog3J+SRJ9Hf0MnPHsos1KarDjOjukGczVa9w=;
  b=KWVi/knYAuxroo5hyOv3b1lMcZeZ6k02y4puf/VKTpNnzN4iOSy4Vqm9
   2uPspcuX5r2KUv8nuo9PBQzkNAOtcR7KEPS56pCDfconC/NbtLH8xiTaL
   RSvJMmR9LQhz2WC1nHQyH5mvxUnIjvhlLplOnbaXvUmyBORCEl1saanpx
   hDoXSkwj83u0PJiTzpm4cuUSKLMyvCmeYrEOA3/1X9sJaT4yr7qC6Tn5K
   +qxjHKdqD8HlosYJ60H0E84sS7MWLzph51BkRS+9Mz9EjGbi3b5L+lq3z
   QIl7JpWrk/+IglYyZKuhriglQ9KvK6+GUYG86cD2ZFLaloHALkPSaK4zD
   w==;
X-CSE-ConnectionGUID: EUX6FlueSLGetnshaxK+tg==
X-CSE-MsgGUID: SEJbIfl8RKao6r0l5y6WKg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="7019090"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="7019090"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 11:16:34 -0800
X-CSE-ConnectionGUID: PENF2enUS6OlQBFvA6WAAw==
X-CSE-MsgGUID: /9trv63ST6GrKDa/6Li0XQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="20496296"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by fmviesa013.fm.intel.com with ESMTP; 20 Dec 2026 11:16:33 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfMOV-000000000rH-03yO;
	Sun, 20 Dec 2026 19:16:31 +0000
Date: Mon, 21 Dec 2026 03:16:09 +0800
From: kernel test robot <lkp@intel.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org
Subject: [pci:p2pdma] BUILD SUCCESS
 993b7f3275fcdf98dd836fe7b9f1726b7129384f
Message-ID: <20261221031609.lJEMDwjS-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git p2pdma
branch HEAD: 993b7f3275fcdf98dd836fe7b9f1726b7129384f  PCI: Rename whitelist -> allowlist, blacklist -> denylist

elapsed time: 4370m

configs tested: 161
configs skipped: 2

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2200-20261218    gcc-12.5.0 smatch
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261218    gcc-10.5.0
arc          randconfig-2001-20261218    gcc-8.5.0
arc          randconfig-2002-20261218    gcc-10.5.0
arc          randconfig-2003-20261218    gcc-12.5.0
arc          randconfig-2004-20261218    gcc-10.5.0
arc          randconfig-2005-20261218    gcc-8.5.0
arc          randconfig-2006-20261218    gcc-8.5.0
arc          randconfig-2007-20261218    gcc-8.5.0
arc          randconfig-2200-20261218    gcc-12.5.0 smatch
arc         randconfig-r2104-20261218    gcc-9.5.0  cocci
arm                         defconfig    clang-20
arm           milbeaut_m10v_defconfig    clang-17
arm                 orion5x_defconfig    clang-24
arm          randconfig-2000-20261218    clang-17
arm          randconfig-2001-20261218    gcc-8.5.0
arm          randconfig-2002-20261218    clang-19
arm          randconfig-2003-20261218    gcc-14.4.0
arm          randconfig-2004-20261218    clang-23
arm          randconfig-2005-20261218    clang-24
arm          randconfig-2006-20261218    clang-24
arm         randconfig-r2108-20261218    clang-24   cocci
arm               spear13xx_defconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261218    clang-24
arm64        randconfig-2001-20261218    clang-18
arm64        randconfig-2002-20261218    gcc-13.5.0
arm64        randconfig-2003-20261218    gcc-8.5.0
arm64        randconfig-2004-20261218    gcc-13.5.0
arm64        randconfig-2005-20261218    gcc-8.5.0
arm64        randconfig-2006-20261218    gcc-13.5.0
arm64        randconfig-2200-20261218    gcc-11.5.0 smatch
arm64       randconfig-r2110-20261218    clang-24   cocci
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261218    gcc-16.2.0
csky         randconfig-2001-20261218    gcc-12.5.0
csky         randconfig-2002-20261218    gcc-14.4.0
csky         randconfig-2003-20261218    gcc-16.2.0
csky         randconfig-2200-20261218    gcc-16.2.0 smatch
csky        randconfig-r2103-20261218    gcc-16.2.0 cocci
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261218    clang-24
hexagon      randconfig-2001-20261218    clang-20
hexagon      randconfig-2002-20261218    clang-24
hexagon      randconfig-2003-20261218    clang-17
i386                        defconfig    clang-23
i386         randconfig-2000-20261218    clang-23
i386         randconfig-2001-20261218    gcc-14
i386         randconfig-2002-20261218    gcc-14
i386         randconfig-2003-20261218    clang-23
i386         randconfig-2004-20261218    gcc-14
i386         randconfig-2005-20261218    clang-23
i386         randconfig-2006-20261218    gcc-14
i386         randconfig-2007-20261218    gcc-14
i386         randconfig-2008-20261218    clang-23
i386         randconfig-2009-20261218    gcc-14
i386         randconfig-2010-20261218    gcc-14
i386         randconfig-2011-20261218    clang-23
i386         randconfig-2012-20261218    gcc-14
i386         randconfig-2200-20261218    gcc-14     smatch
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261218    gcc-16.2.0
loongarch    randconfig-2001-20261218    gcc-16.2.0
loongarch    randconfig-2002-20261218    clang-20
loongarch    randconfig-2003-20261218    clang-24
loongarch    randconfig-2200-20261218    gcc-16.2.0 smatch
m68k                        defconfig    gcc-16.2.0
m68k               m5249evb_defconfig    gcc-16.2.0
m68k         randconfig-2200-20261218    gcc-13.5.0 smatch
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2200-20261219    gcc-9.5.0  smatch
mips                qi_lb60_defconfig    clang-22
mips         randconfig-2000-20261218    clang-23
mips         randconfig-2001-20261218    clang-24
mips         randconfig-2002-20261218    clang-24
mips         randconfig-2200-20261218    clang-21   smatch
mips                 rt305x_defconfig    clang-24
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261218    gcc-10.5.0
nios2        randconfig-2001-20261218    gcc-11.5.0
nios2        randconfig-2002-20261218    gcc-10.5.0
nios2        randconfig-2003-20261218    gcc-11.5.0
nios2        randconfig-2200-20261218    gcc-8.5.0  smatch
nios2       randconfig-r2100-20261218    gcc-11.5.0 cocci
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261218    gcc-14.4.0
openrisc     randconfig-2001-20261218    gcc-16.2.0
openrisc     randconfig-2002-20261218    gcc-10.5.0
openrisc     randconfig-2200-20261218    gcc-12.5.0 smatch
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261218    gcc-12.5.0
parisc       randconfig-2001-20261218    gcc-14.4.0
parisc       randconfig-2200-20261218    gcc-8.5.0  smatch
parisc64                    defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261218    gcc-15.3.0
powerpc      randconfig-2001-20261218    clang-24
powerpc      randconfig-2002-20261218    gcc-8.5.0
powerpc      randconfig-2200-20261218    clang-24   smatch
powerpc             taishan_defconfig    clang-24
powerpc64    randconfig-2000-20261218    clang-17
powerpc64    randconfig-2001-20261218    gcc-15.3.0
powerpc64    randconfig-2002-20261218    gcc-8.5.0
powerpc64    randconfig-2200-20261218    gcc-8.5.0  smatch
riscv                       defconfig    clang-19
riscv        randconfig-2000-20261218    clang-24
riscv        randconfig-2001-20261218    clang-20
riscv        randconfig-2002-20261218    gcc-11.5.0
riscv        randconfig-2003-20261218    clang-17
riscv        randconfig-2004-20261218    gcc-11.5.0
riscv        randconfig-2005-20261218    clang-24
riscv        randconfig-2006-20261218    gcc-8.5.0
riscv        randconfig-2007-20261218    gcc-9.5.0
riscv        randconfig-2200-20261218    clang-17   smatch
riscv       randconfig-r2111-20261218    clang-24   cocci
s390                        defconfig    clang-23
s390         randconfig-2006-20261218    clang-17
s390         randconfig-2007-20261218    clang-24
s390         randconfig-2200-20261218    clang-17   smatch
s390        randconfig-r2101-20261218    clang-17   cocci
s390        randconfig-r2107-20261218    clang-20   cocci
sh                          defconfig    gcc-16.2.0
sh                 ecovec24_defconfig    gcc-16.2.0
sh           randconfig-2000-20261218    gcc-10.5.0
sh           randconfig-2001-20261218    gcc-12.5.0
sh           randconfig-2002-20261218    gcc-14.4.0
sh           randconfig-2003-20261218    gcc-12.5.0
sh           randconfig-2004-20261218    gcc-10.5.0
sh           randconfig-2005-20261218    gcc-16.2.0
sh           randconfig-2006-20261218    gcc-16.2.0
sh           randconfig-2007-20261218    gcc-16.2.0
sh           randconfig-2200-20261218    gcc-16.2.0 smatch
sh          randconfig-r2102-20261218    gcc-14.4.0 cocci
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261218    gcc-14.4.0
sparc        randconfig-2001-20261218    gcc-16.2.0
sparc        randconfig-2002-20261218    gcc-16.2.0
sparc        randconfig-2003-20261218    gcc-8.5.0
sparc        randconfig-2200-20261218    gcc-8.5.0  smatch
sparc       randconfig-r2105-20261218    gcc-16.2.0 cocci
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261218    clang-22
sparc64      randconfig-2001-20261218    gcc-13.5.0
sparc64      randconfig-2002-20261218    gcc-15.3.0
sparc64      randconfig-2003-20261218    clang-24
sparc64      randconfig-2200-20261218    gcc-8.5.0  smatch
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261218    clang-24
um           randconfig-2001-20261218    clang-24
um           randconfig-2002-20261218    gcc-13
um           randconfig-2003-20261218    clang-17
um          randconfig-r2106-20261218    gcc-14     cocci
um          randconfig-r2109-20261218    clang-24   cocci
um                   x86_64_defconfig    clang-24
x86_64                      defconfig    gcc-14
xtensa       randconfig-2000-20261218    gcc-12.5.0
xtensa       randconfig-2001-20261218    gcc-8.5.0
xtensa       randconfig-2002-20261218    gcc-12.5.0
xtensa       randconfig-2003-20261218    gcc-10.5.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
