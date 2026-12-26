Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798303414;
	b=jraJVLqZCQmi1s91xB3C3rLo6+u4/gGgoqpzUN0xd+IPCz9rBTFseT/zpqP8YfKKecSP
	 whHxrZuFKVIKgwRRpFCbngjKauWTpgOL906clWoYgfPBzUa6RMfiNBElchDzlKxV4gPuv
	 cs8S5qbjt9Nve9htwRmD6VVvEkO8S9/defEDRRpeMY8QInU9yjAgMeimQFZ2tfSBftLpl
	 wD9QISsKtrlvfr4R7F7nZ+EeHVgGl9inV+F8kg1hlWSniFNgf5fiFZ1B51oNeHs3Lz1cH
	 U3fTrjAQ1/9BZB4lcX0z7mt3hulHpEkCIkIkWOF+BtijnzMy1hudc8KD8u2m3rizE7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798303414;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=7SmcdwQHmTSd3HbxukBXS4tb77d4pHxSYg/Et2FgToE=;
	b=u8UaUNP0Hrh1dcjG4R4s29n/4e2ryhOhDVpBMAymDFduW80sEtOTVskhh0/8FI0WI26a
	 PAijg6Cso8hrw/VL5LRvVZkgQX1XRtmNW33FNhu/8SoVC5tr8M6YSrasWwYtFzpU33xGF
	 fjz2y9L4NeACwJ6AtS00v96XHIoAWQccLYaG48IOW7L6YrCROQhhKKFtA0uBz4HnZZQWs
	 ZirSyBOXfZhjW2zT+mVNCk/YaVYQllA+hiEXlfEuiLkWjcGg9fa7z6dnXJC+0PsNoWgpy
	 K5xJ2JFmY2l+5y88i611JdAY74yh5AuVmHnP19+xRqBI6gi6nukr6sJPOKX0vqdHYxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DYfoSmj5;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F0E606A31F
	for <linux-pci@vger.kernel.org>; Sat, 26 Dec 2026 16:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18F0E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DYfoSmj5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798303414; x=1829839414;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=7SmcdwQHmTSd3HbxukBXS4tb77d4pHxSYg/Et2FgToE=;
  b=DYfoSmj56DP/b4j610G9yhQAv4M1EGUUT3rxRFod2R39/LAp8qEnaXZT
   xq7apgfSslX8nxIdw4ncdTgAWQ9MqMfqhqXujBLwBQ80TY4PQHZsLGiK1
   OVbqOF3ggd5+pRbRs9T5n1N0uiNsSdwmkL/3Zc4ylbZ9SF/j6Oh07DG8Q
   evghVMCR7698xv4m17T7afJNPuluWUGJ+LLcc0PSG5wIkKiK6pkEkQ8DQ
   meAqSzCclTh4/fBaw5aYSkqEZ1P5oP59UXC/w0+HxqJ3boTVIdz5SPllB
   5RYVaTZNPMYzSCNZv5e0fKQU9aJRmNhU0wL7ZhzUkfvsq2SiRERWIoet3
   g==;
X-CSE-ConnectionGUID: EF0XoG/bTgSN1jO+EMQ2vQ==
X-CSE-MsgGUID: b5jTi/OzQ4CwB90nJTdZ2w==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="7450715"
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="7450715"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 08:43:33 -0800
X-CSE-ConnectionGUID: NgUNWc0GSyK/WAvddYMpwA==
X-CSE-MsgGUID: hKForjElQfy4/6IophmH0A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="19987522"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 26 Dec 2026 08:43:26 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhUrb-0000000030x-1lYK;
	Sat, 26 Dec 2026 16:43:23 +0000
Date: Sat, 26 Dec 2026 17:42:59 +0100
From: kernel test robot <lkp@intel.com>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>,
	linux-pci@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, Sourabh Jain <sourabhjain@linux.ibm.com>,
	Oliver O'Halloran <oohall@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Bjorn Helgaas <helgaas@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Niklas Schnelle <schnelle@linux.ibm.com>,
	Gerd Bayer <gbayer@linux.ibm.com>,
	Alex Williamson <alex@shazbot.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Linux Memory Management List <linux-mm@kvack.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Kevin Tian <kevin.tian@intel.com>, Simon Song <xinmengs@nvidia.com>,
	Manish Honap <mhonap@nvidia.com>
Subject: Re: [PATCH v3 9/9] PCI: KUnit: Test IOMMU-aware slot and bus resets
Message-ID: <20261226173733.K9FjSZby-lkp@intel.com>
References: <20261223074336.1022834-10-jiangtianfeng@linux.alibaba.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223074336.1022834-10-jiangtianfeng@linux.alibaba.com>

Hi Jiangtian,

kernel test robot noticed the following build errors:

[auto build test ERROR on c912c0c963de8cfd561de2f7711a06eb3a623f6c]

url:    https://github.com/intel-lab-lkp/linux/commits/Jiangtian-Feng/IOMMU-Add-safe-group-handling-for-PCI-resets/20261223-154327
base:   c912c0c963de8cfd561de2f7711a06eb3a623f6c
patch link:    https://lore.kernel.org/r/20261223074336.1022834-10-jiangtianfeng%40linux.alibaba.com
patch subject: [PATCH v3 9/9] PCI: KUnit: Test IOMMU-aware slot and bus resets
config: parisc-randconfig-r2109-20261226 (https://download.01.org/0day-ci/archive/20261226/20261226173733.K9FjSZby-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261226/20261226173733.K9FjSZby-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261226173733.K9FjSZby-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/linux/cleanup.h:5,
                    from include/linux/acpi.h:11,
                    from drivers/pci/pci.c:11:
   drivers/pci/pci_kunit_test.c: In function 'reset_test_reentrant_lock':
>> drivers/pci/pci_kunit_test.c:415:70: error: 'LOCK_STATE_HELD' undeclared (first use in this function); did you mean 'CT_STATE_END'?
     KUNIT_EXPECT_TRUE(test, lockdep_is_held(&pci_rescan_remove_lock) == LOCK_STATE_HELD);
                                                                         ^~~~~~~~~~~~~~~
   include/linux/compiler.h:57:52: note: in definition of macro '__trace_if_var'
    #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
                                                       ^~~~
   include/kunit/test.h:787:2: note: in expansion of macro 'if'
     if (likely(!!(condition_) == !!expected_true_))          \
     ^~
   include/linux/compiler.h:44:22: note: in expansion of macro '__branch_check__'
    #  define likely(x) (__branch_check__(x, 1, __builtin_constant_p(x)))
                         ^~~~~~~~~~~~~~~~
   include/kunit/test.h:787:6: note: in expansion of macro 'likely'
     if (likely(!!(condition_) == !!expected_true_))          \
         ^~~~~~
   include/kunit/test.h:801:2: note: in expansion of macro 'KUNIT_UNARY_ASSERTION'
     KUNIT_UNARY_ASSERTION(test,            \
     ^~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:997:2: note: in expansion of macro 'KUNIT_TRUE_MSG_ASSERTION'
     KUNIT_TRUE_MSG_ASSERTION(test,            \
     ^~~~~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:994:2: note: in expansion of macro 'KUNIT_EXPECT_TRUE_MSG'
     KUNIT_EXPECT_TRUE_MSG(test, condition, NULL)
     ^~~~~~~~~~~~~~~~~~~~~
   drivers/pci/pci_kunit_test.c:415:2: note: in expansion of macro 'KUNIT_EXPECT_TRUE'
     KUNIT_EXPECT_TRUE(test, lockdep_is_held(&pci_rescan_remove_lock) == LOCK_STATE_HELD);
     ^~~~~~~~~~~~~~~~~
   drivers/pci/pci_kunit_test.c:415:70: note: each undeclared identifier is reported only once for each function it appears in
     KUNIT_EXPECT_TRUE(test, lockdep_is_held(&pci_rescan_remove_lock) == LOCK_STATE_HELD);
                                                                         ^~~~~~~~~~~~~~~
   include/linux/compiler.h:57:52: note: in definition of macro '__trace_if_var'
    #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
                                                       ^~~~
   include/kunit/test.h:787:2: note: in expansion of macro 'if'
     if (likely(!!(condition_) == !!expected_true_))          \
     ^~
   include/linux/compiler.h:44:22: note: in expansion of macro '__branch_check__'
    #  define likely(x) (__branch_check__(x, 1, __builtin_constant_p(x)))
                         ^~~~~~~~~~~~~~~~
   include/kunit/test.h:787:6: note: in expansion of macro 'likely'
     if (likely(!!(condition_) == !!expected_true_))          \
         ^~~~~~
   include/kunit/test.h:801:2: note: in expansion of macro 'KUNIT_UNARY_ASSERTION'
     KUNIT_UNARY_ASSERTION(test,            \
     ^~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:997:2: note: in expansion of macro 'KUNIT_TRUE_MSG_ASSERTION'
     KUNIT_TRUE_MSG_ASSERTION(test,            \
     ^~~~~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:994:2: note: in expansion of macro 'KUNIT_EXPECT_TRUE_MSG'
     KUNIT_EXPECT_TRUE_MSG(test, condition, NULL)
     ^~~~~~~~~~~~~~~~~~~~~
   drivers/pci/pci_kunit_test.c:415:2: note: in expansion of macro 'KUNIT_EXPECT_TRUE'
     KUNIT_EXPECT_TRUE(test, lockdep_is_held(&pci_rescan_remove_lock) == LOCK_STATE_HELD);
     ^~~~~~~~~~~~~~~~~
   drivers/pci/pci_kunit_test.c: In function 'reset_test_public_slot_prepare_failure':
   drivers/pci/pci_kunit_test.c:443:60: error: 'LOCK_STATE_HELD' undeclared (first use in this function); did you mean 'CT_STATE_END'?
     KUNIT_EXPECT_FALSE(test, lockdep_is_held(&pci_bus_sem) == LOCK_STATE_HELD);
                                                               ^~~~~~~~~~~~~~~
   include/linux/compiler.h:57:52: note: in definition of macro '__trace_if_var'
    #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
                                                       ^~~~
   include/kunit/test.h:787:2: note: in expansion of macro 'if'
     if (likely(!!(condition_) == !!expected_true_))          \
     ^~
   include/linux/compiler.h:44:22: note: in expansion of macro '__branch_check__'
    #  define likely(x) (__branch_check__(x, 1, __builtin_constant_p(x)))
                         ^~~~~~~~~~~~~~~~
   include/kunit/test.h:787:6: note: in expansion of macro 'likely'
     if (likely(!!(condition_) == !!expected_true_))          \
         ^~~~~~
   include/kunit/test.h:809:2: note: in expansion of macro 'KUNIT_UNARY_ASSERTION'
     KUNIT_UNARY_ASSERTION(test,            \
     ^~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:1016:2: note: in expansion of macro 'KUNIT_FALSE_MSG_ASSERTION'
     KUNIT_FALSE_MSG_ASSERTION(test,            \
     ^~~~~~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:1013:2: note: in expansion of macro 'KUNIT_EXPECT_FALSE_MSG'
     KUNIT_EXPECT_FALSE_MSG(test, condition, NULL)
     ^~~~~~~~~~~~~~~~~~~~~~
   drivers/pci/pci_kunit_test.c:443:2: note: in expansion of macro 'KUNIT_EXPECT_FALSE'
     KUNIT_EXPECT_FALSE(test, lockdep_is_held(&pci_bus_sem) == LOCK_STATE_HELD);
     ^~~~~~~~~~~~~~~~~~
   drivers/pci/pci_kunit_test.c: In function 'reset_test_public_bus_entry':
   drivers/pci/pci_kunit_test.c:497:60: error: 'LOCK_STATE_HELD' undeclared (first use in this function); did you mean 'CT_STATE_END'?
     KUNIT_EXPECT_FALSE(test, lockdep_is_held(&pci_bus_sem) == LOCK_STATE_HELD);
                                                               ^~~~~~~~~~~~~~~
   include/linux/compiler.h:57:52: note: in definition of macro '__trace_if_var'
    #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
                                                       ^~~~
   include/kunit/test.h:787:2: note: in expansion of macro 'if'
     if (likely(!!(condition_) == !!expected_true_))          \
     ^~
   include/linux/compiler.h:44:22: note: in expansion of macro '__branch_check__'
    #  define likely(x) (__branch_check__(x, 1, __builtin_constant_p(x)))
                         ^~~~~~~~~~~~~~~~
   include/kunit/test.h:787:6: note: in expansion of macro 'likely'
     if (likely(!!(condition_) == !!expected_true_))          \
         ^~~~~~
   include/kunit/test.h:809:2: note: in expansion of macro 'KUNIT_UNARY_ASSERTION'
     KUNIT_UNARY_ASSERTION(test,            \
     ^~~~~~~~~~~~~~~~~~~~~


vim +415 drivers/pci/pci_kunit_test.c

   390	
   391	static void reset_test_reentrant_lock(struct kunit *test)
   392	{
   393		static const u16 expected[] = {
   394			RESET_EVENT('S', 0), RESET_EVENT('S', 2),
   395			RESET_EVENT('S', 4), RESET_EVENT('S', 5),
   396			RESET_EVENT('S', 3),
   397			RESET_EVENT('P', 0), RESET_EVENT('P', 2),
   398			RESET_EVENT('P', 4), RESET_EVENT('P', 5),
   399			RESET_EVENT('P', 3), RESET_EVENT('H', 0),
   400			RESET_EVENT('I', 0), RESET_EVENT('R', 0),
   401			RESET_EVENT('I', 2), RESET_EVENT('R', 2),
   402			RESET_EVENT('I', 4), RESET_EVENT('R', 4),
   403			RESET_EVENT('I', 5), RESET_EVENT('R', 5),
   404			RESET_EVENT('I', 3), RESET_EVENT('R', 3),
   405			RESET_EVENT('C', 0), RESET_EVENT('C', 2),
   406			RESET_EVENT('C', 4), RESET_EVENT('C', 5),
   407			RESET_EVENT('C', 3),
   408		};
   409		struct reset_test_fixture *fx = test->priv;
   410		int rc;
   411	
   412		reset_test_activate_stubs(test);
   413		fx->recovery_remaining = 5;
   414		pci_lock_rescan_remove();
 > 415		KUNIT_EXPECT_TRUE(test, lockdep_is_held(&pci_rescan_remove_lock) == LOCK_STATE_HELD);
   416		rc = pci_reset_bus(&fx->dev[0]);
   417		KUNIT_EXPECT_EQ(test, rc, 0);
   418		KUNIT_EXPECT_EQ(test, fx->hotplug_probes, 2);
   419		KUNIT_EXPECT_EQ(test, fx->physical_resets, 1);
   420		KUNIT_EXPECT_EQ(test, fx->recovery_remaining, 0);
   421		KUNIT_EXPECT_EQ(test, fx->callback_failures, 0);
   422		KUNIT_EXPECT_TRUE(test, lockdep_is_held(&pci_rescan_remove_lock) == LOCK_STATE_HELD);
   423		reset_test_expect_events(test, expected, ARRAY_SIZE(expected));
   424		pci_unlock_rescan_remove();
   425		reset_test_deactivate_stubs(test);
   426	}
   427	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
