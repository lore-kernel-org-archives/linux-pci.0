Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491750;
	b=hiLLrP3pusJE8jz+k5i0vFT9jmTsl93YQWiBlGJKCJ9cEmvgrZNWY/npwRrkwfG0+Xoo
	 6W/UcEJX+niBGI4UlAbOMDBr780Qy3QNR2H4mJ2q7xw1RfmqHvNPD7vYe/O7ekxRkwBnK
	 Z4DgHsZeqjHHK0Qh6sqLF6F1u3FSs3QVXqMP6hZ2ODtCGBEYDdqEtyhugiedZvMWWbwRN
	 c5aQqMwnrVv/W5oPYFuLRR5gX4s1Wj6jw0ukkhRq54FzbKMwt9Zg96um4gwnVdugIw4IA
	 MREG0pJ7UA+0tqAGwAnA64AO7R4+7tV7yCvwoFegSBnoc0rQESPzGhHEttdZnNFMiZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491750;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Zcz0TAz7ZEuSuf/aX6IbYepRkOmNXKsEZhVqrU8Qot0=;
	b=TgHG8GvF9/CFdg/TsMK+NqhvBuihW0GsX37Kz4P3TqJVVFGA5FoGHQtqdAt30ICfI1OE
	 BEe6jbpmlm1TaOUOVljdOKd9gEfazxxtfD0Fr6W71OfHKan0gPejQWYoZo+GyG18MLchD
	 GfW0EDGjX09bgoeT95WUEl2RNO94/c9rtxLAywRvc/GfpYI+9f57JYxvJoHmW8ZlDLEsL
	 OA/sf/xO9bhcrM2arm318KHdY+2zYAOPGioDfjmPPbWlRPfMxB0ZEAmQMe96mDtD7b8Cu
	 yIoIlO5BfQyIuzwwYaBKTKiyAq6PWQ0SDTvn7273cbKstAARNHpkoWkpcmMdw7BXYvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QPUfupK5;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A0B2606A329
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 07:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A0B2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QPUfupK5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797491750; x=1829027750;
  h=date:from:to:cc:subject:message-id;
  bh=Zcz0TAz7ZEuSuf/aX6IbYepRkOmNXKsEZhVqrU8Qot0=;
  b=QPUfupK516HUjJFiiMCN+Jl+l/ULObMwPPOr3hs0NLWuycr7+iF75lQO
   nIYUvkZaFcbkohKt4C4/Z72a6rjlXLnrYXI+HeLLhEB2PoXWCxvKd0sz5
   trU+OI6u9g/k8DJQcIWDLojjBCfWfE3mkfO8Zmm6/1ILxeneizK5yRnwv
   612DPTY908QiPocm6LCAmgr68IoBg9MnpmS0bglpLr8jIuxsLYh1pfiLm
   b73cqSHsasuS750ddSit7R2c/p2b0/wqhySC7Hpevx7beAysO767Dn1eQ
   YhCeGDDquOWa7W12pkSJ3bDqZXihqa75U9nD0KUmuhpJOsdJpS9pQuQkr
   g==;
X-CSE-ConnectionGUID: bM4/75vASpu9meHu90GJ7Q==
X-CSE-MsgGUID: K8l+hMFdS/GBZK4+kdnVYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6740311"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6740311"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 23:15:48 -0800
X-CSE-ConnectionGUID: yK3Cv8nJRDq7wKlQPUwQ5Q==
X-CSE-MsgGUID: YNWxo5pQTEy23GCkL4lpHQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17641275"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa002.jf.intel.com with ESMTP; 16 Dec 2026 23:15:46 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe5iK-00000000MbI-0TOo;
	Thu, 17 Dec 2026 07:15:44 +0000
Date: Thu, 17 Dec 2026 15:15:00 +0800
From: kernel test robot <lkp@intel.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org
Subject: [pci:controller:dwc-stm32] BUILD SUCCESS
 fe31a86499e9d812c0c3fcb46eb2a4dfaf883dc8
Message-ID: <20261217151500.WXoSd51I-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git controller/dwc-stm32
branch HEAD: fe31a86499e9d812c0c3fcb46eb2a4dfaf883dc8  PCI: stm32: Skip polling L23 Ready after PME_Turn_Off broadcast

elapsed time: 1836m

configs tested: 670
configs skipped: 9

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                          defconfig    gcc-16.2.0
alpha           randconfig-2000-20261216    gcc-10.5.0
alpha           randconfig-2001-20261216    gcc-10.5.0
alpha           randconfig-2200-20261216    gcc-14.4.0 smatch
alpha           randconfig-2200-20261217    gcc-15.3.0 smatch
alpha          randconfig-r2101-20261216    gcc-16.2.0 cocci
alpha          randconfig-r2101-20261216    gcc-8.5.0  cocci
alpha          randconfig-r2102-20261216    clang-20   cocci
alpha          randconfig-r2102-20261216    gcc-8.5.0  cocci
alpha          randconfig-r2105-20261216    gcc-16.2.0 cocci
alpha          randconfig-r2106-20261217    gcc-11.5.0 cocci
alpha          randconfig-r2109-20261216    clang-23   cocci
alpha          randconfig-r2110-20261216    clang-24   cocci
alpha          randconfig-r2302-20261216    gcc-12.5.0 sparse
alpha          randconfig-r2303-20261216    gcc-8.5.0  sparse
alpha          randconfig-r2304-20261216    clang-24   sparse
alpha          randconfig-r2305-20261216    gcc-14     sparse
alpha          randconfig-r2306-20261216    gcc-15.3.0 sparse
alpha          randconfig-r2306-20261217    gcc-8.5.0  sparse
alpha          randconfig-r2308-20261216    clang-17   sparse
alpha          randconfig-r2309-20261217    gcc-8.5.0  sparse
arc                     axs101_defconfig    gcc-16.2.0
arc                            defconfig    gcc-16.2.0
arc             randconfig-2000-20261216    gcc-14.4.0
arc             randconfig-2000-20261217    gcc-11.5.0
arc             randconfig-2001-20261216    gcc-14.4.0
arc             randconfig-2001-20261217    gcc-11.5.0
arc             randconfig-2002-20261216    gcc-14.4.0
arc             randconfig-2002-20261217    gcc-11.5.0
arc             randconfig-2003-20261216    gcc-14.4.0
arc             randconfig-2003-20261217    gcc-11.5.0
arc             randconfig-2004-20261216    gcc-14.4.0
arc             randconfig-2004-20261217    gcc-11.5.0
arc             randconfig-2005-20261216    gcc-14.4.0
arc             randconfig-2005-20261217    gcc-11.5.0
arc             randconfig-2006-20261216    clang-17
arc             randconfig-2006-20261217    clang-24
arc             randconfig-2007-20261216    clang-17
arc             randconfig-2007-20261217    clang-24
arc             randconfig-2200-20261216    gcc-10.5.0 smatch
arc            randconfig-r2106-20261217    gcc-16.2.0 cocci
arc            randconfig-r2108-20261216    gcc-13.5.0 cocci
arc            randconfig-r2109-20261216    gcc-13.5.0 cocci
arc            randconfig-r2110-20261216    gcc-8.5.0  cocci
arc            randconfig-r2301-20261216    gcc-8.5.0  sparse
arc            randconfig-r2306-20261216    gcc-8.5.0  sparse
arc            randconfig-r2307-20261216    gcc-16.2.0 sparse
arc                   vdk_hs38_defconfig    gcc-16.2.0
arm                            defconfig    gcc-16.2.0
arm                 footbridge_defconfig    gcc-16.2.0
arm                 jornada720_defconfig    clang-24
arm              milbeaut_m10v_defconfig    gcc-16.2.0
arm                       mmp2_defconfig    gcc-16.2.0
arm                   mvebu_v5_defconfig    clang-17
arm                        mxs_defconfig    clang-24
arm                    nhk8815_defconfig    clang-24
arm                     pxa910_defconfig    gcc-16.2.0
arm                       qcom_defconfig    clang-24
arm             randconfig-2000-20261216    gcc-8.5.0
arm             randconfig-2000-20261217    clang-17
arm             randconfig-2001-20261216    gcc-8.5.0
arm             randconfig-2001-20261217    clang-17
arm             randconfig-2002-20261216    gcc-8.5.0
arm             randconfig-2002-20261217    clang-17
arm             randconfig-2003-20261216    clang-17
arm             randconfig-2003-20261217    clang-24
arm             randconfig-2004-20261216    clang-17
arm             randconfig-2004-20261217    clang-24
arm             randconfig-2005-20261216    clang-17
arm             randconfig-2005-20261217    clang-24
arm             randconfig-2006-20261216    clang-17
arm             randconfig-2006-20261217    clang-24
arm             randconfig-2200-20261216    gcc-16.2.0 smatch
arm             randconfig-2200-20261217    gcc-13.5.0 smatch
arm            randconfig-r2100-20261216    gcc-8.5.0  cocci
arm            randconfig-r2101-20261216    gcc-12     cocci
arm            randconfig-r2101-20261216    gcc-13.5.0 cocci
arm            randconfig-r2106-20261216    clang-24   cocci
arm            randconfig-r2107-20261216    clang-23   cocci
arm            randconfig-r2107-20261216    clang-24   cocci
arm            randconfig-r2107-20261216    gcc-8.5.0  cocci
arm            randconfig-r2108-20261216    gcc-8.5.0  cocci
arm            randconfig-r2110-20261216    gcc-16.2.0 cocci
arm            randconfig-r2300-20261216    clang-22   sparse
arm            randconfig-r2300-20261216    clang-24   sparse
arm            randconfig-r2300-20261216    gcc-16.2.0 sparse
arm            randconfig-r2301-20261216    clang-24   sparse
arm            randconfig-r2306-20261216    clang-17   sparse
arm            randconfig-r2308-20261216    gcc-9.5.0  sparse
arm                    s3c6400_defconfig    clang-17
arm                    s3c6400_defconfig    clang-20
arm                      sama5_defconfig    clang-24
arm                    socfpga_defconfig    clang-24
arm                   spear3xx_defconfig    gcc-16.2.0
arm                   spear6xx_defconfig    gcc-16.2.0
arm                      stm32_defconfig    gcc-16.2.0
arm                    wpcm450_defconfig    clang-24
arm                    wpcm450_defconfig    gcc-16.2.0
arm64                          defconfig    gcc-16.2.0
arm64                          defconfig    gcc-16.2.0
arm64           randconfig-2000-20261216    gcc-8.5.0
arm64           randconfig-2000-20261217    clang-17
arm64           randconfig-2001-20261216    gcc-8.5.0
arm64           randconfig-2001-20261217    clang-17
arm64           randconfig-2002-20261216    gcc-8.5.0
arm64           randconfig-2002-20261217    clang-17
arm64           randconfig-2003-20261216    gcc-14.4.0
arm64           randconfig-2003-20261217    gcc-16.2.0
arm64           randconfig-2004-20261216    gcc-14.4.0
arm64           randconfig-2004-20261217    gcc-16.2.0
arm64           randconfig-2005-20261216    gcc-14.4.0
arm64           randconfig-2005-20261217    gcc-16.2.0
arm64           randconfig-2006-20261216    gcc-14.4.0
arm64           randconfig-2006-20261217    gcc-16.2.0
arm64           randconfig-2200-20261216    gcc-13.5.0 smatch
arm64           randconfig-2200-20261217    gcc-12.5.0 smatch
arm64          randconfig-r2107-20261216    gcc-13.5.0 cocci
arm64          randconfig-r2108-20261217    gcc-11.5.0 cocci
arm64          randconfig-r2111-20261216    gcc-13.5.0 cocci
arm64          randconfig-r2301-20261216    clang-22   sparse
arm64          randconfig-r2302-20261216    clang-24   sparse
arm64          randconfig-r2304-20261216    gcc-11.5.0 sparse
arm64          randconfig-r2306-20261216    gcc-16.2.0 sparse
arm64          randconfig-r2310-20261216    gcc-16.2.0 sparse
arm64          randconfig-r2311-20261216    gcc-16.2.0 sparse
csky                           defconfig    gcc-16.2.0
csky            randconfig-2000-20261216    gcc-12.5.0
csky            randconfig-2000-20261217    gcc-13.5.0
csky            randconfig-2001-20261216    gcc-12.5.0
csky            randconfig-2001-20261217    gcc-13.5.0
csky            randconfig-2002-20261216    gcc-14.4.0
csky            randconfig-2002-20261217    gcc-16.2.0
csky            randconfig-2003-20261216    gcc-14.4.0
csky            randconfig-2003-20261217    gcc-16.2.0
csky            randconfig-2200-20261216    gcc-16.2.0 smatch
csky           randconfig-r2100-20261216    gcc-13.5.0 cocci
csky           randconfig-r2100-20261216    gcc-15.3.0 cocci
csky           randconfig-r2101-20261216    gcc-15.3.0 cocci
csky           randconfig-r2103-20261216    gcc-16.2.0 cocci
csky           randconfig-r2104-20261216    gcc-13.5.0 cocci
csky           randconfig-r2104-20261216    gcc-8.5.0  cocci
csky           randconfig-r2107-20261216    gcc-10.5.0 cocci
csky           randconfig-r2302-20261216    clang-24   sparse
csky           randconfig-r2302-20261216    gcc-11.5.0 sparse
csky           randconfig-r2306-20261216    gcc-16.2.0 sparse
csky           randconfig-r2309-20261216    gcc-15.3.0 sparse
csky           randconfig-r2311-20261216    gcc-14.4.0 sparse
csky           randconfig-r2311-20261216    gcc-8.5.0  sparse
hexagon                        defconfig    gcc-16.2.0
hexagon         randconfig-2000-20261216    gcc-12.5.0
hexagon         randconfig-2000-20261217    gcc-13.5.0
hexagon         randconfig-2001-20261216    gcc-12.5.0
hexagon         randconfig-2001-20261217    gcc-13.5.0
hexagon         randconfig-2002-20261216    clang-24
hexagon         randconfig-2002-20261217    clang-24
hexagon         randconfig-2003-20261216    clang-24
hexagon         randconfig-2003-20261217    clang-24
hexagon         randconfig-2200-20261216    clang-24   smatch
hexagon        randconfig-r2101-20261216    gcc-15.3.0 cocci
hexagon        randconfig-r2102-20261216    gcc-12     cocci
hexagon        randconfig-r2103-20261216    gcc-13.5.0 cocci
hexagon        randconfig-r2106-20261216    clang-18   cocci
hexagon        randconfig-r2106-20261216    gcc-8.5.0  cocci
hexagon        randconfig-r2109-20261216    gcc-8.5.0  cocci
hexagon        randconfig-r2300-20261216    clang-24   sparse
hexagon        randconfig-r2302-20261216    clang-20   sparse
i386                           defconfig    gcc-16.2.0
i386            randconfig-2000-20261216    gcc-14
i386            randconfig-2000-20261217    gcc-14
i386            randconfig-2001-20261216    gcc-14
i386            randconfig-2001-20261217    gcc-14
i386            randconfig-2002-20261216    gcc-14
i386            randconfig-2002-20261217    gcc-14
i386            randconfig-2003-20261216    gcc-14
i386            randconfig-2003-20261217    gcc-14
i386            randconfig-2004-20261216    gcc-14
i386            randconfig-2004-20261217    gcc-14
i386            randconfig-2005-20261216    gcc-14
i386            randconfig-2005-20261217    gcc-14
i386            randconfig-2006-20261216    clang-23
i386            randconfig-2007-20261216    clang-23
i386            randconfig-2008-20261216    clang-23
i386            randconfig-2009-20261216    clang-23
i386            randconfig-2010-20261216    clang-23
i386            randconfig-2011-20261216    clang-23
i386            randconfig-2012-20261216    clang-23
i386            randconfig-2100-20261216    clang-23   cocci
i386            randconfig-2101-20261216    clang-23   cocci
i386            randconfig-2102-20261216    clang-23   cocci
i386            randconfig-2103-20261216    clang-23   cocci
i386            randconfig-2104-20261216    clang-23   cocci
i386            randconfig-2105-20261216    clang-23   cocci
i386            randconfig-2200-20261216    gcc-14     smatch
i386            randconfig-2200-20261217    gcc-14     smatch
i386            randconfig-2300-20261216    gcc-14     sparse
i386            randconfig-2300-20261217    gcc-14     sparse
i386            randconfig-2301-20261216    gcc-14     sparse
i386            randconfig-2301-20261217    gcc-14     sparse
i386            randconfig-2302-20261216    gcc-14     sparse
i386            randconfig-2302-20261217    gcc-14     sparse
i386           randconfig-r2103-20261216    clang-20   cocci
i386           randconfig-r2103-20261216    gcc-12     cocci
i386           randconfig-r2105-20261216    gcc-15.3.0 cocci
i386           randconfig-r2106-20261216    gcc-10.5.0 cocci
i386           randconfig-r2110-20261217    gcc-16.2.0 cocci
i386           randconfig-r2301-20261216    clang-22   sparse
i386           randconfig-r2303-20261216    clang-20   sparse
i386           randconfig-r2303-20261216    clang-24   sparse
i386           randconfig-r2304-20261216    gcc-14     sparse
loongarch                      defconfig    clang-22
loongarch       randconfig-2000-20261216    gcc-10.5.0
loongarch       randconfig-2000-20261217    gcc-8.5.0
loongarch       randconfig-2001-20261216    gcc-10.5.0
loongarch       randconfig-2001-20261217    gcc-8.5.0
loongarch       randconfig-2002-20261216    clang-24
loongarch       randconfig-2002-20261217    clang-24
loongarch       randconfig-2003-20261216    clang-24
loongarch       randconfig-2003-20261217    clang-24
loongarch       randconfig-2200-20261216    gcc-13.5.0 smatch
loongarch       randconfig-2200-20261217    gcc-16.2.0 smatch
loongarch      randconfig-r2100-20261216    gcc-12     cocci
loongarch      randconfig-r2104-20261216    gcc-11.5.0 cocci
loongarch      randconfig-r2109-20261216    clang-24   cocci
loongarch      randconfig-r2109-20261217    gcc-16.2.0 cocci
loongarch      randconfig-r2110-20261216    gcc-13.5.0 cocci
loongarch      randconfig-r2111-20261216    clang-24   cocci
loongarch      randconfig-r2303-20261216    clang-22   sparse
loongarch      randconfig-r2305-20261216    clang-24   sparse
loongarch      randconfig-r2311-20261216    gcc-8.5.0  sparse
m68k                    amcore_defconfig    clang-24
m68k                    amcore_defconfig    gcc-16.2.0
m68k                     amiga_defconfig    clang-20
m68k                  bvme6000_defconfig    gcc-16.2.0
m68k                           defconfig    clang-22
m68k                     hp300_defconfig    gcc-16.2.0
m68k                  m5208evb_defconfig    gcc-16.2.0
m68k                       q40_defconfig    clang-24
m68k                       q40_defconfig    gcc-16.2.0
m68k            randconfig-2000-20261216    gcc-10.5.0
m68k            randconfig-2001-20261216    gcc-10.5.0
m68k            randconfig-2200-20261216    gcc-11.5.0 smatch
m68k           randconfig-r2302-20261216    clang-22   sparse
m68k           randconfig-r2303-20261216    gcc-11.5.0 sparse
m68k           randconfig-r2303-20261216    gcc-12.5.0 sparse
m68k           randconfig-r2304-20261216    clang-20   sparse
m68k           randconfig-r2307-20261216    gcc-8.5.0  sparse
m68k           randconfig-r2310-20261216    gcc-16.2.0 sparse
m68k                     sun3x_defconfig    gcc-16.2.0
microblaze                     defconfig    clang-22
microblaze      randconfig-2000-20261216    gcc-10.5.0
microblaze      randconfig-2001-20261216    gcc-10.5.0
microblaze      randconfig-2200-20261216    gcc-8.5.0  smatch
microblaze      randconfig-2200-20261217    gcc-15.3.0 smatch
microblaze     randconfig-r2106-20261216    gcc-13.5.0 cocci
microblaze     randconfig-r2110-20261216    clang-24   cocci
microblaze     randconfig-r2111-20261216    clang-23   cocci
microblaze     randconfig-r2111-20261216    gcc-8.5.0  cocci
microblaze     randconfig-r2303-20261216    gcc-16.2.0 sparse
microblaze     randconfig-r2307-20261216    gcc-16.2.0 sparse
microblaze     randconfig-r2307-20261217    gcc-8.5.0  sparse
microblaze     randconfig-r2309-20261216    gcc-14.4.0 sparse
microblaze     randconfig-r2309-20261216    gcc-15.3.0 sparse
microblaze     randconfig-r2310-20261216    gcc-8.5.0  sparse
microblaze     randconfig-r2310-20261217    gcc-8.5.0  sparse
microblaze     randconfig-r2311-20261216    gcc-16.2.0 sparse
mips                     ath25_defconfig    gcc-16.2.0
mips                    cobalt_defconfig    gcc-16.2.0
mips           econet_en751221_defconfig    gcc-16.2.0
mips                      ip27_defconfig    clang-20
mips             maltasmvp_eva_defconfig    clang-24
mips               maltaup_xpa_defconfig    gcc-16.2.0
mips                      mtx1_defconfig    gcc-16.2.0
mips            randconfig-2000-20261216    clang-24
mips            randconfig-2000-20261217    gcc-9.5.0
mips            randconfig-2001-20261216    clang-24
mips            randconfig-2001-20261217    gcc-9.5.0
mips            randconfig-2002-20261216    clang-24
mips            randconfig-2002-20261217    gcc-9.5.0
mips            randconfig-2200-20261216    clang-23   smatch
mips            randconfig-2200-20261217    clang-24   smatch
mips           randconfig-r2100-20261216    gcc-15.3.0 cocci
mips           randconfig-r2101-20261216    gcc-13.5.0 cocci
mips           randconfig-r2104-20261216    gcc-12     cocci
mips           randconfig-r2107-20261216    gcc-13.5.0 cocci
mips           randconfig-r2108-20261216    clang-24   cocci
mips           randconfig-r2110-20261216    gcc-13.5.0 cocci
mips           randconfig-r2111-20261216    gcc-13.5.0 cocci
mips           randconfig-r2111-20261216    gcc-16.2.0 cocci
mips           randconfig-r2301-20261216    gcc-16.2.0 sparse
mips           randconfig-r2304-20261216    gcc-8.5.0  sparse
mips           randconfig-r2308-20261216    gcc-8.5.0  sparse
mips           randconfig-r2309-20261216    gcc-8.5.0  sparse
mips           randconfig-r2310-20261216    gcc-15.3.0 sparse
mips                      rs90_defconfig    gcc-16.2.0
mips              sb1250_swarm_defconfig    gcc-16.2.0
nios2                          defconfig    clang-22
nios2           randconfig-2000-20261216    gcc-10.5.0
nios2           randconfig-2000-20261217    gcc-8.5.0
nios2           randconfig-2001-20261216    gcc-10.5.0
nios2           randconfig-2001-20261217    gcc-8.5.0
nios2           randconfig-2002-20261216    clang-24
nios2           randconfig-2002-20261217    clang-24
nios2           randconfig-2003-20261216    clang-24
nios2           randconfig-2003-20261217    clang-24
nios2           randconfig-2200-20261216    gcc-8.5.0  smatch
nios2           randconfig-2200-20261217    gcc-8.5.0  smatch
nios2          randconfig-r2103-20261216    gcc-11.5.0 cocci
nios2          randconfig-r2304-20261216    gcc-12.5.0 sparse
nios2          randconfig-r2305-20261216    clang-22   sparse
nios2          randconfig-r2307-20261216    gcc-15.3.0 sparse
openrisc    de0_nano_multicore_defconfig    clang-24
openrisc                       defconfig    gcc-16.2.0
openrisc             or1klitex_defconfig    gcc-16.2.0
openrisc        randconfig-2000-20261216    clang-24
openrisc        randconfig-2000-20261217    gcc-9.5.0
openrisc        randconfig-2001-20261216    clang-24
openrisc        randconfig-2001-20261217    gcc-9.5.0
openrisc        randconfig-2002-20261216    clang-24
openrisc        randconfig-2002-20261217    gcc-9.5.0
openrisc        randconfig-2200-20261216    gcc-16.2.0 smatch
openrisc        randconfig-2200-20261217    gcc-15.3.0 smatch
openrisc       randconfig-r2100-20261216    gcc-16.2.0 cocci
openrisc       randconfig-r2102-20261216    gcc-15.3.0 cocci
openrisc       randconfig-r2307-20261216    gcc-8.5.0  sparse
openrisc       randconfig-r2309-20261216    gcc-8.5.0  sparse
openrisc       randconfig-r2311-20261216    gcc-15.3.0 sparse
parisc                         defconfig    gcc-16.2.0
parisc          randconfig-2000-20261216    gcc-10.5.0
parisc          randconfig-2000-20261217    gcc-8.5.0
parisc          randconfig-2001-20261216    gcc-10.5.0
parisc          randconfig-2001-20261217    gcc-8.5.0
parisc          randconfig-2002-20261216    gcc-13.5.0
parisc          randconfig-2002-20261217    clang-24
parisc          randconfig-2003-20261216    gcc-13.5.0
parisc          randconfig-2003-20261217    clang-24
parisc          randconfig-2200-20261216    gcc-8.5.0  smatch
parisc          randconfig-2200-20261217    gcc-13.5.0 smatch
parisc         randconfig-r2100-20261216    gcc-13.5.0 cocci
parisc         randconfig-r2102-20261216    gcc-13.5.0 cocci
parisc         randconfig-r2105-20261216    clang-20   cocci
parisc         randconfig-r2106-20261216    clang-23   cocci
parisc         randconfig-r2109-20261216    gcc-8.5.0  cocci
parisc         randconfig-r2110-20261217    gcc-11.5.0 cocci
parisc         randconfig-r2300-20261216    gcc-11.5.0 sparse
parisc         randconfig-r2303-20261216    clang-24   sparse
parisc         randconfig-r2304-20261216    clang-22   sparse
parisc         randconfig-r2305-20261216    gcc-11.5.0 sparse
parisc         randconfig-r2308-20261216    gcc-15.3.0 sparse
parisc         randconfig-r2311-20261217    gcc-8.5.0  sparse
parisc64                    alldefconfig    gcc-16.2.0
parisc64                       defconfig    clang-22
powerpc                  eiger_defconfig    gcc-16.2.0
powerpc                 ep88xc_defconfig    clang-24
powerpc               gamecube_defconfig    clang-20
powerpc               gamecube_defconfig    gcc-16.2.0
powerpc              lite5200b_defconfig    clang-17
powerpc              microwatt_defconfig    gcc-16.2.0
powerpc            mpc834x_itx_defconfig    clang-24
powerpc            mpc837x_rdb_defconfig    clang-24
powerpc             mpc866_ads_defconfig    gcc-16.2.0
powerpc             mpc885_ads_defconfig    gcc-16.2.0
powerpc                 pcm030_defconfig    clang-24
powerpc                ppa8548_defconfig    gcc-16.2.0
powerpc         randconfig-2000-20261216    gcc-11.5.0
powerpc         randconfig-2000-20261217    clang-17
powerpc         randconfig-2001-20261216    gcc-11.5.0
powerpc         randconfig-2001-20261217    clang-17
powerpc         randconfig-2002-20261216    gcc-11.5.0
powerpc         randconfig-2002-20261217    clang-17
powerpc         randconfig-2003-20261216    gcc-13.5.0
powerpc         randconfig-2003-20261217    clang-24
powerpc         randconfig-2004-20261216    gcc-13.5.0
powerpc         randconfig-2004-20261217    clang-24
powerpc         randconfig-2200-20261216    clang-24   smatch
powerpc        randconfig-r2101-20261216    gcc-11.5.0 cocci
powerpc        randconfig-r2102-20261216    gcc-13.5.0 cocci
powerpc        randconfig-r2103-20261216    gcc-15.3.0 cocci
powerpc        randconfig-r2104-20261216    gcc-16.2.0 cocci
powerpc        randconfig-r2105-20261216    gcc-13.5.0 cocci
powerpc        randconfig-r2106-20261216    gcc-13.5.0 cocci
powerpc        randconfig-r2108-20261216    clang-18   cocci
powerpc        randconfig-r2108-20261216    clang-24   cocci
powerpc        randconfig-r2109-20261217    gcc-11.5.0 cocci
powerpc        randconfig-r2301-20261216    gcc-14     sparse
powerpc        randconfig-r2305-20261216    gcc-12.5.0 sparse
powerpc        randconfig-r2307-20261216    gcc-15.3.0 sparse
powerpc        randconfig-r2310-20261216    gcc-8.5.0  sparse
powerpc               sam440ep_defconfig    gcc-16.2.0
powerpc                sequoia_defconfig    gcc-16.2.0
powerpc                skiroot_defconfig    clang-24
powerpc                stx_gp3_defconfig    clang-24
powerpc                stx_gp3_defconfig    gcc-16.2.0
powerpc                   warp_defconfig    clang-20
powerpc64                   alldefconfig    clang-20
powerpc64                   alldefconfig    clang-24
powerpc64       randconfig-2000-20261216    gcc-11.5.0
powerpc64       randconfig-2000-20261217    clang-17
powerpc64       randconfig-2001-20261216    gcc-11.5.0
powerpc64       randconfig-2001-20261217    clang-17
powerpc64       randconfig-2002-20261216    gcc-11.5.0
powerpc64       randconfig-2002-20261217    clang-17
powerpc64       randconfig-2003-20261216    gcc-13.5.0
powerpc64       randconfig-2003-20261217    clang-24
powerpc64       randconfig-2004-20261216    gcc-13.5.0
powerpc64       randconfig-2004-20261217    clang-24
powerpc64       randconfig-2200-20261216    gcc-8.5.0  smatch
powerpc64      randconfig-r2108-20261216    clang-23   cocci
powerpc64      randconfig-r2111-20261216    gcc-10.5.0 cocci
powerpc64      randconfig-r2300-20261216    clang-22   sparse
powerpc64      randconfig-r2300-20261216    gcc-12.5.0 sparse
powerpc64      randconfig-r2302-20261216    gcc-8.5.0  sparse
powerpc64      randconfig-r2310-20261216    gcc-14.4.0 sparse
riscv                          defconfig    gcc-16.2.0
riscv               nommu_k210_defconfig    clang-24
riscv           randconfig-2000-20261216    gcc-15.3.0
riscv           randconfig-2000-20261217    gcc-8.5.0
riscv           randconfig-2001-20261216    gcc-15.3.0
riscv           randconfig-2001-20261217    gcc-8.5.0
riscv           randconfig-2002-20261216    gcc-15.3.0
riscv           randconfig-2002-20261217    gcc-8.5.0
riscv           randconfig-2003-20261216    gcc-15.3.0
riscv           randconfig-2003-20261217    gcc-8.5.0
riscv           randconfig-2004-20261216    gcc-15.3.0
riscv           randconfig-2004-20261217    gcc-8.5.0
riscv           randconfig-2005-20261216    gcc-15.3.0
riscv           randconfig-2005-20261217    gcc-8.5.0
riscv           randconfig-2006-20261216    gcc-8.5.0
riscv           randconfig-2006-20261217    clang-21
riscv           randconfig-2007-20261216    gcc-8.5.0
riscv           randconfig-2007-20261217    clang-21
riscv           randconfig-2200-20261216    gcc-8.5.0  smatch
riscv           randconfig-2200-20261217    clang-21   smatch
riscv          randconfig-r2104-20261216    gcc-15.3.0 cocci
riscv          randconfig-r2109-20261216    gcc-13.5.0 cocci
riscv          randconfig-r2111-20261216    clang-24   cocci
riscv          randconfig-r2305-20261216    clang-24   sparse
riscv          randconfig-r2311-20261216    gcc-9.5.0  sparse
s390                           defconfig    gcc-16.2.0
s390            randconfig-2000-20261216    clang-20
s390            randconfig-2000-20261217    gcc-8.5.0
s390            randconfig-2001-20261216    clang-20
s390            randconfig-2001-20261217    gcc-8.5.0
s390            randconfig-2002-20261216    clang-20
s390            randconfig-2002-20261217    gcc-8.5.0
s390            randconfig-2003-20261216    clang-20
s390            randconfig-2003-20261217    gcc-8.5.0
s390            randconfig-2004-20261216    clang-20
s390            randconfig-2004-20261217    gcc-8.5.0
s390            randconfig-2005-20261216    clang-20
s390            randconfig-2005-20261217    gcc-8.5.0
s390            randconfig-2006-20261216    gcc-8.5.0
s390            randconfig-2006-20261217    clang-21
s390            randconfig-2007-20261216    gcc-8.5.0
s390            randconfig-2007-20261217    clang-21
s390            randconfig-2200-20261216    gcc-11.5.0 smatch
s390           randconfig-r2100-20261216    clang-20   cocci
s390           randconfig-r2103-20261216    gcc-15.3.0 cocci
s390           randconfig-r2105-20261216    gcc-11.5.0 cocci
s390           randconfig-r2108-20261216    gcc-13.5.0 cocci
s390           randconfig-r2110-20261216    gcc-10.5.0 cocci
s390           randconfig-r2300-20261216    gcc-8.5.0  sparse
s390           randconfig-r2301-20261216    gcc-11.5.0 sparse
s390           randconfig-r2301-20261216    gcc-12.5.0 sparse
s390           randconfig-r2304-20261216    clang-22   sparse
s390           randconfig-r2308-20261216    gcc-16.2.0 sparse
sh                             defconfig    gcc-14
sh                    ecovec24_defconfig    clang-24
sh                     lboxre2_defconfig    gcc-16.2.0
sh                     r7780mp_defconfig    gcc-16.2.0
sh              randconfig-2000-20261216    gcc-16.2.0
sh              randconfig-2000-20261217    gcc-9.5.0
sh              randconfig-2001-20261216    gcc-16.2.0
sh              randconfig-2001-20261217    gcc-9.5.0
sh              randconfig-2002-20261216    gcc-16.2.0
sh              randconfig-2002-20261217    gcc-9.5.0
sh              randconfig-2003-20261216    gcc-16.2.0
sh              randconfig-2003-20261217    gcc-9.5.0
sh              randconfig-2004-20261216    gcc-16.2.0
sh              randconfig-2004-20261217    gcc-9.5.0
sh              randconfig-2005-20261216    gcc-16.2.0
sh              randconfig-2005-20261217    gcc-9.5.0
sh              randconfig-2006-20261216    gcc-8.5.0
sh              randconfig-2006-20261217    clang-21
sh              randconfig-2007-20261216    gcc-8.5.0
sh              randconfig-2007-20261217    clang-21
sh              randconfig-2200-20261216    gcc-10.5.0 smatch
sh              randconfig-2200-20261217    gcc-16.2.0 smatch
sh             randconfig-r2105-20261216    gcc-12     cocci
sh             randconfig-r2106-20261216    gcc-16.2.0 cocci
sh             randconfig-r2108-20261216    gcc-16.2.0 cocci
sh             randconfig-r2108-20261217    gcc-16.2.0 cocci
sh             randconfig-r2109-20261216    gcc-10.5.0 cocci
sh             randconfig-r2110-20261216    clang-18   cocci
sh             randconfig-r2300-20261216    clang-20   sparse
sh             randconfig-r2300-20261216    gcc-14     sparse
sh             randconfig-r2303-20261216    clang-22   sparse
sh             randconfig-r2307-20261216    clang-17   sparse
sh             randconfig-r2308-20261216    gcc-14.4.0 sparse
sh             randconfig-r2309-20261216    gcc-16.2.0 sparse
sh             randconfig-r2309-20261216    gcc-9.5.0  sparse
sh             randconfig-r2310-20261216    gcc-9.5.0  sparse
sh                     rsk7269_defconfig    clang-20
sh                 rts7751r2d1_defconfig    clang-24
sh                      se7712_defconfig    gcc-16.2.0
sh                      se7722_defconfig    gcc-16.2.0
sh                   sh7757lcr_defconfig    gcc-16.2.0
sh                       titan_defconfig    gcc-16.2.0
sparc                          defconfig    gcc-16.2.0
sparc           randconfig-2000-20261216    clang-24
sparc           randconfig-2000-20261217    clang-24
sparc           randconfig-2001-20261216    clang-24
sparc           randconfig-2001-20261217    clang-24
sparc           randconfig-2002-20261216    clang-24
sparc           randconfig-2002-20261217    gcc-14
sparc           randconfig-2003-20261216    clang-24
sparc           randconfig-2003-20261217    gcc-14
sparc           randconfig-2200-20261216    gcc-16.2.0 smatch
sparc           randconfig-2200-20261217    gcc-11.5.0 smatch
sparc          randconfig-r2100-20261216    gcc-11.5.0 cocci
sparc          randconfig-r2102-20261216    gcc-13.5.0 cocci
sparc          randconfig-r2106-20261216    gcc-8.5.0  cocci
sparc          randconfig-r2107-20261216    gcc-16.2.0 cocci
sparc          randconfig-r2108-20261216    gcc-10.5.0 cocci
sparc          randconfig-r2108-20261216    gcc-8.5.0  cocci
sparc          randconfig-r2303-20261216    gcc-14     sparse
sparc          randconfig-r2309-20261216    clang-17   sparse
sparc          randconfig-r2310-20261216    gcc-15.3.0 sparse
sparc          randconfig-r2311-20261216    gcc-15.3.0 sparse
sparc64                        defconfig    gcc-14
sparc64         randconfig-2000-20261216    clang-24
sparc64         randconfig-2000-20261217    clang-24
sparc64         randconfig-2001-20261216    clang-24
sparc64         randconfig-2001-20261217    clang-24
sparc64         randconfig-2002-20261216    clang-24
sparc64         randconfig-2002-20261217    gcc-14
sparc64         randconfig-2003-20261216    clang-24
sparc64         randconfig-2003-20261217    gcc-14
sparc64         randconfig-2200-20261216    gcc-15.3.0 smatch
sparc64         randconfig-2200-20261217    gcc-14.4.0 smatch
sparc64        randconfig-r2107-20261216    clang-24   cocci
sparc64        randconfig-r2110-20261216    gcc-8.5.0  cocci
sparc64        randconfig-r2111-20261217    gcc-11.5.0 cocci
sparc64        randconfig-r2301-20261216    clang-20   sparse
sparc64        randconfig-r2302-20261216    gcc-14     sparse
sparc64        randconfig-r2306-20261216    gcc-14.4.0 sparse
sparc64        randconfig-r2309-20261216    gcc-16.2.0 sparse
sparc64        randconfig-r2311-20261216    clang-17   sparse
um                             defconfig    gcc-14
um                        i386_defconfig    gcc-14
um                        i386_defconfig    gcc-16.2.0
um              randconfig-2000-20261216    clang-24
um              randconfig-2000-20261217    clang-24
um              randconfig-2001-20261216    clang-24
um              randconfig-2001-20261217    clang-24
um              randconfig-2002-20261216    clang-24
um              randconfig-2002-20261217    gcc-14
um              randconfig-2003-20261216    clang-24
um              randconfig-2003-20261217    gcc-14
um              randconfig-2200-20261216    clang-24   smatch
um              randconfig-2200-20261217    gcc-14     smatch
um             randconfig-r2102-20261216    gcc-11.5.0 cocci
um             randconfig-r2103-20261216    gcc-13.5.0 cocci
um             randconfig-r2103-20261216    gcc-8.5.0  cocci
um             randconfig-r2104-20261216    gcc-13.5.0 cocci
um             randconfig-r2106-20261216    clang-24   cocci
um             randconfig-r2107-20261216    clang-18   cocci
um             randconfig-r2107-20261216    gcc-8.5.0  cocci
um             randconfig-r2107-20261217    gcc-11.5.0 cocci
um             randconfig-r2107-20261217    gcc-16.2.0 cocci
um             randconfig-r2109-20261216    clang-18   cocci
um             randconfig-r2109-20261216    clang-24   cocci
um             randconfig-r2111-20261216    clang-18   cocci
um             randconfig-r2302-20261216    clang-22   sparse
um             randconfig-r2304-20261216    clang-24   sparse
um             randconfig-r2304-20261216    gcc-16.2.0 sparse
um             randconfig-r2305-20261216    clang-20   sparse
um             randconfig-r2306-20261216    gcc-15.3.0 sparse
um             randconfig-r2306-20261216    gcc-8.5.0  sparse
um             randconfig-r2310-20261216    clang-17   sparse
um                      x86_64_defconfig    clang-20
um                      x86_64_defconfig    clang-24
um                      x86_64_defconfig    gcc-14
x86_64                         defconfig    gcc-14
x86_64                             kexec    clang-23
x86_64          randconfig-2000-20261216    gcc-14
x86_64          randconfig-2000-20261217    clang-23
x86_64          randconfig-2001-20261216    gcc-14
x86_64          randconfig-2001-20261217    clang-23
x86_64          randconfig-2002-20261216    gcc-14
x86_64          randconfig-2002-20261217    clang-23
x86_64          randconfig-2003-20261216    gcc-14
x86_64          randconfig-2003-20261217    clang-23
x86_64          randconfig-2004-20261216    gcc-14
x86_64          randconfig-2004-20261217    clang-23
x86_64          randconfig-2005-20261216    gcc-14
x86_64          randconfig-2005-20261217    clang-23
x86_64          randconfig-2006-20261216    clang-23
x86_64          randconfig-2006-20261217    gcc-14
x86_64          randconfig-2007-20261216    clang-23
x86_64          randconfig-2007-20261217    gcc-14
x86_64          randconfig-2008-20261216    clang-23
x86_64          randconfig-2008-20261217    gcc-14
x86_64          randconfig-2009-20261216    clang-23
x86_64          randconfig-2009-20261217    gcc-14
x86_64          randconfig-2010-20261216    clang-23
x86_64          randconfig-2010-20261217    gcc-14
x86_64          randconfig-2011-20261216    clang-23
x86_64          randconfig-2011-20261217    gcc-14
x86_64          randconfig-2100-20261216    gcc-13     cocci
x86_64          randconfig-2100-20261217    gcc-12     cocci
x86_64          randconfig-2101-20261216    gcc-13     cocci
x86_64          randconfig-2101-20261217    gcc-12     cocci
x86_64          randconfig-2102-20261216    gcc-13     cocci
x86_64          randconfig-2102-20261217    gcc-12     cocci
x86_64          randconfig-2103-20261216    gcc-13     cocci
x86_64          randconfig-2103-20261217    gcc-12     cocci
x86_64          randconfig-2104-20261216    gcc-13     cocci
x86_64          randconfig-2104-20261217    gcc-12     cocci
x86_64          randconfig-2105-20261216    gcc-13     cocci
x86_64          randconfig-2105-20261217    gcc-12     cocci
x86_64          randconfig-2200-20261216    clang-23   smatch
x86_64          randconfig-2200-20261217    clang-23   smatch
x86_64          randconfig-2300-20261216    gcc-14     sparse
x86_64          randconfig-2300-20261217    gcc-14     sparse
x86_64          randconfig-2301-20261216    gcc-14     sparse
x86_64          randconfig-2301-20261217    gcc-14     sparse
x86_64          randconfig-2302-20261216    gcc-14     sparse
x86_64          randconfig-2302-20261217    gcc-14     sparse
x86_64         randconfig-r2102-20261216    gcc-15.3.0 cocci
x86_64         randconfig-r2102-20261216    gcc-16.2.0 cocci
x86_64         randconfig-r2104-20261216    clang-20   cocci
x86_64         randconfig-r2104-20261216    gcc-13.5.0 cocci
x86_64         randconfig-r2105-20261216    gcc-13.5.0 cocci
x86_64         randconfig-r2105-20261216    gcc-15.3.0 cocci
x86_64         randconfig-r2105-20261216    gcc-8.5.0  cocci
x86_64         randconfig-r2109-20261216    gcc-16.2.0 cocci
x86_64         randconfig-r2110-20261216    clang-23   cocci
x86_64         randconfig-r2111-20261217    gcc-16.2.0 cocci
x86_64         randconfig-r2301-20261216    clang-24   sparse
x86_64         randconfig-r2302-20261216    gcc-16.2.0 sparse
x86_64         randconfig-r2305-20261216    gcc-16.2.0 sparse
x86_64         randconfig-r2305-20261216    gcc-8.5.0  sparse
x86_64         randconfig-r2308-20261216    gcc-16.2.0 sparse
x86_64                          rhel-9.4    clang-23
x86_64                      rhel-9.4-bpf    clang-23
x86_64                     rhel-9.4-func    clang-23
x86_64               rhel-9.4-kselftests    clang-23
x86_64                    rhel-9.4-kunit    clang-23
x86_64                      rhel-9.4-ltp    clang-23
x86_64                     rhel-9.4-rust    clang-23
xtensa                      alldefconfig    clang-24
xtensa           generic_kc705_defconfig    gcc-16.2.0
xtensa          randconfig-2000-20261216    gcc-12.5.0
xtensa          randconfig-2000-20261217    gcc-13.5.0
xtensa          randconfig-2001-20261216    gcc-12.5.0
xtensa          randconfig-2001-20261217    gcc-13.5.0
xtensa          randconfig-2002-20261216    clang-24
xtensa          randconfig-2002-20261217    gcc-14
xtensa          randconfig-2003-20261216    clang-24
xtensa          randconfig-2003-20261217    gcc-14
xtensa          randconfig-2200-20261216    gcc-16.2.0 smatch
xtensa          randconfig-2200-20261217    gcc-13.5.0 smatch
xtensa         randconfig-r2101-20261216    clang-20   cocci
xtensa         randconfig-r2111-20261216    gcc-8.5.0  cocci
xtensa         randconfig-r2305-20261216    clang-22   sparse
xtensa         randconfig-r2306-20261216    gcc-9.5.0  sparse
xtensa         randconfig-r2307-20261216    gcc-14.4.0 sparse
xtensa         randconfig-r2307-20261216    gcc-9.5.0  sparse
xtensa         randconfig-r2308-20261216    gcc-8.5.0  sparse
xtensa         randconfig-r2308-20261217    gcc-8.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
