Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220431;
	b=LsfGLahm0qCIicF3mJcgb6EcB1gxPv4q1RsimRpBT9m2fWan6xo7C1lMv1iBPO3kvxpA
	 WH3fTjG/z2DSJca2coxU5smebbM9aBvQoX/aiotE6tG+vEEoszU7Q+shBwi9gqSQC7dyZ
	 RgqtRfVBoxXMLmku+3DWYZJPyTa5Atb4CISqEve0DRtL5Giv5L9JEO3etN0Nbr6+O/a1W
	 48Poh5zlYFZqt6e1H51jS+IkQhrwML/1hiway/0t3HUO0ZCLiFKeJDRDvqPYKZ3qXlBjp
	 r39xRFJArI1qJBXdLIUoVVX8Nn3Ozmc/hsF6iQW0Th1wVZxUfoFCkUGZpdF6YmHRcag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220431;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=2D1F8Djgol9krxlONIOek5BrhhauKu3thSwRYySES+o=;
	b=PQQLuTcVQNroyvlYK+ArV2p4pfDkX55uHadiLvipEBdJpTQBlbQ0ScRQnaBQdpP5ng2v
	 9N/5gE0zGgW+gx51Urko2V4sk64MJ8rF8Kb+wGsqqgwQLK8oV2Rw/PsQodHd11On2uVtc
	 d7dZwegTG5LhX2qGKeSj+Z9zncAaUgx3t4s6R0OdV3v3lxxJ9VOz7vHEzWXfh8ctJq2Ua
	 sarX7IYnxmmxc6hkOBcnNX60HTClA8LcAXs4ETjcuwWzobx8LvzWBadXIqaCGM0/hO3H9
	 c3HQG1MxQ9sVmPGqjiNkzi0DKTO0hzVU/D71rcsTZIpMCT7XkglF0DwzTUwH3VxunMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gSvJat8B;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15073606A31D
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 03:53:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15073606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gSvJat8B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797220431; x=1828756431;
  h=date:from:to:cc:subject:message-id;
  bh=Z0nM0fiGh02EwuHW+DpdM74VGt5AP/+peNfogF6+lVA=;
  b=gSvJat8Bl2ZHrCIsz/BXXLue2qC/LelzTLyFyFrRhDO7QHfamcjfrS/v
   cGd3TwlRl+78AxW04oENDBBi4CRyLhjPZUgVKXONKQ8r65x/bzBdXAUA0
   hLXStYqWuFjkIbB2l8jN1bmaVINsiGWIGf19EKI16jcZFMiZ0HAlIXYNh
   E19IF9DSuDgkqgbYLek3Mdx8vTzsKBvCA/KNC0Xd5qLLomg6TwN+4p9YN
   unUK+KbmnsX0LHqYnjdT8eoTg3OeQmBhlUtFPr5LhEg47yrsOESX9vd0e
   0ldY12M7NK6Ln6FlB5ZKzl/eknUOSVT5Zb0WyC6D4hnRwxLDTj8xC3cRU
   A==;
X-CSE-ConnectionGUID: ztrDEN6eSdGhV09MlVGx+g==
X-CSE-MsgGUID: tzP5+i5oRN+wtK7FW0mLQg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="560015"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="560015"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 19:53:50 -0800
X-CSE-ConnectionGUID: 1bG3yVnbTO2O1V7Ri8Hjhw==
X-CSE-MsgGUID: 1q4f1ePhT6mnUT3fkJpklg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16291638"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa005.jf.intel.com with ESMTP; 13 Dec 2026 19:53:50 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcx8E-00000000FwR-3B8e;
	Mon, 14 Dec 2026 03:53:46 +0000
Date: Mon, 14 Dec 2026 11:53:04 +0800
From: kernel test robot <lkp@intel.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org
Subject: [pci:aspm] BUILD SUCCESS
 682e9d82dda60c0d34cbdcd5257577c281992d50
Message-ID: <20261214115304.orIAC6id-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git aspm
branch HEAD: 682e9d82dda60c0d34cbdcd5257577c281992d50  PCI/ASPM: Rename pcie_aspm_sanity_check() to pcie_allow_aspm()

elapsed time: 1747m

configs tested: 607
configs skipped: 2

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                    alldefconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261212    gcc-8.5.0
alpha        randconfig-2000-20261213    gcc-15.3.0
alpha        randconfig-2001-20261212    gcc-8.5.0
alpha        randconfig-2001-20261213    gcc-15.3.0
alpha        randconfig-2200-20261212    gcc-10.5.0 smatch
alpha        randconfig-2200-20261214    gcc-12.5.0 smatch
alpha       randconfig-r2105-20261212    gcc-8.5.0  cocci
alpha       randconfig-r2107-20261212    clang-24   cocci
alpha       randconfig-r2307-20261214    gcc-16.2.0 sparse
alpha       randconfig-r2308-20261214    gcc-16.2.0 sparse
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261212    gcc-14.4.0
arc          randconfig-2000-20261214    gcc-8.5.0
arc          randconfig-2001-20261212    gcc-14.4.0
arc          randconfig-2001-20261214    gcc-8.5.0
arc          randconfig-2002-20261212    gcc-14.4.0
arc          randconfig-2002-20261214    gcc-8.5.0
arc          randconfig-2003-20261212    gcc-14.4.0
arc          randconfig-2003-20261214    gcc-8.5.0
arc          randconfig-2004-20261212    gcc-14.4.0
arc          randconfig-2004-20261214    gcc-8.5.0
arc          randconfig-2005-20261212    gcc-14.4.0
arc          randconfig-2005-20261214    gcc-8.5.0
arc          randconfig-2006-20261212    gcc-8.5.0
arc          randconfig-2006-20261213    clang-24
arc          randconfig-2007-20261212    gcc-8.5.0
arc          randconfig-2007-20261213    clang-24
arc          randconfig-2200-20261212    gcc-8.5.0  smatch
arc          randconfig-2200-20261213    gcc-15.3.0 smatch
arc         randconfig-r2103-20261212    gcc-9.5.0  cocci
arc         randconfig-r2307-20261212    clang-18   sparse
arc                   tb10x_defconfig    clang-21
arc                vdk_hs38_defconfig    gcc-16.2.0
arm                         defconfig    gcc-16.2.0
arm                  exynos_defconfig    clang-17
arm              footbridge_defconfig    clang-17
arm               imx_v6_v7_defconfig    gcc-16.2.0
arm                 lpc18xx_defconfig    gcc-16.2.0
arm           milbeaut_m10v_defconfig    clang-21
arm                multi_v5_defconfig    gcc-16.2.0
arm                 mv78xx0_defconfig    gcc-16.2.0
arm                   omap1_defconfig    gcc-16.2.0
arm               omap2plus_defconfig    gcc-16.2.0
arm                     pxa_defconfig    gcc-16.2.0
arm          randconfig-2000-20261212    gcc-9.5.0
arm          randconfig-2001-20261212    gcc-9.5.0
arm          randconfig-2002-20261212    gcc-9.5.0
arm          randconfig-2003-20261212    gcc-8.5.0
arm          randconfig-2003-20261213    clang-24
arm          randconfig-2004-20261212    gcc-8.5.0
arm          randconfig-2004-20261213    clang-24
arm          randconfig-2005-20261212    gcc-8.5.0
arm          randconfig-2005-20261213    clang-24
arm          randconfig-2006-20261212    gcc-8.5.0
arm          randconfig-2006-20261213    clang-24
arm          randconfig-2200-20261212    clang-17   smatch
arm          randconfig-2200-20261212    clang-24   smatch
arm          randconfig-2200-20261213    gcc-13.5.0 smatch
arm         randconfig-r2101-20261212    gcc-8.5.0  cocci
arm         randconfig-r2104-20261212    gcc-8.5.0  cocci
arm         randconfig-r2104-20261212    gcc-9.5.0  cocci
arm         randconfig-r2107-20261213    gcc-11.5.0 cocci
arm         randconfig-r2310-20261212    clang-18   sparse
arm                     rpc_defconfig    gcc-16.2.0
arm                 socfpga_defconfig    gcc-16.2.0
arm                   spitz_defconfig    gcc-16.2.0
arm                   u8500_defconfig    clang-17
arm                vexpress_defconfig    clang-21
arm                vexpress_defconfig    gcc-16.2.0
arm64                    alldefconfig    clang-17
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261212    gcc-9.5.0
arm64        randconfig-2001-20261212    gcc-9.5.0
arm64        randconfig-2002-20261212    gcc-9.5.0
arm64        randconfig-2003-20261212    gcc-14.4.0
arm64        randconfig-2003-20261214    gcc-16.2.0
arm64        randconfig-2004-20261212    gcc-14.4.0
arm64        randconfig-2004-20261214    gcc-16.2.0
arm64        randconfig-2005-20261212    gcc-14.4.0
arm64        randconfig-2005-20261214    gcc-16.2.0
arm64        randconfig-2006-20261212    gcc-14.4.0
arm64        randconfig-2006-20261214    gcc-16.2.0
arm64        randconfig-2200-20261212    gcc-8.5.0  smatch
arm64        randconfig-2200-20261213    gcc-16.2.0 smatch
arm64       randconfig-r2100-20261212    gcc-11.5.0 cocci
arm64       randconfig-r2102-20261212    gcc-11.5.0 cocci
arm64       randconfig-r2102-20261212    gcc-9.5.0  cocci
arm64       randconfig-r2108-20261212    gcc-14     cocci
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261212    gcc-16.2.0
csky         randconfig-2000-20261213    gcc-13.5.0
csky         randconfig-2001-20261212    gcc-16.2.0
csky         randconfig-2001-20261213    gcc-13.5.0
csky         randconfig-2002-20261212    gcc-14.4.0
csky         randconfig-2002-20261214    gcc-16.2.0
csky         randconfig-2003-20261212    gcc-14.4.0
csky         randconfig-2003-20261214    gcc-16.2.0
csky         randconfig-2200-20261211    gcc-9.5.0  smatch
csky         randconfig-2200-20261212    gcc-10.5.0 smatch
csky         randconfig-2200-20261213    gcc-16.2.0 smatch
csky        randconfig-r2102-20261212    gcc-10.5.0 cocci
csky        randconfig-r2104-20261213    gcc-13     cocci
csky        randconfig-r2107-20261212    gcc-14     cocci
csky        randconfig-r2108-20261212    gcc-11.5.0 cocci
csky        randconfig-r2109-20261212    gcc-15.3.0 cocci
csky        randconfig-r2305-20261212    gcc-11.5.0 sparse
csky        randconfig-r2306-20261214    gcc-16.2.0 sparse
csky        randconfig-r2308-20261212    gcc-16.2.0 sparse
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261212    gcc-16.2.0
hexagon      randconfig-2000-20261213    gcc-13.5.0
hexagon      randconfig-2001-20261212    gcc-16.2.0
hexagon      randconfig-2001-20261213    gcc-13.5.0
hexagon      randconfig-2002-20261212    clang-24
hexagon      randconfig-2002-20261213    clang-17
hexagon      randconfig-2003-20261212    clang-24
hexagon      randconfig-2003-20261213    clang-17
hexagon      randconfig-2200-20261212    clang-17   smatch
hexagon      randconfig-2200-20261212    clang-24   smatch
hexagon      randconfig-2200-20261213    clang-24   smatch
hexagon     randconfig-r2101-20261212    clang-24   cocci
hexagon     randconfig-r2103-20261212    gcc-8.5.0  cocci
hexagon     randconfig-r2106-20261212    gcc-11.5.0 cocci
hexagon     randconfig-r2109-20261212    gcc-14     cocci
hexagon     randconfig-r2109-20261213    gcc-11.5.0 cocci
hexagon     randconfig-r2110-20261213    gcc-11.5.0 cocci
hexagon     randconfig-r2300-20261212    clang-24   sparse
hexagon     randconfig-r2308-20261212    gcc-8.5.0  sparse
hexagon     randconfig-r2311-20261212    clang-18   sparse
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261212    clang-22
i386         randconfig-2000-20261212    clang-23
i386         randconfig-2001-20261212    clang-22
i386         randconfig-2001-20261212    clang-23
i386         randconfig-2002-20261212    clang-22
i386         randconfig-2002-20261212    clang-23
i386         randconfig-2003-20261212    clang-22
i386         randconfig-2003-20261212    clang-23
i386         randconfig-2004-20261212    clang-22
i386         randconfig-2004-20261212    clang-23
i386         randconfig-2005-20261212    clang-22
i386         randconfig-2005-20261212    clang-23
i386         randconfig-2006-20261212    clang-22
i386         randconfig-2006-20261212    clang-23
i386         randconfig-2006-20261213    clang-23
i386         randconfig-2007-20261212    clang-22
i386         randconfig-2007-20261212    clang-23
i386         randconfig-2007-20261213    clang-23
i386         randconfig-2008-20261212    clang-22
i386         randconfig-2008-20261212    clang-23
i386         randconfig-2008-20261213    clang-23
i386         randconfig-2009-20261212    clang-22
i386         randconfig-2009-20261212    clang-23
i386         randconfig-2009-20261213    clang-23
i386         randconfig-2010-20261212    clang-22
i386         randconfig-2010-20261212    clang-23
i386         randconfig-2010-20261213    clang-23
i386         randconfig-2011-20261212    clang-22
i386         randconfig-2011-20261212    clang-23
i386         randconfig-2011-20261213    clang-23
i386         randconfig-2012-20261212    clang-22
i386         randconfig-2012-20261212    clang-23
i386         randconfig-2012-20261213    clang-23
i386         randconfig-2100-20261212    clang-22   cocci
i386         randconfig-2100-20261212    clang-23   cocci
i386         randconfig-2100-20261213    clang-23   cocci
i386         randconfig-2101-20261212    clang-22   cocci
i386         randconfig-2101-20261212    clang-23   cocci
i386         randconfig-2101-20261213    clang-23   cocci
i386         randconfig-2102-20261212    clang-22   cocci
i386         randconfig-2102-20261212    clang-23   cocci
i386         randconfig-2102-20261213    clang-23   cocci
i386         randconfig-2103-20261212    clang-22   cocci
i386         randconfig-2103-20261212    clang-23   cocci
i386         randconfig-2103-20261213    clang-23   cocci
i386         randconfig-2104-20261212    clang-22   cocci
i386         randconfig-2104-20261212    clang-23   cocci
i386         randconfig-2104-20261213    clang-23   cocci
i386         randconfig-2105-20261212    clang-22   cocci
i386         randconfig-2105-20261212    clang-23   cocci
i386         randconfig-2105-20261213    clang-23   cocci
i386         randconfig-2200-20261212    gcc-14     smatch
i386         randconfig-2200-20261213    gcc-13     smatch
i386         randconfig-2300-20261212    clang-22   sparse
i386         randconfig-2300-20261213    clang-23   sparse
i386         randconfig-2301-20261212    clang-22   sparse
i386         randconfig-2301-20261213    clang-23   sparse
i386         randconfig-2302-20261212    clang-22   sparse
i386         randconfig-2302-20261213    clang-23   sparse
i386        randconfig-r2101-20261213    clang-24   cocci
i386        randconfig-r2103-20261212    gcc-11.5.0 cocci
i386        randconfig-r2103-20261213    gcc-13     cocci
i386        randconfig-r2105-20261212    gcc-11.5.0 cocci
i386        randconfig-r2110-20261212    gcc-14     cocci
i386        randconfig-r2305-20261212    clang-24   sparse
i386        randconfig-r2310-20261214    gcc-16.2.0 sparse
i386        randconfig-r2311-20261214    gcc-16.2.0 sparse
loongarch                   defconfig    clang-24
loongarch    randconfig-2000-20261212    gcc-10.5.0
loongarch    randconfig-2000-20261214    gcc-8.5.0
loongarch    randconfig-2001-20261212    gcc-10.5.0
loongarch    randconfig-2001-20261214    gcc-8.5.0
loongarch    randconfig-2002-20261212    clang-24
loongarch    randconfig-2002-20261213    clang-17
loongarch    randconfig-2003-20261212    clang-24
loongarch    randconfig-2003-20261213    clang-17
loongarch    randconfig-2200-20261212    clang-24   smatch
loongarch    randconfig-2200-20261213    gcc-16.2.0 smatch
loongarch   randconfig-r2102-20261212    clang-24   cocci
loongarch   randconfig-r2106-20261212    gcc-15.3.0 cocci
loongarch   randconfig-r2107-20261212    gcc-15.3.0 cocci
loongarch   randconfig-r2109-20261212    clang-24   cocci
loongarch   randconfig-r2111-20261212    gcc-14     cocci
loongarch   randconfig-r2303-20261213    gcc-14.4.0 sparse
loongarch   randconfig-r2310-20261212    gcc-8.5.0  sparse
m68k                 amcore_defconfig    gcc-16.2.0
m68k                        defconfig    clang-24
m68k                  hp300_defconfig    gcc-16.2.0
m68k                m5272c3_defconfig    gcc-16.2.0
m68k               m5275evb_defconfig    gcc-16.2.0
m68k               m5329evb_defconfig    gcc-16.2.0
m68k                    mac_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261212    gcc-8.5.0
m68k         randconfig-2000-20261213    gcc-15.3.0
m68k         randconfig-2001-20261212    gcc-8.5.0
m68k         randconfig-2001-20261213    gcc-15.3.0
m68k         randconfig-2200-20261212    gcc-15.3.0 smatch
m68k         randconfig-2200-20261213    gcc-8.5.0  smatch
m68k        randconfig-r2101-20261212    gcc-10.5.0 cocci
m68k        randconfig-r2101-20261212    gcc-11.5.0 cocci
m68k        randconfig-r2105-20261212    clang-24   cocci
m68k        randconfig-r2111-20261212    gcc-8.5.0  cocci
m68k        randconfig-r2302-20261213    gcc-14.4.0 sparse
microblaze                  defconfig    clang-24
microblaze   randconfig-2000-20261212    gcc-8.5.0
microblaze   randconfig-2000-20261213    gcc-15.3.0
microblaze   randconfig-2001-20261212    gcc-8.5.0
microblaze   randconfig-2001-20261213    gcc-15.3.0
microblaze   randconfig-2200-20261212    gcc-8.5.0  smatch
microblaze   randconfig-2200-20261214    gcc-12.5.0 smatch
microblaze  randconfig-r2103-20261212    gcc-10.5.0 cocci
microblaze  randconfig-r2300-20261213    gcc-14.4.0 sparse
microblaze  randconfig-r2301-20261212    clang-24   sparse
mips             cu1000-neo_defconfig    clang-17
mips             cu1000-neo_defconfig    clang-21
mips                   ip30_defconfig    gcc-16.2.0
mips                   ip32_defconfig    clang-21
mips        malta_qemu_32r6_defconfig    gcc-16.2.0
mips            maltaup_xpa_defconfig    gcc-16.2.0
mips                omega2p_defconfig    clang-17
mips         randconfig-2000-20261212    clang-22
mips         randconfig-2000-20261212    clang-24
mips         randconfig-2000-20261213    clang-24
mips         randconfig-2001-20261212    clang-22
mips         randconfig-2001-20261212    clang-24
mips         randconfig-2001-20261213    clang-24
mips         randconfig-2002-20261212    clang-22
mips         randconfig-2002-20261212    clang-24
mips         randconfig-2002-20261213    clang-24
mips         randconfig-2200-20261212    clang-20   smatch
mips         randconfig-2200-20261214    clang-24   smatch
mips        randconfig-r2100-20261212    gcc-10.5.0 cocci
mips        randconfig-r2102-20261212    gcc-8.5.0  cocci
mips        randconfig-r2105-20261213    clang-24   cocci
mips        randconfig-r2107-20261212    clang-18   cocci
mips        randconfig-r2110-20261212    gcc-11.5.0 cocci
mips        randconfig-r2110-20261212    gcc-15.3.0 cocci
mips        randconfig-r2110-20261212    gcc-8.5.0  cocci
mips                  rb532_defconfig    clang-21
mips                 rt305x_defconfig    gcc-16.2.0
nios2                 10m50_defconfig    clang-21
nios2                       defconfig    clang-24
nios2        randconfig-2000-20261212    gcc-10.5.0
nios2        randconfig-2000-20261214    gcc-8.5.0
nios2        randconfig-2001-20261212    gcc-10.5.0
nios2        randconfig-2001-20261214    gcc-8.5.0
nios2        randconfig-2002-20261212    clang-24
nios2        randconfig-2002-20261213    clang-17
nios2        randconfig-2003-20261212    clang-24
nios2        randconfig-2003-20261213    clang-17
nios2        randconfig-2200-20261212    gcc-10.5.0 smatch
nios2       randconfig-r2107-20261212    gcc-8.5.0  cocci
nios2       randconfig-r2108-20261213    gcc-11.5.0 cocci
nios2       randconfig-r2109-20261212    gcc-11.5.0 cocci
nios2       randconfig-r2304-20261212    gcc-9.5.0  sparse
nios2       randconfig-r2305-20261212    gcc-9.5.0  sparse
nios2       randconfig-r2309-20261212    clang-18   sparse
nios2       randconfig-r2311-20261212    gcc-8.5.0  sparse
openrisc           de0_nano_defconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc            or1ksim_defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261212    clang-22
openrisc     randconfig-2000-20261212    clang-24
openrisc     randconfig-2000-20261213    clang-24
openrisc     randconfig-2001-20261212    clang-22
openrisc     randconfig-2001-20261212    clang-24
openrisc     randconfig-2001-20261213    clang-24
openrisc     randconfig-2002-20261212    clang-22
openrisc     randconfig-2002-20261212    clang-24
openrisc     randconfig-2002-20261213    clang-24
openrisc     randconfig-2200-20261212    gcc-14.4.0 smatch
openrisc     randconfig-2200-20261213    gcc-11.5.0 smatch
openrisc    randconfig-r2102-20261213    gcc-13     cocci
openrisc    randconfig-r2104-20261212    gcc-10.5.0 cocci
openrisc    randconfig-r2105-20261213    gcc-13     cocci
openrisc    randconfig-r2106-20261212    clang-18   cocci
openrisc    randconfig-r2106-20261213    gcc-11.5.0 cocci
openrisc    randconfig-r2300-20261212    gcc-9.5.0  sparse
openrisc    randconfig-r2302-20261212    gcc-11.5.0 sparse
openrisc    randconfig-r2305-20261213    gcc-14.4.0 sparse
openrisc    randconfig-r2307-20261212    gcc-8.5.0  sparse
openrisc    randconfig-r2309-20261212    gcc-8.5.0  sparse
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261212    gcc-10.5.0
parisc       randconfig-2000-20261214    gcc-8.5.0
parisc       randconfig-2001-20261212    gcc-10.5.0
parisc       randconfig-2001-20261214    gcc-8.5.0
parisc       randconfig-2002-20261211    gcc-10.5.0
parisc       randconfig-2002-20261212    clang-20
parisc       randconfig-2002-20261212    clang-24
parisc       randconfig-2002-20261214    gcc-8.5.0
parisc       randconfig-2003-20261211    gcc-10.5.0
parisc       randconfig-2003-20261212    clang-20
parisc       randconfig-2003-20261212    clang-24
parisc       randconfig-2003-20261214    gcc-8.5.0
parisc       randconfig-2200-20261212    gcc-12.5.0 smatch
parisc       randconfig-2200-20261213    gcc-13.5.0 smatch
parisc      randconfig-r2101-20261212    gcc-9.5.0  cocci
parisc      randconfig-r2101-20261213    gcc-13     cocci
parisc      randconfig-r2104-20261213    clang-24   cocci
parisc      randconfig-r2302-20261212    gcc-9.5.0  sparse
parisc64                    defconfig    clang-24
powerpc            adder875_defconfig    gcc-16.2.0
powerpc         canyonlands_defconfig    gcc-16.2.0
powerpc               eiger_defconfig    gcc-16.2.0
powerpc          iss476-smp_defconfig    gcc-16.2.0
powerpc              mgcoge_defconfig    clang-21
powerpc         mpc837x_rdb_defconfig    gcc-16.2.0
powerpc              pcm030_defconfig    gcc-16.2.0
powerpc              ppc44x_defconfig    clang-17
powerpc      randconfig-2000-20261212    gcc-8.5.0
powerpc      randconfig-2000-20261214    gcc-8.5.0
powerpc      randconfig-2001-20261212    gcc-8.5.0
powerpc      randconfig-2001-20261214    gcc-8.5.0
powerpc      randconfig-2002-20261212    gcc-8.5.0
powerpc      randconfig-2002-20261214    gcc-8.5.0
powerpc      randconfig-2003-20261211    gcc-10.5.0
powerpc      randconfig-2003-20261212    clang-20
powerpc      randconfig-2003-20261212    clang-24
powerpc      randconfig-2003-20261214    gcc-8.5.0
powerpc      randconfig-2004-20261211    gcc-10.5.0
powerpc      randconfig-2004-20261212    clang-20
powerpc      randconfig-2004-20261212    clang-24
powerpc      randconfig-2004-20261214    gcc-8.5.0
powerpc      randconfig-2200-20261213    clang-24   smatch
powerpc     randconfig-r2108-20261212    gcc-8.5.0  cocci
powerpc     randconfig-r2307-20261212    gcc-16.2.0 sparse
powerpc     randconfig-r2309-20261212    gcc-16.2.0 sparse
powerpc            sam440ep_defconfig    gcc-16.2.0
powerpc             sequoia_defconfig    gcc-16.2.0
powerpc             tqm8555_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261212    gcc-8.5.0
powerpc64    randconfig-2000-20261214    gcc-8.5.0
powerpc64    randconfig-2001-20261212    gcc-8.5.0
powerpc64    randconfig-2001-20261214    gcc-8.5.0
powerpc64    randconfig-2002-20261212    gcc-8.5.0
powerpc64    randconfig-2002-20261214    gcc-8.5.0
powerpc64    randconfig-2003-20261211    gcc-10.5.0
powerpc64    randconfig-2003-20261212    clang-20
powerpc64    randconfig-2003-20261212    clang-24
powerpc64    randconfig-2003-20261214    gcc-8.5.0
powerpc64    randconfig-2004-20261211    gcc-10.5.0
powerpc64    randconfig-2004-20261212    clang-20
powerpc64    randconfig-2004-20261212    clang-24
powerpc64    randconfig-2004-20261214    gcc-8.5.0
powerpc64    randconfig-2200-20261212    gcc-8.5.0  smatch
powerpc64    randconfig-2200-20261213    gcc-12.5.0 smatch
powerpc64   randconfig-r2106-20261212    gcc-8.5.0  cocci
powerpc64   randconfig-r2109-20261212    clang-18   cocci
powerpc64   randconfig-r2111-20261212    clang-18   cocci
powerpc64   randconfig-r2111-20261212    clang-24   cocci
powerpc64   randconfig-r2301-20261213    gcc-14.4.0 sparse
powerpc64   randconfig-r2306-20261212    clang-18   sparse
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261212    gcc-11.5.0
riscv        randconfig-2000-20261213    gcc-8.5.0
riscv        randconfig-2001-20261212    gcc-11.5.0
riscv        randconfig-2001-20261213    gcc-8.5.0
riscv        randconfig-2002-20261212    gcc-11.5.0
riscv        randconfig-2002-20261213    gcc-8.5.0
riscv        randconfig-2003-20261212    gcc-11.5.0
riscv        randconfig-2003-20261213    gcc-8.5.0
riscv        randconfig-2004-20261212    gcc-11.5.0
riscv        randconfig-2004-20261213    gcc-8.5.0
riscv        randconfig-2005-20261212    gcc-11.5.0
riscv        randconfig-2005-20261213    gcc-8.5.0
riscv        randconfig-2006-20261212    gcc-11.5.0
riscv        randconfig-2007-20261212    gcc-11.5.0
riscv        randconfig-2200-20261212    gcc-15.3.0 smatch
riscv        randconfig-2200-20261213    clang-24   smatch
riscv       randconfig-r2104-20261212    gcc-11.5.0 cocci
riscv       randconfig-r2105-20261212    gcc-10.5.0 cocci
riscv       randconfig-r2106-20261212    clang-24   cocci
riscv       randconfig-r2304-20261212    clang-24   sparse
riscv       randconfig-r2306-20261212    gcc-16.2.0 sparse
riscv       randconfig-r2309-20261214    gcc-16.2.0 sparse
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261212    gcc-13.5.0
s390         randconfig-2000-20261213    clang-17
s390         randconfig-2000-20261214    clang-24
s390         randconfig-2001-20261212    gcc-13.5.0
s390         randconfig-2001-20261213    clang-17
s390         randconfig-2001-20261214    clang-24
s390         randconfig-2002-20261212    gcc-13.5.0
s390         randconfig-2002-20261213    clang-17
s390         randconfig-2002-20261214    clang-24
s390         randconfig-2003-20261212    gcc-13.5.0
s390         randconfig-2003-20261213    clang-17
s390         randconfig-2003-20261214    clang-24
s390         randconfig-2004-20261212    gcc-13.5.0
s390         randconfig-2004-20261213    clang-17
s390         randconfig-2004-20261214    clang-24
s390         randconfig-2005-20261212    gcc-13.5.0
s390         randconfig-2005-20261213    clang-17
s390         randconfig-2005-20261214    clang-24
s390         randconfig-2006-20261212    gcc-11.5.0
s390         randconfig-2007-20261212    gcc-11.5.0
s390         randconfig-2200-20261212    clang-19   smatch
s390        randconfig-r2100-20261212    gcc-9.5.0  cocci
s390        randconfig-r2102-20261213    clang-24   cocci
s390        randconfig-r2104-20261212    clang-24   cocci
s390        randconfig-r2111-20261213    gcc-11.5.0 cocci
sh                          defconfig    gcc-14
sh                  r7785rp_defconfig    gcc-16.2.0
sh           randconfig-2000-20261212    gcc-16.2.0
sh           randconfig-2000-20261213    gcc-13.5.0
sh           randconfig-2001-20261212    gcc-16.2.0
sh           randconfig-2001-20261213    gcc-13.5.0
sh           randconfig-2002-20261212    gcc-16.2.0
sh           randconfig-2002-20261213    gcc-13.5.0
sh           randconfig-2003-20261212    gcc-16.2.0
sh           randconfig-2003-20261213    gcc-13.5.0
sh           randconfig-2004-20261212    gcc-16.2.0
sh           randconfig-2004-20261213    gcc-13.5.0
sh           randconfig-2005-20261212    gcc-16.2.0
sh           randconfig-2005-20261213    gcc-13.5.0
sh           randconfig-2006-20261212    gcc-11.5.0
sh           randconfig-2007-20261212    gcc-11.5.0
sh           randconfig-2200-20261212    gcc-10.5.0 smatch
sh           randconfig-2200-20261213    gcc-16.2.0 smatch
sh          randconfig-r2100-20261213    gcc-13     cocci
sh          randconfig-r2108-20261212    clang-18   cocci
sh          randconfig-r2110-20261212    clang-24   cocci
sh          randconfig-r2302-20261212    clang-24   sparse
sh          randconfig-r2303-20261212    gcc-9.5.0  sparse
sh                  sdk7786_defconfig    gcc-16.2.0
sh                   se7619_defconfig    gcc-16.2.0
sh                   se7721_defconfig    gcc-16.2.0
sh           secureedge5410_defconfig    gcc-16.2.0
sh             sh7710voipgw_defconfig    gcc-16.2.0
sh          sh7785lcr_32bit_defconfig    clang-17
sh          sh7785lcr_32bit_defconfig    gcc-16.2.0
sh                      ul2_defconfig    gcc-16.2.0
sh                  urquell_defconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261212    gcc-8.5.0
sparc        randconfig-2000-20261213    clang-20
sparc        randconfig-2001-20261212    gcc-8.5.0
sparc        randconfig-2001-20261213    clang-20
sparc        randconfig-2002-20261212    clang-24
sparc        randconfig-2002-20261213    gcc-14
sparc        randconfig-2003-20261212    clang-24
sparc        randconfig-2003-20261213    gcc-14
sparc        randconfig-2200-20261212    gcc-16.2.0 smatch
sparc        randconfig-2200-20261213    gcc-15.3.0 smatch
sparc       randconfig-r2100-20261212    clang-24   cocci
sparc       randconfig-r2100-20261213    clang-24   cocci
sparc       randconfig-r2103-20261213    clang-24   cocci
sparc       randconfig-r2110-20261212    clang-18   cocci
sparc       randconfig-r2111-20261212    gcc-11.5.0 cocci
sparc       randconfig-r2303-20261212    clang-24   sparse
sparc               sparc64_defconfig    gcc-16.2.0
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261212    gcc-8.5.0
sparc64      randconfig-2000-20261213    clang-20
sparc64      randconfig-2001-20261212    gcc-8.5.0
sparc64      randconfig-2001-20261213    clang-20
sparc64      randconfig-2002-20261212    clang-24
sparc64      randconfig-2002-20261213    gcc-14
sparc64      randconfig-2003-20261212    clang-24
sparc64      randconfig-2003-20261213    gcc-14
sparc64      randconfig-2200-20261212    clang-20   smatch
sparc64      randconfig-2200-20261212    clang-24   smatch
sparc64      randconfig-2200-20261213    gcc-10.5.0 smatch
sparc64     randconfig-r2300-20261212    gcc-11.5.0 sparse
sparc64     randconfig-r2303-20261212    gcc-11.5.0 sparse
sparc64     randconfig-r2304-20261213    gcc-14.4.0 sparse
sparc64     randconfig-r2308-20261212    clang-18   sparse
sparc64     randconfig-r2310-20261212    gcc-16.2.0 sparse
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261212    gcc-8.5.0
um           randconfig-2000-20261213    clang-20
um           randconfig-2001-20261212    gcc-8.5.0
um           randconfig-2001-20261213    clang-20
um           randconfig-2002-20261212    clang-24
um           randconfig-2002-20261213    gcc-14
um           randconfig-2003-20261212    clang-24
um           randconfig-2003-20261213    gcc-14
um           randconfig-2200-20261212    clang-24   smatch
um           randconfig-2200-20261213    clang-20   smatch
um          randconfig-r2106-20261212    gcc-14     cocci
um          randconfig-r2301-20261212    gcc-9.5.0  sparse
um          randconfig-r2304-20261212    gcc-11.5.0 sparse
um          randconfig-r2306-20261212    gcc-8.5.0  sparse
um                   x86_64_defconfig    gcc-14
um                   x86_64_defconfig    gcc-16.2.0
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-22
x86_64       randconfig-2000-20261212    clang-22
x86_64       randconfig-2000-20261212    clang-23
x86_64       randconfig-2000-20261213    clang-23
x86_64       randconfig-2001-20261212    clang-22
x86_64       randconfig-2001-20261212    clang-23
x86_64       randconfig-2001-20261213    clang-23
x86_64       randconfig-2002-20261212    clang-22
x86_64       randconfig-2002-20261212    clang-23
x86_64       randconfig-2002-20261213    clang-23
x86_64       randconfig-2003-20261212    clang-22
x86_64       randconfig-2003-20261212    clang-23
x86_64       randconfig-2003-20261213    clang-23
x86_64       randconfig-2004-20261212    clang-22
x86_64       randconfig-2004-20261212    clang-23
x86_64       randconfig-2004-20261213    clang-23
x86_64       randconfig-2005-20261212    clang-22
x86_64       randconfig-2005-20261212    clang-23
x86_64       randconfig-2005-20261213    clang-23
x86_64       randconfig-2006-20261212    clang-22
x86_64       randconfig-2006-20261213    gcc-14
x86_64       randconfig-2007-20261212    clang-22
x86_64       randconfig-2007-20261213    gcc-14
x86_64       randconfig-2008-20261212    clang-22
x86_64       randconfig-2008-20261213    gcc-14
x86_64       randconfig-2009-20261212    clang-22
x86_64       randconfig-2009-20261213    gcc-14
x86_64       randconfig-2010-20261212    clang-22
x86_64       randconfig-2010-20261213    gcc-14
x86_64       randconfig-2011-20261212    clang-22
x86_64       randconfig-2011-20261213    gcc-14
x86_64       randconfig-2100-20261212    clang-22   cocci
x86_64       randconfig-2100-20261212    clang-23   cocci
x86_64       randconfig-2100-20261213    clang-23   cocci
x86_64       randconfig-2101-20261212    clang-22   cocci
x86_64       randconfig-2101-20261212    clang-23   cocci
x86_64       randconfig-2101-20261213    clang-23   cocci
x86_64       randconfig-2102-20261212    clang-22   cocci
x86_64       randconfig-2102-20261212    clang-23   cocci
x86_64       randconfig-2102-20261213    clang-23   cocci
x86_64       randconfig-2103-20261212    clang-22   cocci
x86_64       randconfig-2103-20261212    clang-23   cocci
x86_64       randconfig-2103-20261213    clang-23   cocci
x86_64       randconfig-2104-20261212    clang-22   cocci
x86_64       randconfig-2104-20261212    clang-23   cocci
x86_64       randconfig-2104-20261213    clang-23   cocci
x86_64       randconfig-2105-20261212    clang-22   cocci
x86_64       randconfig-2105-20261212    clang-23   cocci
x86_64       randconfig-2105-20261213    clang-23   cocci
x86_64       randconfig-2200-20261211    gcc-14     smatch
x86_64       randconfig-2200-20261212    clang-22   smatch
x86_64       randconfig-2200-20261212    clang-23   smatch
x86_64       randconfig-2200-20261213    gcc-14     smatch
x86_64       randconfig-2300-20261212    clang-22   sparse
x86_64       randconfig-2300-20261213    clang-23   sparse
x86_64       randconfig-2301-20261212    clang-22   sparse
x86_64       randconfig-2301-20261213    clang-23   sparse
x86_64       randconfig-2302-20261212    clang-22   sparse
x86_64       randconfig-2302-20261213    clang-23   sparse
x86_64      randconfig-r2105-20261212    gcc-9.5.0  cocci
x86_64      randconfig-r2108-20261212    clang-24   cocci
x86_64      randconfig-r2108-20261212    gcc-15.3.0 cocci
x86_64      randconfig-r2109-20261212    gcc-8.5.0  cocci
x86_64      randconfig-r2311-20261212    gcc-16.2.0 sparse
x86_64                       rhel-9.4    clang-22
x86_64                   rhel-9.4-bpf    clang-22
x86_64                  rhel-9.4-func    clang-22
x86_64            rhel-9.4-kselftests    clang-22
x86_64                 rhel-9.4-kunit    clang-22
x86_64                   rhel-9.4-ltp    clang-22
x86_64                  rhel-9.4-rust    clang-22
xtensa               common_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261212    gcc-16.2.0
xtensa       randconfig-2000-20261213    gcc-13.5.0
xtensa       randconfig-2001-20261212    gcc-16.2.0
xtensa       randconfig-2001-20261213    gcc-13.5.0
xtensa       randconfig-2002-20261212    clang-24
xtensa       randconfig-2002-20261213    gcc-14
xtensa       randconfig-2003-20261212    clang-24
xtensa       randconfig-2003-20261213    gcc-14
xtensa       randconfig-2200-20261212    gcc-8.5.0  smatch
xtensa       randconfig-2200-20261213    gcc-13.5.0 smatch
xtensa      randconfig-r2100-20261212    gcc-8.5.0  cocci
xtensa      randconfig-r2103-20261212    clang-24   cocci
xtensa      randconfig-r2107-20261212    gcc-11.5.0 cocci
xtensa      randconfig-r2111-20261212    gcc-15.3.0 cocci
xtensa      randconfig-r2301-20261212    gcc-11.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
