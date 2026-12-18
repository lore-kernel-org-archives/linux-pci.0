Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=50.112.246.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601515;
	b=lF2T8hCCXv6UMRmkvBvKG4c5kfWGTaZUQJoGfmle1rY9ZIYAl0uu/gbUe1cNLg+yanho
	 ygQqQgV870miPCSl8x8zfxrD66VK87TSE5Yu7wtlnnUjukCBin6swjibZlHZyQdk5bgFi
	 BuS/Xo+jnRpv0ChksMZ0q2cTPEbKj4W6a2+ZEcVUgW8VTlJdOPeQZJedlA9kngrveRVH+
	 RZw9y4HnYJbQvk1hylpYvAxXhOOc0M4+d0Yc0Dp6y4vOPlwysoANHua6oulzNtP6lKV2g
	 tM9yeLlG2v5faYsSaUeyaAPA0zyh9InsM441pgLQ6h7MMRgMwrjQrqkjCr9bjcUF7Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601515;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Originating-IP:X-ClientProxiedBy:Content-Type:
	 Content-Transfer-Encoding;
	bh=jgjScZUsG65s9SkTuBykNrw3cXMoVFQxla2HENjDly8=;
	b=U+Np+SU4/xsa3/bV7rCBBxz9lMHt8TkS8WxQpLDGy8ET440GTapjAEg1hr3LAOBc/LsU
	 ucEkj5pTEuODzp4XTuNOp2ZemKa3e/HCVyB1COIrqYRfj0GBx7wYoPqnbIuqMTLUFZ8rG
	 4tjdfNWx5fqGfe6tZd08N+FJ6XM2+HaG5qzjKLjpC+X2TBBnF0zkYGddMDn9FY2YPBWSl
	 oB8kpgrhMH2/q3ivhpip9sHhOgoipBLyY8pU+nAsP6Uthtnm7ZqLkltwJ4QGizzdrhgHv
	 9sJHGS93w80O00A7xGPncUy9gQPj8gqp3dZlDcvGCRdVEY+Bvkv48ySfeJ3BAAKo7+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=AODRTVQK;
	arc=none smtp.remote-ip=50.112.246.219
Received: from pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com [50.112.246.219])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51022606A333;
	Fri, 18 Dec 2026 13:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51022606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=AODRTVQK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797601514; x=1829137514;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=jgjScZUsG65s9SkTuBykNrw3cXMoVFQxla2HENjDly8=;
  b=AODRTVQKAXNMh50slsICJiN266SmWy3pQtLMp+DJ6VXUzcW3i89WoQd5
   LVDsx8rvevRmE5GndV8O/fVq0/QjeHPViQg8FmHoPqig0T2F5tuYQ0bx9
   SJzNeMeWWmRb34VAOgbfmyng4B4JYkw88AooBqfs8eiZzp29YaCWFdb7r
   H8PPLlwj2d4CTObJw6Zfeu+w/LPi0/L+XoE+SmGfzgyaud0C3ta91QUH0
   LIab7CFWvkMepo236iRaOupxG/e0ujnJiJS/7nHuaneMG/jjYdkxXotFY
   k9rtVv+94Q0l38gYt25O4aAMMu5QWabg0FGJnR0oNBpJsnRAypLFoTq3S
   w==;
X-CSE-ConnectionGUID: rJWM9W6PTYib2Ork1vtFGA==
X-CSE-MsgGUID: 1+lf33GTTkunk1GHH3vJqA==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37181250"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:45:11 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:11447]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.249:2525] with esmtp (Farcaster)
 id 8809e9ce-50fd-4f43-8a8d-cc6af9dac547; Fri, 18 Dec 2026 13:45:11 +0000 (UTC)
X-Farcaster-Flow-ID: 8809e9ce-50fd-4f43-8a8d-cc6af9dac547
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 13:45:11 +0000
Received: from dev-dsk-sieberf-metal-1a-7543e84d.eu-west-1.amazon.com
 (172.19.116.227) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Fri, 18 Dec 2026
 13:45:09 +0000
From: Fernand Sieber <sieberf@amazon.com>
To: Bjorn Helgaas <bhelgaas@google.com>
CC: Lukas Wunner <lukas@wunner.de>, =?UTF-8?q?Ilpo=20J=C3=A4rvinen?=
	<ilpo.jarvinen@linux.intel.com>, Shuai Xue <xueshuai@linux.alibaba.com>,
	Priyank Rathod <rathodpriyank@google.com>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <nh-open-source@amazon.com>, "Hendrik
 Borghorst" <hborghor@amazon.de>, Fernand Sieber <sieberf@amazon.com>
Subject: [PATCH v2 0/2] PCI: pciehp: Handle a populated slot whose power control reads off
Date: Fri, 18 Dec 2026 15:44:59 +0200
Message-ID: <20261218134501.3198-1-sieberf@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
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
makes __pciehp_disable_slot() remove enumerated devices even when power
control reads off, which covers any other way of getting there.

Changes in v2:
- Power on at probe only if the slot is occupied and its MRL is closed,
  which also leaves a port that reads all ones alone (Sashiko review,
  Priyank Rathod)
- Clear the presence and link changes latched by the power-on write
  before notifications are enabled (Sashiko review, Priyank Rathod)
- New patch 2, removing devices below a slot that reads powered off
  (Sashiko review, Priyank Rathod)
- Cite PCIe r5.0 sec 7.5.3.10 for the missing default of Power
  Controller Control

v1: https://lore.kernel.org/all/20261217131140.84093-1-sieberf@amazon.com/

This series was prepared with the help of an AI coding assistant.
I have reviewed and tested all of it.

Fernand Sieber (2):
  PCI: pciehp: Power on an occupied slot whose power control reads off
  PCI: pciehp: Remove devices below a slot whose power control reads off

 drivers/pci/hotplug/pciehp_ctrl.c | 18 +++++++++++++---
 drivers/pci/hotplug/pciehp_hpc.c  | 34 ++++++++++++++++++++++++++++---
 2 files changed, 46 insertions(+), 6 deletions(-)


base-commit: c4a46bcc9cc566d36ea60384fd66187a6f24708c
-- 
2.47.3




Amazon Development Centre (South Africa) (Proprietary) Limited
29 Gogosoa Street, Observatory, Cape Town, Western Cape, 7925, South Africa
Registration Number: 2004 / 034463 / 07

