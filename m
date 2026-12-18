Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575245;
	b=dRWaUCDRd7ABTkhuclN7A6fM5z0NoTXtQOfgeq1ILderU1pE3hO+j1MxwFIIcE5aP/j4
	 0r0wJf+xMBrorTAP0ax1uFq4a3NZlPeNMGWfJ3XjBcKJQ4K49OsXJrKnqEWFqZ5W4f/B3
	 jLPJGbFXcBvlAwcie431nV5swoGGuwBcYjJjtFsCi7QJRizaxjmw70dO67ljIvcEIWvxU
	 vpUOBiKvzHWyhMqsqnwceBt2Ohl4N5Pc5j8jfe83HXJDI3Iiq2ol/QmDIidD+1xDe9T30
	 pDhIv7BawJHKpdysWGLkFn63ddP5d0ppGd8CsRyqa92CRWhNObQDLqCokt6e2rSlQ4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575245;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=o4pEx9TXT3uempcnE6Z1qykUWy/4K3qb6hRntywlAkk=;
	b=r7UHl+gN0C2JMR+OTLPjIybezK1GkO3pJKmXl58NsW+DQxLs9JCaaSH4g02t6zrNnQLP
	 Hw56w1JV4B91Y8NmvpEsOoHlCGbULyK8Pva9wAPA2yZBOZ/w5/vCugZzYqdO2CPK2dUNd
	 OTUe/nFMQtFGaBW8QtiApGnAfUF13LUQByMGO7IV+Sq3xx4c6Urpn/yZ7+ywzd3dkpKJV
	 vNEW4wqRiVAGbilnmAQzvOIhNktbenI4ITbJwPzLzwh9bRH7vFV9HucbLZ+2pqw7jCmEL
	 FpgV+6KNi6uQ712/ONIRd0EVmVWd9IIZij9rcXA808aFiii0BpiohP6IyIWYaX3Ai0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Ed/9YrmC";
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D8E5606A32C
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 06:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D8E5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ed/9YrmC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797575244; x=1829111244;
  h=date:from:to:cc:subject:message-id;
  bh=kBBQaMSOoGm1UTMiakfhlju3OR5tp6XPNThCUtbxryk=;
  b=Ed/9YrmC33aHQkAXyP8zv+9yqPz/96NUcQgmZopAry2eD8YpO2M/h8QM
   9j5TIh/7VRqcHHVhQQ32bxqd/kBzGFYO79KjNYSorqI2i4Fvx/pVTVXeF
   w0/buVTC2jH1N7iziSI3HQ72jiySpjp18VDxN/ZdaKdCySxiWwZ8qsLa1
   020IAMutLOGZaEY0LnKTjZowsr71LLKHoLcHi+SWntABc/1OKefO3serl
   CkWo2XMu4Qhzltep+cKeD/EdwpWUaPyVIUmMMT7vWUp27c7DE245QYqWk
   lG1jxJAUTVgO2AW+VUH2ybqMAGbn65NAaTUWTRfA2WNj5gW0bfEDp6byw
   A==;
X-CSE-ConnectionGUID: 91nds8ERTyOHkdL8jAQTYw==
X-CSE-MsgGUID: gxYUCpYVTzeBM1r+e1g32Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="183119"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="183119"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 22:27:23 -0800
X-CSE-ConnectionGUID: H5QEMXwmQYGL/ImItSLRPg==
X-CSE-MsgGUID: O7gM7OCeRRuGzwvEv00RFA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18185493"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa007.fm.intel.com with ESMTP; 17 Dec 2026 22:27:21 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeRR0-00000000Pgd-45i6;
	Fri, 18 Dec 2026 06:27:18 +0000
Date: Fri, 18 Dec 2026 14:26:56 +0800
From: kernel test robot <lkp@intel.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org
Subject: [pci:controller:rzg3s-host] BUILD SUCCESS
 0b51a490695bb71b31d7cf09d33023e056a06bdf
Message-ID: <20261218142656.GdqCVvtu-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git controller/rzg3s-host
branch HEAD: 0b51a490695bb71b31d7cf09d33023e056a06bdf  PCI: rzg3s-host: Drop read-modify-write approach for the R/W1C registers

elapsed time: 1717m

configs tested: 741
configs skipped: 13

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     alldefconfig    clang-17
alpha                     allyesconfig    gcc-16.2.0
alpha                        defconfig    gcc-16.2.0
alpha         randconfig-2000-20261217    gcc-8.5.0
alpha         randconfig-2000-20261218    gcc-16.2.0
alpha         randconfig-2001-20261217    gcc-8.5.0
alpha         randconfig-2001-20261218    gcc-16.2.0
alpha         randconfig-2200-20261217    gcc-15.3.0 smatch
alpha         randconfig-2200-20261218    gcc-12.5.0 smatch
alpha        randconfig-r2101-20261217    gcc-16.2.0 cocci
alpha        randconfig-r2104-20261217    clang-23   cocci
alpha        randconfig-r2106-20261217    gcc-11.5.0 cocci
alpha        randconfig-r2108-20261217    gcc-8.5.0  cocci
alpha        randconfig-r2110-20261217    clang-22   cocci
alpha        randconfig-r2110-20261217    gcc-10.5.0 cocci
alpha        randconfig-r2300-20261217    clang-17   sparse
alpha        randconfig-r2302-20261217    clang-23   sparse
alpha        randconfig-r2302-20261217    gcc-10.5.0 sparse
alpha        randconfig-r2303-20261217    clang-20   sparse
alpha        randconfig-r2311-20261217    gcc-8.5.0  sparse
arc                       allmodconfig    clang-24
arc                       allyesconfig    clang-24
arc                          defconfig    gcc-16.2.0
arc           randconfig-2000-20261217    gcc-11.5.0
arc           randconfig-2000-20261218    gcc-8.5.0
arc           randconfig-2001-20261217    gcc-11.5.0
arc           randconfig-2001-20261218    gcc-8.5.0
arc           randconfig-2002-20261217    gcc-11.5.0
arc           randconfig-2002-20261218    gcc-8.5.0
arc           randconfig-2003-20261217    gcc-11.5.0
arc           randconfig-2003-20261218    gcc-8.5.0
arc           randconfig-2004-20261217    gcc-11.5.0
arc           randconfig-2004-20261218    gcc-8.5.0
arc           randconfig-2005-20261217    gcc-11.5.0
arc           randconfig-2005-20261218    gcc-8.5.0
arc           randconfig-2006-20261217    clang-24
arc           randconfig-2006-20261218    clang-24
arc           randconfig-2007-20261217    clang-24
arc           randconfig-2007-20261218    clang-24
arc           randconfig-2200-20261217    gcc-8.5.0  smatch
arc           randconfig-2200-20261218    gcc-12.5.0 smatch
arc          randconfig-r2100-20261217    gcc-16.2.0 cocci
arc          randconfig-r2100-20261218    gcc-13.5.0 cocci
arc          randconfig-r2101-20261217    gcc-10.5.0 cocci
arc          randconfig-r2104-20261217    gcc-8.5.0  cocci
arc          randconfig-r2107-20261217    gcc-8.5.0  cocci
arc          randconfig-r2108-20261217    gcc-10.5.0 cocci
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
arc             vdk_hs38_smp_defconfig    gcc-16.2.0
arm                       allyesconfig    clang-24
arm                aspeed_g5_defconfig    clang-17
arm                 clps711x_defconfig    clang-19
arm                          defconfig    gcc-16.2.0
arm                   ep93xx_defconfig    clang-24
arm                     hisi_defconfig    clang-24
arm                imx_v6_v7_defconfig    clang-19
arm               integrator_defconfig    clang-24
arm                 keystone_defconfig    gcc-16.2.0
arm                  lpc32xx_defconfig    clang-17
arm                 mvebu_v7_defconfig    clang-24
arm                  nhk8815_defconfig    clang-24
arm                   pxa910_defconfig    gcc-16.2.0
arm                      pxa_defconfig    gcc-16.2.0
arm           randconfig-2000-20261217    clang-17
arm           randconfig-2000-20261218    clang-18
arm           randconfig-2001-20261217    clang-17
arm           randconfig-2001-20261218    clang-18
arm           randconfig-2002-20261217    clang-17
arm           randconfig-2002-20261218    clang-18
arm           randconfig-2003-20261217    clang-24
arm           randconfig-2003-20261218    clang-24
arm           randconfig-2004-20261217    clang-24
arm           randconfig-2004-20261218    clang-24
arm           randconfig-2005-20261217    clang-24
arm           randconfig-2005-20261218    clang-24
arm           randconfig-2006-20261217    clang-24
arm           randconfig-2006-20261218    clang-24
arm           randconfig-2200-20261217    gcc-13.5.0 smatch
arm           randconfig-2200-20261218    gcc-10.5.0 smatch
arm          randconfig-r2100-20261217    gcc-10.5.0 cocci
arm          randconfig-r2100-20261218    clang-24   cocci
arm          randconfig-r2101-20261217    clang-23   cocci
arm          randconfig-r2101-20261217    clang-24   cocci
arm          randconfig-r2103-20261217    clang-24   cocci
arm          randconfig-r2105-20261217    gcc-10.5.0 cocci
arm          randconfig-r2105-20261217    gcc-16.2.0 cocci
arm          randconfig-r2107-20261217    clang-22   cocci
arm          randconfig-r2301-20261218    gcc-13.5.0 sparse
arm          randconfig-r2310-20261217    gcc-10.5.0 sparse
arm          randconfig-r2310-20261218    gcc-11.5.0 sparse
arm                    u8500_defconfig    clang-17
arm                 vexpress_defconfig    clang-24
arm                  wpcm450_defconfig    clang-24
arm64                     allmodconfig    clang-24
arm64                        defconfig    gcc-16.2.0
arm64         randconfig-2000-20261217    clang-17
arm64         randconfig-2000-20261218    clang-18
arm64         randconfig-2001-20261217    clang-17
arm64         randconfig-2001-20261218    clang-18
arm64         randconfig-2002-20261217    clang-17
arm64         randconfig-2002-20261218    clang-18
arm64         randconfig-2003-20261217    gcc-16.2.0
arm64         randconfig-2003-20261218    gcc-16.2.0
arm64         randconfig-2004-20261217    gcc-16.2.0
arm64         randconfig-2004-20261218    gcc-16.2.0
arm64         randconfig-2005-20261217    gcc-16.2.0
arm64         randconfig-2005-20261218    gcc-16.2.0
arm64         randconfig-2006-20261217    gcc-16.2.0
arm64         randconfig-2006-20261218    gcc-16.2.0
arm64         randconfig-2200-20261217    gcc-12.5.0 smatch
arm64         randconfig-2200-20261218    gcc-11.5.0 smatch
arm64        randconfig-r2102-20261217    clang-24   cocci
arm64        randconfig-r2103-20261217    clang-17   cocci
arm64        randconfig-r2103-20261217    gcc-8.5.0  cocci
arm64        randconfig-r2106-20261217    gcc-14.4.0 cocci
arm64        randconfig-r2107-20261217    clang-17   cocci
arm64        randconfig-r2108-20261217    gcc-11.5.0 cocci
arm64        randconfig-r2109-20261217    clang-17   cocci
arm64        randconfig-r2109-20261218    gcc-8.5.0  cocci
arm64        randconfig-r2111-20261218    gcc-8.5.0  cocci
arm64        randconfig-r2300-20261217    clang-20   sparse
arm64        randconfig-r2301-20261217    clang-23   sparse
arm64        randconfig-r2303-20261217    clang-17   sparse
arm64        randconfig-r2303-20261218    gcc-13.5.0 sparse
arm64        randconfig-r2307-20261217    gcc-8.5.0  sparse
arm64        randconfig-r2308-20261218    gcc-16.2.0 sparse
arm64        randconfig-r2309-20261218    gcc-11.5.0 sparse
arm64        randconfig-r2310-20261218    gcc-16.2.0 sparse
csky                      allmodconfig    gcc-16.2.0
csky                         defconfig    clang-19
csky                         defconfig    gcc-16.2.0
csky          randconfig-2000-20261217    gcc-13.5.0
csky          randconfig-2000-20261218    gcc-16.2.0
csky          randconfig-2001-20261217    gcc-13.5.0
csky          randconfig-2001-20261218    gcc-16.2.0
csky          randconfig-2002-20261217    gcc-16.2.0
csky          randconfig-2002-20261218    gcc-16.2.0
csky          randconfig-2003-20261217    gcc-16.2.0
csky          randconfig-2003-20261218    gcc-16.2.0
csky          randconfig-2200-20261217    gcc-11.5.0 smatch
csky          randconfig-2200-20261218    gcc-16.2.0 smatch
csky         randconfig-r2101-20261217    clang-17   cocci
csky         randconfig-r2103-20261217    gcc-16.2.0 cocci
csky         randconfig-r2103-20261218    clang-24   cocci
csky         randconfig-r2104-20261217    gcc-16.2.0 cocci
csky         randconfig-r2107-20261217    gcc-16.2.0 cocci
csky         randconfig-r2108-20261217    clang-23   cocci
csky         randconfig-r2110-20261217    clang-17   cocci
csky         randconfig-r2307-20261217    gcc-12.5.0 sparse
csky         randconfig-r2307-20261217    gcc-16.2.0 sparse
csky         randconfig-r2307-20261218    gcc-11.5.0 sparse
csky         randconfig-r2307-20261218    gcc-16.2.0 sparse
hexagon                   allmodconfig    gcc-16.2.0
hexagon                      defconfig    gcc-16.2.0
hexagon       randconfig-2000-20261217    gcc-13.5.0
hexagon       randconfig-2000-20261218    gcc-16.2.0
hexagon       randconfig-2001-20261217    gcc-13.5.0
hexagon       randconfig-2001-20261218    gcc-16.2.0
hexagon       randconfig-2002-20261217    clang-24
hexagon       randconfig-2002-20261218    clang-24
hexagon       randconfig-2003-20261217    clang-24
hexagon       randconfig-2003-20261218    clang-24
hexagon       randconfig-2200-20261217    clang-24   smatch
hexagon       randconfig-2200-20261218    clang-24   smatch
hexagon      randconfig-r2102-20261217    gcc-10.5.0 cocci
hexagon      randconfig-r2105-20261217    gcc-8.5.0  cocci
hexagon      randconfig-r2106-20261217    gcc-10.5.0 cocci
hexagon      randconfig-r2107-20261217    gcc-14.4.0 cocci
hexagon      randconfig-r2107-20261217    gcc-8.5.0  cocci
hexagon      randconfig-r2109-20261217    clang-23   cocci
hexagon      randconfig-r2109-20261217    gcc-14.4.0 cocci
hexagon      randconfig-r2109-20261217    gcc-8.5.0  cocci
hexagon      randconfig-r2301-20261217    clang-20   sparse
hexagon      randconfig-r2309-20261217    gcc-10.5.0 sparse
i386                         defconfig    gcc-16.2.0
i386          randconfig-1000-20261217    gcc-14
i386          randconfig-1001-20261217    gcc-14
i386          randconfig-1002-20261217    gcc-14
i386          randconfig-1003-20261217    gcc-14
i386          randconfig-2000-20261217    gcc-14
i386          randconfig-2000-20261218    clang-23
i386          randconfig-2001-20261217    gcc-14
i386          randconfig-2001-20261218    clang-23
i386          randconfig-2002-20261217    gcc-14
i386          randconfig-2002-20261218    clang-23
i386          randconfig-2003-20261217    gcc-14
i386          randconfig-2003-20261218    clang-23
i386          randconfig-2004-20261217    gcc-14
i386          randconfig-2004-20261218    clang-23
i386          randconfig-2005-20261217    gcc-14
i386          randconfig-2005-20261218    clang-23
i386          randconfig-2006-20261217    gcc-14
i386          randconfig-2006-20261218    gcc-14
i386          randconfig-2007-20261217    gcc-14
i386          randconfig-2007-20261218    gcc-14
i386          randconfig-2008-20261217    gcc-14
i386          randconfig-2008-20261218    gcc-14
i386          randconfig-2009-20261217    gcc-14
i386          randconfig-2009-20261218    gcc-14
i386          randconfig-2010-20261217    gcc-14
i386          randconfig-2010-20261218    gcc-14
i386          randconfig-2011-20261217    gcc-14
i386          randconfig-2011-20261218    gcc-14
i386          randconfig-2012-20261217    gcc-14
i386          randconfig-2012-20261218    gcc-14
i386          randconfig-2100-20261217    gcc-14     cocci
i386          randconfig-2100-20261218    clang-23   cocci
i386          randconfig-2101-20261217    gcc-14     cocci
i386          randconfig-2101-20261218    clang-23   cocci
i386          randconfig-2102-20261217    gcc-14     cocci
i386          randconfig-2102-20261218    clang-23   cocci
i386          randconfig-2103-20261217    gcc-14     cocci
i386          randconfig-2103-20261218    clang-23   cocci
i386          randconfig-2104-20261217    gcc-14     cocci
i386          randconfig-2104-20261218    clang-23   cocci
i386          randconfig-2105-20261217    gcc-14     cocci
i386          randconfig-2105-20261218    clang-23   cocci
i386          randconfig-2200-20261217    gcc-14     smatch
i386          randconfig-2200-20261218    gcc-14     smatch
i386          randconfig-2300-20261217    gcc-14     sparse
i386          randconfig-2301-20261217    gcc-14     sparse
i386          randconfig-2302-20261217    gcc-14     sparse
i386         randconfig-r2101-20261217    clang-24   cocci
i386         randconfig-r2102-20261217    gcc-16.2.0 cocci
i386         randconfig-r2104-20261217    clang-24   cocci
i386         randconfig-r2106-20261218    gcc-8.5.0  cocci
i386         randconfig-r2107-20261217    clang-23   cocci
i386         randconfig-r2111-20261217    gcc-14.4.0 cocci
i386         randconfig-r2303-20261217    gcc-10.5.0 sparse
i386         randconfig-r2310-20261217    gcc-8.5.0  sparse
loongarch                 allmodconfig    clang-24
loongarch                    defconfig    clang-22
loongarch     randconfig-2000-20261217    gcc-8.5.0
loongarch     randconfig-2000-20261218    gcc-12.5.0
loongarch     randconfig-2001-20261217    gcc-8.5.0
loongarch     randconfig-2001-20261218    gcc-12.5.0
loongarch     randconfig-2002-20261217    clang-24
loongarch     randconfig-2002-20261218    clang-24
loongarch     randconfig-2003-20261217    clang-24
loongarch     randconfig-2003-20261218    clang-24
loongarch     randconfig-2200-20261217    gcc-16.2.0 smatch
loongarch     randconfig-2200-20261218    gcc-16.2.0 smatch
loongarch    randconfig-r2100-20261217    clang-24   cocci
loongarch    randconfig-r2100-20261217    gcc-16.2.0 cocci
loongarch    randconfig-r2103-20261218    gcc-13.5.0 cocci
loongarch    randconfig-r2104-20261218    clang-24   cocci
loongarch    randconfig-r2107-20261217    gcc-10.5.0 cocci
loongarch    randconfig-r2107-20261218    gcc-8.5.0  cocci
loongarch    randconfig-r2108-20261217    clang-23   cocci
loongarch    randconfig-r2108-20261217    gcc-16.2.0 cocci
loongarch    randconfig-r2108-20261217    gcc-8.5.0  cocci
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
m68k                 mvme147_defconfig    gcc-16.2.0
m68k          randconfig-2000-20261217    gcc-8.5.0
m68k          randconfig-2000-20261218    gcc-16.2.0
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
m68k         randconfig-r2300-20261217    clang-23   sparse
m68k         randconfig-r2302-20261217    gcc-16.2.0 sparse
m68k         randconfig-r2304-20261217    clang-23   sparse
m68k         randconfig-r2304-20261217    gcc-10.5.0 sparse
m68k         randconfig-r2311-20261218    gcc-11.5.0 sparse
m68k                    virt_defconfig    clang-17
microblaze                allyesconfig    gcc-16.2.0
microblaze                   defconfig    clang-22
microblaze    randconfig-2000-20261217    gcc-8.5.0
microblaze    randconfig-2000-20261218    gcc-16.2.0
microblaze    randconfig-2001-20261217    gcc-8.5.0
microblaze    randconfig-2001-20261218    gcc-16.2.0
microblaze    randconfig-2200-20261217    gcc-15.3.0 smatch
microblaze   randconfig-r2103-20261217    gcc-16.2.0 cocci
microblaze   randconfig-r2104-20261217    clang-24   cocci
microblaze   randconfig-r2104-20261217    gcc-8.5.0  cocci
microblaze   randconfig-r2108-20261218    gcc-8.5.0  cocci
microblaze   randconfig-r2111-20261217    gcc-13.5.0 cocci
microblaze   randconfig-r2300-20261217    clang-24   sparse
microblaze   randconfig-r2304-20261218    gcc-13.5.0 sparse
mips                      allmodconfig    gcc-16.2.0
mips                      allyesconfig    gcc-16.2.0
mips                  cobalt_defconfig    clang-24
mips              cu1830-neo_defconfig    clang-17
mips                    gcw0_defconfig    clang-24
mips                    ip22_defconfig    clang-19
mips                    ip22_defconfig    gcc-16.2.0
mips                    ip27_defconfig    gcc-16.2.0
mips                    ip32_defconfig    gcc-16.2.0
mips                lemote2f_defconfig    clang-19
mips               loongson3_defconfig    gcc-16.2.0
mips          randconfig-2000-20261217    gcc-9.5.0
mips          randconfig-2000-20261218    clang-24
mips          randconfig-2001-20261217    gcc-9.5.0
mips          randconfig-2001-20261218    clang-24
mips          randconfig-2002-20261217    gcc-9.5.0
mips          randconfig-2002-20261218    clang-24
mips          randconfig-2200-20261217    clang-24   smatch
mips          randconfig-2200-20261218    clang-21   smatch
mips         randconfig-r2100-20261217    clang-17   cocci
mips         randconfig-r2100-20261217    gcc-8.5.0  cocci
mips         randconfig-r2104-20261217    clang-24   cocci
mips         randconfig-r2110-20261217    gcc-14.4.0 cocci
mips         randconfig-r2111-20261217    gcc-8.5.0  cocci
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
nios2                     allmodconfig    clang-24
nios2                      allnoconfig    clang-19
nios2                        defconfig    clang-22
nios2         randconfig-2000-20261217    gcc-8.5.0
nios2         randconfig-2000-20261218    gcc-12.5.0
nios2         randconfig-2001-20261217    gcc-8.5.0
nios2         randconfig-2001-20261218    gcc-12.5.0
nios2         randconfig-2002-20261217    clang-24
nios2         randconfig-2002-20261218    clang-24
nios2         randconfig-2003-20261217    clang-24
nios2         randconfig-2003-20261218    clang-24
nios2         randconfig-2200-20261217    gcc-8.5.0  smatch
nios2         randconfig-2200-20261218    gcc-8.5.0  smatch
nios2        randconfig-r2102-20261218    clang-24   cocci
nios2        randconfig-r2102-20261218    gcc-13.5.0 cocci
nios2        randconfig-r2104-20261217    clang-17   cocci
nios2        randconfig-r2105-20261217    gcc-16.2.0 cocci
nios2        randconfig-r2301-20261218    gcc-13.5.0 sparse
nios2        randconfig-r2303-20261218    gcc-13.5.0 sparse
nios2        randconfig-r2304-20261217    clang-19   sparse
nios2        randconfig-r2305-20261217    clang-17   sparse
nios2        randconfig-r2305-20261217    clang-23   sparse
nios2        randconfig-r2307-20261217    gcc-10.5.0 sparse
openrisc                  allmodconfig    clang-24
openrisc                   allnoconfig    clang-19
openrisc                     defconfig    gcc-16.2.0
openrisc             or1ksim_defconfig    gcc-16.2.0
openrisc      randconfig-2000-20261217    gcc-9.5.0
openrisc      randconfig-2000-20261218    clang-24
openrisc      randconfig-2001-20261217    gcc-9.5.0
openrisc      randconfig-2001-20261218    clang-24
openrisc      randconfig-2002-20261217    gcc-9.5.0
openrisc      randconfig-2002-20261218    clang-24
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
openrisc     randconfig-r2306-20261217    gcc-8.5.0  sparse
openrisc     randconfig-r2309-20261217    gcc-12.5.0 sparse
parisc                    allmodconfig    gcc-16.2.0
parisc                     allnoconfig    clang-19
parisc                    allyesconfig    clang-24
parisc                       defconfig    gcc-16.2.0
parisc        randconfig-2000-20261217    gcc-8.5.0
parisc        randconfig-2000-20261218    gcc-12.5.0
parisc        randconfig-2001-20261217    gcc-8.5.0
parisc        randconfig-2001-20261218    gcc-12.5.0
parisc        randconfig-2002-20261217    clang-24
parisc        randconfig-2002-20261218    clang-18
parisc        randconfig-2003-20261217    clang-24
parisc        randconfig-2003-20261218    clang-18
parisc        randconfig-2200-20261217    gcc-13.5.0 smatch
parisc        randconfig-2200-20261218    gcc-8.5.0  smatch
parisc       randconfig-r2100-20261217    clang-23   cocci
parisc       randconfig-r2100-20261217    gcc-8.5.0  cocci
parisc       randconfig-r2102-20261217    gcc-16.2.0 cocci
parisc       randconfig-r2103-20261217    gcc-10.5.0 cocci
parisc       randconfig-r2106-20261217    clang-22   cocci
parisc       randconfig-r2110-20261217    gcc-11.5.0 cocci
parisc       randconfig-r2111-20261217    gcc-14.4.0 cocci
parisc       randconfig-r2304-20261217    clang-24   sparse
parisc       randconfig-r2308-20261217    gcc-10.5.0 sparse
parisc       randconfig-r2309-20261217    gcc-16.2.0 sparse
parisc64                  alldefconfig    gcc-16.2.0
parisc64                     defconfig    clang-22
powerpc              akebono_defconfig    clang-17
powerpc                   allmodconfig    gcc-16.2.0
powerpc                    allnoconfig    clang-19
powerpc               cm5200_defconfig    clang-17
powerpc                 fsp2_defconfig    clang-24
powerpc             gamecube_defconfig    gcc-16.2.0
powerpc              kmeter1_defconfig    gcc-16.2.0
powerpc          mpc836x_rdk_defconfig    clang-24
powerpc           mpc885_ads_defconfig    clang-17
powerpc           mpc885_ads_defconfig    clang-24
powerpc             mvme5100_defconfig    gcc-16.2.0
powerpc              powernv_defconfig    clang-24
powerpc               ppc64e_defconfig    gcc-16.2.0
powerpc               ppc6xx_defconfig    clang-24
powerpc       randconfig-2000-20261217    clang-17
powerpc       randconfig-2000-20261218    gcc-8.5.0
powerpc       randconfig-2001-20261217    clang-17
powerpc       randconfig-2001-20261218    gcc-8.5.0
powerpc       randconfig-2002-20261217    clang-17
powerpc       randconfig-2002-20261218    gcc-8.5.0
powerpc       randconfig-2003-20261217    clang-24
powerpc       randconfig-2003-20261218    clang-18
powerpc       randconfig-2004-20261217    clang-24
powerpc       randconfig-2004-20261218    clang-18
powerpc       randconfig-2200-20261217    clang-21   smatch
powerpc       randconfig-2200-20261218    clang-24   smatch
powerpc      randconfig-r2100-20261217    gcc-16.2.0 cocci
powerpc      randconfig-r2102-20261217    gcc-16.2.0 cocci
powerpc      randconfig-r2102-20261217    gcc-8.5.0  cocci
powerpc      randconfig-r2103-20261217    clang-24   cocci
powerpc      randconfig-r2106-20261217    gcc-8.5.0  cocci
powerpc      randconfig-r2109-20261217    clang-22   cocci
powerpc      randconfig-r2109-20261217    gcc-11.5.0 cocci
powerpc      randconfig-r2110-20261217    gcc-16.2.0 cocci
powerpc      randconfig-r2111-20261217    clang-22   cocci
powerpc      randconfig-r2300-20261217    gcc-10.5.0 sparse
powerpc      randconfig-r2306-20261218    gcc-11.5.0 sparse
powerpc      randconfig-r2308-20261217    gcc-12.5.0 sparse
powerpc      randconfig-r2309-20261218    gcc-16.2.0 sparse
powerpc      randconfig-r2310-20261217    gcc-12.5.0 sparse
powerpc              stx_gp3_defconfig    clang-17
powerpc                 warp_defconfig    clang-24
powerpc64     randconfig-2000-20261217    clang-17
powerpc64     randconfig-2000-20261218    gcc-8.5.0
powerpc64     randconfig-2001-20261217    clang-17
powerpc64     randconfig-2001-20261218    gcc-8.5.0
powerpc64     randconfig-2002-20261217    clang-17
powerpc64     randconfig-2002-20261218    gcc-8.5.0
powerpc64     randconfig-2003-20261217    clang-24
powerpc64     randconfig-2003-20261218    clang-18
powerpc64     randconfig-2004-20261217    clang-24
powerpc64     randconfig-2004-20261218    clang-18
powerpc64     randconfig-2200-20261217    clang-17   smatch
powerpc64     randconfig-2200-20261218    gcc-8.5.0  smatch
powerpc64    randconfig-r2102-20261217    gcc-8.5.0  cocci
powerpc64    randconfig-r2103-20261217    clang-24   cocci
powerpc64    randconfig-r2104-20261217    gcc-16.2.0 cocci
powerpc64    randconfig-r2105-20261217    clang-17   cocci
powerpc64    randconfig-r2106-20261217    clang-17   cocci
powerpc64    randconfig-r2106-20261217    gcc-8.5.0  cocci
powerpc64    randconfig-r2106-20261218    gcc-8.5.0  cocci
powerpc64    randconfig-r2109-20261217    gcc-13.5.0 cocci
powerpc64    randconfig-r2110-20261217    gcc-8.5.0  cocci
powerpc64    randconfig-r2305-20261217    gcc-16.2.0 sparse
powerpc64    randconfig-r2305-20261218    gcc-13.5.0 sparse
powerpc64    randconfig-r2308-20261217    gcc-16.2.0 sparse
powerpc64    randconfig-r2308-20261217    gcc-8.5.0  sparse
powerpc64    randconfig-r2309-20261217    gcc-8.5.0  sparse
powerpc64    randconfig-r2311-20261217    gcc-10.5.0 sparse
riscv                     allmodconfig    clang-24
riscv                      allnoconfig    clang-19
riscv                     allyesconfig    clang-24
riscv                        defconfig    clang-17
riscv                        defconfig    gcc-16.2.0
riscv             nommu_k210_defconfig    clang-19
riscv         randconfig-2000-20261217    gcc-8.5.0
riscv         randconfig-2000-20261218    clang-17
riscv         randconfig-2001-20261217    gcc-8.5.0
riscv         randconfig-2001-20261218    clang-17
riscv         randconfig-2002-20261217    gcc-8.5.0
riscv         randconfig-2002-20261218    clang-17
riscv         randconfig-2003-20261217    gcc-8.5.0
riscv         randconfig-2003-20261218    clang-17
riscv         randconfig-2004-20261217    gcc-8.5.0
riscv         randconfig-2004-20261218    clang-17
riscv         randconfig-2005-20261217    gcc-8.5.0
riscv         randconfig-2005-20261218    clang-17
riscv         randconfig-2006-20261217    clang-21
riscv         randconfig-2006-20261218    gcc-9.5.0
riscv         randconfig-2007-20261217    clang-21
riscv         randconfig-2007-20261218    gcc-9.5.0
riscv         randconfig-2200-20261217    clang-21   smatch
riscv         randconfig-2200-20261218    clang-17   smatch
riscv        randconfig-r2107-20261217    gcc-14.4.0 cocci
riscv        randconfig-r2107-20261218    gcc-8.5.0  cocci
riscv        randconfig-r2109-20261217    gcc-16.2.0 cocci
riscv        randconfig-r2111-20261217    clang-23   cocci
riscv        randconfig-r2300-20261218    gcc-13.5.0 sparse
riscv        randconfig-r2302-20261218    gcc-13.5.0 sparse
riscv        randconfig-r2304-20261217    clang-17   sparse
s390                      allmodconfig    clang-24
s390                       allnoconfig    clang-19
s390                      allyesconfig    gcc-16.2.0
s390                         defconfig    gcc-16.2.0
s390          randconfig-2000-20261217    gcc-8.5.0
s390          randconfig-2000-20261218    clang-24
s390          randconfig-2001-20261217    gcc-8.5.0
s390          randconfig-2001-20261218    clang-24
s390          randconfig-2002-20261217    gcc-8.5.0
s390          randconfig-2002-20261218    clang-24
s390          randconfig-2003-20261217    gcc-8.5.0
s390          randconfig-2003-20261218    clang-24
s390          randconfig-2004-20261217    gcc-8.5.0
s390          randconfig-2004-20261218    clang-24
s390          randconfig-2005-20261217    gcc-8.5.0
s390          randconfig-2005-20261218    clang-24
s390          randconfig-2006-20261217    clang-21
s390          randconfig-2006-20261218    gcc-9.5.0
s390          randconfig-2007-20261217    clang-21
s390          randconfig-2007-20261218    gcc-9.5.0
s390          randconfig-2200-20261217    gcc-10.5.0 smatch
s390          randconfig-2200-20261218    clang-17   smatch
s390         randconfig-r2102-20261217    clang-23   cocci
s390         randconfig-r2105-20261217    clang-24   cocci
s390         randconfig-r2111-20261217    gcc-10.5.0 cocci
s390         randconfig-r2111-20261217    gcc-8.5.0  cocci
s390         randconfig-r2303-20261217    clang-24   sparse
s390         randconfig-r2304-20261218    gcc-13.5.0 sparse
s390         randconfig-r2311-20261217    gcc-16.2.0 sparse
sh                        allmodconfig    gcc-16.2.0
sh                         allnoconfig    clang-19
sh                        allyesconfig    clang-24
sh                  ap325rxa_defconfig    clang-24
sh                           defconfig    gcc-14
sh                 dreamcast_defconfig    clang-24
sh          kfr2r09-romimage_defconfig    gcc-16.2.0
sh                   kfr2r09_defconfig    gcc-16.2.0
sh                     migor_defconfig    clang-24
sh                   r7780mp_defconfig    clang-17
sh                   r7785rp_defconfig    gcc-16.2.0
sh            randconfig-2000-20261217    gcc-9.5.0
sh            randconfig-2000-20261218    gcc-10.5.0
sh            randconfig-2001-20261217    gcc-9.5.0
sh            randconfig-2001-20261218    gcc-10.5.0
sh            randconfig-2002-20261217    gcc-9.5.0
sh            randconfig-2002-20261218    gcc-10.5.0
sh            randconfig-2003-20261217    gcc-9.5.0
sh            randconfig-2003-20261218    gcc-10.5.0
sh            randconfig-2004-20261217    gcc-9.5.0
sh            randconfig-2004-20261218    gcc-10.5.0
sh            randconfig-2005-20261217    gcc-9.5.0
sh            randconfig-2005-20261218    gcc-10.5.0
sh            randconfig-2006-20261217    clang-21
sh            randconfig-2006-20261218    gcc-9.5.0
sh            randconfig-2007-20261217    clang-21
sh            randconfig-2007-20261218    gcc-9.5.0
sh            randconfig-2200-20261217    gcc-16.2.0 smatch
sh            randconfig-2200-20261218    gcc-16.2.0 smatch
sh           randconfig-r2100-20261217    clang-24   cocci
sh           randconfig-r2102-20261217    clang-24   cocci
sh           randconfig-r2105-20261218    clang-24   cocci
sh           randconfig-r2106-20261217    clang-23   cocci
sh           randconfig-r2110-20261218    gcc-8.5.0  cocci
sh           randconfig-r2306-20261217    gcc-16.2.0 sparse
sh           randconfig-r2308-20261217    gcc-13     sparse
sh                   rsk7201_defconfig    gcc-16.2.0
sh                    se7780_defconfig    gcc-16.2.0
sh            sh7770_generic_defconfig    gcc-16.2.0
sparc                      allnoconfig    clang-19
sparc                        defconfig    gcc-16.2.0
sparc         randconfig-2000-20261217    clang-24
sparc         randconfig-2000-20261218    clang-22
sparc         randconfig-2001-20261217    clang-24
sparc         randconfig-2001-20261218    clang-22
sparc         randconfig-2002-20261217    gcc-14
sparc         randconfig-2002-20261218    clang-17
sparc         randconfig-2003-20261217    gcc-14
sparc         randconfig-2003-20261218    clang-17
sparc         randconfig-2200-20261217    gcc-11.5.0 smatch
sparc         randconfig-2200-20261218    gcc-8.5.0  smatch
sparc        randconfig-r2101-20261218    gcc-13.5.0 cocci
sparc        randconfig-r2103-20261217    clang-23   cocci
sparc        randconfig-r2107-20261217    gcc-13.5.0 cocci
sparc        randconfig-r2108-20261217    gcc-14.4.0 cocci
sparc        randconfig-r2108-20261218    gcc-8.5.0  cocci
sparc        randconfig-r2110-20261217    gcc-14.4.0 cocci
sparc        randconfig-r2300-20261217    clang-19   sparse
sparc        randconfig-r2300-20261218    gcc-13.5.0 sparse
sparc        randconfig-r2303-20261217    clang-19   sparse
sparc        randconfig-r2310-20261217    gcc-13     sparse
sparc                sparc32_defconfig    clang-17
sparc                sparc64_defconfig    gcc-16.2.0
sparc64                   allmodconfig    clang-24
sparc64                      defconfig    gcc-14
sparc64       randconfig-2000-20261217    clang-24
sparc64       randconfig-2000-20261218    clang-22
sparc64       randconfig-2001-20261217    clang-24
sparc64       randconfig-2001-20261218    clang-22
sparc64       randconfig-2002-20261217    gcc-14
sparc64       randconfig-2002-20261218    clang-17
sparc64       randconfig-2003-20261217    gcc-14
sparc64       randconfig-2003-20261218    clang-17
sparc64       randconfig-2200-20261217    gcc-14.4.0 smatch
sparc64       randconfig-2200-20261218    gcc-8.5.0  smatch
sparc64      randconfig-r2105-20261217    gcc-16.2.0 cocci
sparc64      randconfig-r2105-20261217    gcc-8.5.0  cocci
sparc64      randconfig-r2106-20261217    clang-23   cocci
sparc64      randconfig-r2108-20261217    gcc-13.5.0 cocci
sparc64      randconfig-r2109-20261217    gcc-10.5.0 cocci
sparc64      randconfig-r2111-20261217    gcc-11.5.0 cocci
sparc64      randconfig-r2301-20261217    clang-24   sparse
sparc64      randconfig-r2301-20261217    gcc-10.5.0 sparse
sparc64      randconfig-r2302-20261217    clang-20   sparse
sparc64      randconfig-r2304-20261217    gcc-16.2.0 sparse
sparc64      randconfig-r2311-20261217    gcc-13     sparse
sparc64      randconfig-r2311-20261218    gcc-16.2.0 sparse
um                        allmodconfig    clang-24
um                         allnoconfig    clang-19
um                        allyesconfig    gcc-16.2.0
um                           defconfig    gcc-14
um                      i386_defconfig    gcc-14
um            randconfig-2000-20261217    clang-24
um            randconfig-2000-20261218    clang-22
um            randconfig-2001-20261217    clang-24
um            randconfig-2001-20261218    clang-22
um            randconfig-2002-20261217    gcc-14
um            randconfig-2002-20261218    clang-17
um            randconfig-2003-20261217    gcc-14
um            randconfig-2003-20261218    clang-17
um            randconfig-2200-20261217    gcc-14     smatch
um            randconfig-2200-20261218    clang-17   smatch
um           randconfig-r2100-20261217    clang-24   cocci
um           randconfig-r2101-20261217    gcc-16.2.0 cocci
um           randconfig-r2101-20261217    gcc-8.5.0  cocci
um           randconfig-r2102-20261217    clang-17   cocci
um           randconfig-r2104-20261217    gcc-10.5.0 cocci
um           randconfig-r2107-20261217    clang-23   cocci
um           randconfig-r2107-20261217    gcc-11.5.0 cocci
um           randconfig-r2109-20261217    clang-23   cocci
um           randconfig-r2110-20261217    clang-23   cocci
um           randconfig-r2110-20261217    gcc-8.5.0  cocci
um           randconfig-r2300-20261217    clang-24   sparse
um           randconfig-r2301-20261217    clang-24   sparse
um           randconfig-r2302-20261217    clang-24   sparse
um           randconfig-r2302-20261218    gcc-13.5.0 sparse
um           randconfig-r2305-20261217    clang-19   sparse
um           randconfig-r2309-20261217    gcc-13     sparse
um           randconfig-r2310-20261217    gcc-16.2.0 sparse
um                    x86_64_defconfig    gcc-14
x86_64                     allnoconfig    clang-19
x86_64                       defconfig    gcc-14
x86_64                           kexec    clang-23
x86_64        randconfig-1000-20261217    gcc-14
x86_64        randconfig-1001-20261217    gcc-14
x86_64        randconfig-1002-20261217    gcc-14
x86_64        randconfig-1003-20261217    gcc-14
x86_64        randconfig-2000-20261217    clang-23
x86_64        randconfig-2001-20261217    clang-23
x86_64        randconfig-2002-20261217    clang-23
x86_64        randconfig-2003-20261217    clang-23
x86_64        randconfig-2004-20261217    clang-23
x86_64        randconfig-2005-20261217    clang-23
x86_64        randconfig-2006-20261217    gcc-14
x86_64        randconfig-2006-20261218    gcc-14
x86_64        randconfig-2007-20261217    gcc-14
x86_64        randconfig-2007-20261218    gcc-14
x86_64        randconfig-2008-20261217    gcc-14
x86_64        randconfig-2008-20261218    gcc-14
x86_64        randconfig-2009-20261217    gcc-14
x86_64        randconfig-2009-20261218    gcc-14
x86_64        randconfig-2010-20261217    gcc-14
x86_64        randconfig-2010-20261218    gcc-14
x86_64        randconfig-2011-20261217    gcc-14
x86_64        randconfig-2011-20261218    gcc-14
x86_64        randconfig-2100-20261217    gcc-12     cocci
x86_64        randconfig-2100-20261218    clang-23   cocci
x86_64        randconfig-2101-20261217    gcc-12     cocci
x86_64        randconfig-2101-20261218    clang-23   cocci
x86_64        randconfig-2102-20261217    gcc-12     cocci
x86_64        randconfig-2102-20261218    clang-23   cocci
x86_64        randconfig-2103-20261217    gcc-12     cocci
x86_64        randconfig-2103-20261218    clang-23   cocci
x86_64        randconfig-2104-20261217    gcc-12     cocci
x86_64        randconfig-2104-20261218    clang-23   cocci
x86_64        randconfig-2105-20261217    gcc-12     cocci
x86_64        randconfig-2105-20261218    clang-23   cocci
x86_64        randconfig-2200-20261217    clang-23   smatch
x86_64        randconfig-2200-20261218    clang-23   smatch
x86_64        randconfig-2300-20261217    gcc-14     sparse
x86_64        randconfig-2301-20261217    gcc-14     sparse
x86_64        randconfig-2302-20261217    gcc-14     sparse
x86_64       randconfig-r2105-20261217    clang-23   cocci
x86_64       randconfig-r2108-20261217    gcc-14.4.0 cocci
x86_64       randconfig-r2111-20261217    clang-23   cocci
x86_64       randconfig-r2301-20261217    clang-19   sparse
x86_64       randconfig-r2303-20261217    clang-23   sparse
x86_64       randconfig-r2311-20261217    gcc-12.5.0 sparse
x86_64                        rhel-9.4    clang-23
x86_64                    rhel-9.4-bpf    clang-23
x86_64                   rhel-9.4-func    clang-23
x86_64             rhel-9.4-kselftests    clang-23
x86_64                  rhel-9.4-kunit    clang-23
x86_64                    rhel-9.4-ltp    clang-23
x86_64                   rhel-9.4-rust    clang-23
xtensa                     allnoconfig    clang-19
xtensa                    allyesconfig    clang-24
xtensa           audio_kc705_defconfig    clang-19
xtensa           audio_kc705_defconfig    gcc-16.2.0
xtensa         generic_kc705_defconfig    gcc-16.2.0
xtensa                   iss_defconfig    clang-24
xtensa        randconfig-2000-20261217    gcc-13.5.0
xtensa        randconfig-2000-20261218    gcc-16.2.0
xtensa        randconfig-2001-20261217    gcc-13.5.0
xtensa        randconfig-2001-20261218    gcc-16.2.0
xtensa        randconfig-2002-20261217    gcc-14
xtensa        randconfig-2002-20261218    clang-17
xtensa        randconfig-2003-20261217    gcc-14
xtensa        randconfig-2003-20261218    clang-17
xtensa        randconfig-2200-20261217    gcc-13.5.0 smatch
xtensa        randconfig-2200-20261218    gcc-8.5.0  smatch
xtensa       randconfig-r2104-20261218    gcc-13.5.0 cocci
xtensa       randconfig-r2108-20261217    clang-22   cocci
xtensa       randconfig-r2111-20261217    gcc-16.2.0 cocci
xtensa       randconfig-r2111-20261218    gcc-8.5.0  cocci
xtensa       randconfig-r2304-20261217    clang-20   sparse
xtensa             smp_lx200_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
