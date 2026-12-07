Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796666938;
	b=sIFokdH+q3e/I+axmZE9Mld86yyDUPI6q/gssAmCF/p+n4tK9ySb1EW2fK9S7xzI84Mu
	 ugvP65lIxvi9XuYe/MO1QT7JC57QJ9bdtSXrcTXv3Ci44c6Mz88HCbZTGBiwZY+3nH8qG
	 Q7uX0SVmsvXrYOqxDJsyhs+rH64zaE0llTrT39OlL6ushohQSFRaKYIusjgXa/G2M9dS9
	 pxMAZabIx+SH+ueSy4NViB38Uj0YgRFyOP2IdOxb8dJiDTZaV9qnFVMBNRSxyt+DyJyuh
	 EJYF+wHZkrA2n7X09F4njCMYqIWeVvOtADSle5jlQZ3QV06+cP9x8vKUSHcsgD6aNJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666938;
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
	bh=7xVJ5Jo+Qbm50o5VLGdBlHKbhJFN3KyeQLugRgdoxTg=;
	b=deeaLoDKKrjpMj037bpsA7KNWnB2Lj3vxHz0TO+c2raE708jPT02P+OYlS7f0/mqzhas
	 jeNgSMQr9ZAk5/oqwVwUHVnOEdxA4vvMhqPbD7rPxSPzQdHlTIt+Zm1FmxwTuQk2uWzRG
	 x79vIsvJFtjJH08SsZgBcLXkXSMfzn2gtn+YUoFMJi/GFprF8/KBOEK3iVC8qctAexq1F
	 8UEwCXenlRMM8RG+zkkeiQn9OAMVkyhthoI5seM/gy4f7L6+hjT7hRJfL0wQWqGuB9wkV
	 jsP2BKarcE2xelfxZ6VpAslRQL1c79wMZBMJVd1iSJvtnDkfyplq+s/zcrb0182B2PA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cFfnEfyH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.5
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010005.outbound.protection.outlook.com [52.101.85.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B0F606A33C;
	Mon,  7 Dec 2026 18:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54B0F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cFfnEfyH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j1RPeV2XCHYRbKKVIq7eRSeB0u/z2rLSRAQhZDDHsM4j/M/AsDJ+KCT4/BP5rz7R51be1ZgLhRjMxJ1v58LVdpbnTJySJUij8w8gPW67pVHZGWehzX5yEHY6hkHGmIKPQLspvYIX0T/oc5/t2dDZTG+X1J+guujiuo+RAvD/7X2fTZ21/0JtqC14WTNlsM5cIXuRa3ZvaKLQPg9oPUIyrDRkgrojag47ATIWNhK0jca5g8Qnls/LJqmlXd+mp4TTVvoTeIhz0hAC4mftaXL2LvKANf27elHCWHzx9YosV2hqlbig4wM0MHI/tf7oitF37R0UJM+5+a0+nKwMIDLkbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7xVJ5Jo+Qbm50o5VLGdBlHKbhJFN3KyeQLugRgdoxTg=;
 b=qgn2I7E8rCIhHScW+f43iMFqdY4pMv+9G7yfoc3V1k2Ly4TU8ZDie9uzjriEeEjDTbdp1GztpPET8lROVN7p+MSzKfmFJozeBhFMfj845QPGVRKM4mCP7hXpOe2YVXYH/CY8o459XyJ070aGdtX9u/cA6yQD4RDkFizz8EGw4ITskrHFewMKTlxeXu6PBcVYTTUzM0Ui40ipmlpPJUNXnFHppNoi3/m2sAUjFdajj4OQ3vgsyfB2CwzRO8/DYCEx5i9xG+6w3enkQcMQKJnsenq9peQDLTrZcXIq9GKyDUClYCx4tA1Tnqi/5X562nYjDNTttRwIxD9dsGqz6HXWEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7xVJ5Jo+Qbm50o5VLGdBlHKbhJFN3KyeQLugRgdoxTg=;
 b=cFfnEfyHw0f4vZAj3jSzARWb/qgPyQ2VqvOL3ETmYheMO6tl1Z+d1uyHyZnpwn3ehJ3QNUejS40oltn3BDHinhlsutS/0kM+21ud8IxrUUIwVimLp1rJ6GFb1GndWRZU7Dr7BcK1ztKt0jhsMjpd4yA3Tt2H+uazAnsFukYKOPoUOHv6tS1fAttnMlEcrOcL5jbYE6mwoS4yzd2AuQR7oQb/fBlpIi85dqub8wIlF1KI9hPoeTOIkltrs235KEJ31iolWQ8FhGB844v6FdWNY2gTLSoYYF0qh3HL7gSbFm8HrPqmER/7cFzOGi0ro4iDL5YmG2wolYXXmNHz0MWrNQ==
Received: from DS7P220CA0096.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:25a::8) by
 PH8PR12MB6748.namprd12.prod.outlook.com (2603:10b6:510:1c4::5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 18:08:39 +0000
Received: from DS4PEPF000001C1.namprd21.prod.outlook.com
 (2603:10b6:8:25a:cafe::19) by DS7P220CA0096.outlook.office365.com
 (2603:10b6:8:25a::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:08:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 DS4PEPF000001C1.mail.protection.outlook.com (10.167.23.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Mon, 7 Dec 2026 18:08:39 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:08:14 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:08:01 -0800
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
Subject: [PATCH v7 28/34] gpu: nova-core: vgpu: negotiate the GSP plugin RPC version
Date: Mon, 7 Dec 2026 23:31:07 +0530
Message-ID: <eeafe44ac3eee58888eb6f57fba78b9e2ac76fb1.1796642647.git.alkumar@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C1:EE_|PH8PR12MB6748:EE_
X-MS-Office365-Filtering-Correlation-Id: 2c18addb-a785-4086-61a6-08df548d1eb0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|23010399003|1800799024|11063799006|6133799003|261009223027099003|3023799007|22082099003|18002099003|260925022911599003|260925021911599003|260925021311599003|56012099006|261022075727099003|261102123227099003|261026121527099003|261021123027099003|261022105027099003|261021121427099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	wGKeBfBqInFuZFGYObz4fMj/jMJA9WjPXPwkn7tqN6a9M25eN3p8st8nOrDjpz16ZUvcrOikIYhliPIntktYtcYBl46hoN1zfAacOgYK23F13DWpYlpRBWQJIErL/s2/1vl3GcGqafCDYxAdl/TNwKN0iAOSzr0aGnUJv1NwvxZyHixA39fGtTmtH2bhEXDPRyuxo6EWg90a/KGoLiW3/o+T8ygJ4cFl46PTCa2ctYV7tOwFzaI0bhR/SVBzvfz8tMzAHrzCS99aNfiwC2PvvXyqacgYXzrANWP8XpxVli6gGhmKpaqvzZNkyClZv/7c0fEEf3WclAtB0BS9n4SX/tOhHFVJ6qol1Rc5eNIaSptptPCrjg8s4PrcorrSHjYNF0c4EKsCW6YYkkRv7VuGekZ4b2g6LEs0XC1e/ryn3mGXBfIL/nOPMBx9sLLHfq6hRdWoUSFF7Vufvi/vwUy3BnY6A5xYBzK7YUkH6n948+DsDilISClQg/pk+TVlQ7i0ZbKY4DJF/I0gsr1QIIG2SX3V9CdvY9kbhGJSf/zyuOB2BczgH6NyTI2nLcJ86dtU+r1drf5mMlLBJsbgmJqfIvjIAbXVPRXCjhIhz6NaW/hs2zFX/FBJTokvBqNTkmpQdh+gDYpYAyflOFBvhCC/xkrnWXsVGOqSTeHo/Im/sEW4J1gvyYqJZ2ULawYIRJlvovQxHlTKmqrN1HmMO8Hw+Q==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(260925022911599003)(260925021911599003)(260925021311599003)(56012099006)(261022075727099003)(261102123227099003)(261026121527099003)(261021123027099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	RHkC22B7wslkULIkV7UCOmwtxgJaQscmxCYcbZoquwj6yNNZh8EJAgFn86BihOV7WDWXIaIeUksy7chYVmjr44fs1oivn4bEGDKXoPgVtS6KveWPEv+R3UF5Bq+1GMl3lQLWwuM8EBLugBfKJW7NqpAGPcKutilNsiq9RHeiAWQ3cIddRyA4RVLESMYhN5x0MqfDTqMUMChdyIpSMs2KMm7Nzise0mKTqRykMRPNDO1IepryiderhKNZZRNRAhsScgXmnj/AflQnjO1yROXCem1NhgreEFeO3sLzxFn/7xi0b4u1JwXoAJQp7l39DnBdN1e2GQWLw1t51ECFPvvbfrfF9CrtvtmmhWGkW65LyJqiXpZtMAG/BZTWL7oZhuYC/LW2yCRsYgJtHMoqFmqVMdiieC8HVhhlwvdc87+4n7YG/XuhQIPA/XEZEtMFsgBn
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:08:39.0933
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c18addb-a785-4086-61a6-08df548d1eb0
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS4PEPF000001C1.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6748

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
index 91f3a8ba0e95..3e6178293652 100644
--- a/drivers/gpu/nova-core/vgpu/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/commands.rs
@@ -38,11 +38,15 @@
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
@@ -224,3 +228,11 @@ pub(super) fn send_cleanup(dev: &device::Device, cmdq: &Cmdq<'_>, gfid: Gfid) ->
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
index d900075a96b0..e912c8255702 100644
--- a/drivers/gpu/nova-core/vgpu/fw/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/fw/commands.rs
@@ -31,7 +31,6 @@
 use super::bindings;
 
 /// Message types supported by the nova-core plugin RPC channel.
-#[expect(dead_code)]
 #[derive(Clone, Copy)]
 #[repr(u32)]
 pub(crate) enum RpcMessage {
diff --git a/drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs b/drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs
index 5f9f6a422d5a..df074c91e4eb 100644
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
index 0c33888b9b00..9f2d5f1e6326 100644
--- a/drivers/gpu/nova-core/vgpu/instance.rs
+++ b/drivers/gpu/nova-core/vgpu/instance.rs
@@ -31,6 +31,7 @@
 
 use super::{
     commands::{
+        negotiate_plugin_version,
         send_bootload,
         send_cleanup,
         send_shutdown, //
@@ -161,6 +162,8 @@ impl<'res> VgpuInstance<'_, 'res> {
     fn activate(&mut self, vgpu: &VgpuManagerInner<'res>) -> Result {
         let dev = vgpu.dev;
         self.bootload(dev, vgpu.cmdq, vgpu.fifo_engine_list)?;
+        self.plugin_rpc.init_rpc()?;
+        negotiate_plugin_version(dev, &mut self.plugin_rpc)?;
 
         Ok(())
     }
