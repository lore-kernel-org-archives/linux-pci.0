Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891176;
	b=Tjp2VPwOj3V5kU4u6qJsX9JeCOLMid7BrXX7mgq5HR7EekdStNSeRFlipWGTM5/HWaHd
	 09XWsYJBhZ12OI2rDXin4UnS7eFSt7cVS7P1zquoQMaJ4tlz2csqW60VgDZ5VQp9kAT1x
	 OCtSLiPECPMgndGjx7E6T+YuUeMvUFp4BBq5ZS/51rtNKy7S83PCstW/t5S/KsZgrQ0Rx
	 vnK+cwKdZW6AVzaKH83RPjSBzcNQ6amJ7vHBZMgzUtg156yG5YYdh+qLOb+92Hzw+2jWn
	 vxnBrTd82x17/YAzDMsg1YGM/ngLSR7AD8J1fQFD7Wb0+8qED+n/NNpIFq5I3gZ3DiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891176;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=2rjONPg2uYAl/i/91dBBskN5SEM4S7afFvU3SFExvTI=;
	b=1DNejZS9Dotbbmi22IHnBTZ6ez68sMDV4W8GJ7FmC4P69pIKzI9YDWVeORaAd1ewhZne
	 V1g9igqX0EgtStBzbWdZseDi9w9w+6yOp6ia87V81LOhdVeHjeaDY44zJHvBFfrYb+H3q
	 TE/ux75gA7TjN8VNpLubv2d6gTbV5a+0L1ZAXDnBCD+ckof1njK97TP8JQFaUu2AUMdid
	 ijCBil9nxA2/o3adOFu0iZToK7hxQSsUPV+rewaGRG0Z5+6W92usulHnU3zw8zVuIPsKW
	 VbgX6QeFPUY9nGVSbtLGD/oqMvmenlFjJOIls3GV2VJzfYGHQYsvhbIAOD9kSgZdTJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CGdLWvCq;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFAE8606A339
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 08:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFAE8606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CGdLWvCq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796891176; x=1828427176;
  h=date:from:to:cc:subject:message-id;
  bh=2rjONPg2uYAl/i/91dBBskN5SEM4S7afFvU3SFExvTI=;
  b=CGdLWvCqbOykRdPR8LrpUp30rnw29jz5xE8WvDUQw+uVaAlFjJ7AJYKZ
   2aqftxbq4synvdbbgiZRBDIac5d2S4HcKTiKlBPrICWjIF/q/DPw9SwBw
   2tyr2WGSUWdI940txhuXApBwLXiRutDA2hW7PujAMYCYDKmgNWzWehb5t
   HMP8Y4ziVJEFvtXyfBWpoQ8qrC4Ol3jA7uoLxT1sjJbqSvFxp+zSxu5IM
   wBL7lmzp88w/pQPa8wi5BJzj1UJdn0YiDN6Q4mEdtVwhXZEBi5cvUkbXA
   7GIxuDZj6qwHL3JAy87L9Dk4fTAgwFZrTqZaI+QPKP77gQbIFvBIAfvKU
   Q==;
X-CSE-ConnectionGUID: zMPHhNxqRTW9hkKG031ggQ==
X-CSE-MsgGUID: 3NxyX0yETz2t7xKDmTr2yg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5957605"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5957605"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 00:26:15 -0800
X-CSE-ConnectionGUID: KUO+G21QQ9KkQYORb+cq1Q==
X-CSE-MsgGUID: T0MPk9usRBCbQQUsssVQqg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15330292"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa004.jf.intel.com with ESMTP; 10 Dec 2026 00:26:12 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbZTe-000000005HZ-1ora;
	Thu, 10 Dec 2026 08:26:10 +0000
Date: Thu, 10 Dec 2026 16:25:39 +0800
From: kernel test robot <lkp@intel.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org
Subject: [pci:sysfs] BUILD SUCCESS
 898e924c2c1d69fea395b90a4958e1461cfbde7f
Message-ID: <20261210162539.BTPjLR0l-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git sysfs
branch HEAD: 898e924c2c1d69fea395b90a4958e1461cfbde7f  PCI/sysfs: Use user config accessors for serial_number

elapsed time: 1110m

configs tested: 538
configs skipped: 39

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261209    gcc-16.2.0
alpha                 randconfig-2001-20261209    gcc-16.2.0
alpha                 randconfig-2200-20261209    gcc-8.5.0  smatch
alpha                randconfig-r2100-20261209    clang-24   cocci
alpha                randconfig-r2108-20261209    gcc-14     cocci
alpha                randconfig-r2110-20261209    gcc-14     cocci
alpha                randconfig-r2307-20261209    gcc-15.3.0 sparse
arc                               allmodconfig    clang-24
arc                               allmodconfig    gcc-16.2.0
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                               allyesconfig    gcc-16.2.0
arc                           axs101_defconfig    clang-20
arc                           axs103_defconfig    clang-24
arc                           axs103_defconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                      nsimosci_hs_defconfig    gcc-16.2.0
arc                   randconfig-2000-20261209    gcc-8.5.0
arc                   randconfig-2001-20261209    gcc-8.5.0
arc                   randconfig-2002-20261209    gcc-8.5.0
arc                   randconfig-2003-20261209    gcc-8.5.0
arc                   randconfig-2004-20261209    gcc-8.5.0
arc                   randconfig-2005-20261209    gcc-8.5.0
arc                   randconfig-2006-20261209    gcc-8.5.0
arc                   randconfig-2007-20261209    gcc-8.5.0
arc                   randconfig-2200-20261209    gcc-8.5.0  smatch
arc                  randconfig-r2102-20261209    clang-24   cocci
arc                  randconfig-r2103-20261209    gcc-11.5.0 cocci
arc                  randconfig-r2108-20261209    gcc-10.5.0 cocci
arc                  randconfig-r2111-20261209    gcc-14.4.0 cocci
arc                  randconfig-r2300-20261209    gcc-11.5.0 sparse
arc                  randconfig-r2302-20261209    gcc-15.3.0 sparse
arc                  randconfig-r2308-20261209    gcc-15.3.0 sparse
arc                  randconfig-r2310-20261209    gcc-15.3.0 sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                          assabet_defconfig    gcc-11.5.0
arm                          at91_dt_defconfig    clang-17
arm                          bcm2835_defconfig    clang-20
arm                      davinci_all_defconfig    gcc-16.2.0
arm                                  defconfig    gcc-16.2.0
arm                           ep93xx_defconfig    clang-24
arm                    milbeaut_m10v_defconfig    clang-24
arm                           moxart_defconfig    gcc-16.2.0
arm                              mxs_defconfig    clang-17
arm                            omap1_defconfig    clang-17
arm                           pxa910_defconfig    gcc-16.2.0
arm                             qcom_defconfig    clang-17
arm                             qcom_defconfig    gcc-16.2.0
arm                   randconfig-2000-20261209    clang-17
arm                   randconfig-2000-20261209    clang-24
arm                   randconfig-2001-20261209    clang-17
arm                   randconfig-2001-20261209    clang-24
arm                   randconfig-2002-20261209    clang-17
arm                   randconfig-2002-20261209    clang-24
arm                   randconfig-2003-20261209    gcc-8.5.0
arm                   randconfig-2004-20261209    gcc-8.5.0
arm                   randconfig-2005-20261209    gcc-8.5.0
arm                   randconfig-2006-20261209    gcc-8.5.0
arm                   randconfig-2200-20261209    gcc-10.5.0 smatch
arm                  randconfig-r2103-20261209    gcc-8.5.0  cocci
arm                  randconfig-r2107-20261209    clang-18   cocci
arm                  randconfig-r2108-20261209    gcc-14.4.0 cocci
arm                  randconfig-r2304-20261209    clang-23   sparse
arm                  randconfig-r2304-20261209    gcc-11.5.0 sparse
arm                  randconfig-r2304-20261209    gcc-16.2.0 sparse
arm                  randconfig-r2305-20261209    gcc-15.3.0 sparse
arm                              rpc_defconfig    clang-17
arm                          s5pv210_defconfig    gcc-16.2.0
arm                           sp7021_defconfig    clang-24
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261209    clang-17
arm64                 randconfig-2000-20261209    clang-24
arm64                 randconfig-2001-20261209    clang-17
arm64                 randconfig-2001-20261209    clang-24
arm64                 randconfig-2002-20261209    clang-17
arm64                 randconfig-2002-20261209    clang-24
arm64                 randconfig-2003-20261209    gcc-11.5.0
arm64                 randconfig-2004-20261209    gcc-11.5.0
arm64                 randconfig-2005-20261209    gcc-11.5.0
arm64                 randconfig-2006-20261209    gcc-11.5.0
arm64                 randconfig-2200-20261209    clang-17   smatch
arm64                 randconfig-2200-20261209    clang-24   smatch
arm64                randconfig-r2100-20261209    gcc-16.2.0 cocci
arm64                randconfig-r2104-20261209    gcc-11.5.0 cocci
arm64                randconfig-r2104-20261209    gcc-8.5.0  cocci
arm64                randconfig-r2109-20261209    gcc-15.3.0 cocci
arm64                randconfig-r2111-20261209    gcc-15.3.0 cocci
arm64                randconfig-r2305-20261209    clang-23   sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261209    clang-24
csky                  randconfig-2001-20261209    clang-24
csky                  randconfig-2002-20261209    gcc-11.5.0
csky                  randconfig-2003-20261209    gcc-11.5.0
csky                  randconfig-2200-20261209    gcc-12.5.0 smatch
csky                 randconfig-r2103-20261209    gcc-16.2.0 cocci
csky                 randconfig-r2104-20261209    gcc-16.2.0 cocci
csky                 randconfig-r2105-20261209    clang-24   cocci
csky                 randconfig-r2105-20261209    gcc-8.5.0  cocci
csky                 randconfig-r2106-20261209    gcc-15.3.0 cocci
csky                 randconfig-r2107-20261209    gcc-10.5.0 cocci
csky                 randconfig-r2107-20261209    gcc-11.5.0 cocci
csky                 randconfig-r2108-20261209    gcc-11.5.0 cocci
csky                 randconfig-r2109-20261209    gcc-11.5.0 cocci
csky                 randconfig-r2109-20261209    gcc-16.2.0 cocci
csky                 randconfig-r2302-20261209    clang-22   sparse
csky                 randconfig-r2309-20261209    gcc-15.3.0 sparse
csky                 randconfig-r2311-20261209    gcc-14     sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261209    clang-24
hexagon               randconfig-2001-20261209    clang-24
hexagon               randconfig-2002-20261209    gcc-11.5.0
hexagon               randconfig-2003-20261209    gcc-11.5.0
hexagon               randconfig-2200-20261209    clang-24   smatch
hexagon              randconfig-r2101-20261209    clang-24   cocci
hexagon              randconfig-r2102-20261209    gcc-11.5.0 cocci
hexagon              randconfig-r2103-20261209    gcc-11.5.0 cocci
hexagon              randconfig-r2104-20261209    clang-24   cocci
hexagon              randconfig-r2106-20261209    gcc-10.5.0 cocci
hexagon              randconfig-r2109-20261209    clang-18   cocci
hexagon              randconfig-r2111-20261209    gcc-14     cocci
hexagon              randconfig-r2302-20261209    clang-23   sparse
hexagon              randconfig-r2304-20261209    gcc-16.2.0 sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261209    clang-22
i386                  randconfig-2000-20261209    clang-23
i386                  randconfig-2001-20261209    clang-22
i386                  randconfig-2001-20261209    clang-23
i386                  randconfig-2002-20261209    clang-22
i386                  randconfig-2002-20261209    clang-23
i386                  randconfig-2003-20261209    clang-22
i386                  randconfig-2003-20261209    clang-23
i386                  randconfig-2004-20261209    clang-22
i386                  randconfig-2004-20261209    clang-23
i386                  randconfig-2005-20261209    clang-22
i386                  randconfig-2005-20261209    clang-23
i386                  randconfig-2006-20261209    gcc-14
i386                  randconfig-2007-20261209    gcc-14
i386                  randconfig-2008-20261209    gcc-14
i386                  randconfig-2009-20261209    gcc-14
i386                  randconfig-2010-20261209    gcc-14
i386                  randconfig-2011-20261209    gcc-14
i386                  randconfig-2012-20261209    gcc-14
i386                  randconfig-2100-20261209    clang-22   cocci
i386                  randconfig-2100-20261209    clang-23   cocci
i386                  randconfig-2101-20261209    clang-22   cocci
i386                  randconfig-2101-20261209    clang-23   cocci
i386                  randconfig-2102-20261209    clang-22   cocci
i386                  randconfig-2102-20261209    clang-23   cocci
i386                  randconfig-2103-20261209    clang-22   cocci
i386                  randconfig-2103-20261209    clang-23   cocci
i386                  randconfig-2104-20261209    clang-22   cocci
i386                  randconfig-2104-20261209    clang-23   cocci
i386                  randconfig-2105-20261209    clang-22   cocci
i386                  randconfig-2105-20261209    clang-23   cocci
i386                  randconfig-2200-20261209    gcc-14     smatch
i386                  randconfig-2300-20261209    clang-22   sparse
i386                  randconfig-2300-20261209    clang-23   sparse
i386                  randconfig-2301-20261209    clang-22   sparse
i386                  randconfig-2301-20261209    clang-23   sparse
i386                  randconfig-2302-20261209    clang-22   sparse
i386                  randconfig-2302-20261209    clang-23   sparse
i386                 randconfig-r2102-20261209    gcc-16.2.0 cocci
i386                 randconfig-r2108-20261209    clang-18   cocci
i386                 randconfig-r2300-20261209    gcc-16.2.0 sparse
i386                 randconfig-r2301-20261209    clang-23   sparse
i386                 randconfig-r2304-20261209    clang-22   sparse
i386                 randconfig-r2305-20261209    gcc-14     sparse
i386                 randconfig-r2307-20261209    gcc-15.3.0 sparse
i386                 randconfig-r2311-20261209    gcc-15.3.0 sparse
loongarch                         alldefconfig    clang-17
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-22
loongarch                            defconfig    clang-24
loongarch             randconfig-2000-20261209    clang-19
loongarch             randconfig-2001-20261209    clang-19
loongarch             randconfig-2002-20261209    gcc-11.5.0
loongarch             randconfig-2003-20261209    gcc-11.5.0
loongarch             randconfig-2200-20261209    gcc-15.3.0 smatch
loongarch            randconfig-r2106-20261209    gcc-16.2.0 cocci
loongarch            randconfig-r2301-20261209    clang-22   sparse
loongarch            randconfig-r2306-20261209    clang-19   sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                              allyesconfig    gcc-16.2.0
m68k                          apollo_defconfig    clang-24
m68k                                 defconfig    clang-22
m68k                                 defconfig    clang-24
m68k                        m5208evb_defconfig    clang-20
m68k                           multi_defconfig    gcc-16.2.0
m68k                         mvme147_defconfig    gcc-11.5.0
m68k                             q40_defconfig    clang-17
m68k                  randconfig-2000-20261209    gcc-16.2.0
m68k                  randconfig-2001-20261209    gcc-16.2.0
m68k                  randconfig-2200-20261209    gcc-8.5.0  smatch
m68k                 randconfig-r2101-20261209    gcc-16.2.0 cocci
m68k                 randconfig-r2301-20261209    gcc-16.2.0 sparse
m68k                 randconfig-r2305-20261209    gcc-16.2.0 sparse
m68k                         stmark2_defconfig    gcc-16.2.0
microblaze                        alldefconfig    gcc-16.2.0
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-22
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261209    gcc-16.2.0
microblaze            randconfig-2001-20261209    gcc-16.2.0
microblaze            randconfig-2200-20261209    gcc-12.5.0 smatch
microblaze           randconfig-r2300-20261209    gcc-16.2.0 sparse
microblaze           randconfig-r2311-20261209    gcc-11.5.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                           ath79_defconfig    clang-17
mips                            ci20_defconfig    gcc-16.2.0
mips                   decstation_64_defconfig    gcc-16.2.0
mips                      eyeq6lplus_defconfig    gcc-16.2.0
mips                            ip32_defconfig    clang-20
mips                            jazz_defconfig    clang-17
mips                        lemote2f_defconfig    clang-24
mips                       pic32mzda_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261209    gcc-10.5.0
mips                  randconfig-2001-20261209    gcc-10.5.0
mips                  randconfig-2002-20261209    gcc-10.5.0
mips                  randconfig-2200-20261209    clang-17   smatch
mips                 randconfig-r2100-20261209    gcc-8.5.0  cocci
mips                 randconfig-r2102-20261209    clang-22   cocci
mips                 randconfig-r2104-20261209    clang-24   cocci
mips                 randconfig-r2302-20261209    gcc-14     sparse
mips                 randconfig-r2307-20261209    clang-19   sparse
mips                 randconfig-r2310-20261209    gcc-8.5.0  sparse
mips                           rb532_defconfig    clang-17
mips                    sb1250_swarm_defconfig    clang-20
nios2                          3c120_defconfig    clang-24
nios2                             alldefconfig    gcc-11.5.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-19
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-22
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261209    clang-19
nios2                 randconfig-2001-20261209    clang-19
nios2                 randconfig-2002-20261209    gcc-11.5.0
nios2                 randconfig-2003-20261209    gcc-11.5.0
nios2                 randconfig-2200-20261209    gcc-8.5.0  smatch
nios2                randconfig-r2101-20261209    gcc-11.5.0 cocci
nios2                randconfig-r2102-20261209    gcc-11.5.0 cocci
nios2                randconfig-r2109-20261209    clang-20   cocci
nios2                randconfig-r2109-20261209    gcc-10.5.0 cocci
nios2                randconfig-r2111-20261209    gcc-10.5.0 cocci
nios2                randconfig-r2309-20261209    gcc-11.5.0 sparse
nios2                randconfig-r2309-20261209    gcc-14     sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-19
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261209    gcc-10.5.0
openrisc              randconfig-2001-20261209    gcc-10.5.0
openrisc              randconfig-2002-20261209    gcc-10.5.0
openrisc              randconfig-2200-20261209    gcc-12.5.0 smatch
openrisc             randconfig-r2101-20261209    clang-24   cocci
openrisc             randconfig-r2102-20261209    clang-17   cocci
openrisc             randconfig-r2104-20261209    clang-22   cocci
openrisc             randconfig-r2105-20261209    clang-17   cocci
openrisc             randconfig-r2111-20261209    clang-18   cocci
openrisc             randconfig-r2111-20261209    gcc-11.5.0 cocci
openrisc             randconfig-r2300-20261209    gcc-15.3.0 sparse
openrisc             randconfig-r2306-20261209    gcc-14     sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-19
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                            allyesconfig    gcc-16.2.0
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-2000-20261209    clang-19
parisc                randconfig-2001-20261209    clang-19
parisc                randconfig-2002-20261209    gcc-12.5.0
parisc                randconfig-2003-20261209    gcc-12.5.0
parisc                randconfig-2200-20261209    gcc-8.5.0  smatch
parisc               randconfig-r2100-20261209    gcc-11.5.0 cocci
parisc               randconfig-r2106-20261209    clang-18   cocci
parisc               randconfig-r2110-20261209    gcc-14.4.0 cocci
parisc               randconfig-r2302-20261209    gcc-16.2.0 sparse
parisc               randconfig-r2307-20261209    gcc-14     sparse
parisc64                             defconfig    clang-22
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-19
powerpc                            allnoconfig    clang-24
powerpc                     amigaone_defconfig    clang-20
powerpc                         icon_defconfig    gcc-11.5.0
powerpc                      ksi8560_defconfig    gcc-16.2.0
powerpc                    lite5200b_defconfig    clang-17
powerpc                    microwatt_defconfig    clang-20
powerpc                    microwatt_defconfig    gcc-16.2.0
powerpc                  mpc836x_rdk_defconfig    clang-17
powerpc               randconfig-2000-20261209    gcc-13.5.0
powerpc               randconfig-2001-20261209    gcc-13.5.0
powerpc               randconfig-2002-20261209    gcc-13.5.0
powerpc               randconfig-2003-20261209    gcc-12.5.0
powerpc               randconfig-2004-20261209    gcc-12.5.0
powerpc               randconfig-2200-20261209    gcc-9.5.0  smatch
powerpc              randconfig-r2100-20261209    clang-24   cocci
powerpc              randconfig-r2104-20261209    clang-17   cocci
powerpc              randconfig-r2107-20261209    clang-20   cocci
powerpc              randconfig-r2107-20261209    gcc-16.2.0 cocci
powerpc              randconfig-r2108-20261209    clang-20   cocci
powerpc              randconfig-r2109-20261209    gcc-14.4.0 cocci
powerpc              randconfig-r2110-20261209    gcc-11.5.0 cocci
powerpc              randconfig-r2301-20261209    gcc-15.3.0 sparse
powerpc              randconfig-r2308-20261209    gcc-8.5.0  sparse
powerpc              randconfig-r2311-20261209    gcc-14     sparse
powerpc              randconfig-r2311-20261209    gcc-15.3.0 sparse
powerpc                      skiroot_defconfig    clang-20
powerpc                       tqm8xx_defconfig    gcc-16.2.0
powerpc64             randconfig-2000-20261209    gcc-13.5.0
powerpc64             randconfig-2001-20261209    gcc-13.5.0
powerpc64             randconfig-2002-20261209    gcc-13.5.0
powerpc64             randconfig-2003-20261209    gcc-12.5.0
powerpc64             randconfig-2004-20261209    gcc-12.5.0
powerpc64             randconfig-2200-20261209    clang-22   smatch
powerpc64             randconfig-2200-20261209    clang-24   smatch
powerpc64            randconfig-r2103-20261209    clang-24   cocci
powerpc64            randconfig-r2305-20261209    gcc-16.2.0 sparse
powerpc64            randconfig-r2311-20261209    gcc-8.5.0  sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-19
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv              nommu_k210_sdcard_defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261209    clang-24
riscv                 randconfig-2001-20261209    clang-24
riscv                 randconfig-2002-20261209    clang-24
riscv                 randconfig-2003-20261209    clang-24
riscv                 randconfig-2004-20261209    clang-24
riscv                 randconfig-2005-20261209    clang-24
riscv                 randconfig-2006-20261209    gcc-16.2.0
riscv                 randconfig-2007-20261209    gcc-16.2.0
riscv                 randconfig-2200-20261209    clang-17   smatch
riscv                 randconfig-2200-20261209    clang-24   smatch
riscv                randconfig-r2100-20261209    clang-17   cocci
riscv                randconfig-r2101-20261209    clang-17   cocci
riscv                randconfig-r2110-20261209    gcc-15.3.0 cocci
riscv                randconfig-r2300-20261209    gcc-14     sparse
riscv                randconfig-r2307-20261209    gcc-14     sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-19
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261209    gcc-13.5.0
s390                  randconfig-2001-20261209    gcc-13.5.0
s390                  randconfig-2002-20261209    gcc-13.5.0
s390                  randconfig-2003-20261209    gcc-13.5.0
s390                  randconfig-2004-20261209    gcc-13.5.0
s390                  randconfig-2005-20261209    gcc-13.5.0
s390                  randconfig-2006-20261209    gcc-16.2.0
s390                  randconfig-2007-20261209    gcc-16.2.0
s390                  randconfig-2200-20261209    clang-24   smatch
s390                 randconfig-r2103-20261209    clang-22   cocci
s390                 randconfig-r2105-20261209    clang-22   cocci
s390                 randconfig-r2105-20261209    clang-24   cocci
s390                 randconfig-r2106-20261209    gcc-14     cocci
s390                 randconfig-r2303-20261209    gcc-11.5.0 sparse
s390                 randconfig-r2303-20261209    gcc-15.3.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-19
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                allyesconfig    gcc-16.2.0
sh                                   defconfig    gcc-14
sh                    randconfig-2000-20261209    gcc-14.4.0
sh                    randconfig-2001-20261209    gcc-14.4.0
sh                    randconfig-2002-20261209    gcc-14.4.0
sh                    randconfig-2003-20261209    gcc-14.4.0
sh                    randconfig-2004-20261209    gcc-14.4.0
sh                    randconfig-2005-20261209    gcc-14.4.0
sh                    randconfig-2006-20261209    gcc-16.2.0
sh                    randconfig-2007-20261209    gcc-16.2.0
sh                    randconfig-2200-20261209    gcc-12.5.0 smatch
sh                   randconfig-r2102-20261209    gcc-8.5.0  cocci
sh                   randconfig-r2106-20261209    clang-20   cocci
sh                   randconfig-r2108-20261209    gcc-15.3.0 cocci
sh                   randconfig-r2111-20261209    gcc-16.2.0 cocci
sh                   randconfig-r2302-20261209    gcc-16.2.0 sparse
sh                   randconfig-r2306-20261209    gcc-15.3.0 sparse
sh                   randconfig-r2310-20261209    gcc-14     sparse
sh                           sdk7780_defconfig    clang-17
sh                            se7206_defconfig    gcc-11.5.0
sh                            se7343_defconfig    clang-17
sh                            se7343_defconfig    gcc-11.5.0
sh                            se7721_defconfig    clang-24
sh                            se7722_defconfig    gcc-16.2.0
sh                            se7724_defconfig    clang-17
sh                            se7751_defconfig    gcc-16.2.0
sh                            se7780_defconfig    gcc-16.2.0
sh                      sh7710voipgw_defconfig    gcc-16.2.0
sparc                             alldefconfig    clang-17
sparc                              allnoconfig    clang-19
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261209    gcc-14
sparc                 randconfig-2001-20261209    gcc-14
sparc                 randconfig-2002-20261209    gcc-10.5.0
sparc                 randconfig-2003-20261209    gcc-10.5.0
sparc                 randconfig-2200-20261209    gcc-8.5.0  smatch
sparc                randconfig-r2100-20261209    gcc-11.5.0 cocci
sparc                randconfig-r2106-20261209    gcc-14.4.0 cocci
sparc                randconfig-r2107-20261209    gcc-14.4.0 cocci
sparc                randconfig-r2301-20261209    gcc-11.5.0 sparse
sparc                randconfig-r2310-20261209    gcc-15.3.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261209    gcc-14
sparc64               randconfig-2001-20261209    gcc-14
sparc64               randconfig-2002-20261209    gcc-10.5.0
sparc64               randconfig-2003-20261209    gcc-10.5.0
sparc64               randconfig-2200-20261209    clang-20   smatch
sparc64              randconfig-r2101-20261209    gcc-8.5.0  cocci
sparc64              randconfig-r2107-20261209    gcc-15.3.0 cocci
sparc64              randconfig-r2108-20261209    gcc-16.2.0 cocci
sparc64              randconfig-r2110-20261209    clang-18   cocci
sparc64              randconfig-r2110-20261209    clang-20   cocci
sparc64              randconfig-r2303-20261209    gcc-16.2.0 sparse
sparc64              randconfig-r2304-20261209    gcc-14     sparse
sparc64              randconfig-r2306-20261209    gcc-15.3.0 sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-19
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261209    gcc-14
um                    randconfig-2001-20261209    gcc-14
um                    randconfig-2002-20261209    gcc-10.5.0
um                    randconfig-2003-20261209    gcc-10.5.0
um                    randconfig-2200-20261209    gcc-14     smatch
um                   randconfig-r2102-20261209    clang-24   cocci
um                   randconfig-r2103-20261209    clang-17   cocci
um                   randconfig-r2105-20261209    gcc-11.5.0 cocci
um                   randconfig-r2303-20261209    clang-22   sparse
um                   randconfig-r2308-20261209    gcc-14     sparse
um                            x86_64_defconfig    gcc-14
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
x86_64                                   kexec    clang-23
x86_64                randconfig-2000-20261209    gcc-14
x86_64                randconfig-2001-20261209    gcc-14
x86_64                randconfig-2002-20261209    gcc-14
x86_64                randconfig-2003-20261209    gcc-14
x86_64                randconfig-2004-20261209    gcc-14
x86_64                randconfig-2005-20261209    gcc-14
x86_64                randconfig-2006-20261209    gcc-12
x86_64                randconfig-2007-20261209    gcc-12
x86_64                randconfig-2008-20261209    gcc-12
x86_64                randconfig-2009-20261209    gcc-12
x86_64                randconfig-2010-20261209    gcc-12
x86_64                randconfig-2011-20261209    gcc-12
x86_64                randconfig-2100-20261209    gcc-13     cocci
x86_64                randconfig-2101-20261209    gcc-13     cocci
x86_64                randconfig-2102-20261209    gcc-13     cocci
x86_64                randconfig-2103-20261209    gcc-13     cocci
x86_64                randconfig-2104-20261209    gcc-13     cocci
x86_64                randconfig-2105-20261209    gcc-13     cocci
x86_64                randconfig-2200-20261209    gcc-14     smatch
x86_64                randconfig-2300-20261209    clang-22   sparse
x86_64                randconfig-2300-20261209    clang-23   sparse
x86_64                randconfig-2301-20261209    clang-22   sparse
x86_64                randconfig-2301-20261209    clang-23   sparse
x86_64                randconfig-2302-20261209    clang-22   sparse
x86_64                randconfig-2302-20261209    clang-23   sparse
x86_64               randconfig-r2101-20261209    clang-22   cocci
x86_64               randconfig-r2103-20261209    clang-24   cocci
x86_64               randconfig-r2109-20261209    gcc-14     cocci
x86_64               randconfig-r2110-20261209    gcc-10.5.0 cocci
x86_64               randconfig-r2111-20261209    clang-20   cocci
x86_64               randconfig-r2300-20261209    clang-22   sparse
x86_64               randconfig-r2300-20261209    clang-23   sparse
x86_64               randconfig-r2301-20261209    gcc-14     sparse
x86_64               randconfig-r2307-20261209    gcc-8.5.0  sparse
x86_64               randconfig-r2309-20261209    gcc-8.5.0  sparse
x86_64               randconfig-r2310-20261209    gcc-14     sparse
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
xtensa                             allnoconfig    clang-19
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-2000-20261209    clang-24
xtensa                randconfig-2001-20261209    clang-24
xtensa                randconfig-2002-20261209    gcc-10.5.0
xtensa                randconfig-2003-20261209    gcc-10.5.0
xtensa                randconfig-2200-20261209    gcc-10.5.0 smatch
xtensa               randconfig-r2100-20261209    clang-22   cocci
xtensa               randconfig-r2101-20261209    gcc-11.5.0 cocci
xtensa               randconfig-r2104-20261209    gcc-11.5.0 cocci
xtensa               randconfig-r2105-20261209    gcc-16.2.0 cocci
xtensa               randconfig-r2107-20261209    gcc-14     cocci
xtensa               randconfig-r2110-20261209    gcc-16.2.0 cocci
xtensa               randconfig-r2306-20261209    gcc-8.5.0  sparse
xtensa               randconfig-r2308-20261209    gcc-11.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
