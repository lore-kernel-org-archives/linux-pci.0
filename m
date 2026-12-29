Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798552733;
	b=To6rFCUAZ7763KQKBOS22CLTonPqUNMo8iGs3oLd4mBIjoM0cg5EDP8oAieS3DtHmlhB
	 aNcFtt7pKbAYeOiWwCS6IU2Esb03Ac6WE4lBJSOZey/wPlqfs5sJ6KmAjpnsZ0rmqknvU
	 /zqn4mQ/0A2IeeCe2WmTz21MgcSNEMo0jfaAwgIx0SCLZObpG6zVIxfPitvONwq/MQdVa
	 ZkZ+GHpGsqlS2pBBPIJ3G+bMBTX9eo/gofFLYeCr5wmWRDFKSm2iKu0IlDAGLF6pyrf7W
	 yWyJPUM/cQ1TE583BdR3vKAUAHhxAUGf70g+Qp8ofGYOiXnxS7H0LqH4M/QBfeAxHRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552733;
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
	bh=xxsoR0k6vl9tzvOy0Tqn5OVbWpK5UfVH4ohFvK4Mzl0=;
	b=iPPrUjoGSF7D+vE431AbOS+1tA7Zqb7I2HbeU722zauIC1jeTn+f5JKEnxeg0JZSEFjc
	 MP93XHsFGXPIzd+dxzx0E+m/A0m1U3YWeV6tfc9B8ncPNLxSLfuRbEUwO129MHRyS/dnu
	 d9rcCqi7/lJukQASd0oGTGd2iGc+dR5rcbxs+CNYv9cauuWuti3TVlBfzWACRRS9I20xr
	 CX5uCYF5XMAH2JZ2ZLhqbrc0dQZAr/7t3SVrnLNWvBJprGfAs68n7k8j2WseOUMfAriw3
	 3pgMEM2VDnygcoPuAYOOopr4GdObAPcdSBPxW12VniE/64yJLTaSWGPsTbUqE6ay79Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FNT16zIk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.45
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012045.outbound.protection.outlook.com [40.93.195.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 070D8606A682;
	Tue, 29 Dec 2026 13:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 070D8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FNT16zIk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bZDzGQBpBgleoNS2ELWE6c+tMiBuRkdVHusaw2Mw0kjP3FgxyVAv+XeEq50FiOxfZPD8Tq7nXtiB9+nGMb3D5R/rJdubRst7+kFHIOV2/ORadBgJ9b6c89bbRf6O4jpHDRNnPNShbOnygtpaZ/2A15kj13dOxNbr+oO0IKHbJg2p22dVa29mL/uQLUZ6Oqy8xcbWIO5hJ+S5ZygkoBeI5Q4O//HO38kelUHTLdC6X8f918Sw39WISwTMwv3UQoKXUJNrHD2eIvz6X1q9QWxDjKBRkzj8y2U6inhygJqZgD6Fx6B1EGfOMl4myK1HxDYvueYN7DJQetB5IotfcA1YSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xxsoR0k6vl9tzvOy0Tqn5OVbWpK5UfVH4ohFvK4Mzl0=;
 b=AqkBhu1033cRy0M4bVeEIEWEIRjhdlag4bLyX2PdO9m6vwWVk39fU2Fx4YaMVVpBYMli7aLq+Y/aJafriKHkcH50Qpp83d34oN1f0zvxxUVKrQP8jMhlWk8C0A9iMtu2Bwcvvl3XxMXrpe3sOtuh/vB5WZdrjC/CPit1gLXWP6asJgh/UG8itjMmwvOinWO4tNAhH2qxkR+vpykLs+H3KBjUz9Le7iE4wc33Y/52YD8nrWEIqZQlyYRzS053nvt7peQOhbbuflDBDtLdhrIP3oSmAWonpt1Cj8F/3gMecqiZBYyOVDsrvLnu9FKCNcBgicgHuEE5azxZZ4fOvfPTWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xxsoR0k6vl9tzvOy0Tqn5OVbWpK5UfVH4ohFvK4Mzl0=;
 b=FNT16zIkT9H8rDX548IeJ3S3NlVDhAORO/yIU/KlKjYB8mImu/YebWQ5OrPwD6LdP8OqcSd14WXykG0batEqt2TJLwT0Y1T/87zJq4xGIylWMe0b485YjjVsA3o9V2ZXFK42wEcIxJew6Lekm+WCd9+1e1rR7KoT/5K8RhSyfNVDxAS+7xgildBe9sjv6vVUfxx51+5Jln+EM/+pqnGMutgsMkfboYt1pJ/eFkFGvpR9ev2jn6kBsard4710MoJzod6hVXXtFkyP2ncJIOjhzfY4ue9nle8Yz1DMnxIScJ8QSUPO62XzGO5vj+11Qx2YR0BNQCd7qkaGz2wB0JNyKA==
Received: from MW4P223CA0004.NAMP223.PROD.OUTLOOK.COM (2603:10b6:303:80::9) by
 PH3PPF0DA98EFAA.namprd12.prod.outlook.com (2603:10b6:518:3::204) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 13:58:48 +0000
Received: from BY1PEPF00026968.namprd05.prod.outlook.com
 (2603:10b6:303:80:cafe::aa) by MW4P223CA0004.outlook.office365.com
 (2603:10b6:303:80::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Tue, 29
 Dec 2026 13:58:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF00026968.mail.protection.outlook.com (10.167.244.152) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 13:58:47 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 05:58:32 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 05:58:17 -0800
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
Subject: [PATCH v9 14/29] gpu: nova-core: mm: allocate page-table pages top-down
Date: Tue, 29 Dec 2026 19:24:07 +0530
Message-ID: <5565b0dc621795de38cf1189bd604236a78cf39b.1798550026.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF00026968:EE_|PH3PPF0DA98EFAA:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d995ccb-7ab2-4ea6-1c7e-08df65b3dc39
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|261223233116899003|36860700016|1800799024|23010399003|11063799006|56012099006|22082099003|18002099003|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	u388mIaPcukqRQQ6SrudQ23ykh2SKZWCHZLV+lufhZqEFWiagc7zoIXworpODC+UcukSd7t1oVR81yJjhtQVTyBlDohJbYC1802kB7Pp6dVMk5FqF/nYVvRJneNMm9VOhwcHsF8ZOYA4/Xt4qcbX/caqpLZS8C0RCAlQFftC7e05zm9Z66sFawQdD1VGlBPLC1GWhzvD2232YPWZu7Zg8P5l6x+rTlyggQfM/9bWJRYE1MetS08KfBQZGwYuVYUPxUu/ebCmMhrZBDtfzFw8KS2K1AqgkZGMfDAdi4jyuXUoZEGkoGYjiSJTeQ4PTw5KFLvdqyJIgfTTDlXoFkXDwOpxkQEvPWgyd7O48JpgYw+yAttWI7XkVxSZelsiMUD5OKZnt1VCIfPQkZMdIZYaLp2H+F6MWVzSfXhKz1G8hXRSdBXnUchPYPTTPp8QtSnKdnNIh5HpqY8PpDHkGSOJow2yiFOZNaQ9wFHFa+tzfpLRBnHsxdEQNQTo9OC3JghsErplGu1lx2g6ByKrznye7OrJFn7Fw+xe47h7NqQzXHTUO89Z3gRVoLbkVdlRKSOLPROl82eE+KnQkEtAr4AKipnQgbAWdUwXHX19YNvVt3wFHQ2zF3dw3HyaZx1CMmEaFjrfhD7UWjAbzLMlsE/bRCsea+quWTzC6WgppViNy/ZD6dDIsz6Tc25Icwm5BfAaIRpwff48LBLj7s/pI5VuGA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(261223233116899003)(36860700016)(1800799024)(23010399003)(11063799006)(56012099006)(22082099003)(18002099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	kPUIaZiqtFH/sKTPpnObVry0j3aN2OrqV+0zldeSwgqLifTVBbBhk2dA02nUDe0upcHss690S8YIk60eoI81Wv9nX5QB9pxqc2onpTf9fPqZDCKmGsSL4iOqqwIUoET/kYTOMFgF4e/zI+A+1ZdlY68aNxMsEasz4SZ3iqrb4Ug6byXy7iNZ+LuW6XijeBgtb94VgwfvmOX41ADBMRAif/WRDhGXxVTnuN6wwnE87VrR0tqShRSyEzvo5KV/NYNl8wcYfhFwX6ISNNv7WkEV9wFpkPqAkzbWimZE/laP4NS2eAbuhipxFKwNtkGWvzKdHNBipVZWHbQ7KEu0q6mY9mxiYwPfCr3uN8mR/XZlnUNuSY2GbAsp1q/p4cOJ2jQNC6o2eYrrSDWEqXxNOHCcdSoQCEvub19z0bn/0iOsPS+B3ZuiszarVSafCvdp9NRB
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 13:58:47.7931
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d995ccb-7ab2-4ea6-1c7e-08df65b3dc39
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF00026968.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF0DA98EFAA

vGPU slot pools reserve a fixed VRAM range at the buddy allocator's
base. Page-table pages that remain allocated after unmap can occupy
space beyond the current pool and block a switch to a larger layout.

Allocate page-table pages top-down to prefer higher VRAM addresses and
reduce conflicts with these reservations. The allocation policy applies
to all callers of the page-table allocator, including when vGPU is
disabled.

Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/mm/pagetable/map.rs | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/nova-core/mm/pagetable/map.rs b/drivers/gpu/nova-core/mm/pagetable/map.rs
index 3a2a96ab40b8..cc5f75e4d135 100644
--- a/drivers/gpu/nova-core/mm/pagetable/map.rs
+++ b/drivers/gpu/nova-core/mm/pagetable/map.rs
@@ -79,9 +79,10 @@ pub(super) fn new(pdb_addr: VramAddress) -> Self {
 
     /// Allocate and zero a physical page table page.
     fn alloc_and_zero_page(mm: &GpuMm<'_>, level: PageTableLevel) -> Result<PreparedPtPage> {
+        // Prefer high VRAM to reduce conflicts with vGPU slot pools at the buddy base.
         let blocks = KBox::pin_init(
             mm.buddy().alloc_blocks(
-                GpuBuddyAllocMode::Simple,
+                GpuBuddyAllocMode::TopDown,
                 SZ_4K.into_safe_cast(),
                 Alignment::SZ_4K,
                 GpuBuddyAllocFlags::default(),
