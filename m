Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992220;
	b=f4MN0jlaiL9Od4o9rv+tut1njn2evyTOKWswHK8ec1X7XZfXQ51rmiKS/DuMcQEX9+js
	 DN/skoUxXnvQhScGAb6PrjTIlq/DdBfCaq51QgBJ2UKS7cTcgAJJ3S+SzQoVjvoDSOwlE
	 6QBiZJNYZt9x/VKTE8v1O3BG8CeqdLcmD0Dq+VuZJAgqZ0xgkaSsT07FPugsPIIP2Vc9i
	 /lRjowKntp5bHUuNQ4jrOpdMRiGrITPnP+/8rOxBR/h12OjRD6WYJhEG2rc64o8DEhPor
	 5Q6nksekYbHbN4PuCNsTJMr3EE/W5xESJ7ba2gEHpx2eBhCQ+cgKO4G5u/v90Ix/hUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992220;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=0jWexBfQA2mkaZODWq7fKFAMYJagiPxezeIj7NzI4Ms=;
	b=LdV2DBc3ICXunakJXKVqm3nzdfqXA27Tn+vWagSUg45LjrQB/87YFi0nyfdeEdkO3B6w
	 vcxsb15ouDaxhHDUS9SkKb/PhcjZrnoX+AQMAVzl7mRORel9duLKsP+gNYGGnQNld+Tt/
	 3oR2/eVXmAQBtlb1HD6+aBkXdmYzUldIDu/KqKP5bEqa2ErsIwUboRrL5mXaKWDcP3J4d
	 /ASVbAiVJdpQHthddT6jJOUVGKWcT6fdwFzq/ul2ib9uFa6UHp+RQ12vy/6AwpPEKV+os
	 8eS3UPPTin6iRKelU4c7AHQ9Upr3xbEXfe27L8ejnmoKJ3HOSzwNuUf7W3CtPRA8Z1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Ye2zUJa/";
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4750606A334
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 12:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4750606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ye2zUJa/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796992219; x=1828528219;
  h=date:from:to:cc:subject:message-id;
  bh=0jWexBfQA2mkaZODWq7fKFAMYJagiPxezeIj7NzI4Ms=;
  b=Ye2zUJa/RCOOEj+JjBygrqSGbRDhzGsj1yXERYaKo7nXtVu/r78YfTRg
   xdvHILLiljNG2wdbYIP3cGn2y3gI8Ft+BaUHRfTmlgDtdFqxMSgvV+M9D
   FhXPf9kU1MOsskaeBDVeeQg0nOl8+AFPGZwBgxoREShjfq2oteBuo1fst
   Vm3vS8pboUoIQkei6d3JX+mH7RoZucTGT/LHXCkVcf6QmHRwD4NKsqbmS
   +P+Z4vCYl3Zv5gcPzImOBMTJaDiR0RpeFi3pjhRkj4/MTc5dkCKCAlSmm
   NDPSwKevx5pGLhAwg3kosn3P96xVcIfVQd8B6T06cmb4gswby6nw3PUJa
   w==;
X-CSE-ConnectionGUID: wBfAO9CpQ46YsZggobGozg==
X-CSE-MsgGUID: uIKtD+1ETsqWtaEeZO576w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5916174"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5916174"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 04:30:17 -0800
X-CSE-ConnectionGUID: Vo20nLXdS5SqsREvs0aA2A==
X-CSE-MsgGUID: TcdCu6tFRnmujIE9uKGs6A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17549044"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 11 Dec 2026 04:30:17 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbzlN-000000009F7-36DT;
	Fri, 11 Dec 2026 12:30:13 +0000
Date: Fri, 11 Dec 2026 20:29:14 +0800
From: kernel test robot <lkp@intel.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
Subject: [pci:controller:mt7621] BUILD SUCCESS
 2f8af638116192b9f5f0924f6ff472036195ddfb
Message-ID: <20261211202914.YEOxdbng-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git controller/mt7621
branch HEAD: 2f8af638116192b9f5f0924f6ff472036195ddfb  PCI: mt7621: Release port reset controls on host registration failure

elapsed time: 1255m

configs tested: 951
configs skipped: 39

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-14
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261209    gcc-16.2.0
alpha                 randconfig-2000-20261210    gcc-12.5.0
alpha                 randconfig-2000-20261211    gcc-8.5.0
alpha                 randconfig-2001-20261209    gcc-16.2.0
alpha                 randconfig-2001-20261210    gcc-12.5.0
alpha                 randconfig-2001-20261211    gcc-8.5.0
alpha                 randconfig-2200-20261209    gcc-8.5.0  smatch
alpha                 randconfig-2200-20261210    gcc-16.2.0 smatch
alpha                 randconfig-2200-20261211    gcc-8.5.0  smatch
alpha                randconfig-r2101-20261210    gcc-12.5.0 cocci
alpha                randconfig-r2102-20261209    gcc-8.5.0  cocci
alpha                randconfig-r2106-20261209    gcc-16.2.0 cocci
alpha                randconfig-r2108-20261210    clang-17   cocci
alpha                randconfig-r2304-20261209    gcc-14     sparse
alpha                randconfig-r2306-20261210    clang-20   sparse
alpha                randconfig-r2306-20261210    gcc-14     sparse
alpha                randconfig-r2308-20261210    gcc-8.5.0  sparse
alpha                randconfig-r2309-20261209    gcc-15.3.0 sparse
alpha                randconfig-r2309-20261210    gcc-8.5.0  sparse
arc                               allmodconfig    clang-24
arc                               allmodconfig    gcc-16.2.0
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    gcc-16.2.0
arc                                  defconfig    gcc-14
arc                                  defconfig    gcc-16.2.0
arc                          haps_hs_defconfig    gcc-16.2.0
arc                      haps_hs_smp_defconfig    gcc-16.2.0
arc                         nsimosci_defconfig    gcc-14
arc                      nsimosci_hs_defconfig    gcc-16.2.0
arc                  nsimosci_hs_smp_defconfig    gcc-14
arc                   randconfig-2000-20261209    gcc-8.5.0
arc                   randconfig-2000-20261210    gcc-16.2.0
arc                   randconfig-2000-20261211    gcc-8.5.0
arc                   randconfig-2001-20261209    gcc-8.5.0
arc                   randconfig-2001-20261210    gcc-16.2.0
arc                   randconfig-2001-20261211    gcc-8.5.0
arc                   randconfig-2002-20261209    gcc-8.5.0
arc                   randconfig-2002-20261210    gcc-16.2.0
arc                   randconfig-2002-20261211    gcc-8.5.0
arc                   randconfig-2003-20261209    gcc-8.5.0
arc                   randconfig-2003-20261210    gcc-16.2.0
arc                   randconfig-2003-20261211    gcc-8.5.0
arc                   randconfig-2004-20261209    gcc-8.5.0
arc                   randconfig-2004-20261210    gcc-16.2.0
arc                   randconfig-2004-20261211    gcc-8.5.0
arc                   randconfig-2005-20261209    gcc-8.5.0
arc                   randconfig-2005-20261210    gcc-16.2.0
arc                   randconfig-2005-20261211    gcc-8.5.0
arc                   randconfig-2006-20261209    gcc-8.5.0
arc                   randconfig-2006-20261210    gcc-16.2.0
arc                   randconfig-2006-20261211    clang-19
arc                   randconfig-2007-20261209    gcc-8.5.0
arc                   randconfig-2007-20261210    gcc-16.2.0
arc                   randconfig-2007-20261211    clang-19
arc                   randconfig-2200-20261209    gcc-8.5.0  smatch
arc                   randconfig-2200-20261210    gcc-12.5.0 smatch
arc                   randconfig-2200-20261211    gcc-9.5.0  smatch
arc                  randconfig-r2100-20261210    clang-18   cocci
arc                  randconfig-r2102-20261210    clang-18   cocci
arc                  randconfig-r2102-20261210    gcc-16.2.0 cocci
arc                  randconfig-r2109-20261210    gcc-11.5.0 cocci
arc                  randconfig-r2301-20261210    gcc-13.5.0 sparse
arc                  randconfig-r2303-20261210    gcc-13.5.0 sparse
arc                  randconfig-r2311-20261209    gcc-14     sparse
arc                     vdk_hs38_smp_defconfig    gcc-16.2.0
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                          axm55xx_defconfig    gcc-16.2.0
arm                           collie_defconfig    gcc-16.2.0
arm                                  defconfig    gcc-14
arm                                  defconfig    gcc-16.2.0
arm                           ep93xx_defconfig    clang-24
arm                           exynos_defconfig    gcc-11.5.0
arm                       integrator_defconfig    gcc-16.2.0
arm                          lpc32xx_defconfig    gcc-16.2.0
arm                         multi_v7_defconfig    gcc-16.2.0
arm                           pxa3xx_defconfig    gcc-16.2.0
arm                   randconfig-2000-20261209    clang-24
arm                   randconfig-2000-20261210    clang-24
arm                   randconfig-2000-20261211    clang-24
arm                   randconfig-2001-20261209    clang-24
arm                   randconfig-2001-20261210    clang-24
arm                   randconfig-2001-20261211    clang-24
arm                   randconfig-2002-20261209    clang-24
arm                   randconfig-2002-20261210    clang-24
arm                   randconfig-2002-20261211    clang-24
arm                   randconfig-2003-20261209    gcc-8.5.0
arm                   randconfig-2003-20261210    gcc-16.2.0
arm                   randconfig-2003-20261211    clang-19
arm                   randconfig-2004-20261209    gcc-8.5.0
arm                   randconfig-2004-20261210    gcc-16.2.0
arm                   randconfig-2004-20261211    clang-19
arm                   randconfig-2005-20261209    gcc-8.5.0
arm                   randconfig-2005-20261210    gcc-16.2.0
arm                   randconfig-2005-20261211    clang-19
arm                   randconfig-2006-20261209    gcc-8.5.0
arm                   randconfig-2006-20261210    gcc-16.2.0
arm                   randconfig-2006-20261211    clang-19
arm                   randconfig-2200-20261209    gcc-10.5.0 smatch
arm                   randconfig-2200-20261210    gcc-14.4.0 smatch
arm                   randconfig-2200-20261211    gcc-8.5.0  smatch
arm                  randconfig-r2100-20261209    gcc-8.5.0  cocci
arm                  randconfig-r2103-20261210    gcc-8.5.0  cocci
arm                  randconfig-r2108-20261209    gcc-16.2.0 cocci
arm                  randconfig-r2108-20261210    gcc-8.5.0  cocci
arm                  randconfig-r2302-20261209    gcc-13.5.0 sparse
arm                  randconfig-r2302-20261210    gcc-15.3.0 sparse
arm                  randconfig-r2304-20261210    gcc-16.2.0 sparse
arm                         spear3xx_defconfig    gcc-16.2.0
arm                            spitz_defconfig    gcc-16.2.0
arm                            u8500_defconfig    gcc-16.2.0
arm                        versatile_defconfig    gcc-16.2.0
arm                         vexpress_defconfig    gcc-16.2.0
arm                     vt8500_v6_v7_defconfig    gcc-16.2.0
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-14
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261209    clang-24
arm64                 randconfig-2000-20261210    clang-24
arm64                 randconfig-2000-20261211    clang-24
arm64                 randconfig-2001-20261209    clang-24
arm64                 randconfig-2001-20261210    clang-24
arm64                 randconfig-2001-20261211    clang-24
arm64                 randconfig-2002-20261209    clang-24
arm64                 randconfig-2002-20261210    clang-24
arm64                 randconfig-2002-20261211    clang-24
arm64                 randconfig-2003-20261209    gcc-11.5.0
arm64                 randconfig-2003-20261210    gcc-16.2.0
arm64                 randconfig-2003-20261211    gcc-9.5.0
arm64                 randconfig-2004-20261209    gcc-11.5.0
arm64                 randconfig-2004-20261210    gcc-16.2.0
arm64                 randconfig-2004-20261211    gcc-9.5.0
arm64                 randconfig-2005-20261209    gcc-11.5.0
arm64                 randconfig-2005-20261210    gcc-16.2.0
arm64                 randconfig-2005-20261211    gcc-9.5.0
arm64                 randconfig-2006-20261209    gcc-11.5.0
arm64                 randconfig-2006-20261210    gcc-16.2.0
arm64                 randconfig-2006-20261211    gcc-9.5.0
arm64                 randconfig-2200-20261209    clang-24   smatch
arm64                 randconfig-2200-20261210    gcc-8.5.0  smatch
arm64                randconfig-r2103-20261210    gcc-9.5.0  cocci
arm64                randconfig-r2103-20261211    clang-24   cocci
arm64                randconfig-r2104-20261210    clang-18   cocci
arm64                randconfig-r2106-20261211    clang-17   cocci
arm64                randconfig-r2107-20261210    gcc-11.5.0 cocci
arm64                randconfig-r2109-20261210    clang-17   cocci
arm64                randconfig-r2110-20261210    gcc-11.5.0 cocci
arm64                randconfig-r2111-20261210    gcc-8.5.0  cocci
arm64                randconfig-r2303-20261209    gcc-13.5.0 sparse
arm64                randconfig-r2303-20261210    gcc-15.3.0 sparse
arm64                randconfig-r2305-20261209    gcc-13.5.0 sparse
arm64                randconfig-r2306-20261209    gcc-14     sparse
arm64                randconfig-r2306-20261211    gcc-10.5.0 sparse
arm64                randconfig-r2308-20261210    gcc-8.5.0  sparse
arm64                randconfig-r2310-20261210    gcc-9.5.0  sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-14
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261209    clang-24
csky                  randconfig-2000-20261210    gcc-16.2.0
csky                  randconfig-2000-20261211    gcc-11.5.0
csky                  randconfig-2001-20261209    clang-24
csky                  randconfig-2001-20261210    gcc-16.2.0
csky                  randconfig-2001-20261211    gcc-11.5.0
csky                  randconfig-2002-20261209    gcc-11.5.0
csky                  randconfig-2002-20261210    gcc-16.2.0
csky                  randconfig-2002-20261211    gcc-9.5.0
csky                  randconfig-2003-20261209    gcc-11.5.0
csky                  randconfig-2003-20261210    gcc-16.2.0
csky                  randconfig-2003-20261211    gcc-9.5.0
csky                  randconfig-2200-20261209    gcc-12.5.0 smatch
csky                  randconfig-2200-20261210    gcc-16.2.0 smatch
csky                  randconfig-2200-20261211    gcc-9.5.0  smatch
csky                 randconfig-r2100-20261210    gcc-13.5.0 cocci
csky                 randconfig-r2102-20261209    gcc-8.5.0  cocci
csky                 randconfig-r2105-20261209    gcc-8.5.0  cocci
csky                 randconfig-r2105-20261210    gcc-9.5.0  cocci
csky                 randconfig-r2106-20261210    gcc-11.5.0 cocci
csky                 randconfig-r2107-20261209    gcc-11.5.0 cocci
csky                 randconfig-r2108-20261209    gcc-11.5.0 cocci
csky                 randconfig-r2109-20261209    gcc-11.5.0 cocci
csky                 randconfig-r2109-20261209    gcc-16.2.0 cocci
csky                 randconfig-r2302-20261210    gcc-13.5.0 sparse
csky                 randconfig-r2306-20261210    gcc-9.5.0  sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-14
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261209    clang-24
hexagon               randconfig-2000-20261210    gcc-16.2.0
hexagon               randconfig-2000-20261211    gcc-11.5.0
hexagon               randconfig-2001-20261209    clang-24
hexagon               randconfig-2001-20261210    gcc-16.2.0
hexagon               randconfig-2001-20261211    gcc-11.5.0
hexagon               randconfig-2002-20261209    gcc-11.5.0
hexagon               randconfig-2002-20261210    clang-24
hexagon               randconfig-2002-20261211    clang-24
hexagon               randconfig-2003-20261209    gcc-11.5.0
hexagon               randconfig-2003-20261210    clang-24
hexagon               randconfig-2003-20261211    clang-24
hexagon               randconfig-2200-20261209    clang-24   smatch
hexagon               randconfig-2200-20261210    clang-17   smatch
hexagon               randconfig-2200-20261210    clang-24   smatch
hexagon               randconfig-2200-20261211    clang-20   smatch
hexagon              randconfig-r2100-20261211    clang-24   cocci
hexagon              randconfig-r2101-20261209    clang-24   cocci
hexagon              randconfig-r2102-20261211    clang-24   cocci
hexagon              randconfig-r2104-20261211    clang-24   cocci
hexagon              randconfig-r2106-20261209    gcc-10.5.0 cocci
hexagon              randconfig-r2109-20261210    gcc-12.5.0 cocci
hexagon              randconfig-r2111-20261210    gcc-12.5.0 cocci
hexagon              randconfig-r2304-20261210    gcc-9.5.0  sparse
hexagon              randconfig-r2307-20261211    gcc-10.5.0 sparse
hexagon              randconfig-r2308-20261211    gcc-10.5.0 sparse
hexagon              randconfig-r2310-20261210    gcc-13.5.0 sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261211    gcc-14
i386        buildonly-randconfig-1001-20261211    gcc-14
i386        buildonly-randconfig-1002-20261211    gcc-14
i386        buildonly-randconfig-1003-20261211    gcc-14
i386        buildonly-randconfig-1004-20261211    gcc-14
i386        buildonly-randconfig-1005-20261211    gcc-14
i386                                 defconfig    gcc-14
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261209    clang-22
i386                  randconfig-2000-20261210    gcc-14
i386                  randconfig-2000-20261211    clang-22
i386                  randconfig-2001-20261209    clang-22
i386                  randconfig-2001-20261210    gcc-14
i386                  randconfig-2001-20261211    clang-22
i386                  randconfig-2002-20261209    clang-22
i386                  randconfig-2002-20261210    gcc-14
i386                  randconfig-2002-20261211    clang-22
i386                  randconfig-2003-20261209    clang-22
i386                  randconfig-2003-20261210    gcc-14
i386                  randconfig-2003-20261211    clang-22
i386                  randconfig-2004-20261209    clang-22
i386                  randconfig-2004-20261210    gcc-14
i386                  randconfig-2004-20261211    clang-22
i386                  randconfig-2005-20261209    clang-22
i386                  randconfig-2005-20261210    gcc-14
i386                  randconfig-2005-20261211    clang-22
i386                  randconfig-2006-20261209    gcc-14
i386                  randconfig-2006-20261210    gcc-14
i386                  randconfig-2006-20261211    gcc-14
i386                  randconfig-2007-20261209    gcc-14
i386                  randconfig-2007-20261210    gcc-14
i386                  randconfig-2007-20261211    gcc-14
i386                  randconfig-2008-20261209    gcc-14
i386                  randconfig-2008-20261210    gcc-14
i386                  randconfig-2008-20261211    gcc-14
i386                  randconfig-2009-20261209    gcc-14
i386                  randconfig-2009-20261210    gcc-14
i386                  randconfig-2009-20261211    gcc-14
i386                  randconfig-2010-20261209    gcc-14
i386                  randconfig-2010-20261210    gcc-14
i386                  randconfig-2010-20261211    gcc-14
i386                  randconfig-2011-20261209    gcc-14
i386                  randconfig-2011-20261210    gcc-14
i386                  randconfig-2011-20261211    gcc-14
i386                  randconfig-2012-20261209    gcc-14
i386                  randconfig-2012-20261210    gcc-14
i386                  randconfig-2012-20261211    gcc-14
i386                  randconfig-2100-20261209    clang-22   cocci
i386                  randconfig-2100-20261210    gcc-14     cocci
i386                  randconfig-2100-20261211    clang-22   cocci
i386                  randconfig-2101-20261209    clang-22   cocci
i386                  randconfig-2101-20261210    gcc-14     cocci
i386                  randconfig-2101-20261211    clang-22   cocci
i386                  randconfig-2102-20261209    clang-22   cocci
i386                  randconfig-2102-20261210    gcc-14     cocci
i386                  randconfig-2102-20261211    clang-22   cocci
i386                  randconfig-2103-20261209    clang-22   cocci
i386                  randconfig-2103-20261210    gcc-14     cocci
i386                  randconfig-2103-20261211    clang-22   cocci
i386                  randconfig-2104-20261209    clang-22   cocci
i386                  randconfig-2104-20261210    gcc-14     cocci
i386                  randconfig-2104-20261211    clang-22   cocci
i386                  randconfig-2105-20261209    clang-22   cocci
i386                  randconfig-2105-20261210    gcc-14     cocci
i386                  randconfig-2105-20261211    clang-22   cocci
i386                  randconfig-2200-20261209    gcc-14     smatch
i386                  randconfig-2200-20261210    gcc-12     smatch
i386                  randconfig-2200-20261211    clang-22   smatch
i386                  randconfig-2300-20261209    clang-22   sparse
i386                  randconfig-2300-20261211    gcc-14     sparse
i386                  randconfig-2301-20261209    clang-22   sparse
i386                  randconfig-2301-20261210    gcc-14     sparse
i386                  randconfig-2301-20261211    gcc-14     sparse
i386                  randconfig-2302-20261209    clang-22   sparse
i386                  randconfig-2302-20261211    gcc-14     sparse
i386                 randconfig-r2101-20261209    gcc-8.5.0  cocci
i386                 randconfig-r2102-20261209    gcc-14     cocci
i386                 randconfig-r2103-20261209    gcc-14     cocci
i386                 randconfig-r2106-20261210    gcc-8.5.0  cocci
i386                 randconfig-r2107-20261210    gcc-12.5.0 cocci
i386                 randconfig-r2107-20261210    gcc-9.5.0  cocci
i386                 randconfig-r2107-20261211    clang-17   cocci
i386                 randconfig-r2108-20261210    gcc-11.5.0 cocci
i386                 randconfig-r2110-20261209    gcc-10.5.0 cocci
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-2000-20261209    clang-19
loongarch             randconfig-2000-20261210    gcc-8.5.0
loongarch             randconfig-2000-20261211    gcc-9.5.0
loongarch             randconfig-2001-20261209    clang-19
loongarch             randconfig-2001-20261210    gcc-8.5.0
loongarch             randconfig-2001-20261211    gcc-9.5.0
loongarch             randconfig-2002-20261209    gcc-11.5.0
loongarch             randconfig-2002-20261210    clang-24
loongarch             randconfig-2002-20261211    clang-24
loongarch             randconfig-2003-20261209    gcc-11.5.0
loongarch             randconfig-2003-20261210    clang-24
loongarch             randconfig-2003-20261211    clang-24
loongarch             randconfig-2200-20261209    gcc-15.3.0 smatch
loongarch             randconfig-2200-20261210    gcc-16.2.0 smatch
loongarch             randconfig-2200-20261211    clang-21   smatch
loongarch            randconfig-r2100-20261211    clang-24   cocci
loongarch            randconfig-r2101-20261209    gcc-14     cocci
loongarch            randconfig-r2101-20261210    gcc-8.5.0  cocci
loongarch            randconfig-r2101-20261211    clang-24   cocci
loongarch            randconfig-r2103-20261209    clang-24   cocci
loongarch            randconfig-r2103-20261210    gcc-12.5.0 cocci
loongarch            randconfig-r2104-20261210    gcc-13.5.0 cocci
loongarch            randconfig-r2300-20261210    gcc-13.5.0 sparse
loongarch            randconfig-r2301-20261209    gcc-13.5.0 sparse
loongarch            randconfig-r2301-20261210    gcc-8.5.0  sparse
loongarch            randconfig-r2306-20261209    gcc-15.3.0 sparse
loongarch            randconfig-r2307-20261210    gcc-11.5.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                              allyesconfig    gcc-16.2.0
m68k                           amiga_defconfig    gcc-16.2.0
m68k                           atari_defconfig    gcc-11.5.0
m68k                                 defconfig    clang-24
m68k                        m5275evb_defconfig    gcc-16.2.0
m68k                         mvme147_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261209    gcc-16.2.0
m68k                  randconfig-2000-20261210    gcc-12.5.0
m68k                  randconfig-2000-20261211    gcc-8.5.0
m68k                  randconfig-2001-20261209    gcc-16.2.0
m68k                  randconfig-2001-20261210    gcc-12.5.0
m68k                  randconfig-2001-20261211    gcc-8.5.0
m68k                  randconfig-2200-20261209    gcc-8.5.0  smatch
m68k                  randconfig-2200-20261210    gcc-13.5.0 smatch
m68k                  randconfig-2200-20261211    gcc-16.2.0 smatch
m68k                 randconfig-r2100-20261210    gcc-9.5.0  cocci
m68k                 randconfig-r2104-20261210    gcc-12.5.0 cocci
m68k                 randconfig-r2107-20261209    gcc-8.5.0  cocci
m68k                 randconfig-r2108-20261210    gcc-12.5.0 cocci
m68k                 randconfig-r2109-20261210    gcc-8.5.0  cocci
m68k                 randconfig-r2111-20261209    gcc-16.2.0 cocci
m68k                 randconfig-r2302-20261210    gcc-15.3.0 sparse
m68k                 randconfig-r2303-20261210    gcc-16.2.0 sparse
m68k                            sun3_defconfig    gcc-11.5.0
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261209    gcc-16.2.0
microblaze            randconfig-2000-20261210    gcc-12.5.0
microblaze            randconfig-2000-20261211    gcc-8.5.0
microblaze            randconfig-2001-20261209    gcc-16.2.0
microblaze            randconfig-2001-20261210    gcc-12.5.0
microblaze            randconfig-2001-20261211    gcc-8.5.0
microblaze            randconfig-2200-20261209    gcc-12.5.0 smatch
microblaze            randconfig-2200-20261210    gcc-8.5.0  smatch
microblaze            randconfig-2200-20261211    gcc-9.5.0  smatch
microblaze           randconfig-r2107-20261209    gcc-10.5.0 cocci
microblaze           randconfig-r2108-20261210    gcc-9.5.0  cocci
microblaze           randconfig-r2109-20261211    clang-17   cocci
microblaze           randconfig-r2305-20261210    gcc-16.2.0 sparse
microblaze           randconfig-r2305-20261210    gcc-8.5.0  sparse
microblaze           randconfig-r2307-20261210    gcc-14     sparse
microblaze           randconfig-r2307-20261210    gcc-8.5.0  sparse
microblaze           randconfig-r2311-20261209    gcc-11.5.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                          bigsur_defconfig    gcc-16.2.0
mips                            ci20_defconfig    clang-24
mips                            mtx1_defconfig    gcc-16.2.0
mips                       pic32mzda_defconfig    gcc-11.5.0
mips                  randconfig-2000-20261209    gcc-10.5.0
mips                  randconfig-2000-20261210    gcc-8.5.0
mips                  randconfig-2000-20261211    gcc-15.3.0
mips                  randconfig-2001-20261209    gcc-10.5.0
mips                  randconfig-2001-20261210    gcc-8.5.0
mips                  randconfig-2001-20261211    gcc-15.3.0
mips                  randconfig-2002-20261209    gcc-10.5.0
mips                  randconfig-2002-20261210    gcc-8.5.0
mips                  randconfig-2002-20261211    gcc-15.3.0
mips                  randconfig-2200-20261209    clang-17   smatch
mips                  randconfig-2200-20261210    gcc-8.5.0  smatch
mips                  randconfig-2200-20261211    clang-24   smatch
mips                 randconfig-r2107-20261210    clang-17   cocci
mips                 randconfig-r2109-20261209    gcc-8.5.0  cocci
mips                 randconfig-r2111-20261210    clang-17   cocci
mips                 randconfig-r2303-20261210    gcc-15.3.0 sparse
mips                 randconfig-r2304-20261210    gcc-15.3.0 sparse
mips                 randconfig-r2309-20261209    gcc-14     sparse
mips                 randconfig-r2310-20261209    gcc-14     sparse
mips                    sb1250_swarm_defconfig    gcc-16.2.0
mips                         vocore2_defconfig    clang-24
mips                         vocore2_defconfig    gcc-16.2.0
nios2                          3c120_defconfig    gcc-16.2.0
nios2                             alldefconfig    gcc-11.5.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261209    clang-19
nios2                 randconfig-2000-20261210    gcc-8.5.0
nios2                 randconfig-2000-20261211    gcc-9.5.0
nios2                 randconfig-2001-20261209    clang-19
nios2                 randconfig-2001-20261210    gcc-8.5.0
nios2                 randconfig-2001-20261211    gcc-9.5.0
nios2                 randconfig-2002-20261209    gcc-11.5.0
nios2                 randconfig-2002-20261210    clang-24
nios2                 randconfig-2002-20261211    clang-24
nios2                 randconfig-2003-20261209    gcc-11.5.0
nios2                 randconfig-2003-20261210    clang-24
nios2                 randconfig-2003-20261211    clang-24
nios2                 randconfig-2200-20261209    gcc-8.5.0  smatch
nios2                 randconfig-2200-20261210    gcc-11.5.0 smatch
nios2                 randconfig-2200-20261211    gcc-8.5.0  smatch
nios2                randconfig-r2100-20261209    gcc-14     cocci
nios2                randconfig-r2100-20261210    gcc-8.5.0  cocci
nios2                randconfig-r2100-20261210    gcc-9.5.0  cocci
nios2                randconfig-r2103-20261209    gcc-8.5.0  cocci
nios2                randconfig-r2106-20261209    gcc-8.5.0  cocci
nios2                randconfig-r2107-20261209    gcc-16.2.0 cocci
nios2                randconfig-r2109-20261210    gcc-9.5.0  cocci
nios2                randconfig-r2110-20261210    gcc-12.5.0 cocci
nios2                randconfig-r2111-20261210    gcc-8.5.0  cocci
nios2                randconfig-r2300-20261210    gcc-15.3.0 sparse
nios2                randconfig-r2306-20261210    gcc-11.5.0 sparse
nios2                randconfig-r2308-20261210    gcc-11.5.0 sparse
nios2                randconfig-r2309-20261209    gcc-11.5.0 sparse
nios2                randconfig-r2309-20261209    gcc-14     sparse
nios2                randconfig-r2309-20261210    gcc-11.5.0 sparse
nios2                randconfig-r2310-20261209    gcc-15.3.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc                     or1ksim_defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261209    gcc-10.5.0
openrisc              randconfig-2000-20261210    gcc-8.5.0
openrisc              randconfig-2000-20261211    gcc-15.3.0
openrisc              randconfig-2001-20261209    gcc-10.5.0
openrisc              randconfig-2001-20261210    gcc-8.5.0
openrisc              randconfig-2001-20261211    gcc-15.3.0
openrisc              randconfig-2002-20261209    gcc-10.5.0
openrisc              randconfig-2002-20261210    gcc-8.5.0
openrisc              randconfig-2002-20261211    gcc-15.3.0
openrisc              randconfig-2200-20261209    gcc-12.5.0 smatch
openrisc              randconfig-2200-20261210    gcc-16.2.0 smatch
openrisc              randconfig-2200-20261211    gcc-9.5.0  smatch
openrisc             randconfig-r2101-20261211    clang-24   cocci
openrisc             randconfig-r2102-20261210    gcc-8.5.0  cocci
openrisc             randconfig-r2106-20261210    gcc-12.5.0 cocci
openrisc             randconfig-r2110-20261209    gcc-16.2.0 cocci
openrisc             randconfig-r2111-20261209    gcc-11.5.0 cocci
openrisc             randconfig-r2111-20261210    gcc-11.5.0 cocci
openrisc             randconfig-r2300-20261210    gcc-16.2.0 sparse
openrisc             randconfig-r2301-20261210    gcc-9.5.0  sparse
openrisc             randconfig-r2302-20261210    gcc-8.5.0  sparse
openrisc                  simple_smp_defconfig    gcc-16.2.0
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-2000-20261209    clang-19
parisc                randconfig-2000-20261210    gcc-8.5.0
parisc                randconfig-2000-20261211    gcc-9.5.0
parisc                randconfig-2001-20261209    clang-19
parisc                randconfig-2001-20261210    gcc-8.5.0
parisc                randconfig-2001-20261211    gcc-9.5.0
parisc                randconfig-2002-20261209    gcc-12.5.0
parisc                randconfig-2002-20261210    gcc-15.3.0
parisc                randconfig-2002-20261211    gcc-10.5.0
parisc                randconfig-2003-20261209    gcc-12.5.0
parisc                randconfig-2003-20261210    gcc-15.3.0
parisc                randconfig-2003-20261211    gcc-10.5.0
parisc                randconfig-2200-20261209    gcc-8.5.0  smatch
parisc                randconfig-2200-20261210    gcc-8.5.0  smatch
parisc                randconfig-2200-20261211    gcc-15.3.0 smatch
parisc               randconfig-r2100-20261209    gcc-8.5.0  cocci
parisc               randconfig-r2101-20261209    gcc-8.5.0  cocci
parisc               randconfig-r2101-20261210    gcc-9.5.0  cocci
parisc               randconfig-r2102-20261210    gcc-12.5.0 cocci
parisc               randconfig-r2102-20261210    gcc-9.5.0  cocci
parisc               randconfig-r2104-20261209    gcc-14     cocci
parisc               randconfig-r2104-20261209    gcc-8.5.0  cocci
parisc               randconfig-r2104-20261211    clang-24   cocci
parisc               randconfig-r2105-20261210    gcc-16.2.0 cocci
parisc               randconfig-r2106-20261210    clang-17   cocci
parisc               randconfig-r2110-20261209    gcc-8.5.0  cocci
parisc               randconfig-r2110-20261210    gcc-12.5.0 cocci
parisc               randconfig-r2301-20261210    gcc-15.3.0 sparse
parisc               randconfig-r2302-20261210    gcc-9.5.0  sparse
parisc               randconfig-r2307-20261210    gcc-8.5.0  sparse
parisc               randconfig-r2308-20261210    gcc-13.5.0 sparse
parisc               randconfig-r2310-20261210    gcc-14     sparse
parisc               randconfig-r2310-20261210    gcc-8.5.0  sparse
parisc               randconfig-r2311-20261210    gcc-9.5.0  sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                       cm5200_defconfig    gcc-16.2.0
powerpc                    currituck_defconfig    gcc-16.2.0
powerpc                       ep88xc_defconfig    gcc-14
powerpc                       katmai_defconfig    gcc-14
powerpc                  mpc832x_rdb_defconfig    gcc-14
powerpc                  mpc837x_rdb_defconfig    gcc-16.2.0
powerpc                   mpc866_ads_defconfig    gcc-16.2.0
powerpc                       pasemi_defconfig    gcc-16.2.0
powerpc                      ppa8548_defconfig    gcc-16.2.0
powerpc               randconfig-2000-20261209    gcc-13.5.0
powerpc               randconfig-2000-20261210    gcc-10.5.0
powerpc               randconfig-2000-20261211    gcc-16.2.0
powerpc               randconfig-2001-20261209    gcc-13.5.0
powerpc               randconfig-2001-20261210    gcc-10.5.0
powerpc               randconfig-2001-20261211    gcc-16.2.0
powerpc               randconfig-2002-20261209    gcc-13.5.0
powerpc               randconfig-2002-20261210    gcc-10.5.0
powerpc               randconfig-2002-20261211    gcc-16.2.0
powerpc               randconfig-2003-20261209    gcc-12.5.0
powerpc               randconfig-2003-20261210    gcc-15.3.0
powerpc               randconfig-2003-20261211    gcc-10.5.0
powerpc               randconfig-2004-20261209    gcc-12.5.0
powerpc               randconfig-2004-20261210    gcc-15.3.0
powerpc               randconfig-2004-20261211    gcc-10.5.0
powerpc               randconfig-2200-20261209    gcc-9.5.0  smatch
powerpc               randconfig-2200-20261210    clang-17   smatch
powerpc               randconfig-2200-20261211    clang-17   smatch
powerpc              randconfig-r2104-20261209    gcc-8.5.0  cocci
powerpc              randconfig-r2104-20261210    gcc-9.5.0  cocci
powerpc              randconfig-r2107-20261210    gcc-8.5.0  cocci
powerpc              randconfig-r2110-20261209    gcc-11.5.0 cocci
powerpc              randconfig-r2111-20261211    clang-17   cocci
powerpc              randconfig-r2308-20261209    gcc-15.3.0 sparse
powerpc                      redwood_defconfig    gcc-16.2.0
powerpc                   storcenter_defconfig    clang-24
powerpc                      tqm8548_defconfig    gcc-11.5.0
powerpc64             randconfig-2000-20261209    gcc-13.5.0
powerpc64             randconfig-2000-20261210    gcc-10.5.0
powerpc64             randconfig-2000-20261211    gcc-16.2.0
powerpc64             randconfig-2001-20261209    gcc-13.5.0
powerpc64             randconfig-2001-20261210    gcc-10.5.0
powerpc64             randconfig-2001-20261211    gcc-16.2.0
powerpc64             randconfig-2002-20261209    gcc-13.5.0
powerpc64             randconfig-2002-20261210    gcc-10.5.0
powerpc64             randconfig-2002-20261211    gcc-16.2.0
powerpc64             randconfig-2003-20261209    gcc-12.5.0
powerpc64             randconfig-2003-20261210    gcc-15.3.0
powerpc64             randconfig-2003-20261211    gcc-10.5.0
powerpc64             randconfig-2004-20261209    gcc-12.5.0
powerpc64             randconfig-2004-20261210    gcc-15.3.0
powerpc64             randconfig-2004-20261211    gcc-10.5.0
powerpc64             randconfig-2200-20261209    clang-22   smatch
powerpc64             randconfig-2200-20261209    clang-24   smatch
powerpc64             randconfig-2200-20261210    gcc-11.5.0 smatch
powerpc64             randconfig-2200-20261211    clang-24   smatch
powerpc64            randconfig-r2101-20261210    gcc-13.5.0 cocci
powerpc64            randconfig-r2103-20261209    gcc-8.5.0  cocci
powerpc64            randconfig-r2103-20261210    gcc-16.2.0 cocci
powerpc64            randconfig-r2103-20261211    clang-24   cocci
powerpc64            randconfig-r2105-20261210    gcc-12.5.0 cocci
powerpc64            randconfig-r2105-20261210    gcc-8.5.0  cocci
powerpc64            randconfig-r2109-20261209    gcc-10.5.0 cocci
powerpc64            randconfig-r2110-20261210    gcc-9.5.0  cocci
powerpc64            randconfig-r2110-20261211    clang-17   cocci
powerpc64            randconfig-r2302-20261210    gcc-16.2.0 sparse
powerpc64            randconfig-r2303-20261210    gcc-8.5.0  sparse
powerpc64            randconfig-r2308-20261210    gcc-14     sparse
powerpc64            randconfig-r2308-20261210    gcc-9.5.0  sparse
powerpc64            randconfig-r2311-20261210    gcc-8.5.0  sparse
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261209    clang-24
riscv                 randconfig-2000-20261210    gcc-13.5.0
riscv                 randconfig-2000-20261211    clang-24
riscv                 randconfig-2001-20261209    clang-24
riscv                 randconfig-2001-20261210    gcc-13.5.0
riscv                 randconfig-2001-20261211    clang-24
riscv                 randconfig-2002-20261209    clang-24
riscv                 randconfig-2002-20261210    gcc-13.5.0
riscv                 randconfig-2002-20261211    clang-24
riscv                 randconfig-2003-20261209    clang-24
riscv                 randconfig-2003-20261210    gcc-13.5.0
riscv                 randconfig-2003-20261211    clang-24
riscv                 randconfig-2004-20261209    clang-24
riscv                 randconfig-2004-20261210    gcc-13.5.0
riscv                 randconfig-2004-20261211    clang-24
riscv                 randconfig-2005-20261209    clang-24
riscv                 randconfig-2005-20261210    gcc-13.5.0
riscv                 randconfig-2005-20261211    clang-24
riscv                 randconfig-2006-20261209    gcc-16.2.0
riscv                 randconfig-2006-20261210    clang-24
riscv                 randconfig-2006-20261211    clang-24
riscv                 randconfig-2007-20261209    gcc-16.2.0
riscv                 randconfig-2007-20261210    clang-24
riscv                 randconfig-2007-20261211    clang-24
riscv                 randconfig-2200-20261209    clang-17   smatch
riscv                 randconfig-2200-20261210    clang-24   smatch
riscv                 randconfig-2200-20261211    gcc-12.5.0 smatch
riscv                randconfig-r2102-20261210    gcc-13.5.0 cocci
riscv                randconfig-r2104-20261210    gcc-9.5.0  cocci
riscv                randconfig-r2106-20261210    gcc-12.5.0 cocci
riscv                randconfig-r2305-20261210    gcc-13.5.0 sparse
riscv                randconfig-r2307-20261209    gcc-15.3.0 sparse
riscv                randconfig-r2307-20261210    gcc-13.5.0 sparse
riscv                randconfig-r2311-20261210    gcc-8.5.0  sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261209    gcc-13.5.0
s390                  randconfig-2000-20261210    gcc-11.5.0
s390                  randconfig-2000-20261211    gcc-14.4.0
s390                  randconfig-2001-20261209    gcc-13.5.0
s390                  randconfig-2001-20261210    gcc-11.5.0
s390                  randconfig-2001-20261211    gcc-14.4.0
s390                  randconfig-2002-20261209    gcc-13.5.0
s390                  randconfig-2002-20261210    gcc-11.5.0
s390                  randconfig-2002-20261211    gcc-14.4.0
s390                  randconfig-2003-20261209    gcc-13.5.0
s390                  randconfig-2003-20261210    gcc-11.5.0
s390                  randconfig-2003-20261211    gcc-14.4.0
s390                  randconfig-2004-20261209    gcc-13.5.0
s390                  randconfig-2004-20261210    gcc-11.5.0
s390                  randconfig-2004-20261211    gcc-14.4.0
s390                  randconfig-2005-20261209    gcc-13.5.0
s390                  randconfig-2005-20261210    gcc-11.5.0
s390                  randconfig-2005-20261211    gcc-14.4.0
s390                  randconfig-2006-20261209    gcc-16.2.0
s390                  randconfig-2006-20261210    clang-24
s390                  randconfig-2006-20261211    clang-24
s390                  randconfig-2007-20261209    gcc-16.2.0
s390                  randconfig-2007-20261210    clang-24
s390                  randconfig-2007-20261211    clang-24
s390                  randconfig-2200-20261209    clang-24   smatch
s390                  randconfig-2200-20261210    clang-18   smatch
s390                  randconfig-2200-20261211    gcc-8.5.0  smatch
s390                 randconfig-r2101-20261210    gcc-16.2.0 cocci
s390                 randconfig-r2103-20261210    gcc-9.5.0  cocci
s390                 randconfig-r2105-20261209    gcc-14     cocci
s390                 randconfig-r2107-20261210    gcc-8.5.0  cocci
s390                 randconfig-r2110-20261210    clang-17   cocci
s390                 randconfig-r2111-20261209    gcc-8.5.0  cocci
s390                 randconfig-r2301-20261210    gcc-15.3.0 sparse
s390                 randconfig-r2305-20261210    gcc-9.5.0  sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                          ap325rxa_defconfig    gcc-16.2.0
sh                                   defconfig    gcc-14
sh                                j2_defconfig    gcc-16.2.0
sh                           landisk_defconfig    gcc-16.2.0
sh                    randconfig-2000-20261209    gcc-14.4.0
sh                    randconfig-2000-20261210    gcc-10.5.0
sh                    randconfig-2000-20261211    gcc-16.2.0
sh                    randconfig-2001-20261209    gcc-14.4.0
sh                    randconfig-2001-20261210    gcc-10.5.0
sh                    randconfig-2001-20261211    gcc-16.2.0
sh                    randconfig-2002-20261209    gcc-14.4.0
sh                    randconfig-2002-20261210    gcc-10.5.0
sh                    randconfig-2002-20261211    gcc-16.2.0
sh                    randconfig-2003-20261209    gcc-14.4.0
sh                    randconfig-2003-20261210    gcc-10.5.0
sh                    randconfig-2003-20261211    gcc-16.2.0
sh                    randconfig-2004-20261209    gcc-14.4.0
sh                    randconfig-2004-20261210    gcc-10.5.0
sh                    randconfig-2004-20261211    gcc-16.2.0
sh                    randconfig-2005-20261209    gcc-14.4.0
sh                    randconfig-2005-20261210    gcc-10.5.0
sh                    randconfig-2005-20261211    gcc-16.2.0
sh                    randconfig-2006-20261209    gcc-16.2.0
sh                    randconfig-2006-20261210    clang-24
sh                    randconfig-2006-20261211    clang-24
sh                    randconfig-2007-20261209    gcc-16.2.0
sh                    randconfig-2007-20261210    clang-24
sh                    randconfig-2007-20261211    clang-24
sh                    randconfig-2200-20261209    gcc-12.5.0 smatch
sh                    randconfig-2200-20261210    gcc-16.2.0 smatch
sh                    randconfig-2200-20261211    gcc-13.5.0 smatch
sh                   randconfig-r2100-20261210    gcc-12.5.0 cocci
sh                   randconfig-r2104-20261210    gcc-16.2.0 cocci
sh                   randconfig-r2109-20261210    gcc-12.5.0 cocci
sh                   randconfig-r2307-20261210    gcc-9.5.0  sparse
sh                   randconfig-r2310-20261211    gcc-10.5.0 sparse
sh                   randconfig-r2311-20261210    gcc-14     sparse
sh                           rsk7264_defconfig    clang-24
sh                           rsk7269_defconfig    gcc-16.2.0
sh                    rts7751r2dplus_defconfig    gcc-16.2.0
sh                           sdk7780_defconfig    gcc-16.2.0
sh                           sdk7786_defconfig    clang-24
sh                            se7206_defconfig    gcc-14
sh                            se7619_defconfig    gcc-16.2.0
sh                    sh7724_generic_defconfig    clang-24
sh                         sh7785lcr_defconfig    gcc-16.2.0
sh                               ul2_defconfig    gcc-11.5.0
sh                               ul2_defconfig    gcc-16.2.0
sh                           urquell_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261209    gcc-14
sparc                 randconfig-2000-20261210    gcc-11.5.0
sparc                 randconfig-2000-20261211    clang-24
sparc                 randconfig-2001-20261209    gcc-14
sparc                 randconfig-2001-20261210    gcc-11.5.0
sparc                 randconfig-2001-20261211    clang-24
sparc                 randconfig-2002-20261209    gcc-10.5.0
sparc                 randconfig-2002-20261210    clang-17
sparc                 randconfig-2002-20261211    clang-18
sparc                 randconfig-2002-20261211    clang-24
sparc                 randconfig-2003-20261209    gcc-10.5.0
sparc                 randconfig-2003-20261210    clang-17
sparc                 randconfig-2003-20261211    clang-18
sparc                 randconfig-2003-20261211    clang-24
sparc                 randconfig-2200-20261209    gcc-8.5.0  smatch
sparc                 randconfig-2200-20261210    gcc-12.5.0 smatch
sparc                 randconfig-2200-20261211    gcc-13.5.0 smatch
sparc                randconfig-r2101-20261210    clang-18   cocci
sparc                randconfig-r2101-20261210    gcc-9.5.0  cocci
sparc                randconfig-r2103-20261210    clang-18   cocci
sparc                randconfig-r2105-20261210    clang-18   cocci
sparc                randconfig-r2106-20261210    gcc-8.5.0  cocci
sparc                randconfig-r2108-20261209    gcc-10.5.0 cocci
sparc                randconfig-r2300-20261209    gcc-14     sparse
sparc                randconfig-r2300-20261210    gcc-15.3.0 sparse
sparc                randconfig-r2306-20261210    gcc-8.5.0  sparse
sparc                randconfig-r2308-20261210    clang-20   sparse
sparc                randconfig-r2309-20261211    gcc-10.5.0 sparse
sparc                        sparc32_defconfig    gcc-14
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261209    gcc-14
sparc64               randconfig-2000-20261210    gcc-11.5.0
sparc64               randconfig-2000-20261211    clang-24
sparc64               randconfig-2001-20261209    gcc-14
sparc64               randconfig-2001-20261210    gcc-11.5.0
sparc64               randconfig-2001-20261211    clang-24
sparc64               randconfig-2002-20261209    gcc-10.5.0
sparc64               randconfig-2002-20261210    clang-17
sparc64               randconfig-2002-20261211    clang-18
sparc64               randconfig-2002-20261211    clang-24
sparc64               randconfig-2003-20261209    gcc-10.5.0
sparc64               randconfig-2003-20261210    clang-17
sparc64               randconfig-2003-20261211    clang-18
sparc64               randconfig-2003-20261211    clang-24
sparc64               randconfig-2200-20261209    clang-20   smatch
sparc64               randconfig-2200-20261210    clang-20   smatch
sparc64               randconfig-2200-20261210    clang-24   smatch
sparc64               randconfig-2200-20261211    gcc-16.2.0 smatch
sparc64              randconfig-r2104-20261209    clang-24   cocci
sparc64              randconfig-r2105-20261209    gcc-8.5.0  cocci
sparc64              randconfig-r2105-20261211    clang-24   cocci
sparc64              randconfig-r2108-20261211    clang-17   cocci
sparc64              randconfig-r2111-20261210    gcc-9.5.0  cocci
sparc64              randconfig-r2304-20261210    gcc-13.5.0 sparse
sparc64              randconfig-r2306-20261209    gcc-14     sparse
sparc64              randconfig-r2307-20261209    gcc-14     sparse
sparc64              randconfig-r2307-20261210    clang-20   sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261209    gcc-14
um                    randconfig-2000-20261210    gcc-11.5.0
um                    randconfig-2000-20261211    clang-24
um                    randconfig-2001-20261209    gcc-14
um                    randconfig-2001-20261210    gcc-11.5.0
um                    randconfig-2001-20261211    clang-24
um                    randconfig-2002-20261209    gcc-10.5.0
um                    randconfig-2002-20261210    clang-17
um                    randconfig-2002-20261211    clang-18
um                    randconfig-2002-20261211    clang-24
um                    randconfig-2003-20261209    gcc-10.5.0
um                    randconfig-2003-20261210    clang-17
um                    randconfig-2003-20261211    clang-18
um                    randconfig-2003-20261211    clang-24
um                    randconfig-2200-20261209    gcc-14     smatch
um                    randconfig-2200-20261210    clang-24   smatch
um                    randconfig-2200-20261211    gcc-14     smatch
um                   randconfig-r2100-20261210    gcc-16.2.0 cocci
um                   randconfig-r2102-20261211    clang-24   cocci
um                   randconfig-r2104-20261210    gcc-8.5.0  cocci
um                   randconfig-r2107-20261210    gcc-12.5.0 cocci
um                   randconfig-r2108-20261210    gcc-8.5.0  cocci
um                   randconfig-r2109-20261210    gcc-8.5.0  cocci
um                   randconfig-r2111-20261210    gcc-12.5.0 cocci
um                   randconfig-r2303-20261209    gcc-14     sparse
um                   randconfig-r2309-20261210    gcc-14     sparse
um                            x86_64_defconfig    gcc-14
x86_64                            alldefconfig    gcc-14
x86_64                             allnoconfig    clang-24
x86_64      buildonly-randconfig-1000-20261211    gcc-14
x86_64      buildonly-randconfig-1001-20261211    gcc-14
x86_64      buildonly-randconfig-1002-20261211    gcc-14
x86_64      buildonly-randconfig-1003-20261211    gcc-14
x86_64      buildonly-randconfig-1004-20261211    gcc-14
x86_64      buildonly-randconfig-1005-20261211    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                                   kexec    clang-23
x86_64                randconfig-2000-20261209    gcc-14
x86_64                randconfig-2000-20261210    gcc-14
x86_64                randconfig-2000-20261211    gcc-14
x86_64                randconfig-2001-20261209    gcc-14
x86_64                randconfig-2001-20261210    gcc-14
x86_64                randconfig-2001-20261211    gcc-14
x86_64                randconfig-2002-20261209    gcc-14
x86_64                randconfig-2002-20261210    gcc-14
x86_64                randconfig-2002-20261211    gcc-14
x86_64                randconfig-2003-20261209    gcc-14
x86_64                randconfig-2003-20261210    gcc-14
x86_64                randconfig-2003-20261211    gcc-14
x86_64                randconfig-2004-20261209    gcc-14
x86_64                randconfig-2004-20261210    gcc-14
x86_64                randconfig-2004-20261211    gcc-14
x86_64                randconfig-2005-20261209    gcc-14
x86_64                randconfig-2005-20261210    gcc-14
x86_64                randconfig-2005-20261211    gcc-14
x86_64                randconfig-2006-20261209    gcc-12
x86_64                randconfig-2006-20261210    clang-22
x86_64                randconfig-2006-20261211    clang-22
x86_64                randconfig-2007-20261209    gcc-12
x86_64                randconfig-2007-20261210    clang-22
x86_64                randconfig-2007-20261211    clang-22
x86_64                randconfig-2008-20261209    gcc-12
x86_64                randconfig-2008-20261210    clang-22
x86_64                randconfig-2008-20261211    clang-22
x86_64                randconfig-2009-20261209    gcc-12
x86_64                randconfig-2009-20261210    clang-22
x86_64                randconfig-2009-20261211    clang-22
x86_64                randconfig-2010-20261209    gcc-12
x86_64                randconfig-2010-20261210    clang-22
x86_64                randconfig-2010-20261211    clang-22
x86_64                randconfig-2011-20261209    gcc-12
x86_64                randconfig-2011-20261210    clang-22
x86_64                randconfig-2011-20261211    clang-22
x86_64                randconfig-2100-20261209    gcc-13     cocci
x86_64                randconfig-2100-20261210    clang-22   cocci
x86_64                randconfig-2100-20261210    clang-23   cocci
x86_64                randconfig-2100-20261211    gcc-14     cocci
x86_64                randconfig-2101-20261209    gcc-13     cocci
x86_64                randconfig-2101-20261210    clang-22   cocci
x86_64                randconfig-2101-20261210    clang-23   cocci
x86_64                randconfig-2101-20261211    gcc-14     cocci
x86_64                randconfig-2102-20261209    gcc-13     cocci
x86_64                randconfig-2102-20261210    clang-22   cocci
x86_64                randconfig-2102-20261210    clang-23   cocci
x86_64                randconfig-2102-20261211    gcc-14     cocci
x86_64                randconfig-2103-20261209    gcc-13     cocci
x86_64                randconfig-2103-20261210    clang-22   cocci
x86_64                randconfig-2103-20261210    clang-23   cocci
x86_64                randconfig-2103-20261211    gcc-14     cocci
x86_64                randconfig-2104-20261209    gcc-13     cocci
x86_64                randconfig-2104-20261210    clang-22   cocci
x86_64                randconfig-2104-20261210    clang-23   cocci
x86_64                randconfig-2104-20261211    gcc-14     cocci
x86_64                randconfig-2105-20261209    gcc-13     cocci
x86_64                randconfig-2105-20261210    clang-22   cocci
x86_64                randconfig-2105-20261210    clang-23   cocci
x86_64                randconfig-2105-20261211    gcc-14     cocci
x86_64                randconfig-2200-20261209    gcc-14     smatch
x86_64                randconfig-2200-20261210    gcc-14     smatch
x86_64                randconfig-2200-20261211    gcc-14     smatch
x86_64                randconfig-2300-20261209    clang-22   sparse
x86_64                randconfig-2300-20261210    gcc-14     sparse
x86_64                randconfig-2300-20261211    gcc-14     sparse
x86_64                randconfig-2301-20261209    clang-22   sparse
x86_64                randconfig-2301-20261210    gcc-14     sparse
x86_64                randconfig-2301-20261211    gcc-14     sparse
x86_64                randconfig-2302-20261209    clang-22   sparse
x86_64                randconfig-2302-20261210    gcc-14     sparse
x86_64                randconfig-2302-20261211    gcc-14     sparse
x86_64               randconfig-r2102-20261209    clang-24   cocci
x86_64               randconfig-r2103-20261210    gcc-13.5.0 cocci
x86_64               randconfig-r2105-20261210    gcc-13.5.0 cocci
x86_64               randconfig-r2108-20261210    gcc-12.5.0 cocci
x86_64               randconfig-r2301-20261210    gcc-16.2.0 sparse
x86_64               randconfig-r2307-20261209    gcc-14     sparse
x86_64               randconfig-r2310-20261209    gcc-14     sparse
x86_64               randconfig-r2311-20261209    gcc-14     sparse
x86_64               randconfig-r2311-20261210    gcc-11.5.0 sparse
x86_64               randconfig-r2311-20261211    gcc-10.5.0 sparse
x86_64                                rhel-9.4    clang-22
x86_64                                rhel-9.4    clang-23
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    clang-23
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                           rhel-9.4-func    clang-23
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                     rhel-9.4-kselftests    clang-23
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    clang-23
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    clang-23
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-23
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                   audio_kc705_defconfig    gcc-16.2.0
xtensa                           iss_defconfig    gcc-16.2.0
xtensa                   nommu_kc705_defconfig    gcc-11.5.0
xtensa                randconfig-2000-20261209    clang-24
xtensa                randconfig-2000-20261210    gcc-16.2.0
xtensa                randconfig-2000-20261211    gcc-11.5.0
xtensa                randconfig-2001-20261209    clang-24
xtensa                randconfig-2001-20261210    gcc-16.2.0
xtensa                randconfig-2001-20261211    gcc-11.5.0
xtensa                randconfig-2002-20261209    gcc-10.5.0
xtensa                randconfig-2002-20261210    clang-17
xtensa                randconfig-2002-20261211    clang-18
xtensa                randconfig-2002-20261211    clang-24
xtensa                randconfig-2003-20261209    gcc-10.5.0
xtensa                randconfig-2003-20261210    clang-17
xtensa                randconfig-2003-20261211    clang-18
xtensa                randconfig-2003-20261211    clang-24
xtensa                randconfig-2200-20261209    gcc-10.5.0 smatch
xtensa                randconfig-2200-20261210    gcc-8.5.0  smatch
xtensa                randconfig-2200-20261211    gcc-8.5.0  smatch
xtensa               randconfig-r2100-20261209    clang-24   cocci
xtensa               randconfig-r2102-20261210    gcc-9.5.0  cocci
xtensa               randconfig-r2105-20261209    clang-24   cocci
xtensa               randconfig-r2105-20261210    gcc-9.5.0  cocci
xtensa               randconfig-r2106-20261210    gcc-9.5.0  cocci
xtensa               randconfig-r2108-20261209    gcc-8.5.0  cocci
xtensa               randconfig-r2110-20261210    gcc-8.5.0  cocci
xtensa               randconfig-r2111-20261209    gcc-10.5.0 cocci
xtensa               randconfig-r2303-20261210    gcc-9.5.0  sparse
xtensa               randconfig-r2308-20261209    gcc-11.5.0 sparse
xtensa               randconfig-r2309-20261210    gcc-9.5.0  sparse
xtensa               randconfig-r2310-20261210    gcc-11.5.0 sparse
xtensa               randconfig-r2311-20261210    gcc-13.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
