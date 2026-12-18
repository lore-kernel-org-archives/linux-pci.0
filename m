Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620501;
	b=ehL3JBripvgs7FcxQCQcURe1R0QVA7Ax9C6I6SiVnAL5Gs8Q0X4/nb1D4h8H5lmxfzLu
	 s5C23UIyJ4TqQQfxTj8NVwIteHJGW12tgDFDU6hftNKMSAui+N/1Q0V3rpDdATlnTFdBg
	 MXmwG1eny1ElbCeQkkXWIKFJNbqyE9tojTQQsP7xouKw5/WyTjhlm7ymtyyXKrs7jCFCE
	 P5Iik7xdQ4tbmEj8Mq3+SjqLvL5tstIY5Q/1ROtYHhlylQTmEBcBFoKk04N+3/Hj5YIxC
	 ERz7CY5qEof1lDL2PHqD6tim2NzpIO2f99cueGlybHJT440DEAeGRTEd9YG2swCEZng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620501;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ulk8LLZVGTwq662xGvoeiEr0xA+8ETen7gJLgiyw9Xg=;
	b=oig5j5Lzl3fu/w0/aIsg1ISjUKSxwc74qz3c9iSWyxEgFmo0sUNGLWTgqPgPglagpObk
	 +hMEqCew9i9pdlZYAsAoGFzHdTyqrKZPubIMoKXPDko3jhd+/HjtE2NnbelnwqPjAplHu
	 fh7DOsWGFRZBgss38UtDzfZpwCOcGi8/5ReXSGOgElEuISm3AvNf2m+wVlUUVn8KD5OQi
	 12GYVKiBxiIhBau+Sgrqvnek4NqNrzgHo62T6R3KPLzJ7FRZvEpPV3MBBaGOAR31Xqfe1
	 Dyaa8FUxXuhpkPy6564IMMji6UJKngChQN7F/05yYAYNCXjmXm1G/tG0fUhGIps6Apw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AZn+7rVf;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C82AC606A32F
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 19:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C82AC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AZn+7rVf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797620501; x=1829156501;
  h=date:from:to:cc:subject:message-id;
  bh=ulk8LLZVGTwq662xGvoeiEr0xA+8ETen7gJLgiyw9Xg=;
  b=AZn+7rVf4AAjFP++9cOToQrbyjo40QKoLmumk4/1OZFM0srqU1hr8/Hk
   43N6aeajGodIf0muJvPVynxuMu4pUprrEIp5MpyvM8RRHvCWMG1wcdgi/
   UbgR9KOprwzVc49QAAhT8a3WqbTf04VknIe9ZnD12+5XXkr7XCfdaMlAh
   uWRdhx3ee8/Y490Yr8GjWNk1nizl6ooulNmtuQGwqAruISj/RL8dBenes
   tDHzIcmIr1YHpdgopzYuwGsn5gaZyWOJPw2/DzZ8BaWQ9jqqg9E6GuS2o
   V8Sx/n+qRfXKKXMEIWxhyECgubza9myFWrtAgv3P6D6AZNVrYx79+a4tM
   Q==;
X-CSE-ConnectionGUID: axTL5XOfRku8aRgPQF/QnQ==
X-CSE-MsgGUID: Nw4A3b7/QdC2TH68UcU4+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6751713"
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; 
   d="scan'208";a="6751713"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 11:01:39 -0800
X-CSE-ConnectionGUID: szlg0+J+Q5aYH+ZxOJUCGg==
X-CSE-MsgGUID: sQU90CXETwyaQ6ttPfshZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; 
   d="scan'208";a="19800944"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 18 Dec 2026 11:01:37 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xedCw-00000000RgC-3z7t;
	Fri, 18 Dec 2026 19:01:34 +0000
Date: Sat, 19 Dec 2026 03:00:58 +0800
From: kernel test robot <lkp@intel.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
Subject: [pci:controller:hv] BUILD SUCCESS
 e6d1f3449423ecf9d2e86f909754ff8bd35b1334
Message-ID: <20261219030058.xKVbJ3WA-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git controller/hv
branch HEAD: e6d1f3449423ecf9d2e86f909754ff8bd35b1334  PCI: hv: Pass hwirq to hv_pci_vec_irq_free() and unwind parent IRQ on error

elapsed time: 1677m

configs tested: 599
configs skipped: 7

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261217    gcc-8.5.0
alpha        randconfig-2000-20261218    gcc-16.2.0
alpha        randconfig-2001-20261217    gcc-8.5.0
alpha        randconfig-2001-20261218    gcc-16.2.0
alpha        randconfig-2200-20261217    gcc-15.3.0 smatch
alpha        randconfig-2200-20261218    gcc-12.5.0 smatch
alpha       randconfig-r2102-20261218    clang-17   cocci
alpha       randconfig-r2104-20261218    gcc-14     cocci
alpha       randconfig-r2107-20261218    clang-24   cocci
alpha       randconfig-r2108-20261217    gcc-8.5.0  cocci
alpha       randconfig-r2109-20261218    clang-24   cocci
alpha       randconfig-r2307-20261218    clang-24   sparse
arc              axs103_smp_defconfig    gcc-16.2.0
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261217    gcc-11.5.0
arc          randconfig-2000-20261218    gcc-8.5.0
arc          randconfig-2001-20261217    gcc-11.5.0
arc          randconfig-2001-20261218    gcc-8.5.0
arc          randconfig-2002-20261217    gcc-11.5.0
arc          randconfig-2002-20261218    gcc-8.5.0
arc          randconfig-2003-20261217    gcc-11.5.0
arc          randconfig-2003-20261218    gcc-8.5.0
arc          randconfig-2004-20261217    gcc-11.5.0
arc          randconfig-2004-20261218    gcc-8.5.0
arc          randconfig-2005-20261217    gcc-11.5.0
arc          randconfig-2005-20261218    gcc-8.5.0
arc          randconfig-2006-20261217    clang-24
arc          randconfig-2006-20261218    clang-24
arc          randconfig-2007-20261217    clang-24
arc          randconfig-2007-20261218    clang-24
arc          randconfig-2200-20261217    gcc-8.5.0  smatch
arc          randconfig-2200-20261218    gcc-12.5.0 smatch
arc         randconfig-r2100-20261218    gcc-13.5.0 cocci
arc         randconfig-r2104-20261217    gcc-8.5.0  cocci
arc         randconfig-r2104-20261218    clang-17   cocci
arc         randconfig-r2107-20261218    gcc-11.5.0 cocci
arc         randconfig-r2303-20261218    gcc-14     sparse
arc         randconfig-r2305-20261218    gcc-14     sparse
arc         randconfig-r2306-20261217    gcc-12.5.0 sparse
arc         randconfig-r2308-20261218    gcc-11.5.0 sparse
arc                   tb10x_defconfig    gcc-16.2.0
arm               aspeed_g5_defconfig    clang-17
arm                clps711x_defconfig    clang-19
arm                         defconfig    gcc-16.2.0
arm                    hisi_defconfig    clang-24
arm               imx_v6_v7_defconfig    clang-19
arm                 lpc18xx_defconfig    gcc-16.2.0
arm                 orion5x_defconfig    gcc-16.2.0
arm                     pxa_defconfig    gcc-16.2.0
arm          randconfig-2000-20261217    clang-17
arm          randconfig-2000-20261218    clang-18
arm          randconfig-2001-20261217    clang-17
arm          randconfig-2001-20261218    clang-18
arm          randconfig-2002-20261217    clang-17
arm          randconfig-2002-20261218    clang-18
arm          randconfig-2003-20261217    clang-24
arm          randconfig-2003-20261218    clang-24
arm          randconfig-2004-20261217    clang-24
arm          randconfig-2004-20261218    clang-24
arm          randconfig-2005-20261217    clang-24
arm          randconfig-2005-20261218    clang-24
arm          randconfig-2006-20261217    clang-24
arm          randconfig-2006-20261218    clang-24
arm          randconfig-2200-20261217    gcc-13.5.0 smatch
arm          randconfig-2200-20261218    gcc-10.5.0 smatch
arm         randconfig-r2100-20261218    clang-24   cocci
arm         randconfig-r2106-20261218    clang-24   cocci
arm         randconfig-r2108-20261218    clang-24   cocci
arm         randconfig-r2109-20261218    gcc-11.5.0 cocci
arm         randconfig-r2303-20261218    clang-20   sparse
arm         randconfig-r2307-20261218    clang-24   sparse
arm         randconfig-r2310-20261218    gcc-11.5.0 sparse
arm                 socfpga_defconfig    gcc-16.2.0
arm                   u8500_defconfig    clang-17
arm                 wpcm450_defconfig    clang-24
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261217    clang-17
arm64        randconfig-2000-20261218    clang-18
arm64        randconfig-2001-20261217    clang-17
arm64        randconfig-2001-20261218    clang-18
arm64        randconfig-2002-20261217    clang-17
arm64        randconfig-2002-20261218    clang-18
arm64        randconfig-2003-20261217    gcc-16.2.0
arm64        randconfig-2003-20261218    gcc-16.2.0
arm64        randconfig-2004-20261217    gcc-16.2.0
arm64        randconfig-2004-20261218    gcc-16.2.0
arm64        randconfig-2005-20261217    gcc-16.2.0
arm64        randconfig-2005-20261218    gcc-16.2.0
arm64        randconfig-2006-20261217    gcc-16.2.0
arm64        randconfig-2006-20261218    gcc-16.2.0
arm64        randconfig-2200-20261217    gcc-12.5.0 smatch
arm64        randconfig-2200-20261218    gcc-11.5.0 smatch
arm64       randconfig-r2103-20261217    clang-17   cocci
arm64       randconfig-r2106-20261217    gcc-14.4.0 cocci
arm64       randconfig-r2106-20261218    clang-24   cocci
arm64       randconfig-r2108-20261218    clang-24   cocci
arm64       randconfig-r2109-20261218    gcc-8.5.0  cocci
arm64       randconfig-r2111-20261218    gcc-8.5.0  cocci
arm64       randconfig-r2303-20261218    gcc-13.5.0 sparse
arm64       randconfig-r2304-20261218    clang-20   sparse
arm64       randconfig-r2305-20261218    clang-20   sparse
arm64       randconfig-r2307-20261218    gcc-13.5.0 sparse
arm64       randconfig-r2308-20261218    gcc-13.5.0 sparse
arm64       randconfig-r2308-20261218    gcc-16.2.0 sparse
arm64       randconfig-r2309-20261218    gcc-11.5.0 sparse
arm64       randconfig-r2310-20261218    gcc-16.2.0 sparse
arm64       randconfig-r2311-20261218    clang-24   sparse
csky                        defconfig    clang-19
csky                        defconfig    clang-24
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261217    gcc-13.5.0
csky         randconfig-2000-20261218    gcc-16.2.0
csky         randconfig-2001-20261217    gcc-13.5.0
csky         randconfig-2001-20261218    gcc-16.2.0
csky         randconfig-2002-20261217    gcc-16.2.0
csky         randconfig-2002-20261218    gcc-16.2.0
csky         randconfig-2003-20261217    gcc-16.2.0
csky         randconfig-2003-20261218    gcc-16.2.0
csky         randconfig-2200-20261217    gcc-11.5.0 smatch
csky         randconfig-2200-20261218    gcc-16.2.0 smatch
csky        randconfig-r2101-20261217    clang-17   cocci
csky        randconfig-r2101-20261218    gcc-14     cocci
csky        randconfig-r2103-20261218    clang-24   cocci
csky        randconfig-r2109-20261218    clang-24   cocci
csky        randconfig-r2306-20261218    gcc-16.2.0 sparse
csky        randconfig-r2307-20261217    gcc-12.5.0 sparse
csky        randconfig-r2307-20261218    gcc-11.5.0 sparse
csky        randconfig-r2307-20261218    gcc-16.2.0 sparse
hexagon                  alldefconfig    gcc-16.2.0
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261217    gcc-13.5.0
hexagon      randconfig-2000-20261218    gcc-16.2.0
hexagon      randconfig-2001-20261217    gcc-13.5.0
hexagon      randconfig-2001-20261218    gcc-16.2.0
hexagon      randconfig-2002-20261217    clang-24
hexagon      randconfig-2002-20261218    clang-24
hexagon      randconfig-2003-20261217    clang-24
hexagon      randconfig-2003-20261218    clang-24
hexagon      randconfig-2200-20261217    clang-24   smatch
hexagon      randconfig-2200-20261218    clang-24   smatch
hexagon     randconfig-r2101-20261218    clang-17   cocci
hexagon     randconfig-r2105-20261217    gcc-8.5.0  cocci
hexagon     randconfig-r2107-20261217    gcc-14.4.0 cocci
hexagon     randconfig-r2107-20261217    gcc-8.5.0  cocci
hexagon     randconfig-r2109-20261217    gcc-8.5.0  cocci
hexagon     randconfig-r2311-20261218    clang-24   sparse
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261217    gcc-14
i386         randconfig-2000-20261218    clang-23
i386         randconfig-2001-20261217    gcc-14
i386         randconfig-2001-20261218    clang-23
i386         randconfig-2002-20261217    gcc-14
i386         randconfig-2002-20261218    clang-23
i386         randconfig-2003-20261217    gcc-14
i386         randconfig-2003-20261218    clang-23
i386         randconfig-2004-20261217    gcc-14
i386         randconfig-2004-20261218    clang-23
i386         randconfig-2005-20261217    gcc-14
i386         randconfig-2005-20261218    clang-23
i386         randconfig-2006-20261217    gcc-14
i386         randconfig-2006-20261218    gcc-14
i386         randconfig-2007-20261217    gcc-14
i386         randconfig-2007-20261218    gcc-14
i386         randconfig-2008-20261217    gcc-14
i386         randconfig-2008-20261218    gcc-14
i386         randconfig-2009-20261217    gcc-14
i386         randconfig-2009-20261218    gcc-14
i386         randconfig-2010-20261217    gcc-14
i386         randconfig-2010-20261218    gcc-14
i386         randconfig-2011-20261217    gcc-14
i386         randconfig-2011-20261218    gcc-14
i386         randconfig-2012-20261217    gcc-14
i386         randconfig-2012-20261218    gcc-14
i386         randconfig-2100-20261217    gcc-14     cocci
i386         randconfig-2100-20261218    clang-23   cocci
i386         randconfig-2101-20261217    gcc-14     cocci
i386         randconfig-2101-20261218    clang-23   cocci
i386         randconfig-2102-20261217    gcc-14     cocci
i386         randconfig-2102-20261218    clang-23   cocci
i386         randconfig-2103-20261217    gcc-14     cocci
i386         randconfig-2103-20261218    clang-23   cocci
i386         randconfig-2104-20261217    gcc-14     cocci
i386         randconfig-2104-20261218    clang-23   cocci
i386         randconfig-2105-20261217    gcc-14     cocci
i386         randconfig-2105-20261218    clang-23   cocci
i386         randconfig-2200-20261217    gcc-14     smatch
i386         randconfig-2200-20261218    gcc-14     smatch
i386         randconfig-2300-20261217    gcc-14     sparse
i386         randconfig-2300-20261218    clang-23   sparse
i386         randconfig-2301-20261217    gcc-14     sparse
i386         randconfig-2301-20261218    clang-23   sparse
i386         randconfig-2302-20261217    gcc-14     sparse
i386         randconfig-2302-20261218    clang-23   sparse
i386        randconfig-r2106-20261218    gcc-11.5.0 cocci
i386        randconfig-r2106-20261218    gcc-8.5.0  cocci
i386        randconfig-r2110-20261218    clang-24   cocci
i386        randconfig-r2111-20261217    gcc-14.4.0 cocci
i386        randconfig-r2111-20261218    clang-24   cocci
i386        randconfig-r2301-20261218    gcc-14     sparse
i386        randconfig-r2302-20261218    gcc-14     sparse
i386        randconfig-r2304-20261218    gcc-14     sparse
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261217    gcc-8.5.0
loongarch    randconfig-2000-20261218    gcc-12.5.0
loongarch    randconfig-2001-20261217    gcc-8.5.0
loongarch    randconfig-2001-20261218    gcc-12.5.0
loongarch    randconfig-2002-20261217    clang-24
loongarch    randconfig-2002-20261218    clang-24
loongarch    randconfig-2003-20261217    clang-24
loongarch    randconfig-2003-20261218    clang-24
loongarch    randconfig-2200-20261217    gcc-16.2.0 smatch
loongarch    randconfig-2200-20261218    gcc-16.2.0 smatch
loongarch   randconfig-r2103-20261218    gcc-13.5.0 cocci
loongarch   randconfig-r2104-20261218    clang-24   cocci
loongarch   randconfig-r2107-20261218    gcc-8.5.0  cocci
loongarch   randconfig-r2108-20261218    gcc-11.5.0 cocci
loongarch   randconfig-r2302-20261217    clang-24   sparse
m68k                 amcore_defconfig    gcc-16.2.0
m68k                        defconfig    clang-22
m68k                m5407c3_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261217    gcc-8.5.0
m68k         randconfig-2000-20261218    gcc-16.2.0
m68k         randconfig-2001-20261217    gcc-8.5.0
m68k         randconfig-2001-20261218    gcc-16.2.0
m68k         randconfig-2200-20261217    gcc-10.5.0 smatch
m68k         randconfig-2200-20261218    gcc-13.5.0 smatch
m68k        randconfig-r2101-20261217    gcc-8.5.0  cocci
m68k        randconfig-r2102-20261218    gcc-14     cocci
m68k        randconfig-r2103-20261217    gcc-8.5.0  cocci
m68k        randconfig-r2105-20261218    gcc-13.5.0 cocci
m68k        randconfig-r2109-20261217    gcc-14.4.0 cocci
m68k        randconfig-r2111-20261218    clang-24   cocci
m68k        randconfig-r2306-20261218    clang-24   sparse
m68k        randconfig-r2309-20261218    gcc-16.2.0 sparse
m68k        randconfig-r2311-20261218    gcc-11.5.0 sparse
m68k                   sun3_defconfig    clang-24
microblaze                  defconfig    clang-22
microblaze   randconfig-2000-20261217    gcc-8.5.0
microblaze   randconfig-2000-20261218    gcc-16.2.0
microblaze   randconfig-2001-20261217    gcc-8.5.0
microblaze   randconfig-2001-20261218    gcc-16.2.0
microblaze   randconfig-2200-20261217    gcc-15.3.0 smatch
microblaze  randconfig-r2100-20261218    clang-17   cocci
microblaze  randconfig-r2108-20261218    gcc-8.5.0  cocci
microblaze  randconfig-r2300-20261217    clang-24   sparse
microblaze  randconfig-r2303-20261218    gcc-10.5.0 sparse
microblaze  randconfig-r2309-20261218    clang-24   sparse
microblaze  randconfig-r2311-20261218    gcc-16.2.0 sparse
mips          cavium_octeon_defconfig    gcc-16.2.0
mips                 cobalt_defconfig    clang-24
mips             cu1830-neo_defconfig    clang-17
mips                   ip22_defconfig    clang-19
mips                   ip27_defconfig    gcc-16.2.0
mips               lemote2f_defconfig    clang-19
mips              loongson3_defconfig    gcc-16.2.0
mips              maltaaprp_defconfig    clang-24
mips                maltaup_defconfig    gcc-16.2.0
mips         randconfig-2000-20261217    gcc-9.5.0
mips         randconfig-2000-20261218    clang-24
mips         randconfig-2001-20261217    gcc-9.5.0
mips         randconfig-2001-20261218    clang-24
mips         randconfig-2002-20261217    gcc-9.5.0
mips         randconfig-2002-20261218    clang-24
mips         randconfig-2200-20261217    clang-24   smatch
mips         randconfig-2200-20261218    clang-21   smatch
mips        randconfig-r2100-20261217    clang-17   cocci
mips        randconfig-r2100-20261217    gcc-8.5.0  cocci
mips        randconfig-r2103-20261218    clang-17   cocci
mips        randconfig-r2111-20261217    gcc-8.5.0  cocci
mips        randconfig-r2301-20261218    clang-20   sparse
mips        randconfig-r2302-20261218    clang-20   sparse
mips        randconfig-r2305-20261217    clang-24   sparse
mips        randconfig-r2306-20261218    gcc-16.2.0 sparse
mips                  rm200_defconfig    clang-17
mips                   xway_defconfig    clang-24
nios2                 10m50_defconfig    gcc-16.2.0
nios2                     allnoconfig    clang-19
nios2                       defconfig    clang-22
nios2        randconfig-2000-20261217    gcc-8.5.0
nios2        randconfig-2000-20261218    gcc-12.5.0
nios2        randconfig-2001-20261217    gcc-8.5.0
nios2        randconfig-2001-20261218    gcc-12.5.0
nios2        randconfig-2002-20261217    clang-24
nios2        randconfig-2002-20261218    clang-24
nios2        randconfig-2003-20261217    clang-24
nios2        randconfig-2003-20261218    clang-24
nios2        randconfig-2200-20261217    gcc-8.5.0  smatch
nios2        randconfig-2200-20261218    gcc-8.5.0  smatch
nios2       randconfig-r2102-20261218    clang-24   cocci
nios2       randconfig-r2102-20261218    gcc-13.5.0 cocci
nios2       randconfig-r2104-20261217    clang-17   cocci
nios2       randconfig-r2110-20261218    gcc-11.5.0 cocci
nios2       randconfig-r2300-20261218    gcc-14     sparse
nios2       randconfig-r2301-20261218    gcc-13.5.0 sparse
nios2       randconfig-r2306-20261218    gcc-13.5.0 sparse
nios2       randconfig-r2308-20261218    clang-24   sparse
openrisc                  allnoconfig    clang-19
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261217    gcc-9.5.0
openrisc     randconfig-2000-20261218    clang-24
openrisc     randconfig-2001-20261217    gcc-9.5.0
openrisc     randconfig-2001-20261218    clang-24
openrisc     randconfig-2002-20261217    gcc-9.5.0
openrisc     randconfig-2002-20261218    clang-24
openrisc     randconfig-2200-20261217    gcc-15.3.0 smatch
openrisc     randconfig-2200-20261218    gcc-12.5.0 smatch
openrisc    randconfig-r2101-20261218    clang-24   cocci
openrisc    randconfig-r2110-20261218    clang-24   cocci
openrisc    randconfig-r2110-20261218    gcc-8.5.0  cocci
openrisc    randconfig-r2301-20261218    gcc-14     sparse
openrisc    randconfig-r2302-20261218    gcc-10.5.0 sparse
openrisc    randconfig-r2303-20261217    clang-24   sparse
openrisc    randconfig-r2303-20261218    gcc-14     sparse
openrisc    randconfig-r2309-20261217    gcc-12.5.0 sparse
parisc                    allnoconfig    clang-19
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261217    gcc-8.5.0
parisc       randconfig-2000-20261218    gcc-12.5.0
parisc       randconfig-2001-20261217    gcc-8.5.0
parisc       randconfig-2001-20261218    gcc-12.5.0
parisc       randconfig-2002-20261217    clang-24
parisc       randconfig-2002-20261218    clang-18
parisc       randconfig-2003-20261217    clang-24
parisc       randconfig-2003-20261218    clang-18
parisc       randconfig-2200-20261217    gcc-13.5.0 smatch
parisc       randconfig-2200-20261218    gcc-8.5.0  smatch
parisc      randconfig-r2304-20261217    clang-24   sparse
parisc64                    defconfig    clang-22
powerpc                   allnoconfig    clang-19
powerpc              cm5200_defconfig    clang-17
powerpc              ep88xc_defconfig    gcc-16.2.0
powerpc                fsp2_defconfig    clang-24
powerpc                  g5_defconfig    gcc-16.2.0
powerpc             mpc512x_defconfig    clang-24
powerpc         mpc836x_rdk_defconfig    clang-24
powerpc          mpc885_ads_defconfig    clang-17
powerpc      randconfig-2000-20261217    clang-17
powerpc      randconfig-2000-20261218    gcc-8.5.0
powerpc      randconfig-2001-20261217    clang-17
powerpc      randconfig-2001-20261218    gcc-8.5.0
powerpc      randconfig-2002-20261217    clang-17
powerpc      randconfig-2002-20261218    gcc-8.5.0
powerpc      randconfig-2003-20261217    clang-24
powerpc      randconfig-2003-20261218    clang-18
powerpc      randconfig-2004-20261217    clang-24
powerpc      randconfig-2004-20261218    clang-18
powerpc      randconfig-2200-20261217    clang-21   smatch
powerpc      randconfig-2200-20261218    clang-24   smatch
powerpc     randconfig-r2106-20261217    gcc-8.5.0  cocci
powerpc     randconfig-r2300-20261218    gcc-10.5.0 sparse
powerpc     randconfig-r2306-20261218    gcc-11.5.0 sparse
powerpc     randconfig-r2308-20261217    gcc-12.5.0 sparse
powerpc     randconfig-r2308-20261218    gcc-16.2.0 sparse
powerpc     randconfig-r2309-20261218    gcc-16.2.0 sparse
powerpc     randconfig-r2310-20261217    gcc-12.5.0 sparse
powerpc     randconfig-r2310-20261218    clang-24   sparse
powerpc             sequoia_defconfig    gcc-16.2.0
powerpc             taishan_defconfig    gcc-16.2.0
powerpc                warp_defconfig    clang-24
powerpc64    randconfig-2000-20261217    clang-17
powerpc64    randconfig-2000-20261218    gcc-8.5.0
powerpc64    randconfig-2001-20261217    clang-17
powerpc64    randconfig-2001-20261218    gcc-8.5.0
powerpc64    randconfig-2002-20261217    clang-17
powerpc64    randconfig-2002-20261218    gcc-8.5.0
powerpc64    randconfig-2003-20261217    clang-24
powerpc64    randconfig-2003-20261218    clang-18
powerpc64    randconfig-2004-20261217    clang-24
powerpc64    randconfig-2004-20261218    clang-18
powerpc64    randconfig-2200-20261217    clang-17   smatch
powerpc64    randconfig-2200-20261218    gcc-8.5.0  smatch
powerpc64   randconfig-r2102-20261217    gcc-8.5.0  cocci
powerpc64   randconfig-r2105-20261217    clang-17   cocci
powerpc64   randconfig-r2106-20261218    gcc-8.5.0  cocci
powerpc64   randconfig-r2111-20261218    clang-24   cocci
powerpc64   randconfig-r2305-20261218    gcc-13.5.0 sparse
powerpc64   randconfig-r2307-20261218    gcc-16.2.0 sparse
powerpc64   randconfig-r2310-20261218    clang-24   sparse
riscv                    alldefconfig    gcc-16.2.0
riscv                     allnoconfig    clang-19
riscv                       defconfig    clang-17
riscv                       defconfig    gcc-16.2.0
riscv            nommu_k210_defconfig    clang-19
riscv        randconfig-2000-20261217    gcc-8.5.0
riscv        randconfig-2000-20261218    clang-17
riscv        randconfig-2001-20261217    gcc-8.5.0
riscv        randconfig-2001-20261218    clang-17
riscv        randconfig-2002-20261217    gcc-8.5.0
riscv        randconfig-2002-20261218    clang-17
riscv        randconfig-2003-20261217    gcc-8.5.0
riscv        randconfig-2003-20261218    clang-17
riscv        randconfig-2004-20261217    gcc-8.5.0
riscv        randconfig-2004-20261218    clang-17
riscv        randconfig-2005-20261217    gcc-8.5.0
riscv        randconfig-2005-20261218    clang-17
riscv        randconfig-2006-20261217    clang-21
riscv        randconfig-2006-20261218    gcc-9.5.0
riscv        randconfig-2007-20261217    clang-21
riscv        randconfig-2007-20261218    gcc-9.5.0
riscv        randconfig-2200-20261217    clang-21   smatch
riscv        randconfig-2200-20261218    clang-17   smatch
riscv       randconfig-r2107-20261218    gcc-8.5.0  cocci
riscv       randconfig-r2300-20261218    gcc-13.5.0 sparse
riscv       randconfig-r2301-20261218    gcc-10.5.0 sparse
riscv       randconfig-r2302-20261218    gcc-13.5.0 sparse
riscv       randconfig-r2310-20261218    gcc-13.5.0 sparse
s390                      allnoconfig    clang-19
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261217    gcc-8.5.0
s390         randconfig-2000-20261218    clang-24
s390         randconfig-2001-20261217    gcc-8.5.0
s390         randconfig-2001-20261218    clang-24
s390         randconfig-2002-20261217    gcc-8.5.0
s390         randconfig-2002-20261218    clang-24
s390         randconfig-2003-20261217    gcc-8.5.0
s390         randconfig-2003-20261218    clang-24
s390         randconfig-2004-20261217    gcc-8.5.0
s390         randconfig-2004-20261218    clang-24
s390         randconfig-2005-20261217    gcc-8.5.0
s390         randconfig-2005-20261218    clang-24
s390         randconfig-2006-20261217    clang-21
s390         randconfig-2006-20261218    gcc-9.5.0
s390         randconfig-2007-20261217    clang-21
s390         randconfig-2007-20261218    gcc-9.5.0
s390         randconfig-2200-20261217    gcc-10.5.0 smatch
s390         randconfig-2200-20261218    clang-17   smatch
s390        randconfig-r2104-20261218    gcc-13.5.0 cocci
s390        randconfig-r2105-20261218    gcc-13.5.0 cocci
s390        randconfig-r2302-20261218    gcc-14     sparse
s390        randconfig-r2304-20261218    gcc-13.5.0 sparse
s390        randconfig-r2305-20261218    gcc-10.5.0 sparse
s390        randconfig-r2309-20261218    clang-24   sparse
sh                        allnoconfig    clang-19
sh                 ap325rxa_defconfig    clang-24
sh                          defconfig    gcc-14
sh                  r7780mp_defconfig    clang-17
sh           randconfig-2000-20261217    gcc-9.5.0
sh           randconfig-2000-20261218    gcc-10.5.0
sh           randconfig-2001-20261217    gcc-9.5.0
sh           randconfig-2001-20261218    gcc-10.5.0
sh           randconfig-2002-20261217    gcc-9.5.0
sh           randconfig-2002-20261218    gcc-10.5.0
sh           randconfig-2003-20261217    gcc-9.5.0
sh           randconfig-2003-20261218    gcc-10.5.0
sh           randconfig-2004-20261217    gcc-9.5.0
sh           randconfig-2004-20261218    gcc-10.5.0
sh           randconfig-2005-20261217    gcc-9.5.0
sh           randconfig-2005-20261218    gcc-10.5.0
sh           randconfig-2006-20261217    clang-21
sh           randconfig-2006-20261218    gcc-9.5.0
sh           randconfig-2007-20261217    clang-21
sh           randconfig-2007-20261218    gcc-9.5.0
sh           randconfig-2200-20261217    gcc-16.2.0 smatch
sh           randconfig-2200-20261218    gcc-16.2.0 smatch
sh          randconfig-r2105-20261218    clang-24   cocci
sh          randconfig-r2106-20261218    clang-24   cocci
sh          randconfig-r2110-20261218    gcc-8.5.0  cocci
sh          randconfig-r2311-20261218    gcc-13.5.0 sparse
sh                  rsk7201_defconfig    gcc-16.2.0
sh                sh7763rdp_defconfig    clang-24
sparc                     allnoconfig    clang-19
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261217    clang-24
sparc        randconfig-2000-20261218    clang-22
sparc        randconfig-2001-20261217    clang-24
sparc        randconfig-2001-20261218    clang-22
sparc        randconfig-2002-20261217    gcc-14
sparc        randconfig-2002-20261218    clang-17
sparc        randconfig-2003-20261217    gcc-14
sparc        randconfig-2003-20261218    clang-17
sparc        randconfig-2200-20261217    gcc-11.5.0 smatch
sparc        randconfig-2200-20261218    gcc-8.5.0  smatch
sparc       randconfig-r2100-20261218    gcc-13.5.0 cocci
sparc       randconfig-r2101-20261218    gcc-13.5.0 cocci
sparc       randconfig-r2108-20261218    gcc-8.5.0  cocci
sparc       randconfig-r2109-20261218    clang-24   cocci
sparc       randconfig-r2110-20261217    gcc-14.4.0 cocci
sparc       randconfig-r2110-20261218    clang-24   cocci
sparc       randconfig-r2300-20261218    clang-20   sparse
sparc       randconfig-r2309-20261218    gcc-13.5.0 sparse
sparc               sparc64_defconfig    clang-24
sparc               sparc64_defconfig    gcc-16.2.0
sparc64                  alldefconfig    clang-24
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261217    clang-24
sparc64      randconfig-2000-20261218    clang-22
sparc64      randconfig-2001-20261217    clang-24
sparc64      randconfig-2001-20261218    clang-22
sparc64      randconfig-2002-20261217    gcc-14
sparc64      randconfig-2002-20261218    clang-17
sparc64      randconfig-2003-20261217    gcc-14
sparc64      randconfig-2003-20261218    clang-17
sparc64      randconfig-2200-20261217    gcc-14.4.0 smatch
sparc64      randconfig-2200-20261218    gcc-8.5.0  smatch
sparc64     randconfig-r2301-20261217    clang-24   sparse
sparc64     randconfig-r2310-20261218    gcc-16.2.0 sparse
sparc64     randconfig-r2311-20261218    gcc-16.2.0 sparse
um                        allnoconfig    clang-19
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261217    clang-24
um           randconfig-2000-20261218    clang-22
um           randconfig-2001-20261217    clang-24
um           randconfig-2001-20261218    clang-22
um           randconfig-2002-20261217    gcc-14
um           randconfig-2002-20261218    clang-17
um           randconfig-2003-20261217    gcc-14
um           randconfig-2003-20261218    clang-17
um           randconfig-2200-20261217    gcc-14     smatch
um           randconfig-2200-20261218    clang-17   smatch
um          randconfig-r2100-20261218    gcc-14     cocci
um          randconfig-r2102-20261217    clang-17   cocci
um          randconfig-r2102-20261218    gcc-13.5.0 cocci
um          randconfig-r2107-20261218    clang-24   cocci
um          randconfig-r2110-20261217    gcc-8.5.0  cocci
um          randconfig-r2111-20261218    gcc-11.5.0 cocci
um          randconfig-r2304-20261218    gcc-10.5.0 sparse
um                   x86_64_defconfig    gcc-14
x86_64                    allnoconfig    clang-19
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261217    clang-23
x86_64       randconfig-2000-20261218    clang-23
x86_64       randconfig-2001-20261217    clang-23
x86_64       randconfig-2001-20261218    clang-23
x86_64       randconfig-2002-20261217    clang-23
x86_64       randconfig-2002-20261218    clang-23
x86_64       randconfig-2003-20261217    clang-23
x86_64       randconfig-2003-20261218    clang-23
x86_64       randconfig-2004-20261217    clang-23
x86_64       randconfig-2004-20261218    clang-23
x86_64       randconfig-2005-20261217    clang-23
x86_64       randconfig-2005-20261218    clang-23
x86_64       randconfig-2006-20261217    gcc-14
x86_64       randconfig-2006-20261218    gcc-14
x86_64       randconfig-2007-20261217    gcc-14
x86_64       randconfig-2007-20261218    gcc-14
x86_64       randconfig-2008-20261217    gcc-14
x86_64       randconfig-2008-20261218    gcc-14
x86_64       randconfig-2009-20261217    gcc-14
x86_64       randconfig-2009-20261218    gcc-14
x86_64       randconfig-2010-20261217    gcc-14
x86_64       randconfig-2010-20261218    gcc-14
x86_64       randconfig-2011-20261217    gcc-14
x86_64       randconfig-2011-20261218    gcc-14
x86_64       randconfig-2100-20261217    gcc-12     cocci
x86_64       randconfig-2100-20261218    clang-23   cocci
x86_64       randconfig-2101-20261217    gcc-12     cocci
x86_64       randconfig-2101-20261218    clang-23   cocci
x86_64       randconfig-2102-20261217    gcc-12     cocci
x86_64       randconfig-2102-20261218    clang-23   cocci
x86_64       randconfig-2103-20261217    gcc-12     cocci
x86_64       randconfig-2103-20261218    clang-23   cocci
x86_64       randconfig-2104-20261217    gcc-12     cocci
x86_64       randconfig-2104-20261218    clang-23   cocci
x86_64       randconfig-2105-20261217    gcc-12     cocci
x86_64       randconfig-2105-20261218    clang-23   cocci
x86_64       randconfig-2200-20261217    clang-23   smatch
x86_64       randconfig-2200-20261218    clang-23   smatch
x86_64       randconfig-2300-20261217    gcc-14     sparse
x86_64       randconfig-2300-20261218    clang-23   sparse
x86_64       randconfig-2301-20261217    gcc-14     sparse
x86_64       randconfig-2301-20261218    clang-23   sparse
x86_64       randconfig-2302-20261217    gcc-14     sparse
x86_64       randconfig-2302-20261218    clang-23   sparse
x86_64      randconfig-r2103-20261218    gcc-14     cocci
x86_64      randconfig-r2105-20261218    clang-17   cocci
x86_64      randconfig-r2105-20261218    gcc-14     cocci
x86_64      randconfig-r2107-20261218    clang-24   cocci
x86_64      randconfig-r2108-20261217    gcc-14.4.0 cocci
x86_64      randconfig-r2300-20261218    gcc-14     sparse
x86_64      randconfig-r2304-20261218    gcc-14     sparse
x86_64      randconfig-r2305-20261218    gcc-14     sparse
x86_64      randconfig-r2311-20261217    gcc-12.5.0 sparse
x86_64                       rhel-9.4    clang-23
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    clang-23
x86_64            rhel-9.4-kselftests    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa                    allnoconfig    clang-19
xtensa          audio_kc705_defconfig    clang-19
xtensa        generic_kc705_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261217    gcc-13.5.0
xtensa       randconfig-2000-20261218    gcc-16.2.0
xtensa       randconfig-2001-20261217    gcc-13.5.0
xtensa       randconfig-2001-20261218    gcc-16.2.0
xtensa       randconfig-2002-20261217    gcc-14
xtensa       randconfig-2002-20261218    clang-17
xtensa       randconfig-2003-20261217    gcc-14
xtensa       randconfig-2003-20261218    clang-17
xtensa       randconfig-2200-20261217    gcc-13.5.0 smatch
xtensa       randconfig-2200-20261218    gcc-8.5.0  smatch
xtensa      randconfig-r2103-20261218    gcc-13.5.0 cocci
xtensa      randconfig-r2104-20261218    gcc-13.5.0 cocci
xtensa      randconfig-r2111-20261218    gcc-8.5.0  cocci
xtensa            smp_lx200_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
