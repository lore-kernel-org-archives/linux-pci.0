Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797539783;
	b=bI/oKJydVx5cm7QEk/JFk8NzZnBHgJKhQlC2pcKjcucP4rTmUWy2yJElhGEcNX+J0tio
	 RqOOGD++3+nKGwEXGcp7vsC8O1aJPzadM3V7ZMx6x8UrOKCxPI3Y8HOsnxrm6Wort2k1X
	 6Leay/ZbkUKYTw/lKx+5zsbLnOj+ooQpM8SCULdwjq8imrOYNOVszeCwZF8+WzyBELv9j
	 6txu2aPCQ+ltMYnPclO2/06Xv7z9BYCEL2rOaWZ5ZAtPZaaO/IX8NMkgfXbMDpHg1jevs
	 3jjmAqgP7wWaS6QoQpuUhbikcW3x7AgM092NnU95tDqpoMWqZBaDArj+Ctn/8OnO1vA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539783;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=C9Wp7CZ8imcdryGNB4W1Pfqv0LnWULFJh2C50tkp17Q=;
	b=HZgHXq4UxuFuBnsHq+PUrQXUq5aIR74Lzyeq5Ybr0U1CCW1fHh8MXYp2X/hhqZfU95Zo
	 Fmf5fndHg1f5Np6RAh2HvsDmi0X9bGEi4UsWQQWf7Es/1Y6m8bPT85zB6Tov35iHJWjcU
	 6gjevpOmF1y7a0Gg3wdxm59wfowqfJ168BGaI6Ewp+k3WESvDeM7jxRqiuURtJp7cHCPU
	 93NvzJd/h/VnIzv5jg4ghaUMZV0hrzrEjJl4ogfxoFFkcqGvpXj8aJVoBb34+ghgRuL7P
	 5DbZXvX4v4H073mAMrbHwASuhKQou5DBDd3QBCGGFDTo4NtJC14Z79cVEYHkU4RXcTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nWQgDFZM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.41
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012041.outbound.protection.outlook.com [40.93.195.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2443F606A31D;
	Thu, 17 Dec 2026 20:36:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2443F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nWQgDFZM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PUNSmptcmcRMm3tWyPvkApXt9KEqmnMqCY3oMiInBsI1Z9wP51zeQ+P6EQleaGn9xZmk6zc5Td4+UvQi3fXCeniWcBrFJPIfbUGXXaqtHjiOnbhH9mC2VXi+yfH70w/ac+Tkrb6SprI6Ma/ngkPSCEK/B1XO+CkdrbXT0o6cn0kkU5ZYL8JFq3xePMp53hDR698jdMom3KCI0PPuxxQqkDvMa88tPmQXYp381vs0uUnX0ZdFnGI+KsHSctNgD68M7DJ1F9ThZ2AeOlek5CDdUXsDHLWQRLfBB+SsnUHyhv+/JxS2ZUFVte59MWJY2+ZmQ4pW0re5aGTUq0Foq9tM7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C9Wp7CZ8imcdryGNB4W1Pfqv0LnWULFJh2C50tkp17Q=;
 b=kAy/PqoMEn7sTQ+Cd+Eabw5n+vsSqra7Cq0gueLherW6jBYb0sETMEcP+6DezzW2EGtvfjdsyCd8l2ecGjStF81JAWGvNcQM7i/HrL3IBkYjeOLgiWLxPUQzqZ4/kKQbEGz8nu6ouG4Fu7C6cgNt6ZPIfQIdIJqLWF2kLV7NZguHnKO6xZrvLcxwFOzvoPNoXVdjFtEAylbKiwlzndM9dpfw+NTiHtC3Xw7KPpg1PJEjBXg38mo2PNb4OdhNJ1DFV1uD0srKwMgTCvGztdtDydzOfcHzzBw3N5cHIm2RvM9C5KDd5dQZcWCLkdUumn3cAmfOms0xKc7IMls0k/9enw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=wunner.de smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C9Wp7CZ8imcdryGNB4W1Pfqv0LnWULFJh2C50tkp17Q=;
 b=nWQgDFZMOHJlkwKMh2ZF2l9oPyyuKqEQadC1HO2RIHI4X56bQ0NxtbUJFYxArExyh7dkUC6cYbZp0R+78TvkdrDx51eRyQVfGT8dmVGYaM5zRMUMbBXsvLeclpe7MK/MVv/Kq3TQNpktI1HFf/XIAXk9tZq4SI6Yyg0v106C+bk=
Received: from BYAPR21CA0005.namprd21.prod.outlook.com (2603:10b6:a03:114::15)
 by SA3PR12MB203704.namprd12.prod.outlook.com (2603:10b6:806:517::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 20:36:18 +0000
Received: from CO1PEPF00018861.namprd02.prod.outlook.com
 (2603:10b6:a03:114:cafe::9a) by BYAPR21CA0005.outlook.office365.com
 (2603:10b6:a03:114::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.5 via Frontend Transport; Thu, 17
 Dec 2026 20:36:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CO1PEPF00018861.mail.protection.outlook.com (10.167.249.250) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 20:36:16 +0000
Received: from BELBCREELEY01.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 14:36:14 -0600
From: Brett Creeley <brett.creeley@amd.com>
Subject: [PATCH v2 0/3] PCI: Allow a device more time for its link to
 return after a reset
Date: Thu, 17 Dec 2026 12:35:51 -0800
Message-ID: <20261217-b4-pci-link-up-timeout-v2-0-4a120cfcc83f@amd.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAKdHJGsC/4WNQQ6CMBBFr0Jm7ZhSK1VX3sOwoGWQUaGkLURDu
 LsFD+DmJy/5/78ZAnmmAJdsBk8TB3Z9ArnLwLZVfyfkOjFIIYs8BRqFg2V8cf/EccDIHbkxotC
 NJmPPR600pPHgqeH3dnwrfxxG8yAb17e10XKIzn8285Svvb+SKUeBQjWmEiep6uJwrbp6b10H5
 bIsX1O7TH7MAAAA
X-Change-ID: 20261202-b4-pci-link-up-timeout-07f7ebc95747
To: Bjorn Helgaas <bhelgaas@google.com>, Brett Creeley
	<brett.creeley@amd.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Jason Gunthorpe
	<jgg@ziepe.ca>, Yishai Hadas <yishaih@nvidia.com>, Shameer Kolothum
	<skolothumtho@nvidia.com>, Kevin Tian <kevin.tian@intel.com>, Alex Williamson
	<alex@shazbot.org>
CC: <linux-pci@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Lukas Wunner
	<lukas@wunner.de>, =?utf-8?q?Ilpo_J=C3=A4rvinen?=
	<ilpo.jarvinen@linux.intel.com>, Eric Joyner <eric.joyner@amd.com>, "Nikhil
 P. Rao" <nikhil.rao@amd.com>, <netdev@vger.kernel.org>, <kvm@vger.kernel.org>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF00018861:EE_|SA3PR12MB203704:EE_
X-MS-Office365-Filtering-Correlation-Id: 2c21494b-cd18-4039-e639-08df5c7d6639
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|23010399003|7416014|376014|36860700016|5023799004|56012099006|6133799003|11063799006|13003099007|921020|18002099003|261022105027099003|261022075727099003|261021135927099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	BQMNWGf8wvwh0ZefuajeelQRapftLujt8482lQxCg1H3Tr37EtIy7Svv41Bw3ob4tWGmv7X7NLdiApCbLJYhVTFB/CdeYqhkMYMUMLVxNaWzLzJX5TPhO+j4Ht5Ga4wQrQXEIW2eNt+ITeFfZIwIET+KAOPixcsQQIdohzotcC0szcK9otuluvUifkktx2QbyV0YSlDMvXNmLYsL8nXJlhx4N9u1r6M6hSMb+tf87OBih7x+hpmqRlLRn1TYdJdkn8bMOvwRwx7/WjSXAYFIxt1eyrngeRIGEDHrlhZyMmM2zOdYojhYio159DyJIW4Uvy9v+/WHPXYWrqoc4V9PLik/37sgVwwCmMYtMDkFcOfs4ohO3A9BASME2tWLU/TJ7cpCvy5tZAPyd2woZSlh9KFN5E9f08xGt0AsTGY/TnvhFyXAP0PeglaGH+xkhe9+zyAJtnjdugqvYX3hcxqpAl05+KBdPYzj73ICkQMZWMD8JgPjYQshtzl/mUX3OaTUeYnCsEQAwbOfBxN+kOLQgEc+AsZUalvdWB964l1j9JhUORyx7WFvjymUgBaoIiuo053RjoWP3D05W0w3FlCm8IDZH4faOXeFZPGWBQjzaMp7SkFuthswx1SIpZMmDgZW47yRA5cLrMU7pgYs7kfn3JItIUnY/XMgcfQRxGEz1ObcrXHJoy7PNjsMkvHxGqoC/hjJkHco4AyPfLwoA6P96g==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(23010399003)(7416014)(376014)(36860700016)(5023799004)(56012099006)(6133799003)(11063799006)(13003099007)(921020)(18002099003)(261022105027099003)(261022075727099003)(261021135927099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	dMH+2i4wCYUEPmF8YfFRW8nPz31yiUocsmRTGBhbBNom+1/uWcboCvexlF0Qqwfu30K7xL6rH5gMtNdjZxTKlDoZAX55+g/E7bkzEM3wlkekLiFDsFwJ214txgMp1BCa7vqeOsvys/tqZnSa/QhbLbUHdnTIuyUCSWYiCfdEtCdyWgo58JC5skbN2Q+IyGR82dqjVoOjxhQRdH0jBOgDg0qRSpxEqh/6YYRfjBgPN0BeeoJFCeta+5A3GWbO9yw2EvqEOt1Irtf+3iQ+aTSWT3UHdQoVlnhIdinoPi41L/oNPiKPHAJMnJkIWHPDqT+VoJ7uXAnr94fQkNiHgFeciWtowm/vtMQocSz5PVUbGJEo+lwDO/DFXKC/UDEwIZMQiGgwNpp564d0YrUecqOV0Mg0EY3M85TmR/smWnW/xsBTxGC5lINwyD4CNX5fpcjB
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:36:16.4314
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c21494b-cd18-4039-e639-08df5c7d6639
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00018861.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB203704

When the SoC of an AMD Pensando Vulcano 800 AI NIC is reset, for example
when the card's management controller power-cycles it after a fatal
error, its link stays down for up to ~12 seconds.  The Root Port sees a
Surprise Down and DPC contains the port, but after releasing DPC,
pci_bridge_wait_for_secondary_bus() waits only 1 s for the link to come
back.  Recovery fails and the card is disconnected, even though it would
have returned.  In the power-cycle case the card is unpowered for most
of the outage, so its firmware cannot keep the link up.

PCIe r6.0 sec 6.6.1 requires that, within 1.0 s of a Conventional Reset,
a device can receive a Configuration Request and return a Successful
Completion, independent of how quickly link training completes.  A link
that is still down after ~12 s cannot meet that, so this is handled as a
device erratum.  The Readiness Time Reporting Extended Capability cannot
express it: its times are capped at about 1.006 s and only shorten the
spec-mandated waits.  This follows Lukas' suggestion that hardware which
doesn't meet the spec gets a quirk that raises the timeout for that
device, rather than a blanket increase [1].

Patch 1 adds PCI_VENDOR_ID_PENSANDO to pci_ids.h and drops the local
definitions from ionic, pds_core and pds-vfio-pci.

Patch 2 adds pci_dev->link_up_delay.  When it is set on a Downstream
Port, pcie_wait_for_link_status() waits that long for the port's link to
come up instead of PCIE_LINK_RETRAIN_TIMEOUT_MS; waits for the link to
go down, or for the Link Training bit to clear, are unchanged.  The
port's struct pci_dev persists across DPC recovery, so the value is
still available while the device below it is unreachable.  Ports without
the value keep the existing 1 s timeout.

Patch 3 sets 20 s on the Downstream Port above a Vulcano upstream port.

Compared with v1, which stored the value on the device below the link
and had pci_bridge_wait_for_secondary_bus() pass the largest value on
the secondary bus down through the link-wait helpers, v2 stores it on
the Downstream Port so pcie_wait_for_link_status() can use it directly.
One consequence is that the value stays on the port after the card is
removed, so a different card hot-added into that slot also gets the
longer limit; that only delays detecting a link that fails to come up.

Hotplug-capable slots are not covered by this series.  Vulcano cards are
deployed in slots that support hotplug, and there pciehp waits only 4 s
in pci_dpc_recovered() for DPC recovery before treating the Link Down as
a removal.  Ziyou Wang's patch to use PCIE_RESET_READY_POLL_MS for that
wait [3], as Bjorn suggested [2], would cover this case as well, since
the recovery it waits for already includes link_up_delay.  This has not
been tested on a hotplug-capable slot yet.

Testing: on systems with a Vulcano 800 AI NIC in slots without hotplug,
resetting the card's SoC keeps the link down for up to ~12 s.  Without
this series, DPC recovery fails and the card is disconnected; with it,
the link returns within the extended wait and DPC recovery succeeds.
This was tested with the platform both handling AER and DPC natively in
the OS and in firmware-first mode, where errors reach the kernel through
EDR.

[1] https://lore.kernel.org/linux-pci/awIScN3rXFv6v9x2@wunner.de/
[2] https://lore.kernel.org/linux-pci/20250806213409.GA19037@bhelgaas/
[3] https://lore.kernel.org/linux-pci/tencent_646202B910D8DCC6ADF5705708D37A8EA20A@qq.com/

Signed-off-by: Brett Creeley <brett.creeley@amd.com>
---
Changes in v2:
- rebase on pci/next
- patch 1:
  - drop the local PCI_VENDOR_ID_PENSANDO definitions from ionic, pds_core
    and pds-vfio-pci
- patch 2:
  - rename link_up_timeout to link_up_delay, for consistency with the
    other delay fields in struct pci_dev
  - set the delay on the Downstream Port and have
    pcie_wait_for_link_status() use it when waiting for the link to come
    up, instead of passing a timeout through the link-wait helpers
  - drop the d3cold_delay early-return change and the >5 GT/s note in
    struct pci_dev
  - replace the extra log messages with one debug message, printed only
    when a port's link-up delay is set
- patch 3:
  - set link_up_delay on the Downstream Port above the Vulcano upstream
    port
- Link to v1: https://patch.msgid.link/20261202-b4-pci-link-up-timeout-v1-0-04fba0824d63@amd.com

---
Brett Creeley (3):
      PCI: Add PCI_VENDOR_ID_PENSANDO
      PCI: Allow quirks to extend the link-up wait after reset
      PCI: Extend link-up delay for AMD Pensando Vulcano upstream port

 drivers/net/ethernet/pensando/ionic/ionic.h |  2 --
 drivers/pci/pci.c                           | 13 +++++++++++--
 drivers/pci/quirks.c                        | 15 +++++++++++++++
 drivers/vfio/pci/pds/pci_drv.c              |  1 -
 include/linux/pci.h                         |  1 +
 include/linux/pci_ids.h                     |  2 ++
 include/linux/pds/pds_core_if.h             |  1 -
 7 files changed, 29 insertions(+), 6 deletions(-)
---
base-commit: 04c8883c61a1a55b006293d564b21ac55c785517
change-id: 20261202-b4-pci-link-up-timeout-07f7ebc95747

Best regards,
--  
Brett Creeley <brett.creeley@amd.com>

