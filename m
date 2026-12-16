Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383129;
	b=MNaGO6s5k5mVr1zSIgFZ6lioA/lkvynXjF3R5KFDnUa1yZ3ThSG5Fd4ek6FRyzxLFKx7
	 PmcV7C50s7CsaWJk0nVzzrF3kJdfp7RSWOyeI/2QN8btRwT2qenurvEMtF1H4K6Q+sxka
	 YBZqaK5Ul/K4nwtXmft7FUeaLFuB0Z2vhagnLDVD5WDb+sT5nkcNv2WIBqoWm+HeUhKnN
	 GSFQWOBNZyJiMQYls6/e8aZzJx3wUsEB456ATf8G1WmZuhMoth+WnJhkHz6zJeLrgfpE0
	 Z5xrigc3xX6xUHETQPl5KEccxP5Y4jy9F3C0IluZ0Tev+2rE0ft9t4OAs4BYKDIJ1mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383129;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=fDXlt7A7DRgTWngwFpvtcSMooHsO5IWRPGcP/Pj3lZw=;
	b=4fb7xP+lSWMkhIMvHv1S4FGYg5vDCpX8a9lAMlUqZjlojnTsvAPPZQHwXuNg+hdcPP7T
	 WCONrSmBoBwnDU1Hm5fUnmIXYp69VFldawW+ghsF5JNQTYFnoShcZSyxn8M7tc8cKGzNG
	 1vr+J8yM2rjkzkwZPJ9aBj6q9a5u/fkAIdVspAryCsFBdd4ynFTN05dsyG/Nzj/XOZnUG
	 04LxAFrAVYNUhgVrAu5NL7/ZzoiydzyzGjZuOOMEQQSgVwJGC4sXzxY/Hr32CCdPsj3Q5
	 K3WKgAyBWSF72JHLvwjuurqSnOz9h5ogBbn6pV0Zys+Gc6QFjfkxjinACRgKoMfWJwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SIzj3tcv;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2CC0606A321
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 01:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2CC0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SIzj3tcv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797383129; x=1828919129;
  h=date:from:to:cc:subject:message-id;
  bh=fDXlt7A7DRgTWngwFpvtcSMooHsO5IWRPGcP/Pj3lZw=;
  b=SIzj3tcvphrZE2qSZGC4wVFY+ht63eUouPYKRZORSaqtlDh6EDHEpp00
   bRq/yKYc9Kp+++1AeCcRPYUzWbzreKVdlifFSW/XKGfcw7Hjy/0eUkumL
   mteOiENm6w2nrrS7bJxO4bIpBy0CmINz8b7R8USAXS2csAxscIAmXDKr4
   eAopN5FGE4Fz6sMzALBMqvp8ysYaJvkYrBYZdzj9lqE/gwtOHi3LJ+p0X
   yI9wIoXegdMt80OrRjwAI3TyYfycYn4U8DiC+17MzhxE4dcjj6DYHG0lL
   Tm15V1czXUrRbEbTCLKIZsLkW+U8KkkPYUuLoVua+8hxIKRSKBeOGgfdA
   A==;
X-CSE-ConnectionGUID: P3s18VlZQMSG/fyKdugxWQ==
X-CSE-MsgGUID: m64AAIS6RfSCqJbhDQ6Sbg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6481211"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6481211"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 17:05:26 -0800
X-CSE-ConnectionGUID: 7H6Y+3R6TuCZDrdv0DlMLg==
X-CSE-MsgGUID: tzyt0W+HSW2Gtih+Adl1Ng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17388753"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa007.fm.intel.com with ESMTP; 15 Dec 2026 17:05:24 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xddSL-00000000K8G-2FFU;
	Wed, 16 Dec 2026 01:05:21 +0000
Date: Wed, 16 Dec 2026 09:05:16 +0800
From: kernel test robot <lkp@intel.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org
Subject: [pci:misc] BUILD SUCCESS
 bdf8ca13b6dec7144b8741cc347b6c0b6d20ac34
Message-ID: <20261216090516.m5Z1cPeH-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git misc
branch HEAD: bdf8ca13b6dec7144b8741cc347b6c0b6d20ac34  PCI: Make pcie_link_speed[] private to probe.c

elapsed time: 1618m

configs tested: 658
configs skipped: 5

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                         defconfig    gcc-16.2.0
alpha          randconfig-2000-20261214    gcc-13.5.0
alpha          randconfig-2000-20261215    gcc-13.5.0
alpha          randconfig-2001-20261214    gcc-13.5.0
alpha          randconfig-2001-20261215    gcc-13.5.0
alpha          randconfig-2200-20261214    gcc-12.5.0 smatch
alpha          randconfig-2200-20261215    gcc-13.5.0 smatch
alpha         randconfig-r2100-20261215    gcc-9.5.0  cocci
alpha         randconfig-r2101-20261215    gcc-8.5.0  cocci
alpha         randconfig-r2103-20261215    gcc-9.5.0  cocci
alpha         randconfig-r2104-20261215    gcc-14.4.0 cocci
alpha         randconfig-r2105-20261215    gcc-9.5.0  cocci
alpha         randconfig-r2106-20261215    gcc-13.5.0 cocci
alpha         randconfig-r2106-20261215    gcc-9.5.0  cocci
alpha         randconfig-r2108-20261215    gcc-8.5.0  cocci
alpha         randconfig-r2110-20261214    gcc-11.5.0 cocci
alpha         randconfig-r2300-20261215    clang-23   sparse
alpha         randconfig-r2301-20261215    clang-21   sparse
alpha         randconfig-r2301-20261215    gcc-15.3.0 sparse
alpha         randconfig-r2307-20261215    gcc-11.5.0 sparse
alpha         randconfig-r2307-20261215    gcc-16.2.0 sparse
arc                    axs101_defconfig    gcc-16.2.0
arc                           defconfig    gcc-16.2.0
arc                      hsdk_defconfig    gcc-16.2.0
arc                  nsim_700_defconfig    gcc-16.2.0
arc            randconfig-2000-20261214    gcc-8.5.0
arc            randconfig-2000-20261215    gcc-13.5.0
arc            randconfig-2001-20261214    gcc-8.5.0
arc            randconfig-2001-20261215    gcc-13.5.0
arc            randconfig-2002-20261214    gcc-8.5.0
arc            randconfig-2002-20261215    gcc-13.5.0
arc            randconfig-2003-20261214    gcc-8.5.0
arc            randconfig-2003-20261215    gcc-13.5.0
arc            randconfig-2004-20261214    gcc-8.5.0
arc            randconfig-2004-20261215    gcc-13.5.0
arc            randconfig-2005-20261214    gcc-8.5.0
arc            randconfig-2005-20261215    gcc-13.5.0
arc            randconfig-2006-20261214    gcc-8.5.0
arc            randconfig-2006-20261215    clang-17
arc            randconfig-2007-20261214    gcc-8.5.0
arc            randconfig-2007-20261215    clang-17
arc            randconfig-2200-20261214    gcc-16.2.0 smatch
arc            randconfig-2200-20261215    gcc-9.5.0  smatch
arc           randconfig-r2102-20261215    gcc-8.5.0  cocci
arc           randconfig-r2103-20261215    clang-24   cocci
arc           randconfig-r2105-20261214    gcc-10.5.0 cocci
arc           randconfig-r2106-20261215    gcc-14.4.0 cocci
arc           randconfig-r2301-20261214    gcc-11.5.0 sparse
arc           randconfig-r2302-20261215    gcc-8.5.0  sparse
arc           randconfig-r2308-20261215    clang-17   sparse
arc           randconfig-r2310-20261215    clang-17   sparse
arc           randconfig-r2310-20261215    gcc-10.5.0 sparse
arm                   axm55xx_defconfig    clang-24
arm                  clps711x_defconfig    gcc-16.2.0
arm                           defconfig    gcc-16.2.0
arm                    exynos_defconfig    gcc-16.2.0
arm                integrator_defconfig    gcc-16.2.0
arm                    pxa168_defconfig    clang-24
arm                    pxa168_defconfig    gcc-16.2.0
arm                    pxa3xx_defconfig    gcc-16.2.0
arm            randconfig-2000-20261214    gcc-11.5.0
arm            randconfig-2000-20261215    clang-24
arm            randconfig-2001-20261214    gcc-11.5.0
arm            randconfig-2001-20261215    clang-24
arm            randconfig-2002-20261214    gcc-11.5.0
arm            randconfig-2002-20261215    clang-24
arm            randconfig-2003-20261214    gcc-8.5.0
arm            randconfig-2003-20261215    clang-17
arm            randconfig-2004-20261214    gcc-8.5.0
arm            randconfig-2004-20261215    clang-17
arm            randconfig-2005-20261214    gcc-8.5.0
arm            randconfig-2005-20261215    clang-17
arm            randconfig-2006-20261214    gcc-8.5.0
arm            randconfig-2006-20261215    clang-17
arm            randconfig-2200-20261214    gcc-8.5.0  smatch
arm            randconfig-2200-20261215    clang-17   smatch
arm           randconfig-r2105-20261215    gcc-11.5.0 cocci
arm           randconfig-r2108-20261215    clang-17   cocci
arm           randconfig-r2109-20261214    gcc-11.5.0 cocci
arm           randconfig-r2110-20261215    gcc-9.5.0  cocci
arm           randconfig-r2111-20261215    gcc-8.5.0  cocci
arm           randconfig-r2300-20261215    clang-21   sparse
arm           randconfig-r2301-20261214    clang-20   sparse
arm           randconfig-r2301-20261215    gcc-8.5.0  sparse
arm           randconfig-r2308-20261215    gcc-9.5.0  sparse
arm           randconfig-r2309-20261215    gcc-10.5.0 sparse
arm                       rpc_defconfig    gcc-16.2.0
arm                     stm32_defconfig    gcc-16.2.0
arm                   wpcm450_defconfig    gcc-16.2.0
arm64                         defconfig    gcc-16.2.0
arm64          randconfig-2000-20261214    gcc-11.5.0
arm64          randconfig-2000-20261215    clang-24
arm64          randconfig-2001-20261214    gcc-11.5.0
arm64          randconfig-2001-20261215    clang-24
arm64          randconfig-2002-20261214    gcc-11.5.0
arm64          randconfig-2002-20261215    clang-24
arm64          randconfig-2003-20261214    gcc-16.2.0
arm64          randconfig-2003-20261215    gcc-16.2.0
arm64          randconfig-2004-20261214    gcc-16.2.0
arm64          randconfig-2004-20261215    gcc-16.2.0
arm64          randconfig-2005-20261214    gcc-16.2.0
arm64          randconfig-2005-20261215    gcc-16.2.0
arm64          randconfig-2006-20261214    gcc-16.2.0
arm64          randconfig-2006-20261215    gcc-16.2.0
arm64          randconfig-2200-20261215    clang-21   smatch
arm64         randconfig-r2105-20261215    gcc-10.5.0 cocci
arm64         randconfig-r2105-20261215    gcc-8.5.0  cocci
arm64         randconfig-r2108-20261215    gcc-16.2.0 cocci
arm64         randconfig-r2111-20261215    gcc-9.5.0  cocci
arm64         randconfig-r2303-20261214    gcc-11.5.0 sparse
arm64         randconfig-r2303-20261215    gcc-8.5.0  sparse
arm64         randconfig-r2304-20261215    clang-23   sparse
arm64         randconfig-r2304-20261215    gcc-8.5.0  sparse
arm64         randconfig-r2305-20261215    clang-17   sparse
arm64         randconfig-r2306-20261215    gcc-9.5.0  sparse
arm64         randconfig-r2309-20261214    clang-24   sparse
arm64         randconfig-r2310-20261214    clang-24   sparse
csky                          defconfig    gcc-16.2.0
csky           randconfig-2000-20261214    gcc-14.4.0
csky           randconfig-2000-20261215    gcc-15.3.0
csky           randconfig-2001-20261214    gcc-14.4.0
csky           randconfig-2001-20261215    gcc-15.3.0
csky           randconfig-2002-20261214    gcc-16.2.0
csky           randconfig-2002-20261215    gcc-16.2.0
csky           randconfig-2003-20261214    gcc-16.2.0
csky           randconfig-2003-20261215    gcc-16.2.0
csky           randconfig-2200-20261214    gcc-12.5.0 smatch
csky           randconfig-2200-20261215    gcc-9.5.0  smatch
csky          randconfig-r2100-20261214    gcc-10.5.0 cocci
csky          randconfig-r2100-20261215    gcc-9.5.0  cocci
csky          randconfig-r2104-20261215    clang-24   cocci
csky          randconfig-r2107-20261214    gcc-11.5.0 cocci
csky          randconfig-r2302-20261215    gcc-12.5.0 sparse
csky          randconfig-r2302-20261215    gcc-8.5.0  sparse
csky          randconfig-r2304-20261215    clang-17   sparse
csky          randconfig-r2304-20261215    gcc-15.3.0 sparse
csky          randconfig-r2307-20261215    gcc-9.5.0  sparse
csky          randconfig-r2309-20261215    gcc-9.5.0  sparse
csky          randconfig-r2311-20261215    gcc-10.5.0 sparse
hexagon                       defconfig    gcc-16.2.0
hexagon        randconfig-2000-20261214    gcc-14.4.0
hexagon        randconfig-2000-20261215    gcc-15.3.0
hexagon        randconfig-2001-20261214    gcc-14.4.0
hexagon        randconfig-2001-20261215    gcc-15.3.0
hexagon        randconfig-2002-20261214    clang-18
hexagon        randconfig-2002-20261215    clang-17
hexagon        randconfig-2003-20261214    clang-18
hexagon        randconfig-2003-20261215    clang-17
hexagon        randconfig-2200-20261214    clang-24   smatch
hexagon        randconfig-2200-20261215    clang-24   smatch
hexagon       randconfig-r2102-20261214    gcc-10.5.0 cocci
hexagon       randconfig-r2105-20261215    gcc-16.2.0 cocci
hexagon       randconfig-r2106-20261214    gcc-11.5.0 cocci
hexagon       randconfig-r2108-20261214    gcc-11.5.0 cocci
hexagon       randconfig-r2303-20261215    clang-23   sparse
hexagon       randconfig-r2303-20261215    gcc-12.5.0 sparse
hexagon       randconfig-r2307-20261215    clang-24   sparse
hexagon       randconfig-r2308-20261215    clang-24   sparse
hexagon       randconfig-r2309-20261214    gcc-8.5.0  sparse
i386                          defconfig    gcc-16.2.0
i386           randconfig-2000-20261214    gcc-14
i386           randconfig-2000-20261215    clang-23
i386           randconfig-2001-20261214    gcc-14
i386           randconfig-2001-20261215    clang-23
i386           randconfig-2002-20261214    gcc-14
i386           randconfig-2002-20261215    clang-23
i386           randconfig-2003-20261214    gcc-14
i386           randconfig-2003-20261215    clang-23
i386           randconfig-2004-20261214    gcc-14
i386           randconfig-2004-20261215    clang-23
i386           randconfig-2005-20261214    gcc-14
i386           randconfig-2005-20261215    clang-23
i386           randconfig-2006-20261214    gcc-14
i386           randconfig-2006-20261215    clang-23
i386           randconfig-2007-20261214    gcc-14
i386           randconfig-2007-20261215    clang-23
i386           randconfig-2008-20261214    gcc-14
i386           randconfig-2008-20261215    clang-23
i386           randconfig-2009-20261214    gcc-14
i386           randconfig-2009-20261215    clang-23
i386           randconfig-2010-20261214    gcc-14
i386           randconfig-2010-20261215    clang-23
i386           randconfig-2011-20261214    gcc-14
i386           randconfig-2011-20261215    clang-23
i386           randconfig-2012-20261214    gcc-14
i386           randconfig-2012-20261215    clang-23
i386           randconfig-2100-20261214    clang-23   cocci
i386           randconfig-2100-20261215    clang-23   cocci
i386           randconfig-2101-20261214    clang-23   cocci
i386           randconfig-2101-20261215    clang-23   cocci
i386           randconfig-2102-20261214    clang-23   cocci
i386           randconfig-2102-20261215    clang-23   cocci
i386           randconfig-2103-20261214    clang-23   cocci
i386           randconfig-2103-20261215    clang-23   cocci
i386           randconfig-2104-20261214    clang-23   cocci
i386           randconfig-2104-20261215    clang-23   cocci
i386           randconfig-2105-20261214    clang-23   cocci
i386           randconfig-2105-20261215    clang-23   cocci
i386           randconfig-2200-20261214    clang-23   smatch
i386           randconfig-2200-20261215    gcc-14     smatch
i386           randconfig-2300-20261214    clang-23   sparse
i386           randconfig-2300-20261215    clang-23   sparse
i386           randconfig-2301-20261214    clang-23   sparse
i386           randconfig-2301-20261215    clang-23   sparse
i386           randconfig-2302-20261214    clang-23   sparse
i386           randconfig-2302-20261215    clang-23   sparse
i386          randconfig-r2103-20261214    gcc-10.5.0 cocci
i386          randconfig-r2105-20261214    gcc-12.5.0 cocci
i386          randconfig-r2109-20261214    gcc-14.4.0 cocci
i386          randconfig-r2109-20261215    gcc-9.5.0  cocci
i386          randconfig-r2301-20261215    clang-17   sparse
i386          randconfig-r2303-20261215    clang-17   sparse
i386          randconfig-r2303-20261215    gcc-14     sparse
i386          randconfig-r2304-20261215    gcc-14     sparse
i386          randconfig-r2305-20261215    gcc-15.3.0 sparse
i386          randconfig-r2307-20261215    gcc-8.5.0  sparse
loongarch                  alldefconfig    clang-17
loongarch                     defconfig    clang-22
loongarch      randconfig-2000-20261214    gcc-8.5.0
loongarch      randconfig-2000-20261215    gcc-9.5.0
loongarch      randconfig-2001-20261214    gcc-8.5.0
loongarch      randconfig-2001-20261215    gcc-9.5.0
loongarch      randconfig-2002-20261214    clang-18
loongarch      randconfig-2002-20261215    clang-17
loongarch      randconfig-2003-20261214    clang-18
loongarch      randconfig-2003-20261215    clang-17
loongarch      randconfig-2200-20261215    clang-18   smatch
loongarch     randconfig-r2100-20261215    gcc-14.4.0 cocci
loongarch     randconfig-r2101-20261215    clang-24   cocci
loongarch     randconfig-r2103-20261215    gcc-11.5.0 cocci
loongarch     randconfig-r2104-20261215    gcc-9.5.0  cocci
loongarch     randconfig-r2107-20261214    gcc-14.4.0 cocci
loongarch     randconfig-r2111-20261215    gcc-14.4.0 cocci
loongarch     randconfig-r2300-20261215    gcc-14     sparse
loongarch     randconfig-r2300-20261215    gcc-8.5.0  sparse
loongarch     randconfig-r2301-20261215    gcc-12.5.0 sparse
loongarch     randconfig-r2309-20261215    clang-17   sparse
loongarch     randconfig-r2310-20261215    gcc-9.5.0  sparse
m68k                          defconfig    clang-22
m68k                 m5235evb_defconfig    gcc-16.2.0
m68k                 m5329evb_defconfig    gcc-16.2.0
m68k                  mvme147_defconfig    gcc-16.2.0
m68k           randconfig-2000-20261214    gcc-13.5.0
m68k           randconfig-2000-20261215    gcc-13.5.0
m68k           randconfig-2001-20261214    gcc-13.5.0
m68k           randconfig-2001-20261215    gcc-13.5.0
m68k           randconfig-2200-20261214    gcc-13.5.0 smatch
m68k           randconfig-2200-20261215    gcc-12.5.0 smatch
m68k          randconfig-r2100-20261214    gcc-12.5.0 cocci
m68k          randconfig-r2101-20261215    gcc-9.5.0  cocci
m68k          randconfig-r2103-20261215    gcc-10.5.0 cocci
m68k          randconfig-r2110-20261215    clang-17   cocci
m68k          randconfig-r2110-20261215    gcc-16.2.0 cocci
m68k          randconfig-r2110-20261215    gcc-9.5.0  cocci
m68k          randconfig-r2111-20261215    gcc-13.5.0 cocci
m68k          randconfig-r2302-20261214    gcc-11.5.0 sparse
m68k          randconfig-r2310-20261215    clang-24   sparse
microblaze                    defconfig    clang-22
microblaze     randconfig-2000-20261214    gcc-13.5.0
microblaze     randconfig-2000-20261215    gcc-13.5.0
microblaze     randconfig-2001-20261215    gcc-13.5.0
microblaze     randconfig-2200-20261214    gcc-12.5.0 smatch
microblaze     randconfig-2200-20261215    gcc-8.5.0  smatch
microblaze    randconfig-r2102-20261215    clang-24   cocci
microblaze    randconfig-r2104-20261214    gcc-14.4.0 cocci
microblaze    randconfig-r2109-20261215    gcc-9.5.0  cocci
microblaze    randconfig-r2111-20261214    gcc-14.4.0 cocci
microblaze    randconfig-r2303-20261215    gcc-15.3.0 sparse
microblaze    randconfig-r2305-20261214    gcc-11.5.0 sparse
microblaze    randconfig-r2306-20261214    clang-24   sparse
microblaze    randconfig-r2308-20261215    gcc-11.5.0 sparse
microblaze    randconfig-r2309-20261215    clang-24   sparse
microblaze    randconfig-r2309-20261215    gcc-9.5.0  sparse
microblaze    randconfig-r2310-20261215    gcc-11.5.0 sparse
mips                    ath79_defconfig    clang-17
mips                  bcm47xx_defconfig    clang-17
mips            cavium_octeon_defconfig    gcc-16.2.0
mips               decstation_defconfig    gcc-16.2.0
mips                    eyeq5_defconfig    gcc-16.2.0
mips                     ip30_defconfig    gcc-16.2.0
mips                maltaaprp_defconfig    clang-24
mips            maltasmvp_eva_defconfig    gcc-16.2.0
mips              maltaup_xpa_defconfig    clang-24
mips                pic32mzda_defconfig    clang-17
mips           randconfig-2000-20261214    clang-17
mips           randconfig-2000-20261215    gcc-8.5.0
mips           randconfig-2001-20261214    clang-17
mips           randconfig-2001-20261215    gcc-8.5.0
mips           randconfig-2002-20261214    clang-17
mips           randconfig-2002-20261215    gcc-8.5.0
mips           randconfig-2200-20261215    clang-17   smatch
mips          randconfig-r2101-20261215    gcc-14.4.0 cocci
mips          randconfig-r2101-20261215    gcc-16.2.0 cocci
mips          randconfig-r2104-20261214    gcc-10.5.0 cocci
mips          randconfig-r2104-20261215    gcc-10.5.0 cocci
mips          randconfig-r2105-20261215    gcc-9.5.0  cocci
mips          randconfig-r2106-20261214    gcc-14.4.0 cocci
mips          randconfig-r2111-20261215    gcc-9.5.0  cocci
mips          randconfig-r2300-20261215    gcc-15.3.0 sparse
mips          randconfig-r2301-20261215    gcc-14     sparse
mips          randconfig-r2306-20261215    clang-17   sparse
mips          randconfig-r2306-20261215    gcc-12.5.0 sparse
mips          randconfig-r2308-20261214    clang-24   sparse
mips          randconfig-r2308-20261214    gcc-8.5.0  sparse
mips          randconfig-r2311-20261214    gcc-8.5.0  sparse
mips          randconfig-r2311-20261215    clang-17   sparse
mips          randconfig-r2311-20261215    clang-24   sparse
nios2                         defconfig    clang-22
nios2          randconfig-2000-20261214    gcc-8.5.0
nios2          randconfig-2000-20261215    gcc-9.5.0
nios2          randconfig-2001-20261214    gcc-8.5.0
nios2          randconfig-2001-20261215    gcc-9.5.0
nios2          randconfig-2002-20261214    clang-18
nios2          randconfig-2002-20261215    clang-17
nios2          randconfig-2003-20261214    clang-18
nios2          randconfig-2003-20261215    clang-17
nios2          randconfig-2200-20261214    gcc-8.5.0  smatch
nios2          randconfig-2200-20261215    gcc-9.5.0  smatch
nios2         randconfig-r2100-20261215    gcc-10.5.0 cocci
nios2         randconfig-r2104-20261214    gcc-12.5.0 cocci
nios2         randconfig-r2106-20261215    gcc-16.2.0 cocci
nios2         randconfig-r2111-20261214    gcc-14.4.0 cocci
nios2         randconfig-r2303-20261215    gcc-8.5.0  sparse
nios2         randconfig-r2305-20261215    gcc-14     sparse
nios2         randconfig-r2308-20261215    gcc-8.5.0  sparse
nios2         randconfig-r2311-20261215    gcc-9.5.0  sparse
openrisc             de0_nano_defconfig    gcc-16.2.0
openrisc                      defconfig    gcc-16.2.0
openrisc       randconfig-2000-20261214    clang-17
openrisc       randconfig-2000-20261215    gcc-8.5.0
openrisc       randconfig-2001-20261214    clang-17
openrisc       randconfig-2001-20261215    gcc-8.5.0
openrisc       randconfig-2002-20261214    clang-17
openrisc       randconfig-2002-20261215    gcc-8.5.0
openrisc       randconfig-2200-20261215    gcc-9.5.0  smatch
openrisc      randconfig-r2100-20261215    clang-24   cocci
openrisc      randconfig-r2100-20261215    gcc-16.2.0 cocci
openrisc      randconfig-r2102-20261215    gcc-9.5.0  cocci
openrisc      randconfig-r2104-20261215    gcc-11.5.0 cocci
openrisc      randconfig-r2105-20261215    gcc-9.5.0  cocci
openrisc      randconfig-r2109-20261215    gcc-8.5.0  cocci
openrisc      randconfig-r2111-20261215    clang-17   cocci
openrisc      randconfig-r2301-20261215    gcc-8.5.0  sparse
openrisc      randconfig-r2304-20261214    gcc-11.5.0 sparse
openrisc      randconfig-r2307-20261215    gcc-9.5.0  sparse
openrisc      randconfig-r2309-20261215    gcc-16.2.0 sparse
parisc                        defconfig    gcc-16.2.0
parisc         randconfig-2000-20261214    gcc-8.5.0
parisc         randconfig-2000-20261215    gcc-9.5.0
parisc         randconfig-2001-20261214    gcc-8.5.0
parisc         randconfig-2001-20261215    gcc-9.5.0
parisc         randconfig-2002-20261214    gcc-8.5.0
parisc         randconfig-2002-20261215    gcc-10.5.0
parisc         randconfig-2003-20261214    gcc-8.5.0
parisc         randconfig-2003-20261215    gcc-10.5.0
parisc         randconfig-2200-20261215    gcc-11.5.0 smatch
parisc        randconfig-r2100-20261215    gcc-8.5.0  cocci
parisc        randconfig-r2109-20261215    gcc-13.5.0 cocci
parisc        randconfig-r2109-20261215    gcc-14.4.0 cocci
parisc        randconfig-r2110-20261215    gcc-13.5.0 cocci
parisc        randconfig-r2111-20261215    gcc-16.2.0 cocci
parisc        randconfig-r2301-20261215    clang-23   sparse
parisc        randconfig-r2304-20261215    clang-21   sparse
parisc        randconfig-r2304-20261215    gcc-12.5.0 sparse
parisc        randconfig-r2306-20261215    clang-24   sparse
parisc        randconfig-r2306-20261215    gcc-8.5.0  sparse
parisc        randconfig-r2311-20261215    gcc-12.5.0 sparse
parisc64                      defconfig    clang-22
powerpc           linkstation_defconfig    clang-17
powerpc               powernv_defconfig    gcc-16.2.0
powerpc               rainier_defconfig    gcc-16.2.0
powerpc        randconfig-2000-20261214    gcc-8.5.0
powerpc        randconfig-2000-20261215    clang-23
powerpc        randconfig-2001-20261214    gcc-8.5.0
powerpc        randconfig-2001-20261215    clang-23
powerpc        randconfig-2002-20261214    gcc-8.5.0
powerpc        randconfig-2002-20261215    clang-23
powerpc        randconfig-2003-20261214    gcc-8.5.0
powerpc        randconfig-2003-20261215    gcc-10.5.0
powerpc        randconfig-2004-20261214    gcc-8.5.0
powerpc        randconfig-2004-20261215    gcc-10.5.0
powerpc        randconfig-2200-20261214    gcc-9.5.0  smatch
powerpc        randconfig-2200-20261215    gcc-12.5.0 smatch
powerpc       randconfig-r2101-20261215    gcc-11.5.0 cocci
powerpc       randconfig-r2102-20261215    gcc-14.4.0 cocci
powerpc       randconfig-r2107-20261215    gcc-14.4.0 cocci
powerpc       randconfig-r2302-20261215    clang-17   sparse
powerpc       randconfig-r2305-20261215    clang-23   sparse
powerpc       randconfig-r2306-20261215    gcc-10.5.0 sparse
powerpc       randconfig-r2307-20261214    clang-24   sparse
powerpc       randconfig-r2308-20261215    gcc-10.5.0 sparse
powerpc       randconfig-r2311-20261215    gcc-11.5.0 sparse
powerpc              sam440ep_defconfig    clang-24
powerpc              socrates_defconfig    gcc-16.2.0
powerpc               stx_gp3_defconfig    gcc-16.2.0
powerpc               tqm8540_defconfig    gcc-16.2.0
powerpc               tqm8548_defconfig    gcc-16.2.0
powerpc64      randconfig-2000-20261214    gcc-8.5.0
powerpc64      randconfig-2000-20261215    clang-23
powerpc64      randconfig-2001-20261214    gcc-8.5.0
powerpc64      randconfig-2001-20261215    clang-23
powerpc64      randconfig-2002-20261214    gcc-8.5.0
powerpc64      randconfig-2002-20261215    clang-23
powerpc64      randconfig-2003-20261214    gcc-8.5.0
powerpc64      randconfig-2003-20261215    gcc-10.5.0
powerpc64      randconfig-2004-20261214    gcc-8.5.0
powerpc64      randconfig-2004-20261215    gcc-10.5.0
powerpc64      randconfig-2200-20261215    clang-17   smatch
powerpc64     randconfig-r2101-20261214    gcc-10.5.0 cocci
powerpc64     randconfig-r2103-20261215    gcc-8.5.0  cocci
powerpc64     randconfig-r2104-20261215    gcc-8.5.0  cocci
powerpc64     randconfig-r2104-20261215    gcc-9.5.0  cocci
powerpc64     randconfig-r2107-20261214    gcc-14.4.0 cocci
powerpc64     randconfig-r2107-20261215    clang-17   cocci
powerpc64     randconfig-r2108-20261215    gcc-9.5.0  cocci
powerpc64     randconfig-r2109-20261215    clang-17   cocci
powerpc64     randconfig-r2303-20261215    clang-21   sparse
powerpc64     randconfig-r2306-20261215    gcc-16.2.0 sparse
powerpc64     randconfig-r2306-20261215    gcc-9.5.0  sparse
powerpc64     randconfig-r2307-20261215    clang-17   sparse
powerpc64     randconfig-r2310-20261215    gcc-9.5.0  sparse
riscv                         defconfig    gcc-16.2.0
riscv          randconfig-2000-20261214    clang-20
riscv          randconfig-2000-20261215    clang-24
riscv          randconfig-2001-20261214    clang-20
riscv          randconfig-2001-20261215    clang-24
riscv          randconfig-2002-20261214    clang-20
riscv          randconfig-2002-20261215    clang-24
riscv          randconfig-2003-20261214    clang-20
riscv          randconfig-2003-20261215    clang-24
riscv          randconfig-2004-20261214    clang-20
riscv          randconfig-2004-20261215    clang-24
riscv          randconfig-2005-20261214    clang-20
riscv          randconfig-2005-20261215    clang-24
riscv          randconfig-2006-20261214    gcc-13.5.0
riscv          randconfig-2006-20261215    gcc-8.5.0
riscv          randconfig-2007-20261214    gcc-13.5.0
riscv          randconfig-2007-20261215    gcc-8.5.0
riscv          randconfig-2200-20261214    gcc-8.5.0  smatch
riscv          randconfig-2200-20261215    gcc-12.5.0 smatch
riscv         randconfig-r2100-20261215    gcc-9.5.0  cocci
riscv         randconfig-r2103-20261214    gcc-14.4.0 cocci
riscv         randconfig-r2103-20261215    gcc-14.4.0 cocci
riscv         randconfig-r2103-20261215    gcc-9.5.0  cocci
riscv         randconfig-r2106-20261215    gcc-8.5.0  cocci
riscv         randconfig-r2107-20261215    gcc-9.5.0  cocci
riscv         randconfig-r2108-20261215    gcc-13.5.0 cocci
riscv         randconfig-r2109-20261214    gcc-14.4.0 cocci
riscv         randconfig-r2110-20261214    gcc-14.4.0 cocci
riscv         randconfig-r2307-20261214    gcc-8.5.0  sparse
riscv         randconfig-r2311-20261215    gcc-8.5.0  sparse
s390                    debug_defconfig    clang-17
s390                          defconfig    gcc-16.2.0
s390           randconfig-2000-20261214    clang-24
s390           randconfig-2000-20261215    gcc-10.5.0
s390           randconfig-2001-20261214    clang-24
s390           randconfig-2001-20261215    gcc-10.5.0
s390           randconfig-2002-20261214    clang-24
s390           randconfig-2002-20261215    gcc-10.5.0
s390           randconfig-2003-20261214    clang-24
s390           randconfig-2003-20261215    gcc-10.5.0
s390           randconfig-2004-20261214    clang-24
s390           randconfig-2004-20261215    gcc-10.5.0
s390           randconfig-2005-20261214    clang-24
s390           randconfig-2005-20261215    gcc-10.5.0
s390           randconfig-2006-20261214    gcc-13.5.0
s390           randconfig-2006-20261215    gcc-8.5.0
s390           randconfig-2007-20261214    gcc-13.5.0
s390           randconfig-2007-20261215    gcc-8.5.0
s390           randconfig-2200-20261215    gcc-8.5.0  smatch
s390          randconfig-r2101-20261215    gcc-10.5.0 cocci
s390          randconfig-r2101-20261215    gcc-9.5.0  cocci
s390          randconfig-r2105-20261215    clang-24   cocci
s390          randconfig-r2107-20261215    gcc-8.5.0  cocci
s390          randconfig-r2109-20261215    gcc-16.2.0 cocci
s390          randconfig-r2110-20261215    gcc-14.4.0 cocci
s390          randconfig-r2300-20261214    clang-20   sparse
s390          randconfig-r2302-20261215    clang-21   sparse
s390          randconfig-r2304-20261215    gcc-8.5.0  sparse
s390          randconfig-r2305-20261215    gcc-12.5.0 sparse
s390          randconfig-r2306-20261215    gcc-11.5.0 sparse
s390          randconfig-r2309-20261215    gcc-8.5.0  sparse
s390          randconfig-r2311-20261214    clang-24   sparse
s390          randconfig-r2311-20261215    gcc-9.5.0  sparse
s390                 zfcpdump_defconfig    gcc-16.2.0
sh                            defconfig    gcc-14
sh                  dreamcast_defconfig    gcc-16.2.0
sh          ecovec24-romimage_defconfig    gcc-16.2.0
sh                       espt_defconfig    clang-24
sh                      hp6xx_defconfig    gcc-16.2.0
sh                      migor_defconfig    gcc-16.2.0
sh                    r7785rp_defconfig    clang-24
sh             randconfig-2000-20261215    gcc-15.3.0
sh             randconfig-2001-20261215    gcc-15.3.0
sh             randconfig-2002-20261215    gcc-15.3.0
sh             randconfig-2003-20261215    gcc-15.3.0
sh             randconfig-2004-20261215    gcc-15.3.0
sh             randconfig-2005-20261215    gcc-15.3.0
sh             randconfig-2006-20261214    gcc-13.5.0
sh             randconfig-2006-20261215    gcc-8.5.0
sh             randconfig-2007-20261214    gcc-13.5.0
sh             randconfig-2007-20261215    gcc-8.5.0
sh             randconfig-2200-20261215    gcc-13.5.0 smatch
sh            randconfig-r2101-20261214    gcc-12.5.0 cocci
sh            randconfig-r2101-20261215    gcc-9.5.0  cocci
sh            randconfig-r2102-20261214    gcc-12.5.0 cocci
sh            randconfig-r2102-20261215    gcc-11.5.0 cocci
sh            randconfig-r2107-20261215    gcc-9.5.0  cocci
sh            randconfig-r2108-20261214    gcc-14.4.0 cocci
sh            randconfig-r2108-20261215    gcc-9.5.0  cocci
sh            randconfig-r2300-20261215    clang-17   sparse
sh            randconfig-r2300-20261215    gcc-12.5.0 sparse
sh            randconfig-r2305-20261214    clang-20   sparse
sh            randconfig-r2308-20261215    gcc-9.5.0  sparse
sh            randconfig-r2310-20261215    gcc-16.2.0 sparse
sh                     se7206_defconfig    clang-17
sh                      shmin_defconfig    gcc-16.2.0
sh                       shx3_defconfig    clang-17
sparc                         defconfig    gcc-16.2.0
sparc          randconfig-2000-20261214    clang-20
sparc          randconfig-2000-20261215    clang-21
sparc          randconfig-2001-20261214    clang-20
sparc          randconfig-2001-20261215    clang-21
sparc          randconfig-2002-20261214    gcc-14
sparc          randconfig-2002-20261215    gcc-14
sparc          randconfig-2003-20261214    gcc-14
sparc          randconfig-2003-20261215    gcc-14
sparc          randconfig-2200-20261215    gcc-8.5.0  smatch
sparc         randconfig-r2103-20261214    gcc-12.5.0 cocci
sparc         randconfig-r2108-20261214    gcc-14.4.0 cocci
sparc         randconfig-r2110-20261215    gcc-8.5.0  cocci
sparc         randconfig-r2300-20261215    gcc-8.5.0  sparse
sparc         randconfig-r2302-20261215    clang-23   sparse
sparc         randconfig-r2302-20261215    gcc-15.3.0 sparse
sparc         randconfig-r2307-20261215    gcc-12.5.0 sparse
sparc         randconfig-r2308-20261215    gcc-16.2.0 sparse
sparc         randconfig-r2309-20261215    gcc-11.5.0 sparse
sparc64                       defconfig    gcc-14
sparc64        randconfig-2000-20261214    clang-20
sparc64        randconfig-2000-20261215    clang-21
sparc64        randconfig-2001-20261214    clang-20
sparc64        randconfig-2001-20261215    clang-21
sparc64        randconfig-2002-20261214    gcc-14
sparc64        randconfig-2002-20261215    gcc-14
sparc64        randconfig-2003-20261214    gcc-14
sparc64        randconfig-2003-20261215    gcc-14
sparc64        randconfig-2200-20261214    gcc-8.5.0  smatch
sparc64        randconfig-2200-20261215    gcc-16.2.0 smatch
sparc64       randconfig-r2102-20261215    gcc-9.5.0  cocci
sparc64       randconfig-r2107-20261215    gcc-16.2.0 cocci
sparc64       randconfig-r2111-20261214    gcc-11.5.0 cocci
sparc64       randconfig-r2300-20261214    gcc-11.5.0 sparse
sparc64       randconfig-r2305-20261215    gcc-8.5.0  sparse
sparc64       randconfig-r2307-20261215    gcc-10.5.0 sparse
sparc64       randconfig-r2310-20261214    gcc-8.5.0  sparse
um                            defconfig    gcc-14
um                       i386_defconfig    gcc-14
um             randconfig-2000-20261214    clang-20
um             randconfig-2000-20261215    clang-21
um             randconfig-2001-20261214    clang-20
um             randconfig-2001-20261215    clang-21
um             randconfig-2002-20261214    gcc-14
um             randconfig-2002-20261215    gcc-14
um             randconfig-2003-20261214    gcc-14
um             randconfig-2003-20261215    gcc-14
um             randconfig-2200-20261215    gcc-14     smatch
um            randconfig-r2102-20261214    gcc-14.4.0 cocci
um            randconfig-r2106-20261215    clang-17   cocci
um            randconfig-r2106-20261215    gcc-9.5.0  cocci
um            randconfig-r2304-20261214    clang-20   sparse
um            randconfig-r2305-20261215    clang-21   sparse
um            randconfig-r2311-20261215    gcc-16.2.0 sparse
um                     x86_64_defconfig    gcc-14
x86_64                        defconfig    gcc-14
x86_64                            kexec    clang-23
x86_64         randconfig-2000-20261214    gcc-14
x86_64         randconfig-2000-20261215    gcc-14
x86_64         randconfig-2001-20261214    gcc-14
x86_64         randconfig-2001-20261215    gcc-14
x86_64         randconfig-2002-20261214    gcc-14
x86_64         randconfig-2002-20261215    gcc-14
x86_64         randconfig-2003-20261214    gcc-14
x86_64         randconfig-2003-20261215    gcc-14
x86_64         randconfig-2004-20261214    gcc-14
x86_64         randconfig-2004-20261215    gcc-14
x86_64         randconfig-2005-20261214    gcc-14
x86_64         randconfig-2005-20261215    gcc-14
x86_64         randconfig-2006-20261214    gcc-14
x86_64         randconfig-2006-20261215    gcc-14
x86_64         randconfig-2007-20261214    gcc-14
x86_64         randconfig-2007-20261215    gcc-14
x86_64         randconfig-2008-20261214    gcc-14
x86_64         randconfig-2008-20261215    gcc-14
x86_64         randconfig-2009-20261214    gcc-14
x86_64         randconfig-2009-20261215    gcc-14
x86_64         randconfig-2010-20261214    gcc-14
x86_64         randconfig-2010-20261215    gcc-14
x86_64         randconfig-2011-20261214    gcc-14
x86_64         randconfig-2011-20261215    gcc-14
x86_64         randconfig-2100-20261214    clang-23   cocci
x86_64         randconfig-2100-20261215    gcc-14     cocci
x86_64         randconfig-2101-20261214    clang-23   cocci
x86_64         randconfig-2101-20261215    gcc-14     cocci
x86_64         randconfig-2102-20261214    clang-23   cocci
x86_64         randconfig-2102-20261215    gcc-14     cocci
x86_64         randconfig-2103-20261214    clang-23   cocci
x86_64         randconfig-2103-20261215    gcc-14     cocci
x86_64         randconfig-2104-20261214    clang-23   cocci
x86_64         randconfig-2104-20261215    gcc-14     cocci
x86_64         randconfig-2105-20261214    clang-23   cocci
x86_64         randconfig-2105-20261215    gcc-14     cocci
x86_64         randconfig-2200-20261214    gcc-14     smatch
x86_64         randconfig-2200-20261215    clang-23   smatch
x86_64         randconfig-2300-20261214    clang-23   sparse
x86_64         randconfig-2300-20261215    clang-23   sparse
x86_64         randconfig-2301-20261214    clang-23   sparse
x86_64         randconfig-2301-20261215    clang-23   sparse
x86_64         randconfig-2302-20261214    clang-23   sparse
x86_64         randconfig-2302-20261215    clang-23   sparse
x86_64        randconfig-r2101-20261214    gcc-14.4.0 cocci
x86_64        randconfig-r2102-20261215    gcc-10.5.0 cocci
x86_64        randconfig-r2105-20261214    gcc-14.4.0 cocci
x86_64        randconfig-r2105-20261215    gcc-14.4.0 cocci
x86_64        randconfig-r2106-20261214    gcc-14.4.0 cocci
x86_64        randconfig-r2107-20261215    gcc-13.5.0 cocci
x86_64        randconfig-r2303-20261214    clang-20   sparse
x86_64        randconfig-r2305-20261215    gcc-8.5.0  sparse
x86_64        randconfig-r2308-20261215    gcc-12.5.0 sparse
x86_64        randconfig-r2310-20261215    gcc-12.5.0 sparse
x86_64                         rhel-9.4    clang-23
x86_64                     rhel-9.4-bpf    clang-23
x86_64                    rhel-9.4-func    clang-23
x86_64              rhel-9.4-kselftests    clang-23
x86_64                   rhel-9.4-kunit    clang-23
x86_64                     rhel-9.4-ltp    clang-23
x86_64                    rhel-9.4-rust    clang-23
xtensa            cadence_csp_defconfig    clang-24
xtensa         randconfig-2000-20261214    gcc-14.4.0
xtensa         randconfig-2000-20261215    gcc-15.3.0
xtensa         randconfig-2001-20261214    gcc-14.4.0
xtensa         randconfig-2001-20261215    gcc-15.3.0
xtensa         randconfig-2002-20261214    gcc-14
xtensa         randconfig-2002-20261215    gcc-14
xtensa         randconfig-2003-20261214    gcc-14
xtensa         randconfig-2003-20261215    gcc-14
xtensa         randconfig-2200-20261215    gcc-11.5.0 smatch
xtensa        randconfig-r2100-20261214    gcc-14.4.0 cocci
xtensa        randconfig-r2100-20261215    gcc-11.5.0 cocci
xtensa        randconfig-r2102-20261215    gcc-16.2.0 cocci
xtensa        randconfig-r2103-20261215    gcc-16.2.0 cocci
xtensa        randconfig-r2104-20261215    gcc-16.2.0 cocci
xtensa        randconfig-r2108-20261215    gcc-14.4.0 cocci
xtensa        randconfig-r2110-20261214    gcc-14.4.0 cocci
xtensa        randconfig-r2302-20261214    clang-20   sparse
xtensa        randconfig-r2302-20261215    gcc-14     sparse
xtensa        randconfig-r2306-20261214    gcc-8.5.0  sparse
xtensa        randconfig-r2309-20261215    gcc-12.5.0 sparse
xtensa        randconfig-r2310-20261215    gcc-8.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
