Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.12.53.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422689;
	b=ETMvH5umZIKFgY5VFKTSwplW1tP1RXDZ3rBWzRO/nZj7ti6qXvNqg8ORB+FcI8PowBRp
	 ZhvvJ4YGNWG2huUYOIA2U8ELzeq77+78PwS2wlZ4SfaqPN7SbehFNm8FLTI8vMftCvtY4
	 EzFOgw98IUq+rr6ipDubw8zdK0px8tiTqkhM1KdZkOCiktlNWUbqLg4xD/qTTYuKRsTdj
	 WLNv9xQNU5rvX/oP5PsECTGfeSuDauINHNzpe7+vXVz6jUt9JZXxjJUZTAzrvM/4s+tB9
	 YEM2s5pNKdKRBjuYjfhmmkCR1iPw8N+1ADzyodD2REvcnm3hPamG69kbaaD8g1MbxSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422689;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=qC0H+6oKYczYX8Q3s1DBscsEwMdaeLYnkxC2gY7sCAU=;
	b=oWpYN4Dtioplafr1eQiuSnjz6hYNT5lIfy0YaxnIDxkd/SNm85gWb4F6Lwg0CMV36J/g
	 ORdxpXhC2dzkbTb/+/Q6rGyMBVttRqVbCDHUS+RXAFFFdJWw1hlKPtpk4HFk5e0+WO6he
	 OkP2Q42ft6UJ1jFFAA/MT9d2hdTwixAwig+OoMNTrSjf2y0tsAwYBa9e7Bpy4wEg9TpcR
	 8q4qvgctkWimNj92tDE/UGcctveIwzkDdMK8Y9WRUZHG6QgZD0EudHwoB0knYaVn1HOJ2
	 qrcershUKSa04+jLK2ZTtomE3LlKj/qLsc5KhpmTebtav4nY9db5QMLqKmYHXQVKFpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Mdo5+Tsk;
	arc=none smtp.remote-ip=52.12.53.23
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.12.53.23])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D7B606A68E;
	Wed, 16 Dec 2026 12:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01D7B606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Mdo5+Tsk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797422689; x=1828958689;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=qC0H+6oKYczYX8Q3s1DBscsEwMdaeLYnkxC2gY7sCAU=;
  b=Mdo5+TskwB+klzht5oLMDnXIw2iQPf29mAc1WJVj8NP8gcZz7kFq78rA
   mV2VjsYjnTT41AJUP2bc9h2O02Y+dastv8iatglpD7hk2FOC9FCQ708zb
   rBB173xNaVtPxyK7wvsLGSfQrzLhcd4+qr7exMpl4+5p0Ij6O4jXihyOR
   AwdTiyksKMWp70/EK2t/HSaSeeFAIIyBKFbDxALnGtFHPYkjRYQys5TAM
   x4FXGwWXOFTEv5qq5nhJkHW7WMXWv4YgWphnQxPDrgpH7cJFKwtN8aJOj
   c3I1UKzcCiCyS9st1EYuDkKlinqknM6UWE6I+KFDO5K7XCnBvL/P1dbo8
   g==;
X-CSE-ConnectionGUID: EsDgoCmwSL20uip9SpXCOg==
X-CSE-MsgGUID: Je0QoHoVSn6UsjsrUevPPg==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="36977752"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 12:04:45 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:3972]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.62.218:2525] with esmtp (Farcaster)
 id e472e750-7d8f-4e1c-b41f-27b023f64b65; Wed, 16 Dec 2026 12:04:45 +0000 (UTC)
X-Farcaster-Flow-ID: e472e750-7d8f-4e1c-b41f-27b023f64b65
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 12:04:44 +0000
Received: from dev-dsk-avivb-1a-8cc559d6.eu-west-1.amazon.com (172.19.102.34)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 12:04:43 +0000
From: Aviv Bakal <avivb@amazon.com>
To: Bjorn Helgaas <bhelgaas@google.com>
CC: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, "Lukas
 Wunner" <lukas@wunner.de>, Kuppuswamy Sathyanarayanan
	<sathyanarayanan.kuppuswamy@linux.intel.com>, Bjoern Doebel
	<doebel@amazon.de>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Zeev Zilberman <zeev@amazon.com>
Subject: [PATCH v3 0/3] PCI/PM: Keep hotplug ports that can't wake from D3hot out of D3
Date: Wed, 16 Dec 2026 14:04:33 +0200
Message-ID: <20261216120436.3025160-1-avivb@amazon.com>
X-Mailer: git-send-email 2.50.1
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
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

d4c79b63d82d ("PCI: Allow D3 for native hotplug-capable Root Ports on
non-x86 platforms") lets native pciehp ports runtime suspend to D3hot
on non-x86. The PCIe switch ports on AWS instances advertise PME from
D3hot but do not send it, so hotplug events such as an ENI attach are
lost on Graviton. x86 keeps the old logic, so the problem does not show
up there.

Patch 1 keeps native hotplug ports that cannot signal PME from D3hot
out of D3. Patch 2 lets an EARLY fixup mark PME from D3 as broken, so
pci_pm_init() drops those bits before it computes bridge_d3. Patch 3
uses it for the Amazon switch ports.

Changes in v3:
- Drop the PCI_DEV_FLAGS_NO_D3 approach. Instead, have an EARLY quirk
  mark the Amazon ports, and let pci_pm_init() drop PME from D3hot/D3cold
  before bridge_d3 is computed (suggested by Lukas Wunner).
- This also resolves Sathya's comment on v2 that a NO_D3 flag set by
  the FINAL PLX quirk was ignored, because v3 no longer depends on NO_D3.
- Add Fixes and Cc: stable to the PME-from-D3hot check (sashiko).
- Revert the quirk_no_ata_d3() rename.

v2: https://lore.kernel.org/all/20261116165110.2773301-1-avivb@amazon.com/
v1: https://lore.kernel.org/all/20261115171831.1498006-1-avivb@amazon.com/

Aviv Bakal (3):
  PCI/PM: Keep hotplug ports out of D3 if they can't signal PME from
    D3hot
  PCI/PM: Let EARLY fixups mark PME from D3hot/D3cold as broken
  PCI: Add quirk to ignore PME from D3 on Amazon PCIe switch ports

 drivers/pci/pci.c    | 14 +++++++++++++-
 drivers/pci/quirks.c | 14 ++++++++++++++
 include/linux/pci.h  |  1 +
 3 files changed, 28 insertions(+), 1 deletion(-)


base-commit: 23c62304dde29abe92013d85910d03a77dada35d
-- 
2.50.1

