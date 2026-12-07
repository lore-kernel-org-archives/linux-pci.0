Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.13.118.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625854;
	b=Xt65SAVTEaT41EOTakeQ7L2xcTJHFhsyG+sRJcBoeOSwthPmpqdTHkUXyeisEB32diJd
	 Y1v7cBMxd1GZlMtKESKku64Bft3nbt90sOCvWlkWj29IvFbN2TVrCLRDZooSdR0phxcMB
	 rJeU2thWHJDTzy3Dplg9jzsP8nm1WU4AC80WhKVCNoYTFepEks3VefRfmF+TrXSSdhv8J
	 pTbF8hEXZy2qG53nf7T7jJktkp7pjCZfODrJyfTDx1Mz886eoXacDkV21CLsW3SAaXjET
	 lVTTI9bKuFvvGplIcQjRc5XJeGiHcj7ZFMPHDU8v1dE1jmYZIXwzZbHCTheizLiv21w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625854;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=49tAvGe2OaBKeqwjagLWyzC8NjHAMZv24zYgKVtxTFo=;
	b=QwTpgqrAlsq6AKgRGiuTPf5QFs21cgCavKhHRL8iVlzLXRR6US+4mviYoYMqIEOqFWmI
	 7AQ881fvlKW8mIQK0Pl4aBKjT7BjLFr08D4cVK/bLugC0hcjXlhuHRkEN8mPfZSCJLVhm
	 kpdxjthq4dhz0ej1SpfKAmVm7wX6HTm2K0V2iX0yie01iVOlTlgmfY8XwvWaqEyucz9HN
	 ZWITig4TQXIs2Ss/U45g8RfS+0E+/QOhFPtWj0oWuIfHJgIpNFhbO6Tvm7n7+G6Okxojl
	 0q8fvtHgmiVPveWKQdCqAu1ExhS0OCH5Ym32x9tRm6NnLGbpKgBzkoB3XfMKJo8kgNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=asrmicro.com;
	spf=pass smtp.mailfrom=asrmicro.com;
	arc=none smtp.remote-ip=210.13.118.86
Received: from spam.asrmicro.com (asrmicro.com [210.13.118.86])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 585BD606A31F;
	Mon,  7 Dec 2026 06:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 585BD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=asrmicro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asrmicro.com
Received: from sh-exch01.asrmicro.com (sh-exch01.asrmicro.com [10.1.24.97])
	by spam.asrmicro.com with ESMTPS id 6B76hxnF015261
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 7 Dec 2026 14:43:59 +0800 (GMT-8)
	(envelope-from xianhutan@asrmicro.com)
Received: from asrmicro.com (10.26.130.183) by sh-exch01.asrmicro.com
 (10.1.24.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_RSA_WITH_AES_128_CBC_SHA) id 15.2.1748.39; Mon, 7 Dec 2026
 14:44:02 +0800
From: <xianhutan@asrmicro.com>
To: Bjorn Helgaas <helgaas@kernel.org>
CC: <linux-pci@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <lukas@wunner.de>, "Rafael J. Wysocki" <rafael@kernel.org>,
        Xianhu Tan
	<xianhutan@asrmicro.com>
Subject: [PATCH v3] PCI/PM: Reject invalid PMCSR when checking PME status
Date: Mon, 7 Dec 2026 14:43:58 +0800
Message-ID: <20261207064358.1565299-1-xianhutan@asrmicro.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206000451.GA1174821@bhelgaas>
References: <20261206000451.GA1174821@bhelgaas>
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
Content-Type: text/plain
X-ClientProxiedBy: sh-exch01.asrmicro.com (10.1.24.97) To
 sh-exch01.asrmicro.com (10.1.24.97)
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:spam.asrmicro.com 6B76hxnF015261

From: Xianhu Tan <xianhutan@asrmicro.com>

pci_check_pme_status() reads the PMCSR and checks the PME_STATUS
bit without validating the value read from the device.

If the device or its upstream bridge is inaccessible, a
configuration read may return all ones. Since bit 15 of 0xffff
is set, the PCI core incorrectly interprets the value as an
asserted PME_STATUS bit and reports a spurious PME event.

This can cause an unnecessary runtime resume of a suspended
device.

The issue occurs in pci_pme_list_scan(), which scans devices
on the PME list and calls pci_check_pme_status() to check
their PME status.

Use PCI_POSSIBLE_ERROR() to reject an invalid PMCSR value
before checking PME_STATUS.

This also prevents writing the invalid PMCSR value back to
the device when clearing the PME status.

Tested on:
- ARM32 platform with PCIe endpoint.

Test cases:
- PMCSR read returns 0xffff: no false PME event is reported.
- Normal PME status handling remains unchanged.

Signed-off-by: Xianhu Tan <xianhutan@asrmicro.com>
---
v3: Drop the platform-specific D3hot/L1 description from the commit
    log, which was misleading (Bjorn Helgaas).
v2: Use PCI_POSSIBLE_ERROR() instead of open-coding the 0xffff check,
    and drop the return value check of pci_read_config_word(), since the
    PCI core already sets PCI_ERROR_RESPONSE on failed config reads.
    (Lukas Wunner)

 drivers/pci/pci.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 7c6f2aba8144..29ef31411dc8 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -2331,6 +2331,9 @@ bool pci_check_pme_status(struct pci_dev *dev)
 
 	pmcsr_pos = dev->pm_cap + PCI_PM_CTRL;
 	pci_read_config_word(dev, pmcsr_pos, &pmcsr);
+	if (PCI_POSSIBLE_ERROR(pmcsr))
+		return false;
+
 	if (!(pmcsr & PCI_PM_CTRL_PME_STATUS))
 		return false;
 
-- 
2.34.1
