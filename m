Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.34.181.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798529346;
	b=pm/mp72vSVda9Spaj2tVcfa7agdeSOXxcJ7aiMr1bJ01o4VREP/678fTCXy3ftOUCYV0
	 Tk3ud3mhdyi7mre8tIDGonjIV98JBJ7RK6pZ9MB2ZKG/iwUFmeu+XV8wv9dDzNSqsCLOd
	 cmQNNJjQk4jsehpW9bQ6QBLs3rvo72+mSCormnk2XUBukY5cZ9kARdTXbwuu+2ol/ICuj
	 fGlgnIkd9FPgx4bXY/SOM+FylHl7yKY0GmBt5hac/ZF20H2H3vOmvcwEMVEUnjh53zIBk
	 AWwjOQjQBBY7zs4wsIYphx55FrYg/M6Kg3BKQg5WycjCPcLp88p+2LtCauT8YEo4kOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529346;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=uT0IycrBBhOntMLrKFHGBkp9+EdrnNJLUiHQO3WSTEU=;
	b=ViWydsSbBjuXp1LVaZHQsj7Od5ALeSHoglnGmEr4bltV6X8lhULF+QqhQ3Arq3fYU37K
	 vNZ2GLMkf11FWxUzYCXNQK433ODRvDegBX8aTvY+LsmwDTywMeS/vZ1JwlVhAHELBOce7
	 4MzKvmfn5/ORNkks00NVaPUF4z0j5F4KNCdEk2AKHtN8jnQi5mvnYxwIxlT5uWHDLbklh
	 qne7SYOAQw3O+Fa8TwdgIL2eLpsoaceebuwypTP1PlFmTZv7Uvd1ntAX5RLLg1Gaoxlar
	 JRvQPchHnVw3VuiK8FUMs3lS8Xhqq6uv9+LgmisI7DGRyZiH78qMnz0XgHyBI5jq5PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=nfVxea5j;
	arc=none smtp.remote-ip=52.34.181.151
Received: from pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.34.181.151])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF40A606A31F;
	Tue, 29 Dec 2026 07:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF40A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=nfVxea5j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798529345; x=1830065345;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=uT0IycrBBhOntMLrKFHGBkp9+EdrnNJLUiHQO3WSTEU=;
  b=nfVxea5jy1jW6aD2yEx3xU+JhlfwBx0yZhuQcdkeH8sltxZ10bIXlAhf
   6teDnK9drPB/bb53WkQfeCCBzz3wQdJTQBW9L0adJ/2jikeelqaCZZ4Lg
   z5bKN8Lv8c0tCfthH4W0Mnqmc3isKHcziEP4hB/VlzjlszCpm/k1rRvRJ
   J7lBhasAj5RfTYPbExqt04GF7XpE3tzBIR8NLtpoCMmhvt1oTulkI5DYm
   N0Ys1fWnvyyei21+l2r2xRJG/09umYaFN7AoaMyz7KxFui9gJl6Hkjc0f
   ad2VNQJFCsijAhCl94oSBPex02xLKhc5uY9+ZY7acT+u7POTQCbeMwYQz
   A==;
X-CSE-ConnectionGUID: Is6lKbCLQd26CfrLrsmBsQ==
X-CSE-MsgGUID: aD+KisgdQVC6xB1Xi4Mzxg==
X-IronPort-AV: E=Sophos;i="6.29,133,1794873600"; 
   d="scan'208";a="38313754"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 07:29:03 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:2211]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.8.226:2525] with esmtp (Farcaster)
 id 341d43bf-8066-4ade-84ef-9c546d6e34bb; Tue, 29 Dec 2026 07:29:03 +0000 (UTC)
X-Farcaster-Flow-ID: 341d43bf-8066-4ade-84ef-9c546d6e34bb
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 07:29:03 +0000
Received: from dev-dsk-avivb-1a-8cc559d6.eu-west-1.amazon.com (172.19.102.34)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 07:29:01 +0000
From: Aviv Bakal <avivb@amazon.com>
To: Bjorn Helgaas <bhelgaas@google.com>
CC: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, "Lukas
 Wunner" <lukas@wunner.de>, Kuppuswamy Sathyanarayanan
	<sathyanarayanan.kuppuswamy@linux.intel.com>, Bjoern Doebel
	<doebel@amazon.de>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Zeev Zilberman <zeev@amazon.com>
Subject: [PATCH v4 0/2] PCI/PM: Keep hotplug ports that can't wake from D3hot out of D3
Date: Tue, 29 Dec 2026 09:28:52 +0200
Message-ID: <20261229072854.2096869-1-avivb@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261216120436.3025160-1-avivb@amazon.com>
References: <20261216120436.3025160-1-avivb@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

d4c79b63d82d ("PCI: Allow D3 for native hotplug-capable Root Ports on
non-x86 platforms") lets native pciehp ports runtime suspend to D3hot
on non-x86. The PCIe switch ports on AWS instances advertise PME from
D3hot but do not send it, so hotplug events such as an ENI attach are
lost on Graviton. x86 keeps the old logic, so the problem does not show
up there.

Patch 1 keeps native hotplug ports that cannot signal PME from D3hot
out of D3. Patch 2 clears PME from D3hot/D3cold on the Amazon switch
ports in a FINAL fixup and recomputes bridge_d3.

Changes in v4:
- Replace the EARLY no_pme_d3 marker with a FINAL fixup that clears
  the D3 bits in pme_support and recomputes bridge_d3, and drop the
  no_pme_d3 patch (Lukas Wunner).
- Drop the comment above the bridge_d3 assignment in pci_pm_init()
  (Lukas Wunner).

v3: https://lore.kernel.org/all/20261216120436.3025160-1-avivb@amazon.com/
v2: https://lore.kernel.org/all/20261116165110.2773301-1-avivb@amazon.com/
v1: https://lore.kernel.org/all/20261115171831.1498006-1-avivb@amazon.com/

Aviv Bakal (2):
  PCI/PM: Keep hotplug ports out of D3 if they can't signal PME from
    D3hot
  PCI: Add quirk to ignore PME from D3 on Amazon PCIe switch ports

 drivers/pci/pci.c    | 11 ++++++++++-
 drivers/pci/quirks.c | 15 +++++++++++++++
 2 files changed, 25 insertions(+), 1 deletion(-)


base-commit: 23c62304dde29abe92013d85910d03a77dada35d
-- 
2.50.1

