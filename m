Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796408185;
	b=r/U8h9GuB6ws/uqcXMD+4/mU5IEGQY1X2OAr8s9MvYARFoiqDJx7ygjVH+IeBsjJTAL/
	 EGq1mJPGef5rdsmy+DwG5x0W9ZHvWee8AdOk2L5JWbVR+RwI37uLc7WNU6ewUrMBmAlEu
	 /5ZR5Ni2DdUUKYKhQDQFW77gccwHtJEzecEB0PXAhdwGTA2Y8NjDIVwC2cOdnjn7LU3J6
	 U0wJtvHDCqxpqjx5cYxFC7gPws8GSrcxg4QVzG9MYFLZZonE3meTYGF3fsLWFEniDLc82
	 XSAeUw1DVxB/gtz1XAOJFoWpEb4tcRXvBlUjP0+bp5ty0Lwnq2I5AxsKSXBRwKiznWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408185;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=08UQV+E7J6+Z24J4MZiw6ZFCcm2C80VuPMZBhTQK4Kk=;
	b=u/0Z2rjOfzkHwNKUNUSbAKZjelkr2SNHdB6mIZ9yXNbD5jgZjO4OklvTjB/i3ekL0MHY
	 u4cZ8dN6UrVXkAcr/cPBOsb0HIAQHSZTSDoP9oG50f68LTUiovJpuxwx60lCWlq5lz9H8
	 YJ1pSmGsC/57gCL9uB8WUCyU/DZ/iFsbOmNTcemOKdvBY8OQZrcLwJBHtaxx9edE0SWj7
	 SMLPb37EtTBWZq37+Nns6Af7PIW+pcGxVJOdKtnQtOmctiGFP7Y4DICp2tMt7tvPxxGxc
	 cu7h0tzaaaNh5Ux+7f1ua/ezUmGNGTkPmeS/82t6M/aymDS8Xl0F61HT4/mNIUN/TLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PA+PyAR4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.58
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011058.outbound.protection.outlook.com [52.101.57.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE5F9606A68E;
	Fri,  4 Dec 2026 18:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE5F9606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PA+PyAR4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BV1PkQIdjVIp2gjLZztPkbwM3zK1ck0sWS+WSAOAUQYpsZP9MENER6buMFh7MeiEl/Qx77jAvEolbWeE8JbVSSYnB+43+ZGUHNRqgVJmNk1scmJhBSddy0s25AELBj467+7StJxWP8iaTL7VJGi6AWCz1BqwHUZBR0ERzzVZTGZeib9l/Vmurqv17l/FGP1gTq92BK/20bl0VI1MbONNXCKW0cvUoPBefkyju5Kmt1iTBV5rXwxdcrbJnqf2OFYlzoE1GrNgoFhjZSjhwAV0C8aZPjw7nTKavgRXVI6MpDxieNPGAmk6HCSmr1YqCWVkvXkzdkPLy4N24FycBypJPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=08UQV+E7J6+Z24J4MZiw6ZFCcm2C80VuPMZBhTQK4Kk=;
 b=gcx7yd50aIQ3JG3JSuVDak96EsKvKikQhQOk58RZ9OCkWtbcJggtpVqKLns84qxr6U04UZJoAJnvIIGDudqJc2nEMGryj78ujEShe0AFUa4oah7q9fXYdbhaRO51pJJXga+zyG7znaoYIE4+67j/2Ze3BNGmazyaCep1JVHw3w8HfgKoxllviHjrAh9qdoSxdVyXPru0Joe84RblK+s0trtVHmMYe9IQKMVUYq1ls2YMMT9yoUVFhi6aq0VVc6KplgDnv8vhmkB/PixvmrIlmn1CFONbb6iir7NxkTVnC8LSPWkRbbnWWI3Bs0O8ovhQmkBazOARYqKDVVT0Yj2EvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=08UQV+E7J6+Z24J4MZiw6ZFCcm2C80VuPMZBhTQK4Kk=;
 b=PA+PyAR4CBOX5dAf9+uxIAwkyX72F6GIBDzRhcK8k00ERWr1WsunugSpSSMQBpuy/VgOJ+gmf44E1qgwTclq0I8r+EmuFwhTIvLUZbLRclHr2GHLuhbbmjRyMYpweVCXuTqPIH47HDBbKcISBK1xL3Ob63XcNqHNbfo2ryK0i0k=
Received: from CH2PR16CA0001.namprd16.prod.outlook.com (2603:10b6:610:50::11)
 by CH3PR12MB9219.namprd12.prod.outlook.com (2603:10b6:610:197::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 18:16:13 +0000
Received: from BL2PEPF000352CD.namprd02.prod.outlook.com
 (2603:10b6:610:50:cafe::38) by CH2PR16CA0001.outlook.office365.com
 (2603:10b6:610:50::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 18:16:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BL2PEPF000352CD.mail.protection.outlook.com (10.167.249.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 18:16:13 +0000
Received: from quartz-7b1chost (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 12:16:06 -0600
From: Yazen Ghannam <yazen.ghannam@amd.com>
To: <bhelgaas@google.com>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-acpi@vger.kernel.org>,
	<linux-edac@vger.kernel.org>
Subject: [PATCH v3 0/6] PCIe Flit Logging Ext Capability Support
Date: Fri, 4 Dec 2026 12:15:48 -0600
Message-ID: <20261204181556.1418843-1-yazen.ghannam@amd.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352CD:EE_|CH3PR12MB9219:EE_
X-MS-Office365-Filtering-Correlation-Id: 4b39905c-59a4-4b19-1c5a-08df5232ae3b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|261026140227099003|56012099006|261102123227099003|261022105027099003|261021121427099003|261028144727099003|261022075727099003|261021123027099003|10067099003|261009221227099003|261009223027099003|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	v7ezCUTESZ5uQcnKLojeyUHKVcus8dTXelNyYHFt8+5gikSFedBrw0Tp/GVGqdcjAUk0NaVrzLNBqe3xwcO5ZLxD1w/dtXLu8hnUZfVzHXNrnrdQ8iQedrbzDx3mgkWn/B5llFbItV2ua2YknYxQOJlAjESsrLOjdf8p86PJt71Nk29n/uuIi7Ij6UQG1a0breo3EdMMNUQos7UwU2dV3JCBWOgIPv7p9NQoFE50JMSMZVaksDubdG2Tk9KziObZXErlzcjeDUWWL8ZbSFOCvSGUNXyN47jmwrAzbprVzXtSJ/rzD+oD5a2AKeb+Fdo8aUVeOSP5wyFkb3+G4mFh/rAurfUoky22pZFuCzJsskX/cnPyGcaQC1Pe9ov3vi4moJ50sRZbgedXKXtd53bNPGKPXHYv6MEc5El/wnA4QLo0m7zbqtrL6mS8yWKRYmUQ/BbZu3dUTbAVl2M97BWVHMMCdY6mdf6YoSWowg4eM54aLlXC3mvNRmPcVuasmHvfU81pxrkNn2+RQekUFQRkXi74rW+NerE6SF5uXy4dpxqizgZWlMavZQfM0hq3rbIiSZH2WyFWMzZYrNWGJT1HWHFdSNZD8EhB8S0yMpbfFDjFD4ofyBodvaFNjs58GIePr/tX3V3zlul4W/FRD7pmiw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(261026140227099003)(56012099006)(261102123227099003)(261022105027099003)(261021121427099003)(261028144727099003)(261022075727099003)(261021123027099003)(10067099003)(261009221227099003)(261009223027099003)(11063799006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	HMjNx1Oaajn7JP0o8RzsQ3BSWScZqsP0TkOP49q5YNZdQsoYzIIID7RCQ2F8oXSRqwwUocMuEWs9oZMbiZv7XR9xMoETlHON52mGOxEAc4z0Hj9aeL+r0p6TM23PtqQ4MOlvP0j74eWbB5cRNiDTl0AGy96boXxIimJKPGEGEd5Yp8UttdQ4VYOhTSeSAp6492GVP4yKrNBb3M1v0f7JDsmgD5aiYG7mfqI7rfTs/mErcIAhKV5EaW5TZz6L3v1/VgatyKFnHbECH4OUkqXhB7pvf9QIg7hZa+awm9Cdl+XCfv6zRf+ZQjqq9yctieo0MULGoF6I2Nkj3p9xTzVifBNpm52jkwG07cQmmKTxdHFmfempq5aUdOFbGXJJJaAQTxZ5d5WF2B9xCfbzB3A4zBlOZPidYNlJIoK/TDaJePfY7V4UrHg0KAUnZEUiNXie
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:16:13.4394
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b39905c-59a4-4b19-1c5a-08df5232ae3b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352CD.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9219

Hi all,

This set adds support for the PCIe Flit Logging Extended Capability,
including Capability Version 2h from PCIe r7.1.

I wanted to focus on the feature enablement and handling part. So I left
out the ratelimiting and sysfs changes from the previous revision.

Also, I thought it'd be good to include the 'Version 2h' capability
features along with 'Version 1h'. The goal was to avoid a bunch of
rework by keeping them together.

Hardware is not yet available for the 'Version 2h' capability. So these
patches are based on interpreting the spec and testing with QEMU models.

Thanks,
Yazen

Tool use: an LLM coding assistant drafted code, comments and commit
messages under the author's direction, checked the patches against the
spec, and wrote the QEMU model and tests. The author reviewed, edited
and tested all patches.


v2->v3:
* Drop the AER sysfs fixes (v2 1-4), now in pci/aer.
  https://lore.kernel.org/r/20261110215614.3931232-1-yazen.ghannam@amd.com
* Defer the ratelimit accessors, trace event, ratelimiting and sysfs
  (v2 5, 8-10) and Sashiko's v2 10/10 findings to a later set.
* New patch 2. (Ilpo)
* Patch 3: address Ilpo's comments.
  https://lore.kernel.org/r/3d907699-9f79-0740-2b84-7990f1e9eac1@linux.intel.com
* Patch 3: disable the counter before free_irq(). (Sashiko)
  https://lore.kernel.org/r/20260918151242.B1A821F000FF@smtp.kernel.org
* Patch 3: treat Flit Logging like the other port services, copy it to
  VMD, depend on PCIEAER.
* Patch 3: restore under lock.
* New patches 4-6.
* Drop the Assisted-by trailers. See the tool use note.

v2: https://lore.kernel.org/r/20260918145619.3016889-1-yazen.ghannam@amd.com

v1->v2:
* Address Sashiko bot feedback.
* Fix sysfs issues found during development.
* Add sysfs controls for Flit logging parameters.

v1: https://lore.kernel.org/r/20260714183950.1620016-1-yazen.ghannam@amd.com

Yazen Ghannam (6):
  PCI/portdrv: Group PCI Exp Cap services into a single mask
  PCI: Add pci_clear_and_set_config_word()
  PCI/FLIT: Add support for Flit Logging Extended Capability
  PCI/FLIT: Add support for the Extended Flit Error Counter
  PCI/FLIT: Signal Flit Error Counter events with ERR_COR
  PCI/FLIT: Manage Flit Logging on Endpoint Upstream Ports

 drivers/acpi/pci_root.c       |  15 +-
 drivers/pci/access.c          |  11 +
 drivers/pci/controller/vmd.c  |   1 +
 drivers/pci/pci.c             |   2 +
 drivers/pci/pci.h             |  22 ++
 drivers/pci/pcie/Kconfig      |   9 +
 drivers/pci/pcie/Makefile     |   1 +
 drivers/pci/pcie/aer.c        |  22 ++
 drivers/pci/pcie/flit.c       | 669 ++++++++++++++++++++++++++++++++++
 drivers/pci/pcie/portdrv.c    |  20 +-
 drivers/pci/pcie/portdrv.h    |  16 +-
 drivers/pci/probe.c           |   3 +
 include/linux/acpi.h          |   1 +
 include/linux/pci.h           |   6 +
 include/uapi/linux/pci_regs.h |  37 +-
 15 files changed, 822 insertions(+), 13 deletions(-)
 create mode 100644 drivers/pci/pcie/flit.c


base-commit: dd1f6bb875acef47745790b92fe321e15df05139
-- 
2.55.0

