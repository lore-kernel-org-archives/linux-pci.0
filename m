Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798059401;
	b=f6VggqY/NaNg8E4JGsgLN3ys/xbiPknzt5/H0cJZP/5QYfYDQkQrnap/e6Xp+owGqcwk
	 INl5mUIBw9yotFD+W9WkNdJ+XnzQ7/P0cEVSYhl+WZS/h5YWAQyJzyXx5yA4A0ThCgP3k
	 QZWVPyv2P/Qba3h5saQJAhzFBeplNeXOfEoHfOEepQulOMXo4+9IKChfGcdTAhiY0G1wQ
	 AUoCUiTfaFwx05KecjUPfPawSGBLI37NzNB/rftE19wVB4UzBwGOh8HhSu1hqad4Huzyv
	 fnWgs4X9HJ4PkZLRXcoxTUP1ad3Bf3Zm5dUVHsmCW3nCkGTWtdCjusEbAj+Lvi20v8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798059401;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=R/cd6aZmWrCYtrFai5gX/pAV42zZY5nwYoxGfZLvwNM=;
	b=0igUVob7QoXZpJqonmkL4JVn0FBsXO1YNnIA6voOY77KmfpfP9BDFlOApKy4OjIMS4qs
	 Dz3FGIKrRoqS/DfRIwkoqQaYX7LH2IB5z2xjcaiYERlJl61zsDtqSymIv461ymu9a03RE
	 WSCC6atHGOEZwugnNC1Uauo1zudNReG2OTq7xQTCwa6zh70NGj1SBP4pM5yZ7gTO5VZeX
	 PHUitCyWryGBXKR1FzheXI53I3uGR2qDXaYUuHaiqrmK0oh262xVxsJDEz86W8nlg8Cf8
	 VFPPhF4iJQyOFi8hsfdsPTHyvsSw+eVgoadxnsx7D+Fqh4QDaixJoDCQnhvifxSGc2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Toc+UB+n;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1164606A31A
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 20:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1164606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Toc+UB+n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798059399; x=1829595399;
  h=date:from:to:cc:subject:message-id;
  bh=R/cd6aZmWrCYtrFai5gX/pAV42zZY5nwYoxGfZLvwNM=;
  b=Toc+UB+n+dw6tzt19ERedAv4uaRDln+fkUWLRs7F2S+O0Nkau3UUuu/y
   /XQDgkUsAeDmjg41okG0YOk/SGJbsItajuWQ10njE7RYSVKk1hDsqOO4U
   Wy3YAzqKwRc5dLlaUVzvc4D7mGLmyMjHHqK/5/R21jOmERrvYZSqbrCP+
   4oK9CQIe/hWedXPbH8KoWl/hlutFFEmvjAzuzwdtHK7qfWJHiz07JqKAr
   wDMdWe07wJBS49ss5Xl0rDQwHgiEl8D4DvchR8Cvj7l7yDMR5bufqlgGg
   w9kYZL40yOY6bkLltMBgFqauMmfI106scw4gtVp/WnFzIaz9LbrvsY/WX
   A==;
X-CSE-ConnectionGUID: I/RIshdwRbGzcBrmcSZrHw==
X-CSE-MsgGUID: VbZigtVOQ/ar5e/h2fJRUw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7096636"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7096636"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 12:56:39 -0800
X-CSE-ConnectionGUID: G9g6CHFPS/WbynCDHuL+7Q==
X-CSE-MsgGUID: A12Mj0MnT7qCRniVaKDyaw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19252702"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 23 Dec 2026 12:56:38 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgTNz-000000001T5-31Sv;
	Wed, 23 Dec 2026 20:56:35 +0000
Date: Wed, 23 Dec 2026 21:55:35 +0100
From: kernel test robot <lkp@intel.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-pci@vger.kernel.org
Subject: [pci:next 29/46] WARNING: modpost: vmlinux: section mismatch
 in reference: npcm_peci_xfer+0x23c (section: .text) -> hctr2_module_exit
 (section: .exit.text)
Message-ID: <20261223214918.kclEFsfy-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git next
head:   6844a2287939464f7461826294578fe1e55c1259
commit: e3426bba2f31a29cc34e651002d4d56446e7b20b [29/46] Merge branch 'pci/controller/dwc-qcom'
config: loongarch-randconfig-2003-20261223 (https://download.01.org/0day-ci/archive/20261223/20261223214918.kclEFsfy-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223214918.kclEFsfy-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223214918.kclEFsfy-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

WARNING: modpost: vmlinux: section mismatch in reference: scmi_pinctrl_get_function_info+0x90 (section: .text) -> .Lpcadd_hi328 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_pinctrl_get_function_info+0xc8 (section: .text) -> .Lpcadd_hi323 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_pinctrl_get_function_info+0xcc (section: .text) -> .Lpcadd_hi329 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_pinctrl_get_function_info+0xdc (section: .text) -> .Lpcadd_hi325 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_pinctrl_get_function_info+0x110 (section: .text) -> .Lpcadd_hi306 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_pinctrl_get_function_info+0x114 (section: .text) -> .Lpcadd_hi330 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_pinctrl_get_function_info+0x158 (section: .text) -> .Lpcadd_hi325 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_pinctrl_get_function_info+0x15c (section: .text) -> .Lpcadd_hi331 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_pinctrl_protocol_init+0x28 (section: .text) -> .Lpcadd_hi333 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_pinctrl_protocol_init+0x4c (section: .text) -> .Lpcadd_hi334 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_pinctrl_protocol_init+0x54 (section: .text) -> .Lpcadd_hi335 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_pinctrl_protocol_init+0x58 (section: .text) -> .Lpcadd_hi336 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_pinctrl_protocol_init+0x98 (section: .text) -> proc_vmalloc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: timrotv1_get_cycles+0x8 (section: .text) -> .Lpcadd_hi74 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: timrotv1_set_next_event+0x8 (section: .text) -> .Lpcadd_hi74 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: timrotv1_set_next_event+0xc (section: .text) -> .Lpcadd_hi75 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: timrotv2_set_next_event+0x8 (section: .text) -> .Lpcadd_hi74 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: timrotv2_set_next_event+0xc (section: .text) -> .Lpcadd_hi76 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mxs_read_sched_clock_v2+0x0 (section: .text) -> .Lpcadd_hi74 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mxs_read_sched_clock_v2+0x4 (section: .text) -> .Lpcadd_hi77 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mxs_irq_clear+0x8 (section: .text) -> .Lpcadd_hi74 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mxs_irq_clear+0xc (section: .text) -> .Lpcadd_hi78 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mxs_irq_clear+0x5c (section: .text) -> .Lpcadd_hi79 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mxs_irq_clear+0x64 (section: .text) -> .Lpcadd_hi80 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mxs_irq_clear+0x68 (section: .text) -> .Lpcadd_hi81 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mxs_irq_clear+0x6c (section: .text) -> .Lpcadd_hi82 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mxs_irq_clear+0x70 (section: .text) -> .Lpcadd_hi83 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mxs_irq_clear+0x7c (section: .text) -> .Lpcadd_hi80 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mxs_irq_clear+0x80 (section: .text) -> .Lpcadd_hi84 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mxs_shutdown+0xc (section: .text) -> .Lpcadd_hi85 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mxs_shutdown+0x10 (section: .text) -> .Lpcadd_hi86 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mxs_set_oneshot+0x18 (section: .text) -> .Lpcadd_hi87 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mxs_set_oneshot+0x1c (section: .text) -> .Lpcadd_hi88 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mxs_set_oneshot+0x28 (section: .text) -> .Lpcadd_hi74 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mxs_set_oneshot+0x4c (section: .text) -> .Lpcadd_hi74 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mxs_set_oneshot+0x50 (section: .text) -> .Lpcadd_hi89 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mxs_timer_interrupt+0x10 (section: .text) -> .Lpcadd_hi74 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mxs_timer_interrupt+0x14 (section: .text) -> .Lpcadd_hi90 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: comedi_pcmcia_enable+0x2c (section: .text) -> .LBI5839 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: comedi_pcmcia_enable+0x30 (section: .text) -> .LBB5846 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cec_pci_attach+0x12c (section: .text) -> .Lpcadd_hi25 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cec_pci_attach+0x168 (section: .text) -> .Lpcadd_hi25 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pcc_mbox_probe+0x7e0 (section: .text) -> dquot_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rpmsg_ctrldev_remove+0x30 (section: .text) -> .LBB170 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rpmsg_ctrldev_probe+0x1b8 (section: .text) -> .LBB196 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lpc32xx_adc_probe+0x110 (section: .text) -> exit_vfat_fs (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: __stm32_dfsdm_read_info_raw+0x44 (section: .text) -> pkcs7_key_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: stm32_dfsdm_postenable+0x60 (section: .text) -> pkcs7_key_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ags02ma_probe+0x100 (section: .text) -> init_ntfs_fs (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ad5064_write_dac_powerdown+0x2c (section: .text) -> .LVL610 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_command+0x74 (section: .text) -> .Lpcadd_hi35 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_command+0xa4 (section: .text) -> .Lpcadd_hi36 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_command+0xbc (section: .text) -> .Lpcadd_hi37 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_command+0xc0 (section: .text) -> .Lpcadd_hi38 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_command+0x134 (section: .text) -> .Lpcadd_hi39 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_command+0x138 (section: .text) -> .Lpcadd_hi40 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_command+0x150 (section: .text) -> .Lpcadd_hi41 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_command+0x17c (section: .text) -> .Lpcadd_hi42 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_command+0x180 (section: .text) -> .Lpcadd_hi43 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_command+0x1b0 (section: .text) -> .Lpcadd_hi44 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_command+0x1b4 (section: .text) -> .Lpcadd_hi45 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_command+0x1e8 (section: .text) -> .Lpcadd_hi46 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_command+0x1ec (section: .text) -> .Lpcadd_hi47 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_command+0x214 (section: .text) -> .Lpcadd_hi48 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_command+0x218 (section: .text) -> .Lpcadd_hi49 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_command+0x234 (section: .text) -> .Lpcadd_hi50 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_command+0x238 (section: .text) -> .Lpcadd_hi51 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_command+0x244 (section: .text) -> .Lpcadd_hi52 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_command+0x248 (section: .text) -> .Lpcadd_hi53 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_set_chlist+0x58 (section: .text) -> .Lpcadd_hi54 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_set_chlist+0x5c (section: .text) -> .Lpcadd_hi55 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_write_raw+0x88 (section: .text) -> .Lpcadd_hi56 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_write_raw+0xf4 (section: .text) -> .Lpcadd_hi56 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_write_raw+0xf8 (section: .text) -> .Lpcadd_hi57 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_probe+0x84 (section: .text) -> .Lpcadd_hi56 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_probe+0x88 (section: .text) -> .LPFE5341 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_probe+0xec (section: .text) -> exit_gfs2_fs (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_probe+0xf0 (section: .text) -> .Lpcadd_hi59 (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_probe+0x110 (section: .text) -> .Lpcadd_hi60 (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_probe+0x114 (section: .text) -> .Lpcadd_hi61 (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_probe+0x16c (section: .text) -> .Lpcadd_hi8 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_probe+0x17c (section: .text) -> .Lpcadd_hi56 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_probe+0x180 (section: .text) -> .Lpcadd_hi62 (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_probe+0x18c (section: .text) -> .Lpcadd_hi63 (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_probe+0x1d0 (section: .text) -> .Lpcadd_hi64 (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_probe+0x1d4 (section: .text) -> .Lpcadd_hi65 (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_probe+0x1ec (section: .text) -> .Lpcadd_hi56 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_probe+0x1f0 (section: .text) -> efivarfs_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_probe+0x208 (section: .text) -> .Lpcadd_hi67 (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_probe+0x20c (section: .text) -> .Lpcadd_hi68 (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_probe+0x21c (section: .text) -> .Lpcadd_hi69 (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_probe+0x270 (section: .text) -> .Lpcadd_hi70 (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_probe+0x274 (section: .text) -> .Lpcadd_hi71 (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_probe+0x2bc (section: .text) -> .Lpcadd_hi72 (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_trigger_handler+0x15c (section: .text) -> .Lpcadd_hi70 (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: counter_chrdev_add+0x38 (section: .text) -> rmd160_mod_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: counter_chrdev_add+0x3c (section: .text) -> rmd160_mod_fini (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: counter_chrdev_add+0x74 (section: .text) -> rmd160_mod_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: counter_chrdev_add+0x7c (section: .text) -> rmd160_mod_fini (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: npcm_peci_xfer+0x230 (section: .text) -> crypto_ccm_module_exit (section: .exit.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: npcm_peci_xfer+0x23c (section: .text) -> hctr2_module_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: npcm_peci_xfer+0x288 (section: .text) -> crypto_xctr_module_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: npcm_peci_xfer+0x290 (section: .text) -> crypto_aegis128_module_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nmi_cpu_backtrace+0x40 (section: .text) -> xxhash_mod_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nmi_cpu_backtrace+0x68 (section: .text) -> xxhash_mod_fini (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: __xas_nomem+0x174 (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: __xas_nomem+0x1b0 (section: .text) -> deadline_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: xa_load+0x8 (section: .text) -> essiv_module_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xa_load+0x6c (section: .text) -> ecrdsa_mod_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mq_deadline+0x58 (section: .data) -> __setup_str_ca_keys_setup (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: iosched_bfq_mq+0x58 (section: .data) -> __setup_str_ca_keys_setup (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: stm32f429_pinctrl_driver+0x0 (section: .data) -> pkcs8_key_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: stm32f746_pinctrl_driver+0x0 (section: .data) -> pkcs8_key_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: stm32f769_pinctrl_driver+0x0 (section: .data) -> pkcs8_key_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: stm32h743_pinctrl_driver+0x0 (section: .data) -> pkcs8_key_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: stm32mp157_pinctrl_driver+0x0 (section: .data) -> pkcs8_key_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: stm32mp257_pinctrl_driver+0x0 (section: .data) -> pkcs8_key_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: __SCK__tp_func_clk_set_rate_complete+0x0 (section: .data) -> x509_key_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: event_xhci_handle_cmd_reset_dev+0xc (section: .data) -> pkcs8_key_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: __SCK__tp_func_xhci_handle_cmd_set_deq_ep+0x0 (section: .data) -> asymmetric_key_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: yoga_fan_driver+0x0 (section: .data) -> .LVL50 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: yoga_fan_info+0x0 (section: .data) -> .LBB245 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_pec+0x0 (section: .data) -> .Lpcadd_hi3 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pmbus_samples_registers+0x4 (section: .data) -> .Lpcadd_hi4 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pmbus_samples_registers+0xc (section: .data) -> .Lpcadd_hi5 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pmbus_samples_registers+0x14 (section: .data) -> .Lpcadd_hi6 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pmbus_samples_registers+0x1c (section: .data) -> memblock_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tps546d24_driver+0x4 (section: .data) -> .LVL3931 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tps546d24_driver+0x18 (section: .data) -> .LBI12614 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tps546d24_driver+0x68 (section: .data) -> .LBB12607 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: thermal_list_lock+0x18 (section: .data) -> param_sysfs_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: imx8mm_tmu+0x0 (section: .data) -> migration_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: imx8mm_tmu+0x4 (section: .data) -> .LVL2939 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: imx8mp_tmu_data+0x8 (section: .data) -> .LVL2311 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: al_mc_edac_driver+0x0 (section: .data) -> .LVL3730 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: al_mc_edac_driver+0x2c (section: .data) -> .LVL3748 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_gov_powersave+0x20 (section: .data) -> .LBB462 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: brcm_avs_driver+0x18 (section: .data) -> set_ftrace_filter (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_active_icc_levels_vccq20+0x8 (section: .data) -> .LBB1084 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_active_icc_levels_vccq15+0x8 (section: .data) -> .LBB1081 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_active_icc_levels_vccq14+0x8 (section: .data) -> .LBB1079 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_active_icc_levels_vccq13+0x8 (section: .data) -> .LBB1073 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_active_icc_levels_vccq12+0x8 (section: .data) -> init_mm_internals (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ufs_sysfs_device_descriptor+0x48 (section: .data) -> extfrag_debug_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ufs_sysfs_monitor_attrs+0x1c (section: .data) -> extfrag_debug_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_man_id+0x8 (section: .data) -> .LVL338 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_product_id+0x8 (section: .data) -> .LVL336 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ufs_sysfs_capabilities_attrs+0x4 (section: .data) -> init_mm_internals (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_pm_qos_enable+0x8 (section: .data) -> .LVL335 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_pm_qos_enable+0xc (section: .data) -> .LVL334 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dmi_sysfs_entry_attrs+0x0 (section: .data) -> .LVL124 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dmi_sysfs_entry_attrs+0x4 (section: .data) -> chr_dev_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dmi_sysfs_sel_attrs+0x10 (section: .data) -> .LVL119 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dmi_sysfs_sel_attrs+0x14 (section: .data) -> .LVL120 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dmi_sysfs_sel_attrs+0x18 (section: .data) -> .LVL121 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: clocksource_mxs+0x0 (section: .data) -> .Lpcadd_hi58 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: clocksource_mxs+0x38 (section: .data) -> debug_vm_pgtable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mxs_clockevent_device+0x4 (section: .data) -> .Lpcadd_hi60 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mxs_clockevent_device+0x50 (section: .data) -> .Lpcadd_hi63 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mxs_clockevent_device+0x54 (section: .data) -> .Lpcadd_hi63 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mxs_clockevent_device+0x6c (section: .data) -> .Lpcadd_hi92 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cec_pci_interface+0x8 (section: .data) -> .Lpcadd_hi24 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cec_pci_interface+0xc (section: .data) -> .Lpcadd_hi23 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cec_pci_interface+0x14 (section: .data) -> .Lpcadd_hi22 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cec_pci_interface+0x18 (section: .data) -> .Lpcadd_hi21 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cec_pci_interface+0x1c (section: .data) -> .Lpcadd_hi20 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cec_pci_interface+0x20 (section: .data) -> .Lpcadd_hi19 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cec_pci_interface+0x28 (section: .data) -> .Lpcadd_hi18 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cec_pci_interface+0x2c (section: .data) -> .Lpcadd_hi17 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cec_pci_interface+0x30 (section: .data) -> .Lpcadd_hi16 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cec_pci_interface+0x34 (section: .data) -> .Lpcadd_hi15 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cec_pci_interface+0x38 (section: .data) -> .Lpcadd_hi14 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cec_pci_interface+0x3c (section: .data) -> fsverity_init_info_cache (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: fmh_gpib_pci_driver+0x4 (section: .data) -> .LBI3056 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: fmh_gpib_unaccel_interface+0x4 (section: .data) -> filelock_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rpmsg_ctrldev_driver+0x54 (section: .data) -> .LBB208 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rpmsg_ctrldev_driver+0x58 (section: .data) -> .LBB186 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_driver+0x4 (section: .data) -> .Lpcadd_hi9 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si114x_attributes+0x0 (section: .data) -> .Lpcadd_hi15 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si114x_attributes+0x8 (section: .data) -> .Lpcadd_hi16 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1132_attributes+0x0 (section: .data) -> .Lpcadd_hi15 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bcm_cn1+0x70 (section: .data) -> rsa_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: bcm_cn0+0x88 (section: .data) -> dh_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: bcm_cn0+0x8c (section: .data) -> rsa_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: bcm_cn0+0x94 (section: .data) -> dh_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bcm_cn0+0xa0 (section: .data) -> .LVL84 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bcm_cn0+0xa4 (section: .data) -> .LVL87 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bcm_cn0+0xa8 (section: .data) -> rsa_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qsm_cfg+0x70 (section: .data) -> dh_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: qsm_cfg+0x74 (section: .data) -> rsa_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: qsm_cfg+0x78 (section: .data) -> rsa_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: qsm_cfg+0x80 (section: .data) -> dh_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qsm_cfg+0x8c (section: .data) -> .LVL84 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qsm_cfg+0x90 (section: .data) -> .LVL87 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qsm_cfg+0x94 (section: .data) -> rsa_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qhs_a1_noc_cfg+0x0 (section: .data) -> ecdsa_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: qns_camnoc_uncomp+0x0 (section: .data) -> ecdsa_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: srvc_aggre2_noc+0x0 (section: .data) -> .LVL112 (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: qns_pcie_snoc+0x0 (section: .data) -> .LVL113 (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: qns_lpass_snoc+0x0 (section: .data) -> .LVL114 (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: qns_a1noc_snoc+0x0 (section: .data) -> cryptomgr_exit (section: .exit.text)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
