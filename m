Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011135;
	b=eOV7uJo95yg/Pop7Rib1aXpGEsh3N1EG2Gzv+SDLeQMQXtrvkqc8RoLt/uUKXmPhWcsv
	 PWV1XhJxyCBmLpAuFoHx3nxg0e1WzYWkwh139Hj/U0GLMqswJm5XC/0MMWwD1YpWzMgtR
	 EByzhlPC8rh96LpbuiIp9/e3/KkjLylJnjVf7NIVWhj7/F/AnyIqrqWGX3Rma6UOm5UAX
	 CqNezHDGMThB8xOvbPEq2Sb0HYXtXqeTrLFXFXKu2lPG+OveN8eDt2ZnSCdzeRLqeqpga
	 r91QoDNkFuukk/qYXMNfwEdG+9bDuzFEB51uUWABZlIqvsEMyJpqmhTj4O93rQO0oYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011135;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=RlUVFty+SJCWVvLZSJCZMC7JQXATmvfsDweYB1RLq6Y=;
	b=nSZlRIIDk1hKXIwe+kxb5YIsIh33Uz2QIwF+HSckeyJJiBInLdHfPnJgKvgMS1v7kXwZ
	 PQNZVe0j7AutBZH3IIibsqbtFX4Tqix4pge+6DIMK+ck0nSr61mf4OkI1bpr10sR+RE3m
	 zHAVZwyqTfvcacaUdKgym/wo2986aIOQVjAzVONAd0nTyIB018zfdTJcIRdzPbdAcs9YS
	 lHxl586uvtndgjvcWybw965FDPWFSA3OUs+TdW/qMnCHTE8KGvB8W3pIemzdYUmWNKYbj
	 DzxDBhw0m5IdVF1DCefC0XUAklWbYkIORNt8pGptL4xlCnB7NtZNjgxK5LL6G7uVM0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lSm7HkVU;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E94606A6AA
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 17:45:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E94606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lSm7HkVU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797011135; x=1828547135;
  h=date:from:to:cc:subject:message-id;
  bh=RlUVFty+SJCWVvLZSJCZMC7JQXATmvfsDweYB1RLq6Y=;
  b=lSm7HkVUorzMnTu/ZAkb3NydJnwfdBqRuShhdcEF4qNFNFZuEYpLKbAw
   qdO4GeUrwqluQBUq/Gte/LOa0T+7sGo98pn9PekNxzBbAFL0HBOHWkGdX
   g77tgb7WcmgtGFVlY/YZHxrAjdNYjypBg/fyekul8Bn4wg773lWjG1bU4
   OReQ6Dv1+HJJK5CxTE6nZFWmxxl+xMYr+bV4S9VoXEwKZ85qtfj2qlhvp
   Y1wgmh0U17QiEv6rgYCq8ok4ErYGWMsXElie2vjRKJLW4VeaouxAA1OAm
   72XvkxUTLtUf4mgeV9ydAOQXkwEWfuSnVYNELu46gQL8Vm35b3Rf7jddk
   A==;
X-CSE-ConnectionGUID: Uf3zUuTXSVG57UcYOyPPmQ==
X-CSE-MsgGUID: SMCF0STfQZCg3TP/FZZ3Zg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5963192"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5963192"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:45:34 -0800
X-CSE-ConnectionGUID: CrUyHFBeRcW+GBCgxKmmGw==
X-CSE-MsgGUID: H9ke+zthS7S9gCePkawS3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16335343"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa006.fm.intel.com with ESMTP; 11 Dec 2026 09:45:32 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xc4gT-00000000AXd-2igQ;
	Fri, 11 Dec 2026 17:45:29 +0000
Date: Sat, 12 Dec 2026 01:45:13 +0800
From: kernel test robot <lkp@intel.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org
Subject: [pci:for-linus] BUILD SUCCESS
 b788bedeca21f1566725849096fee77164c8db51
Message-ID: <20261212014513.SXvhbYK2-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git for-linus
branch HEAD: b788bedeca21f1566725849096fee77164c8db51  PCI/sysfs: Fix pci_write_legacy_io() lockdown checking

elapsed time: 1570m

configs tested: 785
configs skipped: 30

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                    alldefconfig    gcc-16.2.0
alpha                     allnoconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261209    gcc-16.2.0
alpha        randconfig-2000-20261210    gcc-12.5.0
alpha        randconfig-2000-20261211    gcc-8.5.0
alpha        randconfig-2001-20261209    gcc-16.2.0
alpha        randconfig-2001-20261210    gcc-12.5.0
alpha        randconfig-2001-20261211    gcc-8.5.0
alpha        randconfig-2200-20261209    gcc-8.5.0  smatch
alpha        randconfig-2200-20261210    gcc-16.2.0 smatch
alpha        randconfig-2200-20261211    gcc-8.5.0  smatch
alpha       randconfig-r2101-20261210    gcc-12.5.0 cocci
alpha       randconfig-r2102-20261209    gcc-8.5.0  cocci
alpha       randconfig-r2108-20261210    clang-17   cocci
alpha       randconfig-r2302-20261211    gcc-11.5.0 sparse
alpha       randconfig-r2306-20261210    clang-20   sparse
alpha       randconfig-r2308-20261210    gcc-8.5.0  sparse
alpha       randconfig-r2309-20261209    gcc-15.3.0 sparse
alpha       randconfig-r2309-20261210    gcc-8.5.0  sparse
arc                       allnoconfig    gcc-16.2.0
arc                  axs101_defconfig    clang-21
arc                         defconfig    gcc-16.2.0
arc                 haps_hs_defconfig    gcc-16.2.0
arc             haps_hs_smp_defconfig    gcc-16.2.0
arc                nsimosci_defconfig    gcc-14
arc             nsimosci_hs_defconfig    gcc-16.2.0
arc         nsimosci_hs_smp_defconfig    gcc-14
arc          randconfig-2000-20261210    gcc-16.2.0
arc          randconfig-2000-20261211    gcc-8.5.0
arc          randconfig-2001-20261210    gcc-16.2.0
arc          randconfig-2001-20261211    gcc-8.5.0
arc          randconfig-2002-20261210    gcc-16.2.0
arc          randconfig-2002-20261211    gcc-8.5.0
arc          randconfig-2003-20261210    gcc-16.2.0
arc          randconfig-2003-20261211    gcc-8.5.0
arc          randconfig-2004-20261210    gcc-16.2.0
arc          randconfig-2004-20261211    gcc-8.5.0
arc          randconfig-2005-20261210    gcc-16.2.0
arc          randconfig-2005-20261211    gcc-8.5.0
arc          randconfig-2006-20261210    gcc-16.2.0
arc          randconfig-2006-20261211    clang-19
arc          randconfig-2007-20261210    gcc-16.2.0
arc          randconfig-2007-20261211    clang-19
arc          randconfig-2200-20261209    gcc-8.5.0  smatch
arc          randconfig-2200-20261210    gcc-12.5.0 smatch
arc          randconfig-2200-20261211    gcc-9.5.0  smatch
arc         randconfig-r2100-20261210    clang-18   cocci
arc         randconfig-r2102-20261210    clang-18   cocci
arc         randconfig-r2102-20261210    gcc-16.2.0 cocci
arc         randconfig-r2109-20261210    gcc-11.5.0 cocci
arc         randconfig-r2301-20261210    gcc-13.5.0 sparse
arc         randconfig-r2303-20261210    gcc-13.5.0 sparse
arc         randconfig-r2305-20261210    gcc-14.4.0 sparse
arc            vdk_hs38_smp_defconfig    gcc-16.2.0
arm                       allnoconfig    gcc-16.2.0
arm                  collie_defconfig    gcc-16.2.0
arm                         defconfig    gcc-16.2.0
arm                    hisi_defconfig    gcc-16.2.0
arm              integrator_defconfig    gcc-16.2.0
arm                 lpc32xx_defconfig    gcc-16.2.0
arm           milbeaut_m10v_defconfig    gcc-16.2.0
arm               multi_v4t_defconfig    gcc-16.2.0
arm                multi_v7_defconfig    gcc-16.2.0
arm                  pxa3xx_defconfig    gcc-16.2.0
arm          randconfig-2000-20261209    clang-24
arm          randconfig-2000-20261210    clang-24
arm          randconfig-2000-20261211    clang-24
arm          randconfig-2001-20261209    clang-24
arm          randconfig-2001-20261210    clang-24
arm          randconfig-2001-20261211    clang-24
arm          randconfig-2002-20261209    clang-24
arm          randconfig-2002-20261210    clang-24
arm          randconfig-2002-20261211    clang-24
arm          randconfig-2003-20261210    gcc-16.2.0
arm          randconfig-2003-20261211    clang-19
arm          randconfig-2004-20261210    gcc-16.2.0
arm          randconfig-2004-20261211    clang-19
arm          randconfig-2005-20261210    gcc-16.2.0
arm          randconfig-2005-20261211    clang-19
arm          randconfig-2006-20261210    gcc-16.2.0
arm          randconfig-2006-20261211    clang-19
arm          randconfig-2200-20261209    gcc-10.5.0 smatch
arm          randconfig-2200-20261210    gcc-14.4.0 smatch
arm          randconfig-2200-20261211    gcc-8.5.0  smatch
arm         randconfig-r2100-20261209    gcc-8.5.0  cocci
arm         randconfig-r2103-20261210    gcc-8.5.0  cocci
arm         randconfig-r2107-20261210    gcc-12.5.0 cocci
arm         randconfig-r2108-20261210    gcc-8.5.0  cocci
arm         randconfig-r2300-20261211    gcc-11.5.0 sparse
arm         randconfig-r2302-20261209    gcc-13.5.0 sparse
arm         randconfig-r2304-20261210    gcc-16.2.0 sparse
arm                spear3xx_defconfig    gcc-16.2.0
arm                   spitz_defconfig    gcc-16.2.0
arm                   stm32_defconfig    gcc-16.2.0
arm               versatile_defconfig    gcc-16.2.0
arm            vt8500_v6_v7_defconfig    gcc-16.2.0
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261209    clang-24
arm64        randconfig-2000-20261210    clang-24
arm64        randconfig-2000-20261211    clang-24
arm64        randconfig-2001-20261209    clang-24
arm64        randconfig-2001-20261210    clang-24
arm64        randconfig-2001-20261211    clang-24
arm64        randconfig-2002-20261209    clang-24
arm64        randconfig-2002-20261210    clang-24
arm64        randconfig-2002-20261211    clang-24
arm64        randconfig-2003-20261210    gcc-16.2.0
arm64        randconfig-2003-20261211    gcc-9.5.0
arm64        randconfig-2004-20261210    gcc-16.2.0
arm64        randconfig-2004-20261211    gcc-9.5.0
arm64        randconfig-2005-20261210    gcc-16.2.0
arm64        randconfig-2005-20261211    gcc-9.5.0
arm64        randconfig-2006-20261210    gcc-16.2.0
arm64        randconfig-2006-20261211    gcc-9.5.0
arm64        randconfig-2200-20261210    gcc-8.5.0  smatch
arm64       randconfig-r2103-20261210    gcc-9.5.0  cocci
arm64       randconfig-r2103-20261211    clang-24   cocci
arm64       randconfig-r2104-20261210    clang-18   cocci
arm64       randconfig-r2105-20261210    gcc-12.5.0 cocci
arm64       randconfig-r2106-20261211    clang-17   cocci
arm64       randconfig-r2107-20261210    gcc-11.5.0 cocci
arm64       randconfig-r2109-20261210    clang-17   cocci
arm64       randconfig-r2110-20261210    gcc-11.5.0 cocci
arm64       randconfig-r2111-20261210    gcc-8.5.0  cocci
arm64       randconfig-r2301-20261211    gcc-11.5.0 sparse
arm64       randconfig-r2303-20261209    gcc-13.5.0 sparse
arm64       randconfig-r2303-20261210    gcc-15.3.0 sparse
arm64       randconfig-r2305-20261209    gcc-13.5.0 sparse
arm64       randconfig-r2306-20261211    gcc-10.5.0 sparse
arm64       randconfig-r2306-20261211    gcc-9.5.0  sparse
arm64       randconfig-r2308-20261210    gcc-8.5.0  sparse
arm64       randconfig-r2310-20261210    gcc-9.5.0  sparse
csky                     alldefconfig    clang-21
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261209    clang-24
csky         randconfig-2000-20261210    gcc-16.2.0
csky         randconfig-2000-20261211    gcc-11.5.0
csky         randconfig-2001-20261209    clang-24
csky         randconfig-2001-20261210    gcc-16.2.0
csky         randconfig-2001-20261211    gcc-11.5.0
csky         randconfig-2002-20261210    gcc-16.2.0
csky         randconfig-2002-20261211    gcc-9.5.0
csky         randconfig-2003-20261210    gcc-16.2.0
csky         randconfig-2003-20261211    gcc-9.5.0
csky         randconfig-2200-20261209    gcc-12.5.0 smatch
csky         randconfig-2200-20261210    gcc-16.2.0 smatch
csky         randconfig-2200-20261211    gcc-9.5.0  smatch
csky        randconfig-r2105-20261210    gcc-9.5.0  cocci
csky        randconfig-r2106-20261210    gcc-11.5.0 cocci
csky        randconfig-r2107-20261209    gcc-11.5.0 cocci
csky        randconfig-r2108-20261209    gcc-11.5.0 cocci
csky        randconfig-r2109-20261209    gcc-11.5.0 cocci
csky        randconfig-r2302-20261210    gcc-13.5.0 sparse
csky        randconfig-r2306-20261210    gcc-9.5.0  sparse
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261209    clang-24
hexagon      randconfig-2000-20261210    gcc-16.2.0
hexagon      randconfig-2000-20261211    gcc-11.5.0
hexagon      randconfig-2001-20261209    clang-24
hexagon      randconfig-2001-20261210    gcc-16.2.0
hexagon      randconfig-2001-20261211    gcc-11.5.0
hexagon      randconfig-2002-20261210    clang-24
hexagon      randconfig-2002-20261211    clang-24
hexagon      randconfig-2003-20261210    clang-24
hexagon      randconfig-2003-20261211    clang-24
hexagon      randconfig-2200-20261209    clang-24   smatch
hexagon      randconfig-2200-20261210    clang-17   smatch
hexagon      randconfig-2200-20261210    clang-24   smatch
hexagon      randconfig-2200-20261211    clang-20   smatch
hexagon     randconfig-r2100-20261210    clang-24   cocci
hexagon     randconfig-r2100-20261211    clang-24   cocci
hexagon     randconfig-r2102-20261211    clang-24   cocci
hexagon     randconfig-r2104-20261211    clang-24   cocci
hexagon     randconfig-r2106-20261210    gcc-12.5.0 cocci
hexagon     randconfig-r2109-20261210    gcc-12.5.0 cocci
hexagon     randconfig-r2304-20261210    gcc-9.5.0  sparse
hexagon     randconfig-r2307-20261211    gcc-10.5.0 sparse
hexagon     randconfig-r2308-20261211    gcc-10.5.0 sparse
hexagon     randconfig-r2310-20261210    gcc-13.5.0 sparse
i386                      allnoconfig    gcc-16.2.0
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261209    clang-22
i386         randconfig-2000-20261210    gcc-14
i386         randconfig-2000-20261211    clang-22
i386         randconfig-2001-20261209    clang-22
i386         randconfig-2001-20261210    gcc-14
i386         randconfig-2001-20261211    clang-22
i386         randconfig-2002-20261209    clang-22
i386         randconfig-2002-20261210    gcc-14
i386         randconfig-2002-20261211    clang-22
i386         randconfig-2003-20261209    clang-22
i386         randconfig-2003-20261210    gcc-14
i386         randconfig-2003-20261211    clang-22
i386         randconfig-2004-20261209    clang-22
i386         randconfig-2004-20261210    gcc-14
i386         randconfig-2004-20261211    clang-22
i386         randconfig-2005-20261209    clang-22
i386         randconfig-2005-20261210    gcc-14
i386         randconfig-2005-20261211    clang-22
i386         randconfig-2006-20261210    gcc-14
i386         randconfig-2006-20261211    gcc-14
i386         randconfig-2007-20261210    gcc-14
i386         randconfig-2007-20261211    gcc-14
i386         randconfig-2008-20261210    gcc-14
i386         randconfig-2008-20261211    gcc-14
i386         randconfig-2009-20261210    gcc-14
i386         randconfig-2009-20261211    gcc-14
i386         randconfig-2010-20261210    gcc-14
i386         randconfig-2010-20261211    gcc-14
i386         randconfig-2011-20261210    gcc-14
i386         randconfig-2011-20261211    gcc-14
i386         randconfig-2012-20261210    gcc-14
i386         randconfig-2012-20261211    gcc-14
i386         randconfig-2100-20261209    clang-22   cocci
i386         randconfig-2100-20261210    gcc-14     cocci
i386         randconfig-2100-20261211    clang-22   cocci
i386         randconfig-2101-20261209    clang-22   cocci
i386         randconfig-2101-20261210    gcc-14     cocci
i386         randconfig-2101-20261211    clang-22   cocci
i386         randconfig-2102-20261209    clang-22   cocci
i386         randconfig-2102-20261210    gcc-14     cocci
i386         randconfig-2102-20261211    clang-22   cocci
i386         randconfig-2103-20261209    clang-22   cocci
i386         randconfig-2103-20261210    gcc-14     cocci
i386         randconfig-2103-20261211    clang-22   cocci
i386         randconfig-2104-20261209    clang-22   cocci
i386         randconfig-2104-20261210    gcc-14     cocci
i386         randconfig-2104-20261211    clang-22   cocci
i386         randconfig-2105-20261209    clang-22   cocci
i386         randconfig-2105-20261210    gcc-14     cocci
i386         randconfig-2105-20261211    clang-22   cocci
i386         randconfig-2200-20261210    gcc-12     smatch
i386         randconfig-2200-20261211    clang-22   smatch
i386         randconfig-2300-20261211    gcc-14     sparse
i386         randconfig-2301-20261210    gcc-14     sparse
i386         randconfig-2301-20261211    gcc-14     sparse
i386         randconfig-2302-20261211    gcc-14     sparse
i386        randconfig-r2101-20261209    gcc-8.5.0  cocci
i386        randconfig-r2105-20261210    clang-24   cocci
i386        randconfig-r2106-20261210    gcc-8.5.0  cocci
i386        randconfig-r2107-20261210    gcc-9.5.0  cocci
i386        randconfig-r2107-20261211    clang-17   cocci
i386        randconfig-r2108-20261210    gcc-11.5.0 cocci
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    clang-22
loongarch                   defconfig    clang-24
loongarch        loongson64_defconfig    gcc-16.2.0
loongarch    randconfig-2000-20261209    clang-19
loongarch    randconfig-2000-20261210    gcc-8.5.0
loongarch    randconfig-2000-20261211    gcc-9.5.0
loongarch    randconfig-2001-20261209    clang-19
loongarch    randconfig-2001-20261210    gcc-8.5.0
loongarch    randconfig-2001-20261211    gcc-9.5.0
loongarch    randconfig-2002-20261210    clang-24
loongarch    randconfig-2002-20261211    clang-24
loongarch    randconfig-2003-20261210    clang-24
loongarch    randconfig-2003-20261211    clang-24
loongarch    randconfig-2200-20261209    gcc-15.3.0 smatch
loongarch    randconfig-2200-20261210    gcc-16.2.0 smatch
loongarch    randconfig-2200-20261211    clang-21   smatch
loongarch   randconfig-r2100-20261211    clang-24   cocci
loongarch   randconfig-r2101-20261210    gcc-8.5.0  cocci
loongarch   randconfig-r2101-20261211    clang-24   cocci
loongarch   randconfig-r2103-20261210    gcc-12.5.0 cocci
loongarch   randconfig-r2110-20261210    gcc-12.5.0 cocci
loongarch   randconfig-r2300-20261210    gcc-13.5.0 sparse
loongarch   randconfig-r2301-20261209    gcc-13.5.0 sparse
loongarch   randconfig-r2301-20261210    gcc-8.5.0  sparse
loongarch   randconfig-r2306-20261209    gcc-15.3.0 sparse
loongarch   randconfig-r2307-20261210    gcc-11.5.0 sparse
m68k                      allnoconfig    gcc-16.2.0
m68k                  amiga_defconfig    gcc-16.2.0
m68k                  atari_defconfig    gcc-16.2.0
m68k                        defconfig    clang-22
m68k                        defconfig    clang-24
m68k               m5275evb_defconfig    gcc-16.2.0
m68k                mvme147_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261209    gcc-16.2.0
m68k         randconfig-2000-20261210    gcc-12.5.0
m68k         randconfig-2000-20261211    gcc-8.5.0
m68k         randconfig-2001-20261209    gcc-16.2.0
m68k         randconfig-2001-20261210    gcc-12.5.0
m68k         randconfig-2001-20261211    gcc-8.5.0
m68k         randconfig-2200-20261209    gcc-8.5.0  smatch
m68k         randconfig-2200-20261210    gcc-13.5.0 smatch
m68k         randconfig-2200-20261211    gcc-16.2.0 smatch
m68k        randconfig-r2100-20261210    gcc-9.5.0  cocci
m68k        randconfig-r2104-20261210    gcc-12.5.0 cocci
m68k        randconfig-r2108-20261210    gcc-12.5.0 cocci
m68k        randconfig-r2109-20261210    gcc-8.5.0  cocci
m68k        randconfig-r2300-20261210    gcc-14.4.0 sparse
m68k        randconfig-r2302-20261210    gcc-15.3.0 sparse
m68k        randconfig-r2303-20261210    gcc-14.4.0 sparse
m68k        randconfig-r2303-20261210    gcc-16.2.0 sparse
microblaze                allnoconfig    gcc-16.2.0
microblaze                  defconfig    clang-22
microblaze                  defconfig    clang-24
microblaze              mmu_defconfig    clang-21
microblaze   randconfig-2000-20261209    gcc-16.2.0
microblaze   randconfig-2000-20261210    gcc-12.5.0
microblaze   randconfig-2000-20261211    gcc-8.5.0
microblaze   randconfig-2001-20261209    gcc-16.2.0
microblaze   randconfig-2001-20261210    gcc-12.5.0
microblaze   randconfig-2001-20261211    gcc-8.5.0
microblaze   randconfig-2200-20261209    gcc-12.5.0 smatch
microblaze   randconfig-2200-20261210    gcc-8.5.0  smatch
microblaze   randconfig-2200-20261211    gcc-9.5.0  smatch
microblaze  randconfig-r2108-20261210    gcc-9.5.0  cocci
microblaze  randconfig-r2109-20261211    clang-17   cocci
microblaze  randconfig-r2305-20261210    gcc-16.2.0 sparse
microblaze  randconfig-r2305-20261210    gcc-8.5.0  sparse
microblaze  randconfig-r2307-20261210    gcc-8.5.0  sparse
microblaze  randconfig-r2309-20261210    gcc-12     sparse
mips                      allnoconfig    gcc-16.2.0
mips                 bigsur_defconfig    gcc-16.2.0
mips          cavium_octeon_defconfig    gcc-16.2.0
mips                   jazz_defconfig    clang-21
mips                  malta_defconfig    gcc-16.2.0
mips          maltasmvp_eva_defconfig    gcc-16.2.0
mips                   mtx1_defconfig    gcc-16.2.0
mips         randconfig-2000-20261210    gcc-8.5.0
mips         randconfig-2000-20261211    gcc-15.3.0
mips         randconfig-2001-20261210    gcc-8.5.0
mips         randconfig-2001-20261211    gcc-15.3.0
mips         randconfig-2002-20261210    gcc-8.5.0
mips         randconfig-2002-20261211    gcc-15.3.0
mips         randconfig-2200-20261210    gcc-8.5.0  smatch
mips         randconfig-2200-20261211    clang-24   smatch
mips        randconfig-r2106-20261210    gcc-8.5.0  cocci
mips        randconfig-r2107-20261210    clang-17   cocci
mips        randconfig-r2111-20261210    clang-17   cocci
mips        randconfig-r2304-20261210    gcc-15.3.0 sparse
mips                  rb532_defconfig    clang-21
mips           sb1250_swarm_defconfig    gcc-16.2.0
mips                vocore2_defconfig    gcc-16.2.0
nios2                 3c120_defconfig    gcc-16.2.0
nios2                     allnoconfig    clang-19
nios2                       defconfig    clang-22
nios2                       defconfig    clang-24
nios2        randconfig-2000-20261209    clang-19
nios2        randconfig-2000-20261210    gcc-8.5.0
nios2        randconfig-2000-20261211    gcc-9.5.0
nios2        randconfig-2001-20261209    clang-19
nios2        randconfig-2001-20261210    gcc-8.5.0
nios2        randconfig-2001-20261211    gcc-9.5.0
nios2        randconfig-2002-20261210    clang-24
nios2        randconfig-2002-20261211    clang-24
nios2        randconfig-2003-20261210    clang-24
nios2        randconfig-2003-20261211    clang-24
nios2        randconfig-2200-20261209    gcc-8.5.0  smatch
nios2        randconfig-2200-20261210    gcc-11.5.0 smatch
nios2        randconfig-2200-20261211    gcc-8.5.0  smatch
nios2       randconfig-r2100-20261210    gcc-8.5.0  cocci
nios2       randconfig-r2100-20261210    gcc-9.5.0  cocci
nios2       randconfig-r2103-20261209    gcc-8.5.0  cocci
nios2       randconfig-r2109-20261210    gcc-9.5.0  cocci
nios2       randconfig-r2111-20261210    gcc-8.5.0  cocci
nios2       randconfig-r2300-20261210    gcc-15.3.0 sparse
nios2       randconfig-r2306-20261210    gcc-11.5.0 sparse
nios2       randconfig-r2308-20261210    gcc-11.5.0 sparse
nios2       randconfig-r2308-20261210    gcc-15.3.0 sparse
nios2       randconfig-r2309-20261210    gcc-11.5.0 sparse
nios2       randconfig-r2310-20261209    gcc-15.3.0 sparse
openrisc                  allnoconfig    clang-19
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261210    gcc-8.5.0
openrisc     randconfig-2000-20261211    gcc-15.3.0
openrisc     randconfig-2001-20261210    gcc-8.5.0
openrisc     randconfig-2001-20261211    gcc-15.3.0
openrisc     randconfig-2002-20261210    gcc-8.5.0
openrisc     randconfig-2002-20261211    gcc-15.3.0
openrisc     randconfig-2200-20261209    gcc-12.5.0 smatch
openrisc     randconfig-2200-20261210    gcc-16.2.0 smatch
openrisc     randconfig-2200-20261211    gcc-9.5.0  smatch
openrisc    randconfig-r2101-20261210    clang-24   cocci
openrisc    randconfig-r2101-20261211    clang-24   cocci
openrisc    randconfig-r2102-20261210    gcc-8.5.0  cocci
openrisc    randconfig-r2103-20261210    clang-24   cocci
openrisc    randconfig-r2106-20261210    gcc-12.5.0 cocci
openrisc    randconfig-r2111-20261209    gcc-11.5.0 cocci
openrisc    randconfig-r2111-20261210    gcc-11.5.0 cocci
openrisc    randconfig-r2300-20261210    gcc-16.2.0 sparse
openrisc    randconfig-r2301-20261210    gcc-9.5.0  sparse
openrisc    randconfig-r2302-20261210    gcc-8.5.0  sparse
openrisc    randconfig-r2310-20261210    gcc-12     sparse
openrisc         simple_smp_defconfig    gcc-16.2.0
parisc                    allnoconfig    clang-19
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261209    clang-19
parisc       randconfig-2000-20261210    gcc-8.5.0
parisc       randconfig-2000-20261211    gcc-9.5.0
parisc       randconfig-2001-20261209    clang-19
parisc       randconfig-2001-20261210    gcc-8.5.0
parisc       randconfig-2001-20261211    gcc-9.5.0
parisc       randconfig-2002-20261209    gcc-12.5.0
parisc       randconfig-2002-20261210    gcc-15.3.0
parisc       randconfig-2002-20261211    gcc-10.5.0
parisc       randconfig-2003-20261209    gcc-12.5.0
parisc       randconfig-2003-20261210    gcc-15.3.0
parisc       randconfig-2003-20261211    gcc-10.5.0
parisc       randconfig-2200-20261209    gcc-8.5.0  smatch
parisc       randconfig-2200-20261210    gcc-8.5.0  smatch
parisc       randconfig-2200-20261211    gcc-15.3.0 smatch
parisc      randconfig-r2101-20261210    gcc-9.5.0  cocci
parisc      randconfig-r2102-20261210    gcc-12.5.0 cocci
parisc      randconfig-r2102-20261210    gcc-9.5.0  cocci
parisc      randconfig-r2104-20261209    gcc-8.5.0  cocci
parisc      randconfig-r2104-20261211    clang-24   cocci
parisc      randconfig-r2105-20261210    gcc-16.2.0 cocci
parisc      randconfig-r2106-20261210    clang-17   cocci
parisc      randconfig-r2110-20261210    gcc-12.5.0 cocci
parisc      randconfig-r2111-20261210    gcc-12.5.0 cocci
parisc      randconfig-r2301-20261210    gcc-15.3.0 sparse
parisc      randconfig-r2302-20261210    gcc-9.5.0  sparse
parisc      randconfig-r2307-20261210    gcc-8.5.0  sparse
parisc      randconfig-r2308-20261210    gcc-13.5.0 sparse
parisc      randconfig-r2310-20261210    gcc-15.3.0 sparse
parisc      randconfig-r2310-20261210    gcc-8.5.0  sparse
parisc      randconfig-r2311-20261210    gcc-9.5.0  sparse
parisc64                    defconfig    clang-22
parisc64                    defconfig    clang-24
powerpc                   allnoconfig    clang-19
powerpc           bluestone_defconfig    clang-21
powerpc              cm5200_defconfig    gcc-16.2.0
powerpc           currituck_defconfig    gcc-16.2.0
powerpc               ebony_defconfig    gcc-16.2.0
powerpc              ep88xc_defconfig    gcc-14
powerpc              katmai_defconfig    gcc-14
powerpc         mpc832x_rdb_defconfig    gcc-14
powerpc         mpc832x_rdb_defconfig    gcc-16.2.0
powerpc         mpc837x_rdb_defconfig    gcc-16.2.0
powerpc          mpc885_ads_defconfig    gcc-16.2.0
powerpc              pasemi_defconfig    gcc-16.2.0
powerpc             ppa8548_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261209    gcc-13.5.0
powerpc      randconfig-2000-20261210    gcc-10.5.0
powerpc      randconfig-2000-20261211    gcc-16.2.0
powerpc      randconfig-2001-20261209    gcc-13.5.0
powerpc      randconfig-2001-20261210    gcc-10.5.0
powerpc      randconfig-2001-20261211    gcc-16.2.0
powerpc      randconfig-2002-20261209    gcc-13.5.0
powerpc      randconfig-2002-20261210    gcc-10.5.0
powerpc      randconfig-2002-20261211    gcc-16.2.0
powerpc      randconfig-2003-20261209    gcc-12.5.0
powerpc      randconfig-2003-20261210    gcc-15.3.0
powerpc      randconfig-2003-20261211    gcc-10.5.0
powerpc      randconfig-2004-20261209    gcc-12.5.0
powerpc      randconfig-2004-20261210    gcc-15.3.0
powerpc      randconfig-2004-20261211    gcc-10.5.0
powerpc      randconfig-2200-20261210    clang-17   smatch
powerpc      randconfig-2200-20261211    clang-17   smatch
powerpc     randconfig-r2104-20261210    gcc-9.5.0  cocci
powerpc     randconfig-r2107-20261210    gcc-8.5.0  cocci
powerpc     randconfig-r2110-20261209    gcc-11.5.0 cocci
powerpc     randconfig-r2110-20261210    gcc-8.5.0  cocci
powerpc     randconfig-r2111-20261211    clang-17   cocci
powerpc     randconfig-r2308-20261209    gcc-15.3.0 sparse
powerpc             redwood_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261209    gcc-13.5.0
powerpc64    randconfig-2000-20261210    gcc-10.5.0
powerpc64    randconfig-2000-20261211    gcc-16.2.0
powerpc64    randconfig-2001-20261209    gcc-13.5.0
powerpc64    randconfig-2001-20261210    gcc-10.5.0
powerpc64    randconfig-2001-20261211    gcc-16.2.0
powerpc64    randconfig-2002-20261209    gcc-13.5.0
powerpc64    randconfig-2002-20261210    gcc-10.5.0
powerpc64    randconfig-2002-20261211    gcc-16.2.0
powerpc64    randconfig-2003-20261209    gcc-12.5.0
powerpc64    randconfig-2003-20261210    gcc-15.3.0
powerpc64    randconfig-2003-20261211    gcc-10.5.0
powerpc64    randconfig-2004-20261209    gcc-12.5.0
powerpc64    randconfig-2004-20261210    gcc-15.3.0
powerpc64    randconfig-2004-20261211    gcc-10.5.0
powerpc64    randconfig-2200-20261209    clang-22   smatch
powerpc64    randconfig-2200-20261210    gcc-11.5.0 smatch
powerpc64    randconfig-2200-20261211    clang-24   smatch
powerpc64   randconfig-r2103-20261210    gcc-16.2.0 cocci
powerpc64   randconfig-r2103-20261211    clang-24   cocci
powerpc64   randconfig-r2105-20261210    gcc-12.5.0 cocci
powerpc64   randconfig-r2105-20261210    gcc-8.5.0  cocci
powerpc64   randconfig-r2110-20261210    gcc-9.5.0  cocci
powerpc64   randconfig-r2110-20261211    clang-17   cocci
powerpc64   randconfig-r2302-20261210    gcc-16.2.0 sparse
powerpc64   randconfig-r2303-20261210    gcc-8.5.0  sparse
powerpc64   randconfig-r2308-20261210    gcc-9.5.0  sparse
powerpc64   randconfig-r2309-20261210    gcc-15.3.0 sparse
powerpc64   randconfig-r2311-20261210    gcc-8.5.0  sparse
riscv                     allnoconfig    clang-19
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261210    gcc-13.5.0
riscv        randconfig-2000-20261211    clang-24
riscv        randconfig-2001-20261210    gcc-13.5.0
riscv        randconfig-2001-20261211    clang-24
riscv        randconfig-2002-20261210    gcc-13.5.0
riscv        randconfig-2002-20261211    clang-24
riscv        randconfig-2003-20261210    gcc-13.5.0
riscv        randconfig-2003-20261211    clang-24
riscv        randconfig-2004-20261210    gcc-13.5.0
riscv        randconfig-2004-20261211    clang-24
riscv        randconfig-2005-20261210    gcc-13.5.0
riscv        randconfig-2005-20261211    clang-24
riscv        randconfig-2006-20261210    clang-24
riscv        randconfig-2006-20261211    clang-24
riscv        randconfig-2007-20261210    clang-24
riscv        randconfig-2007-20261211    clang-24
riscv        randconfig-2200-20261210    clang-24   smatch
riscv        randconfig-2200-20261211    gcc-12.5.0 smatch
riscv       randconfig-r2104-20261210    gcc-9.5.0  cocci
riscv       randconfig-r2305-20261210    gcc-13.5.0 sparse
riscv       randconfig-r2306-20261210    gcc-12     sparse
riscv       randconfig-r2307-20261209    gcc-15.3.0 sparse
riscv       randconfig-r2307-20261210    gcc-13.5.0 sparse
riscv       randconfig-r2311-20261210    gcc-8.5.0  sparse
s390                      allnoconfig    clang-19
s390                        defconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261210    gcc-11.5.0
s390         randconfig-2000-20261211    gcc-14.4.0
s390         randconfig-2001-20261210    gcc-11.5.0
s390         randconfig-2001-20261211    gcc-14.4.0
s390         randconfig-2002-20261210    gcc-11.5.0
s390         randconfig-2002-20261211    gcc-14.4.0
s390         randconfig-2003-20261210    gcc-11.5.0
s390         randconfig-2003-20261211    gcc-14.4.0
s390         randconfig-2004-20261210    gcc-11.5.0
s390         randconfig-2004-20261211    gcc-14.4.0
s390         randconfig-2005-20261210    gcc-11.5.0
s390         randconfig-2005-20261211    gcc-14.4.0
s390         randconfig-2006-20261210    clang-24
s390         randconfig-2006-20261211    clang-24
s390         randconfig-2007-20261210    clang-24
s390         randconfig-2007-20261211    clang-24
s390         randconfig-2200-20261209    clang-24   smatch
s390         randconfig-2200-20261210    clang-17   smatch
s390         randconfig-2200-20261210    clang-18   smatch
s390         randconfig-2200-20261211    gcc-8.5.0  smatch
s390        randconfig-r2101-20261210    gcc-16.2.0 cocci
s390        randconfig-r2102-20261210    clang-24   cocci
s390        randconfig-r2103-20261210    gcc-9.5.0  cocci
s390        randconfig-r2107-20261210    gcc-8.5.0  cocci
s390        randconfig-r2110-20261210    clang-17   cocci
s390        randconfig-r2301-20261210    gcc-14.4.0 sparse
s390        randconfig-r2305-20261210    gcc-9.5.0  sparse
s390        randconfig-r2311-20261211    gcc-9.5.0  sparse
sh                        allnoconfig    clang-19
sh                 ap325rxa_defconfig    gcc-16.2.0
sh                          defconfig    gcc-14
sh                    hp6xx_defconfig    clang-21
sh                       j2_defconfig    gcc-16.2.0
sh                  landisk_defconfig    gcc-16.2.0
sh           randconfig-2000-20261210    gcc-10.5.0
sh           randconfig-2000-20261211    gcc-16.2.0
sh           randconfig-2001-20261210    gcc-10.5.0
sh           randconfig-2001-20261211    gcc-16.2.0
sh           randconfig-2002-20261210    gcc-10.5.0
sh           randconfig-2002-20261211    gcc-16.2.0
sh           randconfig-2003-20261210    gcc-10.5.0
sh           randconfig-2003-20261211    gcc-16.2.0
sh           randconfig-2004-20261210    gcc-10.5.0
sh           randconfig-2004-20261211    gcc-16.2.0
sh           randconfig-2005-20261210    gcc-10.5.0
sh           randconfig-2005-20261211    gcc-16.2.0
sh           randconfig-2006-20261210    clang-24
sh           randconfig-2006-20261211    clang-24
sh           randconfig-2007-20261210    clang-24
sh           randconfig-2007-20261211    clang-24
sh           randconfig-2200-20261209    gcc-12.5.0 smatch
sh           randconfig-2200-20261210    gcc-16.2.0 smatch
sh           randconfig-2200-20261211    gcc-13.5.0 smatch
sh          randconfig-r2100-20261210    gcc-12.5.0 cocci
sh          randconfig-r2102-20261210    gcc-12.5.0 cocci
sh          randconfig-r2104-20261210    gcc-16.2.0 cocci
sh          randconfig-r2108-20261210    gcc-12.5.0 cocci
sh          randconfig-r2109-20261210    gcc-12.5.0 cocci
sh          randconfig-r2303-20261211    gcc-11.5.0 sparse
sh          randconfig-r2307-20261210    gcc-9.5.0  sparse
sh          randconfig-r2310-20261211    gcc-10.5.0 sparse
sh                  rsk7264_defconfig    gcc-16.2.0
sh                  rsk7269_defconfig    gcc-16.2.0
sh                  sdk7780_defconfig    gcc-16.2.0
sh                   se7206_defconfig    gcc-14
sh                   se7619_defconfig    gcc-16.2.0
sh                      ul2_defconfig    gcc-16.2.0
sh                  urquell_defconfig    gcc-16.2.0
sparc                     allnoconfig    clang-19
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261210    gcc-11.5.0
sparc        randconfig-2000-20261211    clang-24
sparc        randconfig-2001-20261210    gcc-11.5.0
sparc        randconfig-2001-20261211    clang-24
sparc        randconfig-2002-20261210    clang-17
sparc        randconfig-2002-20261211    clang-18
sparc        randconfig-2002-20261211    clang-24
sparc        randconfig-2003-20261210    clang-17
sparc        randconfig-2003-20261211    clang-18
sparc        randconfig-2003-20261211    clang-24
sparc        randconfig-2200-20261209    gcc-8.5.0  smatch
sparc        randconfig-2200-20261210    gcc-12.5.0 smatch
sparc        randconfig-2200-20261211    gcc-13.5.0 smatch
sparc       randconfig-r2101-20261210    clang-18   cocci
sparc       randconfig-r2101-20261210    gcc-9.5.0  cocci
sparc       randconfig-r2103-20261210    clang-18   cocci
sparc       randconfig-r2105-20261210    clang-18   cocci
sparc       randconfig-r2106-20261210    gcc-8.5.0  cocci
sparc       randconfig-r2109-20261210    gcc-8.5.0  cocci
sparc       randconfig-r2305-20261211    gcc-11.5.0 sparse
sparc       randconfig-r2306-20261210    gcc-8.5.0  sparse
sparc       randconfig-r2308-20261210    clang-20   sparse
sparc       randconfig-r2309-20261211    gcc-10.5.0 sparse
sparc       randconfig-r2310-20261211    gcc-9.5.0  sparse
sparc               sparc32_defconfig    gcc-14
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261210    gcc-11.5.0
sparc64      randconfig-2000-20261211    clang-24
sparc64      randconfig-2001-20261210    gcc-11.5.0
sparc64      randconfig-2001-20261211    clang-24
sparc64      randconfig-2002-20261210    clang-17
sparc64      randconfig-2002-20261211    clang-18
sparc64      randconfig-2002-20261211    clang-24
sparc64      randconfig-2003-20261210    clang-17
sparc64      randconfig-2003-20261211    clang-18
sparc64      randconfig-2003-20261211    clang-24
sparc64      randconfig-2200-20261210    clang-20   smatch
sparc64      randconfig-2200-20261210    clang-24   smatch
sparc64      randconfig-2200-20261211    gcc-16.2.0 smatch
sparc64     randconfig-r2105-20261209    gcc-8.5.0  cocci
sparc64     randconfig-r2105-20261211    clang-24   cocci
sparc64     randconfig-r2108-20261211    clang-17   cocci
sparc64     randconfig-r2111-20261210    gcc-9.5.0  cocci
sparc64     randconfig-r2304-20261210    gcc-13.5.0 sparse
sparc64     randconfig-r2307-20261210    clang-20   sparse
um                        allnoconfig    clang-19
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261210    gcc-11.5.0
um           randconfig-2000-20261211    clang-24
um           randconfig-2001-20261210    gcc-11.5.0
um           randconfig-2001-20261211    clang-24
um           randconfig-2002-20261210    clang-17
um           randconfig-2002-20261211    clang-18
um           randconfig-2002-20261211    clang-24
um           randconfig-2003-20261210    clang-17
um           randconfig-2003-20261211    clang-18
um           randconfig-2003-20261211    clang-24
um           randconfig-2200-20261210    clang-24   smatch
um           randconfig-2200-20261211    gcc-14     smatch
um          randconfig-r2100-20261210    gcc-16.2.0 cocci
um          randconfig-r2102-20261211    clang-24   cocci
um          randconfig-r2104-20261210    gcc-8.5.0  cocci
um          randconfig-r2107-20261210    gcc-12.5.0 cocci
um          randconfig-r2108-20261210    gcc-8.5.0  cocci
um          randconfig-r2109-20261210    gcc-8.5.0  cocci
um          randconfig-r2111-20261210    gcc-12.5.0 cocci
um          randconfig-r2306-20261210    gcc-15.3.0 sparse
um          randconfig-r2307-20261210    gcc-12     sparse
um          randconfig-r2311-20261210    gcc-12     sparse
um                   x86_64_defconfig    gcc-14
x86_64                   alldefconfig    gcc-14
x86_64                    allnoconfig    clang-19
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-22
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261209    gcc-14
x86_64       randconfig-2000-20261210    gcc-14
x86_64       randconfig-2000-20261211    gcc-14
x86_64       randconfig-2001-20261209    gcc-14
x86_64       randconfig-2001-20261210    gcc-14
x86_64       randconfig-2001-20261211    gcc-14
x86_64       randconfig-2002-20261209    gcc-14
x86_64       randconfig-2002-20261210    gcc-14
x86_64       randconfig-2002-20261211    gcc-14
x86_64       randconfig-2003-20261209    gcc-14
x86_64       randconfig-2003-20261210    gcc-14
x86_64       randconfig-2003-20261211    gcc-14
x86_64       randconfig-2004-20261209    gcc-14
x86_64       randconfig-2004-20261210    gcc-14
x86_64       randconfig-2004-20261211    gcc-14
x86_64       randconfig-2005-20261209    gcc-14
x86_64       randconfig-2005-20261210    gcc-14
x86_64       randconfig-2005-20261211    gcc-14
x86_64       randconfig-2006-20261210    clang-22
x86_64       randconfig-2006-20261210    clang-23
x86_64       randconfig-2006-20261211    clang-22
x86_64       randconfig-2007-20261210    clang-22
x86_64       randconfig-2007-20261210    clang-23
x86_64       randconfig-2007-20261211    clang-22
x86_64       randconfig-2008-20261210    clang-22
x86_64       randconfig-2008-20261210    clang-23
x86_64       randconfig-2008-20261211    clang-22
x86_64       randconfig-2009-20261210    clang-22
x86_64       randconfig-2009-20261210    clang-23
x86_64       randconfig-2009-20261211    clang-22
x86_64       randconfig-2010-20261210    clang-22
x86_64       randconfig-2010-20261210    clang-23
x86_64       randconfig-2010-20261211    clang-22
x86_64       randconfig-2011-20261210    clang-22
x86_64       randconfig-2011-20261210    clang-23
x86_64       randconfig-2011-20261211    clang-22
x86_64       randconfig-2100-20261209    gcc-13     cocci
x86_64       randconfig-2100-20261210    clang-22   cocci
x86_64       randconfig-2100-20261210    clang-23   cocci
x86_64       randconfig-2100-20261211    gcc-14     cocci
x86_64       randconfig-2101-20261209    gcc-13     cocci
x86_64       randconfig-2101-20261210    clang-22   cocci
x86_64       randconfig-2101-20261210    clang-23   cocci
x86_64       randconfig-2101-20261211    gcc-14     cocci
x86_64       randconfig-2102-20261209    gcc-13     cocci
x86_64       randconfig-2102-20261210    clang-22   cocci
x86_64       randconfig-2102-20261210    clang-23   cocci
x86_64       randconfig-2102-20261211    gcc-14     cocci
x86_64       randconfig-2103-20261209    gcc-13     cocci
x86_64       randconfig-2103-20261210    clang-22   cocci
x86_64       randconfig-2103-20261210    clang-23   cocci
x86_64       randconfig-2103-20261211    gcc-14     cocci
x86_64       randconfig-2104-20261209    gcc-13     cocci
x86_64       randconfig-2104-20261210    clang-22   cocci
x86_64       randconfig-2104-20261210    clang-23   cocci
x86_64       randconfig-2104-20261211    gcc-14     cocci
x86_64       randconfig-2105-20261209    gcc-13     cocci
x86_64       randconfig-2105-20261210    clang-22   cocci
x86_64       randconfig-2105-20261210    clang-23   cocci
x86_64       randconfig-2105-20261211    gcc-14     cocci
x86_64       randconfig-2200-20261210    gcc-14     smatch
x86_64       randconfig-2200-20261211    gcc-14     smatch
x86_64       randconfig-2300-20261210    gcc-14     sparse
x86_64       randconfig-2300-20261211    gcc-14     sparse
x86_64       randconfig-2301-20261210    gcc-14     sparse
x86_64       randconfig-2301-20261211    gcc-14     sparse
x86_64       randconfig-2302-20261210    gcc-14     sparse
x86_64       randconfig-2302-20261211    gcc-14     sparse
x86_64      randconfig-r2103-20261210    gcc-12.5.0 cocci
x86_64      randconfig-r2104-20261210    clang-24   cocci
x86_64      randconfig-r2104-20261210    gcc-12.5.0 cocci
x86_64      randconfig-r2108-20261210    gcc-8.5.0  cocci
x86_64      randconfig-r2111-20261210    gcc-8.5.0  cocci
x86_64      randconfig-r2301-20261210    gcc-16.2.0 sparse
x86_64      randconfig-r2302-20261210    gcc-14.4.0 sparse
x86_64      randconfig-r2311-20261210    gcc-11.5.0 sparse
x86_64      randconfig-r2311-20261211    gcc-10.5.0 sparse
x86_64                       rhel-9.4    clang-22
x86_64                       rhel-9.4    clang-23
x86_64                   rhel-9.4-bpf    clang-22
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    clang-22
x86_64                  rhel-9.4-func    clang-23
x86_64            rhel-9.4-kselftests    clang-22
x86_64            rhel-9.4-kselftests    clang-23
x86_64                 rhel-9.4-kunit    clang-22
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-22
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-22
x86_64                  rhel-9.4-rust    clang-23
xtensa                    allnoconfig    clang-19
xtensa          audio_kc705_defconfig    gcc-16.2.0
xtensa                  iss_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261209    clang-24
xtensa       randconfig-2000-20261210    gcc-16.2.0
xtensa       randconfig-2000-20261211    gcc-11.5.0
xtensa       randconfig-2001-20261209    clang-24
xtensa       randconfig-2001-20261210    gcc-16.2.0
xtensa       randconfig-2001-20261211    gcc-11.5.0
xtensa       randconfig-2002-20261210    clang-17
xtensa       randconfig-2002-20261211    clang-18
xtensa       randconfig-2002-20261211    clang-24
xtensa       randconfig-2003-20261210    clang-17
xtensa       randconfig-2003-20261211    clang-18
xtensa       randconfig-2003-20261211    clang-24
xtensa       randconfig-2200-20261210    gcc-8.5.0  smatch
xtensa       randconfig-2200-20261211    gcc-8.5.0  smatch
xtensa      randconfig-r2100-20261210    gcc-12.5.0 cocci
xtensa      randconfig-r2102-20261210    gcc-9.5.0  cocci
xtensa      randconfig-r2105-20261210    gcc-9.5.0  cocci
xtensa      randconfig-r2106-20261210    gcc-9.5.0  cocci
xtensa      randconfig-r2110-20261210    gcc-8.5.0  cocci
xtensa      randconfig-r2303-20261210    gcc-9.5.0  sparse
xtensa      randconfig-r2307-20261211    gcc-9.5.0  sparse
xtensa      randconfig-r2309-20261210    gcc-9.5.0  sparse
xtensa      randconfig-r2310-20261210    gcc-11.5.0 sparse
xtensa      randconfig-r2311-20261210    gcc-13.5.0 sparse
xtensa      randconfig-r2311-20261210    gcc-15.3.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
