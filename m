Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796444186;
	b=HhjrheMkiR84jbyfTpfw25lXZZHd5GeByxNElSMwtP3s5eYMacFhDUcXNE3eKBRSX9GI
	 busmJgrDkRLDM9MTayHsTMWwnt0OPXDx5Gvr+mzS2fXhbfKcWkwvnDQPSte1d4PqH2VtA
	 w8q/1kJcM0BpsbwhJxQP6Q1M+mIKTCGgSiTvTgWezmOVen5tVKAk/2GgLKifgx+R6mWJr
	 54O9nIQO3RA22qLzlPj2AJDQMDCcJU6limTtJzUn5+ObXVCcUSqSMtaAlvZ5+5G0gxIaM
	 oNCdMDXmxT83rEsZ262tF9vPvzgv1FFROKCJwU0fSJjXc43jfiGE5X/H9t5Ij4albxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444186;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=hxnQpQ81K/MIWTeC3+flLxTqaI0udshk/4ja66fh3JI=;
	b=Q7hM1lgfh9o7CE9Fox/noMcql4uojIeJ9H/0+PTGv3DNdD0gAAiFaSVQuiyN3LHZ0mao
	 jVi3RZ/dPwIRnIS0VWXqi8G14aYYF2GmEjlOMh36nFLf/F1amgChtrhq1GVLj4I1KpFgh
	 91R8jDIixH/SN0373sbOLbu8rKBQlzadi3DvKbpGQHiWdL/P54mmfYsS2DENux8oEkw4M
	 wODYDDm7nHbbU2YBmUP/gIhRvWZgOEXMVw+gjR1TrJi540BkFnXlCe0XSAmm1jqZzoZEu
	 sFwy7G5B8PBJy+kR1AdLpjhjRSFvHW8Vjc9uEbcgRhcwrkkc8ES0OqOgY7VObOHmU+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uVwPyIky;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.66
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013066.outbound.protection.outlook.com [40.107.201.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E07DD606A688;
	Sat,  5 Dec 2026 04:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E07DD606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uVwPyIky
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G7c1mrTUCkoqMiDxUIb9flTkqWYGblNEVC/KKxwYbjMYVrkzeDpZ54ETr5tdVfcHhH5QGIomOzawnUOuNr9VFCSXbGHITy9YoD9AahVOAaoEAS/RkKsSu3OOHLw/YaY6wmn6W/ihk3Q92abdgodMLzdFIJYm5WLCp97wiAAHLHqPyDEljil7rNuYqkemGJS0IaZm9oNVLoxzCHvJBTlcAOzuHATNEkzM10604fh+ifLVPwxZ+84+5b5cO9pLGxxQN4wm5g/hmw17ipr4qmVw685/cYxU2b2FzvCy1iX6E7iNChTZq4WkR+6Au9S+KigT9hzYJXKGVTdEEhc2yplDlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hxnQpQ81K/MIWTeC3+flLxTqaI0udshk/4ja66fh3JI=;
 b=yBYG2TW/lowXyqi83wq67KK/FOxKQlO7uMIS8hGdLSA9kH+DZEa0lk/GMi/Fj6bIN7y0GG0+j8L+lTwgvU0xH5286JCqVL8MyDjqGFPWRCtsxVllvhAeeZ+sjcQhwS5J/uA9xJKVRU4kdEsGdUeFm5uG3NNDDbbAwbl5wS4wd1cAQuSeqSZWvrRnHQKSjyTb9mD7onkZkbQzBkOLKJ4fGUvJHszh/YG0Js/XADybIgvsV2ujGzjU8OyZ0syCecoBN53VqofjBr3fkmSHB/hPCwOVVtnFn3EthApnHsv1geqtCYZnTaWzfoDCfyIjzestIyofG0ybhlpV8JmHc3AUGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hxnQpQ81K/MIWTeC3+flLxTqaI0udshk/4ja66fh3JI=;
 b=uVwPyIkyF5e4JAntuNll6pgvTzFEXxtd13P1BiHxJX1S3qvN61RtxeM3mWv5ctZqMEoyjK+BzasD4hER734PQ6181Ss73Cy4GQxr4feTrRMoQ1rtJT7A0cC+CRG6uPeYjuJYJFlZ5zBGi2WPGYyEfxVeVOM4pRNE4r7mjHoZeuoW0h1dOdcDij7HmbXVS5f9MBrjg9QIv3ygHL5BfazRjeXffRSqbnn9sbo2MBRPkXMeR08WZD4d9FSyHjiyb7viYBLAlSO74B9M7QKwo0R3z04/VtNDBo1Pos1fjzOUryHmEvvrSLgcqU8lKFokzLIXohk4+G7O6CCciIP8/EAJYg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DSVPR12MB827618.namprd12.prod.outlook.com (2603:10b6:8:3e5::24)
 by MW4PR12MB5602.namprd12.prod.outlook.com (2603:10b6:303:169::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Sat, 5 Dec
 2026 04:16:22 +0000
Received: from DSVPR12MB827618.namprd12.prod.outlook.com
 ([fe80::c673:6b00:5b48:b56f]) by DSVPR12MB827618.namprd12.prod.outlook.com
 ([fe80::c673:6b00:5b48:b56f%5]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 04:16:22 +0000
From: Srirangan Madhavan <smadhavan@nvidia.com>
To: Alison Schofield <alison.schofield@intel.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Ira Weiny <iweiny@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	linux-cxl@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Li Ming <ming.li@zohomail.com>,
	Joshua Machauer <machaujo@amazon.de>,
	Alex Williamson <alex.williamson@redhat.com>,
	vsethi@nvidia.com,
	alwilliamson@nvidia.com,
	Sai Yashwanth Reddy Kancherla <skancherla@nvidia.com>,
	Vishal Aslot <vaslot@nvidia.com>,
	Manish Honap <mhonap@nvidia.com>,
	Jiandi An <jan@nvidia.com>,
	Richard Cheng <icheng@nvidia.com>,
	linux-tegra@vger.kernel.org,
	Alejandro Lucero Palau <alejandro.lucero-palau@amd.com>,
	Srirangan Madhavan <smadhavan@nvidia.com>
Subject: [PATCH v18 19/19] cxl: Add KUnit checks for HDM decoder unpacking
Date: Sat,  5 Dec 2026 04:14:53 +0000
Message-ID: <20261205041453.3946529-20-smadhavan@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205041453.3946529-1-smadhavan@nvidia.com>
References: <20261205041453.3946529-1-smadhavan@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MW4PR04CA0182.namprd04.prod.outlook.com
 (2603:10b6:303:86::7) To LY0PR12MB727857.namprd12.prod.outlook.com
 (2603:10b6:408:3ba::5)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSVPR12MB827618:EE_|MW4PR12MB5602:EE_
X-MS-Office365-Filtering-Correlation-Id: 7545d72c-4ef8-4cde-88f7-08df528684e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|921020|10067099003|11063799006|261022113327099003|261022105027099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261102130727099003|261009223027099003|261026121527099003|261022075727099003|261026140227099003|261028144727099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	BUXmX01oqygAQJKtyqGUIN7IsREwDJkKmFk/EKk7PmG3+5xtAKgECtpH8lbTnU7BXRfkjvjT11BsDjOTrQDW4Sxo5Ua+5/0rCUF2Mg8VPWJhBdIUXIr31sRhu4kpJhj7Loq2aikuKCyB9K+0DP54LhgUrwnV9HQsU8s+DUaxJNmeO9k7zUiITPQxfLAbdad+7MG7xurtsb9pZGN6bhJ2g7YNiwt//SyROTA98OCNDYVTG+2ksdnClXUWkuFrrTvZ31T9k++iq7MVIWHVJs9z+v2IFcyQ+reubU10Tv0r77QVt3opaz4QBm6Osi7Xf7iJMDPW+AezaAnPaXBhUiwcn3tYo73kIA/CfNQIiFcuUDEHp8gp26dxt5ETOvec9okbRpPAsvroVpe/9cdeaT11l5/458aJwGN57PLMZDj2yo+mPXHpgoE48DdEfZP19vuylVL/XCPdR2Ho1uQwy51M40BPsSv+byn2RDypbatcpummQhj697DGLlZa3C3OU5FXrFS1gllgkNpgYQesXflw83wKOTxW5CRbEqLwowYhugnC4Nd8l45TS7Nje+GXcPaPvTJTe++EF1eS1EvOx+do0VilAd30vBpTy5leTf+z2kkFRyCAc+iD84Y5/1LqBMw8YTmn/FuIx5aOyu05WnNnzzTTdsbc8nbkdFwnAwFNqIGsjuSL240d1XmImLwtzQEBhw05f/fo80P5gXPbbGLXdQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSVPR12MB827618.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(921020)(10067099003)(11063799006)(261022113327099003)(261022105027099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261102130727099003)(261009223027099003)(261026121527099003)(261022075727099003)(261026140227099003)(261028144727099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?RMpl1QwRDW1YJRcaSxGqe6seEc+Pw5i8mVCSh27LRsQAhxdqzMWizslRskbQ?=
 =?us-ascii?Q?S2VUZ9d08SggN9Oamnr5A7wc1IlbhHbVa73in5Z1NFOxxYdpVXIHXLtXJIJd?=
 =?us-ascii?Q?24QeCtC/B1J+PCUS1KUhxjvxjM+4j+BFhY6BE4AXHq9TbO0iozaS+hzSM+la?=
 =?us-ascii?Q?kd0G8B7bHYE4RLUKGAkzeQnVCAFicxiJJvwE008zZT/bLGdSRAwVvwcFpBJd?=
 =?us-ascii?Q?mU/gwK8TD3oqEjkkip6F0Vw2oLxOcMPsGlzMGZBpBTcwayIU+fcXPEYReHnp?=
 =?us-ascii?Q?MT5PjKoC0Lb1fssMDVEZqHQ3AHUwwExQrTLI1rf2EluNeqpuH6yaGbDyhQgL?=
 =?us-ascii?Q?c9t0XYnIQnwa436E/WcFyImpvTwvjgpzcTAfPLuRKQPOcvBNpJAJ4YQ+hAb1?=
 =?us-ascii?Q?qu3Krvgl3LZ0mMHVcb8CpaHC4eTgYmbm1HEUqyvnqi9D/T+Vx47ddE+iV2TN?=
 =?us-ascii?Q?O5EElhZyTK2SCtvDy89yOuVYwh7snLvDrvhPnbV8e+bmPzY4W/bqy2YM5lv/?=
 =?us-ascii?Q?MKCC5fPYweZ1VHXgmlLTG6CbyAPifFrAe0tCM2GkvFU3xWF/SyuZJZdZl2lX?=
 =?us-ascii?Q?7kKGlaf2F1Pq810KahHZAFrCDFpoVVnRzzOOiJrlrhi/M0cBu1U33mNLYClB?=
 =?us-ascii?Q?aYS+VqyX4KusfUPvuoVjYZybVINtAe1wg4BQIayevbCXQEpFAlDVq8MQ9Wiv?=
 =?us-ascii?Q?org1c6l4jyPFSpYnxR/g6+FtEVKliCKYrRh3YtvtFM1pX72XQPlpItfP2UO2?=
 =?us-ascii?Q?ukycCh5QNKt2xq8m1vK/IzqGQ3U5hlrKs9G8i814bEzgpKIyK83tS0oaSCvi?=
 =?us-ascii?Q?JOZ86ttQ58o/5yUeBcuVfsG6gYw/nL7ntCpa6kAZfvml5xs6PPXaY10hLhTS?=
 =?us-ascii?Q?FUSGX/cGShS4jiB4QceOkYPnvT9toAZQZJPdvKZdD9/oYz3L/OkvIenibMeT?=
 =?us-ascii?Q?RoGJSy26hhmsETdTDVoK/utr5up6P/LlGZeIpBk2MB1n9QAKwxGci/5Jnu1O?=
 =?us-ascii?Q?/jw/KqViTtFMES5BAx7RFtyUcCfQ59BLGz+oBdT1AKwcXUWWCaQaPTR5ZDQv?=
 =?us-ascii?Q?JKr6pFVwvzFZzaAAHnqXKGhlP+1HEoFTuBOXkJlkVH82AKEG5EmA5phbwX+W?=
 =?us-ascii?Q?QQGy8JB67YZLbdjI4pG6Qv5nJiRB6OI1P3B9NgQnntMQ91hc1EAZ3e0zCGmp?=
 =?us-ascii?Q?79JQ9Emy7SbqudWr53l04pSqvmI6rivePDqyn1h1fh5Oeb2xbEMpKRDLCDLp?=
 =?us-ascii?Q?NDwcbEMsgn7BdAxm66TqEZk6RtvyXd45oIXqZcYROBugpmW8IOZxVWnfXR1f?=
 =?us-ascii?Q?Ct7+tZaq52hpV7hcivVJm/sOTaZGIsKe2i9IKqYP9nszKhBxxKcRBviYjh7S?=
 =?us-ascii?Q?hZMsjA7SwKPrlNIUa474HPqKSeLmhc7WVVW5TL8rymul98+nJQxUAjPU6Ocg?=
 =?us-ascii?Q?lTXbyoIUA42s6+EQ3mKtqSS+t6ccj0HptPqU0ILmJVcGA1aR+n10lw7Cnrpw?=
 =?us-ascii?Q?v5kaDgkDePwc4wao2GRt0QnznnRYWVuNQLpRgAx9JOEYh9+DGcqcNGGts5IM?=
 =?us-ascii?Q?zOVwMd9HvNhQyttdtsAfZvTyURz6yRbE3I6hEC5MCI/3BiLqn6+chOi79c+D?=
 =?us-ascii?Q?kkdHx0fI4xWA5ByRyHysd3KAkEo29kRSj1of2mwz5pnUdXbGWbO9l35i+D66?=
 =?us-ascii?Q?ORCWcnS0+8KiQIVOQmyXnhSC+Urb19tfxtgzxRy0peK1JyaIvj6skTATfr62?=
 =?us-ascii?Q?KbA9N1QfNQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7545d72c-4ef8-4cde-88f7-08df528684e9
X-MS-Exchange-CrossTenant-AuthSource: LY0PR12MB727857.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 04:16:22.2709
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gO/3x0+GRiJY12UiAA6v+4aKKT0QKo+gtX6dxBjq4ZKx1Y0UmBqppcfX785SQhCAKKN5ynCDwHsWzXP5EbfdDA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB5602

Test cxl_hdm_unpack_decoder() without a PCI device or HDM MMIO. Cover
range boundaries and overflow, an all-ones base, zero-size and uncommitted
decoders, and a locked host-only decoder with 12-way interleave.

Run the checks as a KUnit suite rather than during cxl_test module loading,
so a failure does not prevent unrelated CXL mock tests from running. An
uncommitted decoder has no meaningful target type, so do not check it.

Signed-off-by: Srirangan Madhavan <smadhavan@nvidia.com>

---
Changes in v18:
- Rebase onto the KUnit support in the base tree: drop the Kconfig and
  Makefile pieces it now provides, and allow the KUnit module to use the
  cxl_hdm_unpack_decoder() export
---
 drivers/cxl/core/hdm_regs.c          |  2 +-
 drivers/cxl/tests/Makefile           |  3 +
 drivers/cxl/tests/hdm_unpack_kunit.c | 91 ++++++++++++++++++++++++++++
 3 files changed, 95 insertions(+), 1 deletion(-)
 create mode 100644 drivers/cxl/tests/hdm_unpack_kunit.c

diff --git a/drivers/cxl/core/hdm_regs.c b/drivers/cxl/core/hdm_regs.c
index 358e2ba7495d..0c43956c3c86 100644
--- a/drivers/cxl/core/hdm_regs.c
+++ b/drivers/cxl/core/hdm_regs.c
@@ -188,7 +188,7 @@ int cxl_hdm_unpack_decoder(struct cxl_decoder_config *config, int id,
 
 	return 0;
 }
-EXPORT_SYMBOL_FOR_MODULES(cxl_hdm_unpack_decoder, "cxl_core");
+EXPORT_SYMBOL_FOR_MODULES(cxl_hdm_unpack_decoder, "cxl_core,cxl_hdm_unpack_kunit");
 
 int cxl_hdm_read_decoder(struct cxl_decoder_config *config, void __iomem *hdm,
 			 int id, u32 ctrl)
diff --git a/drivers/cxl/tests/Makefile b/drivers/cxl/tests/Makefile
index aa5e4f8e3638..1ade68d8b002 100644
--- a/drivers/cxl/tests/Makefile
+++ b/drivers/cxl/tests/Makefile
@@ -3,3 +3,6 @@ ccflags-y += -I$(srctree)/drivers/cxl
 
 obj-$(CONFIG_CXL_KUNIT_TEST) += cxl_hdm_encoding_kunit.o
 cxl_hdm_encoding_kunit-y := hdm_encoding_kunit.o
+
+obj-$(CONFIG_CXL_KUNIT_TEST) += cxl_hdm_unpack_kunit.o
+cxl_hdm_unpack_kunit-y := hdm_unpack_kunit.o
diff --git a/drivers/cxl/tests/hdm_unpack_kunit.c b/drivers/cxl/tests/hdm_unpack_kunit.c
new file mode 100644
index 000000000000..c1131e145757
--- /dev/null
+++ b/drivers/cxl/tests/hdm_unpack_kunit.c
@@ -0,0 +1,91 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (c) 2026 NVIDIA Corporation & Affiliates */
+#include <kunit/test.h>
+#include <linux/bitfield.h>
+#include <linux/sizes.h>
+
+#include "cxl.h"
+#include "../core/core.h"
+
+static void cxl_hdm_unpack_test(struct kunit *test)
+{
+	static const struct {
+		const char *name;
+		u32 ctrl;
+		u64 base;
+		u64 size;
+		int rc;
+		unsigned long flags;
+		int ways;
+		int granularity;
+		enum cxl_decoder_type target_type;
+	} cases[] = {
+		{ "valid", CXL_HDM_DECODER0_CTRL_COMMITTED,
+		  SZ_1G, SZ_256M, 0, CXL_DECODER_F_ENABLE,
+		  1, 256, CXL_DECODER_DEVMEM },
+		{ "overflow", CXL_HDM_DECODER0_CTRL_COMMITTED,
+		  U64_MAX - 127, 256, -ENXIO },
+		{ "all-ones base", CXL_HDM_DECODER0_CTRL_COMMITTED,
+		  U64_MAX, SZ_256M, -ENXIO },
+		{ "last address", CXL_HDM_DECODER0_CTRL_COMMITTED,
+		  U64_MAX - 255, 256, 0, CXL_DECODER_F_ENABLE,
+		  1, 256, CXL_DECODER_DEVMEM },
+		{ "zero size", CXL_HDM_DECODER0_CTRL_COMMITTED,
+		  SZ_1G, 0, 0, CXL_DECODER_F_ENABLE,
+		  1, 256, CXL_DECODER_DEVMEM },
+		{ "uncommitted stale size", 0,
+		  SZ_1G, SZ_256M, 0, 0, 1, 256 },
+		{ "locked host-only interleave",
+		  CXL_HDM_DECODER0_CTRL_COMMITTED | CXL_HDM_DECODER0_CTRL_LOCK |
+		  CXL_HDM_DECODER0_CTRL_HOSTONLY |
+		  FIELD_PREP_CONST(CXL_HDM_DECODER0_CTRL_IW_MASK, 10) |
+		  FIELD_PREP_CONST(CXL_HDM_DECODER0_CTRL_IG_MASK, 2),
+		  SZ_1G, SZ_256M, 0, CXL_DECODER_F_ENABLE | CXL_DECODER_F_LOCK,
+		  12, SZ_1K, CXL_DECODER_HOSTONLYMEM },
+	};
+
+	for (int i = 0; i < ARRAY_SIZE(cases); i++) {
+		struct cxl_decoder_config config;
+		u64 size;
+		int rc;
+
+		rc = cxl_hdm_unpack_decoder(&config, 3, cases[i].ctrl,
+					    cases[i].base, cases[i].size);
+		KUNIT_EXPECT_EQ_MSG(test, rc, cases[i].rc, "%s", cases[i].name);
+		if (rc || rc != cases[i].rc)
+			continue;
+		size = cases[i].size;
+		if (!(cases[i].flags & CXL_DECODER_F_ENABLE))
+			size = 0;
+		KUNIT_EXPECT_EQ_MSG(test, config.id, 3, "%s", cases[i].name);
+		KUNIT_EXPECT_EQ_MSG(test, config.hpa_range.start, cases[i].base,
+				    "%s", cases[i].name);
+		KUNIT_EXPECT_EQ_MSG(test, range_len(&config.hpa_range), size,
+				    "%s", cases[i].name);
+		KUNIT_EXPECT_EQ_MSG(test, config.flags, cases[i].flags,
+				    "%s", cases[i].name);
+		KUNIT_EXPECT_EQ_MSG(test, config.interleave_ways, cases[i].ways,
+				    "%s", cases[i].name);
+		KUNIT_EXPECT_EQ_MSG(test, config.interleave_granularity,
+				    cases[i].granularity, "%s", cases[i].name);
+		/* An uncommitted decoder has no meaningful target type. */
+		if (cases[i].flags & CXL_DECODER_F_ENABLE)
+			KUNIT_EXPECT_EQ_MSG(test, config.target_type,
+					    cases[i].target_type, "%s", cases[i].name);
+	}
+}
+
+static struct kunit_case cxl_hdm_test_cases[] = {
+	KUNIT_CASE(cxl_hdm_unpack_test),
+	{}
+};
+
+static struct kunit_suite cxl_hdm_test_suite = {
+	.name = "cxl-hdm-unpack",
+	.test_cases = cxl_hdm_test_cases,
+};
+
+kunit_test_suite(cxl_hdm_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests for CXL HDM decoder unpacking");
+MODULE_LICENSE("GPL");
-- 
2.43.0

