Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111292;
	b=jr/1vxD2abyDiP56TaH5ZEhck2mmCyohb0lG6RmjnlbAraNb5dYW6a14rq9J6+EBBx9N
	 ToIF5llABtcFXDecrQ3nIYpg5G274m8c9YkR1tXHCBTu3LPRHmDGBg6Y/mpNAZoUZPJII
	 iqWHsuyY1PS9zLDFDrJC7Denb7ehktD74hfsAuSEHZBd0AFSe5r8b2WMBi1JmmHRPW0TD
	 3K/f7nvEwzqP209wzCW2y7cPaU5kXqkX+Xi+4Wuwh8s83d7Yv2c9H+Tba94EhGKrVV53V
	 4TnpTXwONaOHC564r+u3A1UVa5esODsN9MkQjqrnXPA63WWTU1MblW0FGa/pmBiqyZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111292;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Kk8Aa5UuWGrTWOwEbX2x7O6/LWnyLv/4rWDutnju+jU=;
	b=GFrFHDxSGqJ4shkH2iybd/ob+sM7ewIaBColFx1UFmOwKTCi0tJy9EE14dBhBAkDqlhc
	 soJJvb/yf7/RPgP/SDu8pXJTO7MPmVgRJsEzzGurlPmE7rLspDcpE9TGWliZkeGm/4yCW
	 cIRZhdqayMYAqqtesemmyhJ1igBFjZEl3mBA8fDEZnukhQJw7kwVzF8ddVkZHv2KhCv6L
	 H3d6jrL0Dxh7wINUfcK7htfiFuxdtI7tWIxGDxymnXiFTcv0ROP/JkUxEZggzn9Z7IEHu
	 w8AlNDdn1B8GZc7Uq2tcW41NyrWYJr8EJX6liJ2y0fC8g0YX4iQdvDh1KAhS15npDCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nJ7cLl3N;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B391A606A31A
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 11:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B391A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nJ7cLl3N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798111291; x=1829647291;
  h=date:from:to:cc:subject:message-id;
  bh=Kk8Aa5UuWGrTWOwEbX2x7O6/LWnyLv/4rWDutnju+jU=;
  b=nJ7cLl3NDu/TGdNtCEluihgeIsfuBLsGAHKdGIa09LtjC1eqJ2z2nzqi
   hh0oBza3oCEFhgKT5MTk0d8Pd2Fn0lsfBoeejsLw/vWPxDRZzRscMewaA
   ynDtFbhxP7NeIseA6TX9IhRuUURMaMuAhRSlO0iaurACsJB5asQJri8ag
   M0SmdJag+ivaG1x/PXXqL3Dn6BVDENuJL39SQYUQeB7O+SOpaxCxtmrcr
   9NGoqR4k0OdkgyX+mQkZPkaH37dihGaqiTI5xsNKPxh1CGSwsJE+Z9r4m
   3d3mbnrOLBlL2K0FBgSumdWXvYiJRbl7qqGlmS/KcdZUkiK8521F0Ai4j
   w==;
X-CSE-ConnectionGUID: wQLx6NyLTW2tRh+Ku6grZg==
X-CSE-MsgGUID: x8jWA2kDToehXmDefWgLUw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7249151"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7249151"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 03:21:30 -0800
X-CSE-ConnectionGUID: vMNMyrTBQ5CmwqG955BYTw==
X-CSE-MsgGUID: rjX62LzLRUutwK5/WRNe/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="19230030"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by orviesa005.jf.intel.com with ESMTP; 24 Dec 2026 03:21:28 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xggsw-000000008DT-24GP;
	Thu, 24 Dec 2026 11:21:26 +0000
Date: Thu, 24 Dec 2026 19:20:49 +0800
From: kernel test robot <lkp@intel.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org
Subject: [pci:resource] BUILD SUCCESS WITH WARNING
 ad6a20c6f7bd9da057de570423887ea4431376a6
Message-ID: <20261224192037.CitEeQNQ-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git resource
branch HEAD: ad6a20c6f7bd9da057de570423887ea4431376a6  PCI: Restore resource when firmware address is outside bridge windows

Warning (recently discovered and may have been fixed):

    https://lore.kernel.org/oe-kbuild-all/20261223231012.JYDwqpNH-lkp@intel.com

    WARNING: modpost: vmlinux: section mismatch in reference: ti_eqep_probe+0x1f4 (section: .text) -> streebog_mod_fini (section: .exit.text)

Warning ids grouped by kconfigs:

recent_errors
`-- loongarch-randconfig-2003-20261223
    `-- WARNING:modpost:vmlinux:section-mismatch-in-reference:ti_eqep_probe-(section:.text)-streebog_mod_fini-(section:.exit.text)

elapsed time: 2407m

configs tested: 356
configs skipped: 3

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                       defconfig    clang-22
alpha        randconfig-2000-20261223    gcc-11.5.0
alpha        randconfig-2000-20261224    gcc-10.5.0
alpha        randconfig-2001-20261223    gcc-13.5.0
alpha        randconfig-2001-20261224    gcc-10.5.0
alpha        randconfig-2200-20261224    gcc-10.5.0 smatch
alpha       randconfig-r2111-20261224    gcc-8.5.0  cocci
arc                       allnoconfig    gcc-16.2.0
arc                  axs103_defconfig    gcc-16.2.0
arc                         defconfig    clang-22
arc          randconfig-2000-20261223    gcc-15.3.0
arc          randconfig-2000-20261224    gcc-8.5.0
arc          randconfig-2001-20261223    gcc-8.5.0
arc          randconfig-2001-20261224    gcc-8.5.0
arc          randconfig-2002-20261223    gcc-11.5.0
arc          randconfig-2002-20261224    gcc-8.5.0
arc          randconfig-2003-20261223    gcc-9.5.0
arc          randconfig-2003-20261224    gcc-8.5.0
arc          randconfig-2004-20261223    gcc-11.5.0
arc          randconfig-2004-20261224    gcc-8.5.0
arc          randconfig-2005-20261223    gcc-13.5.0
arc          randconfig-2005-20261224    gcc-8.5.0
arc          randconfig-2006-20261224    clang-17
arc          randconfig-2007-20261224    clang-17
arc          randconfig-2200-20261224    gcc-14.4.0 smatch
arm                       allnoconfig    gcc-16.2.0
arm                         defconfig    clang-22
arm                  pxa910_defconfig    gcc-16.2.0
arm          randconfig-2000-20261223    gcc-13.5.0
arm          randconfig-2000-20261224    gcc-8.5.0
arm          randconfig-2001-20261223    clang-24
arm          randconfig-2001-20261224    gcc-8.5.0
arm          randconfig-2002-20261223    gcc-13.5.0
arm          randconfig-2002-20261224    gcc-8.5.0
arm          randconfig-2003-20261224    clang-17
arm          randconfig-2004-20261224    clang-17
arm          randconfig-2005-20261224    clang-17
arm          randconfig-2006-20261224    clang-17
arm          randconfig-2200-20261224    clang-17   smatch
arm         randconfig-r2109-20261224    gcc-8.5.0  cocci
arm                realview_defconfig    gcc-16.2.0
arm                 s3c6400_defconfig    gcc-16.2.0
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    clang-22
arm64        randconfig-2000-20261223    clang-19
arm64        randconfig-2000-20261224    gcc-8.5.0
arm64        randconfig-2001-20261223    gcc-10.5.0
arm64        randconfig-2001-20261224    gcc-8.5.0
arm64        randconfig-2002-20261223    clang-23
arm64        randconfig-2002-20261224    gcc-8.5.0
arm64        randconfig-2003-20261224    gcc-14.4.0
arm64        randconfig-2004-20261224    gcc-14.4.0
arm64        randconfig-2005-20261224    gcc-14.4.0
arm64        randconfig-2006-20261224    gcc-14.4.0
arm64        randconfig-2200-20261223    gcc-10.5.0 smatch
arm64        randconfig-2200-20261224    gcc-8.5.0  smatch
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    clang-22
csky         randconfig-2000-20261224    gcc-12.5.0
csky         randconfig-2001-20261224    gcc-12.5.0
csky         randconfig-2002-20261224    gcc-14.4.0
csky         randconfig-2003-20261224    gcc-14.4.0
csky         randconfig-2200-20261224    gcc-14.4.0 smatch
csky        randconfig-r2110-20261223    gcc-16.2.0 cocci
csky        randconfig-r2110-20261224    clang-24   cocci
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261224    gcc-12.5.0
hexagon      randconfig-2001-20261224    gcc-12.5.0
hexagon      randconfig-2002-20261223    clang-24
hexagon      randconfig-2002-20261224    gcc-11.5.0
hexagon      randconfig-2003-20261223    clang-17
hexagon      randconfig-2003-20261224    gcc-11.5.0
hexagon      randconfig-2200-20261223    clang-17   smatch
hexagon      randconfig-2200-20261224    clang-24   smatch
i386                      allnoconfig    gcc-16.2.0
i386                        defconfig    clang-22
i386         randconfig-2000-20261224    gcc-14
i386         randconfig-2001-20261224    gcc-14
i386         randconfig-2002-20261224    gcc-14
i386         randconfig-2003-20261224    gcc-14
i386         randconfig-2004-20261224    gcc-14
i386         randconfig-2005-20261224    gcc-14
i386         randconfig-2006-20261223    clang-23
i386         randconfig-2006-20261224    clang-23
i386         randconfig-2007-20261223    gcc-14
i386         randconfig-2007-20261224    clang-23
i386         randconfig-2008-20261223    clang-23
i386         randconfig-2008-20261224    clang-23
i386         randconfig-2009-20261223    clang-23
i386         randconfig-2009-20261224    clang-23
i386         randconfig-2010-20261223    clang-23
i386         randconfig-2010-20261224    clang-23
i386         randconfig-2011-20261223    gcc-14
i386         randconfig-2011-20261224    clang-23
i386         randconfig-2012-20261223    clang-23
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
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261224    gcc-12.5.0
loongarch    randconfig-2001-20261224    gcc-12.5.0
loongarch    randconfig-2002-20261223    clang-19
loongarch    randconfig-2002-20261224    gcc-11.5.0
loongarch    randconfig-2003-20261223    gcc-16.2.0
loongarch    randconfig-2003-20261224    gcc-11.5.0
loongarch    randconfig-2200-20261223    clang-24   smatch
loongarch    randconfig-2200-20261224    clang-24   smatch
m68k                      allnoconfig    gcc-16.2.0
m68k                        defconfig    gcc-16.2.0
m68k         randconfig-2000-20261223    gcc-14.4.0
m68k         randconfig-2000-20261224    gcc-10.5.0
m68k         randconfig-2001-20261223    gcc-12.5.0
m68k         randconfig-2001-20261224    gcc-10.5.0
m68k         randconfig-2200-20261223    gcc-16.2.0 smatch
m68k         randconfig-2200-20261224    gcc-15.3.0 smatch
m68k        randconfig-r2107-20261224    gcc-8.5.0  cocci
microblaze                allnoconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261223    gcc-11.5.0
microblaze   randconfig-2000-20261224    gcc-10.5.0
microblaze   randconfig-2001-20261223    gcc-9.5.0
microblaze   randconfig-2001-20261224    gcc-10.5.0
microblaze   randconfig-2200-20261223    gcc-8.5.0  smatch
microblaze   randconfig-2200-20261224    gcc-14.4.0 smatch
mips                      allnoconfig    gcc-16.2.0
mips             eyeq6lplus_defconfig    gcc-16.2.0
mips         randconfig-2000-20261223    gcc-13.5.0
mips         randconfig-2000-20261224    gcc-16.2.0
mips         randconfig-2001-20261223    gcc-15.3.0
mips         randconfig-2001-20261224    gcc-16.2.0
mips         randconfig-2002-20261223    gcc-8.5.0
mips         randconfig-2002-20261224    gcc-16.2.0
mips         randconfig-2200-20261224    gcc-12.5.0 smatch
mips        randconfig-r2105-20261224    gcc-10.5.0 cocci
mips        randconfig-r2108-20261224    gcc-8.5.0  cocci
mips        randconfig-r2304-20261224    gcc-8.5.0  sparse
mips               rbtx49xx_defconfig    gcc-16.2.0
nios2                     allnoconfig    gcc-16.2.0
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261224    gcc-12.5.0
nios2        randconfig-2001-20261224    gcc-12.5.0
nios2        randconfig-2002-20261223    gcc-8.5.0
nios2        randconfig-2002-20261224    gcc-11.5.0
nios2        randconfig-2003-20261223    gcc-9.5.0
nios2        randconfig-2003-20261224    gcc-11.5.0
nios2        randconfig-2200-20261224    gcc-10.5.0 smatch
openrisc                  allnoconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261223    gcc-15.3.0
openrisc     randconfig-2000-20261224    gcc-16.2.0
openrisc     randconfig-2001-20261223    gcc-13.5.0
openrisc     randconfig-2001-20261224    gcc-16.2.0
openrisc     randconfig-2002-20261223    gcc-15.3.0
openrisc     randconfig-2002-20261224    gcc-16.2.0
openrisc     randconfig-2200-20261224    gcc-14.4.0 smatch
openrisc    randconfig-r2102-20261224    gcc-10.5.0 cocci
openrisc    randconfig-r2108-20261223    gcc-12.5.0 cocci
openrisc    randconfig-r2302-20261224    gcc-8.5.0  sparse
parisc                    allnoconfig    gcc-16.2.0
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261224    gcc-12.5.0
parisc       randconfig-2001-20261224    gcc-12.5.0
parisc       randconfig-2002-20261224    clang-24
parisc       randconfig-2003-20261224    clang-24
parisc       randconfig-2200-20261223    gcc-11.5.0 smatch
parisc       randconfig-2200-20261224    gcc-12.5.0 smatch
parisc64                    defconfig    gcc-16.2.0
powerpc                   allnoconfig    gcc-16.2.0
powerpc                icon_defconfig    gcc-16.2.0
powerpc         linkstation_defconfig    gcc-16.2.0
powerpc         mpc834x_itx_defconfig    gcc-16.2.0
powerpc                 ps3_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261224    gcc-15.3.0
powerpc      randconfig-2001-20261224    gcc-15.3.0
powerpc      randconfig-2002-20261224    gcc-15.3.0
powerpc      randconfig-2003-20261224    clang-24
powerpc      randconfig-2004-20261224    clang-24
powerpc      randconfig-2200-20261223    gcc-8.5.0  smatch
powerpc      randconfig-2200-20261224    gcc-15.3.0 smatch
powerpc     randconfig-r2100-20261224    gcc-10.5.0 cocci
powerpc     randconfig-r2106-20261224    clang-24   cocci
powerpc     randconfig-r2107-20261223    gcc-8.5.0  cocci
powerpc     randconfig-r2107-20261224    clang-24   cocci
powerpc             tqm8560_defconfig    gcc-16.2.0
powerpc                 wii_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261224    gcc-15.3.0
powerpc64    randconfig-2001-20261224    gcc-15.3.0
powerpc64    randconfig-2002-20261224    gcc-15.3.0
powerpc64    randconfig-2003-20261224    clang-24
powerpc64    randconfig-2004-20261224    clang-24
powerpc64    randconfig-2200-20261224    clang-24   smatch
riscv                     allnoconfig    gcc-16.2.0
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261223    clang-17
riscv        randconfig-2000-20261224    gcc-8.5.0
riscv        randconfig-2001-20261223    gcc-16.2.0
riscv        randconfig-2001-20261224    gcc-8.5.0
riscv        randconfig-2002-20261223    clang-24
riscv        randconfig-2002-20261224    gcc-8.5.0
riscv        randconfig-2003-20261223    clang-17
riscv        randconfig-2003-20261224    gcc-8.5.0
riscv        randconfig-2004-20261223    gcc-8.5.0
riscv        randconfig-2004-20261224    gcc-8.5.0
riscv        randconfig-2005-20261223    gcc-8.5.0
riscv        randconfig-2005-20261224    gcc-8.5.0
riscv        randconfig-2006-20261223    clang-24
riscv        randconfig-2006-20261224    gcc-10.5.0
riscv        randconfig-2007-20261223    clang-24
riscv        randconfig-2007-20261224    gcc-10.5.0
riscv        randconfig-2200-20261224    gcc-8.5.0  smatch
riscv       randconfig-r2103-20261224    gcc-14     cocci
riscv       randconfig-r2104-20261224    gcc-10.5.0 cocci
riscv       randconfig-r2104-20261224    gcc-14     cocci
riscv       randconfig-r2106-20261223    clang-24   cocci
riscv       randconfig-r2109-20261224    clang-24   cocci
riscv       randconfig-r2300-20261224    gcc-8.5.0  sparse
riscv       randconfig-r2303-20261224    gcc-8.5.0  sparse
s390                      allnoconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261224    gcc-8.5.0
s390         randconfig-2001-20261224    gcc-8.5.0
s390         randconfig-2002-20261224    gcc-8.5.0
s390         randconfig-2003-20261224    gcc-8.5.0
s390         randconfig-2004-20261224    gcc-8.5.0
s390         randconfig-2005-20261224    gcc-8.5.0
s390         randconfig-2006-20261223    gcc-14.4.0
s390         randconfig-2006-20261224    gcc-10.5.0
s390         randconfig-2007-20261223    gcc-12.5.0
s390         randconfig-2007-20261224    gcc-10.5.0
s390         randconfig-2200-20261223    clang-23   smatch
s390         randconfig-2200-20261224    gcc-11.5.0 smatch
s390        randconfig-r2102-20261224    gcc-14     cocci
s390        randconfig-r2103-20261224    gcc-10.5.0 cocci
sh                        allnoconfig    gcc-16.2.0
sh                          defconfig    gcc-16.2.0
sh                 ecovec24_defconfig    gcc-16.2.0
sh           randconfig-2000-20261224    gcc-10.5.0
sh           randconfig-2001-20261224    gcc-10.5.0
sh           randconfig-2002-20261224    gcc-10.5.0
sh           randconfig-2003-20261224    gcc-10.5.0
sh           randconfig-2004-20261224    gcc-10.5.0
sh           randconfig-2005-20261224    gcc-10.5.0
sh           randconfig-2006-20261223    gcc-15.3.0
sh           randconfig-2006-20261224    gcc-10.5.0
sh           randconfig-2007-20261223    gcc-13.5.0
sh           randconfig-2007-20261224    gcc-10.5.0
sh           randconfig-2200-20261223    gcc-16.2.0 smatch
sh           randconfig-2200-20261224    gcc-16.2.0 smatch
sh          randconfig-r2101-20261224    gcc-10.5.0 cocci
sh          randconfig-r2101-20261224    gcc-14     cocci
sh          randconfig-r2108-20261224    clang-24   cocci
sh          randconfig-r2110-20261224    gcc-8.5.0  cocci
sh                   se7705_defconfig    gcc-16.2.0
sh                     shx3_defconfig    gcc-16.2.0
sparc                     allnoconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261224    clang-19
sparc        randconfig-2001-20261224    clang-19
sparc        randconfig-2002-20261223    gcc-11.5.0
sparc        randconfig-2002-20261224    gcc-16.2.0
sparc        randconfig-2003-20261223    gcc-13.5.0
sparc        randconfig-2003-20261224    gcc-16.2.0
sparc        randconfig-2200-20261223    gcc-16.2.0 smatch
sparc        randconfig-2200-20261224    gcc-8.5.0  smatch
sparc       randconfig-r2105-20261224    gcc-14     cocci
sparc       randconfig-r2106-20261224    gcc-8.5.0  cocci
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261224    clang-19
sparc64      randconfig-2001-20261224    clang-19
sparc64      randconfig-2002-20261223    clang-24
sparc64      randconfig-2002-20261224    gcc-16.2.0
sparc64      randconfig-2003-20261223    gcc-16.2.0
sparc64      randconfig-2003-20261224    gcc-16.2.0
sparc64      randconfig-2200-20261223    clang-24   smatch
sparc64      randconfig-2200-20261224    gcc-8.5.0  smatch
sparc64     randconfig-r2111-20261224    clang-24   cocci
sparc64     randconfig-r2305-20261224    gcc-8.5.0  sparse
um                        allnoconfig    gcc-16.2.0
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261224    clang-19
um           randconfig-2001-20261224    clang-19
um           randconfig-2002-20261223    clang-24
um           randconfig-2002-20261224    gcc-16.2.0
um           randconfig-2003-20261223    gcc-14
um           randconfig-2003-20261224    gcc-16.2.0
um           randconfig-2200-20261224    clang-23   smatch
um          randconfig-r2100-20261224    gcc-14     cocci
um          randconfig-r2111-20261223    gcc-14     cocci
um                   x86_64_defconfig    clang-24
x86_64                    allnoconfig    gcc-16.2.0
x86_64                      defconfig    gcc-14
x86_64                          kexec    gcc-14
x86_64       randconfig-2000-20261223    gcc-14
x86_64       randconfig-2000-20261224    gcc-14
x86_64       randconfig-2001-20261223    clang-23
x86_64       randconfig-2001-20261224    gcc-14
x86_64       randconfig-2002-20261223    gcc-14
x86_64       randconfig-2002-20261224    gcc-14
x86_64       randconfig-2003-20261223    clang-23
x86_64       randconfig-2003-20261224    gcc-14
x86_64       randconfig-2004-20261223    gcc-14
x86_64       randconfig-2004-20261224    gcc-14
x86_64       randconfig-2005-20261223    clang-23
x86_64       randconfig-2005-20261224    gcc-14
x86_64       randconfig-2006-20261223    gcc-14
x86_64       randconfig-2006-20261224    clang-23
x86_64       randconfig-2007-20261223    gcc-14
x86_64       randconfig-2007-20261224    clang-23
x86_64       randconfig-2008-20261223    clang-23
x86_64       randconfig-2008-20261224    clang-23
x86_64       randconfig-2009-20261223    gcc-14
x86_64       randconfig-2009-20261224    clang-23
x86_64       randconfig-2010-20261223    gcc-14
x86_64       randconfig-2010-20261224    clang-23
x86_64       randconfig-2011-20261223    gcc-14
x86_64       randconfig-2011-20261224    clang-23
x86_64       randconfig-2100-20261223    clang-23   cocci
x86_64       randconfig-2101-20261223    gcc-14     cocci
x86_64       randconfig-2102-20261223    clang-23   cocci
x86_64       randconfig-2103-20261223    clang-23   cocci
x86_64       randconfig-2104-20261223    gcc-14     cocci
x86_64       randconfig-2105-20261223    gcc-14     cocci
x86_64       randconfig-2200-20261223    gcc-14     smatch
x86_64       randconfig-2200-20261224    gcc-12     smatch
x86_64       randconfig-2300-20261224    clang-23   sparse
x86_64       randconfig-2301-20261224    clang-23   sparse
x86_64       randconfig-2302-20261224    clang-23   sparse
x86_64                       rhel-9.9    gcc-14
x86_64                   rhel-9.9-bpf    clang-23
x86_64                  rhel-9.9-func    gcc-14
x86_64            rhel-9.9-kselftests    gcc-14
x86_64                 rhel-9.9-kunit    clang-23
x86_64                   rhel-9.9-ltp    clang-23
x86_64                  rhel-9.9-rust    clang-23
xtensa                    allnoconfig    gcc-16.2.0
xtensa       randconfig-2000-20261224    gcc-12.5.0
xtensa       randconfig-2001-20261224    gcc-12.5.0
xtensa       randconfig-2002-20261223    gcc-9.5.0
xtensa       randconfig-2002-20261224    gcc-16.2.0
xtensa       randconfig-2003-20261223    gcc-15.3.0
xtensa       randconfig-2003-20261224    gcc-16.2.0
xtensa       randconfig-2200-20261224    gcc-16.2.0 smatch
xtensa      randconfig-r2109-20261223    gcc-10.5.0 cocci
xtensa      randconfig-r2301-20261224    gcc-8.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
