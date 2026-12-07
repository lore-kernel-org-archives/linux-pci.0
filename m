Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796666962;
	b=4QiSxNVKdUkNJ5np8pD1QxsQZrjwjA09YyPtK6e39NAcLTYxMUVqyRTCW3E2iIKGjmwM
	 RHGupSe3hdoLdz8fIBaXRjNqvXkbXFSkIaFB0Q9vRGj8moflbpTGB9AJOCySOV50ZeT76
	 fhNf1hvz6pva4c04h/iG1KKyIMhoZmqwttY4EI7Yj56282F8m0433RYLQKQ+mq9dMKTJr
	 UULq3oBp8aNREU1tM2mFTQ0cCqG+G65mIzSeXJx7eLUtFNTn9YGY2c8kNWlZaMfNP1FOJ
	 CnOHbtW8QcM3kjz94z0eC1mvrXENJZ+QpP3rLidXI12bjwBLwy8YsxHnVNPOAYEgeYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666962;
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
	bh=E1n90bRTi/rQXMvD13PuBzbBGOXaSHaOf45kQyBd3to=;
	b=LUtWMP2FZMD2t041Qu43VduVzvJMDr+86QylOEzqaM+xMDAK1149A1UQvZ9o9tfEJXah
	 Wx9c96/LKnPydkycUCLfPKKp4zooFTgwq4spUvx+r9ItcYEqQtgci5OFuZWLvze0vXuCT
	 jG25xXTJv5Q8xH4y7BADO4pKlVcV14KtDJtXn2quYbq1ATCNYFEJDiHbovrr3Y+c00rzv
	 W49q/qfdL7ocQUg3Cw4RC7MT3nxDH30B8mSy4syKvdc1dZkE8J9oQkqtTOx+EsQc37/36
	 8N093T+bMgKOEprZlx0MAktOUQl8zdTDxxDACJKAy/eOaV+C9fOw0IrGbp4FYEikxBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Fe3mgtzT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.37
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013037.outbound.protection.outlook.com [40.107.201.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45057606A32D;
	Mon,  7 Dec 2026 18:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45057606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Fe3mgtzT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FX6tWKBDowbhF3j9uPKF8oGSUwjvnUw++vJOy77Fq4v9dqQ8CD6QUg9He/3MBQnXT+yHZcRlDGbOYvaaeckDFy1315R10NW+Pgb3A4h/gBFl0J1jDfNXURuAJYpjILM4I83ZK4LvM2V8QpCpSYKDhWNgUa4O0eUwud3pqzmF+RRBJPowU+BcwwCAlr2KGC5HdRdDP47l+QvGIyFOaFVAN23eNm9//O1OtejMnWzuLr72xUxpi2fVzgT/5SrmQTG9zse/XDYhZG1jmt310aGoeF+I13EFsWmgUpo2bN1yGh5YQU+RHCT1j9n0TJVWR0p4fPwBr9XjVZ6aBaFQT6svsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E1n90bRTi/rQXMvD13PuBzbBGOXaSHaOf45kQyBd3to=;
 b=oyCWHCotYaSylGonWKSx5Y41KO2LbhTo3HsbqsN7M4zNQyNQl6CsUXnEnKj0prUFiM3q33Cht8XRjFFyj0dJkYFAelDc9X14ns1y2KLtAJ/yUXRzaFVUwQ7TR6OVA0ud696hmSsVOyVvdORk518cl86DEsOnVUtfsf6fSsqCJmqwCnmMrchyBz3UHKDrZNggyQqEejRez6tnjXuZ9f10Zg/0PZguYae+456ckDGZtsdxhN7gl+InonSzPYkJardFBj0vwpmxXBL54vh6wgEHY2Gnwl55hss+y7zWKHiWH/MtwpsqW8K20DyGgRWDYFchlS4lGMVF4HOdPJ883INyCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E1n90bRTi/rQXMvD13PuBzbBGOXaSHaOf45kQyBd3to=;
 b=Fe3mgtzTa6R+oChRFtO+rC+ZjU4N1EtDBtWntrUBPMOYHLL2VnMCvEo2xbpRHmkNpCJuBSk+wPzlEvcM/JvKqeQVPQSNqCtnRruiz91svOIg9o+NXmTEDn663zJShp4SC2huhHFOOsAziohwBNEYr/dUtwq9sSn811mXpAQ08fjVhfDx0ZLj6t9sTaUAVB1NLRtfau4toXm2mp3NP8nqMpIX7HmJrkpk8y6V4bZa5wd6xh0rtXz6fjn+1KFZwQIJHcVswzZMyTI8g8++SMT5COwNGSiAETZdFxLUQHgtPjUfzPKKxv9NJwkLLRXu4n32SzGqT4btWBPoQaWStqjkTA==
Received: from CH2PR12CA0028.namprd12.prod.outlook.com (2603:10b6:610:57::38)
 by PH7PR12MB9075.namprd12.prod.outlook.com (2603:10b6:510:2f0::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Mon, 7 Dec
 2026 18:09:11 +0000
Received: from DS4PEPF000001C0.namprd21.prod.outlook.com
 (2603:10b6:610:57:cafe::85) by CH2PR12CA0028.outlook.office365.com
 (2603:10b6:610:57::38) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.8 via Frontend Transport; Mon, 7
 Dec 2026 18:09:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 DS4PEPF000001C0.mail.protection.outlook.com (10.167.23.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Mon, 7 Dec 2026 18:09:10 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:08:42 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:08:28 -0800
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
Subject: [PATCH v7 30/34] gpu: nova-core: vgpu: update the GSP plugin BME state
Date: Mon, 7 Dec 2026 23:31:09 +0530
Message-ID: <d87751284e0ffe7ec3f2c39bc0d231a63eca1f04.1796642647.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C0:EE_|PH7PR12MB9075:EE_
X-MS-Office365-Filtering-Correlation-Id: 60c5ab29-8d84-4600-63d4-08df548d31ae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|1800799024|36860700016|7416014|23010399003|6133799003|261009223027099003|22082099003|18002099003|3023799007|10067099003|261022075727099003|56012099006|11063799006|261102123227099003|261021123027099003|261026121527099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	Fc7B5D1uEHkdULhaBqZDeadzDSJUh5RCMRoGQrVdcJ0OxIusd1eTi1V/SaXwNSMIO43AJQNTEmNe94SJ05stREKhf/oqMN9ZI+jUWm2fvkgOrc1PYAb7ugzFKJSpf6RpfDSKE/BBecd2BH/YUgbykG0v0VdByBYkXm/Jv/OMqXBrAilPEoP70tTctWbMjdgWnQp54TlGKcUhKfsQ4pc85toCcX26EHZPsl7yp7votZVay7Xkac0W9zcDqQahbLcPQ1se7Pz05BFxfppdSUbO+qBG3pmO6a+6HLKTqBXhagTe0dbTeNaj+dg0wRyaajhWbhdLl0+CmjsAMd9i+YZy77MBY5bPqP0bhuHWijmDeA52bJ9586t66ZmhK6g+SjCK7KDXI69x2fIYJQa14VhKCWJViSENrHx0G7dbqzDHDQvQbBBeWh/CeQMUuvhybuKIw6Ms2ZHhEmnMJV1UO6olIZC4tgQBSkgydBUsrahiOV1rVmogWKzllJbMC9xZUjo0ZjzwELXnbeRAUU8hAYsNyK9U8GVbhL29JCYjLsp+qeszdufLpWr4V3+r3uHQv2Ix8Ak5CT4zwlCs84H8PaOPZZpLwjyZUu23jt3AAVLbVGlxXmhhcSHcPFQhDn8AllkYCHgIAJSY7ERdsbppNdGDoFiYgaHMwFk7vci1RYzrGgnnMvEUzm2Pxjaz4yobENQSTGtSJxJYxqlztm4NOS6+tg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(1800799024)(36860700016)(7416014)(23010399003)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(261022075727099003)(56012099006)(11063799006)(261102123227099003)(261021123027099003)(261026121527099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	U9NyAi/48YWOOMNH5pKGTwFKgHVqw+VJNNKFFtdrN2AOSqeO2tp+tEZSrEdQ4FVSDFK/1D+CUHN8yS3UZDz2OuDgZvkeLtoPMLbYYYTAffMwWqIK93/Cb3NfZ5UPgfHmAWsWO6bUpK0eCSzFfpTEhqfrCA0ti+FBA41db+ulKhd5KVg94DQmSkRpczWnYsBW38AR/VateXtmG+6GsclMJYreLVAKzBNZMxKJX5fWuOYjbMx+4Za8yjY4104ikmScuo9X6u25DgTm3A3k7BDhjWq0XURLQeUOwMp1CMLwdz2dSWyPoFQ0A+MQtfWMWeI5WKsmhis9vyHMPOZSCAeQaiMfE9FZgJ/3p2hmMF8kTeRQZfwa08KWV1KQBCGLxecG6L1dNsQxWXySIropAXllIrpyvpTyhYmn0VT4QKYa/GvelcMov4QSI8lCxZuW6XM3
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:09:10.9561
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 60c5ab29-8d84-4600-63d4-08df548d31ae
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS4PEPF000001C0.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9075

From: Zhi Wang <zhiw@nvidia.com>

The vGPU manager reports the enabled bus-mastering state to the GSP plugin
after its initial configuration. The guest can then use the vGPU from now
on.

Add the BME state request and NVKV encoder, and send the enabled state
after configuration succeeds.

Co-developed-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/vgpu/commands.rs    | 11 +++++++++++
 drivers/gpu/nova-core/vgpu/fw/commands.rs | 18 ++++++++++++++++++
 drivers/gpu/nova-core/vgpu/instance.rs    |  4 +++-
 3 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/nova-core/vgpu/commands.rs b/drivers/gpu/nova-core/vgpu/commands.rs
index 0b08eab90006..1a5cc1a35433 100644
--- a/drivers/gpu/nova-core/vgpu/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/commands.rs
@@ -40,6 +40,7 @@
     vgpu::{
         fw::{
             commands::{
+                encode_plugin_set_bme,
                 AssignedVfVgpuType,
                 VgpuProperties,
                 VgpuPropertiesSchema, //
@@ -245,3 +246,13 @@ pub(super) fn send_plugin_config(
 ) -> Result {
     rpc.rpc_call_nvkv(dev, RpcMessage::SetupConfigParamsAndInit, config)
 }
+
+/// Update the bus-mastering state reported to the GSP plugin.
+pub(super) fn set_plugin_bme(
+    dev: &device::Device,
+    rpc: &mut PluginRpc<'_, '_>,
+    enable: bool,
+) -> Result {
+    let bme = encode_plugin_set_bme(enable)?;
+    rpc.rpc_call_nvkv(dev, RpcMessage::UpdateBmeState, &bme)
+}
diff --git a/drivers/gpu/nova-core/vgpu/fw/commands.rs b/drivers/gpu/nova-core/vgpu/fw/commands.rs
index 2e70cf8b25b6..7d67a1172d3d 100644
--- a/drivers/gpu/nova-core/vgpu/fw/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/fw/commands.rs
@@ -37,6 +37,7 @@
 pub(crate) enum RpcMessage {
     VersionNegotiation = bindings::MESSAGE_NV_VGPU_CPU_RPC_MSG_VERSION_NEGOTIATION,
     SetupConfigParamsAndInit = bindings::MESSAGE_NV_VGPU_CPU_RPC_MSG_SETUP_CONFIG_PARAMS_AND_INIT,
+    UpdateBmeState = bindings::MESSAGE_NV_VGPU_CPU_RPC_MSG_UPDATE_BME_STATE,
 }
 
 #[derive(Clone, Copy)]
@@ -329,6 +330,23 @@ pub(crate) fn encode_plugin_config_params(
     Ok(encoder.finish())
 }
 
+nvkv_encode! {
+    struct PluginSetBmeRequest {
+        bme_enable: Key<bool, 0x0100, u32>,
+    }
+}
+
+/// Encodes a plugin BME state update using the typed NVKV schema.
+pub(crate) fn encode_plugin_set_bme(enable: bool) -> Result<KVVec<u64>> {
+    let request = PluginSetBmeRequest {
+        bme_enable: enable.into(),
+    };
+
+    let mut encoder = Encoder::new();
+    request.encode(&mut encoder)?;
+    Ok(encoder.finish())
+}
+
 // TODO: extract from bindings
 #[repr(C)]
 #[derive(FromBytes, IntoBytes)]
diff --git a/drivers/gpu/nova-core/vgpu/instance.rs b/drivers/gpu/nova-core/vgpu/instance.rs
index 7000697f6900..381c1842d723 100644
--- a/drivers/gpu/nova-core/vgpu/instance.rs
+++ b/drivers/gpu/nova-core/vgpu/instance.rs
@@ -35,7 +35,8 @@
         send_bootload,
         send_cleanup,
         send_plugin_config,
-        send_shutdown, //
+        send_shutdown,
+        set_plugin_bme, //
     },
     fw::commands::{
         encode_plugin_config_params,
@@ -167,6 +168,7 @@ fn activate(&mut self, vgpu: &VgpuManagerInner<'res>) -> Result {
         self.plugin_rpc.init_rpc()?;
         negotiate_plugin_version(dev, &mut self.plugin_rpc)?;
         self.configure_plugin(dev)?;
+        set_plugin_bme(dev, &mut self.plugin_rpc, true)?;
 
         Ok(())
     }
