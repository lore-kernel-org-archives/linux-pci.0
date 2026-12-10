Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913195;
	b=znAGk8FW+xyXMJiue+o0mA/KSiRZt/Od41zUT2Fo4UmLKkmtSn1Z8hhChu/+YNjw6E9C
	 h8sf3NA0Syi15A5ZYB5/FpYHKrGFrg81Z+UNkUiCd0vQdXTIUHc6Qh3dpBlUX+f12pgK7
	 2e8XUuJek/Eo1pv+so8eM/t+B7Qsf5OMn3g1SYTAyt9us15DuhvjBrGr+1TuYxQ4iXiqW
	 QOrqZcq6emKq8q5JBXYw6M0UaPXAFBnjvRQWrWAjEEwJLO4mV/W0PyWFyzyfqKj+446U0
	 DhkOphPHQxc3Vl6Shhm6s86huaRWvqHa4SKBTvvfuZPisYfNWzqnzjYQd7HYcstTdQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913195;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=a7/MyJPgrOQAhVCtSeOp2zdHOSV0gHGop3dF9FZkpA0=;
	b=Zr1gvuyup84nHncrDqdJkpIja9pkbNC54XA2viqdZJ8tnU3q/q/uaTWIOoHDcj470Tze
	 g03uWFXEmJs/GhOQAdnQq6blPLPn+hOxPldjZjY2In1bnmFDFeVFieL8rhbIIvCyHB23T
	 xOmPc7hp/40xjQ/5V1hgb5qe/yQKiRz5a8MI6HW/VzLrkodocXtRKtJll8CpBxyKZdST0
	 NHyNaYZJ7y9bHZj+hjuhE9gh84iwB+VtIPPp+rjvgXPcLHk7XBX0hIqAJVuvo3pRrkAwN
	 jg/sPJDz6aWDbNLwAPbVm7YybKWG6jH/kbkFTOu7d4KJRMmOF/MpiS9/Vd+kstOU7OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VOVeZM7Y;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19FF7606A31A
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 14:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19FF7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VOVeZM7Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796913194; x=1828449194;
  h=date:from:to:cc:subject:message-id;
  bh=a7/MyJPgrOQAhVCtSeOp2zdHOSV0gHGop3dF9FZkpA0=;
  b=VOVeZM7YmNQcXUgsSbvP+vA/Y4T6omAaSPZHwso732y6gKRXdUd+yMsY
   CMcxYdYuVMjeHYbO96CMMl1Ro6AKLB3ae/V3QHfPzyNtSYmC/Mrqcq9Xf
   5+gwjjie/Iz5gE+a4LnoJ9XZLeknK5hG61Ok6HOr6vbwrOpL1b4Hpl4aF
   C5g+KRsbx9XghorFS+PThOzj/nvSofG9sG7oGV8gB6He+gpzDcnZf9PhI
   0i8b/bBJWKBgIZEj/wzJcllIU7v76cC0DIf3fnTmAJacXk1q8oqaKQyaS
   0m9+D920uIe0vV2fZ/fn1e3XsyS2VTdUSQRR3qhs+sjKlwBCBExA0B4Xp
   w==;
X-CSE-ConnectionGUID: VS/rtMG2SticPwTjefu3Hg==
X-CSE-MsgGUID: 3lSwvVOTRaOCj+1pGK9Y8w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5816071"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5816071"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:33:14 -0800
X-CSE-ConnectionGUID: 4SZi9JHgTnO4EfIARDEe3g==
X-CSE-MsgGUID: zkOi7GjTTAWIHfwbgfarUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15619729"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 10 Dec 2026 06:33:12 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbfCo-000000006Jd-087Q;
	Thu, 10 Dec 2026 14:33:10 +0000
Date: Thu, 10 Dec 2026 22:33:09 +0800
From: kernel test robot <lkp@intel.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
Subject: [pci:controller:dwc-spacemit] BUILD SUCCESS
 d44ddd3ff8ce68ad9bdfdff05660c065e6f18cdf
Message-ID: <20261210223309.UDIIocAQ-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git controller/dwc-spacemit
branch HEAD: d44ddd3ff8ce68ad9bdfdff05660c065e6f18cdf  PCI: spacemit-k1: Request the link speed change once the link is up

elapsed time: 1301m

configs tested: 715
configs skipped: 38

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261209    gcc-16.2.0
alpha                 randconfig-2000-20261210    gcc-12.5.0
alpha                 randconfig-2001-20261209    gcc-16.2.0
alpha                 randconfig-2001-20261210    gcc-12.5.0
alpha                 randconfig-2200-20261209    gcc-8.5.0  smatch
alpha                 randconfig-2200-20261210    gcc-16.2.0 smatch
alpha                randconfig-r2101-20261210    gcc-12.5.0 cocci
alpha                randconfig-r2102-20261209    gcc-8.5.0  cocci
alpha                randconfig-r2106-20261209    gcc-16.2.0 cocci
alpha                randconfig-r2304-20261209    clang-24   sparse
alpha                randconfig-r2304-20261209    gcc-14     sparse
alpha                randconfig-r2309-20261209    clang-19   sparse
alpha                randconfig-r2309-20261209    gcc-15.3.0 sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-19
arc                               allyesconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                          haps_hs_defconfig    gcc-16.2.0
arc                      haps_hs_smp_defconfig    gcc-16.2.0
arc                         nsimosci_defconfig    gcc-14
arc                  nsimosci_hs_smp_defconfig    gcc-14
arc                   randconfig-2000-20261209    gcc-8.5.0
arc                   randconfig-2000-20261210    gcc-16.2.0
arc                   randconfig-2001-20261209    gcc-8.5.0
arc                   randconfig-2001-20261210    gcc-16.2.0
arc                   randconfig-2002-20261209    gcc-8.5.0
arc                   randconfig-2002-20261210    gcc-16.2.0
arc                   randconfig-2003-20261209    gcc-8.5.0
arc                   randconfig-2003-20261210    gcc-16.2.0
arc                   randconfig-2004-20261209    gcc-8.5.0
arc                   randconfig-2004-20261210    gcc-16.2.0
arc                   randconfig-2005-20261209    gcc-8.5.0
arc                   randconfig-2005-20261210    gcc-16.2.0
arc                   randconfig-2006-20261209    gcc-8.5.0
arc                   randconfig-2006-20261210    gcc-16.2.0
arc                   randconfig-2007-20261209    gcc-8.5.0
arc                   randconfig-2007-20261210    gcc-16.2.0
arc                   randconfig-2200-20261209    gcc-8.5.0  smatch
arc                   randconfig-2200-20261210    gcc-12.5.0 smatch
arc                  randconfig-r2102-20261210    gcc-16.2.0 cocci
arc                  randconfig-r2105-20261209    gcc-8.5.0  cocci
arc                  randconfig-r2109-20261210    gcc-11.5.0 cocci
arc                  randconfig-r2301-20261210    gcc-13.5.0 sparse
arc                  randconfig-r2303-20261210    gcc-13.5.0 sparse
arc                  randconfig-r2311-20261209    gcc-14     sparse
arc                     vdk_hs38_smp_defconfig    gcc-16.2.0
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                          axm55xx_defconfig    gcc-16.2.0
arm                           collie_defconfig    gcc-16.2.0
arm                      davinci_all_defconfig    gcc-16.2.0
arm                                  defconfig    gcc-16.2.0
arm                           ep93xx_defconfig    clang-24
arm                           exynos_defconfig    gcc-11.5.0
arm                       integrator_defconfig    gcc-16.2.0
arm                          lpc32xx_defconfig    gcc-16.2.0
arm                         multi_v7_defconfig    gcc-16.2.0
arm                         neponset_defconfig    gcc-16.2.0
arm                   randconfig-2000-20261209    clang-24
arm                   randconfig-2000-20261210    clang-24
arm                   randconfig-2001-20261209    clang-24
arm                   randconfig-2001-20261210    clang-24
arm                   randconfig-2002-20261209    clang-24
arm                   randconfig-2002-20261210    clang-24
arm                   randconfig-2003-20261209    gcc-8.5.0
arm                   randconfig-2003-20261210    gcc-16.2.0
arm                   randconfig-2004-20261209    gcc-8.5.0
arm                   randconfig-2004-20261210    gcc-16.2.0
arm                   randconfig-2005-20261209    gcc-8.5.0
arm                   randconfig-2005-20261210    gcc-16.2.0
arm                   randconfig-2006-20261209    gcc-8.5.0
arm                   randconfig-2006-20261210    gcc-16.2.0
arm                   randconfig-2200-20261209    gcc-10.5.0 smatch
arm                   randconfig-2200-20261210    gcc-14.4.0 smatch
arm                  randconfig-r2100-20261209    gcc-8.5.0  cocci
arm                  randconfig-r2103-20261210    gcc-8.5.0  cocci
arm                  randconfig-r2108-20261209    gcc-16.2.0 cocci
arm                  randconfig-r2108-20261210    gcc-8.5.0  cocci
arm                  randconfig-r2302-20261209    gcc-13.5.0 sparse
arm                  randconfig-r2304-20261210    gcc-16.2.0 sparse
arm                  randconfig-r2310-20261209    gcc-10.5.0 sparse
arm                            spitz_defconfig    gcc-16.2.0
arm                            u8500_defconfig    gcc-16.2.0
arm                        versatile_defconfig    gcc-16.2.0
arm                         vexpress_defconfig    gcc-16.2.0
arm                     vt8500_v6_v7_defconfig    gcc-16.2.0
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261209    clang-24
arm64                 randconfig-2000-20261210    clang-24
arm64                 randconfig-2001-20261209    clang-24
arm64                 randconfig-2001-20261210    clang-24
arm64                 randconfig-2002-20261209    clang-24
arm64                 randconfig-2002-20261210    clang-24
arm64                 randconfig-2003-20261209    gcc-11.5.0
arm64                 randconfig-2003-20261210    gcc-16.2.0
arm64                 randconfig-2004-20261209    gcc-11.5.0
arm64                 randconfig-2004-20261210    gcc-16.2.0
arm64                 randconfig-2005-20261209    gcc-11.5.0
arm64                 randconfig-2005-20261210    gcc-16.2.0
arm64                 randconfig-2006-20261209    gcc-11.5.0
arm64                 randconfig-2006-20261210    gcc-16.2.0
arm64                 randconfig-2200-20261209    clang-24   smatch
arm64                 randconfig-2200-20261210    gcc-8.5.0  smatch
arm64                randconfig-r2103-20261210    gcc-9.5.0  cocci
arm64                randconfig-r2107-20261210    gcc-11.5.0 cocci
arm64                randconfig-r2110-20261210    gcc-11.5.0 cocci
arm64                randconfig-r2111-20261210    gcc-8.5.0  cocci
arm64                randconfig-r2303-20261209    gcc-13.5.0 sparse
arm64                randconfig-r2305-20261209    gcc-13.5.0 sparse
arm64                randconfig-r2306-20261209    gcc-10.5.0 sparse
arm64                randconfig-r2306-20261209    gcc-14     sparse
arm64                randconfig-r2310-20261210    gcc-9.5.0  sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261209    clang-24
csky                  randconfig-2000-20261210    gcc-16.2.0
csky                  randconfig-2001-20261209    clang-24
csky                  randconfig-2001-20261210    gcc-16.2.0
csky                  randconfig-2002-20261209    gcc-11.5.0
csky                  randconfig-2002-20261210    gcc-16.2.0
csky                  randconfig-2003-20261209    gcc-11.5.0
csky                  randconfig-2003-20261210    gcc-16.2.0
csky                  randconfig-2200-20261209    gcc-12.5.0 smatch
csky                  randconfig-2200-20261210    gcc-16.2.0 smatch
csky                 randconfig-r2102-20261209    gcc-8.5.0  cocci
csky                 randconfig-r2105-20261209    gcc-8.5.0  cocci
csky                 randconfig-r2105-20261210    gcc-9.5.0  cocci
csky                 randconfig-r2106-20261210    gcc-11.5.0 cocci
csky                 randconfig-r2107-20261209    gcc-11.5.0 cocci
csky                 randconfig-r2108-20261209    gcc-11.5.0 cocci
csky                 randconfig-r2109-20261209    gcc-11.5.0 cocci
csky                 randconfig-r2109-20261209    gcc-16.2.0 cocci
csky                 randconfig-r2111-20261209    gcc-14.4.0 cocci
csky                 randconfig-r2302-20261210    gcc-13.5.0 sparse
csky                 randconfig-r2306-20261210    gcc-9.5.0  sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261209    clang-24
hexagon               randconfig-2000-20261210    gcc-16.2.0
hexagon               randconfig-2001-20261209    clang-24
hexagon               randconfig-2001-20261210    gcc-16.2.0
hexagon               randconfig-2002-20261209    gcc-11.5.0
hexagon               randconfig-2002-20261210    clang-24
hexagon               randconfig-2003-20261209    gcc-11.5.0
hexagon               randconfig-2003-20261210    clang-24
hexagon               randconfig-2200-20261209    clang-24   smatch
hexagon               randconfig-2200-20261210    clang-17   smatch
hexagon               randconfig-2200-20261210    clang-24   smatch
hexagon              randconfig-r2101-20261209    clang-24   cocci
hexagon              randconfig-r2106-20261209    gcc-10.5.0 cocci
hexagon              randconfig-r2109-20261210    gcc-12.5.0 cocci
hexagon              randconfig-r2305-20261209    clang-24   sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261209    clang-22
i386                  randconfig-2000-20261210    gcc-14
i386                  randconfig-2001-20261209    clang-22
i386                  randconfig-2001-20261210    gcc-14
i386                  randconfig-2002-20261209    clang-22
i386                  randconfig-2002-20261210    gcc-14
i386                  randconfig-2003-20261209    clang-22
i386                  randconfig-2003-20261210    gcc-14
i386                  randconfig-2004-20261209    clang-22
i386                  randconfig-2004-20261210    gcc-14
i386                  randconfig-2005-20261209    clang-22
i386                  randconfig-2005-20261210    gcc-14
i386                  randconfig-2006-20261209    gcc-14
i386                  randconfig-2006-20261210    gcc-14
i386                  randconfig-2007-20261209    gcc-14
i386                  randconfig-2007-20261210    gcc-14
i386                  randconfig-2008-20261209    gcc-14
i386                  randconfig-2008-20261210    gcc-14
i386                  randconfig-2009-20261209    gcc-14
i386                  randconfig-2009-20261210    gcc-14
i386                  randconfig-2010-20261209    gcc-14
i386                  randconfig-2010-20261210    gcc-14
i386                  randconfig-2011-20261209    gcc-14
i386                  randconfig-2011-20261210    gcc-14
i386                  randconfig-2012-20261209    gcc-14
i386                  randconfig-2012-20261210    gcc-14
i386                  randconfig-2100-20261209    clang-22   cocci
i386                  randconfig-2100-20261210    gcc-14     cocci
i386                  randconfig-2101-20261209    clang-22   cocci
i386                  randconfig-2101-20261210    gcc-14     cocci
i386                  randconfig-2102-20261209    clang-22   cocci
i386                  randconfig-2102-20261210    gcc-14     cocci
i386                  randconfig-2103-20261209    clang-22   cocci
i386                  randconfig-2103-20261210    gcc-14     cocci
i386                  randconfig-2104-20261209    clang-22   cocci
i386                  randconfig-2104-20261210    gcc-14     cocci
i386                  randconfig-2105-20261209    clang-22   cocci
i386                  randconfig-2105-20261210    gcc-14     cocci
i386                  randconfig-2200-20261209    gcc-14     smatch
i386                  randconfig-2200-20261210    gcc-12     smatch
i386                  randconfig-2300-20261209    clang-22   sparse
i386                  randconfig-2301-20261209    clang-22   sparse
i386                  randconfig-2301-20261210    gcc-14     sparse
i386                  randconfig-2302-20261209    clang-22   sparse
i386                 randconfig-r2101-20261209    gcc-8.5.0  cocci
i386                 randconfig-r2102-20261209    gcc-14     cocci
i386                 randconfig-r2103-20261209    gcc-14     cocci
i386                 randconfig-r2106-20261210    gcc-8.5.0  cocci
i386                 randconfig-r2107-20261210    gcc-9.5.0  cocci
i386                 randconfig-r2108-20261210    gcc-11.5.0 cocci
i386                 randconfig-r2110-20261209    gcc-10.5.0 cocci
loongarch                         allmodconfig    clang-19
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-2000-20261209    clang-18
loongarch             randconfig-2000-20261209    clang-19
loongarch             randconfig-2000-20261210    gcc-8.5.0
loongarch             randconfig-2001-20261209    clang-18
loongarch             randconfig-2001-20261209    clang-19
loongarch             randconfig-2001-20261210    gcc-8.5.0
loongarch             randconfig-2002-20261209    gcc-11.5.0
loongarch             randconfig-2002-20261210    clang-24
loongarch             randconfig-2003-20261209    gcc-11.5.0
loongarch             randconfig-2003-20261210    clang-24
loongarch             randconfig-2200-20261209    gcc-15.3.0 smatch
loongarch             randconfig-2200-20261210    gcc-16.2.0 smatch
loongarch            randconfig-r2101-20261209    gcc-14     cocci
loongarch            randconfig-r2101-20261210    gcc-8.5.0  cocci
loongarch            randconfig-r2103-20261209    clang-24   cocci
loongarch            randconfig-r2103-20261210    gcc-12.5.0 cocci
loongarch            randconfig-r2106-20261209    gcc-14.4.0 cocci
loongarch            randconfig-r2109-20261209    gcc-14.4.0 cocci
loongarch            randconfig-r2300-20261210    gcc-13.5.0 sparse
loongarch            randconfig-r2301-20261209    gcc-13.5.0 sparse
loongarch            randconfig-r2306-20261209    gcc-15.3.0 sparse
loongarch            randconfig-r2307-20261210    gcc-11.5.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                          amcore_defconfig    gcc-16.2.0
m68k                           amiga_defconfig    gcc-16.2.0
m68k                           atari_defconfig    gcc-11.5.0
m68k                                 defconfig    clang-24
m68k                        m5275evb_defconfig    gcc-16.2.0
m68k                             q40_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261209    gcc-16.2.0
m68k                  randconfig-2000-20261210    gcc-12.5.0
m68k                  randconfig-2001-20261209    gcc-16.2.0
m68k                  randconfig-2001-20261210    gcc-12.5.0
m68k                  randconfig-2200-20261209    gcc-8.5.0  smatch
m68k                  randconfig-2200-20261210    gcc-13.5.0 smatch
m68k                 randconfig-r2100-20261210    gcc-9.5.0  cocci
m68k                 randconfig-r2104-20261210    gcc-12.5.0 cocci
m68k                 randconfig-r2107-20261209    gcc-14.4.0 cocci
m68k                 randconfig-r2107-20261209    gcc-8.5.0  cocci
m68k                 randconfig-r2108-20261210    gcc-12.5.0 cocci
m68k                 randconfig-r2109-20261210    gcc-8.5.0  cocci
m68k                 randconfig-r2111-20261209    gcc-16.2.0 cocci
m68k                 randconfig-r2303-20261210    gcc-16.2.0 sparse
m68k                            sun3_defconfig    gcc-11.5.0
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261209    gcc-16.2.0
microblaze            randconfig-2000-20261210    gcc-12.5.0
microblaze            randconfig-2001-20261209    gcc-16.2.0
microblaze            randconfig-2001-20261210    gcc-12.5.0
microblaze            randconfig-2200-20261209    gcc-12.5.0 smatch
microblaze            randconfig-2200-20261210    gcc-8.5.0  smatch
microblaze           randconfig-r2107-20261209    gcc-10.5.0 cocci
microblaze           randconfig-r2108-20261210    gcc-9.5.0  cocci
microblaze           randconfig-r2305-20261210    gcc-16.2.0 sparse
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
mips                  randconfig-2001-20261209    gcc-10.5.0
mips                  randconfig-2001-20261210    gcc-8.5.0
mips                  randconfig-2002-20261209    gcc-10.5.0
mips                  randconfig-2002-20261210    gcc-8.5.0
mips                  randconfig-2200-20261209    clang-17   smatch
mips                  randconfig-2200-20261210    gcc-8.5.0  smatch
mips                 randconfig-r2100-20261209    gcc-8.5.0  cocci
mips                 randconfig-r2101-20261209    gcc-8.5.0  cocci
mips                 randconfig-r2109-20261209    gcc-8.5.0  cocci
mips                 randconfig-r2302-20261209    gcc-8.5.0  sparse
mips                 randconfig-r2307-20261209    clang-19   sparse
mips                 randconfig-r2308-20261209    clang-19   sparse
mips                 randconfig-r2309-20261209    gcc-14     sparse
mips                 randconfig-r2310-20261209    gcc-14     sparse
mips                    sb1250_swarm_defconfig    gcc-16.2.0
mips                         vocore2_defconfig    clang-24
nios2                             alldefconfig    gcc-11.5.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-19
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261209    clang-18
nios2                 randconfig-2000-20261209    clang-19
nios2                 randconfig-2000-20261210    gcc-8.5.0
nios2                 randconfig-2001-20261209    clang-18
nios2                 randconfig-2001-20261209    clang-19
nios2                 randconfig-2001-20261210    gcc-8.5.0
nios2                 randconfig-2002-20261209    gcc-11.5.0
nios2                 randconfig-2002-20261210    clang-24
nios2                 randconfig-2003-20261209    gcc-11.5.0
nios2                 randconfig-2003-20261210    clang-24
nios2                 randconfig-2200-20261209    gcc-8.5.0  smatch
nios2                 randconfig-2200-20261210    gcc-11.5.0 smatch
nios2                randconfig-r2100-20261209    gcc-14     cocci
nios2                randconfig-r2100-20261210    gcc-8.5.0  cocci
nios2                randconfig-r2100-20261210    gcc-9.5.0  cocci
nios2                randconfig-r2103-20261209    gcc-8.5.0  cocci
nios2                randconfig-r2106-20261209    gcc-8.5.0  cocci
nios2                randconfig-r2107-20261209    gcc-16.2.0 cocci
nios2                randconfig-r2109-20261210    gcc-9.5.0  cocci
nios2                randconfig-r2111-20261210    gcc-8.5.0  cocci
nios2                randconfig-r2306-20261210    gcc-11.5.0 sparse
nios2                randconfig-r2308-20261210    gcc-11.5.0 sparse
nios2                randconfig-r2309-20261209    gcc-11.5.0 sparse
nios2                randconfig-r2309-20261209    gcc-14     sparse
nios2                randconfig-r2309-20261210    gcc-11.5.0 sparse
nios2                randconfig-r2310-20261209    gcc-15.3.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-19
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc                     or1ksim_defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261209    gcc-10.5.0
openrisc              randconfig-2000-20261210    gcc-8.5.0
openrisc              randconfig-2001-20261209    gcc-10.5.0
openrisc              randconfig-2001-20261210    gcc-8.5.0
openrisc              randconfig-2002-20261209    gcc-10.5.0
openrisc              randconfig-2002-20261210    gcc-8.5.0
openrisc              randconfig-2200-20261209    gcc-12.5.0 smatch
openrisc              randconfig-2200-20261210    gcc-16.2.0 smatch
openrisc             randconfig-r2102-20261210    gcc-8.5.0  cocci
openrisc             randconfig-r2106-20261210    gcc-12.5.0 cocci
openrisc             randconfig-r2110-20261209    gcc-16.2.0 cocci
openrisc             randconfig-r2111-20261209    gcc-11.5.0 cocci
openrisc             randconfig-r2111-20261210    gcc-11.5.0 cocci
openrisc             randconfig-r2300-20261210    gcc-16.2.0 sparse
openrisc             randconfig-r2302-20261209    clang-24   sparse
openrisc                  simple_smp_defconfig    gcc-16.2.0
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-19
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-2000-20261209    clang-18
parisc                randconfig-2000-20261209    clang-19
parisc                randconfig-2000-20261210    gcc-8.5.0
parisc                randconfig-2001-20261209    clang-18
parisc                randconfig-2001-20261209    clang-19
parisc                randconfig-2001-20261210    gcc-8.5.0
parisc                randconfig-2002-20261209    gcc-12.5.0
parisc                randconfig-2002-20261210    gcc-15.3.0
parisc                randconfig-2003-20261209    gcc-12.5.0
parisc                randconfig-2003-20261210    gcc-15.3.0
parisc                randconfig-2200-20261209    gcc-8.5.0  smatch
parisc                randconfig-2200-20261210    gcc-8.5.0  smatch
parisc               randconfig-r2100-20261209    gcc-8.5.0  cocci
parisc               randconfig-r2101-20261209    gcc-8.5.0  cocci
parisc               randconfig-r2101-20261210    gcc-9.5.0  cocci
parisc               randconfig-r2102-20261210    gcc-12.5.0 cocci
parisc               randconfig-r2102-20261210    gcc-9.5.0  cocci
parisc               randconfig-r2104-20261209    gcc-14     cocci
parisc               randconfig-r2104-20261209    gcc-8.5.0  cocci
parisc               randconfig-r2105-20261210    gcc-16.2.0 cocci
parisc               randconfig-r2110-20261209    gcc-8.5.0  cocci
parisc               randconfig-r2110-20261210    gcc-12.5.0 cocci
parisc               randconfig-r2311-20261210    gcc-9.5.0  sparse
parisc64                             defconfig    clang-24
powerpc                      akebono_defconfig    gcc-16.2.0
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-19
powerpc                            allnoconfig    clang-24
powerpc                       cm5200_defconfig    gcc-16.2.0
powerpc                    currituck_defconfig    gcc-16.2.0
powerpc                       ep88xc_defconfig    gcc-14
powerpc                       katmai_defconfig    gcc-14
powerpc                    lite5200b_defconfig    gcc-16.2.0
powerpc                  mpc832x_rdb_defconfig    gcc-14
powerpc                  mpc837x_rdb_defconfig    gcc-16.2.0
powerpc                   mpc866_ads_defconfig    gcc-16.2.0
powerpc               randconfig-2000-20261209    gcc-13.5.0
powerpc               randconfig-2000-20261210    gcc-10.5.0
powerpc               randconfig-2001-20261209    gcc-13.5.0
powerpc               randconfig-2001-20261210    gcc-10.5.0
powerpc               randconfig-2002-20261209    gcc-13.5.0
powerpc               randconfig-2002-20261210    gcc-10.5.0
powerpc               randconfig-2003-20261209    gcc-12.5.0
powerpc               randconfig-2003-20261210    gcc-15.3.0
powerpc               randconfig-2004-20261209    gcc-12.5.0
powerpc               randconfig-2004-20261210    gcc-15.3.0
powerpc               randconfig-2200-20261209    gcc-9.5.0  smatch
powerpc               randconfig-2200-20261210    clang-17   smatch
powerpc              randconfig-r2104-20261209    gcc-8.5.0  cocci
powerpc              randconfig-r2104-20261210    gcc-9.5.0  cocci
powerpc              randconfig-r2107-20261210    gcc-8.5.0  cocci
powerpc              randconfig-r2110-20261209    gcc-11.5.0 cocci
powerpc              randconfig-r2300-20261209    clang-24   sparse
powerpc              randconfig-r2308-20261209    gcc-15.3.0 sparse
powerpc                      redwood_defconfig    gcc-16.2.0
powerpc                   storcenter_defconfig    clang-24
powerpc                      tqm8548_defconfig    gcc-11.5.0
powerpc64                         alldefconfig    gcc-16.2.0
powerpc64             randconfig-2000-20261209    gcc-13.5.0
powerpc64             randconfig-2000-20261210    gcc-10.5.0
powerpc64             randconfig-2001-20261209    gcc-13.5.0
powerpc64             randconfig-2001-20261210    gcc-10.5.0
powerpc64             randconfig-2002-20261209    gcc-13.5.0
powerpc64             randconfig-2002-20261210    gcc-10.5.0
powerpc64             randconfig-2003-20261209    gcc-12.5.0
powerpc64             randconfig-2003-20261210    gcc-15.3.0
powerpc64             randconfig-2004-20261209    gcc-12.5.0
powerpc64             randconfig-2004-20261210    gcc-15.3.0
powerpc64             randconfig-2200-20261209    clang-22   smatch
powerpc64             randconfig-2200-20261209    clang-24   smatch
powerpc64             randconfig-2200-20261210    gcc-11.5.0 smatch
powerpc64            randconfig-r2103-20261209    gcc-8.5.0  cocci
powerpc64            randconfig-r2103-20261210    gcc-16.2.0 cocci
powerpc64            randconfig-r2105-20261210    gcc-12.5.0 cocci
powerpc64            randconfig-r2105-20261210    gcc-8.5.0  cocci
powerpc64            randconfig-r2109-20261209    gcc-10.5.0 cocci
powerpc64            randconfig-r2110-20261210    gcc-9.5.0  cocci
powerpc64            randconfig-r2302-20261210    gcc-16.2.0 sparse
powerpc64            randconfig-r2308-20261209    gcc-10.5.0 sparse
powerpc64            randconfig-r2308-20261210    gcc-9.5.0  sparse
riscv                              allnoconfig    clang-19
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261209    clang-24
riscv                 randconfig-2000-20261210    gcc-13.5.0
riscv                 randconfig-2001-20261209    clang-24
riscv                 randconfig-2001-20261210    gcc-13.5.0
riscv                 randconfig-2002-20261209    clang-24
riscv                 randconfig-2002-20261210    gcc-13.5.0
riscv                 randconfig-2003-20261209    clang-24
riscv                 randconfig-2003-20261210    gcc-13.5.0
riscv                 randconfig-2004-20261209    clang-24
riscv                 randconfig-2004-20261210    gcc-13.5.0
riscv                 randconfig-2005-20261209    clang-24
riscv                 randconfig-2005-20261210    gcc-13.5.0
riscv                 randconfig-2006-20261209    gcc-16.2.0
riscv                 randconfig-2006-20261210    clang-24
riscv                 randconfig-2007-20261209    gcc-16.2.0
riscv                 randconfig-2007-20261210    clang-24
riscv                 randconfig-2200-20261209    clang-17   smatch
riscv                 randconfig-2200-20261210    clang-24   smatch
riscv                randconfig-r2104-20261210    gcc-9.5.0  cocci
riscv                randconfig-r2301-20261209    clang-24   sparse
riscv                randconfig-r2305-20261210    gcc-13.5.0 sparse
riscv                randconfig-r2307-20261209    gcc-15.3.0 sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-19
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261209    gcc-13.5.0
s390                  randconfig-2000-20261210    gcc-11.5.0
s390                  randconfig-2001-20261209    gcc-13.5.0
s390                  randconfig-2001-20261210    gcc-11.5.0
s390                  randconfig-2002-20261209    gcc-13.5.0
s390                  randconfig-2002-20261210    gcc-11.5.0
s390                  randconfig-2003-20261209    gcc-13.5.0
s390                  randconfig-2003-20261210    gcc-11.5.0
s390                  randconfig-2004-20261209    gcc-13.5.0
s390                  randconfig-2004-20261210    gcc-11.5.0
s390                  randconfig-2005-20261209    gcc-13.5.0
s390                  randconfig-2005-20261210    gcc-11.5.0
s390                  randconfig-2006-20261209    gcc-16.2.0
s390                  randconfig-2006-20261210    clang-24
s390                  randconfig-2007-20261209    gcc-16.2.0
s390                  randconfig-2007-20261210    clang-24
s390                  randconfig-2200-20261209    clang-24   smatch
s390                  randconfig-2200-20261210    clang-18   smatch
s390                 randconfig-r2101-20261210    gcc-16.2.0 cocci
s390                 randconfig-r2103-20261210    gcc-9.5.0  cocci
s390                 randconfig-r2105-20261209    gcc-14     cocci
s390                 randconfig-r2107-20261210    gcc-8.5.0  cocci
s390                 randconfig-r2110-20261209    gcc-14.4.0 cocci
s390                 randconfig-r2111-20261209    gcc-8.5.0  cocci
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-19
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                          ap325rxa_defconfig    gcc-16.2.0
sh                         apsh4ad0a_defconfig    gcc-16.2.0
sh                                   defconfig    gcc-14
sh                                j2_defconfig    gcc-16.2.0
sh                    randconfig-2000-20261209    gcc-14.4.0
sh                    randconfig-2000-20261210    gcc-10.5.0
sh                    randconfig-2001-20261209    gcc-14.4.0
sh                    randconfig-2001-20261210    gcc-10.5.0
sh                    randconfig-2002-20261209    gcc-14.4.0
sh                    randconfig-2002-20261210    gcc-10.5.0
sh                    randconfig-2003-20261209    gcc-14.4.0
sh                    randconfig-2003-20261210    gcc-10.5.0
sh                    randconfig-2004-20261209    gcc-14.4.0
sh                    randconfig-2004-20261210    gcc-10.5.0
sh                    randconfig-2005-20261209    gcc-14.4.0
sh                    randconfig-2005-20261210    gcc-10.5.0
sh                    randconfig-2006-20261209    gcc-16.2.0
sh                    randconfig-2006-20261210    clang-24
sh                    randconfig-2007-20261209    gcc-16.2.0
sh                    randconfig-2007-20261210    clang-24
sh                    randconfig-2200-20261209    gcc-12.5.0 smatch
sh                    randconfig-2200-20261210    gcc-16.2.0 smatch
sh                   randconfig-r2100-20261210    gcc-12.5.0 cocci
sh                   randconfig-r2104-20261210    gcc-16.2.0 cocci
sh                   randconfig-r2307-20261210    gcc-9.5.0  sparse
sh                   randconfig-r2311-20261209    clang-19   sparse
sh                           rsk7201_defconfig    gcc-16.2.0
sh                           rsk7264_defconfig    clang-24
sh                           rsk7269_defconfig    gcc-16.2.0
sh                    rts7751r2dplus_defconfig    gcc-16.2.0
sh                           sdk7780_defconfig    gcc-16.2.0
sh                           sdk7786_defconfig    clang-24
sh                            se7206_defconfig    gcc-14
sh                            se7206_defconfig    gcc-16.2.0
sh                            se7619_defconfig    gcc-16.2.0
sh                    sh7724_generic_defconfig    clang-24
sh                    sh7724_generic_defconfig    gcc-16.2.0
sh                         sh7757lcr_defconfig    gcc-16.2.0
sh                         sh7785lcr_defconfig    gcc-16.2.0
sh                               ul2_defconfig    gcc-11.5.0
sh                           urquell_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-19
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261209    gcc-14
sparc                 randconfig-2000-20261210    gcc-11.5.0
sparc                 randconfig-2001-20261209    gcc-14
sparc                 randconfig-2001-20261210    gcc-11.5.0
sparc                 randconfig-2002-20261209    gcc-10.5.0
sparc                 randconfig-2002-20261210    clang-17
sparc                 randconfig-2003-20261209    gcc-10.5.0
sparc                 randconfig-2003-20261210    clang-17
sparc                 randconfig-2200-20261209    gcc-8.5.0  smatch
sparc                 randconfig-2200-20261210    gcc-12.5.0 smatch
sparc                randconfig-r2101-20261210    gcc-9.5.0  cocci
sparc                randconfig-r2106-20261210    gcc-8.5.0  cocci
sparc                randconfig-r2108-20261209    gcc-10.5.0 cocci
sparc                randconfig-r2108-20261209    gcc-14.4.0 cocci
sparc                randconfig-r2300-20261209    gcc-14     sparse
sparc                randconfig-r2305-20261209    gcc-8.5.0  sparse
sparc                randconfig-r2306-20261209    clang-19   sparse
sparc                        sparc32_defconfig    gcc-14
sparc64                           alldefconfig    gcc-16.2.0
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261209    gcc-14
sparc64               randconfig-2000-20261210    gcc-11.5.0
sparc64               randconfig-2001-20261209    gcc-14
sparc64               randconfig-2001-20261210    gcc-11.5.0
sparc64               randconfig-2002-20261209    gcc-10.5.0
sparc64               randconfig-2002-20261210    clang-17
sparc64               randconfig-2003-20261209    gcc-10.5.0
sparc64               randconfig-2003-20261210    clang-17
sparc64               randconfig-2200-20261209    clang-20   smatch
sparc64               randconfig-2200-20261210    clang-20   smatch
sparc64               randconfig-2200-20261210    clang-24   smatch
sparc64              randconfig-r2104-20261209    clang-24   cocci
sparc64              randconfig-r2105-20261209    gcc-8.5.0  cocci
sparc64              randconfig-r2111-20261210    gcc-9.5.0  cocci
sparc64              randconfig-r2304-20261210    gcc-13.5.0 sparse
sparc64              randconfig-r2306-20261209    gcc-14     sparse
sparc64              randconfig-r2307-20261209    gcc-14     sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-19
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261209    gcc-14
um                    randconfig-2000-20261210    gcc-11.5.0
um                    randconfig-2001-20261209    gcc-14
um                    randconfig-2001-20261210    gcc-11.5.0
um                    randconfig-2002-20261209    gcc-10.5.0
um                    randconfig-2002-20261210    clang-17
um                    randconfig-2003-20261209    gcc-10.5.0
um                    randconfig-2003-20261210    clang-17
um                    randconfig-2200-20261209    gcc-14     smatch
um                    randconfig-2200-20261210    clang-24   smatch
um                   randconfig-r2100-20261210    gcc-16.2.0 cocci
um                   randconfig-r2104-20261210    gcc-8.5.0  cocci
um                   randconfig-r2107-20261210    gcc-12.5.0 cocci
um                   randconfig-r2108-20261210    gcc-8.5.0  cocci
um                   randconfig-r2109-20261210    gcc-8.5.0  cocci
um                   randconfig-r2111-20261210    gcc-12.5.0 cocci
um                   randconfig-r2303-20261209    gcc-14     sparse
um                            x86_64_defconfig    gcc-14
x86_64                            alldefconfig    gcc-14
x86_64                             allnoconfig    clang-19
x86_64                             allnoconfig    clang-24
x86_64      buildonly-randconfig-1000-20261210    gcc-13
x86_64      buildonly-randconfig-1001-20261210    gcc-13
x86_64      buildonly-randconfig-1002-20261210    gcc-13
x86_64      buildonly-randconfig-1003-20261210    gcc-13
x86_64      buildonly-randconfig-1004-20261210    gcc-13
x86_64      buildonly-randconfig-1005-20261210    gcc-13
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-2000-20261209    gcc-14
x86_64                randconfig-2000-20261210    gcc-14
x86_64                randconfig-2001-20261209    gcc-14
x86_64                randconfig-2001-20261210    gcc-14
x86_64                randconfig-2002-20261209    gcc-14
x86_64                randconfig-2002-20261210    gcc-14
x86_64                randconfig-2003-20261209    gcc-14
x86_64                randconfig-2003-20261210    gcc-14
x86_64                randconfig-2004-20261209    gcc-14
x86_64                randconfig-2004-20261210    gcc-14
x86_64                randconfig-2005-20261209    gcc-14
x86_64                randconfig-2005-20261210    gcc-14
x86_64                randconfig-2006-20261209    gcc-12
x86_64                randconfig-2006-20261210    clang-22
x86_64                randconfig-2007-20261209    gcc-12
x86_64                randconfig-2007-20261210    clang-22
x86_64                randconfig-2008-20261209    gcc-12
x86_64                randconfig-2008-20261210    clang-22
x86_64                randconfig-2009-20261209    gcc-12
x86_64                randconfig-2009-20261210    clang-22
x86_64                randconfig-2010-20261209    gcc-12
x86_64                randconfig-2010-20261210    clang-22
x86_64                randconfig-2011-20261209    gcc-12
x86_64                randconfig-2011-20261210    clang-22
x86_64                randconfig-2100-20261209    gcc-13     cocci
x86_64                randconfig-2100-20261210    clang-22   cocci
x86_64                randconfig-2100-20261210    clang-23   cocci
x86_64                randconfig-2101-20261209    gcc-13     cocci
x86_64                randconfig-2101-20261210    clang-22   cocci
x86_64                randconfig-2101-20261210    clang-23   cocci
x86_64                randconfig-2102-20261209    gcc-13     cocci
x86_64                randconfig-2102-20261210    clang-22   cocci
x86_64                randconfig-2102-20261210    clang-23   cocci
x86_64                randconfig-2103-20261209    gcc-13     cocci
x86_64                randconfig-2103-20261210    clang-22   cocci
x86_64                randconfig-2103-20261210    clang-23   cocci
x86_64                randconfig-2104-20261209    gcc-13     cocci
x86_64                randconfig-2104-20261210    clang-22   cocci
x86_64                randconfig-2104-20261210    clang-23   cocci
x86_64                randconfig-2105-20261209    gcc-13     cocci
x86_64                randconfig-2105-20261210    clang-22   cocci
x86_64                randconfig-2105-20261210    clang-23   cocci
x86_64                randconfig-2200-20261209    gcc-14     smatch
x86_64                randconfig-2200-20261210    gcc-14     smatch
x86_64                randconfig-2300-20261209    clang-22   sparse
x86_64                randconfig-2300-20261210    gcc-14     sparse
x86_64                randconfig-2301-20261209    clang-22   sparse
x86_64                randconfig-2301-20261210    gcc-14     sparse
x86_64                randconfig-2302-20261209    clang-22   sparse
x86_64                randconfig-2302-20261210    gcc-14     sparse
x86_64               randconfig-r2102-20261209    clang-24   cocci
x86_64               randconfig-r2301-20261210    gcc-16.2.0 sparse
x86_64               randconfig-r2304-20261209    gcc-8.5.0  sparse
x86_64               randconfig-r2307-20261209    gcc-14     sparse
x86_64               randconfig-r2310-20261209    gcc-14     sparse
x86_64               randconfig-r2311-20261209    gcc-14     sparse
x86_64               randconfig-r2311-20261210    gcc-11.5.0 sparse
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    clang-23
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    clang-23
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    clang-23
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-23
xtensa                             allnoconfig    clang-19
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                   audio_kc705_defconfig    gcc-16.2.0
xtensa                           iss_defconfig    gcc-16.2.0
xtensa                   nommu_kc705_defconfig    gcc-11.5.0
xtensa                randconfig-2000-20261209    clang-24
xtensa                randconfig-2000-20261210    gcc-16.2.0
xtensa                randconfig-2001-20261209    clang-24
xtensa                randconfig-2001-20261210    gcc-16.2.0
xtensa                randconfig-2002-20261209    gcc-10.5.0
xtensa                randconfig-2002-20261210    clang-17
xtensa                randconfig-2003-20261209    gcc-10.5.0
xtensa                randconfig-2003-20261210    clang-17
xtensa                randconfig-2200-20261209    gcc-10.5.0 smatch
xtensa                randconfig-2200-20261210    gcc-8.5.0  smatch
xtensa               randconfig-r2100-20261209    clang-24   cocci
xtensa               randconfig-r2102-20261209    gcc-8.5.0  cocci
xtensa               randconfig-r2102-20261210    gcc-9.5.0  cocci
xtensa               randconfig-r2105-20261209    clang-24   cocci
xtensa               randconfig-r2105-20261210    gcc-9.5.0  cocci
xtensa               randconfig-r2106-20261210    gcc-9.5.0  cocci
xtensa               randconfig-r2108-20261209    gcc-8.5.0  cocci
xtensa               randconfig-r2110-20261210    gcc-8.5.0  cocci
xtensa               randconfig-r2111-20261209    gcc-10.5.0 cocci
xtensa               randconfig-r2308-20261209    gcc-11.5.0 sparse
xtensa               randconfig-r2309-20261210    gcc-9.5.0  sparse
xtensa               randconfig-r2310-20261210    gcc-11.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
