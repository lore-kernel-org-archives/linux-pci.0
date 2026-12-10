Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796917617;
	b=B9YoMctvAqu2wXxCkuDpj6P4uO7PvyWl+fBBhU8exsab0oRcLEPjdrl5TGjGbc5NBbvG
	 rk73Y/Lj9p1tVARfJcaR14aFaSlDF9FhjiBcDYEQUk0wPBzqjFTlcqcxSmQVyNYb7mIVA
	 KGxTF9Tr51zu5n5Yu2EcePvwCzIrVIn0zXXkdsZ313R1D6EDSa8/Nu9DZrOZBr5RgJMlG
	 Fe2EcOT12MgbNewPkkCMh7SGuMCB1LPJlzYGb2dcOBfP7aXwSRPjsMHa/0Og+919FBgo7
	 MJPg8YGTHqzySFUcgjMs2V1hlGUaBQUgEzDApTYb1hUOS/wdS3pGPW4880XUUIsyNbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917617;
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
	bh=OdvzSlVT/tQ2pPUBCfEEZczFUSn1noWPGH/RNn7kFpM=;
	b=1ltT6mH7xFF6JTnhDMrVwFOiBVCqTR2KteNNmwYI0mZDrq0zYlzhMVS/aoIJMrsNh3jH
	 C3RgBblm7DCuW7zMj7Lm7hQX2R13TEzxRCdG7lCZgiGbS+zv5bVvDdR0j8JVe2GX32G32
	 Z7I4SaG+Qx5W46WtkGo+KAc7moe5g03lcwI3OEjbnpOF8nBwSdzihp4tJD+h9XwiAC3ca
	 nbZEIjJMRobyUO80I6VQHYGEdsTE+DpsGxjCgjhmOdLAHDAj3q9eIJroTMGjMbu9PD6az
	 ugsg47/avVUbhaLV/QzJ1dy7loEKJ++ixYlfCM4Wx+OkFj3r4BE4BLBJIsdZXGrq+WQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=o81ZJyJl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.13
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012013.outbound.protection.outlook.com [52.101.48.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92AFC606A327;
	Thu, 10 Dec 2026 15:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92AFC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=o81ZJyJl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x9tsY/mV1Su6yAwbhGscVjDMYWFvn5OSJ8Bilw2pSFeQYHOrVZiqHUslBH0AQrKG4VUtvxZ4mAcWxqux+ItpRwiRoauucnFGy2ux+Rn1/010/AeOSmKF06APkOFF7ON+FreZ7FP3ktKO2zww60siLkAAYoDpAwaxs+AvZXhZ5899J4IPBbbmoE+BaMNjnSVLpeXKYtyHyW7vcZveUFXVvF0aC0yjx3jftQQ04r8TScwQeTSOGEMiHVTmLJh+tFzmIcFuJDw7de8NdfEvm3ddwTBlYDd2QNBs+J4lQ9qrKcUkwiGRUKO3xU6gKFc5LmULs3+VqxPWdVOuxjdetJnOZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OdvzSlVT/tQ2pPUBCfEEZczFUSn1noWPGH/RNn7kFpM=;
 b=gn/d4JKec5oCMQPAgstkE6Czkm6xT1Vy2JztYh/BYDAUbvtDtMl/yEnlxRzBeDlHpv6eUHM0qMmLLLHVpka8F8i9Jn6Il+mozuZrC6mveY4kRswzh8tX7WsWLYxuaidCscs3B5WQ5/eJeFEbnLqCBeevpGYCtG5dQvERYmgA2CiAOacUbql/6BAm0iXFutSx7RyxO9xrcAKDuIQXjvZSShlahxstd9pTdw8IAy5YRHLrBarCSXfXfXQilHVuA8FoYdzdkVMSRY5lqLQtGrOp34ZMrD+L0OtnF3bmT9J6+I7AlgJ5Q53/1nkY/IA9bIu5ANp2rDEeQ6DQBtVKBF9M8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OdvzSlVT/tQ2pPUBCfEEZczFUSn1noWPGH/RNn7kFpM=;
 b=o81ZJyJlzrQswT8kdTGTu+NmqMaIvOUnaiebXKEnF5GxLIvmvEVsao7S8TO5lodYLTK+KFEw6/1+bldd3d0vYJJZtTDPRolQDNFJviHLoHr+f/vMtVFinQfV5KTOeYHIS08pDYz7XYn3ye57KB2XGW3AbyV81UGzNruLx21FkP0U40ASAFVM4OtyblirB4enCshoJCOoLFye+o1hWGENiN+f6jf5WcQzHujhDG64zBIXYKe3VBbXmf7d5ht7LDrPK6dB9JXuZcC5Eps6oj/QT7/kVtHk6Vr7nikFBmtqKRjn0n+Q8hDNE6MF+dMkGim+gTEzyq0UUaQXYB0DuWwi7g==
Received: from MW4PR04CA0142.namprd04.prod.outlook.com (2603:10b6:303:84::27)
 by LV1PR12MB999329.namprd12.prod.outlook.com (2603:10b6:408:3f8::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 15:46:52 +0000
Received: from SJ5PEPF000001EE.namprd05.prod.outlook.com
 (2603:10b6:303:84:cafe::80) by MW4PR04CA0142.outlook.office365.com
 (2603:10b6:303:84::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 15:46:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ5PEPF000001EE.mail.protection.outlook.com (10.167.242.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 15:46:51 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 07:46:29 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 07:46:28 -0800
From: Simon Song <xinmengs@nvidia.com>
To: <dakr@kernel.org>, <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
	<rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
	<linux-pci@vger.kernel.org>
CC: Simon Song <xinmengs@nvidia.com>, <alex@shazbot.org>, <jgg@nvidia.com>,
	<yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
	<airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
	<alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
	<bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
	<aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
	<ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
	<kjaju@nvidia.com>, <alkumar@nvidia.com>, <ankita@nvidia.com>,
	<aniketa@nvidia.com>, <kwankhede@nvidia.com>, <targupta@nvidia.com>,
	<linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
	<boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
	<work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
	<kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
	<peter@colberg.org>, "Liam R. Howlett" <liam@infradead.org>,
	<linux-mm@kvack.org>, Lorenzo Stoakes <ljs@kernel.org>
Subject: [PATCH v6 1/7] rust: uaccess: support bounded forward buffer traversal
Date: Thu, 10 Dec 2026 07:46:02 -0800
Message-ID: <20261210154611.2648364-2-xinmengs@nvidia.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261210154611.2648364-1-xinmengs@nvidia.com>
References: <20261210154611.2648364-1-xinmengs@nvidia.com>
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
X-ClientProxiedBy: rnnvmail201.nvidia.com (10.129.68.8) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EE:EE_|LV1PR12MB999329:EE_
X-MS-Office365-Filtering-Correlation-Id: e76b3104-2ca4-4da3-6a09-08df56d4cf1e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|18002099003|22082099003|261028144727099003|261021121427099003|56012099006|261021123027099003|261102123227099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	WieqRiUjwEq6ywWVsFbW/N6Goo3r75TaDuBlIyW/ogphhIudv0v/YKEdE3ROvjYMFEAoffDWqGepY1NA/fIN8hQqeKJm7kvpiwTSDou4oIjXHGgjLZzIfZC8sbi3+AMKU3lmSdeV6uwGMZQup01F1rT31IMqKDoF10tbOSo6f4kTgZLiwrTdu7wN6CEGt8vdvXeRQok6saNQhXIBxQpU3TB47+5CEUl3vHQw2VhkuzOOw6yufiN3TteVRknD8cfQ85Q8pwsFHQVD/IX0B2RCE3N8uxNYtxOSgKjuGIcbpoyVLDQ66+wwPHx+Veaxi0oZa18rkfIX1vOy3jarGt8q2Ih54zU8BrKI1BYOIeEZzARtu/BhvUTSj/zyKXIo1jjcqnw1sfnFdF0TFbrLU1ON6MlO3u/Kc0iqHlRvFJBJCSofrEeZGWYLKRdLCAz7484Ex/1I6G7D19mCf8EO6NDlVGyUdonHIs/Xrm/GeLjQWoHgsuNbcDQB7aBFixzmG+lwY0JBva60DM73ETkEeIOPkCT1fPIzAJmicyVl8O54608oi6rEB/z/+RmA0fFyleNHoBYEQ1fZnQ4uRKxFB5lsKyAKeDmqc48pMqMGEodgJFUouQaBXFP38uJFu/W4fokQlYRRo8zg9sAW9ai+ReuUu7gW9eyzategunNn2a+vjywwFVhYBCghs1GrRXDj7MIdSWozPGnpNqe2K/bWQdtXmQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(261028144727099003)(261021121427099003)(56012099006)(261021123027099003)(261102123227099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Uq6n44354K+r7tPRvwYwhv6YJXiFhHTcuzEpR97dbPO+WNeDnyADZiq4XWG3RM+UT5qxlDHCACQIcaodL/it8znc7N6NRGfojD3S0CSFDYRkCUPYTL4Td+ool5RMVKYn9WLQCGZLXMcXVRE8SKhlN/hiaw1UXrpuTLwWjnjjNBRGZJ5GXeBfxu9Ali5xM0DbkgaRmC0jjVBRsecwNvVxBuoErzOat5XKGL0Pnj/aa6LG5ruUK6pyLxZ/RAR/zaS4y2L564HPrVVMWVFHKUHsfQPiTwRtFzcu4XRBlqbB7qm9kOn6Qua2CiPOJDQHrmdDkj9dYQCSWSL8xxLriNMEpeZcJncoG5XANgjcY9wb5+blFn4zJ8KDaVr5iXKfekYZIOaRyBJXoZN8bZB0ciL+a9PoQImVSJ5+0QIMkvYvmwRJuYnn1LXDOamf4C/IVs3W
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:46:51.7550
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e76b3104-2ca4-4da3-6a09-08df56d4cf1e
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001EE.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB999329

VFIO PCI drivers need to bound user-buffer transfers delegated to C
and traverse device-specific fields without fetching preceding bytes.
UserSlice should cover that use without a separate VFIO buffer type.

Suggested-by: Danilo Krummrich <dakr@kernel.org>
Reviewed-by: Gary Guo <gary@garyguo.net>
Reviewed-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Simon Song <xinmengs@nvidia.com>
---
 rust/kernel/uaccess.rs | 42 +++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 41 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/uaccess.rs b/rust/kernel/uaccess.rs
index f1aecda7a90c..1bf9baaf498f 100644
--- a/rust/kernel/uaccess.rs
+++ b/rust/kernel/uaccess.rs
@@ -15,7 +15,13 @@
     ptr::KnownSize,
     transmute::{AsBytes, FromBytes},
 };
-use core::mem::{size_of, MaybeUninit};
+use core::{
+    cmp,
+    mem::{
+        size_of,
+        MaybeUninit, //
+    }, //
+};
 
 /// A pointer into userspace.
 ///
@@ -217,6 +223,18 @@ pub struct UserSliceReader {
 }
 
 impl UserSliceReader {
+    /// Returns the current userspace pointer.
+    #[inline]
+    pub fn as_ptr(&self) -> UserPtr {
+        self.ptr
+    }
+
+    /// Limits the remaining buffer to at most `length` bytes, keeping its current address.
+    #[inline]
+    pub fn truncate(&mut self, length: usize) {
+        self.length = cmp::min(self.length, length);
+    }
+
     /// Skip the provided number of bytes.
     ///
     /// Returns an error if skipping more than the length of the buffer.
@@ -449,6 +467,28 @@ pub struct UserSliceWriter {
 }
 
 impl UserSliceWriter {
+    /// Returns the current userspace pointer.
+    #[inline]
+    pub fn as_ptr(&self) -> UserPtr {
+        self.ptr
+    }
+
+    /// Limits the remaining buffer to at most `length` bytes, keeping its current address.
+    #[inline]
+    pub fn truncate(&mut self, length: usize) {
+        self.length = cmp::min(self.length, length);
+    }
+
+    /// Skips the provided number of bytes without writing to them.
+    ///
+    /// Returns an error if skipping more than the length of the buffer.
+    #[inline]
+    pub fn skip(&mut self, num_skip: usize) -> Result {
+        self.length = self.length.checked_sub(num_skip).ok_or(EFAULT)?;
+        self.ptr = self.ptr.wrapping_byte_add(num_skip);
+        Ok(())
+    }
+
     /// Returns the amount of space remaining in this buffer.
     ///
     /// Note that even writing less than this number of bytes may fail.
-- 
2.43.7

