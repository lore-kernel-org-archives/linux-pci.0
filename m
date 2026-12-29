Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798552565;
	b=tZ7uw5wAjLXOjtnE0BB9Yfe2xUl6VCMl6jah65IL637vGo3oCLYrdXi0jGsDs/0W+L8q
	 Qhzuc0GLspu94HTdVp2RDTjvbXhbsPz6e0tp/wcOeAyxAT+I+Mhh62CTlu7S9N3BRJwkU
	 vDJaB41dOX/E9amc9enXkWF03zcOPXmzYmOlE82UTllAj/HWRBBGgivAuVa2O815QIZYd
	 kYqYpFjsBXMRXTrTVCq0z+PUdyWq4n/e18twErSc7/oB+I+mBObVS60KN48HTddGpnw1+
	 OoGXR7aXwEa279glqzROpJ8cYYQhTQXzqbzjir7WN/xK0/9Wz01xzDCEKGoiLdSdfKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552565;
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
	bh=akSx6ivvJKNdB0/SZMVH8ghUV60hpZkQUvKvKzoqH9U=;
	b=w18YaR9n7I8+tVgJHBgnPRnTuEfLPoXOAegeIMiDfURiaxaeo0mlZO+ppLnLodGS1ooe
	 c4rRu9nSb2JcrErCxaT1ZpOJ5k5QjBt1XxVwckBxsCsmR1h8iKWEZqd+8MaoXqLB/J4iR
	 YgpkYKxUzzzPVbQuDGvSFmKb9eCwYW5ilaF0N+tFtGeS3St+ApKx0dFmSs7UMFLmdKKnP
	 cZYJFDeIYJtzu4XZmDis9LvSTYzUGLuV9WfgUSy8rixy2qKJT6bnlej9gWlZkqnYWX9EX
	 yytP0veCnxA8ZdYX9HJNHJK5d/uYVmq6GGl9aTUHwq6EeQpYCJT7bKQ4Jbc4lgH9/eQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PdPdxxVe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.49
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010049.outbound.protection.outlook.com [40.93.198.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3BB2606A682;
	Tue, 29 Dec 2026 13:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3BB2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PdPdxxVe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ChGOVUrhNhHKENUnz6PiHMh7Do8nIWWafDxuLWvIDjZceB7utskBubyHGfEDAsIk8vicf3uJd0npcJHoI5UpC+LFHyANBhuPLhhyEclcjiNHKpwhz4Fa9tunndcSxxCvzJB4kt0Magf7j804nNb/BdGZNaMu1mbhhiKlOd+iUhwBSdStAxzqmM+nwdgpcrKsxHsYEloIwk8f0v/XJjg8lcwQBtqakqlUSU9XpCwOVDn7nxxFiCm5kSEbbKKv0o0cyQm1r4vq7qVzb+XrN4qtrTG6eVT2Z9aTTgIG1Y2usmQ08ea0Azp2hooLOztMXr4vknLmH/x8dqyTa8po5eXc3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=akSx6ivvJKNdB0/SZMVH8ghUV60hpZkQUvKvKzoqH9U=;
 b=pmw69rj8G2dnljieJfofhU6NhQ4VQ8qKZlosAkRrCzrQSSLoFh8Jr7PBheLIqRjAZB+POzJi1nH3PfvjPgJNYevx7L+fKXfjZeaxOuBt39EpluJBj9ERaUEBxdodnfUswOBzRESB9omq2n6Co5eWI1qEcZSrlbTY5HgSo/gpDN+HzRS7UHIkafsdL3NHxBWJJfYYnMcTntIsXqQKsY+VEdEPTDcivcdE+iniQdTTHyZSZhJwi4EB4IpWwUPu+3r9Z5G8nIziuGf6RQZI5VSOP3/KJAzJfgLFa1VxUqtx1FrO09+HOoPcPy+j7ltV+96WiNcftL6vDuWtQxnsc1N/hw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=akSx6ivvJKNdB0/SZMVH8ghUV60hpZkQUvKvKzoqH9U=;
 b=PdPdxxVeBYQKRooRMN5d1z3V8lo7UUmbEcMshxCcVCX3tzsR7qE6o+txfzEZEtA8OqdGr19t3aySZQ7fBRArosd0/WMENiKvD7qlR8ceddPPL2khxrmUs9LWOccmONPu8PU6TCcFQqHB+f7FZMmH3abXz2HsJgDrP7Ubu7oCMoVm0O/EyqYwgK/06RATUimGv5ZLtRkbNVrWGs1oTNwJ4PwOHBbMtc3ekXLh8y3Y3ajcxYFqNVaoHFDEnkyeUPbt7u5Dibsq6XxvuUK04fijnBpZ0BxF56bJBI0Y3QMA72fNvdPCXepieZf334Q7Eqzwi+Dps4+UfS/HcTP3Z4vSHQ==
Received: from CYZPR12CA0013.namprd12.prod.outlook.com (2603:10b6:930:8b::6)
 by SA3PR12MB214768.namprd12.prod.outlook.com (2603:10b6:806:53d::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 13:55:59 +0000
Received: from EA8PEPF00000008.namprd05.prod.outlook.com
 (2603:10b6:930:8b:cafe::e) by CYZPR12CA0013.outlook.office365.com
 (2603:10b6:930:8b::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Tue, 29
 Dec 2026 13:55:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 EA8PEPF00000008.mail.protection.outlook.com (10.167.249.231) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 13:55:59 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 05:55:43 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 05:55:28 -0800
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
Subject: [PATCH v9 03/29] gpu: nova-core: vgpu: initialize runtime parameters after GSP boot
Date: Tue, 29 Dec 2026 19:23:56 +0530
Message-ID: <0ec3f6dab16ea03373abe6a2efc2ef52b0cfae97.1798550026.git.alkumar@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798550026.git.alkumar@nvidia.com>
References: <cover.1798550026.git.alkumar@nvidia.com>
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
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF00000008:EE_|SA3PR12MB214768:EE_
X-MS-Office365-Filtering-Correlation-Id: 801bd80e-f378-4394-3ac4-08df65b377ee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|82310400026|36860700016|23010399003|376014|7416014|1800799024|11063799006|56012099006|6133799003|3023799007|18002099003|22082099003|261028144727099003|261026140227099003|261021123027099003|261009223027099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	gAHmaZadB6i/pcbrwOtLR6fDcGtAF6mn+nG1yWrXCZRx+tJ3NiO1DUgON6uFY6Eki0Xhkfd/+JZUMA9vE3gU0fBGwpE171nFicL/y+cR7XXAAwCYPlO7WZ7FQfMiae11STpYllakVodU/C16KO/xlG+fEE/P5Vc3U/x9VUQK8DYpQoES7/NyyZLmRJjcH5W9ylnQCA1sdsPdBtjFfvh6i3TJuRSD+/HnjfBfPy7AE+EIC0GdMjmAlhm5P2DzPJ0xoqCydDRekzd58yHOLAt4OyRhQcmzNGhpguuZ1ZgqIBKdoUmUx1BLBrXOnI8XNkRcYy1QNHV62siCKo2kdo3VkeEi4TmuV+hJiYuEdkpzEFx2/+UUZxXJ4TTaHFnXlTLIcam+vRdjsEc2T2XUGgJyTlcXR5A9UYkPp+F8hUwd08eeeu4UbMZLACO53u5HI95eAM0PTEyVX6JvryMPj89RJh3FhwER+QloeVpNJFT6bzFq3XEk9Tqkw0o93knjeLV8clQP1U2WXouROUhfiuXS7OP+u/Rt8DA/ULduuJZhnxPNC1a2oyYijY2mvDmRWPI67BrfhtbZGveVOPNvoD9T5CBs2xYpVp3SIrkot8NLp7N154dWDtEmQVqlqZI4eTx1NPDVeNdRZD/D3NSZdVS8nIzeLbrL1TiAjvLvXLGj+SuTrh3IAiJ52v4cCL/RJ2OftC7hA2PMx6LAPvffYrxdDQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(261223233116899003)(82310400026)(36860700016)(23010399003)(376014)(7416014)(1800799024)(11063799006)(56012099006)(6133799003)(3023799007)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261021123027099003)(261009223027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	00jZHRIKr5iWoPCrifmjn3f/S0Vou0qX1SF6BHOcQ5JRRb919rIxWmLJ8M9b9dhwqUpqNThAerT3uUb0khgiCL/QbfwE/iHwiO04oEdf1KZOqHRaYFg9qdg3TwDZd+Oqk7nfwI7sl6ZD6SwRkSoQpyvRQqIydq4I9Lad5csyUVGJCsnT9DCGyNgPt4bJ2SCrQ01Scjz78Cwztg6EBpI3CgVrSDnjNCkCXd3V85wJsm5fJp4C4zEogjPQrb2Kfiw298WWiVolfdeqVrzwgy3UmIAM6fNTSL729bDBe9w+5gu+OYl9maHxHsFoLQEznqMoEjm7NvJuoGTG/Z2KPoMiAenZXXI+454VHcK4uZRLIgBb5kLB8g4r2Ymd1RbuwJNoXGW5cOidCofE2IWbwZYna+CmtbgAXjrsw15E8qyZEr57Ah2tpRaf7f0PAtvAe5To
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 13:55:59.4878
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 801bd80e-f378-4394-3ac4-08df65b377ee
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	EA8PEPF00000008.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB214768

From: Zhi Wang <zhiw@nvidia.com>

The vGPU manager needs the VMMU segment size and FIFO engine topology
returned by a successful GSP boot to divide instance resources.

Construct VgpuManager only for a vGPU-enabled boot. Retain the GPU-owned
channel pool, the ordered host-driven engine list and the VMMU segment
size. Expose the existing decoded VMMU value from GspStaticInfo at its
first consumer, preserving zero when firmware omits the key.

Keep the runtime values in the manager for its instance module, and drop
the manager before the channel ID pool and the GSP resources that own
the FIFO engine list.

Cc: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/gpu.rs              | 23 ++++++++++++--
 drivers/gpu/nova-core/gsp/commands.rs     |  5 +--
 drivers/gpu/nova-core/gsp/commands/gmc.rs |  1 +
 drivers/gpu/nova-core/gsp/fw/commands.rs  |  5 +++
 drivers/gpu/nova-core/vgpu.rs             | 37 ++++++++++++++++++++++-
 5 files changed, 66 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/nova-core/gpu.rs b/drivers/gpu/nova-core/gpu.rs
index be409c43a81c..020b1f96fcfe 100644
--- a/drivers/gpu/nova-core/gpu.rs
+++ b/drivers/gpu/nova-core/gpu.rs
@@ -57,11 +57,14 @@
         Timer,
         TimerState, //
     },
-    vgpu::VgpuState,
+    vgpu::{
+        VgpuManager,
+        VgpuState, //
+    },
 };
 
 #[cfg_attr(not(CONFIG_KUNIT = "y"), expect(dead_code))]
-mod channel;
+pub(crate) mod channel;
 mod hal;
 mod regs;
 
@@ -389,6 +392,8 @@ unsafe fn new(
 #[pin_data]
 pub(crate) struct Gpu<'gpu> {
     pub(crate) spec: Spec,
+    #[uses('chid_pool)]
+    vgpu: Option<VgpuManager<'gsp_resources>>,
     /// GSP event interrupt registration, and the enable of its subtree.
     ///
     /// Must be kept declared *before* `gsp_resources`, so that the handler is unregistered, and
@@ -600,6 +605,20 @@ pub(crate) fn new<'a>(
                     bar1,
                 )
             },
+
+            vgpu: {
+                let info = &gsp_resources.get_ref().boot_result.static_info;
+                match gsp_resources.vgpu_state {
+                    VgpuState::Disabled => None,
+                    VgpuState::Enabled { .. } => Some(VgpuManager::new(
+                        chid_pool.get_ref(),
+                        info.fifo_engine_list(),
+                        info.vmmu_segment_size,
+                        cv!(TOTAL_CHANNELS.get()),
+                    )),
+                }
+            },
+
         })
     }
 
diff --git a/drivers/gpu/nova-core/gsp/commands.rs b/drivers/gpu/nova-core/gsp/commands.rs
index ea71710c94ec..cca8722e0b4f 100644
--- a/drivers/gpu/nova-core/gsp/commands.rs
+++ b/drivers/gpu/nova-core/gsp/commands.rs
@@ -11,7 +11,7 @@
 
 use kernel::prelude::*;
 
-use super::fw::commands::FifoEngineList;
+pub(crate) use super::fw::commands::FifoEngineList;
 pub(crate) use crate::gsp::fw::commands::PowerStateLevel;
 
 /// The static GPU configuration, which GSP-RM reports in reply to [`GspInit`](gmc::GspInit).
@@ -26,6 +26,8 @@ pub struct GspStaticInfo {
     pub(crate) usable_fb_regions: KVec<Range<u64>>,
     /// Exclusive end of the FB physical address space.
     pub(crate) total_fb_end: u64,
+    /// VMMU segment size in bytes, or zero if GSP-RM omitted it.
+    pub(crate) vmmu_segment_size: u64,
     /// Host-driven engines in firmware FIFO order.
     fifo_engine_list: FifoEngineList,
 }
@@ -69,7 +71,6 @@ pub fn gpu_short_name(&self) -> Result<&str, GpuNameError> {
     }
 
     /// Returns the host-driven engines in their firmware FIFO order.
-    #[expect(dead_code)]
     pub(crate) fn fifo_engine_list(&self) -> &FifoEngineList {
         &self.fifo_engine_list
     }
diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nova-core/gsp/commands/gmc.rs
index a8dfa2e3a71d..5b7dca7edaec 100644
--- a/drivers/gpu/nova-core/gsp/commands/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
@@ -159,6 +159,7 @@ fn read(payload: &mut SBufferIter<core::array::IntoIter<&[u8], 2>>) -> Result<Se
             usable_fb_regions,
             total_fb_end: reply.total_fb_end().ok_or(EINVAL)?,
             fifo_engine_list: reply.fifo_engine_list()?,
+            vmmu_segment_size: reply.vmmu_segment_size(),
         })
     }
 }
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index a44910c3c369..9887b85064fb 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -534,6 +534,11 @@ pub(crate) fn fifo_engine_list(&self) -> Result<FifoEngineList> {
     pub(crate) fn bar1_pde_base(&self) -> u64 {
         self.bar1_pde_base
     }
+
+    /// Returns the VMMU segment size in bytes, or zero if omitted by firmware.
+    pub(crate) fn vmmu_segment_size(&self) -> u64 {
+        self.vmmu_segment_size
+    }
 }
 
 nvkv_decode! {
diff --git a/drivers/gpu/nova-core/vgpu.rs b/drivers/gpu/nova-core/vgpu.rs
index 344ad2311466..c445a6ae4cf1 100644
--- a/drivers/gpu/nova-core/vgpu.rs
+++ b/drivers/gpu/nova-core/vgpu.rs
@@ -14,7 +14,11 @@
         Fsp,
         VgpuMode, //
     },
-    gpu::Chipset, //
+    gpu::{
+        channel::ChannelIdPool,
+        Chipset, //
+    },
+    gsp::commands::FifoEngineList, //
 };
 
 mod hal;
@@ -81,3 +85,34 @@ fn detect_state(
         }
     }
 }
+
+/// Runtime resources for an enabled vGPU boot.
+pub(crate) struct VgpuManager<'gpu> {
+    #[expect(dead_code)]
+    chid_pool: &'gpu ChannelIdPool,
+    /// VMMU segment size in bytes, or zero if GSP-RM omitted it.
+    #[expect(dead_code)]
+    vmmu_segment_size: u64,
+    #[expect(dead_code)]
+    total_channels: u32,
+    #[expect(dead_code)]
+    /// Host-driven engine IDs owned by the GSP static configuration.
+    fifo_engine_list: &'gpu FifoEngineList,
+}
+
+impl<'gpu> VgpuManager<'gpu> {
+    /// Retains runtime parameters from a completed vGPU-enabled GSP boot.
+    pub(crate) fn new(
+        chid_pool: &'gpu ChannelIdPool,
+        fifo_engine_list: &'gpu FifoEngineList,
+        vmmu_segment_size: u64,
+        total_channels: u32,
+    ) -> Self {
+        Self {
+            chid_pool,
+            vmmu_segment_size,
+            total_channels,
+            fifo_engine_list,
+        }
+    }
+}
