Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796200483;
	b=zHGmx5/3sLD7G4zhi+U31uHavHqFoUEGH1x22+dwGhHMrLoCH9TCr3qiAFykaObP3u92
	 +2CM9IiLZb5vhZ7eoHpu29QjRgfbsgQ6scHZh56E/wpWQequ4A9UoALgOKet0l15+tR/A
	 kEGkmPvTOE157pHzyOc5f3Amq8wBCilNCb0jx7+2HVhZ5AtyhbQ2DDHdow9cSGE21Nsy+
	 cmy0ecE0xZPkiy7ezyKVax8hErFTn3uYImEE1FuVTdxKCCP+8mZKCtNsuGLD5ryhv2Pp7
	 8TqFP1i4MaQfxD/KYEsUhpG9moY6skyuSZn7md8mkNRlV8Ll6A2qQi51iCEYP7FwEpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200483;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:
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
	bh=qdijkwdBFjkCBSC3RAyDB4knCMbH8i9r0Zs217H7ELs=;
	b=H1pp/hWbZI7raWh76kzXYm+s16ZAHnXzjMIxtL+D77+jTw6b4DTx5pu7VxCGSTd3uma2
	 0VhhYCa+pDExvDtTJQxIjCq099nddwqqawuR5D3O+xVNjggT4Y1AMxYJKBwOs+S0SXGXJ
	 7ZgSrlLRPnSqAeji8YSiFm09WP55DAJr2pYlVGAJ1WHlUz4KhhqVuQ/A1jSPh9qu79G3N
	 vuSkACwGujEvWlOPCWyeii8RNTcA2YUDnXzoTC+IY5WGv+2z3drxOb1lRmqoHAS8JYxf1
	 9oJ4EXKYOqzvBGKn2yo2bsWQZyjhUMT0SxatoxCvfBi9oyQL87lzPgyhnmAJHxymSQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="hHREz/GS";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.35
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012035.outbound.protection.outlook.com [52.101.48.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F15C606A322;
	Wed,  2 Dec 2026 08:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F15C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hHREz/GS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ywHk0c6f9fwKPq3nZK1uzx30CUyY5FP/3URdMXYxkl3HbSMgzAmm71Uni6mbk7APvH3Ard1vaE3sKuQga2uP5slZklKHmyUUxBg0p1R6K2HZDIASOszww0SnRZqlY+SxP7phqtEtTz8VJvPNEoT2VCceN5FD/ZgUOzFM3ER+e4jQJgBBkrPndDSEu3dt/6ibY8oYcbW/X07Cck6svAKNZ2TtNe6xX0vsSXTVHRl2lZcJF5SRi/ltqOib++7hB3gAfrVex0nROr+Idr+EdzCJhRL8dZKcKLx+SMpZDYqGHBLtoByDqyNl9W66s4A7MYxe/vfnYg/pObZCaNO5m4nNlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qdijkwdBFjkCBSC3RAyDB4knCMbH8i9r0Zs217H7ELs=;
 b=hJHK3mk8cQzpz7EFV7PdH1SiCglY2NSY11n/UY7rNxHr3EKzhgmW6NylhsG5LSw8JCtaI2LILDDHpGpgJZMXoa9w5EeTwj6EHYB79I54I1AKgmOjRLTr6kPd0SLakgT9MFDZQviYKv2kDIKg6PtG+1v+dfCIoXZTbi8VkhYq9/MgezKwiqPRgG5SAJhE5R/qMZjImEUmuoNStzoZzr5OrKt2c3HVrwd8M8GJ8X0rY7el1DOt9kgHg8VxmrpEXHGMwGqvgTrI1f8cg+JNjCV/SgYcfJFF1oMzZ9znUuqqJ+5HIOOBsQiirUbhdwZM1qOf60AXlVpKEox9AaTmU8XVVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qdijkwdBFjkCBSC3RAyDB4knCMbH8i9r0Zs217H7ELs=;
 b=hHREz/GSK0O6aSVRcKRHvUjVE9ZUStt4O7+ZdIigKoa0V1v4TmafHIuX3CI+gx3NDmniFKTD0Iaj7iXnMMnMBsTZ8p+QSWfEiDn2mnpN6Z884g9jEXZo6PcBALHKBGLuKwxVSHQr3NEEd3yn1LdsI6+HyOaLhvgt28AqFWPuh1tPtvm5Y8yAJScvjUcdPgacI74n5O+FUSluBnC5lh6oM9djdeQdEfTlsf+YnxDoP3vpvXeD74XXdnb9UZYxx9UYTa4dXQpZvX3+tiYCOavmDXkJ9U5ZIyZkjazRZHmm6MscfbmYxQB6FLKwzr8X804Xbp5kovgz8s51ChV0rAvIWg==
Received: from BY5PR04CA0025.namprd04.prod.outlook.com (2603:10b6:a03:1d0::35)
 by MW5PR12MB5683.namprd12.prod.outlook.com (2603:10b6:303:1a0::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:34:37 +0000
Received: from BY1PEPF0001AE18.namprd04.prod.outlook.com
 (2603:10b6:a03:1d0:cafe::a8) by BY5PR04CA0025.outlook.office365.com
 (2603:10b6:a03:1d0::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 08:34:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF0001AE18.mail.protection.outlook.com (10.167.242.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 08:34:37 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 00:34:22 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 00:34:08 -0800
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
Subject: [PATCH v6 09/34] gpu: nova-core: mm: retain BAR1 reservations after unmap failure
Date: Wed, 2 Dec 2026 13:58:33 +0530
Message-ID: <31945add07e858f276cda62e3ed7c14f50aa78a1.1796191007.git.alkumar@nvidia.com>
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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE18:EE_|MW5PR12MB5683:EE_
X-MS-Office365-Filtering-Correlation-Id: f95acf09-a0fc-4cc2-b71c-08df504f19d9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|82310400026|376014|7416014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261022075727099003|261102123227099003|261021135927099003|261021121427099003|261021123027099003|261022105027099003|261022113327099003|261026140227099003|261026121527099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	w65dFB2OVzcgEeav8JcglXEIYMULiSnVICZ4jjednk84TLdfVGlf41GIF3VWzrmLKCzLIO/Ke+DrsOVDkg6Evs/PereAp+LF088Rmx8jY4pkU2d8+5U9MI0M4QOAqul1m4tFnnKvHa9ry8E0sZlNCKUR3/wpcsJSD7iHRND40c3Y47ORl17SDnXercJsNc7um3otuA0x3ZSiKxKyHwEIq/I0ePkDOySFY8wXN5gJzy1QCc0Ll9v4Gf4EkNEeMiFi+/qdu87Tn/UUVJkaq6I+oO+d19R7xO1zX6AM5ZVeBgeIfcGBMuOhAT3wjAlDl5xKg5tVrlF63cyAzNK/RczDSAX/W2GX2c5rqfFjSGWQHKPwra9CMzzGzuWWiz1ArBxBfUtm5oRUIpky8jj3VcFELuCwf6s6Py8hEzVjfgJL6l1Kq3Zg/ocSQNG4KPWcuJ9ae6s+6DW4X3XOMG7bYFuSKCJbwa5etDY5xYrPdhkU9YKRGGldY14FU3ZqlJfSFaWVwwhiskE6gdsOvl8RbPvCEONgfvXxCG4bKeOsC7uZr2FbE/3CIWVtENTMU6nXxavkHasFYDq68I+61r8hWIJWCrBS9ERPJNDGeulqmNfr3RyHAOaGElsdkZRhq+KTPT5G8k4zziPODLoz9ueIhQWBv34r77E2oLZ27V2XnbGxa+hN+6032fJlZebUl2XWklVnHgVVvQ01FE+jRUdQUWpHrA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261022075727099003)(261102123227099003)(261021135927099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022113327099003)(261026140227099003)(261026121527099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	0Wx6u0zkSXuRknnz9kM8lLOEkJyMgV+rnZfTHZCYs3PZFI2aMGVTxmKcbg3MWzKv293y4LUWcx9ECCrTqt0ZpMIQ2BFiDhQmm965nh9QjulGCM4ugjEDPQBuqCiSildAncNjmMQdS+Ov6AIDb/BSxrWAshBlYyxrYpfWmrNVLd6NOqQ+pYa6JgdN2KWvDBrHVEYYFBgsE3vW+uWkp1N/u5zuy1M6m/PdGjoe6QEpiOYnjJ1u7khRurnivwmV0JGvNy5KwpHrvidzEi/7q2L+cdIOIeTKlp98EuAnmQ/1VGiZxYL/t2t6QTgfrdH3NMNfFNYtpZJuOJy7LfVAmkWWE7hkRW+/Bk9DVbFkMi5mZN708BmumPjSIOtUoGojSsB1fN8nKIgROukF1UENhuSWomR0JOYo54F40+jRY3UGGYiBgccMBPdOIDTgNrbAcrFB
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:34:37.5998
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f95acf09-a0fc-4cc2-b71c-08df504f19d9
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0001AE18.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR12MB5683

From: Zhi Wang <zhiw@nvidia.com>

Vmm::unmap_pages currently returns a virtual address range to its pool
even when PTE invalidation or its TLB flush fails. Hardware can still
use that mapping, so reusing the range can alias a live mapping.

Borrow MappedRange during unmap and release its VA reservation only
after invalidation succeeds. Disarm its drop guard at that point and
reject a second unmap of a range whose guard is already disarmed.

Keep BarUserAccess's mapped state until unmap succeeds, and update its
callers to pass a borrowed range. A failed unmap leaves the VA reserved;
callers must retain the backing storage while hardware may still access
it.

Extend the MM self-test to unmap an old range after its virtual address
has been reused. Require the stale token to fail without invalidating
the new mapping.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/mm/bar_user.rs | 35 +++++++++++++++++++---------
 drivers/gpu/nova-core/mm/vmm.rs      | 18 +++++++-------
 2 files changed, 34 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/nova-core/mm/bar_user.rs b/drivers/gpu/nova-core/mm/bar_user.rs
index f82372ccab6e..5a8770782d14 100644
--- a/drivers/gpu/nova-core/mm/bar_user.rs
+++ b/drivers/gpu/nova-core/mm/bar_user.rs
@@ -87,8 +87,7 @@ pub(crate) fn map(
 /// Borrows the [`BarUser`] managing the mapping for the lifetime of the access object.
 pub(crate) struct BarUserAccess<'a> {
     bar_user: &'a BarUser<'a>,
-    /// [`BarUserAccess::release`] [`Option::take`]s this; `Some` at
-    /// drop time means `release()` was never called.
+    /// Cleared only after PTE invalidation and its TLB flush succeed.
     mapped: Option<MappedRange>,
 }
 
@@ -96,16 +95,22 @@ pub(crate) struct BarUserAccess<'a> {
 impl BarUserAccess<'_> {
     /// Tear down the BAR1 mapping.
     pub(crate) fn release(mut self, mm: &mut GpuMm<'_>) -> Result {
-        let mapped = self.mapped.take().ok_or(EINVAL)?;
+        self.unmap(mm)
+    }
+
+    fn unmap(&mut self, mm: &mut GpuMm<'_>) -> Result {
+        let Some(mapped) = self.mapped.as_ref() else {
+            return Ok(());
+        };
         let mut vmm = self.bar_user.vmm.lock();
         vmm.unmap_pages(mm, mapped)?;
+        self.mapped = None;
         Ok(())
     }
 
     /// Returns the active mapping.
     fn mapped(&self) -> &MappedRange {
-        // `mapped` is only `None` after `take()` in `release`; hence unwrap()
-        // cannot panic here.
+        // `release` consumes the access, so no accessor can run after successful release.
         self.mapped.as_ref().unwrap()
     }
 
@@ -158,7 +163,7 @@ impl Drop for BarUserAccess<'_> {
     fn drop(&mut self) {
         if self.mapped.is_some() {
             kernel::pr_warn!(
-                "BarUserAccess dropped without calling release(). BarUser address space will leak.\n"
+                "BarUserAccess dropped with a live mapping; BAR1 VA remains reserved.\n"
             );
         }
         // The inner `MappedRange`'s own `MustUnmapGuard` will also fire,
@@ -259,19 +264,27 @@ pub(crate) fn run_self_test(
     };
 
     // Cleanup - invalidate PTE.
-    vmm.unmap_pages(mm, mapped)?;
+    vmm.unmap_pages(mm, &mapped)?;
 
     // Test 2: Two-phase prepare/execute API.
     let prepared = vmm.prepare_map(mm, 1, None)?;
     let mapped2 = vmm.execute_map(mm, prepared, &[test_pfn], true)?;
+    // An old token must not invalidate a new mapping that reused its address.
+    let repeated_unmap = vmm.unmap_pages(mm, &mapped);
     let readback = vmm.read_mapping(mm, mapped2.vfn_start)?;
-    let test2_passed = if readback == Some(test_pfn) {
+    let test2_passed = if mapped2.vfn_start == test_vfn
+        && repeated_unmap == Err(EINVAL)
+        && readback == Some(test_pfn)
+    {
         true
     } else {
-        dev_err!(dev, "MM: Test 2 FAILED - Two-phase map readback mismatch\n");
+        dev_err!(
+            dev,
+            "MM: Test 2 FAILED - Remapped page or stale-token rejection mismatch\n"
+        );
         false
     };
-    vmm.unmap_pages(mm, mapped2)?;
+    vmm.unmap_pages(mm, &mapped2)?;
 
     // Test 3: Range-constrained allocation with a hole — exercises block.size()-driven
     // BAR1 mapping. A 4K hole is punched at base+16K, then a single 32K allocation
@@ -363,7 +376,7 @@ pub(crate) fn run_self_test(
             }
         }
 
-        vmm.unmap_pages(mm, mapped)?;
+        vmm.unmap_pages(mm, &mapped)?;
     }
 
     // Verify aggregate: all returned block sizes must sum to allocation size.
diff --git a/drivers/gpu/nova-core/mm/vmm.rs b/drivers/gpu/nova-core/mm/vmm.rs
index 51b500a27233..49b1e5db1498 100644
--- a/drivers/gpu/nova-core/mm/vmm.rs
+++ b/drivers/gpu/nova-core/mm/vmm.rs
@@ -324,23 +324,25 @@ pub(crate) fn map_pages(
     }
 
     /// Unmap all pages in a [`MappedRange`] with a single TLB flush.
-    pub(crate) fn unmap_pages(&mut self, mm: &mut GpuMm<'_>, range: MappedRange) -> Result {
-        let result = self
-            .pt_map
-            .invalidate_ptes(mm, range.vfn_start, range.num_pages);
+    ///
+    /// A failed invalidation retains the VA reservation. The caller must keep
+    /// the mapped storage alive while hardware may still access it.
+    pub(crate) fn unmap_pages(&mut self, mm: &mut GpuMm<'_>, range: &MappedRange) -> Result {
+        if !range._drop_guard.armed.get() {
+            return Err(EINVAL);
+        }
+        self.pt_map
+            .invalidate_ptes(mm, range.vfn_start, range.num_pages)?;
 
         // TODO: Internal page table pages (PDE, PTE pages) are still kept around.
         // This is by design as repeated maps/unmaps will be fast. As a future TODO,
         // we can add a reclaimer here to reclaim if VRAM is short. For now, the PT
         // pages are dropped once the `Vmm` is dropped.
 
-        // Free the VA range regardless of PTE invalidation success, so that the VA
-        // range is recovered even on failure (PTEs may be stale, but that is better
-        // than leaking both PTEs and VA range).
         self.free_vfn(range.vfn_start);
 
         // Unmap complete, safe to drop `MappedRange`.
         range._drop_guard.disarm();
-        result
+        Ok(())
     }
 }
