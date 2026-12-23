Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043318;
	b=lYhevhqtrVg3pkHEPGsroDJ80FHcia814SQoeiqibCGnIa1lJRd8O0yR9cQfcCLFrI0k
	 +Erpe1iZGgkiMc0pzmBo+EFshjEMics3ynABVtolGXxvp/zNVEBX/3FJZYjF7iZJon01V
	 1FJOkkdWbRv6u+y+jE+q8TEfvHGdrYckSug9gnbq/jiDA9C1c1+H/3kMLQV4y2Imjg5JJ
	 SQ0SdEXba0Lc0E6oq5Nz/oL4oR6T2nAcOJkJY66nbX5QosB8Z1lXFci8tmjHScTXhdIkN
	 QAcJLmoRdfPMuVyv0R7Eem/6lIUh7D+E3Dajj3hJXbeC6+xukY/qSsWwVzT80Z1b/Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043318;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=LLp+2C1NTyW+LfDwhZGkSYjjoBUZZkiRNtAkDDGD5Uc=;
	b=ARlGV19KiJLh5ySyrveqXfBjlHurOkPhXklBOK6Av+8TONRwXtnuPREr2qB+B5pvo7Cr
	 fhPOc5dPLp8OGbktl7u1O2RCN1tQzYFHtuURma/0mZkHhCnGkNeJtJ20bX9c5DQQuk6Wj
	 Ys2lo2XOVHUKPX+1aZIa6IiJRImYOQLZZ1BFCfTfyVsPOkHpEyNv6qecD9pl/RTEvXf6y
	 S7W9AdYKKKS8+PQPxUOTwVYWrg2SUSyrO+5FoIYHjsLMbRptmchgR/B7PCmpQlgFp56qU
	 CN0wJZdvFeQvjZS9VoX4bN/c3GBkZo7JttwKekylSV9lNRU//09bBbUCYWYKreH0yfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=alcz5A8V;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7058606A31A
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 16:28:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7058606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=alcz5A8V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798043317; x=1829579317;
  h=date:from:to:cc:subject:message-id;
  bh=LLp+2C1NTyW+LfDwhZGkSYjjoBUZZkiRNtAkDDGD5Uc=;
  b=alcz5A8V7eD7EtY77iAnX33rxqom2fKxUFGkfexC5TkmdrSnuKXzjXdV
   6cdl5iX+2SAT76XhLp7bcbqGAXmXWhavL14v5uI+LMyNCvAu0LcxEH4s5
   /l7vm/iAAfxDHvc1kF8rknl2UoxB/SiaJK9Rjawi+uWjzE5f3V0qZRId6
   74LMALXzIX7a4CuGzhwvL7C/GPdVK1ee74EmevQV4bnYE+DlgNkepKynR
   oX+R4RP+AEhouUYhysCCmE8SN85mXG9gr8ZhSmnrydO5F2z3qK9Jj8ho7
   mrMDgdi6FJkAjj/ExRNW189cRpNpoyQVPLAx26qBns2ztgVwoAKioe7zU
   g==;
X-CSE-ConnectionGUID: DRRmx0iPR1+SayXjARvxFA==
X-CSE-MsgGUID: Ru3PYHnASrq9JJG+56r6wA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7181967"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7181967"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 08:28:36 -0800
X-CSE-ConnectionGUID: fvs3VfpySkmngBDrGx+9Fg==
X-CSE-MsgGUID: FotkP9c1S8ORMQfxBQHt+w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="17108991"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 23 Dec 2026 08:28:34 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgPCZ-000000001OJ-1CTa;
	Wed, 23 Dec 2026 16:28:31 +0000
Date: Wed, 23 Dec 2026 17:28:16 +0100
From: kernel test robot <lkp@intel.com>
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-pci@vger.kernel.org,
 Bjorn Helgaas <helgaas@kernel.org>,
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Subject: [pci:controller/dwc-qcom 5/5] WARNING: modpost: vmlinux:
 section mismatch in reference: io_uring_create+0x2b4 (section:
 .text.unlikely) -> ca_keys_setup (section: .init.text)
Message-ID: <20261223172435.4KtTaeX4-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git controller/dwc-qcom
head:   902d517ba14610c02e9f9f615f7d693e1926ba5a
commit: 902d517ba14610c02e9f9f615f7d693e1926ba5a [5/5] PCI: qcom-ep: Set initial interconnect bandwidth before enabling clocks
config: loongarch-randconfig-2003-20261223 (https://download.01.org/0day-ci/archive/20261223/20261223172435.4KtTaeX4-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223172435.4KtTaeX4-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223172435.4KtTaeX4-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_fan_pwm+0x64 (section: .data) -> fdt_cpu_clk_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_fan_pwm+0x8c (section: .data) -> boardinfo_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_fan_pwm+0x17c (section: .data) -> init_cpu_fullname (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_fan_pwm+0x190 (section: .data) -> .Lpcadd_hi1 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_fan_pwm+0x1b8 (section: .data) -> .Lpcadd_hi2 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_fan_pwm+0x1e0 (section: .data) -> .Lpcadd_hi3 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_fan_pwm+0x208 (section: .data) -> .Lpcadd_hi4 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_fan_pwm+0x21c (section: .data) -> .Lpcadd_hi5 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_fan_pwm+0x244 (section: .data) -> .Lpcadd_hi6 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_fan_pwm+0x258 (section: .data) -> .Lpcadd_hi7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_fan_pwm+0x26c (section: .data) -> .Lpcadd_hi8 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_misc+0x0 (section: .data) -> .Lpcadd_hi9 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_misc+0x20 (section: .data) -> .Lpcadd_hi10 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_temp+0x0 (section: .data) -> .Lpcadd_hi11 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_temp+0x14 (section: .data) -> boardinfo_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_temp+0x3c (section: .data) -> .Lpcadd_hi15 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_temp+0x64 (section: .data) -> .Lpcadd_hi16 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_temp+0x78 (section: .data) -> .Lpcadd_hi17 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_temp+0x8c (section: .data) -> .Lpcadd_hi18 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_temp+0xa0 (section: .data) -> .Lpcadd_hi19 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_temp+0xb4 (section: .data) -> .Lpcadd_hi20 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_temp+0xc8 (section: .data) -> .Lpcadd_hi21 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_temp+0xdc (section: .data) -> .Lpcadd_hi22 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_temp+0xf0 (section: .data) -> .Lpcadd_hi23 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_temp+0x104 (section: .data) -> init_cpu_fullname (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_temp+0x118 (section: .data) -> fdt_cpu_clk_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_temp+0x140 (section: .data) -> boardinfo_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_temp+0x154 (section: .data) -> init_environ (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ucd9200_driver+0x4 (section: .data) -> .LVL3774 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xdp720_driver+0x30 (section: .data) -> .LVL500 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: data_8960+0x4 (section: .data) -> init_sched_rt_class (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lpc18xx_wdt_driver+0x0 (section: .data) -> irq_proc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lpc18xx_wdt_driver+0x2c (section: .data) -> irq_proc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: fintek_wdt_driver+0x0 (section: .data) -> .LVL539 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: fintek_wdt_driver+0x14 (section: .data) -> .LVL136 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: wafwdt_notifier+0x0 (section: .data) -> .Lpcadd_hi1053 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: wafwdt_miscdev+0x8 (section: .data) -> .Lpcadd_hi1063 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: it8712f_wdt_notifier+0x0 (section: .data) -> .LVL1241 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_cpufreq_drv+0x0 (section: .data) -> .Lpcadd_hi908 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_cpufreq_drv+0x8 (section: .data) -> .Lpcadd_hi16 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_cpufreq_driver+0x28 (section: .data) -> set_traceoff_after_boot (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_cpufreq_driver+0x2c (section: .data) -> set_ftrace_dump_on_oops (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_cpufreq_driver+0x3c (section: .data) -> .Lpcadd_hi18 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_cpufreq_driver+0x50 (section: .data) -> set_trace_boot_clock (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_cpufreq_driver+0x70 (section: .data) -> .Lpcadd_hi21 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: trace_event_type_funcs_mmc_request_done+0x0 (section: .data) -> .LVL142 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: event_mmc_request_done+0x20 (section: .data) -> trace_append_boot_param (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: uniphier_sd_driver+0x0 (section: .data) -> .LBB242 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: uniphier_sd_driver+0x2c (section: .data) -> .LBB255 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_context_capabilities+0x8 (section: .data) -> bdi_class_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_active_icc_levels_vccq215+0x8 (section: .data) -> .LVL333 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_active_icc_levels_vccq214+0x8 (section: .data) -> .LVL337 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_active_icc_levels_vccq213+0x8 (section: .data) -> .LBB1087 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_active_icc_levels_vccq212+0x8 (section: .data) -> .LBI1087 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_active_icc_levels_vccq211+0x8 (section: .data) -> .LVL341 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_active_icc_levels_vccq27+0x8 (section: .data) -> .LBB1082 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_active_icc_levels_vccq26+0x8 (section: .data) -> .LBI1082 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_active_icc_levels_vccq13+0x8 (section: .data) -> .LBI1079 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_active_icc_levels_vccq12+0x8 (section: .data) -> .LBB1075 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_active_icc_levels_vccq11+0x8 (section: .data) -> .LBI1075 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_active_icc_levels_vccq5+0x8 (section: .data) -> .LBI1073 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_active_icc_levels_vccq1+0x8 (section: .data) -> .LBB1072 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_active_icc_levels_vcc9+0x8 (section: .data) -> init_mm_internals (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_life_time_estimation_b+0x8 (section: .data) -> init_mm_internals (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_life_time_estimation_a+0x8 (section: .data) -> .LVL218 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_eol_info+0x8 (section: .data) -> .LVL215 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_wb_max_wb_luns+0x8 (section: .data) -> extfrag_debug_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: virtio_scmi_driver+0x0 (section: .data) -> init_mm_sysctl (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_virtio_driver+0x14 (section: .data) -> fault_around_debugfs (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: capsule_mutex+0x18 (section: .data) -> .LBI10574 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tegra186_wdt_driver+0x0 (section: .data) -> .LVL416 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tegra186_wdt_driver+0x4 (section: .data) -> .LVL414 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tegra186_wdt_driver+0x54 (section: .data) -> .LVL334 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __SCK__tp_func_gb_module_add+0x0 (section: .data) -> pkcs8_key_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ines_pci_interface+0x0 (section: .data) -> init_script_binfmt (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ines_pci_unaccel_interface+0x0 (section: .data) -> init_script_binfmt (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ines_pci_xl_interface+0x0 (section: .data) -> exit_script_binfmt (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: keystone_rproc_driver+0x0 (section: .data) -> proc_version_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: keystone_rproc_driver+0x2c (section: .data) -> proc_version_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_announce+0x0 (section: .data) -> kclist_add (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: stk3310_driver+0x18 (section: .data) -> .LBB351 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qnoc_driver+0x14 (section: .data) -> .LVL168 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bcm_sn3+0x0 (section: .data) -> .LVL171 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bcm_sn2+0x0 (section: .data) -> .LVL174 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bcm_sn0+0x0 (section: .data) -> ecdsa_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qnm_mnoc_sf+0x50 (section: .data) -> rsa_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: qnm_mnoc_hf+0x50 (section: .data) -> rsa_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: qnm_lpass_gemnoc+0x50 (section: .data) -> ecdsa_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: qnm_gpu+0x50 (section: .data) -> ecdsa_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: alm_gpu_tcu+0x50 (section: .data) -> rsa_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qnm_mdp+0x0 (section: .data) -> hmac_module_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qnm_camnoc_sf+0x0 (section: .data) -> hmac_module_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: qup0_core_master+0x0 (section: .data) -> hmac_module_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qhm_qup2+0x0 (section: .data) -> hmac_module_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: counter_events_queue_size_comp+0x10 (section: .data) -> crypto_md5_mod_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ti_eqep_driver+0x4 (section: .data) -> crypto_ecb_module_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: ti_eqep_position_ext+0xc (section: .data) -> crypto_ecb_module_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ti_eqep_position_ext+0x20 (section: .data) -> streebog_mod_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: boot_cpu_init+0x58 (section: .init.text) -> x509_key_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: wb_smsc_wdt_init+0x18c (section: .init.text) -> map_benchmark_cleanup (section: .exit.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: io_uring_create+0x2b4 (section: .text.unlikely) -> ca_keys_setup (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: superio_inw+0x18 (section: .text.unlikely) -> .LVL501 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: superio_inw+0x2c (section: .text.unlikely) -> .LVL501 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: it8712f_wdt_update_margin+0x40 (section: .text.unlikely) -> .LVL3244 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: it8712f_wdt_update_margin+0x60 (section: .text.unlikely) -> .LVL3244 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: it8712f_wdt_update_margin+0x78 (section: .text.unlikely) -> .LVL3244 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: superio_inw+0x20 (section: .text.unlikely) -> .LVL3239 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: superio_inw+0x28 (section: .text.unlikely) -> .LVL3235 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: superio_inw+0x38 (section: .text.unlikely) -> .LVL3239 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: superio_inw+0x40 (section: .text.unlikely) -> .LVL3235 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ufshcd_print_host_state+0x38 (section: .text.unlikely) -> init_lru_gen (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ufshcd_err_handler+0xa4 (section: .text.unlikely) -> rseq_setup_debug (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ufshcd_err_handler+0xa8 (section: .text.unlikely) -> kswapd_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ufshcd_err_handler+0xac (section: .text.unlikely) -> kswapd_stop (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cs_dsp_read_algs+0x64 (section: .text.unlikely) -> proc_vmalloc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cs_dsp_read_algs+0x180 (section: .text.unlikely) -> .LBB7384 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cs_dsp_create_region+0x38 (section: .text.unlikely) -> .LBB7384 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cs_dsp_create_region+0xa8 (section: .text.unlikely) -> .LBB7384 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cs_dsp_create_control+0x118 (section: .text.unlikely) -> .LBB7384 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cs_dsp_create_control+0x170 (section: .text.unlikely) -> .LBB7384 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cs_dsp_create_control+0x29c (section: .text.unlikely) -> .LBB7384 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cs_dsp_coeff_parse_alg+0x1fc (section: .text.unlikely) -> vmap_insert_free_area (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cs_dsp_coeff_parse_coeff+0x24c (section: .text.unlikely) -> vm_area_add_early (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cs_dsp_coeff_parse_coeff+0x250 (section: .text.unlikely) -> vm_area_register_early (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cs_dsp_coeff_parse_coeff+0x258 (section: .text.unlikely) -> L0 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cs_dsp_halo_create_regions+0xa0 (section: .text.unlikely) -> .LBB7384 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: 0x1cec (section: __ex_table) -> .LASF2094 (section: .debug_str)
ERROR: modpost: __ex_table+0x1cec references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1cf0 (section: __ex_table) -> .LASF2095 (section: .debug_str)
ERROR: modpost: __ex_table+0x1cf0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1cf8 (section: __ex_table) -> .LASF2096 (section: .debug_str)
ERROR: modpost: __ex_table+0x1cf8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1cfc (section: __ex_table) -> .LASF2097 (section: .debug_str)
ERROR: modpost: __ex_table+0x1cfc references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d04 (section: __ex_table) -> .LASF2098 (section: .debug_str)
ERROR: modpost: __ex_table+0x1d04 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d08 (section: __ex_table) -> .LASF2099 (section: .debug_str)
ERROR: modpost: __ex_table+0x1d08 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d10 (section: __ex_table) -> .LASF2100 (section: .debug_str)
ERROR: modpost: __ex_table+0x1d10 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d14 (section: __ex_table) -> .LASF2101 (section: .debug_str)
ERROR: modpost: __ex_table+0x1d14 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d1c (section: __ex_table) -> .LASF2102 (section: .debug_str)
ERROR: modpost: __ex_table+0x1d1c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d20 (section: __ex_table) -> .LASF2103 (section: .debug_str)
ERROR: modpost: __ex_table+0x1d20 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d28 (section: __ex_table) -> .LASF2104 (section: .debug_str)
ERROR: modpost: __ex_table+0x1d28 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d2c (section: __ex_table) -> .LASF2105 (section: .debug_str)
ERROR: modpost: __ex_table+0x1d2c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d38 (section: __ex_table) -> .LLST13 (section: .debug_loclists)
ERROR: modpost: __ex_table+0x1d38 references non-executable section '.debug_loclists'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d40 (section: __ex_table) -> .LVUS13 (section: .debug_loclists)
ERROR: modpost: __ex_table+0x1d40 references non-executable section '.debug_loclists'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d44 (section: __ex_table) -> .LLST14 (section: .debug_loclists)
ERROR: modpost: __ex_table+0x1d44 references non-executable section '.debug_loclists'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d4c (section: __ex_table) -> .LVUS14 (section: .debug_loclists)
ERROR: modpost: __ex_table+0x1d4c references non-executable section '.debug_loclists'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d58 (section: __ex_table) -> .LLRL15 (section: .debug_rnglists)
ERROR: modpost: __ex_table+0x1d58 references non-executable section '.debug_rnglists'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d5c (section: __ex_table) -> .LLST16 (section: .debug_loclists)
ERROR: modpost: __ex_table+0x1d5c references non-executable section '.debug_loclists'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d64 (section: __ex_table) -> .LVUS16 (section: .debug_loclists)
ERROR: modpost: __ex_table+0x1d64 references non-executable section '.debug_loclists'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d70 (section: __ex_table) -> .LASF2317 (section: .debug_str)
ERROR: modpost: __ex_table+0x1d70 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d74 (section: __ex_table) -> .LASF2318 (section: .debug_str)
ERROR: modpost: __ex_table+0x1d74 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d7c (section: __ex_table) -> .LASF2319 (section: .debug_str)
ERROR: modpost: __ex_table+0x1d7c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d80 (section: __ex_table) -> .LASF2320 (section: .debug_str)
ERROR: modpost: __ex_table+0x1d80 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d88 (section: __ex_table) -> .LASF2321 (section: .debug_str)
ERROR: modpost: __ex_table+0x1d88 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d8c (section: __ex_table) -> .LASF2322 (section: .debug_str)
ERROR: modpost: __ex_table+0x1d8c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d94 (section: __ex_table) -> .LASF2323 (section: .debug_str)
ERROR: modpost: __ex_table+0x1d94 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d98 (section: __ex_table) -> .LASF2324 (section: .debug_str)
ERROR: modpost: __ex_table+0x1d98 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1da0 (section: __ex_table) -> .LASF2325 (section: .debug_str)
ERROR: modpost: __ex_table+0x1da0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1da4 (section: __ex_table) -> .LASF2326 (section: .debug_str)
ERROR: modpost: __ex_table+0x1da4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1dac (section: __ex_table) -> .LVUS1391 (section: .debug_loclists)
ERROR: modpost: __ex_table+0x1dac references non-executable section '.debug_loclists'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1db0 (section: __ex_table) -> .LLRL1392 (section: .debug_rnglists)
ERROR: modpost: __ex_table+0x1db0 references non-executable section '.debug_rnglists'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1db8 (section: __ex_table) -> .LLST1393 (section: .debug_loclists)
ERROR: modpost: __ex_table+0x1db8 references non-executable section '.debug_loclists'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1dbc (section: __ex_table) -> .LVUS1393 (section: .debug_loclists)
ERROR: modpost: __ex_table+0x1dbc references non-executable section '.debug_loclists'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1ddc (section: __ex_table) -> .LLST1157 (section: .debug_loclists)
ERROR: modpost: __ex_table+0x1ddc references non-executable section '.debug_loclists'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1de0 (section: __ex_table) -> .LVUS1157 (section: .debug_loclists)
ERROR: modpost: __ex_table+0x1de0 references non-executable section '.debug_loclists'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1df4 (section: __ex_table) -> .LLST1158 (section: .debug_loclists)
ERROR: modpost: __ex_table+0x1df4 references non-executable section '.debug_loclists'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1df8 (section: __ex_table) -> .LVUS1158 (section: .debug_loclists)
ERROR: modpost: __ex_table+0x1df8 references non-executable section '.debug_loclists'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1e0c (section: __ex_table) -> .LLST1766 (section: .debug_loclists)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
