Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292753;
	b=3L2MEuNo0/+TSD0Lfq+ddLyNdPeazSv8TzyguBomgUSVkohJEgXMKb6QN2Yx/2j6wA42
	 +Xh280TVXf4FGKyvuXsFnEkK0QYuLlcAZG0EgPy0jPZ0pCvWUoMp0dXUuD5P+b2xR5IQZ
	 pxs86Zztfh+tiaAsKuLJRig35sVw7zi/IitTCtUWtzF2ri1vuXZPFwF7G2y42B1iJJfq6
	 VA6FjeDA1kODktChI0GmYn7m4xB6VwYzAjRQ6Tzd0VpAYy1YBmf5YExGS45cS24bBhAiq
	 jj8G40kzSaMPn7a9tqMFhM0o9Jn+WIe+mTjpREnTy2rwlGBAL8yAc8fdb1z7t5hA/wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292753;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=7wsQxIXsFXfRMb7AP8qWVvi9iJHLfIVxfpzgXw4L1fg=;
	b=IoX9G6NDaHRkGnljkraCUQPCJH64fQSfCWKCZDo0fn/7q9MgP3+/qmzWSMTMXUb5kDkC
	 JjNWLhw7BG/D64wCS429QHQvO0Tlzw6zn2mP4Y7NNOSFD0YQva2ODvFOqy+Ijj5jbKFEI
	 +Ar3BkpMLt+LQY7uvCcccXmme9kyg2FzJOMSoccfl/Q3fMpQz37l/dkmqd/Tmft3zBtyW
	 crIXad8jNZ6rc49CVkYhF0gOHpQoMxE/vBCd47EcRqF1MoMWNPt3lztBvfcsQ6Vlu8nkh
	 xYfTvk0tHHCTOU7sa3sM6UugbE+JziKiXNQbaiOQ80/L7cI3lI2p9opwkwtUsmbhrUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BxeK6cEx;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 205AA606A31D
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 23:59:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 205AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BxeK6cEx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797292754; x=1828828754;
  h=date:from:to:cc:subject:message-id;
  bh=7wsQxIXsFXfRMb7AP8qWVvi9iJHLfIVxfpzgXw4L1fg=;
  b=BxeK6cExd5PUi6U6fZinHiVgQFdVBBIfRJE8zI6KKvH94t/r9otmrTDp
   0y8O1VBl4fvk5LUQEEvHIiVxMPyEqMXjy6mQ9wOKyVBZr+fYb5sH5itHH
   zyYkHcKwdAjpRT9WS5eelLATOTsRwG+9tc7TWoLg9DsYEivcE3/izs/2w
   FIXD4in+X6VE721qV/4HsLvO3MSGaSumzJ2w6c4yqHkUHSAxkz5LZ+7i3
   si5t+KerxmYxVPdkPtYeOVFMUY/oM8JSC2L7AEooXoT8Svi/OBNXAmrwI
   da+F/ObbMkW3+ddZ8e8FJ70QOOhxHfHU2ZEf+vFXXIoWUu9jqDXvluWbm
   Q==;
X-CSE-ConnectionGUID: 7JxJLGKjRfSVY6Deq5p9Iw==
X-CSE-MsgGUID: uBsJOI+TSZy4V/Dgeu9Bvg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6283228"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6283228"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 15:59:11 -0800
X-CSE-ConnectionGUID: cSkmAZ8VQYeMgIYvuf3SLw==
X-CSE-MsgGUID: tA2fFx2OTQ+15STUmF3Wzw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="18794129"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa013.fm.intel.com with ESMTP; 14 Dec 2026 15:59:09 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdFwg-00000000HyM-3Spl;
	Mon, 14 Dec 2026 23:59:06 +0000
Date: Tue, 15 Dec 2026 07:58:52 +0800
From: kernel test robot <lkp@intel.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org
Subject: [pci:p2pdma] BUILD SUCCESS
 9b2a213dfb38ef96dd9aa58c71c69dcb5a5cc7c5
Message-ID: <20261215075852.9buunG1v-lkp@intel.com>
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
branch HEAD: 9b2a213dfb38ef96dd9aa58c71c69dcb5a5cc7c5  PCI: Rename whitelist -> allowlist, blacklist -> denylist

elapsed time: 2952m

configs tested: 228
configs skipped: 1

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha        randconfig-2000-20261212    gcc-8.5.0
alpha        randconfig-2001-20261212    gcc-8.5.0
alpha        randconfig-2200-20261212    gcc-10.5.0 smatch
arc          randconfig-2000-20261212    gcc-14.4.0
arc          randconfig-2001-20261212    gcc-14.4.0
arc          randconfig-2002-20261212    gcc-14.4.0
arc          randconfig-2003-20261212    gcc-14.4.0
arc          randconfig-2004-20261212    gcc-14.4.0
arc          randconfig-2005-20261212    gcc-14.4.0
arc          randconfig-2200-20261212    gcc-8.5.0  smatch
arc                vdk_hs38_defconfig    gcc-16.2.0
arm                     pxa_defconfig    gcc-16.2.0
arm          randconfig-2000-20261212    gcc-9.5.0
arm          randconfig-2001-20261212    gcc-9.5.0
arm          randconfig-2002-20261212    gcc-9.5.0
arm          randconfig-2200-20261212    clang-24   smatch
arm64        randconfig-2000-20261212    gcc-9.5.0
arm64        randconfig-2001-20261212    gcc-9.5.0
arm64        randconfig-2002-20261212    gcc-9.5.0
arm64        randconfig-2003-20261212    gcc-14.4.0
arm64        randconfig-2004-20261212    gcc-14.4.0
arm64        randconfig-2005-20261212    gcc-14.4.0
arm64        randconfig-2006-20261212    gcc-14.4.0
arm64        randconfig-2200-20261212    gcc-8.5.0  smatch
csky         randconfig-2000-20261212    gcc-16.2.0
csky         randconfig-2001-20261212    gcc-16.2.0
csky         randconfig-2002-20261212    gcc-14.4.0
csky         randconfig-2003-20261212    gcc-14.4.0
csky         randconfig-2200-20261212    gcc-10.5.0 smatch
csky        randconfig-r2104-20261213    gcc-13     cocci
csky        randconfig-r2108-20261212    gcc-11.5.0 cocci
csky        randconfig-r2308-20261212    gcc-16.2.0 sparse
hexagon      randconfig-2000-20261212    gcc-16.2.0
hexagon      randconfig-2001-20261212    gcc-16.2.0
hexagon      randconfig-2002-20261212    clang-24
hexagon      randconfig-2003-20261212    clang-24
hexagon      randconfig-2200-20261212    clang-17   smatch
hexagon     randconfig-r2101-20261212    clang-24   cocci
hexagon     randconfig-r2106-20261212    gcc-11.5.0 cocci
i386         randconfig-2000-20261212    clang-22
i386         randconfig-2001-20261212    clang-22
i386         randconfig-2002-20261212    clang-22
i386         randconfig-2003-20261212    clang-22
i386         randconfig-2004-20261212    clang-22
i386         randconfig-2005-20261212    clang-22
i386         randconfig-2006-20261212    clang-22
i386         randconfig-2007-20261212    clang-22
i386         randconfig-2008-20261212    clang-22
i386         randconfig-2009-20261212    clang-22
i386         randconfig-2010-20261212    clang-22
i386         randconfig-2011-20261212    clang-22
i386         randconfig-2012-20261212    clang-22
i386         randconfig-2100-20261212    clang-22   cocci
i386         randconfig-2100-20261212    clang-23   cocci
i386         randconfig-2101-20261212    clang-22   cocci
i386         randconfig-2101-20261212    clang-23   cocci
i386         randconfig-2102-20261212    clang-22   cocci
i386         randconfig-2102-20261212    clang-23   cocci
i386         randconfig-2103-20261212    clang-22   cocci
i386         randconfig-2103-20261212    clang-23   cocci
i386         randconfig-2104-20261212    clang-22   cocci
i386         randconfig-2104-20261212    clang-23   cocci
i386         randconfig-2105-20261212    clang-22   cocci
i386         randconfig-2105-20261212    clang-23   cocci
i386         randconfig-2200-20261212    gcc-14     smatch
i386         randconfig-2300-20261212    clang-22   sparse
i386         randconfig-2301-20261212    clang-22   sparse
i386         randconfig-2302-20261212    clang-22   sparse
i386        randconfig-r2103-20261213    gcc-13     cocci
loongarch    randconfig-2000-20261212    gcc-10.5.0
loongarch    randconfig-2001-20261212    gcc-10.5.0
loongarch    randconfig-2002-20261212    clang-24
loongarch    randconfig-2003-20261212    clang-24
loongarch    randconfig-2200-20261212    clang-24   smatch
loongarch   randconfig-r2102-20261212    clang-24   cocci
m68k                m5272c3_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261212    gcc-8.5.0
m68k         randconfig-2001-20261212    gcc-8.5.0
m68k         randconfig-2200-20261212    gcc-15.3.0 smatch
m68k        randconfig-r2102-20261212    gcc-8.5.0  cocci
m68k        randconfig-r2105-20261212    clang-24   cocci
microblaze   randconfig-2000-20261212    gcc-8.5.0
microblaze   randconfig-2001-20261212    gcc-8.5.0
microblaze   randconfig-2200-20261212    gcc-8.5.0  smatch
mips        malta_qemu_32r6_defconfig    gcc-16.2.0
mips         randconfig-2000-20261212    clang-24
mips         randconfig-2001-20261212    clang-24
mips         randconfig-2002-20261212    clang-24
mips         randconfig-2200-20261212    clang-20   smatch
mips        randconfig-r2110-20261212    gcc-11.5.0 cocci
nios2        randconfig-2000-20261212    gcc-10.5.0
nios2        randconfig-2001-20261212    gcc-10.5.0
nios2        randconfig-2002-20261212    clang-24
nios2        randconfig-2003-20261212    clang-24
nios2        randconfig-2200-20261212    gcc-10.5.0 smatch
nios2       randconfig-r2109-20261212    gcc-11.5.0 cocci
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261212    clang-24
openrisc     randconfig-2001-20261212    clang-24
openrisc     randconfig-2002-20261212    clang-24
openrisc     randconfig-2200-20261212    gcc-14.4.0 smatch
openrisc    randconfig-r2102-20261213    gcc-13     cocci
openrisc    randconfig-r2105-20261213    gcc-13     cocci
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261212    gcc-10.5.0
parisc       randconfig-2001-20261212    gcc-10.5.0
parisc       randconfig-2002-20261212    clang-24
parisc       randconfig-2003-20261212    clang-24
parisc       randconfig-2200-20261212    gcc-12.5.0 smatch
parisc      randconfig-r2101-20261213    gcc-13     cocci
powerpc               eiger_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261212    gcc-8.5.0
powerpc      randconfig-2001-20261212    gcc-8.5.0
powerpc      randconfig-2002-20261212    gcc-8.5.0
powerpc      randconfig-2003-20261212    clang-24
powerpc      randconfig-2004-20261212    clang-24
powerpc     randconfig-r2307-20261212    gcc-16.2.0 sparse
powerpc     randconfig-r2309-20261212    gcc-16.2.0 sparse
powerpc64    randconfig-2000-20261212    gcc-8.5.0
powerpc64    randconfig-2001-20261212    gcc-8.5.0
powerpc64    randconfig-2002-20261212    gcc-8.5.0
powerpc64    randconfig-2003-20261212    clang-24
powerpc64    randconfig-2004-20261212    clang-24
powerpc64    randconfig-2200-20261212    gcc-8.5.0  smatch
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261212    gcc-11.5.0
riscv        randconfig-2001-20261212    gcc-11.5.0
riscv        randconfig-2002-20261212    gcc-11.5.0
riscv        randconfig-2003-20261212    gcc-11.5.0
riscv        randconfig-2004-20261212    gcc-11.5.0
riscv        randconfig-2005-20261212    gcc-11.5.0
riscv        randconfig-2006-20261212    gcc-11.5.0
riscv        randconfig-2007-20261212    gcc-11.5.0
riscv        randconfig-2200-20261212    gcc-15.3.0 smatch
riscv       randconfig-r2306-20261212    gcc-16.2.0 sparse
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261212    gcc-13.5.0
s390         randconfig-2001-20261212    gcc-13.5.0
s390         randconfig-2002-20261212    gcc-13.5.0
s390         randconfig-2003-20261212    gcc-13.5.0
s390         randconfig-2004-20261212    gcc-13.5.0
s390         randconfig-2005-20261212    gcc-13.5.0
s390         randconfig-2006-20261212    gcc-11.5.0
s390         randconfig-2007-20261212    gcc-11.5.0
s390         randconfig-2200-20261212    clang-17   smatch
s390         randconfig-2200-20261212    clang-19   smatch
s390        randconfig-r2103-20261212    gcc-8.5.0  cocci
s390        randconfig-r2104-20261212    clang-24   cocci
s390        randconfig-r2105-20261212    gcc-8.5.0  cocci
sh                          defconfig    gcc-14
sh           randconfig-2000-20261212    gcc-16.2.0
sh           randconfig-2001-20261212    gcc-16.2.0
sh           randconfig-2002-20261212    gcc-16.2.0
sh           randconfig-2003-20261212    gcc-16.2.0
sh           randconfig-2004-20261212    gcc-16.2.0
sh           randconfig-2005-20261212    gcc-16.2.0
sh           randconfig-2006-20261212    gcc-11.5.0
sh           randconfig-2007-20261212    gcc-11.5.0
sh           randconfig-2200-20261212    gcc-10.5.0 smatch
sh          randconfig-r2100-20261212    gcc-8.5.0  cocci
sh          randconfig-r2100-20261213    gcc-13     cocci
sh                   se7721_defconfig    gcc-16.2.0
sh                  urquell_defconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261212    gcc-8.5.0
sparc        randconfig-2001-20261212    gcc-8.5.0
sparc        randconfig-2002-20261212    clang-24
sparc        randconfig-2003-20261212    clang-24
sparc        randconfig-2200-20261212    gcc-16.2.0 smatch
sparc       randconfig-r2100-20261212    clang-24   cocci
sparc       randconfig-r2111-20261212    gcc-11.5.0 cocci
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261212    gcc-8.5.0
sparc64      randconfig-2001-20261212    gcc-8.5.0
sparc64      randconfig-2002-20261212    clang-24
sparc64      randconfig-2003-20261212    clang-24
sparc64      randconfig-2200-20261212    clang-24   smatch
sparc64     randconfig-r2101-20261212    gcc-8.5.0  cocci
sparc64     randconfig-r2310-20261212    gcc-16.2.0 sparse
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261212    gcc-8.5.0
um           randconfig-2001-20261212    gcc-8.5.0
um           randconfig-2002-20261212    clang-24
um           randconfig-2003-20261212    clang-24
um           randconfig-2200-20261212    clang-24   smatch
um          randconfig-r2104-20261212    gcc-8.5.0  cocci
um                   x86_64_defconfig    gcc-14
um                   x86_64_defconfig    gcc-16.2.0
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-22
x86_64       randconfig-2000-20261212    clang-23
x86_64       randconfig-2001-20261212    clang-23
x86_64       randconfig-2002-20261212    clang-23
x86_64       randconfig-2003-20261212    clang-23
x86_64       randconfig-2004-20261212    clang-23
x86_64       randconfig-2005-20261212    clang-23
x86_64       randconfig-2006-20261212    clang-22
x86_64       randconfig-2007-20261212    clang-22
x86_64       randconfig-2008-20261212    clang-22
x86_64       randconfig-2009-20261212    clang-22
x86_64       randconfig-2010-20261212    clang-22
x86_64       randconfig-2011-20261212    clang-22
x86_64       randconfig-2100-20261212    clang-23   cocci
x86_64       randconfig-2101-20261212    clang-23   cocci
x86_64       randconfig-2102-20261212    clang-23   cocci
x86_64       randconfig-2103-20261212    clang-23   cocci
x86_64       randconfig-2104-20261212    clang-23   cocci
x86_64       randconfig-2105-20261212    clang-23   cocci
x86_64       randconfig-2200-20261212    clang-22   smatch
x86_64       randconfig-2300-20261212    clang-22   sparse
x86_64       randconfig-2301-20261212    clang-22   sparse
x86_64       randconfig-2302-20261212    clang-22   sparse
x86_64      randconfig-r2311-20261212    gcc-16.2.0 sparse
x86_64                       rhel-9.4    clang-22
x86_64                   rhel-9.4-bpf    clang-22
x86_64                  rhel-9.4-func    clang-22
x86_64            rhel-9.4-kselftests    clang-22
x86_64                 rhel-9.4-kunit    clang-22
x86_64                   rhel-9.4-ltp    clang-22
x86_64                  rhel-9.4-rust    clang-22
xtensa       randconfig-2000-20261212    gcc-16.2.0
xtensa       randconfig-2001-20261212    gcc-16.2.0
xtensa       randconfig-2002-20261212    clang-24
xtensa       randconfig-2003-20261212    clang-24
xtensa       randconfig-2200-20261212    gcc-8.5.0  smatch
xtensa      randconfig-r2103-20261212    clang-24   cocci
xtensa      randconfig-r2107-20261212    gcc-11.5.0 cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
