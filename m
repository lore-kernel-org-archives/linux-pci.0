Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575246;
	b=j2aJfBJ5qBRuQUUIFbwTg/Em3Ueqgr2jkfePfWdaQEwtpR+fFgNyGUJNAZNIMjKgUURx
	 7HWtoq84QNmd5qfbEGtebjnDeOpGu3f9XdveSciFxtFJABAtkfSMt/7yjS2hB2TPH5Jrp
	 v8SyPQsFnEP20zLQ8L9V7OpCciGjBmwLDpn28wijqW2j1tVDMs1WYCk0WiLGxplgTt92f
	 G+sOg2qCZC1yrkGOoI5RpePCBtX8Vg6CucfPnLDCNa941ZpI7Q4VFsAOfGQtTM6AIEGbu
	 ZVYnDch9T6Nxb1NsRbzxH6vcV9wQc6G/LGnHbrLETvVHJjsqRqeqRcVQLaOCTwlDZSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575246;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=zqcTytRV/H+C9SOKwb8YR4GB6BwsT+tTImRtgi5SUt8=;
	b=R0CXYDjFgClPCTNdBVNCNgYnA9OTHLMyN1qPEzJZp5JlOVqEqkmDNSp+UL99eW3Q/xsx
	 4539Muh/RKM6lON+f/qxSfkNiN0cZaupzJDlE/eLW6ImY9xgM1VprTaHWNtqcpgK5cWa9
	 UciTy5SbHAsLh2ZSs4D+HgX4aqHobCRyfeKGoxbFgoObr15RnCyw49pq6hCnb+Sosfv9L
	 TgYjeVN4+sZlnE2UMEu1d2w/p6eY89TT0yoBwWRgpbf7M0YBHX356lapSb7HLWrMoR5QP
	 GaNvGwd5RwIQoPOFsz5MnGKWhwDgTIlUJvzphEc2b4H7vXYav5HJHEpKRab17hnxRQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Np/JTgOj";
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F6ED606A32E
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 06:27:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F6ED606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Np/JTgOj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797575245; x=1829111245;
  h=date:from:to:cc:subject:message-id;
  bh=s8rGeSfajVqq8tYFJy47Ktlg4pTxa2d3O+K1/QKAjmg=;
  b=Np/JTgOjY/+uzDWeZEEovAAydk9B+s2PT+NoMTqL7NRUGqBfxiVTwI4o
   SwVNJVZ29CMv0ovQGenI+niT4byA22SXiRNSNQz8Yo8pQpufPh3c3VTkz
   hm1zR3iZjZJpAXyRvMEn00L/OV/JGkh5X/OtLZMGgiuh4fO8P+BEdmRAq
   xm/2FLA6R8YV4Te/OCBqbiRcb+dc8zIl98di0aBUvg8R8yyJwgIwA8d4t
   38uEsoWeheVZn1hmIpmy7qAN8WKZtcsR95Vgmr/soxCQ+OTHnk0kHTCnO
   GOFOsUZ1AW14fIXbxIPIgka1kDRz5LvYsalqJsxiCRu7niGVVVE5eYfOD
   w==;
X-CSE-ConnectionGUID: uei1GmwoRri8rNd1QNMLeg==
X-CSE-MsgGUID: 8s27BKcBTgWhe6ovbd/PQw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="183121"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="183121"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 22:27:23 -0800
X-CSE-ConnectionGUID: Y7shVe4BTF+6tKl2SObwNg==
X-CSE-MsgGUID: xPZhralXToixfEHdoNS7nw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18185495"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa007.fm.intel.com with ESMTP; 17 Dec 2026 22:27:21 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeRR0-00000000Pgf-4BOY;
	Fri, 18 Dec 2026 06:27:18 +0000
Date: Fri, 18 Dec 2026 14:27:03 +0800
From: kernel test robot <lkp@intel.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org
Subject: [pci:pm] BUILD SUCCESS
 7704353e682343e6498a7bf42dcb7fd56a9cdd58
Message-ID: <20261218142703.f4nJYXCZ-lkp@intel.com>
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
branch HEAD: 7704353e682343e6498a7bf42dcb7fd56a9cdd58  PCI: Avoid D3 in runtime PM for AMD gfx v12 PCIe switch upstream port

elapsed time: 1717m

configs tested: 1051
configs skipped: 21

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     alldefconfig    clang-17
alpha                     allyesconfig    gcc-16.2.0
alpha                        defconfig    gcc-16.2.0
alpha         randconfig-2000-20261216    gcc-10.5.0
alpha         randconfig-2000-20261217    gcc-8.5.0
alpha         randconfig-2000-20261218    gcc-16.2.0
alpha         randconfig-2001-20261216    gcc-10.5.0
alpha         randconfig-2001-20261217    gcc-8.5.0
alpha         randconfig-2001-20261218    gcc-16.2.0
alpha         randconfig-2200-20261216    gcc-14.4.0 smatch
alpha         randconfig-2200-20261217    gcc-15.3.0 smatch
alpha         randconfig-2200-20261218    gcc-12.5.0 smatch
alpha        randconfig-r2101-20261217    gcc-16.2.0 cocci
alpha        randconfig-r2104-20261217    clang-23   cocci
alpha        randconfig-r2106-20261217    gcc-11.5.0 cocci
alpha        randconfig-r2108-20261217    gcc-8.5.0  cocci
alpha        randconfig-r2110-20261217    clang-22   cocci
alpha        randconfig-r2110-20261217    gcc-10.5.0 cocci
alpha        randconfig-r2300-20261217    clang-17   sparse
alpha        randconfig-r2302-20261216    gcc-14     sparse
alpha        randconfig-r2302-20261217    clang-23   sparse
alpha        randconfig-r2302-20261217    gcc-10.5.0 sparse
alpha        randconfig-r2303-20261217    clang-20   sparse
alpha        randconfig-r2304-20261216    clang-24   sparse
alpha        randconfig-r2306-20261217    gcc-8.5.0  sparse
alpha        randconfig-r2309-20261217    gcc-8.5.0  sparse
alpha        randconfig-r2311-20261217    gcc-8.5.0  sparse
arc                       allmodconfig    clang-24
arc                       allyesconfig    clang-24
arc                   axs101_defconfig    gcc-11.5.0
arc                          defconfig    gcc-16.2.0
arc           randconfig-2000-20261216    gcc-14.4.0
arc           randconfig-2000-20261217    gcc-11.5.0
arc           randconfig-2000-20261218    gcc-8.5.0
arc           randconfig-2001-20261216    gcc-14.4.0
arc           randconfig-2001-20261217    gcc-11.5.0
arc           randconfig-2001-20261218    gcc-8.5.0
arc           randconfig-2002-20261216    gcc-14.4.0
arc           randconfig-2002-20261217    gcc-11.5.0
arc           randconfig-2002-20261218    gcc-8.5.0
arc           randconfig-2003-20261216    gcc-14.4.0
arc           randconfig-2003-20261217    gcc-11.5.0
arc           randconfig-2003-20261218    gcc-8.5.0
arc           randconfig-2004-20261216    gcc-14.4.0
arc           randconfig-2004-20261217    gcc-11.5.0
arc           randconfig-2004-20261218    gcc-8.5.0
arc           randconfig-2005-20261216    gcc-14.4.0
arc           randconfig-2005-20261217    gcc-11.5.0
arc           randconfig-2005-20261218    gcc-8.5.0
arc           randconfig-2006-20261216    clang-17
arc           randconfig-2006-20261217    clang-24
arc           randconfig-2006-20261218    clang-24
arc           randconfig-2007-20261216    clang-17
arc           randconfig-2007-20261217    clang-24
arc           randconfig-2007-20261218    clang-24
arc           randconfig-2200-20261216    gcc-10.5.0 smatch
arc           randconfig-2200-20261217    gcc-8.5.0  smatch
arc           randconfig-2200-20261218    gcc-12.5.0 smatch
arc          randconfig-r2100-20261216    gcc-8.5.0  cocci
arc          randconfig-r2100-20261217    gcc-16.2.0 cocci
arc          randconfig-r2100-20261218    gcc-13.5.0 cocci
arc          randconfig-r2101-20261216    gcc-8.5.0  cocci
arc          randconfig-r2101-20261217    gcc-10.5.0 cocci
arc          randconfig-r2104-20261217    gcc-8.5.0  cocci
arc          randconfig-r2106-20261217    gcc-16.2.0 cocci
arc          randconfig-r2107-20261217    gcc-8.5.0  cocci
arc          randconfig-r2108-20261217    gcc-10.5.0 cocci
arc          randconfig-r2110-20261216    gcc-8.5.0  cocci
arc          randconfig-r2110-20261217    gcc-13.5.0 cocci
arc          randconfig-r2111-20261217    clang-17   cocci
arc          randconfig-r2301-20261217    gcc-16.2.0 sparse
arc          randconfig-r2302-20261217    clang-19   sparse
arc          randconfig-r2303-20261217    gcc-16.2.0 sparse
arc          randconfig-r2305-20261217    clang-20   sparse
arc          randconfig-r2306-20261217    gcc-10.5.0 sparse
arc          randconfig-r2306-20261217    gcc-12.5.0 sparse
arc          randconfig-r2308-20261218    gcc-11.5.0 sparse
arc                    tb10x_defconfig    clang-24
arc                    tb10x_defconfig    gcc-16.2.0
arc                 vdk_hs38_defconfig    gcc-16.2.0
arc             vdk_hs38_smp_defconfig    gcc-11.5.0
arc             vdk_hs38_smp_defconfig    gcc-16.2.0
arm                       alldefconfig    gcc-16.2.0
arm                       allyesconfig    clang-24
arm                aspeed_g5_defconfig    clang-17
arm                 clps711x_defconfig    clang-19
arm                          defconfig    gcc-16.2.0
arm                   ep93xx_defconfig    clang-24
arm                   exynos_defconfig    gcc-16.2.0
arm                     hisi_defconfig    clang-24
arm                imx_v4_v5_defconfig    gcc-16.2.0
arm                imx_v6_v7_defconfig    clang-19
arm               integrator_defconfig    clang-24
arm               jornada720_defconfig    clang-24
arm                 keystone_defconfig    gcc-16.2.0
arm                  lpc32xx_defconfig    clang-17
arm                 mvebu_v5_defconfig    clang-17
arm                 mvebu_v7_defconfig    clang-24
arm                 mvebu_v7_defconfig    gcc-16.2.0
arm                  nhk8815_defconfig    clang-24
arm                   pxa910_defconfig    gcc-16.2.0
arm                      pxa_defconfig    gcc-16.2.0
arm           randconfig-2000-20261216    gcc-8.5.0
arm           randconfig-2000-20261217    clang-17
arm           randconfig-2000-20261218    clang-18
arm           randconfig-2001-20261216    gcc-8.5.0
arm           randconfig-2001-20261217    clang-17
arm           randconfig-2001-20261218    clang-18
arm           randconfig-2002-20261216    gcc-8.5.0
arm           randconfig-2002-20261217    clang-17
arm           randconfig-2002-20261218    clang-18
arm           randconfig-2003-20261216    clang-17
arm           randconfig-2003-20261217    clang-24
arm           randconfig-2003-20261218    clang-24
arm           randconfig-2004-20261216    clang-17
arm           randconfig-2004-20261217    clang-24
arm           randconfig-2004-20261218    clang-24
arm           randconfig-2005-20261216    clang-17
arm           randconfig-2005-20261217    clang-24
arm           randconfig-2005-20261218    clang-24
arm           randconfig-2006-20261216    clang-17
arm           randconfig-2006-20261217    clang-24
arm           randconfig-2006-20261218    clang-24
arm           randconfig-2200-20261216    gcc-16.2.0 smatch
arm           randconfig-2200-20261217    gcc-13.5.0 smatch
arm           randconfig-2200-20261218    gcc-10.5.0 smatch
arm          randconfig-r2100-20261217    gcc-10.5.0 cocci
arm          randconfig-r2100-20261218    clang-24   cocci
arm          randconfig-r2101-20261217    clang-23   cocci
arm          randconfig-r2101-20261217    clang-24   cocci
arm          randconfig-r2103-20261217    clang-24   cocci
arm          randconfig-r2105-20261216    gcc-9.5.0  cocci
arm          randconfig-r2105-20261217    gcc-10.5.0 cocci
arm          randconfig-r2105-20261217    gcc-16.2.0 cocci
arm          randconfig-r2107-20261217    clang-22   cocci
arm          randconfig-r2108-20261216    gcc-8.5.0  cocci
arm          randconfig-r2300-20261216    clang-24   sparse
arm          randconfig-r2301-20261216    clang-24   sparse
arm          randconfig-r2301-20261217    clang-24   sparse
arm          randconfig-r2301-20261218    gcc-13.5.0 sparse
arm          randconfig-r2310-20261216    gcc-9.5.0  sparse
arm          randconfig-r2310-20261217    gcc-10.5.0 sparse
arm          randconfig-r2310-20261218    gcc-11.5.0 sparse
arm                  s3c6400_defconfig    clang-17
arm                    sama5_defconfig    clang-24
arm                  socfpga_defconfig    clang-24
arm                spear13xx_defconfig    gcc-16.2.0
arm                    stm32_defconfig    gcc-16.2.0
arm                    u8500_defconfig    clang-17
arm                 vexpress_defconfig    clang-24
arm                  wpcm450_defconfig    clang-24
arm64                     allmodconfig    clang-24
arm64                        defconfig    gcc-16.2.0
arm64         randconfig-2000-20261216    gcc-8.5.0
arm64         randconfig-2000-20261217    clang-17
arm64         randconfig-2000-20261218    clang-18
arm64         randconfig-2001-20261216    gcc-8.5.0
arm64         randconfig-2001-20261217    clang-17
arm64         randconfig-2001-20261218    clang-18
arm64         randconfig-2002-20261216    gcc-8.5.0
arm64         randconfig-2002-20261217    clang-17
arm64         randconfig-2002-20261218    clang-18
arm64         randconfig-2003-20261216    gcc-14.4.0
arm64         randconfig-2003-20261217    gcc-16.2.0
arm64         randconfig-2003-20261218    gcc-16.2.0
arm64         randconfig-2004-20261216    gcc-14.4.0
arm64         randconfig-2004-20261217    gcc-16.2.0
arm64         randconfig-2004-20261218    gcc-16.2.0
arm64         randconfig-2005-20261216    gcc-14.4.0
arm64         randconfig-2005-20261217    gcc-16.2.0
arm64         randconfig-2005-20261218    gcc-16.2.0
arm64         randconfig-2006-20261216    gcc-14.4.0
arm64         randconfig-2006-20261217    gcc-16.2.0
arm64         randconfig-2006-20261218    gcc-16.2.0
arm64         randconfig-2200-20261216    gcc-13.5.0 smatch
arm64         randconfig-2200-20261217    gcc-12.5.0 smatch
arm64         randconfig-2200-20261218    gcc-11.5.0 smatch
arm64        randconfig-r2101-20261216    gcc-9.5.0  cocci
arm64        randconfig-r2102-20261217    clang-24   cocci
arm64        randconfig-r2103-20261217    clang-17   cocci
arm64        randconfig-r2103-20261217    gcc-8.5.0  cocci
arm64        randconfig-r2105-20261216    gcc-8.5.0  cocci
arm64        randconfig-r2106-20261217    gcc-14.4.0 cocci
arm64        randconfig-r2107-20261217    clang-17   cocci
arm64        randconfig-r2108-20261217    gcc-11.5.0 cocci
arm64        randconfig-r2109-20261217    clang-17   cocci
arm64        randconfig-r2109-20261218    gcc-8.5.0  cocci
arm64        randconfig-r2111-20261218    gcc-8.5.0  cocci
arm64        randconfig-r2300-20261217    clang-20   sparse
arm64        randconfig-r2301-20261216    gcc-10.5.0 sparse
arm64        randconfig-r2301-20261217    clang-23   sparse
arm64        randconfig-r2302-20261216    clang-24   sparse
arm64        randconfig-r2302-20261217    clang-24   sparse
arm64        randconfig-r2303-20261217    clang-17   sparse
arm64        randconfig-r2303-20261218    gcc-13.5.0 sparse
arm64        randconfig-r2305-20261217    clang-24   sparse
arm64        randconfig-r2307-20261217    gcc-8.5.0  sparse
arm64        randconfig-r2308-20261218    gcc-16.2.0 sparse
arm64        randconfig-r2309-20261218    gcc-11.5.0 sparse
arm64        randconfig-r2310-20261218    gcc-16.2.0 sparse
csky                      allmodconfig    gcc-16.2.0
csky                         defconfig    clang-19
csky                         defconfig    gcc-16.2.0
csky          randconfig-2000-20261216    gcc-12.5.0
csky          randconfig-2000-20261217    gcc-13.5.0
csky          randconfig-2000-20261218    gcc-16.2.0
csky          randconfig-2001-20261216    gcc-12.5.0
csky          randconfig-2001-20261217    gcc-13.5.0
csky          randconfig-2001-20261218    gcc-16.2.0
csky          randconfig-2002-20261216    gcc-14.4.0
csky          randconfig-2002-20261217    gcc-16.2.0
csky          randconfig-2002-20261218    gcc-16.2.0
csky          randconfig-2003-20261216    gcc-14.4.0
csky          randconfig-2003-20261217    gcc-16.2.0
csky          randconfig-2003-20261218    gcc-16.2.0
csky          randconfig-2200-20261216    gcc-16.2.0 smatch
csky          randconfig-2200-20261217    gcc-11.5.0 smatch
csky          randconfig-2200-20261218    gcc-16.2.0 smatch
csky         randconfig-r2101-20261217    clang-17   cocci
csky         randconfig-r2102-20261216    gcc-9.5.0  cocci
csky         randconfig-r2103-20261217    gcc-16.2.0 cocci
csky         randconfig-r2103-20261218    clang-24   cocci
csky         randconfig-r2104-20261216    gcc-13.5.0 cocci
csky         randconfig-r2104-20261217    gcc-16.2.0 cocci
csky         randconfig-r2107-20261217    gcc-16.2.0 cocci
csky         randconfig-r2108-20261217    clang-23   cocci
csky         randconfig-r2110-20261217    clang-17   cocci
csky         randconfig-r2304-20261216    gcc-10.5.0 sparse
csky         randconfig-r2307-20261217    gcc-12.5.0 sparse
csky         randconfig-r2307-20261217    gcc-16.2.0 sparse
csky         randconfig-r2307-20261218    gcc-11.5.0 sparse
csky         randconfig-r2307-20261218    gcc-16.2.0 sparse
csky         randconfig-r2311-20261217    gcc-8.5.0  sparse
hexagon                   allmodconfig    gcc-16.2.0
hexagon                      defconfig    gcc-16.2.0
hexagon       randconfig-2000-20261216    gcc-12.5.0
hexagon       randconfig-2000-20261217    gcc-13.5.0
hexagon       randconfig-2000-20261218    gcc-16.2.0
hexagon       randconfig-2001-20261216    gcc-12.5.0
hexagon       randconfig-2001-20261217    gcc-13.5.0
hexagon       randconfig-2001-20261218    gcc-16.2.0
hexagon       randconfig-2002-20261216    clang-24
hexagon       randconfig-2002-20261217    clang-24
hexagon       randconfig-2002-20261218    clang-24
hexagon       randconfig-2003-20261216    clang-24
hexagon       randconfig-2003-20261217    clang-24
hexagon       randconfig-2003-20261218    clang-24
hexagon       randconfig-2200-20261216    clang-24   smatch
hexagon       randconfig-2200-20261217    clang-24   smatch
hexagon       randconfig-2200-20261218    clang-24   smatch
hexagon      randconfig-r2102-20261217    gcc-10.5.0 cocci
hexagon      randconfig-r2102-20261217    gcc-8.5.0  cocci
hexagon      randconfig-r2105-20261217    gcc-8.5.0  cocci
hexagon      randconfig-r2106-20261217    gcc-10.5.0 cocci
hexagon      randconfig-r2107-20261217    gcc-14.4.0 cocci
hexagon      randconfig-r2107-20261217    gcc-8.5.0  cocci
hexagon      randconfig-r2109-20261217    clang-23   cocci
hexagon      randconfig-r2109-20261217    gcc-14.4.0 cocci
hexagon      randconfig-r2109-20261217    gcc-8.5.0  cocci
hexagon      randconfig-r2301-20261217    clang-20   sparse
hexagon      randconfig-r2305-20261216    gcc-10.5.0 sparse
hexagon      randconfig-r2309-20261217    gcc-10.5.0 sparse
hexagon      randconfig-r2310-20261216    gcc-15.3.0 sparse
hexagon      randconfig-r2310-20261216    gcc-8.5.0  sparse
i386                         defconfig    gcc-16.2.0
i386          randconfig-1000-20261217    gcc-14
i386          randconfig-1001-20261217    gcc-14
i386          randconfig-1002-20261217    gcc-14
i386          randconfig-1003-20261217    gcc-14
i386          randconfig-2000-20261216    gcc-14
i386          randconfig-2000-20261217    gcc-14
i386          randconfig-2000-20261218    clang-23
i386          randconfig-2001-20261216    gcc-14
i386          randconfig-2001-20261217    gcc-14
i386          randconfig-2001-20261218    clang-23
i386          randconfig-2002-20261216    gcc-14
i386          randconfig-2002-20261217    gcc-14
i386          randconfig-2002-20261218    clang-23
i386          randconfig-2003-20261216    gcc-14
i386          randconfig-2003-20261217    gcc-14
i386          randconfig-2003-20261218    clang-23
i386          randconfig-2004-20261216    gcc-14
i386          randconfig-2004-20261217    gcc-14
i386          randconfig-2004-20261218    clang-23
i386          randconfig-2005-20261216    gcc-14
i386          randconfig-2005-20261217    gcc-14
i386          randconfig-2005-20261218    clang-23
i386          randconfig-2006-20261216    clang-23
i386          randconfig-2006-20261217    gcc-14
i386          randconfig-2006-20261218    gcc-14
i386          randconfig-2007-20261216    clang-23
i386          randconfig-2007-20261217    gcc-14
i386          randconfig-2007-20261218    gcc-14
i386          randconfig-2008-20261216    clang-23
i386          randconfig-2008-20261217    gcc-14
i386          randconfig-2008-20261218    gcc-14
i386          randconfig-2009-20261216    clang-23
i386          randconfig-2009-20261217    gcc-14
i386          randconfig-2009-20261218    gcc-14
i386          randconfig-2010-20261216    clang-23
i386          randconfig-2010-20261217    gcc-14
i386          randconfig-2010-20261218    gcc-14
i386          randconfig-2011-20261216    clang-23
i386          randconfig-2011-20261217    gcc-14
i386          randconfig-2011-20261218    gcc-14
i386          randconfig-2012-20261216    clang-23
i386          randconfig-2012-20261217    gcc-14
i386          randconfig-2012-20261218    gcc-14
i386          randconfig-2100-20261216    clang-23   cocci
i386          randconfig-2100-20261217    gcc-14     cocci
i386          randconfig-2100-20261218    clang-23   cocci
i386          randconfig-2101-20261216    clang-23   cocci
i386          randconfig-2101-20261217    gcc-14     cocci
i386          randconfig-2101-20261218    clang-23   cocci
i386          randconfig-2102-20261216    clang-23   cocci
i386          randconfig-2102-20261217    gcc-14     cocci
i386          randconfig-2102-20261218    clang-23   cocci
i386          randconfig-2103-20261216    clang-23   cocci
i386          randconfig-2103-20261217    gcc-14     cocci
i386          randconfig-2103-20261218    clang-23   cocci
i386          randconfig-2104-20261216    clang-23   cocci
i386          randconfig-2104-20261217    gcc-14     cocci
i386          randconfig-2104-20261218    clang-23   cocci
i386          randconfig-2105-20261216    clang-23   cocci
i386          randconfig-2105-20261217    gcc-14     cocci
i386          randconfig-2105-20261218    clang-23   cocci
i386          randconfig-2200-20261216    gcc-14     smatch
i386          randconfig-2200-20261217    gcc-14     smatch
i386          randconfig-2200-20261218    gcc-14     smatch
i386          randconfig-2300-20261216    gcc-14     sparse
i386          randconfig-2300-20261217    gcc-14     sparse
i386          randconfig-2301-20261216    gcc-14     sparse
i386          randconfig-2301-20261217    gcc-14     sparse
i386          randconfig-2302-20261216    gcc-14     sparse
i386          randconfig-2302-20261217    gcc-14     sparse
i386         randconfig-r2101-20261217    clang-24   cocci
i386         randconfig-r2101-20261217    gcc-8.5.0  cocci
i386         randconfig-r2102-20261217    gcc-16.2.0 cocci
i386         randconfig-r2104-20261217    clang-24   cocci
i386         randconfig-r2106-20261218    gcc-8.5.0  cocci
i386         randconfig-r2107-20261217    clang-23   cocci
i386         randconfig-r2110-20261217    gcc-16.2.0 cocci
i386         randconfig-r2111-20261217    gcc-14.4.0 cocci
i386         randconfig-r2303-20261216    clang-24   sparse
i386         randconfig-r2303-20261217    clang-24   sparse
i386         randconfig-r2303-20261217    gcc-10.5.0 sparse
i386         randconfig-r2306-20261217    gcc-8.5.0  sparse
i386         randconfig-r2308-20261216    gcc-15.3.0 sparse
i386         randconfig-r2308-20261217    gcc-8.5.0  sparse
i386         randconfig-r2310-20261217    gcc-8.5.0  sparse
loongarch                 allmodconfig    clang-24
loongarch                    defconfig    clang-22
loongarch     randconfig-2000-20261216    gcc-10.5.0
loongarch     randconfig-2000-20261217    gcc-8.5.0
loongarch     randconfig-2000-20261218    gcc-12.5.0
loongarch     randconfig-2001-20261216    gcc-10.5.0
loongarch     randconfig-2001-20261217    gcc-8.5.0
loongarch     randconfig-2001-20261218    gcc-12.5.0
loongarch     randconfig-2002-20261216    clang-24
loongarch     randconfig-2002-20261217    clang-24
loongarch     randconfig-2002-20261218    clang-24
loongarch     randconfig-2003-20261216    clang-24
loongarch     randconfig-2003-20261217    clang-24
loongarch     randconfig-2003-20261218    clang-24
loongarch     randconfig-2200-20261216    gcc-13.5.0 smatch
loongarch     randconfig-2200-20261217    gcc-16.2.0 smatch
loongarch     randconfig-2200-20261218    gcc-16.2.0 smatch
loongarch    randconfig-r2100-20261217    clang-24   cocci
loongarch    randconfig-r2100-20261217    gcc-16.2.0 cocci
loongarch    randconfig-r2103-20261216    gcc-8.5.0  cocci
loongarch    randconfig-r2103-20261218    gcc-13.5.0 cocci
loongarch    randconfig-r2104-20261218    clang-24   cocci
loongarch    randconfig-r2105-20261217    gcc-8.5.0  cocci
loongarch    randconfig-r2106-20261217    gcc-8.5.0  cocci
loongarch    randconfig-r2107-20261217    gcc-10.5.0 cocci
loongarch    randconfig-r2107-20261218    gcc-8.5.0  cocci
loongarch    randconfig-r2108-20261217    clang-23   cocci
loongarch    randconfig-r2108-20261217    gcc-16.2.0 cocci
loongarch    randconfig-r2108-20261217    gcc-8.5.0  cocci
loongarch    randconfig-r2109-20261216    gcc-8.5.0  cocci
loongarch    randconfig-r2109-20261217    gcc-16.2.0 cocci
loongarch    randconfig-r2109-20261217    gcc-8.5.0  cocci
loongarch    randconfig-r2302-20261217    clang-17   sparse
loongarch    randconfig-r2302-20261217    clang-24   sparse
loongarch    randconfig-r2305-20261217    clang-24   sparse
loongarch    randconfig-r2306-20261217    gcc-13     sparse
m68k                      alldefconfig    clang-24
m68k                      allmodconfig    gcc-16.2.0
m68k                      allyesconfig    clang-24
m68k                   amiga_defconfig    clang-17
m68k                   atari_defconfig    gcc-16.2.0
m68k                         defconfig    clang-22
m68k                m5208evb_defconfig    gcc-16.2.0
m68k                m5275evb_defconfig    gcc-16.2.0
m68k               m54418evb_defconfig    gcc-11.5.0
m68k                 mvme147_defconfig    gcc-16.2.0
m68k                     q40_defconfig    clang-24
m68k          randconfig-2000-20261216    gcc-10.5.0
m68k          randconfig-2000-20261217    gcc-8.5.0
m68k          randconfig-2000-20261218    gcc-16.2.0
m68k          randconfig-2001-20261216    gcc-10.5.0
m68k          randconfig-2001-20261217    gcc-8.5.0
m68k          randconfig-2001-20261218    gcc-16.2.0
m68k          randconfig-2200-20261217    gcc-10.5.0 smatch
m68k          randconfig-2200-20261218    gcc-13.5.0 smatch
m68k         randconfig-r2101-20261217    clang-24   cocci
m68k         randconfig-r2101-20261217    gcc-8.5.0  cocci
m68k         randconfig-r2103-20261217    gcc-8.5.0  cocci
m68k         randconfig-r2105-20261218    gcc-13.5.0 cocci
m68k         randconfig-r2106-20261217    gcc-13.5.0 cocci
m68k         randconfig-r2106-20261217    gcc-16.2.0 cocci
m68k         randconfig-r2109-20261217    gcc-14.4.0 cocci
m68k         randconfig-r2300-20261216    gcc-12.5.0 sparse
m68k         randconfig-r2300-20261217    clang-23   sparse
m68k         randconfig-r2302-20261217    gcc-16.2.0 sparse
m68k         randconfig-r2304-20261217    clang-23   sparse
m68k         randconfig-r2304-20261217    gcc-10.5.0 sparse
m68k         randconfig-r2305-20261216    gcc-12.5.0 sparse
m68k         randconfig-r2306-20261216    gcc-9.5.0  sparse
m68k         randconfig-r2311-20261218    gcc-11.5.0 sparse
m68k                   sun3x_defconfig    gcc-16.2.0
m68k                    virt_defconfig    clang-17
microblaze                allyesconfig    gcc-16.2.0
microblaze                   defconfig    clang-22
microblaze    randconfig-2000-20261216    gcc-10.5.0
microblaze    randconfig-2000-20261217    gcc-8.5.0
microblaze    randconfig-2000-20261218    gcc-16.2.0
microblaze    randconfig-2001-20261216    gcc-10.5.0
microblaze    randconfig-2001-20261217    gcc-8.5.0
microblaze    randconfig-2001-20261218    gcc-16.2.0
microblaze    randconfig-2200-20261216    gcc-8.5.0  smatch
microblaze    randconfig-2200-20261217    gcc-15.3.0 smatch
microblaze   randconfig-r2103-20261217    gcc-16.2.0 cocci
microblaze   randconfig-r2104-20261217    clang-24   cocci
microblaze   randconfig-r2104-20261217    gcc-8.5.0  cocci
microblaze   randconfig-r2108-20261218    gcc-8.5.0  cocci
microblaze   randconfig-r2109-20261217    gcc-8.5.0  cocci
microblaze   randconfig-r2111-20261217    gcc-13.5.0 cocci
microblaze   randconfig-r2300-20261217    clang-24   sparse
microblaze   randconfig-r2302-20261216    gcc-12.5.0 sparse
microblaze   randconfig-r2304-20261218    gcc-13.5.0 sparse
microblaze   randconfig-r2306-20261216    gcc-8.5.0  sparse
microblaze   randconfig-r2307-20261217    gcc-8.5.0  sparse
microblaze   randconfig-r2310-20261217    gcc-8.5.0  sparse
mips                      allmodconfig    gcc-16.2.0
mips                      allyesconfig    gcc-16.2.0
mips                 bcm47xx_defconfig    gcc-16.2.0
mips                  cobalt_defconfig    clang-24
mips              cu1830-neo_defconfig    clang-17
mips              cu1830-neo_defconfig    gcc-16.2.0
mips         econet_en751221_defconfig    gcc-16.2.0
mips                    gcw0_defconfig    clang-24
mips                    ip22_defconfig    clang-19
mips                    ip22_defconfig    gcc-16.2.0
mips                    ip27_defconfig    gcc-16.2.0
mips                    ip32_defconfig    gcc-16.2.0
mips                lemote2f_defconfig    clang-19
mips               loongson3_defconfig    gcc-16.2.0
mips          randconfig-2000-20261216    clang-24
mips          randconfig-2000-20261217    gcc-9.5.0
mips          randconfig-2000-20261218    clang-24
mips          randconfig-2001-20261216    clang-24
mips          randconfig-2001-20261217    gcc-9.5.0
mips          randconfig-2001-20261218    clang-24
mips          randconfig-2002-20261216    clang-24
mips          randconfig-2002-20261217    gcc-9.5.0
mips          randconfig-2002-20261218    clang-24
mips          randconfig-2200-20261216    clang-23   smatch
mips          randconfig-2200-20261217    clang-24   smatch
mips          randconfig-2200-20261218    clang-21   smatch
mips         randconfig-r2100-20261217    clang-17   cocci
mips         randconfig-r2100-20261217    gcc-8.5.0  cocci
mips         randconfig-r2101-20261216    gcc-13.5.0 cocci
mips         randconfig-r2104-20261216    gcc-8.5.0  cocci
mips         randconfig-r2104-20261217    clang-24   cocci
mips         randconfig-r2110-20261217    gcc-14.4.0 cocci
mips         randconfig-r2111-20261216    gcc-8.5.0  cocci
mips         randconfig-r2111-20261217    gcc-8.5.0  cocci
mips         randconfig-r2300-20261216    gcc-10.5.0 sparse
mips         randconfig-r2305-20261217    clang-24   sparse
mips         randconfig-r2305-20261218    gcc-13.5.0 sparse
mips         randconfig-r2306-20261218    gcc-16.2.0 sparse
mips         randconfig-r2307-20261217    gcc-13     sparse
mips                   rb532_defconfig    gcc-16.2.0
mips                rbtx49xx_defconfig    clang-24
mips                rbtx49xx_defconfig    gcc-16.2.0
mips                   rm200_defconfig    clang-17
mips                    xway_defconfig    clang-24
nios2                  10m50_defconfig    gcc-16.2.0
nios2                     alldefconfig    gcc-11.5.0
nios2                        defconfig    clang-22
nios2         randconfig-2000-20261216    gcc-10.5.0
nios2         randconfig-2000-20261217    gcc-8.5.0
nios2         randconfig-2000-20261218    gcc-12.5.0
nios2         randconfig-2001-20261216    gcc-10.5.0
nios2         randconfig-2001-20261217    gcc-8.5.0
nios2         randconfig-2001-20261218    gcc-12.5.0
nios2         randconfig-2002-20261216    clang-24
nios2         randconfig-2002-20261217    clang-24
nios2         randconfig-2002-20261218    clang-24
nios2         randconfig-2003-20261216    clang-24
nios2         randconfig-2003-20261217    clang-24
nios2         randconfig-2003-20261218    clang-24
nios2         randconfig-2200-20261216    gcc-8.5.0  smatch
nios2         randconfig-2200-20261217    gcc-8.5.0  smatch
nios2         randconfig-2200-20261218    gcc-8.5.0  smatch
nios2        randconfig-r2102-20261218    clang-24   cocci
nios2        randconfig-r2102-20261218    gcc-13.5.0 cocci
nios2        randconfig-r2104-20261217    clang-17   cocci
nios2        randconfig-r2105-20261217    gcc-16.2.0 cocci
nios2        randconfig-r2106-20261216    clang-23   cocci
nios2        randconfig-r2107-20261216    clang-23   cocci
nios2        randconfig-r2108-20261217    gcc-8.5.0  cocci
nios2        randconfig-r2301-20261218    gcc-13.5.0 sparse
nios2        randconfig-r2303-20261218    gcc-13.5.0 sparse
nios2        randconfig-r2304-20261217    clang-19   sparse
nios2        randconfig-r2305-20261217    clang-17   sparse
nios2        randconfig-r2305-20261217    clang-23   sparse
nios2        randconfig-r2307-20261217    gcc-10.5.0 sparse
openrisc                     defconfig    gcc-16.2.0
openrisc             or1ksim_defconfig    gcc-16.2.0
openrisc      randconfig-2000-20261216    clang-24
openrisc      randconfig-2000-20261217    gcc-9.5.0
openrisc      randconfig-2000-20261218    clang-24
openrisc      randconfig-2001-20261216    clang-24
openrisc      randconfig-2001-20261217    gcc-9.5.0
openrisc      randconfig-2001-20261218    clang-24
openrisc      randconfig-2002-20261216    clang-24
openrisc      randconfig-2002-20261217    gcc-9.5.0
openrisc      randconfig-2002-20261218    clang-24
openrisc      randconfig-2200-20261216    gcc-16.2.0 smatch
openrisc      randconfig-2200-20261217    gcc-15.3.0 smatch
openrisc      randconfig-2200-20261218    gcc-12.5.0 smatch
openrisc     randconfig-r2101-20261218    clang-24   cocci
openrisc     randconfig-r2102-20261217    clang-24   cocci
openrisc     randconfig-r2104-20261217    gcc-16.2.0 cocci
openrisc     randconfig-r2108-20261217    clang-17   cocci
openrisc     randconfig-r2110-20261218    gcc-8.5.0  cocci
openrisc     randconfig-r2300-20261217    gcc-16.2.0 sparse
openrisc     randconfig-r2301-20261217    clang-17   sparse
openrisc     randconfig-r2303-20261217    clang-24   sparse
openrisc     randconfig-r2305-20261217    gcc-10.5.0 sparse
openrisc     randconfig-r2306-20261216    gcc-15.3.0 sparse
openrisc     randconfig-r2306-20261217    gcc-8.5.0  sparse
openrisc     randconfig-r2307-20261217    gcc-8.5.0  sparse
openrisc     randconfig-r2309-20261217    gcc-12.5.0 sparse
openrisc     randconfig-r2311-20261216    gcc-9.5.0  sparse
parisc                    allmodconfig    gcc-16.2.0
parisc                    allyesconfig    clang-24
parisc                       defconfig    gcc-16.2.0
parisc         generic-32bit_defconfig    clang-17
parisc        randconfig-2000-20261216    gcc-10.5.0
parisc        randconfig-2000-20261217    gcc-8.5.0
parisc        randconfig-2000-20261218    gcc-12.5.0
parisc        randconfig-2001-20261216    gcc-10.5.0
parisc        randconfig-2001-20261217    gcc-8.5.0
parisc        randconfig-2001-20261218    gcc-12.5.0
parisc        randconfig-2002-20261216    gcc-13.5.0
parisc        randconfig-2002-20261217    clang-24
parisc        randconfig-2002-20261218    clang-18
parisc        randconfig-2003-20261216    gcc-13.5.0
parisc        randconfig-2003-20261217    clang-24
parisc        randconfig-2003-20261218    clang-18
parisc        randconfig-2200-20261216    gcc-8.5.0  smatch
parisc        randconfig-2200-20261217    gcc-13.5.0 smatch
parisc        randconfig-2200-20261218    gcc-8.5.0  smatch
parisc       randconfig-r2100-20261216    gcc-13.5.0 cocci
parisc       randconfig-r2100-20261217    clang-23   cocci
parisc       randconfig-r2100-20261217    gcc-8.5.0  cocci
parisc       randconfig-r2102-20261217    gcc-16.2.0 cocci
parisc       randconfig-r2103-20261216    gcc-8.5.0  cocci
parisc       randconfig-r2103-20261217    gcc-10.5.0 cocci
parisc       randconfig-r2106-20261217    clang-22   cocci
parisc       randconfig-r2110-20261217    gcc-11.5.0 cocci
parisc       randconfig-r2111-20261217    gcc-14.4.0 cocci
parisc       randconfig-r2304-20261217    clang-24   sparse
parisc       randconfig-r2308-20261217    gcc-10.5.0 sparse
parisc       randconfig-r2309-20261216    gcc-9.5.0  sparse
parisc       randconfig-r2309-20261217    gcc-16.2.0 sparse
parisc       randconfig-r2311-20261217    gcc-8.5.0  sparse
parisc64                  alldefconfig    gcc-16.2.0
parisc64                     defconfig    clang-22
powerpc              akebono_defconfig    clang-17
powerpc                   allmodconfig    gcc-16.2.0
powerpc               arches_defconfig    gcc-16.2.0
powerpc               cm5200_defconfig    clang-17
powerpc            currituck_defconfig    gcc-11.5.0
powerpc                eiger_defconfig    clang-17
powerpc                 fsp2_defconfig    clang-24
powerpc                 fsp2_defconfig    gcc-16.2.0
powerpc             gamecube_defconfig    gcc-16.2.0
powerpc              kmeter1_defconfig    gcc-16.2.0
powerpc            lite5200b_defconfig    clang-17
powerpc               mgcoge_defconfig    clang-17
powerpc            motionpro_defconfig    gcc-16.2.0
powerpc              mpc5200_defconfig    gcc-16.2.0
powerpc          mpc836x_rdk_defconfig    clang-24
powerpc           mpc885_ads_defconfig    clang-24
powerpc           mpc885_ads_defconfig    gcc-16.2.0
powerpc             mvme5100_defconfig    gcc-16.2.0
powerpc              powernv_defconfig    clang-24
powerpc              powernv_defconfig    gcc-16.2.0
powerpc               ppc64e_defconfig    gcc-16.2.0
powerpc               ppc6xx_defconfig    clang-24
powerpc       randconfig-2000-20261216    gcc-11.5.0
powerpc       randconfig-2000-20261217    clang-17
powerpc       randconfig-2000-20261218    gcc-8.5.0
powerpc       randconfig-2001-20261216    gcc-11.5.0
powerpc       randconfig-2001-20261217    clang-17
powerpc       randconfig-2001-20261218    gcc-8.5.0
powerpc       randconfig-2002-20261216    gcc-11.5.0
powerpc       randconfig-2002-20261217    clang-17
powerpc       randconfig-2002-20261218    gcc-8.5.0
powerpc       randconfig-2003-20261216    gcc-13.5.0
powerpc       randconfig-2003-20261217    clang-24
powerpc       randconfig-2003-20261218    clang-18
powerpc       randconfig-2004-20261216    gcc-13.5.0
powerpc       randconfig-2004-20261217    clang-24
powerpc       randconfig-2004-20261218    clang-18
powerpc       randconfig-2200-20261216    clang-24   smatch
powerpc       randconfig-2200-20261217    clang-21   smatch
powerpc       randconfig-2200-20261218    clang-24   smatch
powerpc      randconfig-r2100-20261217    gcc-16.2.0 cocci
powerpc      randconfig-r2102-20261217    gcc-16.2.0 cocci
powerpc      randconfig-r2102-20261217    gcc-8.5.0  cocci
powerpc      randconfig-r2103-20261217    clang-24   cocci
powerpc      randconfig-r2106-20261217    gcc-8.5.0  cocci
powerpc      randconfig-r2107-20261216    gcc-8.5.0  cocci
powerpc      randconfig-r2109-20261216    clang-23   cocci
powerpc      randconfig-r2109-20261217    clang-22   cocci
powerpc      randconfig-r2109-20261217    gcc-11.5.0 cocci
powerpc      randconfig-r2110-20261217    gcc-16.2.0 cocci
powerpc      randconfig-r2111-20261217    clang-22   cocci
powerpc      randconfig-r2300-20261217    gcc-10.5.0 sparse
powerpc      randconfig-r2306-20261218    gcc-11.5.0 sparse
powerpc      randconfig-r2307-20261216    gcc-8.5.0  sparse
powerpc      randconfig-r2308-20261217    gcc-12.5.0 sparse
powerpc      randconfig-r2309-20261218    gcc-16.2.0 sparse
powerpc      randconfig-r2310-20261217    gcc-12.5.0 sparse
powerpc              stx_gp3_defconfig    clang-17
powerpc              tqm8541_defconfig    gcc-11.5.0
powerpc               tqm8xx_defconfig    clang-17
powerpc                 warp_defconfig    clang-24
powerpc64     randconfig-2000-20261216    gcc-11.5.0
powerpc64     randconfig-2000-20261217    clang-17
powerpc64     randconfig-2000-20261218    gcc-8.5.0
powerpc64     randconfig-2001-20261216    gcc-11.5.0
powerpc64     randconfig-2001-20261217    clang-17
powerpc64     randconfig-2001-20261218    gcc-8.5.0
powerpc64     randconfig-2002-20261216    gcc-11.5.0
powerpc64     randconfig-2002-20261217    clang-17
powerpc64     randconfig-2002-20261218    gcc-8.5.0
powerpc64     randconfig-2003-20261216    gcc-13.5.0
powerpc64     randconfig-2003-20261217    clang-24
powerpc64     randconfig-2003-20261218    clang-18
powerpc64     randconfig-2004-20261216    gcc-13.5.0
powerpc64     randconfig-2004-20261217    clang-24
powerpc64     randconfig-2004-20261218    clang-18
powerpc64     randconfig-2200-20261216    gcc-8.5.0  smatch
powerpc64     randconfig-2200-20261217    clang-17   smatch
powerpc64     randconfig-2200-20261218    gcc-8.5.0  smatch
powerpc64    randconfig-r2100-20261216    gcc-8.5.0  cocci
powerpc64    randconfig-r2101-20261216    gcc-8.5.0  cocci
powerpc64    randconfig-r2102-20261217    gcc-8.5.0  cocci
powerpc64    randconfig-r2103-20261217    clang-24   cocci
powerpc64    randconfig-r2103-20261217    gcc-8.5.0  cocci
powerpc64    randconfig-r2104-20261217    gcc-16.2.0 cocci
powerpc64    randconfig-r2105-20261217    clang-17   cocci
powerpc64    randconfig-r2106-20261217    clang-17   cocci
powerpc64    randconfig-r2106-20261217    gcc-8.5.0  cocci
powerpc64    randconfig-r2106-20261218    gcc-8.5.0  cocci
powerpc64    randconfig-r2109-20261217    gcc-13.5.0 cocci
powerpc64    randconfig-r2110-20261217    gcc-8.5.0  cocci
powerpc64    randconfig-r2305-20261217    gcc-16.2.0 sparse
powerpc64    randconfig-r2305-20261218    gcc-13.5.0 sparse
powerpc64    randconfig-r2307-20261216    gcc-15.3.0 sparse
powerpc64    randconfig-r2308-20261217    gcc-16.2.0 sparse
powerpc64    randconfig-r2308-20261217    gcc-8.5.0  sparse
powerpc64    randconfig-r2309-20261217    gcc-8.5.0  sparse
powerpc64    randconfig-r2311-20261216    gcc-8.5.0  sparse
powerpc64    randconfig-r2311-20261217    gcc-10.5.0 sparse
riscv                     allmodconfig    clang-24
riscv                     allyesconfig    clang-24
riscv                        defconfig    clang-17
riscv                        defconfig    gcc-16.2.0
riscv             nommu_k210_defconfig    clang-19
riscv         randconfig-2000-20261216    gcc-15.3.0
riscv         randconfig-2000-20261217    gcc-8.5.0
riscv         randconfig-2000-20261218    clang-17
riscv         randconfig-2001-20261216    gcc-15.3.0
riscv         randconfig-2001-20261217    gcc-8.5.0
riscv         randconfig-2001-20261218    clang-17
riscv         randconfig-2002-20261216    gcc-15.3.0
riscv         randconfig-2002-20261217    gcc-8.5.0
riscv         randconfig-2002-20261218    clang-17
riscv         randconfig-2003-20261216    gcc-15.3.0
riscv         randconfig-2003-20261217    gcc-8.5.0
riscv         randconfig-2003-20261218    clang-17
riscv         randconfig-2004-20261216    gcc-15.3.0
riscv         randconfig-2004-20261217    gcc-8.5.0
riscv         randconfig-2004-20261218    clang-17
riscv         randconfig-2005-20261216    gcc-15.3.0
riscv         randconfig-2005-20261217    gcc-8.5.0
riscv         randconfig-2005-20261218    clang-17
riscv         randconfig-2006-20261216    gcc-8.5.0
riscv         randconfig-2006-20261217    clang-21
riscv         randconfig-2006-20261218    gcc-9.5.0
riscv         randconfig-2007-20261216    gcc-8.5.0
riscv         randconfig-2007-20261217    clang-21
riscv         randconfig-2007-20261218    gcc-9.5.0
riscv         randconfig-2200-20261216    gcc-8.5.0  smatch
riscv         randconfig-2200-20261217    clang-21   smatch
riscv         randconfig-2200-20261218    clang-17   smatch
riscv        randconfig-r2102-20261216    gcc-8.5.0  cocci
riscv        randconfig-r2104-20261217    gcc-8.5.0  cocci
riscv        randconfig-r2107-20261217    gcc-14.4.0 cocci
riscv        randconfig-r2107-20261218    gcc-8.5.0  cocci
riscv        randconfig-r2109-20261217    gcc-16.2.0 cocci
riscv        randconfig-r2111-20261217    clang-23   cocci
riscv        randconfig-r2300-20261218    gcc-13.5.0 sparse
riscv        randconfig-r2302-20261218    gcc-13.5.0 sparse
riscv        randconfig-r2304-20261217    clang-17   sparse
riscv        randconfig-r2305-20261216    clang-24   sparse
riscv        randconfig-r2307-20261216    gcc-9.5.0  sparse
s390                      allmodconfig    clang-24
s390                      allyesconfig    gcc-16.2.0
s390                         defconfig    clang-17
s390                         defconfig    gcc-16.2.0
s390          randconfig-2000-20261216    clang-20
s390          randconfig-2000-20261217    gcc-8.5.0
s390          randconfig-2000-20261218    clang-24
s390          randconfig-2001-20261216    clang-20
s390          randconfig-2001-20261217    gcc-8.5.0
s390          randconfig-2001-20261218    clang-24
s390          randconfig-2002-20261216    clang-20
s390          randconfig-2002-20261217    gcc-8.5.0
s390          randconfig-2002-20261218    clang-24
s390          randconfig-2003-20261216    clang-20
s390          randconfig-2003-20261217    gcc-8.5.0
s390          randconfig-2003-20261218    clang-24
s390          randconfig-2004-20261216    clang-20
s390          randconfig-2004-20261217    gcc-8.5.0
s390          randconfig-2004-20261218    clang-24
s390          randconfig-2005-20261216    clang-20
s390          randconfig-2005-20261217    gcc-8.5.0
s390          randconfig-2005-20261218    clang-24
s390          randconfig-2006-20261216    gcc-8.5.0
s390          randconfig-2006-20261217    clang-21
s390          randconfig-2006-20261218    gcc-9.5.0
s390          randconfig-2007-20261216    gcc-8.5.0
s390          randconfig-2007-20261217    clang-21
s390          randconfig-2007-20261218    gcc-9.5.0
s390          randconfig-2200-20261216    gcc-11.5.0 smatch
s390          randconfig-2200-20261217    gcc-10.5.0 smatch
s390          randconfig-2200-20261218    clang-17   smatch
s390         randconfig-r2102-20261217    clang-23   cocci
s390         randconfig-r2105-20261216    gcc-8.5.0  cocci
s390         randconfig-r2105-20261217    clang-24   cocci
s390         randconfig-r2111-20261217    gcc-10.5.0 cocci
s390         randconfig-r2111-20261217    gcc-8.5.0  cocci
s390         randconfig-r2303-20261217    clang-24   sparse
s390         randconfig-r2304-20261218    gcc-13.5.0 sparse
s390         randconfig-r2308-20261216    gcc-8.5.0  sparse
s390         randconfig-r2309-20261217    gcc-8.5.0  sparse
s390         randconfig-r2311-20261217    gcc-16.2.0 sparse
sh                        allmodconfig    gcc-16.2.0
sh                        allyesconfig    clang-24
sh                  ap325rxa_defconfig    clang-24
sh                  ap325rxa_defconfig    gcc-16.2.0
sh                           defconfig    gcc-14
sh                 dreamcast_defconfig    clang-24
sh                 edosk7705_defconfig    gcc-16.2.0
sh          kfr2r09-romimage_defconfig    gcc-16.2.0
sh                   kfr2r09_defconfig    gcc-16.2.0
sh                   landisk_defconfig    clang-17
sh                     migor_defconfig    clang-24
sh                   r7780mp_defconfig    clang-17
sh                   r7785rp_defconfig    gcc-16.2.0
sh            randconfig-2000-20261216    gcc-16.2.0
sh            randconfig-2000-20261217    gcc-9.5.0
sh            randconfig-2000-20261218    gcc-10.5.0
sh            randconfig-2001-20261216    gcc-16.2.0
sh            randconfig-2001-20261217    gcc-9.5.0
sh            randconfig-2001-20261218    gcc-10.5.0
sh            randconfig-2002-20261216    gcc-16.2.0
sh            randconfig-2002-20261217    gcc-9.5.0
sh            randconfig-2002-20261218    gcc-10.5.0
sh            randconfig-2003-20261216    gcc-16.2.0
sh            randconfig-2003-20261217    gcc-9.5.0
sh            randconfig-2003-20261218    gcc-10.5.0
sh            randconfig-2004-20261216    gcc-16.2.0
sh            randconfig-2004-20261217    gcc-9.5.0
sh            randconfig-2004-20261218    gcc-10.5.0
sh            randconfig-2005-20261216    gcc-16.2.0
sh            randconfig-2005-20261217    gcc-9.5.0
sh            randconfig-2005-20261218    gcc-10.5.0
sh            randconfig-2006-20261216    gcc-8.5.0
sh            randconfig-2006-20261217    clang-21
sh            randconfig-2006-20261218    gcc-9.5.0
sh            randconfig-2007-20261216    gcc-8.5.0
sh            randconfig-2007-20261217    clang-21
sh            randconfig-2007-20261218    gcc-9.5.0
sh            randconfig-2200-20261216    gcc-10.5.0 smatch
sh            randconfig-2200-20261217    gcc-16.2.0 smatch
sh            randconfig-2200-20261218    gcc-16.2.0 smatch
sh           randconfig-r2100-20261217    clang-24   cocci
sh           randconfig-r2102-20261217    clang-24   cocci
sh           randconfig-r2104-20261216    gcc-9.5.0  cocci
sh           randconfig-r2105-20261218    clang-24   cocci
sh           randconfig-r2106-20261217    clang-23   cocci
sh           randconfig-r2108-20261217    gcc-16.2.0 cocci
sh           randconfig-r2110-20261218    gcc-8.5.0  cocci
sh           randconfig-r2302-20261216    gcc-10.5.0 sparse
sh           randconfig-r2303-20261216    gcc-14     sparse
sh           randconfig-r2306-20261217    gcc-16.2.0 sparse
sh           randconfig-r2308-20261217    gcc-13     sparse
sh           randconfig-r2309-20261216    gcc-8.5.0  sparse
sh                   rsk7201_defconfig    gcc-16.2.0
sh                   rsk7264_defconfig    gcc-16.2.0
sh               rts7751r2d1_defconfig    clang-24
sh               rts7751r2d1_defconfig    gcc-11.5.0
sh                    se7751_defconfig    gcc-16.2.0
sh                    se7780_defconfig    gcc-16.2.0
sh                 sh7757lcr_defconfig    gcc-16.2.0
sh            sh7770_generic_defconfig    gcc-16.2.0
sparc                        defconfig    gcc-16.2.0
sparc         randconfig-2000-20261216    clang-24
sparc         randconfig-2000-20261217    clang-24
sparc         randconfig-2000-20261218    clang-22
sparc         randconfig-2001-20261216    clang-24
sparc         randconfig-2001-20261217    clang-24
sparc         randconfig-2001-20261218    clang-22
sparc         randconfig-2002-20261216    clang-24
sparc         randconfig-2002-20261217    gcc-14
sparc         randconfig-2002-20261218    clang-17
sparc         randconfig-2003-20261216    clang-24
sparc         randconfig-2003-20261217    gcc-14
sparc         randconfig-2003-20261218    clang-17
sparc         randconfig-2200-20261216    gcc-16.2.0 smatch
sparc         randconfig-2200-20261217    gcc-11.5.0 smatch
sparc         randconfig-2200-20261218    gcc-8.5.0  smatch
sparc        randconfig-r2101-20261218    gcc-13.5.0 cocci
sparc        randconfig-r2102-20261216    gcc-13.5.0 cocci
sparc        randconfig-r2103-20261216    gcc-9.5.0  cocci
sparc        randconfig-r2103-20261217    clang-23   cocci
sparc        randconfig-r2107-20261217    gcc-13.5.0 cocci
sparc        randconfig-r2108-20261217    gcc-14.4.0 cocci
sparc        randconfig-r2108-20261218    gcc-8.5.0  cocci
sparc        randconfig-r2110-20261217    gcc-14.4.0 cocci
sparc        randconfig-r2300-20261217    clang-19   sparse
sparc        randconfig-r2300-20261218    gcc-13.5.0 sparse
sparc        randconfig-r2301-20261216    gcc-12.5.0 sparse
sparc        randconfig-r2303-20261217    clang-19   sparse
sparc        randconfig-r2304-20261217    clang-24   sparse
sparc        randconfig-r2310-20261217    gcc-13     sparse
sparc        randconfig-r2310-20261217    gcc-8.5.0  sparse
sparc        randconfig-r2311-20261216    gcc-15.3.0 sparse
sparc                sparc32_defconfig    clang-17
sparc                sparc64_defconfig    gcc-16.2.0
sparc64                      defconfig    gcc-14
sparc64       randconfig-2000-20261216    clang-24
sparc64       randconfig-2000-20261217    clang-24
sparc64       randconfig-2000-20261218    clang-22
sparc64       randconfig-2001-20261216    clang-24
sparc64       randconfig-2001-20261217    clang-24
sparc64       randconfig-2001-20261218    clang-22
sparc64       randconfig-2002-20261216    clang-24
sparc64       randconfig-2002-20261217    gcc-14
sparc64       randconfig-2002-20261218    clang-17
sparc64       randconfig-2003-20261216    clang-24
sparc64       randconfig-2003-20261217    gcc-14
sparc64       randconfig-2003-20261218    clang-17
sparc64       randconfig-2200-20261216    gcc-15.3.0 smatch
sparc64       randconfig-2200-20261217    gcc-14.4.0 smatch
sparc64       randconfig-2200-20261218    gcc-8.5.0  smatch
sparc64      randconfig-r2105-20261217    gcc-16.2.0 cocci
sparc64      randconfig-r2105-20261217    gcc-8.5.0  cocci
sparc64      randconfig-r2106-20261217    clang-23   cocci
sparc64      randconfig-r2108-20261217    gcc-13.5.0 cocci
sparc64      randconfig-r2109-20261217    gcc-10.5.0 cocci
sparc64      randconfig-r2111-20261217    gcc-11.5.0 cocci
sparc64      randconfig-r2300-20261217    clang-24   sparse
sparc64      randconfig-r2301-20261217    clang-24   sparse
sparc64      randconfig-r2301-20261217    gcc-10.5.0 sparse
sparc64      randconfig-r2302-20261217    clang-20   sparse
sparc64      randconfig-r2303-20261216    gcc-10.5.0 sparse
sparc64      randconfig-r2303-20261216    gcc-12.5.0 sparse
sparc64      randconfig-r2304-20261216    gcc-12.5.0 sparse
sparc64      randconfig-r2304-20261217    gcc-16.2.0 sparse
sparc64      randconfig-r2309-20261216    gcc-15.3.0 sparse
sparc64      randconfig-r2311-20261217    gcc-13     sparse
sparc64      randconfig-r2311-20261218    gcc-16.2.0 sparse
um                        allmodconfig    clang-24
um                        allyesconfig    gcc-16.2.0
um                           defconfig    gcc-14
um                      i386_defconfig    gcc-14
um            randconfig-2000-20261216    clang-24
um            randconfig-2000-20261217    clang-24
um            randconfig-2000-20261218    clang-22
um            randconfig-2001-20261216    clang-24
um            randconfig-2001-20261217    clang-24
um            randconfig-2001-20261218    clang-22
um            randconfig-2002-20261216    clang-24
um            randconfig-2002-20261217    gcc-14
um            randconfig-2002-20261218    clang-17
um            randconfig-2003-20261216    clang-24
um            randconfig-2003-20261217    gcc-14
um            randconfig-2003-20261218    clang-17
um            randconfig-2200-20261216    clang-24   smatch
um            randconfig-2200-20261217    gcc-14     smatch
um            randconfig-2200-20261218    clang-17   smatch
um           randconfig-r2100-20261216    gcc-9.5.0  cocci
um           randconfig-r2100-20261217    clang-24   cocci
um           randconfig-r2101-20261217    gcc-16.2.0 cocci
um           randconfig-r2101-20261217    gcc-8.5.0  cocci
um           randconfig-r2102-20261217    clang-17   cocci
um           randconfig-r2103-20261216    gcc-13.5.0 cocci
um           randconfig-r2104-20261216    gcc-8.5.0  cocci
um           randconfig-r2104-20261217    gcc-10.5.0 cocci
um           randconfig-r2107-20261217    clang-23   cocci
um           randconfig-r2107-20261217    gcc-11.5.0 cocci
um           randconfig-r2107-20261217    gcc-16.2.0 cocci
um           randconfig-r2109-20261217    clang-23   cocci
um           randconfig-r2110-20261217    clang-23   cocci
um           randconfig-r2110-20261217    gcc-8.5.0  cocci
um           randconfig-r2300-20261216    gcc-14     sparse
um           randconfig-r2300-20261217    clang-24   sparse
um           randconfig-r2301-20261217    clang-24   sparse
um           randconfig-r2302-20261217    clang-24   sparse
um           randconfig-r2302-20261218    gcc-13.5.0 sparse
um           randconfig-r2305-20261217    clang-19   sparse
um           randconfig-r2309-20261217    gcc-13     sparse
um           randconfig-r2310-20261217    gcc-16.2.0 sparse
um                    x86_64_defconfig    gcc-14
x86_64                       defconfig    gcc-14
x86_64                           kexec    clang-23
x86_64        randconfig-1000-20261217    gcc-14
x86_64        randconfig-1001-20261217    gcc-14
x86_64        randconfig-1002-20261217    gcc-14
x86_64        randconfig-1003-20261217    gcc-14
x86_64        randconfig-2000-20261216    gcc-14
x86_64        randconfig-2000-20261217    clang-23
x86_64        randconfig-2001-20261216    gcc-14
x86_64        randconfig-2001-20261217    clang-23
x86_64        randconfig-2002-20261216    gcc-14
x86_64        randconfig-2002-20261217    clang-23
x86_64        randconfig-2003-20261216    gcc-14
x86_64        randconfig-2003-20261217    clang-23
x86_64        randconfig-2004-20261216    gcc-14
x86_64        randconfig-2004-20261217    clang-23
x86_64        randconfig-2005-20261216    gcc-14
x86_64        randconfig-2005-20261217    clang-23
x86_64        randconfig-2006-20261216    clang-23
x86_64        randconfig-2006-20261217    gcc-14
x86_64        randconfig-2006-20261218    gcc-14
x86_64        randconfig-2007-20261216    clang-23
x86_64        randconfig-2007-20261217    gcc-14
x86_64        randconfig-2007-20261218    gcc-14
x86_64        randconfig-2008-20261216    clang-23
x86_64        randconfig-2008-20261217    gcc-14
x86_64        randconfig-2008-20261218    gcc-14
x86_64        randconfig-2009-20261216    clang-23
x86_64        randconfig-2009-20261217    gcc-14
x86_64        randconfig-2009-20261218    gcc-14
x86_64        randconfig-2010-20261216    clang-23
x86_64        randconfig-2010-20261217    gcc-14
x86_64        randconfig-2010-20261218    gcc-14
x86_64        randconfig-2011-20261216    clang-23
x86_64        randconfig-2011-20261217    gcc-14
x86_64        randconfig-2011-20261218    gcc-14
x86_64        randconfig-2100-20261216    gcc-13     cocci
x86_64        randconfig-2100-20261217    gcc-12     cocci
x86_64        randconfig-2100-20261218    clang-23   cocci
x86_64        randconfig-2101-20261216    gcc-13     cocci
x86_64        randconfig-2101-20261217    gcc-12     cocci
x86_64        randconfig-2101-20261218    clang-23   cocci
x86_64        randconfig-2102-20261216    gcc-13     cocci
x86_64        randconfig-2102-20261217    gcc-12     cocci
x86_64        randconfig-2102-20261218    clang-23   cocci
x86_64        randconfig-2103-20261216    gcc-13     cocci
x86_64        randconfig-2103-20261217    gcc-12     cocci
x86_64        randconfig-2103-20261218    clang-23   cocci
x86_64        randconfig-2104-20261216    gcc-13     cocci
x86_64        randconfig-2104-20261217    gcc-12     cocci
x86_64        randconfig-2104-20261218    clang-23   cocci
x86_64        randconfig-2105-20261216    gcc-13     cocci
x86_64        randconfig-2105-20261217    gcc-12     cocci
x86_64        randconfig-2105-20261218    clang-23   cocci
x86_64        randconfig-2200-20261216    clang-23   smatch
x86_64        randconfig-2200-20261217    clang-23   smatch
x86_64        randconfig-2200-20261218    clang-23   smatch
x86_64        randconfig-2300-20261216    gcc-14     sparse
x86_64        randconfig-2300-20261217    gcc-14     sparse
x86_64        randconfig-2301-20261216    gcc-14     sparse
x86_64        randconfig-2301-20261217    gcc-14     sparse
x86_64        randconfig-2302-20261216    gcc-14     sparse
x86_64        randconfig-2302-20261217    gcc-14     sparse
x86_64       randconfig-r2100-20261217    gcc-8.5.0  cocci
x86_64       randconfig-r2105-20261216    gcc-13.5.0 cocci
x86_64       randconfig-r2105-20261217    clang-23   cocci
x86_64       randconfig-r2107-20261217    gcc-8.5.0  cocci
x86_64       randconfig-r2108-20261217    gcc-14.4.0 cocci
x86_64       randconfig-r2110-20261216    clang-23   cocci
x86_64       randconfig-r2111-20261216    clang-23   cocci
x86_64       randconfig-r2111-20261217    clang-23   cocci
x86_64       randconfig-r2111-20261217    gcc-16.2.0 cocci
x86_64       randconfig-r2111-20261217    gcc-8.5.0  cocci
x86_64       randconfig-r2301-20261217    clang-19   sparse
x86_64       randconfig-r2303-20261217    clang-23   sparse
x86_64       randconfig-r2304-20261216    gcc-14     sparse
x86_64       randconfig-r2308-20261216    gcc-9.5.0  sparse
x86_64       randconfig-r2311-20261217    gcc-12.5.0 sparse
x86_64                        rhel-9.4    clang-23
x86_64                    rhel-9.4-bpf    clang-23
x86_64                   rhel-9.4-func    clang-23
x86_64             rhel-9.4-kselftests    clang-23
x86_64                  rhel-9.4-kunit    clang-23
x86_64                    rhel-9.4-ltp    clang-23
x86_64                   rhel-9.4-rust    clang-23
xtensa                    alldefconfig    clang-24
xtensa           audio_kc705_defconfig    clang-19
xtensa           audio_kc705_defconfig    gcc-16.2.0
xtensa         generic_kc705_defconfig    gcc-16.2.0
xtensa                   iss_defconfig    clang-24
xtensa        randconfig-2000-20261216    gcc-12.5.0
xtensa        randconfig-2000-20261217    gcc-13.5.0
xtensa        randconfig-2000-20261218    gcc-16.2.0
xtensa        randconfig-2001-20261216    gcc-12.5.0
xtensa        randconfig-2001-20261217    gcc-13.5.0
xtensa        randconfig-2001-20261218    gcc-16.2.0
xtensa        randconfig-2002-20261216    clang-24
xtensa        randconfig-2002-20261217    gcc-14
xtensa        randconfig-2002-20261218    clang-17
xtensa        randconfig-2003-20261216    clang-24
xtensa        randconfig-2003-20261217    gcc-14
xtensa        randconfig-2003-20261218    clang-17
xtensa        randconfig-2200-20261216    gcc-16.2.0 smatch
xtensa        randconfig-2200-20261217    gcc-13.5.0 smatch
xtensa        randconfig-2200-20261218    gcc-8.5.0  smatch
xtensa       randconfig-r2102-20261216    gcc-8.5.0  cocci
xtensa       randconfig-r2104-20261218    gcc-13.5.0 cocci
xtensa       randconfig-r2106-20261216    gcc-8.5.0  cocci
xtensa       randconfig-r2108-20261216    clang-23   cocci
xtensa       randconfig-r2108-20261217    clang-22   cocci
xtensa       randconfig-r2111-20261217    gcc-16.2.0 cocci
xtensa       randconfig-r2111-20261218    gcc-8.5.0  cocci
xtensa       randconfig-r2301-20261216    gcc-14     sparse
xtensa       randconfig-r2304-20261217    clang-20   sparse
xtensa       randconfig-r2305-20261216    gcc-14     sparse
xtensa       randconfig-r2308-20261217    gcc-8.5.0  sparse
xtensa             smp_lx200_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
