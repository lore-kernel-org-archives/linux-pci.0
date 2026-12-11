Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992220;
	b=zz+3uQyToPpKv0kcZrJ5hQz6vOyBVwgQnZd2KzFsrrQ1sz8H800squXJXLSuBb+6H9cM
	 WgxAhxbP/UKR9NlpHkmCrp1Nvo4lj8MIDq5e5lcLcD8nIN2jf4S7KLEZIgxOwvZAwJDk8
	 GOHanVNSYX76wE90sQZScB2nZ5VeXdo7w/BTZvJOfBTa6YtcKaPOE8VycVRtziHxm2o89
	 /clc1ZTvzuHSPkbRoavA4U7BbTys5VjRQPK9oaet+Mf8zUBssmBiNetCIAyln4hod7F02
	 tzhWfIamwkjP3rQjLyfbkZ9zlsszk4UwK51cC2OXMY+MLFOHn/1tnUiq/WlQ0fSHMhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992220;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=7zuYxBnxKzLazC7oG9qLfr1F+F5rcyFqAO9g3lmgJ6A=;
	b=TngG+/4a6ilZHk00Ax2PG46SBktkjdqX2qri37pIVseqL3dYIL9FQJIEgYW9w+F5D2SJ
	 LD2dcFPxnYyOL/PwsVP+qeT2hsLw+u5pTtz/WqIWv0TrNa7fF1MvdZRqQZxVpb0L3wSnB
	 H+kSwk1Bpz9Z80gAlDLCqRsR4VbMhT5Iv8Lb9vVir49G7pXWGdA6c9k9k3xZkmk52aQJK
	 CXCWA/lX5XMAeVMgvSsCNfJItR5YYLJ1sHsiNb98TqbSSUuwAzR/gZ8NE1j8lSKEwwXlW
	 fCHxeyVJAGo9KvX9NAPrMtBXqJHiL9r7600EXsfp+tWsqEK0+exQXqfC6QhLiGsDRQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZHhTEW5b;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 600D5606A330
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 12:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 600D5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZHhTEW5b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796992219; x=1828528219;
  h=date:from:to:cc:subject:message-id;
  bh=7zuYxBnxKzLazC7oG9qLfr1F+F5rcyFqAO9g3lmgJ6A=;
  b=ZHhTEW5bOLOvcHfY+xDw7MIeiNYU1/yUQABJR4vvHfaKHISU8NCmcNlX
   lhuF1f52ySLkxj6sxpAljXVQMAIP4E+J0bLXYny39J2JUmLYEyQeu8Pby
   JPWdhvcOHq3DpXGfTP/k1gi6xR3BKFF/frzCtcT+SdjUblW9SfoDFe4d2
   6TBbKIXoCpAurFmU5ZVgBiJ66up+tUU3lEI0fjMsHA0vnTBNhfmJMxILF
   uORk4akptPKqWXJdfjQqoggVgbGEsRho5C9h/tc92Oh2gy8W+0K6gEt4R
   g1bvS1z4wtB+OdwlSmpdkpN/Q09o1vDCBUPznRrurKiIfKfEZYzfbjYNV
   w==;
X-CSE-ConnectionGUID: NfVsO/GsRb+TIIYYrCVLNw==
X-CSE-MsgGUID: btkj+jtNSwq57gdPOLmFSg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5916172"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5916172"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 04:30:17 -0800
X-CSE-ConnectionGUID: 2oOL/TbrRAS0QF90fxxWzQ==
X-CSE-MsgGUID: ijpLf+yySkyuzc4YMbkkiQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17549042"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 11 Dec 2026 04:30:17 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbzlN-000000009F9-3B1u;
	Fri, 11 Dec 2026 12:30:13 +0000
Date: Fri, 11 Dec 2026 20:29:36 +0800
From: kernel test robot <lkp@intel.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
Subject: [pci:controller:rzg3s-host] BUILD SUCCESS
 77c9418e785ca61ffe49907b3daed72196194cb8
Message-ID: <20261211202936.OV3d6a7w-lkp@intel.com>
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
branch HEAD: 77c9418e785ca61ffe49907b3daed72196194cb8  PCI: rzg3s-host: Drop read-modify-write approach for the R/W1C registers

elapsed time: 1255m

configs tested: 784
configs skipped: 25

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                             alldefconfig    gcc-16.2.0
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-14
alpha                                defconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261210    gcc-12.5.0
alpha                 randconfig-2000-20261211    gcc-8.5.0
alpha                 randconfig-2001-20261210    gcc-12.5.0
alpha                 randconfig-2001-20261211    gcc-8.5.0
alpha                 randconfig-2200-20261210    gcc-16.2.0 smatch
alpha                 randconfig-2200-20261211    gcc-8.5.0  smatch
alpha                randconfig-r2100-20261210    gcc-9.5.0  cocci
alpha                randconfig-r2102-20261210    gcc-10.5.0 cocci
alpha                randconfig-r2102-20261211    clang-24   cocci
alpha                randconfig-r2103-20261210    gcc-8.5.0  cocci
alpha                randconfig-r2106-20261210    gcc-12.5.0 cocci
alpha                randconfig-r2109-20261211    gcc-10.5.0 cocci
alpha                randconfig-r2110-20261210    gcc-8.5.0  cocci
alpha                randconfig-r2310-20261210    gcc-15.3.0 sparse
alpha                randconfig-r2311-20261210    gcc-16.2.0 sparse
arc                               allmodconfig    clang-24
arc                               allmodconfig    gcc-16.2.0
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    gcc-16.2.0
arc                           axs101_defconfig    gcc-16.2.0
arc                           axs103_defconfig    gcc-16.2.0
arc                                  defconfig    gcc-14
arc                                  defconfig    gcc-16.2.0
arc                      haps_hs_smp_defconfig    gcc-16.2.0
arc                   randconfig-2000-20261210    gcc-16.2.0
arc                   randconfig-2000-20261211    gcc-8.5.0
arc                   randconfig-2001-20261210    gcc-16.2.0
arc                   randconfig-2001-20261211    gcc-8.5.0
arc                   randconfig-2002-20261210    gcc-16.2.0
arc                   randconfig-2002-20261211    gcc-8.5.0
arc                   randconfig-2003-20261210    gcc-16.2.0
arc                   randconfig-2003-20261211    gcc-8.5.0
arc                   randconfig-2004-20261210    gcc-16.2.0
arc                   randconfig-2004-20261211    gcc-8.5.0
arc                   randconfig-2005-20261210    gcc-16.2.0
arc                   randconfig-2005-20261211    gcc-8.5.0
arc                   randconfig-2006-20261210    gcc-16.2.0
arc                   randconfig-2006-20261211    clang-19
arc                   randconfig-2007-20261210    gcc-16.2.0
arc                   randconfig-2007-20261211    clang-19
arc                   randconfig-2200-20261210    gcc-12.5.0 smatch
arc                   randconfig-2200-20261211    gcc-9.5.0  smatch
arc                  randconfig-r2100-20261211    clang-24   cocci
arc                  randconfig-r2101-20261210    gcc-16.2.0 cocci
arc                  randconfig-r2103-20261210    gcc-16.2.0 cocci
arc                  randconfig-r2106-20261210    gcc-11.5.0 cocci
arc                  randconfig-r2107-20261210    gcc-11.5.0 cocci
arc                  randconfig-r2108-20261210    gcc-9.5.0  cocci
arc                  randconfig-r2303-20261210    gcc-12     sparse
arc                  randconfig-r2311-20261210    gcc-14     sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                          at91_dt_defconfig    clang-17
arm                      davinci_all_defconfig    clang-24
arm                                  defconfig    gcc-14
arm                                  defconfig    gcc-16.2.0
arm                             mmp2_defconfig    gcc-16.2.0
arm                         mvebu_v5_defconfig    clang-24
arm                           pxa3xx_defconfig    gcc-16.2.0
arm                           pxa910_defconfig    clang-24
arm                   randconfig-2000-20261210    clang-24
arm                   randconfig-2000-20261211    clang-24
arm                   randconfig-2001-20261210    clang-24
arm                   randconfig-2001-20261211    clang-24
arm                   randconfig-2002-20261210    clang-24
arm                   randconfig-2002-20261211    clang-24
arm                   randconfig-2003-20261210    gcc-16.2.0
arm                   randconfig-2003-20261211    clang-19
arm                   randconfig-2004-20261210    gcc-16.2.0
arm                   randconfig-2004-20261211    clang-19
arm                   randconfig-2005-20261210    gcc-16.2.0
arm                   randconfig-2005-20261211    clang-19
arm                   randconfig-2006-20261210    gcc-16.2.0
arm                   randconfig-2006-20261211    clang-19
arm                   randconfig-2200-20261210    gcc-14.4.0 smatch
arm                   randconfig-2200-20261211    gcc-8.5.0  smatch
arm                  randconfig-r2102-20261210    gcc-9.5.0  cocci
arm                  randconfig-r2106-20261210    clang-20   cocci
arm                  randconfig-r2106-20261211    gcc-15.3.0 cocci
arm                  randconfig-r2302-20261211    clang-24   sparse
arm                  randconfig-r2304-20261210    clang-19   sparse
arm                         shmobile_defconfig    clang-24
arm                        spear13xx_defconfig    gcc-16.2.0
arm                         spear3xx_defconfig    gcc-16.2.0
arm                            tegra_defconfig    gcc-16.2.0
arm                        versatile_defconfig    gcc-16.2.0
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-14
arm64                                defconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261210    clang-24
arm64                 randconfig-2000-20261211    clang-24
arm64                 randconfig-2001-20261210    clang-24
arm64                 randconfig-2001-20261211    clang-24
arm64                 randconfig-2002-20261210    clang-24
arm64                 randconfig-2002-20261211    clang-24
arm64                 randconfig-2003-20261210    gcc-16.2.0
arm64                 randconfig-2003-20261211    gcc-9.5.0
arm64                 randconfig-2004-20261210    gcc-16.2.0
arm64                 randconfig-2004-20261211    gcc-9.5.0
arm64                 randconfig-2005-20261210    gcc-16.2.0
arm64                 randconfig-2005-20261211    gcc-9.5.0
arm64                 randconfig-2006-20261210    gcc-16.2.0
arm64                 randconfig-2006-20261211    gcc-9.5.0
arm64                 randconfig-2200-20261210    gcc-8.5.0  smatch
arm64                randconfig-r2100-20261210    gcc-9.5.0  cocci
arm64                randconfig-r2102-20261210    gcc-8.5.0  cocci
arm64                randconfig-r2103-20261211    clang-24   cocci
arm64                randconfig-r2104-20261210    clang-18   cocci
arm64                randconfig-r2105-20261210    clang-18   cocci
arm64                randconfig-r2106-20261211    clang-17   cocci
arm64                randconfig-r2111-20261210    gcc-12.5.0 cocci
arm64                randconfig-r2111-20261211    gcc-10.5.0 cocci
arm64                randconfig-r2306-20261211    gcc-10.5.0 sparse
arm64                randconfig-r2311-20261210    gcc-10.5.0 sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-14
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261210    gcc-16.2.0
csky                  randconfig-2000-20261211    gcc-11.5.0
csky                  randconfig-2001-20261210    gcc-16.2.0
csky                  randconfig-2001-20261211    gcc-11.5.0
csky                  randconfig-2002-20261210    gcc-16.2.0
csky                  randconfig-2002-20261211    gcc-9.5.0
csky                  randconfig-2003-20261210    gcc-16.2.0
csky                  randconfig-2003-20261211    gcc-9.5.0
csky                  randconfig-2200-20261210    gcc-16.2.0 smatch
csky                  randconfig-2200-20261211    gcc-9.5.0  smatch
hexagon                           alldefconfig    gcc-16.2.0
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-14
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261210    gcc-16.2.0
hexagon               randconfig-2000-20261211    gcc-11.5.0
hexagon               randconfig-2001-20261210    gcc-16.2.0
hexagon               randconfig-2001-20261211    gcc-11.5.0
hexagon               randconfig-2002-20261210    clang-24
hexagon               randconfig-2002-20261211    clang-24
hexagon               randconfig-2003-20261210    clang-24
hexagon               randconfig-2003-20261211    clang-24
hexagon               randconfig-2200-20261210    clang-17   smatch
hexagon               randconfig-2200-20261210    clang-24   smatch
hexagon               randconfig-2200-20261211    clang-20   smatch
hexagon              randconfig-r2100-20261211    clang-24   cocci
hexagon              randconfig-r2101-20261211    gcc-8.5.0  cocci
hexagon              randconfig-r2102-20261210    clang-18   cocci
hexagon              randconfig-r2102-20261211    clang-24   cocci
hexagon              randconfig-r2104-20261211    clang-24   cocci
hexagon              randconfig-r2306-20261210    gcc-14     sparse
hexagon              randconfig-r2307-20261210    gcc-16.2.0 sparse
hexagon              randconfig-r2307-20261211    gcc-10.5.0 sparse
hexagon              randconfig-r2308-20261211    gcc-10.5.0 sparse
hexagon              randconfig-r2310-20261210    clang-24   sparse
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
i386                  randconfig-2000-20261210    gcc-14
i386                  randconfig-2000-20261211    clang-22
i386                  randconfig-2001-20261210    gcc-14
i386                  randconfig-2001-20261211    clang-22
i386                  randconfig-2002-20261210    gcc-14
i386                  randconfig-2002-20261211    clang-22
i386                  randconfig-2003-20261210    gcc-14
i386                  randconfig-2003-20261211    clang-22
i386                  randconfig-2004-20261210    gcc-14
i386                  randconfig-2004-20261211    clang-22
i386                  randconfig-2005-20261210    gcc-14
i386                  randconfig-2005-20261211    clang-22
i386                  randconfig-2006-20261210    gcc-14
i386                  randconfig-2006-20261211    gcc-14
i386                  randconfig-2007-20261210    gcc-14
i386                  randconfig-2007-20261211    gcc-14
i386                  randconfig-2008-20261210    gcc-14
i386                  randconfig-2008-20261211    gcc-14
i386                  randconfig-2009-20261210    gcc-14
i386                  randconfig-2009-20261211    gcc-14
i386                  randconfig-2010-20261210    gcc-14
i386                  randconfig-2010-20261211    gcc-14
i386                  randconfig-2011-20261210    gcc-14
i386                  randconfig-2011-20261211    gcc-14
i386                  randconfig-2012-20261210    gcc-14
i386                  randconfig-2012-20261211    gcc-14
i386                  randconfig-2100-20261210    gcc-14     cocci
i386                  randconfig-2100-20261211    clang-22   cocci
i386                  randconfig-2100-20261211    clang-23   cocci
i386                  randconfig-2101-20261210    gcc-14     cocci
i386                  randconfig-2101-20261211    clang-22   cocci
i386                  randconfig-2101-20261211    clang-23   cocci
i386                  randconfig-2102-20261210    gcc-14     cocci
i386                  randconfig-2102-20261211    clang-22   cocci
i386                  randconfig-2102-20261211    clang-23   cocci
i386                  randconfig-2103-20261210    gcc-14     cocci
i386                  randconfig-2103-20261211    clang-22   cocci
i386                  randconfig-2103-20261211    clang-23   cocci
i386                  randconfig-2104-20261210    gcc-14     cocci
i386                  randconfig-2104-20261211    clang-22   cocci
i386                  randconfig-2104-20261211    clang-23   cocci
i386                  randconfig-2105-20261210    gcc-14     cocci
i386                  randconfig-2105-20261211    clang-22   cocci
i386                  randconfig-2105-20261211    clang-23   cocci
i386                  randconfig-2200-20261210    gcc-12     smatch
i386                  randconfig-2200-20261211    clang-22   smatch
i386                  randconfig-2200-20261211    clang-23   smatch
i386                  randconfig-2300-20261211    gcc-14     sparse
i386                  randconfig-2301-20261210    gcc-14     sparse
i386                  randconfig-2301-20261211    gcc-14     sparse
i386                  randconfig-2302-20261211    gcc-14     sparse
i386                 randconfig-r2100-20261211    clang-24   cocci
i386                 randconfig-r2107-20261211    clang-17   cocci
i386                 randconfig-r2107-20261211    gcc-15.3.0 cocci
i386                 randconfig-r2108-20261210    gcc-9.5.0  cocci
i386                 randconfig-r2108-20261211    gcc-8.5.0  cocci
i386                 randconfig-r2111-20261210    gcc-12.5.0 cocci
i386                 randconfig-r2305-20261211    clang-24   sparse
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-2000-20261210    gcc-8.5.0
loongarch             randconfig-2000-20261211    gcc-9.5.0
loongarch             randconfig-2001-20261210    gcc-8.5.0
loongarch             randconfig-2001-20261211    gcc-9.5.0
loongarch             randconfig-2002-20261210    clang-24
loongarch             randconfig-2002-20261211    clang-24
loongarch             randconfig-2003-20261210    clang-24
loongarch             randconfig-2003-20261211    clang-24
loongarch             randconfig-2200-20261210    gcc-16.2.0 smatch
loongarch             randconfig-2200-20261211    clang-21   smatch
loongarch            randconfig-r2100-20261211    clang-24   cocci
loongarch            randconfig-r2101-20261211    clang-24   cocci
loongarch            randconfig-r2102-20261211    gcc-8.5.0  cocci
loongarch            randconfig-r2104-20261211    gcc-16.2.0 cocci
loongarch            randconfig-r2107-20261210    gcc-9.5.0  cocci
loongarch            randconfig-r2111-20261210    gcc-8.5.0  cocci
loongarch            randconfig-r2302-20261210    clang-19   sparse
loongarch            randconfig-r2305-20261210    gcc-12     sparse
loongarch            randconfig-r2306-20261211    gcc-16.2.0 sparse
loongarch            randconfig-r2308-20261210    clang-24   sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                              allyesconfig    gcc-16.2.0
m68k                           amiga_defconfig    clang-24
m68k                                 defconfig    clang-24
m68k                        m5235evb_defconfig    clang-17
m68k                         m5272c3_defconfig    clang-17
m68k                        m5275evb_defconfig    gcc-16.2.0
m68k                       m54418evb_defconfig    clang-17
m68k                       m54418evb_defconfig    clang-24
m68k                         mvme147_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261210    gcc-12.5.0
m68k                  randconfig-2000-20261211    gcc-8.5.0
m68k                  randconfig-2001-20261210    gcc-12.5.0
m68k                  randconfig-2001-20261211    gcc-8.5.0
m68k                  randconfig-2200-20261210    gcc-13.5.0 smatch
m68k                  randconfig-2200-20261211    gcc-16.2.0 smatch
m68k                 randconfig-r2100-20261210    gcc-10.5.0 cocci
m68k                 randconfig-r2100-20261211    gcc-16.2.0 cocci
m68k                 randconfig-r2105-20261210    gcc-9.5.0  cocci
m68k                 randconfig-r2106-20261210    gcc-8.5.0  cocci
m68k                 randconfig-r2108-20261210    gcc-8.5.0  cocci
m68k                 randconfig-r2109-20261211    gcc-15.3.0 cocci
m68k                 randconfig-r2300-20261210    clang-19   sparse
m68k                 randconfig-r2301-20261210    clang-22   sparse
m68k                 randconfig-r2302-20261210    clang-22   sparse
m68k                 randconfig-r2302-20261210    gcc-12     sparse
m68k                            virt_defconfig    gcc-16.2.0
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261210    gcc-12.5.0
microblaze            randconfig-2000-20261211    gcc-8.5.0
microblaze            randconfig-2001-20261210    gcc-12.5.0
microblaze            randconfig-2001-20261211    gcc-8.5.0
microblaze            randconfig-2200-20261210    gcc-8.5.0  smatch
microblaze            randconfig-2200-20261211    gcc-9.5.0  smatch
microblaze           randconfig-r2104-20261210    gcc-10.5.0 cocci
microblaze           randconfig-r2106-20261211    gcc-10.5.0 cocci
microblaze           randconfig-r2109-20261210    clang-20   cocci
microblaze           randconfig-r2109-20261211    clang-17   cocci
microblaze           randconfig-r2110-20261210    gcc-11.5.0 cocci
microblaze           randconfig-r2300-20261210    gcc-12     sparse
microblaze           randconfig-r2301-20261210    gcc-12     sparse
microblaze           randconfig-r2308-20261210    gcc-10.5.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                         bcm47xx_defconfig    gcc-16.2.0
mips                      cu1830-neo_defconfig    gcc-16.2.0
mips                  decstation_r4k_defconfig    gcc-16.2.0
mips                      eyeq6lplus_defconfig    gcc-16.2.0
mips                            gcw0_defconfig    clang-24
mips                            ip28_defconfig    gcc-16.2.0
mips                            ip30_defconfig    clang-24
mips                            ip32_defconfig    clang-17
mips                   maltasmvp_eva_defconfig    gcc-16.2.0
mips                       pic32mzda_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261210    gcc-8.5.0
mips                  randconfig-2000-20261211    gcc-15.3.0
mips                  randconfig-2001-20261210    gcc-8.5.0
mips                  randconfig-2001-20261211    gcc-15.3.0
mips                  randconfig-2002-20261210    gcc-8.5.0
mips                  randconfig-2002-20261211    gcc-15.3.0
mips                  randconfig-2200-20261210    gcc-8.5.0  smatch
mips                  randconfig-2200-20261211    clang-18   smatch
mips                  randconfig-2200-20261211    clang-24   smatch
mips                 randconfig-r2100-20261211    gcc-8.5.0  cocci
mips                 randconfig-r2105-20261211    clang-24   cocci
mips                 randconfig-r2109-20261210    gcc-11.5.0 cocci
mips                 randconfig-r2110-20261211    gcc-10.5.0 cocci
mips                 randconfig-r2304-20261210    gcc-15.3.0 sparse
mips                 randconfig-r2306-20261210    gcc-16.2.0 sparse
mips                 randconfig-r2310-20261210    gcc-16.2.0 sparse
mips                 randconfig-r2311-20261211    gcc-16.2.0 sparse
mips                            xway_defconfig    clang-17
nios2                          3c120_defconfig    gcc-16.2.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261210    gcc-8.5.0
nios2                 randconfig-2000-20261211    gcc-9.5.0
nios2                 randconfig-2001-20261210    gcc-8.5.0
nios2                 randconfig-2001-20261211    gcc-9.5.0
nios2                 randconfig-2002-20261210    clang-24
nios2                 randconfig-2002-20261211    clang-24
nios2                 randconfig-2003-20261210    clang-24
nios2                 randconfig-2003-20261211    clang-24
nios2                 randconfig-2200-20261210    gcc-11.5.0 smatch
nios2                 randconfig-2200-20261211    gcc-8.5.0  smatch
nios2                randconfig-r2103-20261211    clang-24   cocci
nios2                randconfig-r2104-20261211    clang-24   cocci
nios2                randconfig-r2106-20261210    gcc-9.5.0  cocci
nios2                randconfig-r2107-20261210    gcc-12.5.0 cocci
nios2                randconfig-r2108-20261211    gcc-10.5.0 cocci
nios2                randconfig-r2109-20261211    gcc-8.5.0  cocci
nios2                randconfig-r2110-20261210    clang-20   cocci
nios2                randconfig-r2111-20261211    gcc-15.3.0 cocci
nios2                randconfig-r2303-20261210    gcc-11.5.0 sparse
nios2                randconfig-r2307-20261211    gcc-16.2.0 sparse
openrisc                          alldefconfig    gcc-16.2.0
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc                   or1klitex_defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261210    gcc-8.5.0
openrisc              randconfig-2000-20261211    gcc-15.3.0
openrisc              randconfig-2001-20261210    gcc-8.5.0
openrisc              randconfig-2001-20261211    gcc-15.3.0
openrisc              randconfig-2002-20261210    gcc-8.5.0
openrisc              randconfig-2002-20261211    gcc-15.3.0
openrisc              randconfig-2200-20261210    gcc-16.2.0 smatch
openrisc              randconfig-2200-20261211    gcc-9.5.0  smatch
openrisc             randconfig-r2101-20261211    clang-24   cocci
openrisc             randconfig-r2103-20261210    gcc-9.5.0  cocci
openrisc             randconfig-r2103-20261211    gcc-8.5.0  cocci
openrisc             randconfig-r2104-20261211    clang-24   cocci
openrisc             randconfig-r2107-20261211    gcc-8.5.0  cocci
openrisc             randconfig-r2108-20261210    clang-20   cocci
openrisc             randconfig-r2108-20261210    gcc-12.5.0 cocci
openrisc             randconfig-r2302-20261210    gcc-11.5.0 sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-2000-20261210    gcc-8.5.0
parisc                randconfig-2000-20261211    gcc-9.5.0
parisc                randconfig-2001-20261210    gcc-8.5.0
parisc                randconfig-2001-20261211    gcc-9.5.0
parisc                randconfig-2002-20261210    gcc-15.3.0
parisc                randconfig-2002-20261211    gcc-10.5.0
parisc                randconfig-2003-20261210    gcc-15.3.0
parisc                randconfig-2003-20261211    gcc-10.5.0
parisc                randconfig-2200-20261210    gcc-8.5.0  smatch
parisc                randconfig-2200-20261211    gcc-15.3.0 smatch
parisc               randconfig-r2101-20261211    gcc-16.2.0 cocci
parisc               randconfig-r2103-20261210    clang-18   cocci
parisc               randconfig-r2103-20261210    gcc-10.5.0 cocci
parisc               randconfig-r2104-20261211    clang-24   cocci
parisc               randconfig-r2105-20261211    gcc-16.2.0 cocci
parisc               randconfig-r2107-20261210    gcc-8.5.0  cocci
parisc               randconfig-r2108-20261210    gcc-12.5.0 cocci
parisc               randconfig-r2110-20261210    gcc-12.5.0 cocci
parisc               randconfig-r2110-20261211    gcc-8.5.0  cocci
parisc               randconfig-r2111-20261211    gcc-8.5.0  cocci
parisc               randconfig-r2301-20261210    clang-19   sparse
parisc               randconfig-r2305-20261210    gcc-11.5.0 sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                     amigaone_defconfig    gcc-16.2.0
powerpc                       bamboo_defconfig    gcc-16.2.0
powerpc                    bluestone_defconfig    gcc-16.2.0
powerpc                       cm5200_defconfig    clang-24
powerpc                    currituck_defconfig    gcc-16.2.0
powerpc                        ebony_defconfig    clang-24
powerpc                       ep88xc_defconfig    clang-24
powerpc                       katmai_defconfig    clang-24
powerpc                      ksi8560_defconfig    gcc-16.2.0
powerpc                    motionpro_defconfig    gcc-16.2.0
powerpc                      mpc5200_defconfig    clang-17
powerpc                  mpc8315_rdb_defconfig    gcc-16.2.0
powerpc                  mpc837x_rdb_defconfig    clang-24
powerpc                      ppa8548_defconfig    clang-24
powerpc                      ppa8548_defconfig    gcc-16.2.0
powerpc               randconfig-2000-20261210    gcc-10.5.0
powerpc               randconfig-2000-20261211    gcc-16.2.0
powerpc               randconfig-2001-20261210    gcc-10.5.0
powerpc               randconfig-2001-20261211    gcc-16.2.0
powerpc               randconfig-2002-20261210    gcc-10.5.0
powerpc               randconfig-2002-20261211    gcc-16.2.0
powerpc               randconfig-2003-20261210    gcc-15.3.0
powerpc               randconfig-2003-20261211    gcc-10.5.0
powerpc               randconfig-2004-20261210    gcc-15.3.0
powerpc               randconfig-2004-20261211    gcc-10.5.0
powerpc               randconfig-2200-20261210    clang-17   smatch
powerpc               randconfig-2200-20261210    clang-24   smatch
powerpc               randconfig-2200-20261211    clang-17   smatch
powerpc              randconfig-r2101-20261211    clang-24   cocci
powerpc              randconfig-r2102-20261210    gcc-16.2.0 cocci
powerpc              randconfig-r2105-20261210    gcc-8.5.0  cocci
powerpc              randconfig-r2108-20261211    gcc-15.3.0 cocci
powerpc              randconfig-r2109-20261210    gcc-9.5.0  cocci
powerpc              randconfig-r2111-20261210    clang-20   cocci
powerpc              randconfig-r2111-20261211    clang-17   cocci
powerpc              randconfig-r2307-20261210    gcc-14     sparse
powerpc              randconfig-r2308-20261210    gcc-16.2.0 sparse
powerpc                      redwood_defconfig    gcc-16.2.0
powerpc                      tqm8548_defconfig    clang-24
powerpc                      tqm8560_defconfig    clang-24
powerpc                      tqm8560_defconfig    gcc-16.2.0
powerpc                       tqm8xx_defconfig    gcc-16.2.0
powerpc64             randconfig-2000-20261210    gcc-10.5.0
powerpc64             randconfig-2000-20261211    gcc-16.2.0
powerpc64             randconfig-2001-20261210    gcc-10.5.0
powerpc64             randconfig-2001-20261211    gcc-16.2.0
powerpc64             randconfig-2002-20261210    gcc-10.5.0
powerpc64             randconfig-2002-20261211    gcc-16.2.0
powerpc64             randconfig-2003-20261210    gcc-15.3.0
powerpc64             randconfig-2003-20261211    gcc-10.5.0
powerpc64             randconfig-2004-20261210    gcc-15.3.0
powerpc64             randconfig-2004-20261211    gcc-10.5.0
powerpc64             randconfig-2200-20261210    gcc-11.5.0 smatch
powerpc64             randconfig-2200-20261211    clang-24   smatch
powerpc64            randconfig-r2101-20261210    gcc-9.5.0  cocci
powerpc64            randconfig-r2103-20261211    clang-24   cocci
powerpc64            randconfig-r2105-20261211    gcc-8.5.0  cocci
powerpc64            randconfig-r2109-20261210    gcc-9.5.0  cocci
powerpc64            randconfig-r2110-20261211    clang-17   cocci
powerpc64            randconfig-r2302-20261210    gcc-15.3.0 sparse
powerpc64            randconfig-r2303-20261210    gcc-15.3.0 sparse
powerpc64            randconfig-r2307-20261210    gcc-16.2.0 sparse
powerpc64            randconfig-r2309-20261210    gcc-16.2.0 sparse
riscv                             alldefconfig    gcc-16.2.0
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261210    gcc-13.5.0
riscv                 randconfig-2000-20261211    clang-24
riscv                 randconfig-2001-20261210    gcc-13.5.0
riscv                 randconfig-2001-20261211    clang-24
riscv                 randconfig-2002-20261210    gcc-13.5.0
riscv                 randconfig-2002-20261211    clang-24
riscv                 randconfig-2003-20261210    gcc-13.5.0
riscv                 randconfig-2003-20261211    clang-24
riscv                 randconfig-2004-20261210    gcc-13.5.0
riscv                 randconfig-2004-20261211    clang-24
riscv                 randconfig-2005-20261210    gcc-13.5.0
riscv                 randconfig-2005-20261211    clang-24
riscv                 randconfig-2006-20261210    clang-17
riscv                 randconfig-2006-20261210    clang-24
riscv                 randconfig-2006-20261211    clang-24
riscv                 randconfig-2007-20261210    clang-17
riscv                 randconfig-2007-20261210    clang-24
riscv                 randconfig-2007-20261211    clang-24
riscv                 randconfig-2200-20261210    clang-24   smatch
riscv                 randconfig-2200-20261211    gcc-12.5.0 smatch
riscv                randconfig-r2101-20261211    clang-24   cocci
riscv                randconfig-r2104-20261210    gcc-9.5.0  cocci
riscv                randconfig-r2105-20261210    gcc-9.5.0  cocci
riscv                randconfig-r2106-20261210    gcc-9.5.0  cocci
riscv                randconfig-r2109-20261210    gcc-12.5.0 cocci
riscv                randconfig-r2300-20261210    clang-22   sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261210    gcc-11.5.0
s390                  randconfig-2000-20261211    gcc-14.4.0
s390                  randconfig-2001-20261210    gcc-11.5.0
s390                  randconfig-2001-20261211    gcc-14.4.0
s390                  randconfig-2002-20261210    gcc-11.5.0
s390                  randconfig-2002-20261211    gcc-14.4.0
s390                  randconfig-2003-20261210    gcc-11.5.0
s390                  randconfig-2003-20261211    gcc-14.4.0
s390                  randconfig-2004-20261210    gcc-11.5.0
s390                  randconfig-2004-20261211    gcc-14.4.0
s390                  randconfig-2005-20261210    gcc-11.5.0
s390                  randconfig-2005-20261211    gcc-14.4.0
s390                  randconfig-2006-20261210    clang-17
s390                  randconfig-2006-20261210    clang-24
s390                  randconfig-2006-20261211    clang-24
s390                  randconfig-2007-20261210    clang-17
s390                  randconfig-2007-20261210    clang-24
s390                  randconfig-2007-20261211    clang-24
s390                  randconfig-2200-20261210    clang-17   smatch
s390                  randconfig-2200-20261210    clang-18   smatch
s390                  randconfig-2200-20261211    gcc-8.5.0  smatch
s390                 randconfig-r2102-20261211    clang-24   cocci
s390                 randconfig-r2103-20261211    gcc-16.2.0 cocci
s390                 randconfig-r2107-20261210    gcc-9.5.0  cocci
s390                 randconfig-r2111-20261210    gcc-11.5.0 cocci
s390                 randconfig-r2301-20261210    gcc-15.3.0 sparse
s390                 randconfig-r2308-20261211    gcc-16.2.0 sparse
s390                 randconfig-r2309-20261211    gcc-16.2.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                 ecovec24-romimage_defconfig    clang-24
sh                           kfr2r09_defconfig    gcc-16.2.0
sh                             migor_defconfig    gcc-16.2.0
sh                           r7785rp_defconfig    clang-17
sh                    randconfig-2000-20261210    gcc-10.5.0
sh                    randconfig-2000-20261211    gcc-16.2.0
sh                    randconfig-2001-20261210    gcc-10.5.0
sh                    randconfig-2001-20261211    gcc-16.2.0
sh                    randconfig-2002-20261210    gcc-10.5.0
sh                    randconfig-2002-20261211    gcc-16.2.0
sh                    randconfig-2003-20261210    gcc-10.5.0
sh                    randconfig-2003-20261211    gcc-16.2.0
sh                    randconfig-2004-20261210    gcc-10.5.0
sh                    randconfig-2004-20261211    gcc-16.2.0
sh                    randconfig-2005-20261210    gcc-10.5.0
sh                    randconfig-2005-20261211    gcc-16.2.0
sh                    randconfig-2006-20261210    clang-17
sh                    randconfig-2006-20261210    clang-24
sh                    randconfig-2006-20261211    clang-24
sh                    randconfig-2007-20261210    clang-17
sh                    randconfig-2007-20261210    clang-24
sh                    randconfig-2007-20261211    clang-24
sh                    randconfig-2200-20261210    gcc-16.2.0 smatch
sh                    randconfig-2200-20261211    gcc-13.5.0 smatch
sh                   randconfig-r2100-20261210    gcc-16.2.0 cocci
sh                   randconfig-r2101-20261210    gcc-9.5.0  cocci
sh                   randconfig-r2110-20261210    gcc-9.5.0  cocci
sh                   randconfig-r2301-20261210    gcc-11.5.0 sparse
sh                   randconfig-r2304-20261211    clang-24   sparse
sh                   randconfig-r2307-20261210    clang-24   sparse
sh                   randconfig-r2309-20261210    gcc-10.5.0 sparse
sh                   randconfig-r2310-20261210    gcc-16.2.0 sparse
sh                   randconfig-r2310-20261211    gcc-10.5.0 sparse
sh                           rsk7201_defconfig    clang-24
sh                           rsk7264_defconfig    clang-24
sh                           rsk7269_defconfig    clang-24
sh                       rts7751r2d1_defconfig    gcc-16.2.0
sh                           sdk7780_defconfig    gcc-16.2.0
sh                    secureedge5410_defconfig    clang-24
sh                    secureedge5410_defconfig    gcc-16.2.0
sh                      sh7710voipgw_defconfig    gcc-16.2.0
sh                         sh7757lcr_defconfig    gcc-16.2.0
sh                              shx3_defconfig    clang-24
sh                               ul2_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261210    gcc-11.5.0
sparc                 randconfig-2000-20261211    clang-24
sparc                 randconfig-2001-20261210    gcc-11.5.0
sparc                 randconfig-2001-20261211    clang-24
sparc                 randconfig-2002-20261210    clang-17
sparc                 randconfig-2002-20261211    clang-18
sparc                 randconfig-2002-20261211    clang-24
sparc                 randconfig-2003-20261210    clang-17
sparc                 randconfig-2003-20261211    clang-18
sparc                 randconfig-2003-20261211    clang-24
sparc                 randconfig-2200-20261210    gcc-12.5.0 smatch
sparc                 randconfig-2200-20261211    gcc-13.5.0 smatch
sparc                randconfig-r2101-20261210    gcc-10.5.0 cocci
sparc                randconfig-r2102-20261211    gcc-16.2.0 cocci
sparc                randconfig-r2104-20261210    gcc-16.2.0 cocci
sparc                randconfig-r2104-20261211    gcc-8.5.0  cocci
sparc                randconfig-r2107-20261211    gcc-10.5.0 cocci
sparc                randconfig-r2110-20261210    gcc-9.5.0  cocci
sparc                randconfig-r2300-20261210    gcc-15.3.0 sparse
sparc                randconfig-r2303-20261210    clang-22   sparse
sparc                randconfig-r2303-20261211    clang-24   sparse
sparc                randconfig-r2308-20261210    gcc-15.3.0 sparse
sparc                randconfig-r2309-20261211    gcc-10.5.0 sparse
sparc                randconfig-r2310-20261211    gcc-16.2.0 sparse
sparc                randconfig-r2311-20261210    gcc-16.2.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261210    gcc-11.5.0
sparc64               randconfig-2000-20261211    clang-24
sparc64               randconfig-2001-20261210    gcc-11.5.0
sparc64               randconfig-2001-20261211    clang-24
sparc64               randconfig-2002-20261210    clang-17
sparc64               randconfig-2002-20261211    clang-18
sparc64               randconfig-2002-20261211    clang-24
sparc64               randconfig-2003-20261210    clang-17
sparc64               randconfig-2003-20261211    clang-18
sparc64               randconfig-2003-20261211    clang-24
sparc64               randconfig-2200-20261210    clang-24   smatch
sparc64               randconfig-2200-20261211    gcc-16.2.0 smatch
sparc64              randconfig-r2100-20261210    clang-18   cocci
sparc64              randconfig-r2105-20261210    gcc-10.5.0 cocci
sparc64              randconfig-r2105-20261210    gcc-16.2.0 cocci
sparc64              randconfig-r2105-20261211    clang-24   cocci
sparc64              randconfig-r2108-20261211    clang-17   cocci
sparc64              randconfig-r2300-20261210    gcc-11.5.0 sparse
sparc64              randconfig-r2300-20261211    clang-24   sparse
sparc64              randconfig-r2303-20261210    clang-19   sparse
sparc64              randconfig-r2306-20261210    gcc-15.3.0 sparse
sparc64              randconfig-r2307-20261210    gcc-10.5.0 sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    clang-24
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261210    gcc-11.5.0
um                    randconfig-2000-20261211    clang-24
um                    randconfig-2001-20261210    gcc-11.5.0
um                    randconfig-2001-20261211    clang-24
um                    randconfig-2002-20261210    clang-17
um                    randconfig-2002-20261211    clang-18
um                    randconfig-2002-20261211    clang-24
um                    randconfig-2003-20261210    clang-17
um                    randconfig-2003-20261211    clang-18
um                    randconfig-2003-20261211    clang-24
um                    randconfig-2200-20261210    clang-24   smatch
um                    randconfig-2200-20261211    gcc-14     smatch
um                   randconfig-r2101-20261210    gcc-8.5.0  cocci
um                   randconfig-r2102-20261210    gcc-9.5.0  cocci
um                   randconfig-r2102-20261211    clang-24   cocci
um                   randconfig-r2104-20261210    gcc-8.5.0  cocci
um                   randconfig-r2105-20261211    clang-24   cocci
um                   randconfig-r2106-20261210    gcc-12.5.0 cocci
um                   randconfig-r2107-20261210    clang-20   cocci
um                   randconfig-r2107-20261210    gcc-12.5.0 cocci
um                   randconfig-r2109-20261210    gcc-8.5.0  cocci
um                   randconfig-r2111-20261210    gcc-9.5.0  cocci
um                   randconfig-r2301-20261211    clang-24   sparse
um                   randconfig-r2306-20261210    clang-24   sparse
um                   randconfig-r2306-20261210    gcc-16.2.0 sparse
um                   randconfig-r2310-20261210    gcc-14     sparse
um                   randconfig-r2311-20261210    gcc-15.3.0 sparse
um                            x86_64_defconfig    gcc-14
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
x86_64                randconfig-2000-20261210    gcc-14
x86_64                randconfig-2000-20261211    gcc-14
x86_64                randconfig-2001-20261210    gcc-14
x86_64                randconfig-2001-20261211    gcc-14
x86_64                randconfig-2002-20261210    gcc-14
x86_64                randconfig-2002-20261211    gcc-14
x86_64                randconfig-2003-20261210    gcc-14
x86_64                randconfig-2003-20261211    gcc-14
x86_64                randconfig-2004-20261210    gcc-14
x86_64                randconfig-2004-20261211    gcc-14
x86_64                randconfig-2005-20261210    gcc-14
x86_64                randconfig-2005-20261211    gcc-14
x86_64                randconfig-2006-20261210    clang-22
x86_64                randconfig-2006-20261210    clang-23
x86_64                randconfig-2006-20261211    clang-22
x86_64                randconfig-2006-20261211    clang-23
x86_64                randconfig-2007-20261210    clang-22
x86_64                randconfig-2007-20261210    clang-23
x86_64                randconfig-2007-20261211    clang-22
x86_64                randconfig-2007-20261211    clang-23
x86_64                randconfig-2008-20261210    clang-22
x86_64                randconfig-2008-20261210    clang-23
x86_64                randconfig-2008-20261211    clang-22
x86_64                randconfig-2008-20261211    clang-23
x86_64                randconfig-2009-20261210    clang-22
x86_64                randconfig-2009-20261210    clang-23
x86_64                randconfig-2009-20261211    clang-22
x86_64                randconfig-2009-20261211    clang-23
x86_64                randconfig-2010-20261210    clang-22
x86_64                randconfig-2010-20261210    clang-23
x86_64                randconfig-2010-20261211    clang-22
x86_64                randconfig-2010-20261211    clang-23
x86_64                randconfig-2011-20261210    clang-22
x86_64                randconfig-2011-20261210    clang-23
x86_64                randconfig-2011-20261211    clang-22
x86_64                randconfig-2011-20261211    clang-23
x86_64                randconfig-2100-20261210    clang-22   cocci
x86_64                randconfig-2100-20261210    clang-23   cocci
x86_64                randconfig-2100-20261211    gcc-14     cocci
x86_64                randconfig-2101-20261210    clang-22   cocci
x86_64                randconfig-2101-20261210    clang-23   cocci
x86_64                randconfig-2101-20261211    gcc-14     cocci
x86_64                randconfig-2102-20261210    clang-22   cocci
x86_64                randconfig-2102-20261210    clang-23   cocci
x86_64                randconfig-2102-20261211    gcc-14     cocci
x86_64                randconfig-2103-20261210    clang-22   cocci
x86_64                randconfig-2103-20261210    clang-23   cocci
x86_64                randconfig-2103-20261211    gcc-14     cocci
x86_64                randconfig-2104-20261210    clang-22   cocci
x86_64                randconfig-2104-20261210    clang-23   cocci
x86_64                randconfig-2104-20261211    gcc-14     cocci
x86_64                randconfig-2105-20261210    clang-22   cocci
x86_64                randconfig-2105-20261210    clang-23   cocci
x86_64                randconfig-2105-20261211    gcc-14     cocci
x86_64                randconfig-2200-20261210    gcc-14     smatch
x86_64                randconfig-2200-20261211    gcc-14     smatch
x86_64                randconfig-2300-20261210    gcc-14     sparse
x86_64                randconfig-2300-20261211    gcc-14     sparse
x86_64                randconfig-2301-20261210    gcc-14     sparse
x86_64                randconfig-2301-20261211    gcc-14     sparse
x86_64                randconfig-2302-20261210    gcc-14     sparse
x86_64                randconfig-2302-20261211    gcc-14     sparse
x86_64               randconfig-r2100-20261210    gcc-8.5.0  cocci
x86_64               randconfig-r2101-20261210    clang-18   cocci
x86_64               randconfig-r2103-20261210    gcc-9.5.0  cocci
x86_64               randconfig-r2103-20261211    clang-24   cocci
x86_64               randconfig-r2304-20261210    gcc-12     sparse
x86_64               randconfig-r2305-20261210    clang-22   sparse
x86_64               randconfig-r2305-20261210    gcc-15.3.0 sparse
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
xtensa                   cadence_csp_defconfig    clang-24
xtensa                   cadence_csp_defconfig    gcc-16.2.0
xtensa                           iss_defconfig    gcc-16.2.0
xtensa                randconfig-2000-20261210    gcc-16.2.0
xtensa                randconfig-2000-20261211    gcc-11.5.0
xtensa                randconfig-2001-20261210    gcc-16.2.0
xtensa                randconfig-2001-20261211    gcc-11.5.0
xtensa                randconfig-2002-20261210    clang-17
xtensa                randconfig-2002-20261211    clang-18
xtensa                randconfig-2002-20261211    clang-24
xtensa                randconfig-2003-20261210    clang-17
xtensa                randconfig-2003-20261211    clang-18
xtensa                randconfig-2003-20261211    clang-24
xtensa                randconfig-2200-20261210    gcc-8.5.0  smatch
xtensa                randconfig-2200-20261211    gcc-8.5.0  smatch
xtensa               randconfig-r2106-20261211    gcc-8.5.0  cocci
xtensa               randconfig-r2108-20261210    gcc-11.5.0 cocci
xtensa               randconfig-r2109-20261210    gcc-12.5.0 cocci
xtensa               randconfig-r2110-20261211    gcc-15.3.0 cocci
xtensa               randconfig-r2306-20261210    gcc-10.5.0 sparse
xtensa               randconfig-r2307-20261210    gcc-15.3.0 sparse
xtensa               randconfig-r2308-20261210    gcc-16.2.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
