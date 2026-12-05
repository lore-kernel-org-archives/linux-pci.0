Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796444109;
	b=GJGB/Ks+63Ysoj5fuELMjsuC5eiQFVJx5V9h6Z6UfyDS6fH9hAFWMEHx+PCQoonppblq
	 z6EzYaeR1/ouG9YKg53SSCDgg9HA2Tt2d5HgWzl2u72oq9vEN1WIZeFbB9i8rN1QeqbVh
	 OP/OalL7wOy3lZTct1ZoyyuH25+JZtRyG1JCNbehF/RxGfu1lF+RAnKjwmxoXo7keD397
	 AxEoqqzPyPkDTu/D44tnHHV8Tk95GZXBl5pvtqzX0UwBhdfGi8mEn8RJ7IxdEck5KjKIA
	 djTR7neKVkSdXFdQyzD2bMhD0s67vJVZarz+QrAW8bDJLtdEl9x0JIHeocM3OmReNIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444109;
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
	bh=O3agby/RoX81cengW8DDVG02XwieA8vdaj0Z5CLEO/g=;
	b=dhYWIu97wLDYjq7rNNGX9hSUMSprJWvLNhkvzzpbRYgvM0f6ggG4twW3A2R0cdjsBqyy
	 KlY8zS1F6PHLbW/8EX5rnBXqdNcWdLSsB8RYZc8bcFz/sXOY1LWct3OlAzFdva8Ow8Jig
	 3/P4h4o+3aGpbEuJbI7ubTH8PezdXskWFZnFglsN+nQNgKj9L5iTwpq7mJuxcvoXGyzml
	 re8ckxf20fbRZuO6qJ+2CwNDYide8rX5A8o3siNag0VJIgBclx5jvCfq4bGcBo/1yGCT0
	 ridWT6P7la4a6wd/r27CYN10hSIKR+QWhFC8UEG06DyebaIhHSXIn2DVBM6kmfHNWOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Hs4g4QT0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.26
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010026.outbound.protection.outlook.com [52.101.61.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FFD606A337;
	Sat,  5 Dec 2026 04:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50FFD606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Hs4g4QT0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y3K+bWL5VxWooxVI+S7ggxwDKZ9F8YO+2UC1GgOB0nhfvZ3zY+Aabr50xI/IRq1Y+qj0ZNuFVB5Xk1M/DGH5O9BgIXtJ8If0PfBn94IJLV6QE2NynWMqB6dgnDhJR6qlw72L0HkhOcixvwB8gfNDS303E7fNmwfAQaCacYrP7Uws6G8hewOKyfnpUkjilsw1HT/shy0yLvd1Uo9Om2PDraU6wc0J0AmN2rIE3Us6+/UYImiFFqvoMfuvfDYQ9Lpa8iBebZKZCZ/68PXp1ObxlgScM+ZLxjdZ0mubR9Tmz5TOR065Dmnd1TBr77+LGPYA1/ObEm4mHLAr8RA7hTw1LQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O3agby/RoX81cengW8DDVG02XwieA8vdaj0Z5CLEO/g=;
 b=E4xgwpr8Ybmr4vg02wsTv9LOD5S5rhvGbjS1DGDGXXSoIWe36Vuz9dE42t9miR3yzKyAi647F/bml9kewUhbgt+C95iAQee5SXFVJhYwmyU6h34qWMZxMrCYR7RQOGYE2GTu1tpjnW9zpoD40JqsRkTZ8PYJy2IhW2duMsjQM9qoJU1bq6/99CXEdfvc7GunrEuqpsuf0PVaExtPc+Dgs2wLDn3me1mR7AXpDjQZm4fdMYyteRElYkvj8ARCq0zyelfLnNuTSo4+ojx7K4AIR/RHhigj/7/tgFhjYurfRJk+uUNtXBPZdNIghXTSYoqmJ+ibQP6wsrUMrm2W2Zemjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O3agby/RoX81cengW8DDVG02XwieA8vdaj0Z5CLEO/g=;
 b=Hs4g4QT06512NmlXaT02UPzLFG5qFqryVdIC671J7QsMLYtnN+N04RxYlqKMJaFqVzSRaABIyv1Ze68tlW+OK8Z4d1bsF1ZVyO7hq5bGOge5PeBW5gPoJrZ8J9/7Oo4cgAJpYOyUxQnZ0s1FML3oEz8ClmcMn8bCZ1MyH4MSuPhsE0Rn1PleXlN9opI4J0cgTfqHyky6UUZQp8Y6LJ4ediCIU7923xhU3dwdLDmGQwPSsEZjXRs3RpLu//dsKvIqIT8EudtCycXQdAjdPLPGntyM61VE4A3MTDol1wtpYyQTDOEVHuCjxu9ujCTtRJG9znzLYJQe9QGHAggxqVzV0A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DSVPR12MB827618.namprd12.prod.outlook.com (2603:10b6:8:3e5::24)
 by CY8PR12MB7489.namprd12.prod.outlook.com (2603:10b6:930:90::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 04:15:04 +0000
Received: from DSVPR12MB827618.namprd12.prod.outlook.com
 ([fe80::c673:6b00:5b48:b56f]) by DSVPR12MB827618.namprd12.prod.outlook.com
 ([fe80::c673:6b00:5b48:b56f%5]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 04:15:04 +0000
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
	Srirangan Madhavan <smadhavan@nvidia.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH v18 01/19] cxl: Clarify decoder interleave limit
Date: Sat,  5 Dec 2026 04:14:35 +0000
Message-ID: <20261205041453.3946529-2-smadhavan@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205041453.3946529-1-smadhavan@nvidia.com>
References: <20261205041453.3946529-1-smadhavan@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR05CA0135.namprd05.prod.outlook.com
 (2603:10b6:a03:33d::20) To LY0PR12MB727857.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DSVPR12MB827618:EE_|CY8PR12MB7489:EE_
X-MS-Office365-Filtering-Correlation-Id: d68854e0-4f9f-4455-06e2-08df5286569c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|22082099003|18002099003|921020|56012099006|11063799006|261009223027099003|10067099003|261102123227099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	7QdqYEaKksPRK/3ismFS6HSls4jO1Rdn//QWTbejDb3KL+WeEGq7m2sUV2Hk431txM/iEcqEaKPIZ7jpHxORdykQugGcWhOvhvQBDpBoVbU3lFjcC9hWYnVMk7ix6U2cc3yGZ2quiNxhULBdnmzcsb7+slbzGatp8fbGk9aRgoljxA7l9fbvedpX/5ELFpCXD9Kj/gXONyUk2O77oizGJcAyh7rbqC7crBnLeuGZ2WnvhczByv/vNehc39nMcra5ZWjVDcprGV1nL1CUYsH5/u6tWAYkzohUYutlrnKMQKpAbo3Z9VnCcTp1JAYKA5zJnwwESYuhy2RqEBO1YBxM6zavs/6hlp4iy4N/w7mRjZywY+hsyPngPAMmzjUvp6Wg5R3gJWw9KvKPWddi50U71MabGwG3m1IOjSDYtzyPPZaQPCGYzNoSQueIIKFNk3hPFItLDxoqDr/IJuqRZGMg3VZ8Q7yOPo+Qgcs6DbAOSbdCQpY7dxTHM0xSt5m5AD4zvp/Jzig2TdJkPe97YCaEnfg1qVwXwU+236Agzx7U02QYM4CbRzGxOdO0OnpTuxuorDABdDTxsvD4WMRCor2C1vxcJA5Kg4Ttn5LSKgZSQiU+CC4UcRE8/ui8MDSimC6+4urIYZ6Gg0E20zaIgGruv1LZcYLFUifRq1XPlvVGB13ok+ZJCMe6QKuvfAHinPjTe4KUDw+bY+tCHCk1uVQn9Q==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSVPR12MB827618.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(22082099003)(18002099003)(921020)(56012099006)(11063799006)(261009223027099003)(10067099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?2P8BB1YA/+QBAG1atyYlieJjtYdxrJirYaXN7MsYYJ4i20goQ8mEMMKOhE5b?=
 =?us-ascii?Q?ZbND001FYHrjUnji4k99l4aswP28V6WdiQqNdujdr/GPsVt/Ukr72OgqGjqm?=
 =?us-ascii?Q?0zcPEtsf5PxklaFXiawOYwgIrVUGJsp3ddfZATfsCTWcD/kgawHQ8R24ObIT?=
 =?us-ascii?Q?de4rFo5fCl1WjoLzK+fNMcG5316ysngj6Tf4TVLsSe+Cy62Zt3Gkr6lvhwyY?=
 =?us-ascii?Q?Sfoa8TaBeNT5d+UXX69JLIeGwgPacrmj8+UiuxK6wM4kskIBY+dZD4pM85kt?=
 =?us-ascii?Q?mfEWQ6N7Yc1/UB130ZTl7Otzsl1CLcsE2IqJCil7Z7fTTYpJyqGEZwzC7VIX?=
 =?us-ascii?Q?2IL7vPaTnhojD9IoOZDQoBqqbBR8V4pvIX4Qo0/p7KGVkx2d7x2ASOTdTwLB?=
 =?us-ascii?Q?5SHieZiP1srCq2I8TpaBbK72LhLW7Q+mt/wgQ3CiZ9jLma8j6j1xkTknmrT7?=
 =?us-ascii?Q?AjXcKOJ4+0EYZJTZ2gLGChBvKq8W9n6UZaInnrtxjzSMfy91953eAb9sx9Wj?=
 =?us-ascii?Q?+aSKoyQ2+yO4XlfOE9CSlcC9I1iaU66gJLxWOhC0bhNba09WvDQkWpCDjA9+?=
 =?us-ascii?Q?5V7TUTr/3y5yfhtuw4nxG8TzKEz63MV+usR6MmZL1N2LatxlYs9elEiwyyhm?=
 =?us-ascii?Q?GRhyp3vT44npbIjI3ZwC2T+v6uV7iXxibyYJN+CAzqgZ8nIFAu8ro/zm8szm?=
 =?us-ascii?Q?KYGQKBjR0i9TQWDFEqHNDxP0ijWyVzODspHshBfH1zRjQoeA4PzNcP7Ywsv6?=
 =?us-ascii?Q?tP1NwFbpGHUFYO4xML++UtfYxVpi/cZb3aTp/hOYD0AqovakLylAZeaHaXtz?=
 =?us-ascii?Q?7dNdnsZrqdA/AV4O16wmeHuVgqlkG3zUaPCibhG0i7kXWkS1M2IxVwd9yLjj?=
 =?us-ascii?Q?N7KP716915CNIwP8PvJMRV7l7LC7mT1L30Pli+kxTjdz53lgzeoHQixr7x9c?=
 =?us-ascii?Q?Hi3DpJJnemaH/hK7rCZlEtqPuHcafqVyn3BUcv5z77sb72yyoIyo6CWBE2ki?=
 =?us-ascii?Q?dqo5y0WlrUV9GXUrlfSNwfEn0DnLCjxoXkYTmIYIemV4ofPGpOXu/fCMIGdY?=
 =?us-ascii?Q?4eFlZeA+m6itDUNQfY/SrBPAmh76X62nkqSf3NPEQJVK4xxzQAd3JzRUiDGd?=
 =?us-ascii?Q?isz9y9/pd1OAcmNI61/SalKA/XCXl7ejExRdO3CeEMOk+1J+4e+HhspIlD2l?=
 =?us-ascii?Q?aqtHnoYIEEEBIyahLCFkrsUDXhJhARKMP0U14oSqR1blZ1q+Nvm5pgBoPKm5?=
 =?us-ascii?Q?fs/OVHJzWC8LakDJAGPEqqCkNIc9+gI+ueXYH4i7jSZsKaTRXRn4luxbtvFx?=
 =?us-ascii?Q?sPb2Z3io2rlCb93/JupRQwONYjmTsuwK0a+e0mihvFsITSPs1s4yLRwxVd66?=
 =?us-ascii?Q?9wXLhLn1uNDoU5tV8DBfbzzATPXiFCko1rBlsNi7wdInAxQOldl75furQBsk?=
 =?us-ascii?Q?MpDKxLm12NbjMpXL+iHghrBM3a3jBw6hpjF++AAP5RU5Zj4wvVP139DNFFqe?=
 =?us-ascii?Q?TWWo/tAoA1ebcMjrIrmRZPCPvtvjWOpPIq/clYdrrIaicaMQul9bvClWvST+?=
 =?us-ascii?Q?nbo0kgH8eFpUfBeEEkgxj3s5FAmamWegG4S9W27raglKx6FB/Am6QjHQbpVJ?=
 =?us-ascii?Q?G9xegHlEcVsNsQ6qC6KNQdMO60EAYV20YKuy+6vbObWSCzbD73UJk+LMULGr?=
 =?us-ascii?Q?fcCe7giuGROvhKNVwia9tpjyt92ZP67LFeZ+iowLxqMyEAA4/cbxAyLQ489l?=
 =?us-ascii?Q?0+aylLlZ1A=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d68854e0-4f9f-4455-06e2-08df5286569c
X-MS-Exchange-CrossTenant-AuthSource: LY0PR12MB727857.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 04:15:04.6077
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PKY5v8CSphKTdhPUQPcVjHmZiiVRntyP+tz6xjwnHG3rYDONZVNPZKn7L3Gxpk+g/a4/UzamiL1CyAec6MbP1Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7489

CXL 2.0 added 16-way memory interleaving, making the comment that the
specification supports only 8-way interleaving stale. Explain that 16 is
the largest interleave a decoder can express, without changing the limit.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Link: https://lore.kernel.org/linux-cxl/20260912003057.3db9335c@jic23-hlaptop/
Signed-off-by: Srirangan Madhavan <smadhavan@nvidia.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Dave Jiang <dave.jiang@intel.com>
Reviewed-by: Richard Cheng <icheng@nvidia.com>
Reviewed-by: Li Ming <ming.li@zohomail.com>
---
 drivers/cxl/cxl.h | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/cxl/cxl.h b/drivers/cxl/cxl.h
index baa6df2d362a..0a5ab3a00001 100644
--- a/drivers/cxl/cxl.h
+++ b/drivers/cxl/cxl.h
@@ -275,10 +275,7 @@ enum cxl_decoder_type {
 	CXL_DECODER_HOSTONLYMEM = 3,
 };
 
-/*
- * Current specification goes up to 8, double that seems a reasonable
- * software max for the foreseeable future
- */
+/* 16 is the largest interleave a decoder can express (CXL 4.0 8.2.4.20.7). */
 #define CXL_DECODER_MAX_INTERLEAVE 16
 
 #define CXL_QOS_CLASS_INVALID -1
-- 
2.43.0

