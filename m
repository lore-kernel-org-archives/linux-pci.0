Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796200518;
	b=kKIPfdFR8L5R3w2Hf+2thpPE1t+nkbDiADgABb+9KnxlP4uB/Rrb9D0GHX/Pl143+Ldr
	 3zWnNyFq7hD+ghAsY4I8kuNk5IAea8c1yOZev+z55XH7x8VizLfcZkmkac9t3ajCiEPGZ
	 JxdQ4l2kLxxiBtpklowZxbpVo6sh/oSp0akU0YLk25gVaivQN9zjt5TjJZZIIIpigdHAW
	 Rx+rBmbafO5Oyw/THXD1T/wV9sidEnhg4EWqelbBuevaQRx8hkR02uXzqaY3F7efANF/7
	 eXDeVnaPo6r0eRx99Yv91/op94U0cUsqVzZrdlz95sVhsQ1rl+o2C8dndrdP95b8WJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200518;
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
	bh=fSbbX36pRsqZRaHs5Unqz3FYmvW9uEoGc06cZWD96eU=;
	b=GkCYKMxUWA8WxfVemrT297fv0hefkJHj707IDiGky/dZg/cT6hNyeKptFL5uWiM2xdKc
	 L+RQ2f3wwadhLxQBfYIJ+uCQ4KLCv73+RZlqgMOfs9bW2tRDLMxeGv/wr1Bl5wGUBoElg
	 mzmfxxVQcGjP7TxsiP7IbfJcmoJATz2cPbxyhYS1R6KURWOt5hEP4bd7b2h86jW/rVUTu
	 JRORICWPMaEOKj0qWzxQ9WZszmnWPMjx8UA8lceo8cqxar9UkHNtQmr/iB8Q+P7LtPjNx
	 uDaAO1WXLKMc2z7q/Xz0EljffsZrlJnUfRgimqfq85BKwS+ReWvsFKfwYMG6i+GqshQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OIl3myBE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.54
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011054.outbound.protection.outlook.com [40.93.194.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C36606A322;
	Wed,  2 Dec 2026 08:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18C36606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OIl3myBE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hmrbJ6JWC49hJ7BBm6lgvoMxM88PQfnaulhU0+/rQH99MTRRuaLIWZ6FvdPUxFpu/+wWbAD7CU1Io9tgZIsr1+on8fksNOf12IYRYNidxv/Qu93r6LUDGcWQUGEEmSq4QGxz0bxT5+9aTB5dcVi8nnq3lunJ++r7JLpVPgMuA6z98RUiIeiSH18u5nG4SHSWlJ1l6/KYhMBzqqPaDvoZga98YWRqkTJHC9tZszd/AxONfZRWLrmt2ekqwMx2LHXHl29DlgpL7D42cFIJucI6X3P1/UvUCOjkMNYQdK4WD8veJ2/GH6iz7SeTRAZqqblZfYQG8HBpLnUY/if72GPaww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fSbbX36pRsqZRaHs5Unqz3FYmvW9uEoGc06cZWD96eU=;
 b=O9kDHLNq3qKxWZD0r0UE174JbAkZjgBIaJKtegmLiLBu52jrZLy9WHSt1skReSxFbwj2/TDLiO1wQI8uhZV//71hZlP/AqGh/Ou5Wt3+AMId7mn2wKZFUZV4gFSIvL1mUjQdLx3GyZ/Eifyr/eP3Deud+FBh6z8pw0+Vf7Bxnc/HiES8G9I4SJkLFoXpTQbskg2C/A9LlL7qtKweweFoqElHYmjj7KKzXuWVVxWfUeDwU1BX4n0CJ1qjovjmufLPixF9VOzBbERZQTa/J4uAnRYwhWZKtF/MHkRjf+XDPk5eFF9KoW/bDSUO0xrsjTpUUl+qZxjL9xWnsNTK3oorrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fSbbX36pRsqZRaHs5Unqz3FYmvW9uEoGc06cZWD96eU=;
 b=OIl3myBEY65Et0S4JUaOl0yphBs/Pve/JSCKk36AiSB8qWNhh7AjzIUsLz1yavQYkXFzZvXQZ/1chdWarftOgZhhZm6YSltxB92jjgzsVioGEHl2kGTe7XjjyFoIzCd2llVeiJTTM4ZROTVdScoUfYG1MB3DiQNivODGkyOuLQ/9ZgRuAzqZEPF5e1iA5EJ2EryGHRji/BNCa4O2zU6GXlG2Qr5949BZWeP079uYCCsLk+Xw1dhy6R2dsxWhlB2f6x1bq/feJlkXYGDogK+3wBew/eZ2IZBUOioZAKaMPqJCFmfEaO6YyOxOUF3EybtXUZFRjWVH1UU0pi+9oEinkA==
Received: from BY5PR04CA0003.namprd04.prod.outlook.com (2603:10b6:a03:1d0::13)
 by PH7PR12MB6953.namprd12.prod.outlook.com (2603:10b6:510:1ac::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:35:10 +0000
Received: from BY1PEPF0001AE18.namprd04.prod.outlook.com
 (2603:10b6:a03:1d0:cafe::46) by BY5PR04CA0003.outlook.office365.com
 (2603:10b6:a03:1d0::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 08:35:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF0001AE18.mail.protection.outlook.com (10.167.242.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 08:35:06 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 00:34:50 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 00:34:36 -0800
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
Subject: [PATCH v6 11/34] gpu: nova-core: mm: add VramBlock
Date: Wed, 2 Dec 2026 13:58:35 +0530
Message-ID: <b7047e87a40b293572517c26bac148013f28a537.1796191007.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE18:EE_|PH7PR12MB6953:EE_
X-MS-Office365-Filtering-Correlation-Id: 629d623d-6b8a-4991-0b0a-08df504f2b23
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|7416014|376014|36860700016|11063799006|18002099003|261009223027099003|22082099003|10067099003|56012099006|261021121427099003|261026121527099003|261028144727099003|261102123227099003|261026140227099003|261022113327099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	9YKPS17NUjSYrnWbHjfUTgIS5Fhfuq5+GJsRyBne1UTU9JqwBQI4EQPwxpbQBVvfPiPc6XOXp0tYdKSzEzv7OyPA6Zt5BBacWqamWnoxHdxDe6uRCvoZ5afAnWxNQTsq9vi57/XGGs7ExmzC3YjooOk2+t/mJ353O6NS/Vq3Hqk6BoqkB/WtKCp+UlLDZnR5sQV1nUc2d6cX3qyvTZkWHCj34uDgyrGCvR/vUKlefmPgG+KrGhiewzb4z5Ha8iozNok5H85xEs5NnOMjT3Pq1iX4C9SPBygwmkYxiXb858JYTf1CK9GL7tzPmVZtJkJnuu9IaO8GStcjlDF9khsMjVlsWuTsg86DxXPXf0SId5X6GrhAvROd/OZHCu9ojjM6WLJut9gDvL85s1n3VS4W0TKG0Ec43Lm+p9/qzm5gIDTCZO3Zsn/jWlHXWbmuZyS/BJPSFIw1cQZ35/2KCcLiHrGdwuyas/1FOMTOezFv/l+EGlUoVbE7ph89j01TVlL1FRTAk66g3cF9ZRBfXb7mm4039LlSuaUS3qvmH+jxGSmYMIzJWhl9Ri8yJUMZTlsCo1m+YTaSCEOEFySv5QzmVO65nXd+n+r0pME3J1PMKvV4r9B7qi7ohdxJr4RU/rkzuKTAMuochS+ETjnaYyi3GqsuFkBB+TN0LiRWbp3jbXqYN23EoqhnN9XKs8+4NO9LnlPezLsuPhpUtTRojjbO3Q==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(7416014)(376014)(36860700016)(11063799006)(18002099003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261026121527099003)(261028144727099003)(261102123227099003)(261026140227099003)(261022113327099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	cVIJK4Pzaq6CQXbPxS73TQQVqpnkAjGE67kJulcc/asL17yaLFqqSNSKzFs77KLk1KVlJ61z1lVKhArIfkEvKmNP99jrs2nwdHVVgJHsetV2WYMoLkU9sE7Dw8EkbQZp+JSsyHxGal+1Rd+JjZfexc0xHOad/jNpYbWSrUiN1s44LaAkolapfk7VhvIicuOd87hIOUBuKrMESYsAJF0GVz/Aq+x/ieT8p8EuDBga3n3VVROtD4mq4Oz4p+f84Idp0ReBn9Th/AMfAJOCBS2CZP5b1Au+3t7UBY6nz6XTVjnyeNsW6LChBbxGTjiPcB1HnAzd11LUV9lwEtZpSa6Gz8sEMisUcZxsM7PEPvDekqOsrmynRHAGoo3N9gcvC8sMtX1vDMpht+wniTaJSmnX6wjpR/SPqaO3fswvz5EGrCOy1PCyIsWmzGoTZ4EIs0B4
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:35:06.6010
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 629d623d-6b8a-4991-0b0a-08df504f2b23
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0001AE18.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6953

From: Zhi Wang <zhiw@nvidia.com>

vGPU memory slots need allocations at fixed offsets within usable VRAM.
Add GpuMm::alloc_vram_range and VramBlock to own these exact allocations
and return their storage to the buddy allocator on drop.

Embed AllocatedBlocks directly as a pinned field of VramBlock and return
a pinned initializer from alloc_vram_range. This lets a caller embed the
reservation in its owning object without a separate allocation for the
AllocatedBlocks wrapper.

Use the buddy allocator's range validation and retain the checks for
absolute physical address overflow and alignment.

Cc: Alistair Popple <apopple@nvidia.com>
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/mm.rs      |  2 +
 drivers/gpu/nova-core/mm/vram.rs | 79 ++++++++++++++++++++++++++++++++
 2 files changed, 81 insertions(+)
 create mode 100644 drivers/gpu/nova-core/mm/vram.rs

diff --git a/drivers/gpu/nova-core/mm.rs b/drivers/gpu/nova-core/mm.rs
index f53886f9ed91..a0aeb96bfa36 100644
--- a/drivers/gpu/nova-core/mm.rs
+++ b/drivers/gpu/nova-core/mm.rs
@@ -67,6 +67,8 @@ macro_rules! impl_pfn_bounded {
 mod regs;
 pub(super) mod tlb;
 pub(super) mod vmm;
+#[expect(dead_code)]
+pub(crate) mod vram;
 
 /// GPU Memory Manager - owns all core MM components.
 ///
diff --git a/drivers/gpu/nova-core/mm/vram.rs b/drivers/gpu/nova-core/mm/vram.rs
new file mode 100644
index 000000000000..63bc0ce93663
--- /dev/null
+++ b/drivers/gpu/nova-core/mm/vram.rs
@@ -0,0 +1,79 @@
+// SPDX-License-Identifier: GPL-2.0
+// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
+
+//! VRAM allocation.
+
+use core::ops::Range;
+
+use kernel::{
+    gpu::buddy::{
+        AllocatedBlocks,
+        GpuBuddyAllocFlags,
+        GpuBuddyAllocMode, //
+    },
+    num::casts::FromSafeCast,
+    prelude::*,
+    ptr::Alignment, //
+};
+
+use super::{
+    GpuMm,
+    PAGE_SIZE, //
+};
+
+/// A physically contiguous VRAM allocation.
+///
+/// # Invariants
+///
+/// `range.start <= range.end`.
+#[pin_data]
+pub(crate) struct VramBlock {
+    #[pin]
+    _blocks: AllocatedBlocks,
+    range: Range<u64>,
+}
+
+impl VramBlock {
+    /// Returns the range covered by this VRAM block.
+    pub(crate) const fn range(&self) -> &Range<u64> {
+        &self.range
+    }
+}
+
+impl GpuMm<'_> {
+    /// Allocates an exact byte range relative to the buddy allocator's base.
+    pub(crate) fn alloc_vram_range(
+        &self,
+        range: Range<u64>,
+        align: Alignment,
+    ) -> Result<impl PinInit<VramBlock, Error>> {
+        const PAGE_SIZE_ALIGN: Alignment = Alignment::new::<PAGE_SIZE>();
+
+        let align = if align > PAGE_SIZE_ALIGN {
+            align
+        } else {
+            PAGE_SIZE_ALIGN
+        };
+        let size = range.end.checked_sub(range.start).ok_or(EINVAL)?;
+        let buddy = self.buddy();
+        let base = buddy.base_offset();
+        let start = base.checked_add(range.start).ok_or(EOVERFLOW)?;
+        let end = base.checked_add(range.end).ok_or(EOVERFLOW)?;
+        if !start.is_multiple_of(u64::from_safe_cast(align.as_usize())) {
+            return Err(EINVAL);
+        }
+
+        let blocks = buddy.alloc_blocks(
+            GpuBuddyAllocMode::Range(range),
+            size,
+            align,
+            GpuBuddyAllocFlags::default(),
+        );
+
+        Ok(try_pin_init!(VramBlock {
+            _blocks <- blocks,
+            // INVARIANT: `range.start <= range.end` was checked above.
+            range: start..end,
+        }))
+    }
+}
