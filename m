Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796200376;
	b=K2uG1SaXjLn3QzQbn4kzbDU6DGsI6hu5Y6LSISoFnAxByp5OJQbz1Jeost/iYs8GpxgN
	 iyOsZkOS1Q+SBgNfaAlsUJUyZLIrMqpaGUZ9Kt42RohCI7FeQt60c2S6VsJk1FFqeL+J3
	 JYufxz58cyB1VzcYPgsmz5e+sTEFLx87LbSeYaQYCkvFPWM15RUwQk1sWXh4U5Ytz8/rT
	 qClrZKETGiKjAQFk+fmPBnE6i4BBK7sMrb/X7C/FT6IjSKTFXOsQcFcK58H4HCTwqWaT1
	 +HvKD+A8QuOdEFyYoAH6VNzjGHg9n9bcr+vkGTHG2AlJTp7hUGWZo0haSYBNMqdiEUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200376;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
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
	bh=+kK3nIvSO0FTFS0ZSAeVfbQzgqw3X/OUF7rGxb6ttR0=;
	b=L8EFEe3fkjHuSGhpDiPOxglJzNkR/xVjX50SEVcfRc1nHbyo6s0DmPbqQv6GPdo5Rq5E
	 v5eMNEhkUl1fsveo5d/H8uXeiYni8Rfgl7WL9l7DFVCGN3GtUd5uRQUNbPTRpkjnQCLT/
	 gY7ZrRlZuVk8TAQk4guExJjY4SazdntOsWSmY1U+zMecK2K9i+gnMHhkL2q6SUcrCwT75
	 NbnVPSH/6h7kjJiUnkyy95uG2fn32soA1L4NOzF/1PgjP3ljQq+VwTBHcL825kvtKvv8D
	 bMg5J5h+Hd5PTb050LI0LI0fsvxZsZfNpGrwCuFhxY6Xdqh+G9hdtq/X+faWf5MY1Gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="c0/oOEyl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.63
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010063.outbound.protection.outlook.com [52.101.193.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E567606A33C;
	Wed,  2 Dec 2026 08:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E567606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=c0/oOEyl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XbVYiiHDCsGQcU7+h4mVpJNifN19uZq5OSxytjDvpClHxkLLIqxVpkYluqGorA1jWpNLz+le3rq4qYXoPjvKdGjrTLR+enjSqwHVjENoGRi85GxW/AOpvM5mXFN6SgLiytOzDgrT+NqzHIITv4vqvjflVMpDxttiZ/+oB2wUg10hOnAPEJYVXBIXrCDOypdkX+EryaQ+ay6Cm5mVfSRt7E/dZ2LP+x3eHPY1EXAx+Atz0MmDp1QkxhAGlKxZ6sd+npNn41ZoV3s7eQ9LnKg9PvogJvWKajv1VJCbo6Xy1CcJjkDolT9tOQR6k25wyjbOjlU3lB94ySOAA2d1nTDnlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+kK3nIvSO0FTFS0ZSAeVfbQzgqw3X/OUF7rGxb6ttR0=;
 b=uJYvqtQ5mjdO9HRCcQoF1XgJERZAK9SqYrE5WiXuPufRvj91ebSIVy/8K906erqQ3WO8oyTXQ3Qufsr1/R2Yjlvmp0uhOuplwGzoVIkQB5mef/EspGZ9E+57ZdjLlld1MWdnyhtczxZjhU8/Sz549EMjN2J0y2kjM0pmDeupNvhcJXwL1a1syuDoK6aorHgNgnT4oi6nIJnefM9I99Nuq9rPhZDrJCfhtX/lh/3ynO9/myyYC/ZieqeEiQinoAHJjRCnirNxl/SQtNuFg1BJO6bLZwylcef0yXQ5jE/epMX3lCfL+hLIjvHvczsv5RDNN1tOjFsJApKAxQk723gbpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+kK3nIvSO0FTFS0ZSAeVfbQzgqw3X/OUF7rGxb6ttR0=;
 b=c0/oOEyl78iK8t5aLS3pe2hIrUa5U94C/WosynajlRW9r2t/QxlqmwcFwLetLObkBnPx2ZJ5XxC9YDAsxv9XZxON9ouv+Iq6NVits3NjF+QbW1JcRR4GTQr2hWOIDI5sY7LYyEatsh0D5hPAHkSgmuzMvQopDW3yh3z6RjqYfYtoObRgOoTGjG0OyBkfz56T/x0+vJ4UFMb98IrPJqfnSJIYN/TMkWOD69i5JaN1vqCo35zG1W6hMLsKTYiFPeti3RlsiG3genUuf8jNFz2xOdvjJqrKS4dT25KaCP/6glkQ4A1y2l+5/R4Yn4n0XV9n9CUWL2ExBvN5Paa7NKWOIA==
Received: from BN1PR13CA0002.namprd13.prod.outlook.com (2603:10b6:408:e2::7)
 by DM4PR12MB6424.namprd12.prod.outlook.com (2603:10b6:8:be::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:32:49 +0000
Received: from LV8PEPF0000005B.namprd02.prod.outlook.com
 (2603:10b6:408:e2:cafe::85) by BN1PR13CA0002.outlook.office365.com
 (2603:10b6:408:e2::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.4 via Frontend Transport; Wed, 2
 Dec 2026 08:32:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 LV8PEPF0000005B.mail.protection.outlook.com (10.167.245.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 08:32:48 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 00:32:30 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 00:32:16 -0800
From: Alok Kumar <alkumar@nvidia.com>
To: <dakr@kernel.org>, <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
	<rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
	<linux-pci@vger.kernel.org>
CC: <alex@shazbot.org>, <jgg@nvidia.com>, <yishaih@nvidia.com>,
	<skolothumtho@nvidia.com>, <kevin.tian@intel.com>, <airlied@gmail.com>,
	<simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
	<boqun.feng@gmail.com>, <gary@garyguo.net>, <bjorn3_gh@protonmail.com>,
	<lossin@kernel.org>, <a.hindborg@kernel.org>, <aliceryhl@google.com>,
	<tmgross@umich.edu>, <markus.probst@posteo.de>, <jhubbard@nvidia.com>,
	<apopple@nvidia.com>, <joelagnelf@nvidia.com>, <ecourtney@nvidia.com>,
	<cjia@nvidia.com>, <smitra@nvidia.com>, <kjaju@nvidia.com>,
	<alkumar@nvidia.com>, <ankita@nvidia.com>, <aniketa@nvidia.com>,
	<kwankhede@nvidia.com>, <targupta@nvidia.com>,
	<linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
	<boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
	<work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
	<kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
	<peter@colberg.org>, <xinmengs@nvidia.com>
Subject: [PATCH v6 01/34] gpu: nova-core: populate VF information in GSP_INIT
Date: Wed, 2 Dec 2026 13:58:25 +0530
Message-ID: <43b3d9be2e85a1da99e410ef662e071f2176431a.1796191007.git.alkumar@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796191007.git.alkumar@nvidia.com>
References: <cover.1796191007.git.alkumar@nvidia.com>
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
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005B:EE_|DM4PR12MB6424:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b58771a-f2fe-473d-385a-08df504ed8f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|7416014|82310400026|261028144727099003|261022105027099003|10067099003|11063799006|56012099006|261102123227099003|261021121427099003|261009223027099003|261021123027099003|261022075727099003|261026121527099003|261026140227099003|22082099003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	3rKwyPoUwKjDmc8Dn38fjkHWjE81Z8twV37jpfhbEWD2MdMZfEIdrgl+ONxN6IFb7ffuSPeNhLavtePPD6DyzXpfcqugr1lQM+SdCF3QWshyDqcg9l8oRtda+tm84icLPg8i7aQuQqEHjbMNUoA9Oti7WetexDeqjby/3K5wSchTuSNyUltZ8P6pFvCoXlKc9hA+rMQyDwCQumGIuXp2+ZysUI1d7XDhIDZtLs2cCgXGm+SLZGRMDi58y1i0K5/CufUxeU2D8ZslVHJw0NDbM2hC7qkQiwB+vr33Exon8KDTxDYwsOMlME9SclXv0aR8Rwv+h8zfnrx2ceh5BRl61d33EFX5l/r+KjzavH70RwheD+3rsuoS4G9llbWcNG35qNFN5QCpS86oUY0J/90L/X40CJ8v7WPfAVNN4RCZO8hNAFp0AVzS9+XWhb65BpFL0gITFQZQVYtrVmbwdpC/qUPA2EwBNmoPluX90F+A+6A2rbzgiGnBoRBe6AnlTKpEshwNwXk8Xq3bNdmBBCBNscT3g3XIl/WRd/HAXMnYoOBgW0O1y4MVs/9sgovmHry0EMJKAZw4WtkX7SrA+KBkO/rQ87fjNkicWDydjTJTo+2l2mRrn5nZr1vZXtpCoigcUOyTWL3W2n1JlF2fbi1oMPqRc71AJUtPAhQUv6wv7CgUDU+1rXLK/hDWxTzvNeKNjoU7+9KrblLYVaTTHEhkjw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(7416014)(82310400026)(261028144727099003)(261022105027099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261021121427099003)(261009223027099003)(261021123027099003)(261022075727099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	UfI+nzRkV494Tz89QGmV03cDK7zEuxpZM8E5AmUxI0TjgCiY5H3Wpo515epU7icTbQ9BmZYoZH5wT0eOcwpRucKjZKzF4h5BETNcdM/OQprGkq/L5uUpI+oWEKVA6+VOetuRIo6vzw7VVkTp0Fr3cjHzUztyO51CTAcKVw2aXvu7oIPnTy7o9bAK25A8o1vFKtMV4u70QCNr6NKFaHoXt5mvKCqoHBjEWfLE3zRW8dMqnaH0lZvBIsyIrkzJ5uZUsg+z3kRjIAH/qF/FGro4+oLSbYWob3z7cZdy57qWwiMCUgn/SKWpeJkzxr5aNwlYgV3ghFlJ/srWKHNtA8OpxOZCMtBeLSM/87qToO9zg2alzSWltUDcywYTT+TO/SHb6h/wjBYpyaphHWPLIU42hcCIx4o3jD3TDzCLVjyC1U/cRdBy3IdqKQlI9EQgqwRz
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:32:48.6152
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b58771a-f2fe-473d-385a-08df504ed8f5
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000005B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6424

From: Zhi Wang <zhiw@nvidia.com>

GSP firmware requires the VF BAR layout to route interrupts and doorbell
events to individual virtual functions.

When vGPU mode is enabled, read the VF topology from the typed PCI SR-IOV
extended capability and populate the existing NVKV VF information schema
in GSP_INIT.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/fw/commands.rs | 49 +++++++++++++++++++++++-
 1 file changed, 47 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index 1ed839f0eb15..6cfd6c48eac4 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -171,12 +171,24 @@ fn encode(&self, encoder: &mut Encoder) -> Result {
     }
 }
 
+bitfield! {
+    /// VF BAR address-width flags sent to GSP-RM.
+    struct VfInfoFlags(u64) {
+        /// VF BAR0 uses a 64-bit address.
+        0:0 bar0_is_64bit => bool;
+        /// VF BAR1 uses a 64-bit address.
+        1:1 bar1_is_64bit => bool;
+        /// VF BAR2 uses a 64-bit address.
+        2:2 bar2_is_64bit => bool;
+    }
+}
+
 nvkv_encode! {
     /// SR-IOV virtual function information.
     struct VfInfo {
         total_vfs: Key<u32, 0x0080>,
         first_vf_offset: Key<u32, 0x0081>,
-        flags: Key<u64, 0x1003>,
+        flags: Key<VfInfoFlags, 0x1003, u64>,
         first_bar0_address: Key<u64, 0x1050>,
         first_bar1_address: Key<u64, 0x1051>,
         first_bar2_address: Key<u64, 0x1052>,
@@ -238,6 +250,39 @@ fn new(dev: &pci::Device<device::Bound>) -> Self {
 ];
 
 impl GspInitRequest {
+    fn build_vf_info(
+        dev: &pci::Device<device::Bound>,
+        vgpu_state: VgpuState,
+    ) -> Result<Option<VfInfo>> {
+        let total_vfs = match vgpu_state {
+            VgpuState::Disabled => return Ok(None),
+            VgpuState::Enabled { total_vfs } => total_vfs,
+        };
+
+        let sriov = dev
+            .config_space_extended()?
+            .find_ext_capability::<pci::ExtSriovRegs>()?
+            .ok_or(ENODEV)?;
+
+        let mut vf_bars = sriov.vf_bars()?;
+        let bar0 = vf_bars.next().ok_or(EINVAL)?;
+        let bar1 = vf_bars.next().ok_or(EINVAL)?;
+        let bar2 = vf_bars.next().ok_or(EINVAL)?;
+        let flags = VfInfoFlags::zeroed()
+            .with_bar0_is_64bit(bar0.is_64bit)
+            .with_bar1_is_64bit(bar1.is_64bit)
+            .with_bar2_is_64bit(bar2.is_64bit);
+
+        Ok(Some(VfInfo {
+            total_vfs: u32::from(total_vfs.get()).into(),
+            first_vf_offset: u32::from(sriov.first_vf_offset()).into(),
+            flags: flags.into(),
+            first_bar0_address: bar0.address.into(),
+            first_bar1_address: bar1.address.into(),
+            first_bar2_address: bar2.address.into(),
+        }))
+    }
+
     /// Creates the request for `dev`.
     ///
     /// The registry keys are [`REGISTRY_ENTRIES`], plus `RMSetSriovMode` when `vgpu_state` reports
@@ -273,7 +318,7 @@ pub(crate) fn new(
             host_arch: HostArch::host().into(),
             bus_device_func: u64::from(DomainBusDevice::new(dev)).into(),
             regkeys,
-            vf_info: None,
+            vf_info: Self::build_vf_info(dev, vgpu_state)?,
         })
     }
 }
