Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490834;
	b=inEtKgg1Uw1UA+aXxPBtmqMcxerIbUacTgyLbQrQphuEP0NYlgTQD7O2uTmufxKvNV1T
	 eb70XT1ITxnbfwE/aC+SqGmvo1NgrcIo88BJmMc0Jm7wbOPSol+hXa1tU+6lCmnvpvi/q
	 VFo++2UJudMuAL8z4oclvxrIKsjZLVFp4uOSGtPCOUd9VinTGmJWEQy9AaYKXSnJV3hT6
	 2lmqSS8ELg4hAVknNk/u5J1mGTDn4l5LW92pJkWthyjn9XIFEtAHzNo5qF0pncd4dpniz
	 hxaWi56JfiyJbijhnJtfMpuzdHy0XCrJrnNQWScVzYzfOBoMhwNC0BQvMKA0zgklcoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490834;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iHtnIGyxa/loFuFV6ahAjlJ09nqEUE6OxEOC9f478jg=;
	b=d8qCybz9r8KGQ22u8gsN+RO5RzoI9RIqTGEQzsFEbklFaeyXQjoxK5FQ9Z6hTNtGgfgH
	 vi56aGY5txsrzrQHUkK7LF8YeA8/iF1F2zUQwxWb+i6IYJg2TfO+Gfthr9koGKUG3GvcS
	 c0+B/HCfWz4/k89KCIMabdv5C09KuqdD6oFqgPY7G5b9lRcN5SproOAh37xDoqoEyDPWK
	 ExZ5M2i5ArA9mmk6dMc2AW4yr4RwIi8aKtI6TsXZEaM+eqpLrbdiN7X2sHyed8mw9gs23
	 nnMSm1ynRDOP9viqXwR5wO1YA0dfGzpj/tgZyR2QqQkWo15eOEzDVTrTgn0nn4dBTKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QyCNcuS1;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C639606A683;
	Mon, 28 Dec 2026 20:47:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C639606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QyCNcuS1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798490834; x=1830026834;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=iHtnIGyxa/loFuFV6ahAjlJ09nqEUE6OxEOC9f478jg=;
  b=QyCNcuS1LC4H42z3c2a2NrXOsRiHYWpkq8Rz/iXnZPwzbaPJVFag9GH5
   ma6P8CyYWHA7GkzWNp/2xCT3tNh4A7ZpZfUSLBFmjL3zhuiscZOH0mi4U
   2P2hiQf4Zbon12WEG/7n8rUuOUbjLRPnmP2lsdKdRfbXI1TPe+Dq4nvvx
   +Tmt4STkspwvmv8kgwdFRUBFt8c3NHuKEG7xhKd1dKVX/4HPxr/v8kxT5
   NebnWIeEQvQPzIQhZTqAdKYpy21vawug0Mxxe65Q7UpxYC6p2oPYi19nx
   m8VEZwz7Q8kKgWHzz0jvGSCpsr+X+Zb4AhF3nhCp1qu1wwF9eSfyYYYJn
   g==;
X-CSE-ConnectionGUID: 4BHhlLeEQrCulj+ZPRDd3A==
X-CSE-MsgGUID: VWELSXXrStCcE84NOlL38Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7396566"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7396566"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 12:42:58 -0800
X-CSE-ConnectionGUID: HgC27iHeSaWc0g+3yp8/NA==
X-CSE-MsgGUID: zA8fqWHmQAC/SSng/dbqog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="20179429"
Received: from ubuntu.igk.intel.com ([10.102.114.174])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 12:42:55 -0800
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
Subject: [PATCH 2/2] ACPI: PM: Honour StorageD3Enable of the DMA device for devices below VMD
Date: Mon, 28 Dec 2026 23:11:33 +0000
Message-ID: <20261228231133.337933-3-szymon.durawa@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228231133.337933-1-szymon.durawa@linux.intel.com>
References: <20261228231133.337933-1-szymon.durawa@linux.intel.com>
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

Storage devices below Intel VMD have no ACPI companion of their own (at
most the root ports below VMD have one, see vmd_acpi_find_companion()).
Firmware declares StorageD3Enable once on the VMD controller instead
(e.g. \_SB.PC00.VMD0._DSD), so acpi_storage_d3() returns false for them
and the nvme driver keeps the drives in D0 during suspend-to-idle. On
Nova Lake-S desktops with VMD and Modern Standby, this keeps PS_ON#
asserted in s2idle.

For PCI devices, read StorageD3Enable from the companion of
pci_real_dma_dev(), which is the VMD controller for devices below VMD
and the device itself otherwise. Non-PCI devices (e.g. AHCI controllers
bound by ahci_platform) keep using their own companion.

Tested by the reporter on Nova Lake-S (the drive enters D3hot and PS_ON#
de-asserts in s2idle) and on Arrow Lake-S (drives below VMD enter D3 and
resume correctly).

Signed-off-by: Szymon Durawa <szymon.durawa@linux.intel.com>
---
 drivers/acpi/device_pm.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/acpi/device_pm.c b/drivers/acpi/device_pm.c
index d975700936e8..43164b6b9133 100644
--- a/drivers/acpi/device_pm.c
+++ b/drivers/acpi/device_pm.c
@@ -15,6 +15,7 @@
 #include <linux/acpi.h>
 #include <linux/export.h>
 #include <linux/mutex.h>
+#include <linux/pci.h>
 #include <linux/pm_qos.h>
 #include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
@@ -1526,15 +1527,23 @@ EXPORT_SYMBOL_GPL(acpi_dev_pm_attach);
  * Although the property has storage in the name it actually is
  * applied to the PCIe slot and plugging in a non-storage device the
  * same platform restrictions will likely apply.
+ *
+ * For a PCI device, the property is read from the ACPI companion of
+ * pci_real_dma_dev(), which is the device itself unless its DMA is handled
+ * by another PCI device (e.g. an Intel VMD controller, on which firmware
+ * describes the policy for all devices below it).
  */
 bool acpi_storage_d3(struct device *dev)
 {
-	struct acpi_device *adev = ACPI_COMPANION(dev);
+	struct acpi_device *adev;
 	u8 val;
 
 	if (force_storage_d3())
 		return true;
 
+	if (dev_is_pci(dev))
+		dev = &pci_real_dma_dev(to_pci_dev(dev))->dev;
+	adev = ACPI_COMPANION(dev);
 	if (!adev)
 		return false;
 	if (fwnode_property_read_u8(acpi_fwnode_handle(adev), "StorageD3Enable",
-- 
2.43.0

