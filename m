Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796444137;
	b=kEUSl+EopjFw8hM6/g7xslrOhWnMub7NQ31jSZ9311AJpLcdUdq/5bgNmnWliXifUQag
	 yvTPoVrKlYXNLr+hZGkyJnqxgTJiqwOX3FuXPNZdykzKpKi6QfOcTXHif99QNmMCOB/cj
	 mrss20QQSgunuCVMlmRfpzmp8RDeU1aqTJGhRtYV+C88yWwrHXT/q2uKgueQDj8LOY1wB
	 l/0m1A0tFDu1q7irchZz1Sv87KehM4XCwpa8ZjkbttySuZaiesslBLfOmz45gHuAPWnCM
	 5c+zy6nVa3bn9+OMR9yoG7WvL7qgaFcSV+4dTFr4NIkrcjGU2FQlZlhtJDk4vnGP0ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444137;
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
	bh=5PVICe8WxMvtxwU1Zj/jWCd8MJi4t6Z3zdNHxsePW3E=;
	b=4a55jX2OD3Ol96cPXOSf8p1ukyl/rLnmFSfAYQTSWTdfMxMmRF5VeD1HCyYoaPTjJR0L
	 znJW9jpcqxg8JH+F4OIFkOxOJzpTpLa4ovm3D/WTMXKimL8DfN9BKElso07OnCK83jxen
	 NgaWi0gT+Yqy9YhZtsgxxEcp96yII1XpNdpvCA9fqbBQ2D+1ximhswwnUo0w1iNahjGev
	 VXVPEc/MjdVCsdk/J/2n9HD3yEfkyCBr6ha9udzNQUBT9lwHLuO/Hq4zhJ65I2wECVlFm
	 ZNfK+jdKnltsleWuEjtj53e1UJR2BLwjOb7N1qS9u4u5Hm99O14eGalcA4U0bmkNGeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=P45Npn4+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.61
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013061.outbound.protection.outlook.com [40.93.201.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B08C8606A336;
	Sat,  5 Dec 2026 04:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B08C8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=P45Npn4+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JAkwLK3yv4AdYPLQdkVWR2xIYLOHw9ws0hRcVGOMmyomDR+rMBxpIhAL7Ez/+3AUgvh+t2EzPoQt4Ws2rEQncZt3toMF/D3zx7lYXt69GZMUIpMO4hEcxBPNuEzE8NrJyCM59g3yuocA8KtVCDRscDngMA+lCBCwGli/J8kerLcbKHh/xjSOFCqMrhDh1XDCx8M7/Y/leRqpJSq6vDd5PQMUYg+AC9cvzZVa8sLs063WGalpT9HNqxuO3VRE0dR/pIsWsQvWMcetyJdhUxsgtjuPpkWFUDRAQuzFdzoo1BMvgT5AOdWk0byUKKw8kIrHqQyJ1RmtC77ktXusNrda/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5PVICe8WxMvtxwU1Zj/jWCd8MJi4t6Z3zdNHxsePW3E=;
 b=nLCwdOU9k8SX58RIl0n6svu07I88HzRujRb+zZWPlb5CFeQOPSf4gr/ao9hpfu8K9xejf59MEwTuBZYYhWQoUqBXboXMSkZkqIJu66Z8ZpOUrBDujPzLwTmptrI/y9jSwvXbt+tMaMXWwoBDSJhBppwrYyC2oWHz/jEh7ijh6c3GofzE3lm635ClWPzAxQNZaRaAFOk95soNL3TkzNiUIFZl6dZz9GDq8+OQtBLBWvJ8Iu9+tQBZgQaGFDLaSihWfUadNhey6sMA5FT68XM0V8X6lWu8z4fbfkT4nU9aW6hWKqJnuwqe2fdlFae1fy2q9bHFRzFojOlRFHu7WqA2Tw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5PVICe8WxMvtxwU1Zj/jWCd8MJi4t6Z3zdNHxsePW3E=;
 b=P45Npn4++dPu1axlxQg0zIVOpehlm7sXrOBXXo1+AY6bRuaAFL23Re9+eiknPut4V84eGk1UJ8GeIi/3d7ruaz5BcnRQ1QxEEhwDpug5SRHOQuvTkUUIHVdR4xUxm8V7PNcBwG3xNe/JYkVmxCH68jxYmTzpxOK4JA8c5K+QQ610zZOhezHAptzE5ESPdbt4ZO+1Cyu0oqm3cdJ4tz2FclhiSl7wDMCKPLptp7L9hMDSOjXtMPrP/oO5+7C1o35M8xbA8ZgnzA5fcOzjqiEXOAij62rpk5VS7ih/Z+QmXn/CbwEa2M1YEKkVjczKjg/qD6hUqRcOU8ucLBuXcuhlVw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DSVPR12MB827618.namprd12.prod.outlook.com (2603:10b6:8:3e5::24)
 by MW4PR12MB5602.namprd12.prod.outlook.com (2603:10b6:303:169::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Sat, 5 Dec
 2026 04:15:32 +0000
Received: from DSVPR12MB827618.namprd12.prod.outlook.com
 ([fe80::c673:6b00:5b48:b56f]) by DSVPR12MB827618.namprd12.prod.outlook.com
 ([fe80::c673:6b00:5b48:b56f%5]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 04:15:31 +0000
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
Subject: [PATCH v18 07/19] cxl: Share HDM decoder register unpacking
Date: Sat,  5 Dec 2026 04:14:41 +0000
Message-ID: <20261205041453.3946529-8-smadhavan@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205041453.3946529-1-smadhavan@nvidia.com>
References: <20261205041453.3946529-1-smadhavan@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0P220CA0022.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:41b::33) To DSVPR12MB827618.namprd12.prod.outlook.com
 (2603:10b6:8:3e5::24)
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
X-MS-Office365-Filtering-Correlation-Id: a852f236-3fe6-4c67-d121-08df528666f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|921020|260925021911599003|10067099003|260925022911599003|11063799006|261022105027099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261102130727099003|261009223027099003|260925021311599003|261026121527099003|261022075727099003|261026140227099003|261028144727099003|18002099003|6133799003|22082099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	Ei8ku42L9GMl7sHpMdchhRRW+arAVe35top1NH+ILYkckwYdyDObe4DFR3431dJNG7WKt9kP6bzCRTvYRJv1Fxxd4feDEQHfZfH04yQVS7v2gYoFW6GT+iVRlyRGrq9PtvYuScAYzJC8XI3NEoL6kZ+0EGVd2F0zi3+klWc4pL1aySUjYpvgWYb31sRRjiFy1VcJejAB6hcrBii91V9ucAvdL8mwTVwepejmUU4d/DdN0GoVsp6p8yhCU3JB7dXDWYPwqsPFXlh2H7/QgKOE5QxsFCfOVmhlQl8z3Cob9WgOjyLnDQ34tYYSxmN/OXlKoHsdin11gAqLCA0Xza735Af9dKpB8xitt3OMpVPDgnPflih0My8F1scSk3EzUPltSk9VEZx1kt54uP/xAAG4VHLdjLAyV0fwc7J5dXJIzDW6Xy5u8pKQCbtORr0dnpXd4mLwf2yoHHalL1gaHUvKP4CCkid2J+rV2L9HqAS6G+I8oFK2tAW2ept/49OlpZdgqn9JB1gabA2pqUjZc25c6vVJMEDIYzOWdYtozSaBzdNkSj9ZzSHqWiRqXNAT9HYUolNhPGJhjdUvqV/6bW1h/YutqMdp7w61rb88yR4yYcVGrRWtC6MJA+KsYxQtGqhjVyrZ33xIQC/yZwAAkEga84tXbODwvVbtwJSo2IrZIKTF0XqGwSuIeT3q/X0RAAVTpBN0u81hgH6dsNu5a7sq6w==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSVPR12MB827618.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(921020)(260925021911599003)(10067099003)(260925022911599003)(11063799006)(261022105027099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261102130727099003)(261009223027099003)(260925021311599003)(261026121527099003)(261022075727099003)(261026140227099003)(261028144727099003)(18002099003)(6133799003)(22082099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?MM8hasCzKrWUY8HoUjg9/rsoQhvfb6IdM8sPXLEexs8F2yuulL3furnwx6TA?=
 =?us-ascii?Q?5atP37gwGZTVaYzQFIho0vi6bOub8PoSAzWww/I3BzXDx9fwj2D1U0QjbJ11?=
 =?us-ascii?Q?5pTpVk32kd8YbvpDtNNvffzE9kcz1IYNYIpdYoBqHs6JFzBzTDFeWDlxgpuM?=
 =?us-ascii?Q?FBB+EYuUFyzaXmOEDst8hQNRNeu+dNTZfU/F9ti675uXTSdKLp67CG0rf92n?=
 =?us-ascii?Q?AzXpiZyOoj5xknEBGVRnFByVsm7GqeAJQrSlZ475IWqCP0gRB5qqHVBnXcD6?=
 =?us-ascii?Q?kRUBJN7Sum1fuqDNZ/THYKJy+Yh42H9z3bQBHP++6Tu0IjjnIX13ALlZywDQ?=
 =?us-ascii?Q?y5/ckBZT/6V0Pfdl+brdeeA4SAHQmpdHrL6dDJTu0Mx8gxMsPgzsqa31AogR?=
 =?us-ascii?Q?vxoAm479G8KdndY7DQOVUONXyPuwA9tPChja9b1GldN39CGDnQ4dMhm2Tdy2?=
 =?us-ascii?Q?w20yaMSD935Djzi5IOCO1UWYhB00WpRlM4r5Y2zjrSxEgcYEqXgDdmSI6JA0?=
 =?us-ascii?Q?VNvxmJbLG3UaNCOrVWAG+hOoJBcxZjAbCsTsOALJSwNEVCxTWUzBiiXo3SfM?=
 =?us-ascii?Q?AAdaHfsf2UrmBY/JRGFMK0FeOI9tsCqoSG0JbBE4fZx5Ha1gTwI6MOMmZvi6?=
 =?us-ascii?Q?c16zfrGtv5Rlgv9zQi+lXKdkMWoP0etCxOTyV1UTj5J+Lwz9IIbRQzaxUeMk?=
 =?us-ascii?Q?mKFCDwmwGGA2+OP7OfMIMcONn8i9We+WSSO9odvAwx8I9cIWEpRaX6uInfck?=
 =?us-ascii?Q?DUZ7FY1K7QQGSXPMDjj4LZ8CY89XxQOEgZSOXtx40PqruuoKM57vKF0wZihF?=
 =?us-ascii?Q?y65UNBxvUtie7ID3mHwBe8eF/52gWb0nstfEuzmjdOq769wBqtQKxD/+Ff22?=
 =?us-ascii?Q?RTyTwujRdDXuT2+IPVFSSID+mcg/6d9frJTCc8Fcl4MNgtoSwbvUdU6EfyOd?=
 =?us-ascii?Q?nhp4aN75Yrdtpuz3yy8DzDCFSvlykbc+WT7TsX/DGLVwgayN3lSVs92iqmq1?=
 =?us-ascii?Q?/PNpD1AS0MhCG7kZHQvszOqwIOT9bVWOJvb/UMspkxG9Au/zhwQxvz/e1MaR?=
 =?us-ascii?Q?FmfnU83ci5ByKmVBHD9bJOfAWX4SVn7rrNmya/KoAU62U+HM5fyRQJQi7MM1?=
 =?us-ascii?Q?oAuVavW5WMgChVRt76/vzoLEP8rGCIlPqSnSlr2SZsKLPFkIElN/678H9QVE?=
 =?us-ascii?Q?S88WhJs/PMiGVUVovzKg4pmhXxd+hfxIX9Ej7vYOWHs6WVd7XKbMRGDdBVN2?=
 =?us-ascii?Q?BE2/TgARXQfGmFDpexHLURrEHdoMZMllBxrAEbhC87uFHtX+U+I7gJHEasvH?=
 =?us-ascii?Q?GoBunaobrICWH51kCedljBs4yVyFODGRjC5YywpAafB9p5VFh74BY5p+RpRB?=
 =?us-ascii?Q?p+Xh6MTGuMmxUWRv9MY4VSzmfxBj/W2Gq6/16UEkjy5/Ado9WPW/T4T9dZ1S?=
 =?us-ascii?Q?56oTnGPrH4A28NPCASrbg3/NZS4BU8xKjIqtZA18VQOu5CyD0u3Z7INaElQg?=
 =?us-ascii?Q?hE5rUVfpwdRG46qLpq7dHaMshGBwKjeqeLhhkKZ+4S8+mTjlzhwYwi51zySx?=
 =?us-ascii?Q?/JlFTC3WI4MByHIMqg4adl7JWoejwMGhcfPzMrWjGaSuRgKXWMPBYKToIg5i?=
 =?us-ascii?Q?hk5tdcq5SAxMSOhzTivjjPcVKqHFMACVFmKo4pFUazKZnNINy6bmYaiA6NFI?=
 =?us-ascii?Q?eWRChDGBf5MppxpyLX0haGQe6jgzH+qViOgkvIyjiqVtpclXx10gf+LDLQAl?=
 =?us-ascii?Q?UvYzcEaKrA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a852f236-3fe6-4c67-d121-08df528666f9
X-MS-Exchange-CrossTenant-AuthSource: DSVPR12MB827618.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 04:15:31.7748
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VlsgEmBpyOk+RrnWDw5zx2c7Fxo2THJzehvfuYJiZDbWtwl3VjzJPiUq2/LcI03gsITxvEiptKjwPs1zzHlHYA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB5602

Factor common HDM register parsing into cxl_hdm_unpack_decoder().
Validate range and interleave parameters in locals before publishing the
decoder configuration, including enable and lock flags. Reject nonzero
ranges whose end overflows the address space while preserving the
zero-size range representation.

Read decoder base and size registers low then high through a shared
helper used by enumeration and the reset snapshot.

Read switch target lists and endpoint DPA skip in their respective
branches of init_hdm_decoder().

Preserve the decoder ID allocated by cxl_decoder_init() when publishing
the parsed configuration.

Signed-off-by: Srirangan Madhavan <smadhavan@nvidia.com>
Reviewed-by: Richard Cheng <icheng@nvidia.com>
Reviewed-by: Dave Jiang <dave.jiang@intel.com>

---
Reference branch: https://git.kernel.org/pub/scm/linux/kernel/git/djiang/linux.git/commit/?id=7d6ed7faf7d8e14abce8ae23902d5323738868d2
---
 drivers/cxl/core/core.h     |  5 +++
 drivers/cxl/core/hdm.c      | 63 ++++++++-----------------------
 drivers/cxl/core/hdm_regs.c | 74 +++++++++++++++++++++++++++++++++++++
 3 files changed, 94 insertions(+), 48 deletions(-)

diff --git a/drivers/cxl/core/core.h b/drivers/cxl/core/core.h
index da40521171ca..7af8d380c8ac 100644
--- a/drivers/cxl/core/core.h
+++ b/drivers/cxl/core/core.h
@@ -147,6 +147,11 @@ void cxl_commit_start_switch(const struct cxl_decoder_config *config,
 			     u64 targets, void __iomem *hdm);
 int cxld_await_commit(void __iomem *hdm, int id);
 
+int cxl_hdm_unpack_decoder(struct cxl_decoder_config *config, int id,
+			   u32 ctrl, u64 base, u64 size);
+int cxl_hdm_read_decoder(struct cxl_decoder_config *config, void __iomem *hdm,
+			 int id, u32 ctrl);
+
 int cxl_memdev_init(void);
 void cxl_memdev_exit(void);
 void cxl_mbox_init(void);
diff --git a/drivers/cxl/core/hdm.c b/drivers/cxl/core/hdm.c
index c243a0f5fa08..00ea70f1c88e 100644
--- a/drivers/cxl/core/hdm.c
+++ b/drivers/cxl/core/hdm.c
@@ -965,8 +965,8 @@ static int init_hdm_decoder(struct cxl_port *port, struct cxl_decoder *cxld,
 {
 	struct cxl_endpoint_decoder *cxled = NULL;
 	u8 target_id[CXL_HDM_DECODER0_TL_TARGETS];
-	u64 size, base, skip, dpa_size, lo, hi;
-	bool committed;
+	u64 size, skip, dpa_size, lo, hi;
+	struct cxl_decoder_config config;
 	u32 remainder;
 	int i, rc;
 	u32 ctrl;
@@ -976,41 +976,25 @@ static int init_hdm_decoder(struct cxl_port *port, struct cxl_decoder *cxld,
 							which, info);
 
 	ctrl = readl(hdm + CXL_HDM_DECODER0_CTRL_OFFSET(which));
-	lo = readl(hdm + CXL_HDM_DECODER0_BASE_LOW_OFFSET(which));
-	hi = readl(hdm + CXL_HDM_DECODER0_BASE_HIGH_OFFSET(which));
-	base = (hi << 32) + lo;
-	lo = readl(hdm + CXL_HDM_DECODER0_SIZE_LOW_OFFSET(which));
-	hi = readl(hdm + CXL_HDM_DECODER0_SIZE_HIGH_OFFSET(which));
-	size = (hi << 32) + lo;
-	committed = !!(ctrl & CXL_HDM_DECODER0_CTRL_COMMITTED);
+	rc = cxl_hdm_read_decoder(&config, hdm, which, ctrl);
+	if (rc) {
+		dev_warn(&port->dev,
+			 "decoder%d.%d: Invalid decoder configuration (ctrl: %#x): %d\n",
+			 port->id, cxld->config.id, ctrl, rc);
+		return rc;
+	}
+
+	config.id = cxld->config.id;
 	cxld->commit = cxl_decoder_commit;
 	cxld->reset = cxl_decoder_reset;
-
-	if (!committed)
-		size = 0;
-	if (base == U64_MAX || size == U64_MAX) {
-		dev_warn(&port->dev, "decoder%d.%d: Invalid resource range\n",
-			 port->id, cxld->config.id);
-		return -ENXIO;
-	}
+	cxld->config = config;
+	size = range_len(&cxld->config.hpa_range);
 
 	if (info)
 		cxled = to_cxl_endpoint_decoder(&cxld->dev);
-	cxld->config.hpa_range = (struct range) {
-		.start = base,
-		.end = base + size - 1,
-	};
 
 	/* decoders are enabled if committed */
-	if (committed) {
-		cxld->config.flags |= CXL_DECODER_F_ENABLE;
-		if (ctrl & CXL_HDM_DECODER0_CTRL_LOCK)
-			cxld->config.flags |= CXL_DECODER_F_LOCK;
-		if (FIELD_GET(CXL_HDM_DECODER0_CTRL_HOSTONLY, ctrl))
-			cxld->config.target_type = CXL_DECODER_HOSTONLYMEM;
-		else
-			cxld->config.target_type = CXL_DECODER_DEVMEM;
-
+	if (cxld->config.flags & CXL_DECODER_F_ENABLE) {
 		guard(rwsem_write)(&cxl_rwsem.region);
 		if (cxld->config.id != cxl_num_decoders_committed(port)) {
 			dev_warn(&port->dev,
@@ -1044,23 +1028,6 @@ static int init_hdm_decoder(struct cxl_port *port, struct cxl_decoder *cxld,
 			writel(ctrl, hdm + CXL_HDM_DECODER0_CTRL_OFFSET(which));
 		}
 	}
-	rc = eiw_to_ways(FIELD_GET(CXL_HDM_DECODER0_CTRL_IW_MASK, ctrl),
-			  &cxld->config.interleave_ways);
-	if (rc) {
-		dev_warn(&port->dev,
-			 "decoder%d.%d: Invalid interleave ways (ctrl: %#x)\n",
-			 port->id, cxld->config.id, ctrl);
-		return rc;
-	}
-	rc = eig_to_granularity(FIELD_GET(CXL_HDM_DECODER0_CTRL_IG_MASK, ctrl),
-				 &cxld->config.interleave_granularity);
-	if (rc) {
-		dev_warn(&port->dev,
-			 "decoder%d.%d: Invalid interleave granularity (ctrl: %#x)\n",
-			 port->id, cxld->config.id, ctrl);
-		return rc;
-	}
-
 	dev_dbg(&port->dev, "decoder%d.%d: range: %#llx-%#llx iw: %d ig: %d\n",
 		port->id, cxld->config.id, cxld->config.hpa_range.start, cxld->config.hpa_range.end,
 		cxld->config.interleave_ways, cxld->config.interleave_granularity);
@@ -1086,7 +1053,7 @@ static int init_hdm_decoder(struct cxl_port *port, struct cxl_decoder *cxld,
 		return 0;
 	}
 
-	if (!committed)
+	if (!(cxld->config.flags & CXL_DECODER_F_ENABLE))
 		return 0;
 
 	dpa_size = div_u64_rem(size, cxld->config.interleave_ways, &remainder);
diff --git a/drivers/cxl/core/hdm_regs.c b/drivers/cxl/core/hdm_regs.c
index 53d2f236e49c..cc5d77c4abf5 100644
--- a/drivers/cxl/core/hdm_regs.c
+++ b/drivers/cxl/core/hdm_regs.c
@@ -116,3 +116,77 @@ void cxl_commit_start_switch(const struct cxl_decoder_config *config,
 	writel(ctrl, hdm + CXL_HDM_DECODER0_CTRL_OFFSET(id));
 }
 EXPORT_SYMBOL_FOR_MODULES(cxl_commit_start_switch, "cxl_core");
+
+int cxl_hdm_unpack_decoder(struct cxl_decoder_config *config, int id,
+			   u32 ctrl, u64 base, u64 size)
+{
+	bool committed = FIELD_GET(CXL_HDM_DECODER0_CTRL_COMMITTED, ctrl);
+	enum cxl_decoder_type target_type = 0;
+	int interleave_granularity;
+	unsigned long flags = 0;
+	struct range hpa_range;
+	int interleave_ways;
+	u64 end;
+	int rc;
+
+	if (!committed)
+		size = 0;
+	if (base == U64_MAX || size == U64_MAX)
+		return -ENXIO;
+	/* A zero-size decoder maps no HPA; its range is empty at @base. */
+	end = base - 1;
+	if (size && check_add_overflow(base, size - 1, &end))
+		return -ENXIO;
+
+	hpa_range = (struct range) {
+		.start = base,
+		.end = end,
+	};
+
+	if (committed) {
+		flags |= CXL_DECODER_F_ENABLE;
+		if (ctrl & CXL_HDM_DECODER0_CTRL_LOCK)
+			flags |= CXL_DECODER_F_LOCK;
+		if (FIELD_GET(CXL_HDM_DECODER0_CTRL_HOSTONLY, ctrl))
+			target_type = CXL_DECODER_HOSTONLYMEM;
+		else
+			target_type = CXL_DECODER_DEVMEM;
+	}
+
+	rc = eiw_to_ways(FIELD_GET(CXL_HDM_DECODER0_CTRL_IW_MASK, ctrl),
+			 &interleave_ways);
+	if (rc)
+		return rc;
+	rc = eig_to_granularity(FIELD_GET(CXL_HDM_DECODER0_CTRL_IG_MASK, ctrl),
+				&interleave_granularity);
+	if (rc)
+		return rc;
+
+	*config = (struct cxl_decoder_config) {
+		.id = id,
+		.hpa_range = hpa_range,
+		.interleave_ways = interleave_ways,
+		.interleave_granularity = interleave_granularity,
+		.target_type = target_type,
+		.flags = flags,
+	};
+
+	return 0;
+}
+EXPORT_SYMBOL_FOR_MODULES(cxl_hdm_unpack_decoder, "cxl_core");
+
+int cxl_hdm_read_decoder(struct cxl_decoder_config *config, void __iomem *hdm,
+			 int id, u32 ctrl)
+{
+	u64 lo, hi, base, size;
+
+	lo = readl(hdm + CXL_HDM_DECODER0_BASE_LOW_OFFSET(id));
+	hi = readl(hdm + CXL_HDM_DECODER0_BASE_HIGH_OFFSET(id));
+	base = (hi << 32) | lo;
+	lo = readl(hdm + CXL_HDM_DECODER0_SIZE_LOW_OFFSET(id));
+	hi = readl(hdm + CXL_HDM_DECODER0_SIZE_HIGH_OFFSET(id));
+	size = (hi << 32) | lo;
+
+	return cxl_hdm_unpack_decoder(config, id, ctrl, base, size);
+}
+EXPORT_SYMBOL_FOR_MODULES(cxl_hdm_read_decoder, "cxl_core");
-- 
2.43.0

