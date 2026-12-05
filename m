Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796444119;
	b=XCXJzazP+yvmeK5VBbT+FmIrL75ECISfoAHEIJv/AW3OKJr/VGrl1ORg8AsdGWMRL3w9
	 z9QgQxnSu8qJPM33OYxlMP270lf+ew7pEJAVUhB759mLdsAuEbaDfWNEJlbiyL7G6Jqq6
	 DUnyL4g4UwN+HvQaoHCfcV8/i4JEWkBt4pS4oPaH/+1Z7CP9f7ndcvmhEN/djm2LtqRv0
	 IZJJ40iIO0Vz6Xl4CSOPbDa/MDKcL+E4Jo5myTBmN1fsqT4w6LnWT4RolK4gxJxd+9BA6
	 HIM+rTibg72iZ/1DOl9maaWHWJeBrAtOd6Pa9Ip+5UScuXD3lNtomq1lo2hIabRpBrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444119;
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
	bh=MdJ8O0p2bUTlFoX1pA6gA0iP/4OXIKO8UbxbNiyr9rI=;
	b=c9fiX1Wpq64TZTH19k+sx0KOSjnM6Uc51cUWAJxM96QyIdpYuepemcXM5AUv+ZQp2xkj
	 cyHHaHNHzTU1XdpOm2P18BqhIGlrRUxbp5Eq2lwveUfwL0VUUoMAnWhqiGMV3po2AfFHt
	 zGw2FGKvJhIaCxN10VjXx+HDDAfsG+Q0t0JGueIL2Nyj3ymeOKFUyBJnjp4dof6hTCejM
	 O1e62kdwDFhy7dT5VrBss7T1XJaU0VeJbeao8tC3d+BNXXPXNwx2+3MNNfoyhCbWIw4pk
	 eAteCcM14h4UFcK8raCru8knJBX4AP/6CUmIHfsdvRKxdtB47FWv66hZAkLTwtLehew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Vnln+5i9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.24
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011024.outbound.protection.outlook.com [52.101.52.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2BD2606A322;
	Sat,  5 Dec 2026 04:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2BD2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Vnln+5i9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ass+G5LOpuAWE/WFWEboxnH4I/ym1YvJcnL1h9YmYcL6yKmPoPj+ZbT1Zl181+2uF38PniwndtGMYo5OHLID0Dh0VjRXV9iLzTt8CYlmeR6vInSH7QveHhAWUvLouiZ4cIJRHwN3QArgp6U6L2+9C7o+TLWSVFjkvBc3lKn6OXwDQ2AfdMeUNipc68q6mv01TMTUJ1u/JGnM1tbzRzpKaW38Abg3q2msoXrT1D1/6Ifaa3FT6ISHpk4edkLBF+vdzDkndnQRc9rVcPEB5++Tq8JNbHYS9mRmZcosYszIhnAsGINT4gM0CNaTeuvY73f4XzUO3atpLUctCv7XNjIkLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MdJ8O0p2bUTlFoX1pA6gA0iP/4OXIKO8UbxbNiyr9rI=;
 b=K7tHuxkFUyr86PaSbmU43UPazv5WLHu1do/bkA5u7lY5sq/AixwTzMrEyk01F9oLLWjlAH8eWsbHnGuSLUE5T6t9up7PxK+Dz49a4dsfT/1c7MQphH8q1qfIfw9Tz88XacahjIeCuFnxVmT6W/60mA6RXmgUZy65gR38xqEyiuldMTe/f0HIi++EZ6FiPLRChkdz/+Gdspidmqc02I3r9NfrYLWShqZCdvYfqg0i7t46eyJ5AEcKe7TeArtiJfPgPNqe+Fz/bAdU7EQZSa1uVetXAMTTGSZn1lCjh/4ukwmctfs5DGcLQElhXXb/r3H12dZCPg3VVF5f/rubl0iMhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MdJ8O0p2bUTlFoX1pA6gA0iP/4OXIKO8UbxbNiyr9rI=;
 b=Vnln+5i9DQQ9oz4/IX6wDlzJW4BejdgVb4MqYjYPKM0QHoxJBdXyEwP7Nju9QxsgLpO+nZ1Z/G5uneTwxN1UX2Y61fdyxOhl9UOgPBgdgPkdohjHeqIhzKVEeaPi6cNGCMK903gMi62yQq4hDZ7cQkyu00pEIYu/rS9HLuFL4ctfJIo5pzRvKMNYzTtE+kw+Xgr0TOUTUfaZoXZUUcShYFKhQKmL62sl8+Pj1b0hMbKIE/KF6xwZOou8nA89E2X+8wRLAxjOy1tZ6fWE89nVARXsU/5isX8vZnd1XrPOqHTEF+Xv5ZHKkASNiQsQAUoM5KQjI0EJCpSsews2Jjdynw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DSVPR12MB827618.namprd12.prod.outlook.com (2603:10b6:8:3e5::24)
 by CY8PR12MB7489.namprd12.prod.outlook.com (2603:10b6:930:90::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 04:15:13 +0000
Received: from DSVPR12MB827618.namprd12.prod.outlook.com
 ([fe80::c673:6b00:5b48:b56f]) by DSVPR12MB827618.namprd12.prod.outlook.com
 ([fe80::c673:6b00:5b48:b56f%5]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 04:15:13 +0000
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
Subject: [PATCH v18 03/19] cxl: Move decoder declarations to shared header
Date: Sat,  5 Dec 2026 04:14:37 +0000
Message-ID: <20261205041453.3946529-4-smadhavan@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205041453.3946529-1-smadhavan@nvidia.com>
References: <20261205041453.3946529-1-smadhavan@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0152.namprd03.prod.outlook.com
 (2603:10b6:a03:338::7) To LY0PR12MB727857.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 7f9f3be2-b2fb-4323-8ba1-08df52865c0a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|22082099003|18002099003|6133799003|921020|56012099006|11063799006|261009223027099003|10067099003|261102123227099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	8ve3+NIgJs/8HRYvVcWM7Yj6I3cYFuRVXLBZi529pZfahWG/erZxvPoghGIGXwjp37K/REcaxHtBx93FRoCobFve1Agre5C7GDgAE4zed0hk8Wld7xl86O0i2gNvQeYhc9d/3HKusWlaKphZUThv0rSqZ3RydGI9P5JM9XDCrYRw2EYzjpdh/kxXaxhxLrS7UffK7nAYo+Z2a9StoEPOfjwkJEmAfFFublYesQ2bMKdiwcUkG3fcpkPF8b1mNh5v6KAnU/J8zf6GfUPJhQVf4niJeqGtrPP9zDCApUXtwDESK7ZIyYHMEfNKX9Wnfuq4cLZU0ICcf7aX1tGu7a6LRv0BtDVYYhgFzrudbirELXAYpN4AS+fBpSmZ/Ko5Bhd/Uwe5WdT9HBcenqKDeLq7ErLCfohL7JjBuK5OMI9heV9w0JAQcW6Y4uRy6bqlocPGlhRPphouyOmv0CDHHu+WuEgSiCAx6/DkvbUPyp/UEjYGarFjFQjVx8YPuAstcgIuDznT9zUbbKLJBHIl18NDZqx7j1ZhTfB0Ld9KTENO8L9k2mCc98Q35xkobmgD9Qj7P7dN5ZKrrMQ/LNvID1lQ9BWtbqopBzqo1DHa8xo3XetKH2dUctTolKiNhUWHvZsrF30ZPzBvXEeyI8gOnj/U5BCutrbWtN5bSQddiwueFleaq8t9JB0DVjqWOhzcHPjymJdhdNYalCtSqQjZkRB6tQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSVPR12MB827618.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(22082099003)(18002099003)(6133799003)(921020)(56012099006)(11063799006)(261009223027099003)(10067099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?VFqTrvHt01Yr8HkIWggQHiiyS4ItIZszl5VCHL4ICZvg6T+0xrGszDMt/1hf?=
 =?us-ascii?Q?Owi+Xi44f2e5JRIkH3itwxidaT2C9RcfE9wlYIHf56IX7S+iN9DaT11iIuPe?=
 =?us-ascii?Q?Nruou+52CBGBVjGqko6Rb3xtdo5Mu8Lk5syxJUljS8lgs+I86QNnCW4yFGOU?=
 =?us-ascii?Q?ybz+2AguhavKE1RpDDJZUFSCE3hxoNXFh/dA4pEgu6aMxnKCHmgDq9F5ry1X?=
 =?us-ascii?Q?TOUxX1XubzlXgb3qBvHlNtSXdMRgD2n+MtpI/MBqvp5Gc5xfHQJMwhqlUadK?=
 =?us-ascii?Q?7a8xdvHmpTvKfy5Tlxwyg7aXICTVfAmyPq8ahIQ8coUAzgxuyD9TXPrCnPUL?=
 =?us-ascii?Q?wzbjjMu5IYO92XemYtalawKv4AGXdJ3KTmZgR2wiyiJqekkPymCN3++cjiZR?=
 =?us-ascii?Q?3vAu/bhXUJhQE8WhDPU+9TZ5scisqJZM5Way6HPFkaoubEcoaSFRi4xuHnU7?=
 =?us-ascii?Q?wr+qH7/FW9Sw4jB1kLFJP0My2WF4r8Mt6I9CVoMlYEGy6YSs8Gk15Q9P9lZq?=
 =?us-ascii?Q?gM3miGw3YrdeWfHcpMA+XQNicQXtL145Gj9DZPw7cS0htqnArUAtcTre9jhy?=
 =?us-ascii?Q?pZFGzeugZde3wmNMAVF8ivbNVwUVcBPh5RGBjNRQqOugQ5c89PSAUFdQP78g?=
 =?us-ascii?Q?8ZmPTaX7uj6eMJQlgYJHDRmvohn0PXt2C0MnvoguV9mNcqnaPXrNBr0iEXu8?=
 =?us-ascii?Q?JRpLxZzYia0/4fn2X3sunpjXrD73ISgOd/sYS/xpVyFqUUGieEWO8BZG8PHQ?=
 =?us-ascii?Q?0ED/RdoCB/+YGoQOETpoJmplE2nFAjlpY13Z4SB4uFU3CICfv5AEmoypd39w?=
 =?us-ascii?Q?cBT2zvxZkVsqljerSPyrfr/cWUdYbmdgUEmcusWWhwayAroK6vcJoWXCTccF?=
 =?us-ascii?Q?tH8z47kTWCakAZqLvC8sZMLglvwQB3cVLjs3kfEZcApH5LvWXckGHt1uKGZO?=
 =?us-ascii?Q?hIyKcZT0cAtHFxCkAbIrb2UMLVmysopUWQ5iiM7WyseH3lMQAIsEpFW+sEj3?=
 =?us-ascii?Q?dGVu51MzqNksNco/5rFvNsECFD+j3Wq2cI1YR9PA2sPKzY7AYyMu5EDUZJ50?=
 =?us-ascii?Q?3W+hCGzIz7du0JPwYo+ca6aOLPCHkrTcqfKA1yi/qZ5Or+B6IMg/CD29D1zf?=
 =?us-ascii?Q?gJvIczBBAdrAvLLZN78z0kZcQYaOBkgFdeLncjqq5SdmcjkLqyllZtWzp2IS?=
 =?us-ascii?Q?rzz961Coln0KUbWtRaJ3xZ/MXGfhvSoSilRES0Wpn2ErnsrFeALjjYKvgEJ1?=
 =?us-ascii?Q?mEZe/orwxpj093n297KHnFKQmBQzTfZhIIjpTfwTcPNuBJpVXDk7ZirPE4g1?=
 =?us-ascii?Q?RX1n6txRLE2kQH4RQ7W9j0a6LHkaDEBaCsDtBLk9BwuJi6dWX5CM39PxD2Ke?=
 =?us-ascii?Q?xuoazc1nxzhdkFSiCJF/KobU2bmJ13FL7VPuz/LlKjCvjQ3OCnfv+/8e5vGU?=
 =?us-ascii?Q?pPb+2zBSIPL/NmsimtBLgBzdZZzTYEkmBFrQvnf0fz/6GzjZglHB8XFaX1ii?=
 =?us-ascii?Q?WpHam3Gk5Z2MIMJh9bQkkjRBptBsUCZjRmU0exiqGNGiVxdgHmjzMMUmAor8?=
 =?us-ascii?Q?PjYv/51EDBEhRGCsA+kMnFV1p1swQEZG/Yg2z5GNKOlB/BF8eXrZBv+MczvX?=
 =?us-ascii?Q?fK7uPsApfbKN80+IWwY8N2iZ+vlHjhdl4Rp/dFi4S3mudx7gDQ/4jmTPtTwx?=
 =?us-ascii?Q?T87atYVpMPz/M2r6B2H11WbZFDBa4w4sKJKuaFiDelbQy+261xtYoFhLWY8l?=
 =?us-ascii?Q?whySUzOD4A=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f9f3be2-b2fb-4323-8ba1-08df52865c0a
X-MS-Exchange-CrossTenant-AuthSource: LY0PR12MB727857.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 04:15:13.7197
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qwyjRznnSmWPWmYyhHArctry3uInoDSshpdBYkuNPhTuQxhupSRMmGtebq2DpmRiXHcNSnnf3nVUIRdhvyOn0A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7489

Move the common decoder declarations to include/cxl/cxl.h for use by
shared decoder settings. Preserve their layout and documentation.

Signed-off-by: Srirangan Madhavan <smadhavan@nvidia.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Dave Jiang <dave.jiang@intel.com>
Reviewed-by: Richard Cheng <icheng@nvidia.com>
Reviewed-by: Li Ming <ming.li@zohomail.com>
---
 drivers/cxl/cxl.h | 38 --------------------------------------
 include/cxl/cxl.h | 42 +++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 41 insertions(+), 39 deletions(-)

diff --git a/drivers/cxl/cxl.h b/drivers/cxl/cxl.h
index 0a5ab3a00001..648b4a849ab4 100644
--- a/drivers/cxl/cxl.h
+++ b/drivers/cxl/cxl.h
@@ -270,46 +270,8 @@ int cxl_dport_map_rcd_linkcap(struct pci_dev *pdev, struct cxl_dport *dport);
 #define CXL_DECODER_F_NORMALIZED_ADDRESSING BIT(6)
 #define CXL_DECODER_F_RESET_MASK (CXL_DECODER_F_ENABLE | CXL_DECODER_F_LOCK)
 
-enum cxl_decoder_type {
-	CXL_DECODER_DEVMEM = 2,
-	CXL_DECODER_HOSTONLYMEM = 3,
-};
-
-/* 16 is the largest interleave a decoder can express (CXL 4.0 8.2.4.20.7). */
-#define CXL_DECODER_MAX_INTERLEAVE 16
-
 #define CXL_QOS_CLASS_INVALID -1
 
-/**
- * struct cxl_decoder - Common CXL HDM Decoder Attributes
- * @dev: this decoder's device
- * @id: kernel device name id
- * @hpa_range: Host physical address range mapped by this decoder
- * @interleave_ways: number of cxl_dports in this decode
- * @interleave_granularity: data stride per dport
- * @target_type: accelerator vs expander (type2 vs type3) selector
- * @region: currently assigned region for this decoder
- * @flags: memory type capabilities and locking
- * @target_map: cached copy of hardware port-id list, available at init
- *              before all @dport objects have been instantiated. While
- *              dport id is 8bit, CFMWS interleave targets are 32bits.
- * @commit: device/decoder-type specific callback to commit settings to hw
- * @reset: device/decoder-type specific callback to reset hw settings
-*/
-struct cxl_decoder {
-	struct device dev;
-	int id;
-	struct range hpa_range;
-	int interleave_ways;
-	int interleave_granularity;
-	enum cxl_decoder_type target_type;
-	struct cxl_region *region;
-	unsigned long flags;
-	u32 target_map[CXL_DECODER_MAX_INTERLEAVE];
-	int (*commit)(struct cxl_decoder *cxld);
-	void (*reset)(struct cxl_decoder *cxld);
-};
-
 /*
  * Track whether this decoder is free for userspace provisioning, reserved for
  * region autodiscovery, whether it is started connecting (awaiting other
diff --git a/include/cxl/cxl.h b/include/cxl/cxl.h
index 1c04a7823f64..9b4003770aa2 100644
--- a/include/cxl/cxl.h
+++ b/include/cxl/cxl.h
@@ -5,8 +5,10 @@
 #ifndef __CXL_CXL_H__
 #define __CXL_CXL_H__
 
+#include <linux/device.h>
 #include <linux/node.h>
 #include <linux/ioport.h>
+#include <linux/range.h>
 #include <cxl/mailbox.h>
 
 /**
@@ -23,7 +25,45 @@ enum cxl_devtype {
 	CXL_DEVTYPE_CLASSMEM,
 };
 
-struct device;
+struct cxl_region;
+
+enum cxl_decoder_type {
+	CXL_DECODER_DEVMEM = 2,
+	CXL_DECODER_HOSTONLYMEM = 3,
+};
+
+/* 16 is the largest interleave a decoder can express (CXL 4.0 8.2.4.20.7). */
+#define CXL_DECODER_MAX_INTERLEAVE 16
+
+/**
+ * struct cxl_decoder - Common CXL HDM Decoder Attributes
+ * @dev: this decoder's device
+ * @id: kernel device name id
+ * @hpa_range: Host physical address range mapped by this decoder
+ * @interleave_ways: number of cxl_dports in this decode
+ * @interleave_granularity: data stride per dport
+ * @target_type: accelerator vs expander (type2 vs type3) selector
+ * @region: currently assigned region for this decoder
+ * @flags: memory type capabilities and locking
+ * @target_map: cached copy of hardware port-id list, available at init
+ *              before all @dport objects have been instantiated. While
+ *              dport id is 8bit, CFMWS interleave targets are 32bits.
+ * @commit: device/decoder-type specific callback to commit settings to hw
+ * @reset: device/decoder-type specific callback to reset hw settings
+*/
+struct cxl_decoder {
+	struct device dev;
+	int id;
+	struct range hpa_range;
+	int interleave_ways;
+	int interleave_granularity;
+	enum cxl_decoder_type target_type;
+	struct cxl_region *region;
+	unsigned long flags;
+	u32 target_map[CXL_DECODER_MAX_INTERLEAVE];
+	int (*commit)(struct cxl_decoder *cxld);
+	void (*reset)(struct cxl_decoder *cxld);
+};
 
 /*
  * Using struct_group() allows for per register-block-type helper routines,
-- 
2.43.0

