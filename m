Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.13.118.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796193016;
	b=FwNJs7qLN17nw1ejCMUotUVj1AePARikN9Cpxmwjfqg7qloJSRBUNLL9A+/AkRrli388
	 a78pEErYSk3SUdRImQc7kASHUMcejjjYj6k3tP2YZj4jv8PMbloB9Iv+6y/DdU67zSqC9
	 UBfFU6ltX7YkkkKI6radrjGjPm2cakS+1xDANed1sqyQsnijFVzd42n2k1fjPfmKIAE0U
	 0uxtFzVzlukC2OcvIjr/HD7X3Xx9UTBEBz9+Uq4lhVa4dLTxWGW7ZopKDNjIWxCckBESq
	 sTHl0E7jxhgXuwm+aAfwr3Jrx7WSC5eb5D7mlNgYvtMt4m/mfb+qFcVCamuGDujkjyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796193016;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=9+Czo/EE0pzyU3iG8V+nwraeIJyPxAHyrnLufQsBZYU=;
	b=QrZv40J3vzzkMA5kcTkUQmnprLxK33TP5h26dGrDEp/yJHeM+ECkylUKviMra3fZf56e
	 sUWWskRzlT55MdwlC7e4Rmw6r8ax1si1x/NIvqGCExB8Sn0YmayKnKyZN8ReL0TUll+Fx
	 yBJFE4iyXBBtsq9xMrvKoJN9anYJFKjGBajAN+1AoZ7f4CMAs2d/qQ8eKsfV2BTc9lLvZ
	 tAT0CX0tV9IPpAaMqj+FbeXpt5Zb4VCBp7uzPddN1dJYal2ZBXXWTcH5zaWaDWdr8YN62
	 TJR7vEH5O12KyOW/tL1cHZCZl8Y6Tq/j21yJ5x299Qgn8Bs9INUgGzDHBQ7wEJr45gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=asrmicro.com;
	spf=pass smtp.mailfrom=asrmicro.com;
	arc=none smtp.remote-ip=210.13.118.86
Received: from spam.asrmicro.com (asrmicro.com [210.13.118.86])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD3A9606A31A;
	Wed,  2 Dec 2026 06:30:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD3A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=asrmicro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asrmicro.com
Received: from sh-exch01.asrmicro.com (sh-exch01.asrmicro.com [10.1.24.97])
	by spam.asrmicro.com with ESMTPS id 6B26TxID078240
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 2 Dec 2026 14:29:59 +0800 (GMT-8)
	(envelope-from xianhutan@asrmicro.com)
Received: from asrmicro.com (10.26.130.183) by sh-exch01.asrmicro.com
 (10.1.24.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_RSA_WITH_AES_128_CBC_SHA) id 15.2.1748.39; Wed, 2 Dec 2026
 14:30:01 +0800
From: <xianhutan@asrmicro.com>
To: <linux-pci@vger.kernel.org>
CC: <bhelgaas@google.com>, <lukas@wunner.de>, <linux-kernel@vger.kernel.org>
Subject: [PATCH v2] PCI/PM: Reject invalid PMCSR when checking PME status
Date: Wed, 2 Dec 2026 14:29:59 +0800
Message-ID: <20261202062959.3519241-1-xianhutan@asrmicro.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <aw6fVxkpUjuD3zV5@wunner.de>
References: <aw6fVxkpUjuD3zV5@wunner.de>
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
X-MAIL:spam.asrmicro.com 6B26TxID078240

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

On the affected platform, reading the PMCSR after the device
enters D3hot with the PCIe link in L1 returns 0xffff, causing
the PME scan to trigger a false PME event.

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

