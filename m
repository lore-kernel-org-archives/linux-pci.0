Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490832;
	b=ogbBro73eDJBX7YquimPUlGVQZ69IhySdQTMokFaXcW5sod1meM/HdbC0nAvnrxS+Dwu
	 7yPK8b3Tppccws0qG9DE3ZYgrs4+tGYoM02ax0BZUslVoInfRXH0EIoFM4eA9TxoyVgcl
	 NxXzCJ0ghTOqbS1RCi3nyV+Lc618RaxMUCLDveh0CJb4+lYOPg+RRvCEKZE4RkP0GDDXT
	 /aQO+jJf2Vg8HpQphplvHEGdpvKfnxNzGFM1WiXpuqG5lx/v5zEP1FB1OnUWeB03YQ38U
	 w6SjT27wQhb5mwPBNk2Uh2tudV6RzYr+1o/cQY0Ivnz+2IWD9e/flP984cPKSu8UH/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490832;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0ST/V23Mk53etXvkiDEqXMJpTcLONpYIhSw5s6bIuMU=;
	b=XQQ1q8zhYemTqrLnR+uA6iVR30ID+iN/TFPtLi1fd+kbEwvEYOh07UVFWOdWGRrWjpN/
	 O/PkcrsiPD6Atpmbcvt3Ei0h7IHc1lxiAkM01ptawn4dggLB4gTQIA6nU7JVwRmRLJHb2
	 H9E9hNFhr0Tqkt2VvCNc2/PWx3M6s/y97uKaU7WI0OJFBir5yWW4Q0UDz2/orlxl5piNq
	 ZOHqvJgyrDeV7tx5kuq7b9vyloQJxxbbLprdSs7ULGyFpjMrsE2Iro5qo78SdbOk85xH/
	 dXWVYnNLaO0ZUaxRQnSrucM6ue3XtG1ObJiWH+AG3N4l8RoOKyjQOSU8oO8Rwh6mzWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lxNBxS66;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8346606A31F;
	Mon, 28 Dec 2026 20:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8346606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lxNBxS66
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798490832; x=1830026832;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=0ST/V23Mk53etXvkiDEqXMJpTcLONpYIhSw5s6bIuMU=;
  b=lxNBxS66pdwaM8o1i8yaZOEe6ae60LVsoPOaMXjG1taPd7Dq8oEpIasg
   XK8bizCARrtCRPBFnkVdOcpLa3M5dl3ZaoDxcqTDk5fVUk3BRkrNCw2DE
   mX80hqAQM92X6XOg/6WTgJJgf3OPl01WwRrbWgMcM5b0UEeL0inZOVAhP
   9FOItk3wFkO6YVx71M+rZR5jGalKi09SAV+Iw4fht4LuS/whWhNhLRPnc
   1Xj6K8H8YC3OK8m98Bs1GdieLVGCqykqnCyK77LKpYNBKjWfxkw52ERa3
   hCvukLBy9LDq35yv4CL/ku0CIjuP+cAC9qPh/LpPT3jhcBKHhnoy2EDtO
   g==;
X-CSE-ConnectionGUID: 1/VcJY1pSS628EK6DEPAAw==
X-CSE-MsgGUID: dlOGAYuxTjOGu/15hIRP3A==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7396541"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7396541"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 12:42:53 -0800
X-CSE-ConnectionGUID: NAXK32brQK+00a4LJ60cqA==
X-CSE-MsgGUID: z0FVipOhThqkEJfUyq3H9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="20179423"
Received: from ubuntu.igk.intel.com ([10.102.114.174])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 12:42:50 -0800
From: Szymon Durawa <szymon.durawa@linux.intel.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Len Brown <lenb@kernel.org>,
	Lukas Wunner <lukas@wunner.de>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Nirmal Patel <nirmal.patel@linux.intel.com>,
	linux-acpi@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Szymon Durawa <szymon.durawa@linux.intel.com>
Subject: [PATCH 0/2] ACPI: PM: Honour StorageD3Enable for devices below VMD
Date: Mon, 28 Dec 2026 23:11:31 +0000
Message-ID: <20261228231133.337933-1-szymon.durawa@linux.intel.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Storage devices below Intel VMD have no ACPI companion of their own, so
acpi_storage_d3() ignores the StorageD3Enable property that firmware
puts on the VMD controller, and the drives stay in D0 in s2idle.

Patch 2 reads the property from the companion of pci_real_dma_dev().
Patch 1 adds a !CONFIG_PCI stub for it, so patch 2 needs no #ifdef.
Patch 2 depends on patch 1, so it would be easiest to take both through
the ACPI tree.

Szymon Durawa (2):
  PCI: Add pci_real_dma_dev() stub for CONFIG_PCI=n
  ACPI: PM: Honour StorageD3Enable of the DMA device for devices below
    VMD

 drivers/acpi/device_pm.c | 11 ++++++++++-
 include/linux/pci.h      |  5 +++++
 2 files changed, 15 insertions(+), 1 deletion(-)


base-commit: 7161004595a766697526af856704f9cebad77ff6
-- 
2.43.0

