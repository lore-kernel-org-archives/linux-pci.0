Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490833;
	b=jriB3y8dBfiJsXZEghoNtdlmS4gARuTAwq+aNYbpwXzAXOjnSaXfBzKAV6zZg74CFPOS
	 8Vh77oZKz0cTLUJe+reQROV3swOHZfg4j+cCGaWIe33k/q2JbiNVdyWrzONTI8Ho3SnBP
	 t6bpt4DkNWEH38GAAcCC8ShpNq5tZ2fxFpIJ8qd98SGVsgD25uowGgP4VsWmo1ryx2FcK
	 1MRnKUND9aXBHoz5/O+3VZ7t/jPYfMmuCBQjpv+8bfS+x/Th1RGs56L7nSrtQLF//g79y
	 VnIkspNmRHWChNGcP4pBNV9xSls/VTLk2Tun0/luYAq8f90x6X19z//2AtF0xEqwmXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490833;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FKkSldHVgajy43jCPHGYhnlE0tQfpPWKUDEL7SARmd4=;
	b=YW0CfiujHXiFw3wV1Waf08VwDFzP7d0NZN3TiIBI/KfeKsP24yHCwc5XWt2FAp2RQZAt
	 x+IZRzk4nivgONqujDm9FEEnCYIsTdr1Rja4i2kNSVoRoKDpWojFWUKPYY6mjusKOXMRw
	 YiLEp0v17xY92SlPff3nlYEFsJlttF5Q/DEvDMJiXJ74IvfZ8xl0ZA5sTiEHGYMGmt02b
	 SpERakleqk+N6I8oEca9IurjIibce83rdULGqvmqT+5kp63jwzBGEPlACCuOPeGmbKKwZ
	 DrnZVH4hRfCz2FCsJhSXiy26BI+HcBzGylKiklzW/2OUlX/k14tbspjMTpzq9bZHucw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fd+WBsk4;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55AA7606A684;
	Mon, 28 Dec 2026 20:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55AA7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fd+WBsk4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798490833; x=1830026833;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=FKkSldHVgajy43jCPHGYhnlE0tQfpPWKUDEL7SARmd4=;
  b=fd+WBsk4sTzba1NW311HnvNcBp1NntsSYeLboEI1cTMFNMqe0BDpRPM9
   6CJBnbnk0ctfKkuXD/H+px6hOmmAj6TqCMQ3NoWhOYiLEM5S6+r5t3f9F
   ywQJfXCwRFEL+HKo11fU2F/3rxQ9gQ0GFCWNQNtvVjV+2dFqj2W9URoIH
   8AHMt3GwmcjMasL86O/LnefPxJX+2QVjhUjufBmJ+0YTM1lxckmq3XIWn
   Gywxfchkla81TcAJxgLoynFyn5BCd9NH9bafkwXo/g4ZZfW2C/482RzUM
   m8vcYwdNdGo70lJZ4fUMqyIMb12rVWyP8XdWruU81YrXmtTEzLS2YC7fY
   A==;
X-CSE-ConnectionGUID: GULZxaQISRCc5qzjwJVEWA==
X-CSE-MsgGUID: ESUqdZO0Qr2Q7VB3wbYK4g==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7396551"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7396551"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 12:42:55 -0800
X-CSE-ConnectionGUID: mNVqNjuSSOyuJpPAiqqUCg==
X-CSE-MsgGUID: iP6+JVOjRv+jiWGG/Vl7bw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="20179426"
Received: from ubuntu.igk.intel.com ([10.102.114.174])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 12:42:53 -0800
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
Subject: [PATCH 1/2] PCI: Add pci_real_dma_dev() stub for CONFIG_PCI=n
Date: Mon, 28 Dec 2026 23:11:32 +0000
Message-ID: <20261228231133.337933-2-szymon.durawa@linux.intel.com>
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

pci_real_dma_dev() is only declared for CONFIG_PCI=y, so callers outside
the PCI core that are built with CONFIG_PCI=n have to wrap it in #ifdef.

Add a stub to the !CONFIG_PCI section which returns the device passed to
it, matching the default (__weak) implementation. This allows
acpi_storage_d3() to use it without #ifdef in the next patch.

Suggested-by: Lukas Wunner <lukas@wunner.de>
Signed-off-by: Szymon Durawa <szymon.durawa@linux.intel.com>
---
 include/linux/pci.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/linux/pci.h b/include/linux/pci.h
index 4c1b1e557a60..0b0eda10d72e 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -2301,6 +2301,11 @@ static inline unsigned int pci_irq_type(struct pci_dev *pdev)
 {
 	return 0;
 }
+
+static inline struct pci_dev *pci_real_dma_dev(struct pci_dev *dev)
+{
+	return dev;
+}
 #endif /* CONFIG_PCI */
 
 /* Include architecture-dependent settings and functions */
-- 
2.43.0

