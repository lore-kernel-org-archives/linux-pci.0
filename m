Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797533547;
	b=O8CcxN5YecGYlmHfWYFLtYniI/zBCl53verEnTzWLMlr+RKWWBaCu9Faig9dciiwznVC
	 Miw6oGeZKCV/x4FNR2YIsHU+UmUvufSdeWvu8dsknpbeIQuZNJa5PVIo5vTMRraJ9a01/
	 3Yd0rXIY7nTbOHW46ZRG71X6IZqmbkB4BSHeQEMYQjXYqEa6YvSAOEtGfa7UuNJuogKJR
	 O8w8fBCfcxVBV7JUasAPvFht0BGToUMb6yHqsMJAAfeQ7nWaDuO5NKAZShmRP8jF+ZqPY
	 vNm1Q6fsOpc+57MHHm/tJRBfyUfpDsph88eCDQImovvjlRC+e9NDaMovYZ/R2Y4c8QQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533547;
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
	bh=hgG5StQcJuCNBdGPwJ7wtd7uvZDW4EGOL7HWfFSmt/0=;
	b=zqiVaK9fxBT8zW6SS38+h3tVSSHzVd1nfEkEvMa0+OnSfuMWLnQflDlrBiiB+VmbC/OV
	 kUNrbVTfN3cfqA/gON5nL+G9PoeQt2U/HMaMMcagMfR5RMe/kM6p6hC0nsCQAmOEF25eO
	 /phvVJRwmtsMOplLeV/tE5J4xD4XbsnYV8isxDUXux3kWwYrwO+Scn3xJx/hyo1k3iRMf
	 b9Lx9WqrL1Em873f15vEhunBH+6qWML2F5NQIF5u+kqVNCrXxesphBE568Wtvmu1aTkqg
	 BYWHtIVr5W8SeynPEu5FpYBYH85s02DtAJCT5lsEcTgR2Mtx+G59zkh73XrtP3MN7Nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RRxWQbYA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.24
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013024.outbound.protection.outlook.com [40.93.201.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 477F9606A329;
	Thu, 17 Dec 2026 18:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 477F9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RRxWQbYA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ACIDll1hgxPS0YejaHHqACsChrVmPHJcpJG6WBSDm/CiGSRVJfTrioXZj8iSzHF8KXvjBvI+paftKPrDcRPLB3rbWKmgXSCGYfBcCpQ4xHiiSoeo8xNVPiXuoKZDPvXDnjfQ46WftU31bS+KgRfcfjQ1FirsBbdXYjmxmSmjliyuU4O6vQ6dxwb9NY5VtjMlSpAoV7clTU7ik9fOHo1ELBYg3KQVwzE6KcgWn3z45RlfL2WTIesI8oq8I3rt0pdGgP4OhNdptS+vNLdbNqVtPq0t2D+gq9lYANcitvE7lpWTS4TQD3hNPSm0c2OuvGNAJecosvRlNl17ubRGIZiOuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hgG5StQcJuCNBdGPwJ7wtd7uvZDW4EGOL7HWfFSmt/0=;
 b=TKCjtJ7hjSUoGfkZDUylWo2t+GnVDP8Bzj2WmW0+1+YvHKpsRgfbpEdumwemoZKdVYRhvhWy4POa11EiPVEFwUpFuyRe6Kl9e+hVkF4xOk8L211p9FGTsQE6rM7EdicocVl/DwUB1rHdJNsmPtNIZ/hGWEchxp8+n3Pw4pGnKPYbckaUEduvRwxJX8BtiwaJNlaOWvvEJIAzbeA54inkeaJRo+sc3yvBBGrykMDNIfOROop63xU5OYyb8/nAeNThPDaUn9fDxCs/mb4GFQo1w7DNAANj3mH+zVkz5NsKhaBev2l/VSrTSrXhxHh+ovUMIdEkJLlW1HObWvVB69RllA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hgG5StQcJuCNBdGPwJ7wtd7uvZDW4EGOL7HWfFSmt/0=;
 b=RRxWQbYAXDJ+U9EYWUkN/MYYZxKVmRhSzqIkyCqUlZV7abf/+k4MI4baP33MkYHuKbXN+scmpWqO6bmFYN0NE2o8NPq4lS3qEjHVFPvqJUDek0ADJaF5Ff+QQWfCZGzEWHQwni1nAPdF/OtlPAqAHWQFPPqXwqU8NiwzBE3HRwu9jn068zXW6/wmXur9tN+/9HdaEyQTp2qGZh3GXqUa55/mpjzWmyqYecuOQ7cbzVLTcKMz5O0YxQxDmsgEWfECuY3GpilRvY18I0lPPhdA1/cDo4waE/Fkc6XPGQ4g5pqnMTaMnuOOt2XByOpDq6rsoToGNgdudVq5ZDoeY2Lv8g==
Received: from SJ0PR13CA0218.namprd13.prod.outlook.com (2603:10b6:a03:2c1::13)
 by BL1PR12MB5732.namprd12.prod.outlook.com (2603:10b6:208:387::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 18:52:19 +0000
Received: from BY1PEPF0002695B.namprd05.prod.outlook.com
 (2603:10b6:a03:2c1:cafe::7f) by SJ0PR13CA0218.outlook.office365.com
 (2603:10b6:a03:2c1::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Thu, 17
 Dec 2026 18:52:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF0002695B.mail.protection.outlook.com (10.167.244.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:52:19 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:51:56 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:51:41 -0800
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
Subject: [PATCH v8 26/32] gpu: nova-core: vgpu: negotiate the GSP plugin RPC version
Date: Fri, 18 Dec 2026 00:14:34 +0530
Message-ID: <48bb7839f33d762715ca2d5d00fb9826dcdf2354.1797530386.git.alkumar@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797530386.git.alkumar@nvidia.com>
References: <cover.1797530386.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF0002695B:EE_|BL1PR12MB5732:EE_
X-MS-Office365-Filtering-Correlation-Id: 77f373fa-a537-4d5f-ff25-08df5c6ee0ad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|7416014|36860700016|82310400026|376014|11063799006|56012099006|261009223027099003|6133799003|3023799007|22082099003|18002099003|261022105027099003|261102123227099003|261026121527099003|261021123027099003|261028144727099003|261026140227099003|261022075727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	GXb4Dp1wOleCii2kuLp1c+nO3CTpCWf6G/l/MDXEZ98yf6MC03YB2rqcGfRLl0jGyWdBs+npW1H+rl16OLsnxDfEKNZzSeM7a6BT2YncyEruQsKpk4Ge8IMVDHnBOXyv/QIfIZsJZZ1/NYpoXsCnxte82M5unqcJzLgjZiu0BPYRSQUmfbQhFDNyGqabFTX8qReKHubaIDTG9X5ByNQVRjEAMNcuJSRykNQbDa+gxX+ako8WRYjTytD0KERUUXlMrVbje7kZcRds2+Tqlmk/Ayd3Y8foGq1O4XTQy/Hk8PvIEoBbg3qPRr/eV3/HG04XAPk7leytgpynSnJnXSoudJzCAVYZnY23Rce3IZ97Fa3B2+xcgp5M2+k1npBZlQRmfE4A3sWMLNeSKZVkCWqgRHrhVY+2KQ5Rm6gWiTKBR0GvJoZypbIgpdumK6Ftw2nSprZOhwwnEkdTV1+GCXZLANdr7iOTXi1ZtJJk5zWu8nRHkjfwwVqTmkxXUY/NfK+Uocv+xGMy9F+L4kqfhml12Kn6sHeVm62Eg6ZtnWD5bKimz61HVAhg4dQNVbLSl3cIX4vYL6J6sD1gjap7Ul8K4MgXA5dDt2+iyXHK72ewbUYv5kGdsc44lWf57RBPyqXagUFi3rt8+oqpr/ikHJuDuXWlEa82UgAtgNoMf+c2oEucsMfG36YcZbwEXTHuJmlbKgqNQXqvPpcD/dC3kos5vQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(7416014)(36860700016)(82310400026)(376014)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(261026121527099003)(261021123027099003)(261028144727099003)(261026140227099003)(261022075727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	09y5a/QO2vjU4UqBCKtcb5TUpWrEk+zXBtKiL3b5AxXl8vaYpVZcbia88DfAuxIBNqzBrMjFsYKZH07O01cnruPJUItd+y9zJyRCuSMgSVojGDymCkjNpTI4J1n8wFTE9s8GgSga2CNh81ZbKhOqwwTxbEMtZiEwpOjZ4EWq1p8exVayUN4eOx/O8wmmIS8o+H24ILYY/AT0l8znJXd9R/XkBLeGGZr5CEg18mpqvrStUUKpET5HQGzastbAXx1UBobwr4sO3a3ac45O6fwY0k8YakA3VsJfD5NGJNC21RtyZO0w8ny6EVDdqswB9mlHXlgzBoP8zxfF4x52xBNyxgKtzsy0vd1F3daWypWETeHEo/17Kmct4touzsc0FUW2WY6CG13fIKkVJc37oMPJoHsbonloPfNJhZC0gXIu2O/5zC915F5Th3eclyIVL0Gq
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:52:19.5281
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 77f373fa-a537-4d5f-ff25-08df5c6ee0ad
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0002695B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5732

From: Zhi Wang <zhiw@nvidia.com>

The host must negotiate the RPC protocol with the booted GSP plugin
before sending instance configuration.

After observing the plugin's ready marker, initialize the shared RPC
buffers and submit the existing typed version-negotiation request
through the instance's PluginRpc channel.

Co-developed-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/vgpu/commands.rs       | 20 ++++++++++++++++----
 drivers/gpu/nova-core/vgpu/fw/commands.rs    |  1 -
 drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs |  2 --
 drivers/gpu/nova-core/vgpu/instance.rs       |  3 +++
 4 files changed, 19 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/nova-core/vgpu/commands.rs b/drivers/gpu/nova-core/vgpu/commands.rs
index 54285cace160..fa41f6943c2d 100644
--- a/drivers/gpu/nova-core/vgpu/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/commands.rs
@@ -39,11 +39,15 @@
     },
     sbuffer::SBufferIter,
     vgpu::{
-        fw::commands::{
-            AssignedVfVgpuType,
-            VgpuProperties,
-            VgpuPropertiesSchema, //
+        fw::{
+            commands::{
+                AssignedVfVgpuType,
+                VgpuProperties,
+                VgpuPropertiesSchema, //
+            },
+            RpcMessage,
         },
+        gsp_plugin_rpc::PluginRpc,
         instance::Gfid,
         Dbdf,
     },
@@ -271,3 +275,11 @@ pub(super) fn send_cleanup(dev: &device::Device, cmdq: &Cmdq<'_>, gfid: Gfid) ->
     dev_dbg!(dev, "cleanup: gfid={} done\n", gfid.get());
     Ok(())
 }
+
+/// Negotiate the host protocol with a bootloaded GSP plugin.
+pub(super) fn negotiate_plugin_version(
+    dev: &device::Device,
+    rpc: &mut PluginRpc<'_, '_>,
+) -> Result {
+    rpc.rpc_call(dev, RpcMessage::VersionNegotiation, &[])
+}
diff --git a/drivers/gpu/nova-core/vgpu/fw/commands.rs b/drivers/gpu/nova-core/vgpu/fw/commands.rs
index d8aab1419696..48acc54a467b 100644
--- a/drivers/gpu/nova-core/vgpu/fw/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/fw/commands.rs
@@ -34,7 +34,6 @@
 use super::bindings;
 
 /// Message types supported by the nova-core plugin RPC channel.
-#[expect(dead_code)]
 #[derive(Clone, Copy)]
 #[repr(u32)]
 pub(crate) enum RpcMessage {
diff --git a/drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs b/drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs
index 13e18bf77f9a..92cb21aac96f 100644
--- a/drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs
+++ b/drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs
@@ -65,7 +65,6 @@ pub(super) fn comm(&self) -> &CommBufferRegion<'pool, 'gpu> {
     }
 
     /// Initialize the control and response buffers for the first RPC.
-    #[expect(dead_code)]
     pub(super) fn init_rpc(&mut self) -> Result {
         self.comm.initialize()?;
         self.message_sequence = 0;
@@ -82,7 +81,6 @@ fn next_sequence(&self) -> u32 {
     }
 
     /// Write one RPC message, ring the VF doorbell, and wait for its response.
-    #[expect(dead_code)]
     pub(super) fn rpc_call(
         &mut self,
         dev: &device::Device,
diff --git a/drivers/gpu/nova-core/vgpu/instance.rs b/drivers/gpu/nova-core/vgpu/instance.rs
index f360e8329833..6ddd7ebb2b60 100644
--- a/drivers/gpu/nova-core/vgpu/instance.rs
+++ b/drivers/gpu/nova-core/vgpu/instance.rs
@@ -31,6 +31,7 @@
 
 use super::{
     commands::{
+        negotiate_plugin_version,
         send_bootload,
         send_cleanup,
         send_shutdown,
@@ -161,6 +162,8 @@ impl<'res> VgpuInstance<'_, 'res> {
     fn activate(&mut self, vgpu: &VgpuManagerInner<'res>) -> Result {
         let dev = vgpu.dev;
         self.bootload(dev, vgpu.cmdq, vgpu.fifo_engine_list)?;
+        self.plugin_rpc.init_rpc()?;
+        negotiate_plugin_version(dev, &mut self.plugin_rpc)?;
 
         Ok(())
     }
