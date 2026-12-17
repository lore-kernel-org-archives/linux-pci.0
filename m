Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.34.181.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513115;
	b=FN+VeKN8AaBwgQddx7ioHwufApLbtS8KE1+N3TNZ8PaFZA62zcbfnZa/OvaThnYeGbao
	 cSa5ixVuhYb2bZX3hFGbCGogjLh5XC2i+HKP85Roc692jtJ+cpSVUeYv35kyLkE2/1Ff0
	 0a+Q7/79cvXzm1IrJjrkkcSzHAxNVNtq/A48SF/MkfpzznFvdaxkK54pbZAeOIDD0dHVw
	 iOmelXeDBiz0pNihEVlBYbPBYOPzouyWK5ageXHDyDCHFQnBicYebLgRTlzikeu969BkK
	 BBhmdke2P5CzTYBuruMhqrG2U6Vgng53Jvr/2g5vjxZ8ppwIJ4+DgN/iVxEow6ohggQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513115;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Originating-IP:X-ClientProxiedBy:Content-Type:
	 Content-Transfer-Encoding;
	bh=TUopf3lYgN8YaSs0LdtpzyiiRXAyyxYIJkxK7nevoNE=;
	b=3fLkmD8tp5Vt+2PLHhKBUdRKmDjEMW28eHOWiuS+Z8JtwKCHPOwWkwFE5cZxPg2VW4N6
	 +42LHj7hCHS/YgerxJzkcjsEXAnTxEFHY4KSqg0F/e3CKz+K2JA625ZjWWJ+DhE5BLgnv
	 4PNQfKGjxmhItaq6TbnJKcZ5CL5QLcU2F3m2/cu4jqAZxOsrMMQFkpOEzRGUGVCys4Avz
	 6ve1otehnb7b12yEe6NFMRDhrYWzg2lgtNyQ+9e+yMz3Npca+6oRxyyL9A5mg4WlKPt9g
	 H4kE6k2+DxurhQ+RshlMU8fyuGbX1/3rdpkpBpak57MmJ3nKnzDKymNXzROicd3zweQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=bX9VpBFu;
	arc=none smtp.remote-ip=52.34.181.151
Received: from pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.34.181.151])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E6C606A31D;
	Thu, 17 Dec 2026 13:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2E6C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=bX9VpBFu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797513114; x=1829049114;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=TUopf3lYgN8YaSs0LdtpzyiiRXAyyxYIJkxK7nevoNE=;
  b=bX9VpBFuwNTvfEW3Q/xoRd2EstgPO0SJchsSGHubqowTNW870YzycAJb
   //ZA5dBZbq3dvlgHFSB2zCZ9d+r9o6AUbT0+r7qZyowpPXFpyisL2C6tO
   RgANNfdKLvdfcSBr7qZiKF3MQ5zEo/IOICjln66m9TBJW2GgwLvALvAqQ
   3FH5EducF3IfzPkbMUJQHzlrCAxy2F3kDQDQpLJV3sLVJqJ/J7IBL+phY
   poXBSsN1CN672zagaElmuK2B9gwztyse5rJt2pQ5xrF+zR4juDSlMQ5Yu
   X+H2jTkvmKmeZAF79Q6CqY5IHVgpy7dMAJnNifYHJVhRZT6+IsSRnnjMo
   g==;
X-CSE-ConnectionGUID: pG4V/K5JQ9W1Gw4hFDQjgA==
X-CSE-MsgGUID: QZiAbDGyQk+6z0/1/GV3Fg==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37271525"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 13:11:52 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:23480]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.10.47:2525] with esmtp (Farcaster)
 id 6b5b02e4-a07d-42f6-be83-564eaef52b70; Thu, 17 Dec 2026 13:11:52 +0000 (UTC)
X-Farcaster-Flow-ID: 6b5b02e4-a07d-42f6-be83-564eaef52b70
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 13:11:51 +0000
Received: from dev-dsk-sieberf-metal-1a-7543e84d.eu-west-1.amazon.com
 (172.19.116.227) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Thu, 17 Dec 2026
 13:11:50 +0000
From: Fernand Sieber <sieberf@amazon.com>
To: Bjorn Helgaas <bhelgaas@google.com>
CC: Lukas Wunner <lukas@wunner.de>, =?UTF-8?q?Ilpo=20J=C3=A4rvinen?=
	<ilpo.jarvinen@linux.intel.com>, Shuai Xue <xueshuai@linux.alibaba.com>,
	<linux-pci@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<nh-open-source@amazon.com>, Hendrik Borghorst <hborghor@amazon.de>, "Fernand
 Sieber" <sieberf@amazon.com>
Subject: [PATCH] PCI: pciehp: Power on an occupied slot whose power control reads off
Date: Thu, 17 Dec 2026 15:11:40 +0200
Message-ID: <20261217131140.84093-1-sieberf@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

pcie_init() derives the slot state from enumeration: a slot with a
device below it starts in ON_STATE.  The power controller is not
consulted.  If the platform hands over such a slot with Power Controller
Control set to off, nothing ever writes it on.  A later removal request
via the Attention Button then reaches __pciehp_disable_slot(), which
reads the power status, reports "Already disabled" and returns without
removing the device.  The driver stays bound to a device that is gone,
and I/O to it never completes.

The PCIe Base Specification (r5.0, sec 6.7.1.8) defines Power Controller
Control as reflecting the last value written, not the actual state of
the slot, and nothing requires platform firmware to write it on for a
populated slot.  So the power control bit is not a reliable indication
that an enumerated device is unpowered.  FreeBSD's pcib driver already
syncs the slot's power control and power indicator with presence when
it attaches to a hot-plug port.

A virtualized platform has been seen handing over a populated slot with
power control off; this change makes the driver robust against any
platform that does so.

Sync the power control and power indicator with the slot state at probe,
the same way an empty slot with power on is turned off.

Signed-off-by: Fernand Sieber <sieberf@amazon.com>
---

Notes:
    An alternative would be to let __pciehp_disable_slot() call remove_board()
    when devices are still enumerated below the slot even though power control
    reads off. I went with syncing the state at probe because it keeps power
    control, the power indicator and ctrl->state consistent for every later
    operation, not just removal. Happy to switch if that's preferred.
    
    Tested on a hot-plug port whose power control reads off at probe with a
    device present: the slot is powered on at probe and a later Attention
    Button removal unbinds and removes the device.

 drivers/pci/hotplug/pciehp_hpc.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/hotplug/pciehp_hpc.c b/drivers/pci/hotplug/pciehp_hpc.c
index 4c62140a3cb44..256c2d5578a07 100644
--- a/drivers/pci/hotplug/pciehp_hpc.c
+++ b/drivers/pci/hotplug/pciehp_hpc.c
@@ -1074,7 +1074,10 @@ struct controller *pcie_init(struct pcie_device *dev)
 		pdev->broken_cmd_compl ? " (with Cmd Compl erratum)" : "");
 
 	/*
-	 * If empty slot's power status is on, turn power off.  The IRQ isn't
+	 * If empty slot's power status is on, turn power off.  If a device
+	 * was enumerated below the port but the slot's power status is off,
+	 * turn power on, otherwise a later removal request finds the slot
+	 * already disabled and leaves the device in place.  The IRQ isn't
 	 * requested yet, so avoid triggering a notification with this command.
 	 */
 	if (POWER_CTRL(ctrl)) {
@@ -1082,6 +1085,17 @@ struct controller *pcie_init(struct pcie_device *dev)
 		if (!pciehp_card_present_or_link_active(ctrl) && poweron) {
 			pcie_disable_notification(ctrl);
 			pciehp_power_off_slot(ctrl);
+		} else if (ctrl->state == ON_STATE && !poweron) {
+			u16 cmd = PCI_EXP_SLTCTL_PWR_ON, mask = PCI_EXP_SLTCTL_PCC;
+
+			if (PWR_LED(ctrl)) {
+				cmd |= PCI_EXP_SLTCTL_PWR_IND_ON;
+				mask |= PCI_EXP_SLTCTL_PIC;
+			}
+			ctrl_info(ctrl, "Slot #%d: Device present but power off, turning power on\n",
+				  PSN(ctrl));
+			pcie_disable_notification(ctrl);
+			pcie_write_cmd(ctrl, cmd, mask);
 		}
 	}
 

base-commit: 751cf8021d02fc59a1f061ede00b498b39b9a2bb



Amazon Development Centre (South Africa) (Proprietary) Limited
29 Gogosoa Street, Observatory, Cape Town, Western Cape, 7925, South Africa
Registration Number: 2004 / 034463 / 07

