Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683408;
	b=Uss0AcnddeC86QOFaClwrM3kwwT67fRhO/L4v8++KHXdnc4X0EVkNv/tG4A3vzHbzbTr
	 nxKQK4j+Q/udaUvrku0+Cwpa4mCvw/EiUDmyerRGT2zje4us7tolj9fHGyN4SpJNVoGyF
	 uIZpqedlhO6t8Dh31sqDMqmIxgJNSf08g7yFnCDYRI9qpYCfnAfSh0pV2id9GyX/vQjca
	 DCorIUsizOXUrIWg8CJ1x9XmJH4i6IbTV99HgLmqgW1m1CKPxqnl7aGMjkBejY/t62znn
	 d9OoG8j8KZ2jBCP2J8k2IKw/lkun7pw+lzVg3LdS7zAjF0FqPfPgxUMvDFU3/ORRBPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683408;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=BNRn133cEneL9vhH9GKwBoHTHcCPB9Qg3M3ll3ppmq8=;
	b=IbV1U9tRVXIS8y1UKFqsIVPaQ1hUHQlgR2klJUUh20jVbHv1QYBcTvm5mWL/8ByuLLQG
	 qA8WL45xvNn9f9XC8gBFsKaHp1JpV/lkYmQuteEbG9Wm6AXOPJ1uSo+LV37wqcdh8PvhH
	 qvAS7qNC6HU4+dpZNNXh6AjxB9EZ5qtdp4ZQIUvdvGa0ETGG+4VCF0UGm1bOxeyAlyawF
	 e71b9QF1pwQ3jN9+xD2v86YgOxlVfrStNLtv0qKUw1VfYHZEyTAC/XW2yZgfqsPew1u6T
	 TiLAEttn3DEocceBopq/YXNUc8WS1ZoWKG6PbyU1Ev/iPrluymwvYvBn7YlHpfUluXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IIRgg5xB;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE96606A685;
	Thu, 31 Dec 2026 02:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCE96606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IIRgg5xB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798683408; x=1830219408;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=BNRn133cEneL9vhH9GKwBoHTHcCPB9Qg3M3ll3ppmq8=;
  b=IIRgg5xBff9+iEjS/C4zn7iAS0IgOtfXd5h3lk7XZL/9qkj1Wm5YxKi8
   /+rxtPhzzsIfre0yvEhUqfvrqT1hVsIOnHPgFd5vx2KIn0hKWk/ePfg/C
   jPetOQ3AEeWDrN2MeesgHJUKUW/Dwj0fn7NkjeEf6eeyei6lI48oSWKOC
   wsFntbTel/15Wxt7q/NHa0M1SW6ba5GM4S4Qb/9W6ccQU71Ft64DXrwsU
   1c1/uUFRwdz9gbE8Z2CYCdA2cdlVHjyMWXSYxZIs6zERN2+DDU3s0bL8I
   iyHBudJ0B0swtzcU0fn/eEW6TqrdrT7wZwSejuhT6AMXyEmCeHFS41YWm
   w==;
X-CSE-ConnectionGUID: lkwUfhRrSkaUYoEY7WqlYQ==
X-CSE-MsgGUID: NB7HngXRQ5mz8iBXxoFuBg==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7475862"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7475862"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 18:16:48 -0800
X-CSE-ConnectionGUID: 5HsHlI5XT2+PEwbFlDagew==
X-CSE-MsgGUID: 90iw2puPRjajq4BSWLSl2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20865742"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 30 Dec 2026 18:16:45 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj5id-000000000DH-0hdz;
	Thu, 31 Dec 2026 02:16:43 +0000
Date: Thu, 31 Dec 2026 03:15:50 +0100
From: kernel test robot <lkp@intel.com>
To: Olliver Schinagl <oliver+list@schinagl.nl>,
	Olliver Schinagl <oliver@schinagl.nl>,
	Bjorn Helgaas <helgaas@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev,
	Oliver Schinagl <oliver+list@schinagl.nl>,
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
	sashiko-bot@kernel.org,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Subject: Re: [PATCH v2] PCI/PM: Restore bridge bus numbers before platform
 power-up
Message-ID: <20261231030818.sDPsvmjh-lkp@intel.com>
References: <20261230114054.18269-1-oliver+list@schinagl.nl>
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
In-Reply-To: <20261230114054.18269-1-oliver+list@schinagl.nl>

Hi Olliver,

kernel test robot noticed the following build warnings:

[auto build test WARNING on pci/next]
[also build test WARNING on pci/for-linus linus/master v7.4 next-20261229]
[cannot apply to linux-review/Oliver-Schinagl/PCI-PM-Restore-bridge-bus-numbers-before-platform-power-up/20261220-151806]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Olliver-Schinagl/PCI-PM-Restore-bridge-bus-numbers-before-platform-power-up/20261230-124054
base:   https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git next
patch link:    https://lore.kernel.org/r/20261230114054.18269-1-oliver%2Blist%40schinagl.nl
patch subject: [PATCH v2] PCI/PM: Restore bridge bus numbers before platform power-up
config: xtensa-randconfig-2200-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231030818.sDPsvmjh-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231030818.sDPsvmjh-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231030818.sDPsvmjh-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/pci/pci-driver.c:621:13: warning: 'pci_pm_restore_busnrs' defined but not used [-Wunused-function]
    static void pci_pm_restore_busnrs(struct pci_dev *pci_dev)
                ^~~~~~~~~~~~~~~~~~~~~


vim +/pci_pm_restore_busnrs +621 drivers/pci/pci-driver.c

   616	
   617	/*
   618	 * Firmware power-up methods may access devices below a bridge, which they
   619	 * find through its bus numbers, so put those back before powering it up.
   620	 */
 > 621	static void pci_pm_restore_busnrs(struct pci_dev *pci_dev)
   622	{
   623		u32 saved, val;
   624	
   625		if (pci_dev->hdr_type != PCI_HEADER_TYPE_BRIDGE || !pci_dev->state_saved)
   626			return;
   627	
   628		/* No power yet, pci_restore_state() restores it after power-up */
   629		if (pci_dev->current_state == PCI_D3cold)
   630			return;
   631	
   632		saved = pci_dev->saved_config_space[PCI_PRIMARY_BUS / 4];
   633		pci_read_config_dword(pci_dev, PCI_PRIMARY_BUS, &val);
   634		if (val != saved && !PCI_POSSIBLE_ERROR(val))
   635			pci_write_config_dword(pci_dev, PCI_PRIMARY_BUS, saved);
   636	}
   637	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
