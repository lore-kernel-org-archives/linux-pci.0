Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796666752;
	b=xl7lt2B352W/V3amhipYOg4YXsfQiISaxPc06yUpgLWzwHqXtMudVkvNmfhoAkz5VY5O
	 0NuSclrDcKkWsucUU1I2Oram8l/lyAWjCoCvyAFmf71ZR4WJpllpQrI9cguqDSvxf+kk2
	 bAF3VKTMyFEAfU8D8+JE762GC2nqUILX0ydB5cYDufCK96H26Ra3tZwmP9Qni4xYYaaoi
	 TgSKpExYGL4hGT7NkOrO0xpDQdMmqaVk50bCcaTW9sothuyUL+TS3Ag5f0w5jFmq5/fA4
	 AuepHfjz/skS2Kh1akl8jxtEtQGsfuj84r3b9UQHSrGZNpw6hM7bJp5fLgyCQExRHGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666752;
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
	bh=t05q9BdoqE/BG/w5iSeeFHjlOq6XNXLs8k+WN44fBT8=;
	b=Gws2TunfRbSTDJASUFyLob1gmCFjrvLHPxGuQJFApQ2+1yc3EO858mNqg4MH3c0IyzVR
	 fYMcRvBTvoeGqSKuKIWsQr9DXvvvYA0XXzAYTPhJX8HfNmW+NLeR3AtYj7hNHQlECWQcb
	 xSLlX8TVC3sbhEuYJblBGPKkDjfzQ0zL9KDLXGqekmqWr1cWx0LZmA4d79gB/RW5mbRN8
	 hDFwaqlWXy0UAQ+kmQ6NKEeBha4Vv+pOgqsUtyfnmtRo8We7x/qFqyDPhpr99yx9hYhkb
	 ceN8e2/0tvZ400557K/sPV2hn99UHDJtcNymdoy7acxLcQRnR04DPV0iTgNOSXtljYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SSjr3b7n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.17
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013017.outbound.protection.outlook.com [40.93.201.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DCE3606A33A;
	Mon,  7 Dec 2026 18:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DCE3606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SSjr3b7n
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q4Z28e9/z923RJ/jmv97/JQB5WxK42NR+VPCFNE5At6YTY20i1BDPfVXqcs9WjXbgLte7/gk1GWL6YlUEAuV+uFb8hdShbyACcsBkqHmMlTtke1n54cBBLaunTaFQa2y3Wd/4ZDJdCmANv4RRF80XQOXyPwX907lFJjBFbc3FnctEFDZtPYDDONq/+COxet4vTGQHLgqyOyG/5B2DSOUH/gRYK7KDNBJal36NbuXCZ+FkU7b0WrIeC3SXa4SksR1TJRCIQoosmGoa476ws2JmheNBM2V+NKeKvrIc2Qn5D38HwiUVI+bSItbZVUkzVmbKas/OblOIP2/N+XqbC8ZqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t05q9BdoqE/BG/w5iSeeFHjlOq6XNXLs8k+WN44fBT8=;
 b=VdUiO1lNo3/i+aSoy2CF4CeKjdeDyj7fN0783Mk2o65r/nXoM8lvNUhVr2lUk+/3O1ChnhFVv4c9PVQnrIDw2Tks8szZaWgI1bwXCLmSon8d/UZ+CXJwRJCQhDm/b4+WB66iMSZLBnY6meUwjjhPgAqelw8nZRRYuvEugwwZAUGiYGlW7SxDGEZgTEsNfMlozJtW6Nei8rtiPttEPJylk3NLC7LO5wUHwTmJBZPDh6tCB0O6UTySwlZs47RGYdYx4Y1rGAzcujrQ6IFtafPw6JAIFWoLZtl5iFEYe9Kr3ylTuxbkwpMhztiuUYiGwlWzEjEnKWya+1WCJmPESVZOmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t05q9BdoqE/BG/w5iSeeFHjlOq6XNXLs8k+WN44fBT8=;
 b=SSjr3b7nMksh6EQZEGVkyPtPgYHHIvVIYu+wgJqR777fz4LN0vmIm7SAaW3iqsSRA0xJgJdd2RX7F9dhPHfya4HRM5N85CvKBKN99Sbc9T8h1f+yiuRqtUfxlCY+WCjhuL87/uSiPuK4avGqlguUTRUsAC9mvq9Mxpg7imS5+4SqktIGLEqz0GeYhjbed0IUJTtp5hjXcZGIXy1rpcNNd1G9YIHurpTv3lU5UaTEpnHyA8Se9+fSlrAu5RvVAbd2vxDThrM8GKa4rVmOa1s5R0zLh3ZQEvV+JFalsJ4Sa+vfTQZoKQvrtOTkKSG0V7HvxIXONsSp/gah/WVbPN5Isg==
Received: from DM6PR03CA0134.namprd03.prod.outlook.com (2603:10b6:5:100::38)
 by AT6PR12MB717548.namprd12.prod.outlook.com (2603:10b6:170:10f::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:05:45 +0000
Received: from DS4PEPF000001BF.namprd21.prod.outlook.com
 (2603:10b6:5:100:cafe::7a) by DM6PR03CA0134.outlook.office365.com
 (2603:10b6:5:100::38) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:05:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 DS4PEPF000001BF.mail.protection.outlook.com (10.167.23.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Mon, 7 Dec 2026 18:05:45 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:05:15 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:05:01 -0800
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
Subject: [PATCH v7 15/34] gpu: nova-core: gsp: cmdq: gmc: add types for variable-length payloads
Date: Mon, 7 Dec 2026 23:30:54 +0530
Message-ID: <5d2310e6711ca7d004a972e1635d2af4166dd8cc.1796642647.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: DS4PEPF000001BF:EE_|AT6PR12MB717548:EE_
X-MS-Office365-Filtering-Correlation-Id: 7f2c23b1-8811-4848-a598-08df548cb6f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|23010399003|1800799024|11063799006|5023799004|261009223027099003|3023799007|22082099003|18002099003|56012099006|261102123227099003|261022075727099003|261026121527099003|261021123027099003|261022105027099003|261021121427099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	HjAnVcU0U+j6qkKKp1JlSRp3qoZlkGnukRW7LtPfBQYpDWA8cpwB8eK8vRWZ8azvKGOt5zL2djUprVJSEy4BE+G6ixOLFbV4YxVzgjxLN4m/mxkmFUu5mjjjl6kU0p39zbdt+vEHbrouySXqmM4RHHmbXHbQ+dwggRmVeCAfS80YHSskY753l5OCrIGYdhR7TJ1/LjHW4/bTxSeChjcyNVh+faqxXMxyxOFDZCCAe6eWrdYV1SuNYNUcDnxcHgn96fNajxYlYGmcdT0KirWnMLw9FfzaYElkZKBUxeFg5XPlmCVvPWQIGnErBRncUve3sNmPIjkrMgY2uj5GluH7/5DPP6/H+tZuNgdi8o4nvOCcoAeKuSpcu0nSzXQclnJP4QAShNAfk+oAACo/INo4RNxHFFWDeoITXHXDXG+r3Av6eD7PyyU3UWHaFzIU4UA1tqR1nC7tv26gXvg14cRODozPmVY5wEXYi5fBi0zW2uofFee0D+JozBGsl6OEL3zDEb7BdrlG0DwrDJtDGK3E/CYcsWiik5iLJOvgBd4yb43OomloPXSWbQSJrUf46e2pcJH4Jkr4RsBNR1sYCu+ng098MVO81oLUJ7PUBlocF9nIwPqPKExdOfY7L1mqU1Utwm2rXTcqqYK5IYJckgsV5I3Xazm+qbL4pzjUcaUCTCmnu68m1EL/dFynhAvs2NorpMIxjkdXJBc5ffiVctyhQA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(5023799004)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022075727099003)(261026121527099003)(261021123027099003)(261022105027099003)(261021121427099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ME/cJvpfvdPWb7Q8CnvmticSgZxS+pv4ttilX+lncG3ARDxEx/CBom7Xxk3YmAjQj9hPaLTa52zGZCSIxDEnJEukczB0PtW8xE6n42Dvheu9e3dQb/0G7sW2MqnJ2k/asONk5jAHLK/ruQggRAV7fMY1ED6jJ7jbf/lVi9g2NGDez+is17843vYE3uO+B2po8MTy4EzVRalspLS28CZwRhULkTMLy0EoJPEv/8vnLJpsRU3IQNV2faO6oe7znnoeomavLWY6N6ohTYI3EZpSYTNAFIFLfGA5mtjyY2FgaRakfZim3XItBV4dI21DAKl9BDG6RA8ImJIOlPvmLi5uTnDsqUrlvfmQuyZTIxDBhI2MCGwt8w61nkHX23fnuLnibUHlGByOw72CWhtZWMJ6U9c2gGDKOJomp1avkM6GM1kQfJj2X5Sg+lGfFHOVJHBf
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:05:45.0612
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f2c23b1-8811-4848-a598-08df548cb6f5
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS4PEPF000001BF.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AT6PR12MB717548

From: Alexandre Courbot <acourbot@nvidia.com>

Both the `CommandToGsp` and `MessageFromGsp` traits support a
variable-length payload, described using a `SBufferIter` of two slices
to represent the fact that the payload might wrap around the message
queue.

The type of this slice is rather convoluted, and does not convey its
purpose, eventually getting in the way of writing clean implementations
of the traits.

Define two type aliases, `CommandPayload` and `MessagePayload` that are
shorter to type and obvious as to their purpose, and use them where
relevant.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/gsp/cmdq/gmc.rs     | 25 ++++++----
 drivers/gpu/nova-core/gsp/commands/gmc.rs | 56 +++++++++++------------
 drivers/gpu/nova-core/gsp/load_exec.rs    |  9 ++--
 3 files changed, 45 insertions(+), 45 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
index 9e6c9400f3aa..af99e7d8e19c 100644
--- a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
@@ -37,6 +37,18 @@
     sbuffer::SBufferIter, //
 };
 
+/// Payload of a GMC command.
+///
+/// Since the command queue is circular, the payload may loop onto the start of the queue. Hence it
+/// is presented as a [`SBufferIter`] of potentially two elements.
+pub(crate) type CommandPayload<'a> = SBufferIter<core::array::IntoIter<&'a mut [u8], 2>>;
+
+/// Payload of a GMC message.
+///
+/// Since the message queue is circular, the payload may loop onto the start of the queue. Hence it
+/// is presented as a [`SBufferIter`] of potentially two elements.
+pub(crate) type MessagePayload<'a> = SBufferIter<core::array::IntoIter<&'a [u8], 2>>;
+
 /// Trait implemented by types representing a GMC command to send to the GSP.
 ///
 /// The main purpose of this trait is to provide [`Cmdq`] with the information it needs to send
@@ -94,10 +106,7 @@ fn variable_payload_len(&self) -> usize {
     /// unwritten space will lead to an error.
     ///
     /// Most commands don't have a variable-length payload, so this does nothing by default.
-    fn init_variable_payload(
-        &self,
-        _dst: &mut SBufferIter<core::array::IntoIter<&mut [u8], 2>>,
-    ) -> Result {
+    fn init_variable_payload(&self, _dst: &mut CommandPayload<'_>) -> Result {
         Ok(())
     }
 
@@ -178,18 +187,14 @@ pub(crate) trait MessageFromGsp: Sized {
     type InitError;
 
     /// Method reading the reply from the payload of the message and returning it.
-    fn read(
-        payload: &mut SBufferIter<core::array::IntoIter<&[u8], 2>>,
-    ) -> Result<Self, Self::InitError>;
+    fn read(payload: &mut MessagePayload<'_>) -> Result<Self, Self::InitError>;
 }
 
 /// Reply type for commands that the GSP answers with a status and no payload.
 impl MessageFromGsp for () {
     type InitError = Infallible;
 
-    fn read(
-        _payload: &mut SBufferIter<core::array::IntoIter<&[u8], 2>>,
-    ) -> Result<Self, Self::InitError> {
+    fn read(_payload: &mut MessagePayload<'_>) -> Result<Self, Self::InitError> {
         Ok(())
     }
 }
diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nova-core/gsp/commands/gmc.rs
index 1382052a07e6..6174e9bd1f06 100644
--- a/drivers/gpu/nova-core/gsp/commands/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
@@ -11,34 +11,33 @@
     transmute::AsBytes, //
 };
 
-use crate::{
-    gsp::{
-        cmdq::{
-            gmc::{
-                CommandToGsp,
-                MessageFromGsp, //
-            },
-            NoReply, //
+use crate::gsp::{
+    cmdq::{
+        gmc::{
+            CommandPayload,
+            CommandToGsp,
+            MessageFromGsp,
+            MessagePayload, //
         },
-        commands::GspStaticInfo,
-        fw::{
-            self,
-            commands::{
-                GspInitRequest,
-                GspInitResponseSchema, //
-            },
-            GmcCommandId, //
-        },
-        nvkv::{
-            Decoder,
-            Encodable,
-            Encoder,
-            Schema,
-            UnknownKeyPolicy, //
+        NoReply,
+    },
+    commands::GspStaticInfo,
+    fw::{
+        self,
+        commands::{
+            GspInitRequest,
+            GspInitResponseSchema, //
         },
-        GspBootContext, //
+        GmcCommandId,
+    },
+    nvkv::{
+        Decoder,
+        Encodable,
+        Encoder,
+        Schema,
+        UnknownKeyPolicy, //
     },
-    sbuffer::SBufferIter, //
+    GspBootContext,
 };
 
 /// The `GSP_INIT` command, which carries the system information and registry keys to GSP-RM.
@@ -88,10 +87,7 @@ fn variable_payload_len(&self) -> usize {
         self.payload_bytes().len()
     }
 
-    fn init_variable_payload(
-        &self,
-        dst: &mut SBufferIter<core::array::IntoIter<&mut [u8], 2>>,
-    ) -> Result {
+    fn init_variable_payload(&self, dst: &mut CommandPayload<'_>) -> Result {
         dst.write_all(self.payload_bytes())
     }
 }
@@ -147,7 +143,7 @@ impl MessageFromGsp for GspStaticInfo {
     ///   or omits a required key, if GSP-RM reported no framebuffer region, or if the FIFO engine
     ///   count or indexed entries exceed the supported table capacity.
     /// - `ENOMEM` if the words, decoded regions, or FIFO engine IDs cannot be allocated.
-    fn read(payload: &mut SBufferIter<core::array::IntoIter<&[u8], 2>>) -> Result<Self> {
+    fn read(payload: &mut MessagePayload<'_>) -> Result<Self> {
         let bytes = payload.flush_into_kvec(GFP_KERNEL)?;
 
         let chunks = bytes.chunks_exact(size_of::<u64>());
diff --git a/drivers/gpu/nova-core/gsp/load_exec.rs b/drivers/gpu/nova-core/gsp/load_exec.rs
index 6c3dcb0f80d8..e5cec38e049f 100644
--- a/drivers/gpu/nova-core/gsp/load_exec.rs
+++ b/drivers/gpu/nova-core/gsp/load_exec.rs
@@ -12,8 +12,6 @@
 //!   memory (DMEM) of a falcon, and the DMA engine that loads a binary into them. The DMA engine
 //!   accesses the framebuffer or system memory through the FBIF (Framebuffer Interface).
 
-use core::array;
-
 use kernel::{
     device,
     dma::DmaAddress,
@@ -42,7 +40,8 @@
     gsp::{
         cmdq::gmc::{
             GmcMessage,
-            MessageFromGsp, //
+            MessageFromGsp,
+            MessagePayload, //
         },
         fw::GmcCommandId,
         GspBootContext, //
@@ -384,7 +383,7 @@ struct HsBinaryParams {
 impl MessageFromGsp for HsBinaryParams {
     type InitError = Error;
 
-    fn read(payload: &mut SBufferIter<array::IntoIter<&[u8], 2>>) -> Result<Self> {
+    fn read(payload: &mut MessagePayload<'_>) -> Result<Self> {
         let mut params = Self::new_zeroed();
 
         payload.read_exact(params.as_mut_bytes())?;
@@ -500,7 +499,7 @@ fn fbif_target(&self) -> Result<FalconFbifTarget> {
 impl MessageFromGsp for GenericBootloaderParams {
     type InitError = Error;
 
-    fn read(payload: &mut SBufferIter<array::IntoIter<&[u8], 2>>) -> Result<Self> {
+    fn read(payload: &mut MessagePayload<'_>) -> Result<Self> {
         let mut params = Self::new_zeroed();
 
         payload.read_exact(params.as_mut_bytes())?;
