Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796200782;
	b=y3Lk/Awzmgake9NQS4dEpP5JJkxS7UHXAU4WPEvghX9tyR4y6Jn0+l4CzVGDwwFnfjs4
	 j8C9Z1mATaZK/C+3Fnlx61NTZxYMkbEFEvNLWifQmP8IjJhQmbRMxBn7l57peZKIdHE3M
	 KMwDOGFOacdun6AGDxcMoZd4sY4hw2ojJXkwJlJkPsco6fJp+VjB387pCIlAqfk2vXudm
	 ABtyBTozkS1gAq6Lh5jIrhDieirgUfTPatAos2K45761xifkN5UbICoyHYu/HI60x+894
	 ertmhydImoH93/822dVHepJuhaEXtDfXkzE/UlG6Ee2p6EOvaK6qMiRMIf1rfaJSoUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200782;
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
	bh=V3hVC2nm9BuzCcsWWQJa58HL87y4K6RgeBmOo/H+vZ4=;
	b=w+PEhsava4C+Umm5MD7Mu6vLBqEQVk3osSgObdMPmS0zyLGahUXlQLr0qVYUXdCSPhA5
	 xJd0r3XpKpw8+cl/vzEaJ1EV19JMPBDti772M1KkERhhPUZa2tOBiU6+UH84xg1SJ8W1L
	 GXzrjIySlBXdr3PyW4Fjny6v3IQBVAElqby4MYOma/AKG94hRVfyOIQYs4zPPsNURi7fy
	 c8IHLQ1aOw2BGH5chhosp3gtMVnNJfnSIO9vclPw7MIUkPa1Bie8Njf4tUNjTt7HofmQP
	 qI8pKhc1wFB6lUxgBpKAnweCCY5qzEF6qc2mi1hFhGvyhd4aH6QCEur2dLAVfYZiKlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NfsNsW3U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.60
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013060.outbound.protection.outlook.com [40.93.201.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B95CC606A322;
	Wed,  2 Dec 2026 08:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B95CC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NfsNsW3U
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jn7GUHxK3h80K694dgwiIl5Luz+JV/1aO6VhKeGzUGIt86Hbvv18qvjRtkQhje4xJUiAdQbAOdUaJwDt5rSbJ7BI3ShLNhifrbzqhknruVC5TmcYOwCWvlD8SyCxIXYf0VBliHmwG72tcBFNeDh7LBr+yD9HDwFawM06jMxI+xF1zdorcHtt+U2IFvBvKdqEZBOYGQkmI30gsDDttr+1dbY5H+YzySAdllar32CKFvgMIgYpnLJ9XYfBQ5Hhdo+dcM3YNwZPHD5nhqUQuVZKvFhLPNgwiGORPg1pyNOZ9XkJJqKsKkdQk3zmZixRTKzfnUC1jDY5/vxwphMq88Bz3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V3hVC2nm9BuzCcsWWQJa58HL87y4K6RgeBmOo/H+vZ4=;
 b=Y68SirQxAboDVfI4QBVIiAf1Fw8S5yYSd5hskySPIT5Y6NIA1V4i/cVk6BxtT4es18enUb+riJGPtbqo/8ULDvJ6oj9yRmkCSjpTSXwgmdP+mG0b/rwqfTxYX/GbTR76y2Sx9IzMroCLRxIaV3VKbqyBin3NzN9se8SqtouBr2a88YIuEA6cBzb5VB49dTnyPzACHumn5uxS6jlR41TJYWSsL69f299ZA1BFNDUtWDalBaUPQb0yFuDM1QQwp/v8LKNgkjVDUmBr2q0PsResNMO74PClIPo36r0auuF2A6doO/o/0ssgLJODM0WurLmU6hpiZNGPp5E6Zsvv06c/wQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V3hVC2nm9BuzCcsWWQJa58HL87y4K6RgeBmOo/H+vZ4=;
 b=NfsNsW3U+cFNCvgEWd2UPswmrB6Rh5d/wknQkjnaueC9YKgEWVUbxnXppd0PXDbm+m6R7DLGMbgggTEDaiVF8TOSX56jYEh2EDnb6voXaE1gYL0jMpWAaPaTFbuM9igO8I6OVdf9bmdh90BqjLhY0Jp4XvtmL60qFN2J6I6ER5FMb+fWQhFOq44wFxGSN3FF76dlZbCAgyGVf1UNq6F/u7OibLERRrKd6WK75XROFpXzVrOSSP7suX87rSuOMnL7Zme+0noCoAUFhk9W3PP2CKEvT58r5TikR2x8NjekEBDBimp0sWWKxrLKJXmf9oZ3L6Fbw7y5ktPsEnL2YUrZoQ==
Received: from CH0P223CA0029.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:116::11)
 by BY5PR12MB4129.namprd12.prod.outlook.com (2603:10b6:a03:213::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:39:36 +0000
Received: from LV8PEPF0000005D.namprd02.prod.outlook.com
 (2603:10b6:610:116:cafe::32) by CH0P223CA0029.outlook.office365.com
 (2603:10b6:610:116::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 08:39:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 LV8PEPF0000005D.mail.protection.outlook.com (10.167.245.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 08:39:35 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 00:39:16 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 00:39:02 -0800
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
Subject: [PATCH v6 30/34] gpu: nova-core: vgpu: update the GSP plugin BME state
Date: Wed, 2 Dec 2026 13:58:54 +0530
Message-ID: <fc857dfd743b536972097604d2e98aa24be3e03d.1796191008.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005D:EE_|BY5PR12MB4129:EE_
X-MS-Office365-Filtering-Correlation-Id: 98465b50-1488-412b-fd3c-08df504fcbad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|7416014|11063799006|6133799003|261009223027099003|3023799007|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026121527099003|261021121427099003|261021123027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	MUxy4aHOWkchA14Y2ENXhcLnYrTMAuXkEDoUezZWhbDQVQPciXY6Zj0l+ky48FFwf4mrc3Pt4nqgF7Wb5N4gCwJeqajZeI3Flqx5lkKt/3JALLoFPyNrjhTY9MA388JPhizwLP3UwJRP6kHr/6/lK3fMjKasb3gMEFS72L3Sbk1djJPNXYySq9ds3PGmlNaKeNDKu6Rd9yDLRfMPRveHsDKNnMASuZjdUREJ8ZPxmN9lzz5EttW0T1ULtYRDIona7pXfMStm6WMfR19aI392ecSiO0SS/ua9UdC+7IW/N2ZoJhrkckAicgLZcUk4txDLoar8scXyFX6dcVeYr5YfePL64JkYOuAL0uOeXNjHeSNgtnmi0X/3YHZa2/m/qrr5zq8LIiBDDA4D/D9605KhvvfoSti3dTbkm1D+nEqogApHKEhEXftACTuJwmNNSPZ6v3hjIqNtGStfpFcPSnS+C9Jx4hJfplWcOTjYVsWMEd4s012IBBasK3ueKsKX4IObmTjKkiyF385r855CiVzYljOuI8sPnjPaFKWJD4LJ56RN2ublHtuqUmkQywygpBz+VIc67TlHrHbEBeiO8yz4BgxIxc9SHkv+oXANRbLDKK89jWaN/tAGkKhW+8ShMkYdnkvErmi672nenq44KY0RT0wH6AC2D6Vv7HnYC8uqI2z4FrrA3/kDQCwJgtVhi9H0TX4srvSEoFrWID5SljRv/w==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(7416014)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	/4caJ7l60KUe6cl6wH75ZxcBJKXfVN/qDFVuidj7IKHXdNtHFaRs+DxGV7yKMl+bmAQwzPawGdJIe0WTWPTsAmbcLmwC+6cre+dIcV6Alp9lyH4oE9XVkJd5d+s6Z3/0+PHIde37pGnc1yJr0663lTeDqLuaDD19WVxWC+EmpFUXt7rEeZyNqhNCOoMdlJ9XSodMKwGGIYOBtOGVW7rRIJAb99/xhmikhBmRs7mAIX/TE+3hNm2MsoxcyWqvshKeuD4amlxl9W53OFYcstz7x5faUbF2Tud8w5mC3f0wE/KqL/hTaPkv2/w/7dJv1GoybXricHkBx7JMmD6pWj5lrGY5CC30VJw6crRvWvTpifhZFoLO0vh4JXBV9x8oV8B/fMRLmYr4lUe6eE2bazedRws1wBohKD8O3Or0V/chkixzBf2wkc9lpNumw1hNicEW
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:39:35.8348
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 98465b50-1488-412b-fd3c-08df504fcbad
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000005D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4129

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
index 3517f29e5715..0456a928cf41 100644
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
@@ -244,3 +245,13 @@ pub(super) fn send_plugin_config(
 ) -> Result {
     rpc.rpc_call_nvkv(dev, RpcMessage::SetupConfigParamsAndInit, config)
 }
+
+/// Update the bus-mastering state reported to the GSP plugin.
+pub(super) fn set_plugin_bme(
+    dev: &device::Device,
+    rpc: &mut PluginRpc<'_, '_, '_>,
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
index d31f840997a7..91648ddf2d7c 100644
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
@@ -167,6 +168,7 @@ fn activate(&mut self, vgpu: &VgpuManagerInner<'gpu>) -> Result {
         self.plugin_rpc.init_rpc()?;
         negotiate_plugin_version(dev, &mut self.plugin_rpc)?;
         self.configure_plugin(dev)?;
+        set_plugin_bme(dev, &mut self.plugin_rpc, true)?;
 
         Ok(())
     }
