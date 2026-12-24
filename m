Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798138270;
	b=kMModIDAyaVRYYpIMdGl7WnKz7AT6bNP64lUDOFrEEFMyKVAMxe50BDnebZHM8ld1Emq
	 QqiJcJ1Gj4ZzXme0op3q0H/tDHVGL4l+qTLl6/FOyxUo6jXm2Cwt0FUrppM7YFVBiF9HR
	 /d6YpP1DaJDL9nHCUMSa+wVyWEPbMl0EcGraYlgtxaVLnh/CFa1FcpAcmq8LFd3XVNE5Z
	 V6cliB+1tYWhB6CaojLvlcuXuROdJDZZ1aNs5mQS3BRyo7dutsd6jywkWIT8DaGhKyQtO
	 y93m0nqytnFwZtn+NJO+Oo3rbjLih1zuOcquFh/k+jsu/idDsHwoCinSkYi4bFdU6ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138270;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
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
	bh=yk/S/W3LNetuJYH+v8mTcGTlSKq5ZnRrMKBPEOcrAao=;
	b=0I3hdKvPWqfuPdeZhIGyj2u6JjliR4N0XzLEoAl1yCc5+Pu035bYhHh8S3TXFzR3l7BO
	 K7f3rLuuArucEivCzA8JadRunpFADYwBXPooABx27AVOJg1WQcItZGD/bceG1/wklSdZW
	 zUCwfc9Jnjgy1ZymaS1w5mBjOx8CwT/gi7ekf5KWIqKbXytB7q/akz2kd+YSQGelqoEkJ
	 ZQK87Wj0QUqw6hwPC0nfU6aW/Cegk0RZtcPwSaL5P0nkpSjePSLLvB0uQbznnpehqAh/i
	 P7Q1uVfczUsIFKqWeXslBp+kNAD3+9nLYDDTzDHCB9nGBdDKbv7Mz9FsE2BiMkqcA3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nI1C6S6N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.16
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011016.outbound.protection.outlook.com [52.101.62.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5925606A31A;
	Thu, 24 Dec 2026 18:51:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5925606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nI1C6S6N
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yeuvsoSdg+8GtA9LGrkFrm5EbK7HrqlCFjri/iJsuwUnh4dv9smkQ8chVS/NKdCscoIBfEd5g2vo85SMnjIi2Gi8NPIUIu2pFBxdRifZfbUMtUw4vT9X16QkNVOcU0jXUvhudmsB8fazWEvqoJJxMXO2p9e0Kf5toy3wGCyEKiO/PlJhdaDpE6CGyPrTfqetbT/y+LLYuQcZ9u81m9hUrudO2Hknejd8jfBPmvJg43Nmx8c5U1y6xfobVW8EDoPGna61nSj5iaIMn20gwdeDs1zIjlfr/3Ad/sowjb9Gdkfwkprfr2YuuplWph99+B00/NP1oj8v8Wmj7TVHSjfYGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yk/S/W3LNetuJYH+v8mTcGTlSKq5ZnRrMKBPEOcrAao=;
 b=Y8SKr8eWgM5nGegyoUvZRze4ItMKhiN0wM3tbYklzW7Id5bUKhskAWsP7b9mqFMGXynlazqTvHCIGbR/0bom4gGyMVTKAzpqzZMO+gbDtfFK4KxDHWWpKE71i5KHFOkrCJIMtPGHkBxj30WbqFnyVadmihlBdPrIEJJ0yB5iiBkwg0mfKyN0Gb8dnn5b7Xo+Nu5RpRg+e5almLpWOOZ2QnPM+ARV+o1MtFybOqqDxubPScFpVkjoNt9VaMkZeyikDsGwTwdJxYYOg+GZKN1XaXRq67OZiy5E9KLyvIypcJ6uH4e5G6Ia/3inE1l7OZBUU1phCE+i+xejHHK9kAgcmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linuxfoundation.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yk/S/W3LNetuJYH+v8mTcGTlSKq5ZnRrMKBPEOcrAao=;
 b=nI1C6S6NM7ZBvn7IoefIPWhI8bUdyJtE1u5MlT5j9xFE1hCkQx5uIb1575vBNG9aq4I5VzeCynne9UA/YwhEq4Ho+aNFyXOfTf4EyCpSZL3nUTru67A8sQv1vugABlE02a+hcItAHwIsqTlha7keFXdHno1/SamQy9FaqXqVB40=
Received: from SJ0PR03CA0012.namprd03.prod.outlook.com (2603:10b6:a03:33a::17)
 by CH3PR12MB7620.namprd12.prod.outlook.com (2603:10b6:610:150::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Thu, 24 Dec
 2026 18:51:04 +0000
Received: from PH7PEPF0000000E.namprd21.prod.outlook.com
 (2603:10b6:a03:33a:cafe::63) by SJ0PR03CA0012.outlook.office365.com
 (2603:10b6:a03:33a::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend
 Transport; Thu, 24 Dec 2026 18:51:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 PH7PEPF0000000E.mail.protection.outlook.com (10.167.243.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.0 via Frontend Transport; Thu, 24 Dec 2026 18:51:03 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 24 Dec
 2026 12:51:00 -0600
Received: from xhdapps-pcie1.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 24 Dec 2026 12:50:58 -0600
From: Devendar Gali <devegali@amd.com>
To: <gregkh@linuxfoundation.org>, <arnd@arndb.de>
CC: <linux-kernel@vger.kernel.org>, <linux-pci@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <devegali@amd.com>
Subject: [RFC PATCH 0/2] misc: Add AMD PCIe FPGA endpoint driver using DT overlays 
Date: Fri, 25 Dec 2026 00:20:49 +0530
Message-ID: <20261224185051.160503-1-devegali@amd.com>
X-Mailer: git-send-email 2.43.0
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000E:EE_|CH3PR12MB7620:EE_
X-MS-Office365-Filtering-Correlation-Id: eb319c7b-a317-459a-4862-08df61eedc2b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|376014|1800799024|82310400026|23010399003|36860700016|56012099006|11063799006|6133799003|18002099003|261021121427099003|261028144727099003|261021123027099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|10067099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	Ps/0Pb7rw5on9WRPnsosijPlxXQpHAjYie1aDOFn4U9XJ/pUPp6lp078CYTMqS52ASautwGV4Ow57Alr2YEk2/2Q0jp5apM3zRJZp9tVddzcFu6MteFSx3OESJWREKt8HLKnA36G+0i5HB5hsvbHjE9Djwe3U3kmEqssVjBQikYfTxzzPhA3FHRskQoYHvbQ1iRDRCgTcDZx9DZgKHIUEbnYeGNUOanRJSp8vPYbucF6onCDWjGwpJ6U6MUHdeYSdUoSbyhchlQ5yZv55yP2TirQrGWUL7iZkxQN25bO6pYqNcVni14cmi7UrwryWN5dt3wC3ShqaNtHIK8NOIn4GZsFPkRRZ07tQekqkPimnUVPpviJRJFhfdkAaCZuefpPJYKLXRQjtDvCV3on/4KmFBOW/pl62LdKJOg8dCzKa3n0My8smlkWjno+8lRAE4CEmroUbtBkZajxPCZqniiIRprCdPZTersSqlDMubSB+SJkY/PlQH+xv9KPvDCuNtiUSHQr7DaH2L9ssgwxxQVJ7hRQYdONTK4euwKfcQKSZ8yG3YP8l6p7wjiVis5odmpTnY/p16cvgmndikbdPqyxCY8UJFD37czjpE36noioSGRHPzbOfKkz3sgMxQc4lht0emZPW7/jENQyW3Qr9Re2CFGG+qVbidQt0zi40qgFMWwK9nY9Yo5tO/ruKxb/L0n40HCvSjjic225wjW94d4x/w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(1800799024)(82310400026)(23010399003)(36860700016)(56012099006)(11063799006)(6133799003)(18002099003)(261021121427099003)(261028144727099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(10067099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	1QXQpXS5CBJuc4i8urleHAZte7Ko78ThbxTr7R5ys51zrRE2/fd8qjBXJMYnmezfYJtAsy3UiNNscGMZrrj7UoY8nnulbQ/OCWDRnU1IyAdwdOKecpMZ8uBe8MnM442tbLBPctEVRlj8lGf/Uhh+kyqlPof09ee4faZvNvTs/UmRjlYiUNfmQQKZs/WOv0zAP82+TVux2N0q/e5qw/K5xeC+lEmTwyoLHE4FQZgPab3W4mEgKNbpkbS1fa8M9kIBYg/wKkmw2v/OAksRaPQUX6tLRVFBjvVImt9566srt539koH2Otucluqr9hHQs6jbK/QA8jGL2KkfLPAJuMvHVM1HjDzAbqfOQ7P+kr2zwX7j3VmmVdwJIOmjt6F0AnYB8DblfuNxVnH9xrWtPOFCpjIG/MvFzZF9qUE88Gk0QP82Co3Nd1dL++YIZKO0b5UE
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 18:51:03.2710
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: eb319c7b-a317-459a-4862-08df61eedc2b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF0000000E.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7620

This RFC adds a PCI driver for AMD (Xilinx) PCIe FPGA endpoints whose
BAR-mapped peripherals (CAN FD, UART, I2C, GPIO, Ethernet, DMA, ...)
are not discoverable and depend on the programmable logic (PL)
bitstream that is loaded.

Background
==========

The set of IP blocks behind the endpoint's BARs is defined by the PL
bitstream and can differ from one bitstream to another. The hardware
does not describe itself, so a fixed, hard-coded device list in the 
kernel cannot cover every configuration.

Approach
========

For the Device Tree overlay approach, we referred to the existing
upstream LAN966x PCI driver (drivers/misc/lan966x_pci.c), which uses
Device Tree overlays to describe non-discoverable peripherals behind a
PCIe endpoint.

Our FPGA endpoint has a similar requirement, as the peripherals exposed
through PCIe BARs can vary depending on the loaded bitstream.

Following the same model, the driver:

  - relies on CONFIG_PCI_DYNAMIC_OF_NODES, with a PCI quirk creating the 
    endpoint's OF node at enumeration time (patch 1); 
  - applies a device tree overlay to that node with
    of_overlay_fdt_apply(), then populates the child platform devices
    with of_platform_default_populate() (patch 2); 
  - routes the endpoint's MSI-X vectors to the children through a linear
    irq_domain, so the overlay can describe interrupts as plain
    "interrupts = <N>" on the endpoint's interrupt-controller;

Overlay sources
===============

The overlay is selected in the following order:

  1. an xz-compressed DTBO stored in the on-FPGA config BRAM (BAR1);
  2. an uncompressed DTBO stored in the config BRAM;
  3. a reference overlay (amd_pcie_fpga_overlay.dtso) embedded in the
     module, used as a fallback.

The embedded overlay is a demonstration for one specific bitstream
variant (CAN FD, RS485 UART, AXI IIC, AXI GPIO, AXI Ethernet and
MCDMA) and is only valid for a PL design that matches it (peripheral
set, AXI addresses, MSI-X vector numbers and clocks). Other designs
are expected to supply their own overlay through the BRAM; the
embedded one can be used as a starting point.

DMA
===

Children populated under the endpoint have no PCIe Requester ID of
their own. With the IOMMU enabled, their DMA would be translated with
the wrong identity. The driver installs forwarding dma_map_ops on each
descendant platform device, so that all DMA API calls are issued
against the endpoint. This needs CONFIG_ARCH_HAS_DMA_OPS, which on
arm64 is only selected with Xen. We would appreciate guidance on a
better mechanism, for example extending platform_dma_configure() so
that platform devices behind a PCI endpoint inherit its IOMMU/DMA
configuration.

Thippeswamy Havalige (2):
  PCI: Create OF node for AMD/Xilinx endpoint 0x5720
  misc: Add AMD PCIe FPGA endpoint driver using DT overlays

 drivers/misc/Kconfig                    |   29 +
 drivers/misc/Makefile                   |    3 +
 drivers/misc/amd_pcie_fpga_overlay.c    | 1111 +++++++++++++++++++++++
 drivers/misc/amd_pcie_fpga_overlay.dtso |  433 +++++++++
 drivers/pci/quirks.c                    |    1 +
 5 files changed, 1577 insertions(+)
 create mode 100644 drivers/misc/amd_pcie_fpga_overlay.c
 create mode 100644 drivers/misc/amd_pcie_fpga_overlay.dtso


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.43.0

