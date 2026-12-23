Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.83.148.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038228;
	b=EqmoHOyCYT/oL89wgGBWTC/cJm/gGWZhEXgx5zB1EZOnmP4a0IeeLfWoZjgMA1v46jBo
	 QTtpcA6pGIk8i64MRn+Ft0M0oKpqwVVeJqHjPCus/QRPeUzhedpmrPND+mLZy09bO9ury
	 hVWQfftnMisFZjkss3LJmouaeznfrDvEHooK/FBjX4pGM9kl1sbfrj0wDConNN2YvfYhV
	 5L0jEnre7c9t5Aal7yRJCs90LGYBVkVBPXEcf5Fyg0RajiZHEMuNUoiUaMqbvsQCGvqf0
	 gtrktB6itDWPcRXkSb3py/Wo6Oef1SpCNVwXJI7+K/7cZ0g9H0q6EtKkUVJln4PIf6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038228;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Originating-IP:X-ClientProxiedBy:Content-Type:
	 Content-Transfer-Encoding;
	bh=EY5GOgqmEfzsKlD6PWLgwhkwCoFSmtJhPSJBvIQPGdw=;
	b=m8zFZC1qYPGdfmW0CWG0K2vNSF9uEXgxQy4JEnd/vWItNzH7llY+vVSfapg2PJa2OZE9
	 AtGkUo4yBTJtd/sW3NfNBZZ/OwmpWSxPgoLKT3WKiQR9YahJpd+wPi/G3w9VP2SY97Xn/
	 VzHRzEX2fUPcYE/kbRWljcYAXReaup8ruWUttfGAl5rscGahsLgz2ut3pmRdtl05cISwO
	 P67HZkf8tIh44Swa9tcOvFSw/7rFnmISuuxjIgCb4UHB+SLrp7PUWapUPKNosCrH1kcS1
	 qGJFN5miEytYYbNGMfkiXhGkzq6ZFib1FBnu/R+0E/i7GzTg269toYeA4MFeUEJ+C/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=UDbSayy7;
	arc=none smtp.remote-ip=35.83.148.184
Received: from pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.83.148.184])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE422606A31F;
	Wed, 23 Dec 2026 15:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE422606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=UDbSayy7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798038227; x=1829574227;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=EY5GOgqmEfzsKlD6PWLgwhkwCoFSmtJhPSJBvIQPGdw=;
  b=UDbSayy7OLPr3+ZGRDO7lQaCXS12dsPzdnyOCOEh3+dAVcIh/7k3EM8U
   3aiL3i8Zj7IQqZ6XJEkB30n8+qYAVtK1VuHOmF1mP+tYEaza1vQ3aEUro
   m19DORITe9usUsmHnch+Xj1NiKNYEnMMFUvbHaHnVNRIp9L/bsr+V1eVN
   /3es9/hzuQf+OKR3XRfOtAmF+KZfcStE4PK/X8hgwhLIBY1po3oyuGfs2
   w6dS+Q85gzK9b7+iy01eg4YIaoss90OUurZNc7qC83uLqshiphAkVu1zb
   Y0P7D1SOURgkpQgjJLpY38xLB1LnXglpjo48yf/Ofr+KfjeuN+Za6/AUo
   w==;
X-CSE-ConnectionGUID: wMJ5PMa3SK2D0i8bu9lDYA==
X-CSE-MsgGUID: /GRc8XF8R5yQYiCSgMhNUA==
X-IronPort-AV: E=Sophos;i="6.29,122,1794873600"; 
   d="scan'208";a="37589774"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 15:03:45 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:29253]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.33.65:2525] with esmtp (Farcaster)
 id aaa2bcf8-b5c8-49cf-bbf0-421422e1c2e4; Wed, 23 Dec 2026 15:03:45 +0000 (UTC)
X-Farcaster-Flow-ID: aaa2bcf8-b5c8-49cf-bbf0-421422e1c2e4
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 23 Dec 2026 15:03:45 +0000
Received: from dev-dsk-sieberf-metal-1a-7543e84d.eu-west-1.amazon.com
 (172.19.116.227) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Wed, 23 Dec 2026
 15:03:43 +0000
From: Fernand Sieber <sieberf@amazon.com>
To: Bjorn Helgaas <bhelgaas@google.com>
CC: Lukas Wunner <lukas@wunner.de>, =?UTF-8?q?Ilpo=20J=C3=A4rvinen?=
	<ilpo.jarvinen@linux.intel.com>, Shuai Xue <xueshuai@linux.alibaba.com>,
	Priyank Rathod <rathodpriyank@google.com>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <nh-open-source@amazon.com>, "Hendrik
 Borghorst" <hborghor@amazon.de>, Fernand Sieber <sieberf@amazon.com>
Subject: [PATCH v4 0/3] PCI: pciehp: Handle a populated slot whose power control reads off
Date: Wed, 23 Dec 2026 17:03:34 +0200
Message-ID: <20261223150337.65562-1-sieberf@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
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

Changes in v4:
- Patch 2: treat any failed Slot Control read as -ENODEV, not only
  PCIBIOS_DEVICE_NOT_FOUND, since a failed read zeroes the value and
  that decodes as power on (Sashiko review, Priyank Rathod)
- Patch 2: keep the slot in ON_STATE when the disable path bails out
  with -ENODEV, since the devices stay enumerated (Sashiko review,
  Priyank Rathod)
  https://sashiko.dev/#/patchset/20261221155332.92609-1-sieberf@amazon.com?part=2
- Patch 3 unchanged, with Priyank Rathod's Reviewed-by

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
v3: https://lore.kernel.org/all/20261221155332.92609-1-sieberf@amazon.com/

This series was prepared with the help of an AI coding assistant.
I have reviewed and tested all of it.

Fernand Sieber (3):
  PCI: pciehp: Power on an occupied slot whose power control reads off
  PCI: pciehp: Return -ENODEV if Power Controller Control can't be read
  PCI: pciehp: Remove devices below a slot whose power control reads off

 drivers/pci/hotplug/pciehp.h      |  2 +-
 drivers/pci/hotplug/pciehp_core.c |  5 +--
 drivers/pci/hotplug/pciehp_ctrl.c | 31 +++++++++++++----
 drivers/pci/hotplug/pciehp_hpc.c  | 57 +++++++++++++++++++++++++++----
 4 files changed, 79 insertions(+), 16 deletions(-)


base-commit: c4a46bcc9cc566d36ea60384fd66187a6f24708c
-- 
2.47.3




Amazon Development Centre (South Africa) (Proprietary) Limited
29 Gogosoa Street, Observatory, Cape Town, Western Cape, 7925, South Africa
Registration Number: 2004 / 034463 / 07

