Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797650955;
	b=2y5g5Z5HsjPIhfWqW9+VZyKZDkCFdRmoO2Qrr6btqAniBvcE9+Tw8+bifgzUFG9N1QVz
	 uEcZgkGnCAaTgrOUOqNa1dWsFkq6rnz3hzPHO0mAoi0ipsR49Q80kDeFlLbJ7CsWpV1bj
	 HY8YUsb6qGsRLxqQ8bVtEmRdCpIKygD2Pbwar7v08CeL/ZbD9N+kyqVzc8LL9pS3JwcVD
	 JawcH1zXkbtc8t7z3orKNr16IUzbxjGutyMzEzXcnFWdlWKQ2BMQ1JEYkLyJv+is8xaCT
	 7iS62Vb00GqUaTsB1w+i48C+uAtwYKt0tNrKPY2twt/R9l4KPz7GgSmypzKEXGcP9fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797650955;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=nSTdDZQxuCwBjItBX0oLOFUF/FE6mBn1RZu9MNvjNck=;
	b=S/Cpa2jN1n6cSK6IFr2DhLCYuhJf0AGAQ57+8J3imiIWIgCD+r338qyiHb64HbH6Cyn3
	 psFWHTyubnNMe6/m2wx8qS/4z0DelDMfIJ9epYm2km47n6Gdd21V9sr0PEpC4E8uJA3G3
	 cwbEWxWytGrraZHi+3RMS4HSCGjqHEhsSyXT+44yL+7WxBy32DoQyvIE4n6ukngfiioIv
	 LIJJI3ePcy9BppqDkrNYoWjHXb80uUZK3gCfMd/m/dF8B42owdbB0TAvKanGgdtXbrd71
	 o/g8XaTtsl2L08xnWvqmW47AS5raJ/C7ML8DJdiAdD4ZFzygaqx9hmtmpZvAj09gf4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ABDKrDV1;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6DD3606A32D
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 03:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6DD3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ABDKrDV1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797650955; x=1829186955;
  h=date:from:to:cc:subject:message-id;
  bh=nSTdDZQxuCwBjItBX0oLOFUF/FE6mBn1RZu9MNvjNck=;
  b=ABDKrDV1gc1cKpD3+09TL2vtZM/ss+JY5ZX5qeeLs3C40jgC7dlYTNOC
   ACJ3GAM0sybXyUc3cbIlQXZruzudgRUHA1OY0UnHmgjhA+SRQaDKod16h
   rCF2jYneyKL/ntYw+PMH0ghii6/dWu/13Z8e8L237YNPr/iI29TMhVI0h
   vPpiI/SzOR6XkFzh39wZaQkWjZEdO+lVXXTqW6jq14GbbXtxGkdg8BP5h
   5wjxjMicGZ7T4izMibudeOJNqPYiDvrsy9QKaZhl3utxg5p7TOr2xIZL7
   NZ2M/p9Prmlh9dRjjtM3FT9S7FsJHcmXVVy+E3jQd39RShAPC86oE8R8d
   g==;
X-CSE-ConnectionGUID: KndvvNFZS/WAgzasnfCNow==
X-CSE-MsgGUID: TGmGYkijT1e8WH0suU1jtg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6685743"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6685743"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 19:29:15 -0800
X-CSE-ConnectionGUID: mYrughgXQCqjUiVZszS2RQ==
X-CSE-MsgGUID: Rm5gmIT5SaOGL/whVrPvhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="17901172"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa005.jf.intel.com with ESMTP; 18 Dec 2026 19:29:13 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xel8A-00000000SOj-2XVS;
	Sat, 19 Dec 2026 03:29:10 +0000
Date: Sat, 19 Dec 2026 11:28:14 +0800
From: kernel test robot <lkp@intel.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org
Subject: [pci:controller:dwc-rockchip] BUILD SUCCESS
 2e9410e2e49d9b3ffed87af90b1eb8f37d7baf68
Message-ID: <20261219112814.DceoC1p0-lkp@intel.com>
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
branch HEAD: 2e9410e2e49d9b3ffed87af90b1eb8f37d7baf68  PCI: rockchip-dw: Fix potential stale INTx handler on probe failure

elapsed time: 2978m

configs tested: 212
configs skipped: 2

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261217    gcc-13.5.0
alpha        randconfig-2001-20261217    gcc-11.5.0
alpha        randconfig-2200-20261217    gcc-15.3.0 smatch
alpha       randconfig-r2304-20261217    gcc-8.5.0  sparse
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261217    gcc-13.5.0
arc          randconfig-2001-20261217    gcc-15.3.0
arc          randconfig-2002-20261217    gcc-13.5.0
arc          randconfig-2003-20261217    gcc-11.5.0
arc          randconfig-2004-20261217    gcc-9.5.0
arc          randconfig-2005-20261217    gcc-11.5.0
arc          randconfig-2006-20261217    gcc-8.5.0
arc          randconfig-2007-20261217    gcc-8.5.0
arc          randconfig-2200-20261217    gcc-8.5.0  smatch
arc         randconfig-r2307-20261217    gcc-8.5.0  sparse
arm                         defconfig    clang-20
arm               omap2plus_defconfig    gcc-16.2.0
arm          randconfig-2000-20261217    clang-24
arm          randconfig-2001-20261217    gcc-13.5.0
arm          randconfig-2002-20261217    clang-22
arm          randconfig-2003-20261217    clang-24
arm          randconfig-2004-20261217    clang-24
arm          randconfig-2005-20261217    gcc-8.5.0
arm          randconfig-2006-20261217    clang-24
arm          randconfig-2200-20261217    gcc-13.5.0 smatch
arm                 wpcm450_defconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261217    clang-24
arm64        randconfig-2001-20261217    clang-17
arm64        randconfig-2002-20261217    gcc-14.4.0
arm64        randconfig-2003-20261217    clang-19
arm64        randconfig-2004-20261217    clang-24
arm64        randconfig-2005-20261217    clang-24
arm64        randconfig-2006-20261217    clang-21
arm64        randconfig-2200-20261217    gcc-12.5.0 smatch
arm64       randconfig-r2107-20261217    clang-17   cocci
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261217    gcc-13.5.0
csky         randconfig-2001-20261217    gcc-15.3.0
csky         randconfig-2002-20261217    gcc-16.2.0
csky         randconfig-2003-20261217    gcc-16.2.0
csky         randconfig-2200-20261217    gcc-11.5.0 smatch
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261217    clang-23
hexagon      randconfig-2001-20261217    clang-24
hexagon      randconfig-2002-20261217    clang-24
hexagon      randconfig-2003-20261217    clang-17
hexagon      randconfig-2200-20261217    clang-24   smatch
i386                        defconfig    clang-23
i386         randconfig-2000-20261217    gcc-13
i386         randconfig-2001-20261217    clang-23
i386         randconfig-2002-20261217    gcc-14
i386         randconfig-2003-20261217    clang-23
i386         randconfig-2004-20261217    gcc-14
i386         randconfig-2005-20261217    gcc-14
i386         randconfig-2006-20261217    clang-23
i386         randconfig-2007-20261217    clang-23
i386         randconfig-2008-20261217    gcc-14
i386         randconfig-2009-20261217    gcc-14
i386         randconfig-2010-20261217    clang-23
i386         randconfig-2011-20261217    gcc-14
i386         randconfig-2012-20261217    clang-23
i386         randconfig-2102-20261217    gcc-14     cocci
i386         randconfig-2200-20261217    gcc-14     smatch
i386         randconfig-2302-20261217    gcc-14     sparse
i386        randconfig-r2311-20261217    gcc-14     sparse
loongarch                alldefconfig    clang-20
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261217    clang-18
loongarch    randconfig-2001-20261217    gcc-16.2.0
loongarch    randconfig-2002-20261217    clang-24
loongarch    randconfig-2003-20261217    gcc-16.2.0
loongarch    randconfig-2200-20261217    gcc-16.2.0 smatch
loongarch   randconfig-r2111-20261217    gcc-16.2.0 cocci
loongarch   randconfig-r2308-20261217    clang-18   sparse
m68k                        defconfig    gcc-16.2.0
m68k         randconfig-2000-20261217    gcc-16.2.0
m68k         randconfig-2001-20261217    gcc-8.5.0
m68k        randconfig-r2300-20261217    gcc-15.3.0 sparse
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261217    gcc-9.5.0
microblaze   randconfig-2001-20261217    gcc-8.5.0
microblaze   randconfig-2200-20261217    gcc-15.3.0 smatch
mips                   mtx1_defconfig    clang-24
mips         randconfig-2000-20261217    gcc-8.5.0
mips         randconfig-2001-20261217    gcc-9.5.0
mips         randconfig-2002-20261217    clang-17
mips         randconfig-2200-20261217    clang-24   smatch
mips                   xway_defconfig    clang-24
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261217    gcc-11.5.0
nios2        randconfig-2001-20261217    gcc-8.5.0
nios2        randconfig-2002-20261217    gcc-11.5.0
nios2        randconfig-2003-20261217    gcc-11.5.0
nios2        randconfig-2200-20261217    gcc-8.5.0  smatch
nios2       randconfig-r2100-20261217    gcc-11.5.0 cocci
nios2       randconfig-r2105-20261217    gcc-10.5.0 cocci
nios2       randconfig-r2305-20261217    gcc-11.5.0 sparse
nios2       randconfig-r2310-20261217    gcc-8.5.0  sparse
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261217    gcc-16.2.0
openrisc     randconfig-2001-20261217    gcc-11.5.0
openrisc     randconfig-2002-20261217    gcc-9.5.0
openrisc     randconfig-2200-20261217    gcc-15.3.0 smatch
openrisc    randconfig-r2110-20261217    gcc-9.5.0  cocci
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261217    gcc-8.5.0
parisc       randconfig-2001-20261217    gcc-8.5.0
parisc       randconfig-2002-20261217    gcc-11.5.0
parisc       randconfig-2003-20261217    gcc-8.5.0
parisc       randconfig-2200-20261217    gcc-13.5.0 smatch
parisc      randconfig-r2303-20261217    gcc-8.5.0  sparse
parisc64                    defconfig    gcc-16.2.0
powerpc              cm5200_defconfig    clang-17
powerpc      randconfig-2000-20261217    gcc-12.5.0
powerpc      randconfig-2001-20261217    clang-17
powerpc      randconfig-2002-20261217    gcc-16.2.0
powerpc      randconfig-2003-20261217    clang-21
powerpc      randconfig-2004-20261217    clang-17
powerpc      randconfig-2200-20261217    clang-21   smatch
powerpc     randconfig-r2102-20261217    clang-24   cocci
powerpc             taishan_defconfig    clang-24
powerpc                warp_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261217    clang-17
powerpc64    randconfig-2001-20261217    clang-24
powerpc64    randconfig-2002-20261217    clang-17
powerpc64    randconfig-2003-20261217    clang-24
powerpc64    randconfig-2004-20261217    clang-21
powerpc64    randconfig-2200-20261217    clang-17   smatch
powerpc64   randconfig-r2103-20261217    gcc-10.5.0 cocci
riscv                       defconfig    clang-19
riscv        randconfig-2000-20261217    clang-23
riscv        randconfig-2001-20261217    clang-24
riscv        randconfig-2002-20261217    gcc-8.5.0
riscv        randconfig-2003-20261217    gcc-8.5.0
riscv        randconfig-2004-20261217    gcc-16.2.0
riscv        randconfig-2005-20261217    clang-17
riscv        randconfig-2006-20261217    clang-24
riscv        randconfig-2007-20261217    clang-21
riscv        randconfig-2200-20261217    clang-21   smatch
s390                        defconfig    clang-23
s390         randconfig-2000-20261217    clang-17
s390         randconfig-2001-20261217    clang-24
s390         randconfig-2002-20261217    gcc-8.5.0
s390         randconfig-2003-20261217    gcc-10.5.0
s390         randconfig-2004-20261217    gcc-12.5.0
s390         randconfig-2005-20261217    clang-24
s390         randconfig-2006-20261217    clang-24
s390         randconfig-2007-20261217    clang-17
s390         randconfig-2200-20261217    gcc-10.5.0 smatch
s390        randconfig-r2104-20261217    gcc-16.2.0 cocci
s390        randconfig-r2306-20261217    gcc-10.5.0 sparse
sh                          defconfig    gcc-16.2.0
sh           randconfig-2000-20261217    gcc-16.2.0
sh           randconfig-2001-20261217    gcc-16.2.0
sh           randconfig-2002-20261217    gcc-16.2.0
sh           randconfig-2003-20261217    gcc-15.3.0
sh           randconfig-2004-20261217    gcc-9.5.0
sh           randconfig-2005-20261217    gcc-11.5.0
sh           randconfig-2006-20261217    gcc-13.5.0
sh           randconfig-2007-20261217    gcc-11.5.0
sh           randconfig-2200-20261217    gcc-16.2.0 smatch
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261217    gcc-13.5.0
sparc        randconfig-2001-20261217    gcc-8.5.0
sparc        randconfig-2002-20261217    gcc-16.2.0
sparc        randconfig-2003-20261217    gcc-8.5.0
sparc        randconfig-2200-20261217    gcc-11.5.0 smatch
sparc       randconfig-r2108-20261217    gcc-16.2.0 cocci
sparc       randconfig-r2109-20261217    gcc-15.3.0 cocci
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261217    clang-24
sparc64      randconfig-2001-20261217    gcc-10.5.0
sparc64      randconfig-2002-20261217    gcc-12.5.0
sparc64      randconfig-2003-20261217    clang-24
sparc64      randconfig-2200-20261217    gcc-14.4.0 smatch
sparc64     randconfig-r2101-20261217    clang-20   cocci
sparc64     randconfig-r2301-20261217    gcc-12.5.0 sparse
sparc64     randconfig-r2309-20261217    clang-24   sparse
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261217    gcc-14
um           randconfig-2001-20261217    gcc-14
um           randconfig-2002-20261217    gcc-14
um           randconfig-2003-20261217    gcc-14
um           randconfig-2200-20261217    gcc-14     smatch
um                   x86_64_defconfig    clang-24
x86_64                      defconfig    gcc-14
x86_64       randconfig-2000-20261217    clang-23
x86_64       randconfig-2001-20261217    clang-23
x86_64       randconfig-2002-20261217    gcc-14
x86_64       randconfig-2003-20261217    gcc-14
x86_64       randconfig-2004-20261217    gcc-14
x86_64       randconfig-2005-20261217    clang-23
x86_64       randconfig-2100-20261217    gcc-14     cocci
x86_64       randconfig-2101-20261217    clang-23   cocci
x86_64       randconfig-2102-20261217    clang-23   cocci
x86_64       randconfig-2103-20261217    clang-23   cocci
x86_64       randconfig-2104-20261217    gcc-12     cocci
x86_64       randconfig-2105-20261217    clang-23   cocci
x86_64       randconfig-2200-20261217    clang-23   smatch
x86_64       randconfig-2300-20261218    clang-23   sparse
x86_64       randconfig-2301-20261218    gcc-13     sparse
x86_64       randconfig-2302-20261218    gcc-14     sparse
x86_64      randconfig-r2302-20261217    clang-23   sparse
xtensa       randconfig-2000-20261217    gcc-15.3.0
xtensa       randconfig-2001-20261217    gcc-8.5.0
xtensa       randconfig-2002-20261217    gcc-11.5.0
xtensa       randconfig-2003-20261217    gcc-8.5.0
xtensa       randconfig-2200-20261218    gcc-8.5.0  smatch
xtensa      randconfig-r2106-20261217    gcc-8.5.0  cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
