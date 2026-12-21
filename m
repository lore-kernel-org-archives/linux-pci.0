Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.42.203.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868425;
	b=hpyb610ZeIA9XUmZzMMboEjXLdzEHXe8GvhokjjRXuRyTwczgsLO9jzg9Sl7wRVTj1Qs
	 CWq+cKcptM7TX/ylKM3iH+v59P0jL4oSIlaIaMYCRl5ZNLTRvzjHbBnbGt898CqbtxFak
	 dwB6RBK+bWOSvig7VFIH2b/y/UvhRYLZrLFDg/EJP+1Q5VSOrAEq+j6w2FJ6jqXufKCEg
	 j0/1U4XajmOEGxIrlEj9rDSmKG9lGT2ffXZDlanwHxE2EA2Y05J3iui8KYXIdKb2P07uz
	 tDpbQ/1dp4WWYDKMjHKGEYnL4URjGvC6ZTkTNpAMcSRG/NIU+LGmTbRa2048mlO/hOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868425;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Originating-IP:X-ClientProxiedBy:Content-Type:
	 Content-Transfer-Encoding;
	bh=EHa1rOiapJXVT3wrRqRusz6kAsCQPsaoRCPiQgo4ep8=;
	b=iueyz3b+TLXga8kihS38SnqP6DgF4QDT1hqtJjiNL50Grj8nELvjY3ii1/AyA9KssVzf
	 Tl1Rn83NRB1kBKazzJWq829R3HbX/xHqmdcexwER6h2xWzd1Sc2OzIPxowEPZK2XhYgdz
	 Am0n6W6iCaGlKmz5ImtGzOlIjm16iEwlbNlXBZfuTvHrvUAGRTOHG/MNoKHpzcfXdHik/
	 qjehb4/mBe/lktkuqnZbQhUg4TOLtBKssUapgPoTtMQG4+ASNcvYiim/jm5NDbkc4mwDO
	 CoDPT4Iz7sHgr5EjDj8IHw3cabJBM4zXS2tXX3nfmAmRZ50U4mx+xFJlcwrszILbxVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=pBM6tKdg;
	arc=none smtp.remote-ip=52.42.203.116
Received: from pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.42.203.116])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44171606A31A;
	Mon, 21 Dec 2026 15:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44171606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=pBM6tKdg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797868424; x=1829404424;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=EHa1rOiapJXVT3wrRqRusz6kAsCQPsaoRCPiQgo4ep8=;
  b=pBM6tKdgghCrWygreJYjyijLCPBTJnggi3cgDhf0kDq0NAbh2iR1ZmjF
   wq2JsNewAc8/TF1d/2yjKB9XO2lUfc5vxlm88g6xWyCXO6s89bu1liymB
   dUZ4/EXNXA6EjPyc1FnjTyVUx9cnbr7M8VMqaqJn0M4hH1BTXGNg8TfLs
   8fqWGpPZB2saL5eoiCAE5Va1Tw9/EvAUaNgm6GVHYgXl93y/QT4u3YMho
   uLeghs2xTb1pSeqJBtMS40/BJK+dTQ8UA5t7zJ1MbEi4uTQ2iyJIkhhkE
   lglVfDgvUzUUNdwhxHweM1e4ub5PAP6whz1gf1rRTawuPzdrzOf3iWGq7
   A==;
X-CSE-ConnectionGUID: 518GH4pGR6We+ZpZAjRCbA==
X-CSE-MsgGUID: xD6N3xZaRVGdapi6BDccyA==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37631061"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 15:53:41 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:29880]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.10.47:2525] with esmtp (Farcaster)
 id e4f376b7-732c-4b1b-bfb4-9d47d27ee54b; Mon, 21 Dec 2026 15:53:41 +0000 (UTC)
X-Farcaster-Flow-ID: e4f376b7-732c-4b1b-bfb4-9d47d27ee54b
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 15:53:41 +0000
Received: from dev-dsk-sieberf-metal-1a-7543e84d.eu-west-1.amazon.com
 (172.19.116.227) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Mon, 21 Dec 2026
 15:53:39 +0000
From: Fernand Sieber <sieberf@amazon.com>
To: Bjorn Helgaas <bhelgaas@google.com>
CC: Lukas Wunner <lukas@wunner.de>, =?UTF-8?q?Ilpo=20J=C3=A4rvinen?=
	<ilpo.jarvinen@linux.intel.com>, Shuai Xue <xueshuai@linux.alibaba.com>,
	Priyank Rathod <rathodpriyank@google.com>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <nh-open-source@amazon.com>, "Hendrik
 Borghorst" <hborghor@amazon.de>, Fernand Sieber <sieberf@amazon.com>
Subject: [PATCH v3 0/3] PCI: pciehp: Handle a populated slot whose power control reads off
Date: Mon, 21 Dec 2026 17:53:29 +0200
Message-ID: <20261221155332.92609-1-sieberf@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

pciehp derives the slot state at probe from enumeration and trusts
Power Controller Control afterwards.  That bit only reflects the last
value written and has no defined default, so a platform can hand over a
populated slot with it set to off.  A removal request then logs
"Already disabled" and leaves the devices bound to hardware that may be
gone.

Patch 1 turns power on at probe for such a slot, so Power Controller
Control and the power indicator agree with the driver's state.  Patch 2
makes pciehp_get_power_status() report a failed read instead of
decoding it as a power state.  Patch 3 makes __pciehp_disable_slot()
remove enumerated devices even when power control reads off, which
covers any other way of getting there.

Changes in v3:
- New patch 2: pciehp_get_power_status() returns -ENODEV when the Slot
  Control read fails or reads all ones, and __pciehp_enable_slot(),
  __pciehp_disable_slot() and the sysfs power attribute propagate it.
  Without it, patch 3 would let a port that reads all ones reach
  remove_board(), which deadlocks against an upstream removal holding
  pci_rescan_remove_lock across free_irq() (Sashiko review, confirmed
  by Priyank Rathod)
  https://sashiko.dev/#/patchset/20261218134501.3198-1-sieberf@amazon.com?part=2
- Patch 3 no longer claims to cover a port that no longer responds:
  patch 2 now bails out before it
- Patch 1 unchanged, with Priyank Rathod's Reviewed-by

Changes in v2:
- Power on at probe only if the slot is occupied and its MRL is closed,
  which also leaves a port that reads all ones alone (Sashiko review,
  Priyank Rathod)
- Clear the presence and link changes latched by the power-on write
  before notifications are enabled (Sashiko review, Priyank Rathod)
- New patch, removing devices below a slot that reads powered off
  (Sashiko review, Priyank Rathod)
- Cite PCIe r5.0 sec 7.5.3.10 for the missing default of Power
  Controller Control

v1: https://lore.kernel.org/all/20261217131140.84093-1-sieberf@amazon.com/
v2: https://lore.kernel.org/all/20261218134501.3198-1-sieberf@amazon.com/

This series was prepared with the help of an AI coding assistant.
I have reviewed and tested all of it.

Fernand Sieber (3):
  PCI: pciehp: Power on an occupied slot whose power control reads off
  PCI: pciehp: Return -ENODEV if Power Controller Control can't be read
  PCI: pciehp: Remove devices below a slot whose power control reads off

 drivers/pci/hotplug/pciehp.h      |  2 +-
 drivers/pci/hotplug/pciehp_core.c |  5 +--
 drivers/pci/hotplug/pciehp_ctrl.c | 28 ++++++++++++---
 drivers/pci/hotplug/pciehp_hpc.c  | 57 +++++++++++++++++++++++++++----
 4 files changed, 77 insertions(+), 15 deletions(-)


base-commit: c4a46bcc9cc566d36ea60384fd66187a6f24708c
-- 
2.47.3




Amazon Development Centre (South Africa) (Proprietary) Limited
29 Gogosoa Street, Observatory, Cape Town, Western Cape, 7925, South Africa
Registration Number: 2004 / 034463 / 07

