Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860737;
	b=y1/Fk1LBYUWCautNbY9K7TzONa1KC2L2KhMcIFPML0FN/oTtayXFfkQWrZE9muUQQ+Pz
	 frtdmOzYpoTnJKjH5RHALy4zras4U+JhFaO2ETD9V1MSwpnVLONmpWwzhtBxYBdheYlaC
	 oaT3bERus6nFuYU4wViCqpk5xACQeN8rkQBax1BG9p3Bk1OyOxXYxHKRnBQKR/dUZBwHR
	 zM+NrpLjeDXHd2PJrGfZSyfnbhIkAOucA5tqNqOvCXqXY55Dc5GC1JyYDxOOOHi4RaeAW
	 xnvDd8PTRMFxAEqX9J8xHtb6en2w5avhe8tSThwYokfloXgbm7400ed7AvjX+AHpjIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860737;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mU6zos76yajNjnbJ+zjfHura5+XpG2Vui9LpPwTvi3c=;
	b=gXz/3bFegx/USnMHXBQM3RYScCo8CCm1Q9VCEFQM3hIYvH1Es3SLBYrzvSkgyr22oG00
	 nm2eIPp4z8CS3pFTA+zgipbqGSPP5NH1iBf4s7qYwfJv+FaanpNH/beyWhvQut6TX4vSH
	 8VavHK8dQw3sJjE+H48Cq/HlReAxrK/eKEc2aw0ih026U7WCpAlmppWRzu+1jlPwLDpjg
	 /fjIk4vRuxpbRLycmU/FdBHmNM82QA9Qi3aC/s4ilkvkIl1DalgX2Mc6ju68n0U56Y0z/
	 ToCx9FwadfHQigLrRc6TAMoEV8DEDhcUVXfEfY/T8FX99rnGlHF9ED13o2YnYe6ypTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mBYxqGcs;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC112606A31A;
	Wed,  9 Dec 2026 23:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC112606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mBYxqGcs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796860738; x=1828396738;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=mU6zos76yajNjnbJ+zjfHura5+XpG2Vui9LpPwTvi3c=;
  b=mBYxqGcskOs7xgDbEaCvOv1s0Aj0urF343LnLmIUdh1VgztPA3XLjX8d
   pHchhXWjJLCKMyjXdeymm7AA1EZZnE1StlIkEmubUV3xMtIEn0g6Mz1Tp
   w91h1tuXmNcYH1DWesJSSTWorOfY9oc06qMBKw15mZCLxQCxuLctYjXQC
   QM+eSe+j1a1h8DhhHbytYhD0MyW/k3X4cj75d4sMPTR6Yu5tQFPUaERhK
   uDd04UI78mGoMeRlyRq3C22TmbB6SihDoSaMpxdJzAc2pcckMxojtSRsc
   UbBtTucdzkKoKTkv+gTzVXxFwAquaPeNTZ7yXsAW31mWtAFIO1Uxub5Qg
   A==;
X-CSE-ConnectionGUID: m7Ad6OTsS/CyDGCE+I1gbQ==
X-CSE-MsgGUID: 4LoV+CE/QDKJjPVc2huqnw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5769550"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5769550"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 15:58:57 -0800
X-CSE-ConnectionGUID: HEgZQi6uRlCq+gjfBjd1dg==
X-CSE-MsgGUID: DMF4401AQ2+YI00bKubYng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15301192"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.65])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 15:58:54 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	stable@vger.kernel.org,
	Yang Siyuan <hsyysy@163.com>
Subject: [PATCH 1/1] PCI: Restore resource when firmware address is outside bridge windows
Date: Thu, 10 Dec 2026 01:58:47 +0200
Message-ID: <20261209235848.2707-1-ilpo.jarvinen@linux.intel.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pci_revert_fw_address() moves the resource to the firmware address and
clears IORESOURCE_UNSET before looking for a parent resource. When the
device is behind a bridge and no bridge window contains the firmware
address, it returns -ENXIO and leaves the resource at the firmware
address without IORESOURCE_UNSET, although nothing was assigned. Only
the conflict path restores the resource.

Restore the original range and IORESOURCE_UNSET on both failure paths.

Fixes: 0e3281839742 ("PCI: Sanitise firmware BAR assignments behind a PCI-PCI bridge")
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: stable@vger.kernel.org
---

Cc: Yang Siyuan <hsyysy@163.com>

 drivers/pci/setup-res.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/pci/setup-res.c b/drivers/pci/setup-res.c
index 376f09630a4a..0aed0cdca1af 100644
--- a/drivers/pci/setup-res.c
+++ b/drivers/pci/setup-res.c
@@ -206,6 +206,7 @@ static int pci_revert_fw_address(struct resource *res, struct pci_dev *dev,
 	struct resource *root, *conflict;
 	resource_size_t fw_addr, start, end;
 	const char *res_name = pci_resource_name(dev, resno);
+	int ret;
 
 	fw_addr = pcibios_retrieve_fw_addr(dev, resno);
 	if (!fw_addr)
@@ -222,8 +223,10 @@ static int pci_revert_fw_address(struct resource *res, struct pci_dev *dev,
 		 * If dev is behind a bridge, accesses will only reach it
 		 * if res is inside the relevant bridge window.
 		 */
-		if (pci_upstream_bridge(dev))
-			return -ENXIO;
+		if (pci_upstream_bridge(dev)) {
+			ret = -ENXIO;
+			goto restore;
+		}
 
 		/*
 		 * On the root bus, assume the host bridge will forward
@@ -240,12 +243,16 @@ static int pci_revert_fw_address(struct resource *res, struct pci_dev *dev,
 	if (conflict) {
 		pci_info(dev, "%s %pR: conflicts with %s %pR\n", res_name, res,
 			 conflict->name, conflict);
-		res->start = start;
-		res->end = end;
-		res->flags |= IORESOURCE_UNSET;
-		return -EBUSY;
+		ret = -EBUSY;
+		goto restore;
 	}
 	return 0;
+
+restore:
+	res->start = start;
+	res->end = end;
+	res->flags |= IORESOURCE_UNSET;
+	return ret;
 }
 
 resource_size_t pci_resource_alignment(const struct pci_dev *dev,

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.47.3

