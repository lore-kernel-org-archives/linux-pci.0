Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796434349;
	b=sQytms4tzclyJ995boq+NdKDXPMPfujePkfn8VoA3CBedFIdXniaNyq9NxvfaR33gnuv
	 rQ5hxxiII2N6wgkRbyt0B7RZA+kXpNTRGcC/EDOF3xeFDImbIU7is4Ve0vVtHd/K+0rrQ
	 GNkbb4fPSJHxaFITSDZ11fgW2DkiZDqA04w4LTY8k2OmPahx2XuOYkSBTYvbbU0Cr2sFL
	 KGKM/Tv5iTfC9/bjmwI1WkxjkqrcRfZq2ED+ij2oHFfHCOl/eWr/JpSUV9CAc7sOdVDM7
	 Gd29B0i5w9NEnDxRy83uYpyxwjBCCqHs6nfTsjkKSVDLr+WWny6l6WJIeIXA21Ld+Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434349;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=khia4YpzA0jMPOon0lzIkpbibaKLxBKwhgML/tVwhpM=;
	b=N3bKCJPTJJh9xe247URtGZ/qsJHLcGlarS1US5fnwC9UGOWuGKp/SbVKxyJC/7SJVjct
	 2anfyeDTSzg3/q0G2KBmHqWQcIUCDp7o+fE9ph5UFBqZFJO+WPUkOkKJhMunE5sK0Ae1r
	 xgx9mtFKm8NG2jMHJsjUnCaIMlR6cXNrzcm7mCuPMo+O7WH9x1av4gvsDBUQRxuMlY9Sd
	 nVWZa/X8DQ3rCd01id7rBwbuWUIkRiga01mkIVXdlOwFiybwPp7gb+CPospVPl59Q+JW7
	 8KeaYaJPNa87PBPCgvaXHzckqvs3Jq4a8XaL38yXpcq9hiV+kLh9nwxz+1JymNPukIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eY5p2Sjt;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E47F9606A338
	for <linux-pci@vger.kernel.org>; Sat,  5 Dec 2026 01:32:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E47F9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eY5p2Sjt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796434347; x=1827970347;
  h=date:from:to:cc:subject:message-id;
  bh=khia4YpzA0jMPOon0lzIkpbibaKLxBKwhgML/tVwhpM=;
  b=eY5p2SjtXraok1FL0mD9qI3b3muyBaG0KH7T/IF5mmwmxzu3HFU6ouXs
   whW0ga3Jj8bwCJnirsaRUypdFT6FEb3KF3EcbS8j7jKcnTj9EQ5tSimJL
   o3GnlNOBw4jsw2U25xtg1unoVUdmC8md+eD9xVKv8VX0i6p2sVILNhaND
   AFuT6Kzplz8IDCUoFWTcSOXkEz3SVGP7ANccuECqLOUtLkZmWe4jkjZVb
   68Q8dPWtVNoqSZA2CqdDlyw9PMQLPBKMr2JFp5aOOeGKWRS7qwVP7CDRq
   oMzRi7XdJxGavSfcjRZ2Pnqje1ALEK5Vd2m8mBaHE1GP7Q8BdCEj7RJOj
   w==;
X-CSE-ConnectionGUID: x+2ruJIfQfyf4E6gbGdhdw==
X-CSE-MsgGUID: 2VpUtiLEQteVSp7YDZh4uw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5400270"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5400270"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 17:32:27 -0800
X-CSE-ConnectionGUID: bC9ODbesTaimXWY6QDHtbg==
X-CSE-MsgGUID: dUiXjAFATou7OvH136j3Ig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14702095"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa001.fm.intel.com with ESMTP; 04 Dec 2026 17:32:26 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZedS-00000001lR5-3SEj;
	Sat, 05 Dec 2026 01:32:22 +0000
Date: Sat, 05 Dec 2026 09:31:29 +0800
From: kernel test robot <lkp@intel.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org
Subject: [pci:next] BUILD SUCCESS
 85a0cf7926b9e6883cbc515b8b5f77090d3b1889
Message-ID: <20261205093129.KnLi2d8B-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git next
branch HEAD: 85a0cf7926b9e6883cbc515b8b5f77090d3b1889  Merge branch 'pci/misc'

elapsed time: 2927m

configs tested: 196
configs skipped: 2

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha        randconfig-2000-20261203    gcc-12.5.0
alpha        randconfig-2001-20261203    gcc-8.5.0
alpha        randconfig-2200-20261203    gcc-8.5.0  smatch
alpha       randconfig-r2100-20261203    gcc-8.5.0  cocci
alpha       randconfig-r2104-20261203    gcc-12.5.0 cocci
alpha       randconfig-r2105-20261203    gcc-14.4.0 cocci
arc          randconfig-2000-20261203    gcc-12.5.0
arc          randconfig-2000-20261204    gcc-15.3.0
arc          randconfig-2001-20261203    gcc-14.4.0
arc          randconfig-2001-20261204    gcc-15.3.0
arc          randconfig-2002-20261203    gcc-8.5.0
arc          randconfig-2002-20261204    gcc-15.3.0
arc          randconfig-2003-20261203    gcc-14.4.0
arc          randconfig-2003-20261204    gcc-15.3.0
arc          randconfig-2004-20261203    gcc-16.2.0
arc          randconfig-2004-20261204    gcc-15.3.0
arc          randconfig-2005-20261203    gcc-14.4.0
arc          randconfig-2005-20261204    gcc-15.3.0
arc          randconfig-2200-20261203    gcc-8.5.0  smatch
arc         randconfig-r2302-20261203    gcc-9.5.0  sparse
arm          randconfig-2000-20261203    gcc-10.5.0
arm          randconfig-2001-20261203    clang-24
arm          randconfig-2002-20261203    gcc-14.4.0
arm          randconfig-2200-20261204    gcc-8.5.0  smatch
arm         randconfig-r2101-20261203    gcc-10.5.0 cocci
arm64        randconfig-2000-20261203    gcc-8.5.0
arm64        randconfig-2001-20261203    gcc-13.5.0
arm64        randconfig-2002-20261203    clang-24
arm64        randconfig-2200-20261203    clang-21   smatch
arm64        randconfig-2200-20261204    gcc-14.4.0 smatch
arm64       randconfig-r2109-20261204    gcc-12.5.0 cocci
csky         randconfig-2000-20261203    gcc-16.2.0
csky         randconfig-2001-20261203    gcc-14.4.0
csky         randconfig-2200-20261203    gcc-10.5.0 smatch
csky         randconfig-2200-20261204    gcc-16.2.0 smatch
csky        randconfig-r2101-20261204    gcc-16.2.0 cocci
csky        randconfig-r2303-20261204    gcc-9.5.0  sparse
hexagon      randconfig-2000-20261203    clang-24
hexagon      randconfig-2001-20261203    clang-24
hexagon      randconfig-2200-20261203    clang-17   smatch
hexagon      randconfig-2200-20261204    clang-17   smatch
hexagon     randconfig-r2100-20261204    gcc-16.2.0 cocci
hexagon     randconfig-r2107-20261204    gcc-12.5.0 cocci
i386         randconfig-2100-20261203    clang-22   cocci
i386         randconfig-2100-20261204    gcc-14     cocci
i386         randconfig-2101-20261203    gcc-14     cocci
i386         randconfig-2101-20261204    gcc-14     cocci
i386         randconfig-2102-20261203    gcc-14     cocci
i386         randconfig-2102-20261204    gcc-14     cocci
i386         randconfig-2103-20261203    clang-22   cocci
i386         randconfig-2103-20261204    gcc-14     cocci
i386         randconfig-2104-20261203    clang-22   cocci
i386         randconfig-2104-20261204    gcc-14     cocci
i386         randconfig-2105-20261203    gcc-14     cocci
i386         randconfig-2105-20261204    gcc-14     cocci
i386         randconfig-2200-20261203    gcc-14     smatch
i386         randconfig-2300-20261203    gcc-14     sparse
i386         randconfig-2301-20261203    gcc-14     sparse
i386         randconfig-2302-20261203    clang-22   sparse
i386        randconfig-r2301-20261203    gcc-14     sparse
loongarch    randconfig-2000-20261203    gcc-16.2.0
loongarch    randconfig-2000-20261204    clang-24
loongarch    randconfig-2001-20261203    gcc-16.2.0
loongarch    randconfig-2001-20261204    clang-24
loongarch    randconfig-2200-20261203    clang-24   smatch
loongarch    randconfig-2200-20261204    clang-18   smatch
m68k         randconfig-2000-20261203    gcc-13.5.0
m68k         randconfig-2001-20261203    gcc-15.3.0
m68k         randconfig-2200-20261203    gcc-11.5.0 smatch
m68k         randconfig-2200-20261204    gcc-16.2.0 smatch
microblaze   randconfig-2000-20261203    gcc-16.2.0
microblaze   randconfig-2001-20261203    gcc-10.5.0
microblaze   randconfig-2200-20261203    gcc-8.5.0  smatch
microblaze   randconfig-2200-20261204    gcc-13.5.0 smatch
microblaze  randconfig-r2103-20261204    gcc-16.2.0 cocci
microblaze  randconfig-r2304-20261203    gcc-10.5.0 sparse
microblaze  randconfig-r2305-20261204    gcc-9.5.0  sparse
mips         randconfig-2000-20261203    clang-18
mips         randconfig-2001-20261203    gcc-16.2.0
mips         randconfig-2002-20261203    gcc-14.4.0
mips         randconfig-2200-20261203    clang-17   smatch
mips         randconfig-2200-20261204    gcc-11.5.0 smatch
mips        randconfig-r2105-20261204    gcc-16.2.0 cocci
nios2        randconfig-2000-20261203    gcc-11.5.0
nios2        randconfig-2000-20261204    clang-24
nios2        randconfig-2001-20261203    gcc-8.5.0
nios2        randconfig-2001-20261204    clang-24
nios2        randconfig-2200-20261203    gcc-10.5.0 smatch
nios2        randconfig-2200-20261204    gcc-8.5.0  smatch
nios2       randconfig-r2305-20261203    gcc-9.5.0  sparse
openrisc     randconfig-2000-20261203    gcc-16.2.0
openrisc     randconfig-2001-20261203    gcc-16.2.0
openrisc     randconfig-2002-20261203    gcc-12.5.0
openrisc     randconfig-2200-20261203    gcc-16.2.0 smatch
openrisc     randconfig-2200-20261204    gcc-9.5.0  smatch
parisc       randconfig-2000-20261203    gcc-14.4.0
parisc       randconfig-2000-20261204    clang-24
parisc       randconfig-2001-20261203    gcc-12.5.0
parisc       randconfig-2001-20261204    clang-24
parisc       randconfig-2200-20261203    gcc-16.2.0 smatch
parisc      randconfig-r2106-20261204    gcc-12.5.0 cocci
parisc      randconfig-r2302-20261204    gcc-9.5.0  sparse
powerpc      randconfig-2000-20261203    clang-17
powerpc      randconfig-2000-20261204    clang-17
powerpc      randconfig-2001-20261203    clang-17
powerpc      randconfig-2001-20261204    clang-17
powerpc      randconfig-2002-20261203    clang-24
powerpc      randconfig-2002-20261204    clang-17
powerpc      randconfig-2200-20261203    gcc-15.3.0 smatch
powerpc      randconfig-2200-20261204    clang-24   smatch
powerpc64    randconfig-2000-20261203    gcc-8.5.0
powerpc64    randconfig-2000-20261204    clang-17
powerpc64    randconfig-2001-20261203    clang-24
powerpc64    randconfig-2001-20261204    clang-17
powerpc64    randconfig-2002-20261203    clang-24
powerpc64    randconfig-2002-20261204    clang-17
powerpc64    randconfig-2200-20261203    gcc-8.5.0  smatch
riscv        randconfig-2000-20261203    gcc-8.5.0
riscv        randconfig-2001-20261203    gcc-15.3.0
riscv        randconfig-2002-20261203    clang-24
riscv        randconfig-2003-20261203    clang-17
riscv        randconfig-2004-20261203    clang-22
riscv        randconfig-2005-20261203    gcc-8.5.0
riscv        randconfig-2200-20261203    gcc-8.5.0  smatch
riscv       randconfig-r2102-20261204    gcc-16.2.0 cocci
riscv       randconfig-r2108-20261204    gcc-12.5.0 cocci
s390         randconfig-2000-20261203    clang-22
s390         randconfig-2001-20261203    clang-24
s390         randconfig-2002-20261203    clang-22
s390         randconfig-2003-20261203    gcc-11.5.0
s390         randconfig-2004-20261203    gcc-9.5.0
s390         randconfig-2005-20261203    clang-17
s390         randconfig-2200-20261203    clang-17   smatch
s390         randconfig-2200-20261204    gcc-8.5.0  smatch
s390        randconfig-r2301-20261204    gcc-9.5.0  sparse
sh           randconfig-2000-20261203    gcc-12.5.0
sh           randconfig-2001-20261203    gcc-10.5.0
sh           randconfig-2002-20261203    gcc-16.2.0
sh           randconfig-2003-20261203    gcc-10.5.0
sh           randconfig-2004-20261203    gcc-12.5.0
sh           randconfig-2005-20261203    gcc-10.5.0
sh           randconfig-2200-20261203    gcc-10.5.0 smatch
sh          randconfig-r2102-20261203    gcc-16.2.0 cocci
sh          randconfig-r2104-20261204    gcc-16.2.0 cocci
sh          randconfig-r2300-20261204    gcc-9.5.0  sparse
sparc        randconfig-2000-20261203    gcc-12.5.0
sparc        randconfig-2000-20261204    gcc-14
sparc        randconfig-2001-20261203    gcc-8.5.0
sparc        randconfig-2001-20261204    gcc-14
sparc        randconfig-2200-20261203    gcc-14.4.0 smatch
sparc        randconfig-2200-20261204    gcc-16.2.0 smatch
sparc64      randconfig-2000-20261203    clang-20
sparc64      randconfig-2000-20261204    gcc-14
sparc64      randconfig-2001-20261203    gcc-11.5.0
sparc64      randconfig-2001-20261204    gcc-14
sparc64      randconfig-2200-20261203    clang-24   smatch
sparc64      randconfig-2200-20261204    gcc-8.5.0  smatch
um           randconfig-2000-20261203    gcc-14
um           randconfig-2000-20261204    gcc-14
um           randconfig-2001-20261203    clang-24
um           randconfig-2001-20261204    gcc-14
um           randconfig-2200-20261203    clang-18   smatch
um           randconfig-2200-20261204    clang-21   smatch
x86_64                          kexec    clang-22
x86_64       randconfig-2000-20261203    clang-22
x86_64       randconfig-2001-20261203    gcc-14
x86_64       randconfig-2002-20261203    gcc-14
x86_64       randconfig-2003-20261203    clang-22
x86_64       randconfig-2004-20261203    clang-22
x86_64       randconfig-2005-20261203    gcc-12
x86_64       randconfig-2100-20261203    clang-22   cocci
x86_64       randconfig-2101-20261203    gcc-14     cocci
x86_64       randconfig-2102-20261203    clang-22   cocci
x86_64       randconfig-2103-20261203    clang-22   cocci
x86_64       randconfig-2104-20261203    clang-22   cocci
x86_64       randconfig-2105-20261203    gcc-14     cocci
x86_64       randconfig-2200-20261203    gcc-14     smatch
x86_64       randconfig-2200-20261204    clang-22   smatch
x86_64       randconfig-2300-20261203    clang-22   sparse
x86_64       randconfig-2301-20261203    clang-22   sparse
x86_64       randconfig-2302-20261203    clang-22   sparse
x86_64      randconfig-r2111-20261204    gcc-12.5.0 cocci
x86_64      randconfig-r2304-20261204    gcc-9.5.0  sparse
x86_64                       rhel-9.4    clang-22
x86_64                   rhel-9.4-bpf    clang-22
x86_64                  rhel-9.4-func    clang-22
x86_64            rhel-9.4-kselftests    clang-22
x86_64                 rhel-9.4-kunit    clang-22
x86_64                   rhel-9.4-ltp    clang-22
x86_64                  rhel-9.4-rust    clang-22
xtensa       randconfig-2000-20261203    gcc-14.4.0
xtensa       randconfig-2001-20261203    gcc-8.5.0
xtensa       randconfig-2200-20261203    gcc-12.5.0 smatch
xtensa       randconfig-2200-20261204    gcc-11.5.0 smatch
xtensa      randconfig-r2103-20261203    gcc-9.5.0  cocci
xtensa      randconfig-r2110-20261204    gcc-12.5.0 cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
