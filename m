Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217172;
	b=CNiNREPO9Leu3JIAbuugGA+yOe4ZQqINNaCeXt7bf25f7zaJsQdarTK+X9mpmZ+sDle5
	 yY4TLtrm0vELcewGcdbbMPHmIIB0vhh0GEQIOd1qieRyhOugRh3gE3elZn9z1gbWSPWaT
	 L2yKdNGjgYEXEeMGeRd4VrxB/aOda6Quh2SEKB7frDPddmkoITtgJIJEN99aNQ7dhWHkA
	 5XswXjZH9HudWyb9z9JbbrIMinb2B488yHZsOA1iaA26hdO8ZuDR2Zj/LxQHrREfOyaP7
	 rXtYNhbonJxRI9X8jBkFrw3G6JYCcJt6UfSSWWrDvie+fSdnLPthNjkwp6koxTzeHGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217172;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=+MZ5Eghu8gvg1cetc85BNIdKehirEu8Ak6t8HR3hA4c=;
	b=ge4OpFZm8OAA8hy/Y6nwMCgdIBmaq7zHAG9fSWdIbJdCDjhl9HLX5DZ19/OqOkxG/jRW
	 C+erHH28mTRNNI4XknjUlssKqCSgw9S08lXYmkrn1LMgkDixLD/2Xy8FPPz8+pLCvHPcw
	 YWEJVG1Wj2N4LINyeBLrsNEFRWNxu2NDcX/tMtF2ONaVqblvErMWNtBPXdT++JHyvRquM
	 P2oSpv/XbM3D/UZLtMFimVUBhxc+5hDnEcdocvfz9+6RmrtpUl3QfqkyvJzwimcQDbeN/
	 cvdzKsc1sQry9+dMcZCSznsAhgCxcwC9pmNiTd8CR92AQTEN46ugW5SvVvxRffEKsvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FrImlG52;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C7E2606A322
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 13:12:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C7E2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FrImlG52
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796217172; x=1827753172;
  h=date:from:to:cc:subject:message-id;
  bh=+MZ5Eghu8gvg1cetc85BNIdKehirEu8Ak6t8HR3hA4c=;
  b=FrImlG52gKbPt4JoFA74OnJZAxkGXHp/BzRiUA34gQiFk5r29InR823v
   fgRaPCqC5jrIfHi5kWXMFVBT45GT+c3Nta4N1gJ+LB0q0KcbjUike2mLw
   IZK7n4Q3GpHpswsnk79hLP0CeiRxDL4Lcds63Y2imOA8nictBd9bd6N6q
   SPDrCBARTDC5PMH2gOYVeBzQHV6OwTgrMhK5HdoFlw+3okW+Cj5SgyZ/+
   p8RP16ERh7rCDi7sC72qUBVVrOfXFXd2jBvky/gv+ywlDr0FnjIdV21Ku
   tcSj/YpAL556Chm7tb6+zzdrIVuYTtHvgrbeiDXIW2KFwii8e4l5rUje9
   A==;
X-CSE-ConnectionGUID: xFDNMFpiT+Wic9tfP64Dcw==
X-CSE-MsgGUID: x3sKlkZsQF+t/kiuRztMXA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5212386"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5212386"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 05:12:51 -0800
X-CSE-ConnectionGUID: yLzJhVzrSJeFe4vzL98buQ==
X-CSE-MsgGUID: qgXNUBxxQB+0ZiKhCfuYHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="15283419"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 02 Dec 2026 05:12:50 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYk8d-00000001ezV-16uw;
	Wed, 02 Dec 2026 13:12:47 +0000
Date: Wed, 02 Dec 2026 21:12:02 +0800
From: kernel test robot <lkp@intel.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
Subject: [pci:controller:dwc] BUILD SUCCESS
 84b8d44c17e8110e866db6e8069870ad3d26c0cf
Message-ID: <20261202211202.fvRvE5Ub-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git controller/dwc
branch HEAD: 84b8d44c17e8110e866db6e8069870ad3d26c0cf  PCI: qcom: Implement shutdown() callback

elapsed time: 3013m

configs tested: 138
configs skipped: 0

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha        randconfig-2000-20261130    gcc-16.2.0
alpha        randconfig-2001-20261130    gcc-8.5.0
alpha        randconfig-2200-20261130    gcc-14.4.0 smatch
arc          randconfig-2000-20261130    gcc-16.2.0
arc          randconfig-2001-20261130    gcc-14.4.0
arc          randconfig-2002-20261130    gcc-8.5.0
arc          randconfig-2003-20261130    gcc-8.5.0
arc          randconfig-2004-20261130    gcc-8.5.0
arc          randconfig-2005-20261130    gcc-10.5.0
arc          randconfig-2200-20261130    gcc-14.4.0 smatch
arm          randconfig-2000-20261130    gcc-14.4.0
arm          randconfig-2001-20261130    gcc-8.5.0
arm          randconfig-2002-20261130    gcc-8.5.0
arm          randconfig-2200-20261130    gcc-8.5.0  smatch
arm         randconfig-r2111-20261129    clang-24   cocci
arm64        randconfig-2000-20261130    gcc-8.5.0
arm64        randconfig-2001-20261130    gcc-8.5.0
arm64        randconfig-2002-20261130    gcc-8.5.0
arm64        randconfig-2200-20261130    gcc-13.5.0 smatch
arm64       randconfig-r2107-20261129    gcc-8.5.0  cocci
csky         randconfig-2000-20261130    gcc-12.5.0
csky         randconfig-2001-20261130    gcc-14.4.0
csky         randconfig-2200-20261130    gcc-16.2.0 smatch
hexagon      randconfig-2000-20261130    clang-24
hexagon      randconfig-2001-20261130    clang-17
hexagon      randconfig-2200-20261130    clang-19   smatch
i386         randconfig-2000-20261130    gcc-14
i386         randconfig-2001-20261130    gcc-14
i386         randconfig-2002-20261130    clang-22
i386         randconfig-2003-20261130    clang-22
i386         randconfig-2004-20261130    gcc-14
i386         randconfig-2005-20261130    gcc-14
i386         randconfig-2100-20261130    clang-22   cocci
i386         randconfig-2101-20261130    gcc-14     cocci
i386         randconfig-2102-20261130    gcc-14     cocci
i386         randconfig-2103-20261130    clang-22   cocci
i386         randconfig-2104-20261130    clang-22   cocci
i386         randconfig-2105-20261130    gcc-14     cocci
i386         randconfig-2200-20261130    gcc-14     smatch
i386        randconfig-r2103-20261130    gcc-14     cocci
loongarch    randconfig-2000-20261130    clang-18
loongarch    randconfig-2001-20261130    gcc-13.5.0
loongarch    randconfig-2200-20261130    gcc-16.2.0 smatch
loongarch   randconfig-r2101-20261130    clang-18   cocci
loongarch   randconfig-r2108-20261129    gcc-13.5.0 cocci
m68k         randconfig-2000-20261130    gcc-13.5.0
m68k         randconfig-2001-20261130    gcc-15.3.0
m68k         randconfig-2200-20261130    gcc-11.5.0 smatch
m68k        randconfig-r2311-20261130    gcc-8.5.0  sparse
microblaze   randconfig-2000-20261130    gcc-16.2.0
microblaze   randconfig-2001-20261130    gcc-8.5.0
microblaze   randconfig-2200-20261130    gcc-14.4.0 smatch
mips         randconfig-2000-20261130    clang-24
mips         randconfig-2001-20261130    clang-24
mips         randconfig-2002-20261130    gcc-8.5.0
mips         randconfig-2200-20261130    clang-20   smatch
mips        randconfig-r2100-20261130    gcc-8.5.0  cocci
nios2        randconfig-2000-20261130    gcc-8.5.0
nios2        randconfig-2001-20261130    gcc-8.5.0
nios2        randconfig-2200-20261130    gcc-11.5.0 smatch
openrisc     randconfig-2000-20261130    gcc-16.2.0
openrisc     randconfig-2001-20261130    gcc-16.2.0
openrisc     randconfig-2002-20261130    gcc-12.5.0
openrisc     randconfig-2200-20261130    gcc-16.2.0 smatch
openrisc    randconfig-r2102-20261130    gcc-11.5.0 cocci
openrisc    randconfig-r2305-20261130    gcc-15.3.0 sparse
openrisc    randconfig-r2307-20261130    gcc-15.3.0 sparse
parisc       randconfig-2000-20261130    gcc-10.5.0
parisc       randconfig-2001-20261130    gcc-8.5.0
parisc       randconfig-2200-20261130    gcc-12.5.0 smatch
parisc      randconfig-r2109-20261129    gcc-11.5.0 cocci
parisc      randconfig-r2304-20261130    gcc-15.3.0 sparse
parisc      randconfig-r2308-20261130    gcc-11.5.0 sparse
powerpc      randconfig-2000-20261130    clang-24
powerpc      randconfig-2001-20261130    gcc-11.5.0
powerpc      randconfig-2002-20261130    gcc-9.5.0
powerpc      randconfig-2200-20261130    clang-24   smatch
powerpc     randconfig-r2110-20261129    clang-17   cocci
powerpc64    randconfig-2000-20261130    clang-24
powerpc64    randconfig-2001-20261130    clang-21
powerpc64    randconfig-2002-20261130    gcc-11.5.0
powerpc64    randconfig-2200-20261129    clang-24   smatch
powerpc64   randconfig-r2302-20261130    gcc-15.3.0 sparse
riscv        randconfig-2000-20261130    gcc-9.5.0
riscv        randconfig-2001-20261130    clang-22
riscv        randconfig-2002-20261130    gcc-13.5.0
riscv        randconfig-2003-20261130    clang-24
riscv        randconfig-2004-20261130    gcc-13.5.0
riscv        randconfig-2005-20261130    gcc-15.3.0
riscv        randconfig-2200-20261130    gcc-8.5.0  smatch
riscv       randconfig-r2104-20261130    clang-21   cocci
riscv       randconfig-r2300-20261130    clang-17   sparse
riscv       randconfig-r2303-20261130    gcc-8.5.0  sparse
s390         randconfig-2000-20261130    clang-17
s390         randconfig-2001-20261130    gcc-8.5.0
s390         randconfig-2002-20261130    clang-24
s390         randconfig-2003-20261130    clang-24
s390         randconfig-2004-20261130    gcc-13.5.0
s390         randconfig-2005-20261130    gcc-8.5.0
s390         randconfig-2200-20261130    gcc-11.5.0 smatch
s390        randconfig-r2105-20261130    gcc-11.5.0 cocci
sh           randconfig-2000-20261130    gcc-12.5.0
sh           randconfig-2001-20261130    gcc-14.4.0
sh           randconfig-2002-20261130    gcc-16.2.0
sh           randconfig-2003-20261130    gcc-16.2.0
sh           randconfig-2004-20261130    gcc-16.2.0
sh           randconfig-2005-20261130    gcc-16.2.0
sh           randconfig-2200-20261130    gcc-16.2.0 smatch
sparc        randconfig-2000-20261130    gcc-16.2.0
sparc        randconfig-2001-20261130    gcc-14.4.0
sparc        randconfig-2200-20261130    gcc-14.4.0 smatch
sparc64      randconfig-2000-20261130    gcc-13.5.0
sparc64      randconfig-2001-20261130    gcc-8.5.0
sparc64      randconfig-2200-20261130    clang-24   smatch
sparc64     randconfig-r2301-20261130    clang-24   sparse
um           randconfig-2000-20261130    clang-17
um           randconfig-2001-20261130    clang-22
um           randconfig-2200-20261130    clang-17   smatch
um          randconfig-r2310-20261130    gcc-14     sparse
x86_64       randconfig-2000-20261130    gcc-12
x86_64       randconfig-2001-20261130    clang-22
x86_64       randconfig-2002-20261130    gcc-12
x86_64       randconfig-2003-20261130    clang-22
x86_64       randconfig-2004-20261130    gcc-14
x86_64       randconfig-2005-20261130    clang-22
x86_64       randconfig-2100-20261130    clang-22   cocci
x86_64       randconfig-2101-20261130    clang-22   cocci
x86_64       randconfig-2102-20261130    gcc-14     cocci
x86_64       randconfig-2103-20261130    clang-22   cocci
x86_64       randconfig-2104-20261130    clang-22   cocci
x86_64       randconfig-2105-20261130    clang-22   cocci
x86_64       randconfig-2200-20261130    gcc-14     smatch
x86_64      randconfig-r2106-20261129    gcc-14     cocci
x86_64      randconfig-r2306-20261130    clang-22   sparse
xtensa       randconfig-2000-20261130    gcc-8.5.0
xtensa       randconfig-2001-20261130    gcc-12.5.0
xtensa       randconfig-2200-20261130    gcc-8.5.0  smatch
xtensa      randconfig-r2309-20261130    gcc-11.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
