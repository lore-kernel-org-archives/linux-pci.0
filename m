Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621574;
	b=GALBtu3Os/1Nzqh4omC4Xz3m6FvyN4BDPT+asNEgRiUAWQYozCi1MERancbhcDVvVoQF
	 7vcmaTnxevYQ+JIucTiG/5y3INR7YdHarICP2SUnKqSIIekDCpItBMwI60llXzRuPfqbL
	 IWcsw6Sv3iRMlhra18IcFngcxdvZKvX3HgED0zvJAgcIwNmaxK1E/eyIFJYCg5J+T9L6g
	 nL4PvtQZUgXrwu0lFe9SvdM1wdrizKz5MU57tnVsGWe3PRjM4mHvCKMZ0SJHqfJIexK9f
	 BfqgqJLvbs2zP8BQv0/GOiyyJXMGYabLsGAnjRFrTu6QAYxtt9aeZN1DuBXkJxEZ0cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621574;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rzVKwq6dJr+dy43R9s0yZ/BjMCLh6JyLqr86Tf/OxNw=;
	b=JnlnuYw9ysPFdTAmWan772lwDfVS6+CqQiVeKsPsp9+ze6b6F9YItdsKRZhtsamW/psq
	 30gr1D7MuiQm/J1UjhjS37/9uQWpPwnl4zcHjMwlm7GKvrOB4SA7SjTxtyq5wMFpEAdLE
	 ZdqYc1geT8EmWe+UqgB2unf+csM38UF8rd0Xl5hqVkETsGZoc0wZIoY5C+6eQiSE7Rj46
	 rxBr+42CxCH10ez1jeAYICYdflswH3l5kyQLuWeEEC6nZTqAGrAPaj2YaQ9XhIZC0S21y
	 9dwOHRuE8onxwClqLDKNhs7F12HDS53T/Ii5fgpR3f4ETOLfgH0Aw4kYXOTEHVNfZvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I6FyJlE5;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AABE9606A31F
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 05:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AABE9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I6FyJlE5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796621573; x=1828157573;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=rzVKwq6dJr+dy43R9s0yZ/BjMCLh6JyLqr86Tf/OxNw=;
  b=I6FyJlE5LtkgW3qhoDpIbnAuxITdRbQ4e3g1HkZG3SivdMVoQ7pC/w3M
   TR3AUmQrmDlsa/w2aQWR8Jy8lUbsKwWC5JuTuEfUedKKwFZVD+x/sjq32
   ftn0VxlOjnHvw+C7Buzl0r3rO3Xnbtv3+M5003OUxybN1j8TyH/siot7O
   fhAjBrOUV75kc/ZiK0UM3yjJrrfemqKn3WY3oGky3/SiAxKFwAJXLUA1G
   dP3myKAag9UOSL1XCc1xAn+UPnkQ74kpeTzuQmpoinKPwbimh3fdQWgzK
   Qhlc2xGnEqJYaNGsoaILzgM6XN7W590SamSAdzj8wEu/0TsJKqhnLkui7
   g==;
X-CSE-ConnectionGUID: kjyef5okRnOoImPGXx9kKQ==
X-CSE-MsgGUID: hQxGb3v7QMiXaogD5fA+Wg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5533041"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5533041"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 21:32:52 -0800
X-CSE-ConnectionGUID: qL1Ldev8THaorVJQykoHkw==
X-CSE-MsgGUID: 9d1JuVDdQaKLioc5cileJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14943570"
Received: from rtauro-desk.iind.intel.com ([10.190.238.50])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 21:32:48 -0800
From: Riana Tauro <riana.tauro@intel.com>
To: linux-pci@vger.kernel.org,
	helgaas@kernel.org,
	lukas@wunner.de,
	dave.jiang@intel.com
Cc: riana.tauro@intel.com,
	anshuman.gupta@intel.com,
	aravind.iddamsetty@linux.intel.com,
	mattc@purestorage.com,
	sathyanarayanan.kuppuswamy@linux.intel.com,
	yurypm@arista.com,
	terry.bowman@amd.com,
	intel-xe@lists.freedesktop.org,
	raag.jadav@intel.com,
	badal.nilawar@intel.com,
	soham.purkait@intel.com
Subject: [PATCH] PCI/AER: Make pcie_aer_is_native() a static inline helper
Date: Mon,  7 Dec 2026 11:02:37 +0530
Message-ID: <20261207053236.250114-2-riana.tauro@intel.com>
X-Mailer: git-send-email 2.47.1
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

Commit 49f776724e64 ("PCI/AER: Export pcie_aer_is_native()") exported
pcie_aer_is_native() to the "CXL" symbol namespace so that the CXL
driver could check whether the operating system owns AER.

After the rework in [1], the helper is a trivial wrapper around the
native_aer flag of the host bridge. There is now a use case outside of
CXL: Xe driver needs to check whether the OS owns AER before programming
the AER registers of a device directly [2].  Requiring such drivers to
import the CXL symbol namespace for a generic PCI check is not
appropriate.

As suggested by Lukas Wunner in [1], move the helper to <linux/aer.h> as a
static inline bool function so that any driver can use it without a
namespaced export.

[1] https://lore.kernel.org/r/6a21637111397810d75679d1ca597766f3bf5605.1790531238.git.lukas@wunner.de/
[2] https://lore.kernel.org/intel-xe/20261203174452.1398280-5-soham.purkait@intel.com/

Suggested-by: Lukas Wunner <lukas@wunner.de>
Signed-off-by: Riana Tauro <riana.tauro@intel.com>
---
 drivers/pci/pcie/aer.c |  8 --------
 include/linux/aer.h    | 10 ++++++++--
 2 files changed, 8 insertions(+), 10 deletions(-)

diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
index 1973b6eba6b3..28c2abc024e9 100644
--- a/drivers/pci/pcie/aer.c
+++ b/drivers/pci/pcie/aer.c
@@ -259,14 +259,6 @@ void pcie_ecrc_get_policy(char *str)
 }
 #endif	/* CONFIG_PCIE_ECRC */
 
-int pcie_aer_is_native(struct pci_dev *dev)
-{
-	struct pci_host_bridge *host = pci_find_host_bridge(dev->bus);
-
-	return host->native_aer;
-}
-EXPORT_SYMBOL_NS_GPL(pcie_aer_is_native, "CXL");
-
 static int pci_enable_pcie_error_reporting(struct pci_dev *dev)
 {
 	int rc;
diff --git a/include/linux/aer.h b/include/linux/aer.h
index 043ee76b6f53..ae9c57706026 100644
--- a/include/linux/aer.h
+++ b/include/linux/aer.h
@@ -9,6 +9,7 @@
 #define _AER_H_
 
 #include <linux/errno.h>
+#include <linux/pci.h>
 #include <linux/types.h>
 
 #define AER_NONFATAL			0
@@ -62,14 +63,19 @@ struct aer_capability_regs {
 
 #if defined(CONFIG_PCIEAER)
 int pci_aer_clear_nonfatal_status(struct pci_dev *dev);
-int pcie_aer_is_native(struct pci_dev *dev);
+static inline bool pcie_aer_is_native(struct pci_dev *dev)
+{
+	struct pci_host_bridge *host = pci_find_host_bridge(dev->bus);
+
+	return host->native_aer;
+}
 void pci_aer_unmask_internal_errors(struct pci_dev *dev);
 #else
 static inline int pci_aer_clear_nonfatal_status(struct pci_dev *dev)
 {
 	return -EINVAL;
 }
-static inline int pcie_aer_is_native(struct pci_dev *dev) { return 0; }
+static inline bool pcie_aer_is_native(struct pci_dev *dev) { return false; }
 static inline void pci_aer_unmask_internal_errors(struct pci_dev *dev) { }
 #endif
 
-- 
2.47.1

