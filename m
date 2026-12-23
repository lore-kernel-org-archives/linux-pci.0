Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064384;
	b=UNKEoO9NaaMq+WjM+01ZDCk/+JFB2p7/eVr+B7wteufLiKjZvpqE7rtJfJxW+O/GAboz
	 vu5c7PovEl3xeYlavDoRDTrSIn0TbjmtXRUPWINNqmZK/hqOR5GFyWcP+NycWxjbSFUM5
	 D7BfPO/qAy8uzVuB96Z6XNLJ67JGxz7JQ7p2b39c0Ap8YEbGTr0tEihrrufiQWLMf+PmN
	 3C57oDuewAodFdnBrHCsEAM9UUw5gDj5hyhpLXkr+YIDo8WLWUr3AXMI9jiutmxUj4mXk
	 uCjU+Pko2EECMgIO2RciT1I84N90PmBnbEgpeGggWNUBJZS2RsRmY1tvS5t+/J3yrDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064384;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=LYDNKq5CAWvNMbvclIr3kNMm4LW2AVG9r4lof5fGJ5w=;
	b=joPtFlrHkUFyMFN+0W8VuyDsoJPOi3DdTn9tHO6YDDIyxeZ3z0AMzQEH6TsxiQnWArx8
	 XIMEfh/+fORrg/68xFOdHDpIsRjmqz93bsCHdNwg4KxvjzWEodErn06ApnBV/ZY2W9W1R
	 hXOHGIf6/lEl88ndzkTFbUweRy6ofvRh9rMaquvDxJyW9K/UrAm+z59bA6Fye37uBOwsO
	 VIyUO2TacFG0SrrbUQcO30jn9y/xxLjwpvdP9ghAJPrgZjm06rzjeOJcSr/tpKuxp6a2p
	 mF8Wleocgg5icb06eCsyJAJ7E1SkKctfavNi2XurLbeqBuNTI8mbNm++6SOfjoJgpMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JHh7+4Qw;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA3B606A31F
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 22:19:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEA3B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JHh7+4Qw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798064383; x=1829600383;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=LYDNKq5CAWvNMbvclIr3kNMm4LW2AVG9r4lof5fGJ5w=;
  b=JHh7+4Qwfw+EW22HV+POjaI7wvrR5wUAJrv6Uqe2/Bl9NdgaCuo1Ep41
   GTUW8MKUlJWOY1fBuZlTqsZt8c/GgZnonXcvbn0ifySy1Dn6y1XoWsoWS
   Ixtd/ruEBZGVR7yih+GnrSIC3HKdW0PB7H/YnUjvDGjUINE7+NEN1XZQJ
   PlK5nChN0oagFMwG2j2mBlozVL5xbmeyucdTMzJ9QiCUps9PkMfHXgLK5
   cE2nW2jh8KB/OZ6X2hrUgbm0WZhgLxa+tWnGbyTucpELuHiG/lhfRMhQJ
   VrRFvYAESDm5srxoWNvtx56/xrJ5Ocfq7r/QLuuElF4IzKjeQTVQzBg/9
   g==;
X-CSE-ConnectionGUID: oyQZGroxSg21R5d3IFhAWg==
X-CSE-MsgGUID: uNrG2/lOQoqvd6g8HhijXw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7201397"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7201397"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 14:19:43 -0800
X-CSE-ConnectionGUID: RqyM9utdR2WP3b82crPHVg==
X-CSE-MsgGUID: 9MVnbA43SgOBrpvLMlrxzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="21050072"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 23 Dec 2026 14:19:40 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgUgM-000000001VB-0f9u;
	Wed, 23 Dec 2026 22:19:38 +0000
Date: Wed, 23 Dec 2026 23:19:28 +0100
From: kernel test robot <lkp@intel.com>
To: "Ilpo =?utf-8?Q?J=C3=A4rvinen"?= <ilpo.jarvinen@linux.intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-pci@vger.kernel.org,
 Bjorn Helgaas <helgaas@kernel.org>
Subject: [pci:resource 1/32] WARNING: modpost: vmlinux: section
 mismatch in reference: ti_eqep_probe+0x1f4 (section: .text) ->
 streebog_mod_fini (section: .exit.text)
Message-ID: <20261223231012.JYDwqpNH-lkp@intel.com>
User-Agent: s-nail v14.9.25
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git resource
head:   ad6a20c6f7bd9da057de570423887ea4431376a6
commit: e0f7b3e1657a33638e1ef4fcb035708edd00b214 [1/32] PCI/sysfs: Remove resource assignment after BAR resize
config: loongarch-randconfig-2003-20261223 (https://download.01.org/0day-ci/archive/20261223/20261223231012.JYDwqpNH-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223231012.JYDwqpNH-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223231012.JYDwqpNH-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

WARNING: modpost: vmlinux: section mismatch in reference: gb_debugfs_get+0xc (section: .text) -> .Lpcadd_hi305 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: gb_debugfs_cleanup+0x14 (section: .text) -> .Lpcadd_hi304 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: gb_debugfs_cleanup+0x18 (section: .text) -> .Lpcadd_hi306 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dt3k_ai_cmdtest+0x28 (section: .text) -> .LVL31 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dt3k_ai_cmdtest+0x158 (section: .text) -> .LVL28 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dt3000_pci_probe+0xc (section: .text) -> .LVL32 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dt3000_auto_attach+0x184 (section: .text) -> .LVL29 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dt3000_auto_attach+0x1d0 (section: .text) -> .LBB9 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dt3000_auto_attach+0x1f8 (section: .text) -> .LBB11 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ai_rinsn+0x194 (section: .text) -> dio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ti_msgmgr_queue_startup+0x94 (section: .text) -> exit_v2_quota_format (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: ti_msgmgr_queue_startup+0x98 (section: .text) -> exit_v2_quota_format (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: ti_msgmgr_queue_startup+0xac (section: .text) -> configfs_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: ti_msgmgr_queue_startup+0xdc (section: .text) -> init_v2_quota_format (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ti_msgmgr_queue_startup+0xf0 (section: .text) -> proc_init_kmemcache (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ti_msgmgr_queue_startup+0x120 (section: .text) -> .LVL75 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_vcp_mbox_send_data+0x80 (section: .text) -> .Lpcadd_hi38 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_vcp_mbox_probe+0x64 (section: .text) -> .Lpcadd_hi39 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_vcp_mbox_probe+0x74 (section: .text) -> .Lpcadd_hi40 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_vcp_mbox_probe+0xe4 (section: .text) -> .Lpcadd_hi41 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rproc_virtio_get+0x84 (section: .text) -> proc_devices_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rproc_virtio_reset+0x38 (section: .text) -> L0 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rproc_virtio_set_status+0x38 (section: .text) -> proc_loadavg_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rproc_add_virtio_dev+0x44 (section: .text) -> proc_loadavg_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rproc_add_virtio_dev+0x8c (section: .text) -> .Lpcadd_hi1 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rproc_add_virtio_dev+0xbc (section: .text) -> proc_loadavg_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: keystone_rproc_probe+0x2a0 (section: .text) -> proc_version_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: keystone_rproc_probe+0x2f0 (section: .text) -> proc_version_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: keystone_rproc_probe+0x30c (section: .text) -> .Lpcadd_hi1 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: keystone_rproc_probe+0x33c (section: .text) -> proc_version_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: k3_rproc_request_mbox+0x98 (section: .text) -> proc_sys_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: k3_reserved_mem_init+0x40 (section: .text) -> .LVL963 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: k3_reserved_mem_init+0x64 (section: .text) -> proc_kcore_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: k3_r5_core_of_init+0x48 (section: .text) -> pkcs8_key_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: adxl355_core_probe+0x190 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: adxl372_buffer_setup+0x88 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: adxl372_buffer_setup+0xd8 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bma220_common_probe+0x25c (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bma400_probe+0x158 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bmc150_accel_core_probe+0x45c (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: kx022a_probe_internal+0x314 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: kxcjk1013_probe+0x1e8 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: kxcjk1013_probe+0x284 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mma7455_i2c_probe+0x8c (section: .text) -> pkcs8_key_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: stk8312_probe+0x15c (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: stk8ba50_probe+0x180 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ad7606_probe+0x300 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dln2_adc_probe+0x2ac (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mxs_lradc_adc_probe+0x210 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pm8xxx_calibrate_device+0xe8 (section: .text) -> exit_nls_cp949 (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: pm8xxx_calibrate_device+0xec (section: .text) -> exit_nls_cp950 (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: pm8xxx_calibrate_device+0x128 (section: .text) -> init_nls_cp949 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pm8xxx_calibrate_device+0x160 (section: .text) -> init_nls_cp950 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: iadc_poll_wait_eoc+0x124 (section: .text) -> exit_nls_iso8859_6 (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: iadc_poll_wait_eoc+0x128 (section: .text) -> exit_nls_iso8859_7 (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: iadc_do_conversion+0x15c (section: .text) -> init_nls_iso8859_6 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: iadc_do_conversion+0x160 (section: .text) -> init_nls_iso8859_7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ads1119_probe+0x22c (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: atlas_probe+0xd8 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ccs811_probe+0x328 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: st_sensors_allocate_trigger+0x48 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: fxas21002c_trigger_probe+0xa0 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: hts221_allocate_trigger+0xf4 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bmi160_probe_trigger+0x58 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bmi270_trigger_probe+0x1ac (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bmi323_trigger_probe+0x1dc (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: inv_mpu6050_probe_trigger+0x50 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: kmx61_trigger_setup+0x50 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: smi330_core_probe+0x300 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: acpi_als_probe+0xd8 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: gp2ap020a00f_probe+0x204 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: opt4060_setup_trigger+0x54 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rpr0521_probe+0x1d0 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: si1145_probe+0x1e0 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: st_uvis25_probe+0x2e8 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vcnl4000_probe+0x27c (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: veml6031x00_probe+0x42c (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vl6180_probe+0x120 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bmc150_magn_probe+0x14c (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rm3100_common_probe+0x1a4 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lmp91000_probe+0x124 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bm1390_probe+0x34c (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mpl3115_trigger_probe+0x14c (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: zpa2326_probe+0x1a0 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: irsd200_probe+0x42c (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sx_common_probe+0x36c (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sx9500_probe+0x438 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vl53l0x_probe+0x258 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vl53l1x_probe+0x3b0 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tmp006_probe+0x1b0 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: stm32_lptim_trigger_probe+0xe0 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: stm32_timer_trigger_probe+0x294 (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: counter_attr_create+0x190 (section: .text) -> crypto_md5_mod_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: counter_attr_create+0x214 (section: .text) -> crypto_md5_mod_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: counter_attr_create+0x254 (section: .text) -> crypto_md5_mod_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: counter_comp_u32_store+0xf4 (section: .text) -> crypto_sha256_mod_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: counter_comp_array_u32_store+0x98 (section: .text) -> rmd160_mod_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: counter_events_queue_size_write+0xa4 (section: .text) -> rmd160_mod_fini (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: counter_sysfs_attr_add+0x128 (section: .text) -> crypto_ecb_module_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: counter_sysfs_attr_add+0x180 (section: .text) -> rmd160_mod_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: ti_eqep_probe+0x1f4 (section: .text) -> streebog_mod_fini (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: ti_eqep_probe+0x228 (section: .text) -> crypto_ecb_module_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: tegra_hte_probe+0x2f0 (section: .text) -> adiantum_module_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: tegra_hte_probe+0x2f4 (section: .text) -> crypto_gcm_module_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: tegra_hte_probe+0x344 (section: .text) -> adiantum_module_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tegra_hte_probe+0x348 (section: .text) -> crypto_gcm_module_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: event_clk_disable_complete+0xc (section: .data) -> .Lpcadd_hi3 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: event_regmap_reg_read_cache+0xc (section: .data) -> __setup_ca_keys_setup (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: event_xhci_urb_dequeue+0xc (section: .data) -> .LBI105 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __SCK__tp_func_xhci_dbg_quirks+0x0 (section: .data) -> ca_keys_setup (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tmp401_driver+0x4 (section: .data) -> .LVL133 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tmp401_driver+0x68 (section: .data) -> mount_root_generic (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tmp401_driver+0x6c (section: .data) -> .LVL119 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tmp421_driver+0x18 (section: .data) -> .LVL4 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_in+0x64 (section: .data) -> init_cpu_fullname (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_in+0x78 (section: .data) -> fdt_cpu_clk_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_in+0xa0 (section: .data) -> boardinfo_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_in+0x190 (section: .data) -> init_cpu_fullname (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_in+0x1a4 (section: .data) -> .Lpcadd_hi1 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1211_sysfs_in+0x1cc (section: .data) -> .Lpcadd_hi2 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ucd9200_driver+0x4 (section: .data) -> .LVL3800 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ucd9200_driver+0x18 (section: .data) -> .LVL3894 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ucd9200_driver+0x30 (section: .data) -> .LVL3813 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ucd9200_driver+0x68 (section: .data) -> .LVL3812 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rcar_thermal_driver+0x2c (section: .data) -> migration_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: fintek_wdt_driver+0x14 (section: .data) -> .LVL485 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: wafwdt_notifier+0x0 (section: .data) -> .Lpcadd_hi868 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_cpufreq_drv+0x0 (section: .data) -> .Lpcadd_hi443 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdio_dev_groups+0x0 (section: .data) -> .Lpcadd_hi30 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdio_dev_attrs+0x0 (section: .data) -> .Lpcadd_hi32 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdio_dev_attrs+0x4 (section: .data) -> .Lpcadd_hi33 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdio_dev_attrs+0x8 (section: .data) -> .Lpcadd_hi34 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdio_dev_attrs+0x10 (section: .data) -> init_trace_stack_sysctls (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdio_dev_attrs+0x18 (section: .data) -> init_trace_stack_sysctls (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdio_dev_attrs+0x1c (section: .data) -> .Lpcadd_hi47 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: uniphier_sd_driver+0x14 (section: .data) -> .LBB256 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: trace_event_fields_ufshcd_exception_event+0x1c (section: .data) -> init_lru_gen (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: trace_event_fields_ufshcd_upiu+0x1c (section: .data) -> init_lru_gen (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: trace_event_fields_ufshcd_uic_command+0x1c (section: .data) -> init_lru_gen (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: trace_event_fields_ufshcd_command+0x38 (section: .data) -> init_lru_gen (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: trace_event_fields_ufshcd_template+0x54 (section: .data) -> init_lru_gen (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: trace_event_fields_ufshcd_profiling_template+0x1c (section: .data) -> init_lru_gen (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: trace_event_fields_ufshcd_profiling_template+0x38 (section: .data) -> init_lru_gen (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: trace_event_fields_ufshcd_auto_bkops_state+0x1c (section: .data) -> init_lru_gen (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: trace_event_fields_ufshcd_auto_bkops_state+0x38 (section: .data) -> init_lru_gen (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: trace_event_fields_ufshcd_clk_scaling+0x1c (section: .data) -> init_lru_gen (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: trace_event_fields_ufshcd_clk_scaling+0x38 (section: .data) -> init_lru_gen (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: trace_event_fields_ufshcd_clk_scaling+0x54 (section: .data) -> init_lru_gen (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: trace_event_fields_ufshcd_clk_gating+0x1c (section: .data) -> init_lru_gen (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ufs_sysfs_groups+0x4 (section: .data) -> .LBB1082 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ufs_sysfs_groups+0x18 (section: .data) -> .LBI1079 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ufs_sysfs_groups+0x1c (section: .data) -> .LBI1075 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ufs_sysfs_groups+0x28 (section: .data) -> .LBI1073 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ufs_sysfs_groups+0x30 (section: .data) -> .LBB1072 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ufs_sysfs_lun_attributes+0x0 (section: .data) -> .LBB1087 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ufs_sysfs_unit_descriptor+0x0 (section: .data) -> .LVL337 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ufs_sysfs_unit_descriptor+0x4 (section: .data) -> .LVL333 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ufs_sysfs_unit_descriptor+0x8 (section: .data) -> bdi_class_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ufs_sysfs_unit_descriptor+0xc (section: .data) -> .LVL343 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ufs_sysfs_unit_descriptor+0x10 (section: .data) -> .LVL344 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ufs_sysfs_unit_descriptor+0x14 (section: .data) -> .LVL345 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ufs_sysfs_unit_descriptor+0x18 (section: .data) -> .LVL346 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ufs_sysfs_unit_descriptor+0x1c (section: .data) -> .LVL348 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ufs_sysfs_unit_descriptor+0x38 (section: .data) -> .LVL341 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_active_icc_levels_vccq0+0x8 (section: .data) -> init_mm_internals (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_active_icc_levels_vcc15+0x8 (section: .data) -> .LVL218 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_active_icc_levels_vcc14+0x8 (section: .data) -> .LVL215 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_active_icc_levels_vcc10+0x8 (section: .data) -> extfrag_debug_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: fw_cfg_sysfs_driver+0x2c (section: .data) -> page_address_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: imx_scu_driver+0x0 (section: .data) -> .Lpcadd_hi728 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: imx_scu_driver+0x2c (section: .data) -> .Lpcadd_hi861 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tegra186_wdt_driver+0x2c (section: .data) -> .LBB2338 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x1a0 (section: .data) -> fscrypt_init_keyring (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ines_gpib_cs_driver+0x0 (section: .data) -> init_misc_binfmt (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_vcp_mbox_driver+0x14 (section: .data) -> .Lpcadd_hi42 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: iio_const_attr_in_proximity_scale_available+0x0 (section: .data) -> .LVL55 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: iio_const_attr_in_proximity_scale_available+0x4 (section: .data) -> .LVL78 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: iio_const_attr_in_illuminance_scale_available+0x0 (section: .data) -> .LVL55 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: iio_const_attr_in_illuminance_scale_available+0x4 (section: .data) -> .LVL76 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qnm_video_eva+0x0 (section: .data) -> rsa_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: qnm_video_cv_cpu+0x0 (section: .data) -> rsa_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: qnm_vapss_hcp+0x0 (section: .data) -> ecdsa_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: qnm_mdss_dcp+0x0 (section: .data) -> ecdsa_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: qnm_camnoc_rt_cdm_sf+0x0 (section: .data) -> rsa_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qnm_lpiaon_noc+0x0 (section: .data) -> .L130 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qns_pcie_gemnoc+0x0 (section: .data) -> .LDL3 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qns_nsp_gemnoc+0x0 (section: .data) -> .LVL165 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qns_mem_noc_sf+0x0 (section: .data) -> .LVL168 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qns_mem_noc_hf+0x0 (section: .data) -> .LVL171 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qns_lpass_ag_noc_gemnoc+0x0 (section: .data) -> .LVL174 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qnm_wlan_q6+0x0 (section: .data) -> ecdsa_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: counter_num_counts_comp+0x4 (section: .data) -> rmd160_mod_fini (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: quad8_signals+0x4 (section: .data) -> crypto_sha256_mod_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: quad8_signals+0x14 (section: .data) -> crypto_sha512_mod_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: quad8_signals+0x34 (section: .data) -> crypto_sha256_mod_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: quad8_signals+0x44 (section: .data) -> crypto_sha512_mod_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ti_eqep_driver+0x14 (section: .data) -> streebog_mod_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ti_eqep_counts+0x4 (section: .data) -> crypto_ecb_module_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ines_init_module+0xbc (section: .init.text) -> L0 (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: ines_init_module+0x140 (section: .init.text) -> exit_script_binfmt (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: ines_init_module+0x234 (section: .init.text) -> exit_script_binfmt (section: .exit.text)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
