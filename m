Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796444140;
	b=pzSJXB6Sc6a77/i2E+LMkb6V+podEmSApEmYApc1llJ+KuewtiEDu78hjnu5mtKYThSC
	 GAOvyy+MQXpkMB4dPeZtfPiYut7A75Tg0xi8V3lSnj/o4BzLulst5zeBO1mwHScDcB60i
	 zQKUgrP7oZN8Fc9r06su9kmpGOIpClLdgiwQ4Y3qRfaZSW9T840rER1wAvLLTsPkHbwjG
	 mErePd2ol4dDyO8R8Ml3IXenfEjVooez6/TIepFxlo+XfjOjVbtVb6woB6fFSXrIy0q6Z
	 1rDGYrXIuNz5k365seVH8aEc4JUljEg2W6ggFhdXUcGJSCmGA+NbAwNxHHAqHzqIHeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444140;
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
	bh=Vkv+UCuvyWQJdA/hi+6PVOtCW4vYcjpYuzWuIRU7UAc=;
	b=LI/uLYbz0859r2v00hDAn6jNacOpItco4v3SrOQdx9FE946sWNl7Zd+g7t2fLHMzX9UO
	 +O96FzD1Oepc1CFr1p/0HLMhAFzuxGorPoCIraT1ReIiINimv8mGhF72XvO51z9LIgQcX
	 knOcvB91RwSroeJJoHdqUkOLcYoP7eo6XoEKmyOe0Y53kFCZzHAYlaoPA83QbfBd6e+65
	 /TmqfWwqMe1w/mz+nfx6Cl70t30nmHoJ19jAYEM+I2yjjoxuaoD5QGcK9udk5Kaf7uVi0
	 peljZyzyYrr73xk5eg0JYcrrdPRd1dhaED7pb/Oc14izQPaFGFTd1h9Peff0aUCXoeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VJx5VF5U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.30
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013030.outbound.protection.outlook.com [40.107.201.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25BF1606A680;
	Sat,  5 Dec 2026 04:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25BF1606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VJx5VF5U
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Wm1BE4pDS3Aylw0aW4CpJLAzn412iY2B8wa5yaIakOPub7A0MaaZZKcsRbe1ZC3enDDTCLXBiTE+dRqsz8aZOzFTVPoC2LvsWPXGwwFSpaEuo0E6y4gbnxxtRw/NVnttKBR0hI1pxjBAtmlSF5bH/aOEo25R/WGEN0gAm1DiKFMEzU9MHEcdna11ORrCfNleZW+boNmKHv0kTC5lsLCQXxi8EI1drLohBVYN3x4KFjJuvFYh5aj0JpLHNFbVpbjKVSYwJLi6FilJlDy/rzzNL4v1ahrcyJRr+VrRI1ZN95M/P51Lzu9rYQ1/39DMhHwQUKCzF8nFnLJisHD9brRZbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Vkv+UCuvyWQJdA/hi+6PVOtCW4vYcjpYuzWuIRU7UAc=;
 b=VSn3OR9SEbETk2/e06zkxcHID/V4KRSPz0hZhb4kq9P/TZKPyHqCgkeFSGHUw5KQvm79kQNmjUwuzBbwTBMbOaG2yLaxRIgLML96hv/qovAJy1VVGY7c7dvezGelguO/Krb/QRo5RRznfybVugEoMgdncKC8XIWZZLDEF6+YLBupmvtjy83lwb4wQVF9iZdAQMjfJFbIlQzhqgCCWiQmoQrAJShpk7VsTNK8w8ijMKgJQCN3Kl3vkxHnz0Q55X/sFGgoFwDAqOTqp2pvNiRtzOzBaqA226DHfwTMqFHHfaoBV5Fuky1z6IwhnG8Psqd1IkNWDSN/GjgpRBwBo24UxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Vkv+UCuvyWQJdA/hi+6PVOtCW4vYcjpYuzWuIRU7UAc=;
 b=VJx5VF5UzVZDBCZaFso3tJtk9legLnj8/1XSfmHCFv1/zrnREym7IVnc2z6NEdLyzIsb4H/98qV4KTQPEw712N0ZlbURq33pmY0A0twSYwzOS//4hI7Kwncqinrv2kfQt2F0/WovNRd65hAvWEPxFkju8fyWzL0uSujwpc9ynE7Yv8Feox2qmt+FNHVnoA/un1gv2UoC8/48BVEdnJI5aYWJw39/9IoSoISFIF+g4syuFz17E6APdrxDO3bMUrjxqheg4rdp80jtAucvBC+/wZ7+5+0SUu7LKIdXTvOvL0VE9CXFits9Lnc+HpyhMLMLjwOxKjV7ZkfUm/iGDwXe/g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DSVPR12MB827618.namprd12.prod.outlook.com (2603:10b6:8:3e5::24)
 by MW4PR12MB5602.namprd12.prod.outlook.com (2603:10b6:303:169::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Sat, 5 Dec
 2026 04:15:36 +0000
Received: from DSVPR12MB827618.namprd12.prod.outlook.com
 ([fe80::c673:6b00:5b48:b56f]) by DSVPR12MB827618.namprd12.prod.outlook.com
 ([fe80::c673:6b00:5b48:b56f%5]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 04:15:36 +0000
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
Subject: [PATCH v18 08/19] cxl: Move cxl_rwsem into built-in code
Date: Sat,  5 Dec 2026 04:14:42 +0000
Message-ID: <20261205041453.3946529-9-smadhavan@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205041453.3946529-1-smadhavan@nvidia.com>
References: <20261205041453.3946529-1-smadhavan@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY3PR05CA0012.namprd05.prod.outlook.com
 (2603:10b6:a03:254::17) To LY0PR12MB727857.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 9a230d14-2b0b-40fa-0bbd-08df528669a6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|921020|10067099003|11063799006|261022113327099003|261022105027099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261102130727099003|261009223027099003|261026121527099003|261022075727099003|261026140227099003|261028144727099003|18002099003|6133799003|22082099003;
X-Microsoft-Antispam-Message-Info:
	G7vcCePvUBtOaYJilbzF7WIvhNJ8vzqWG8F2Qs4jh6Jd1pkA0XwfLGRv0x0bLGZypWoqhVI9UBIGCwNhJOgi6t+jY7e+ErNkdyqVisZ5bpy1QPtVybU3QoaJB/b3ie4oJg938iyEq9uV6lVT5Z0AvJrnbtBnLg2UVq2XBVxrKG8N+y1bicWVxCBBAtJuE7bjfNePV7+ipvOtWFpMqIBjWTsr9jjtT2J9MtCjOdNusEB1pdp3AxkzVYlhdoifTmJpZhGQ91shvKLeXV73d9/C99IEkEZu6j1SXYYqkhL/6uMSn06kbYWtfbZyCHfC8h+IP7/CAFqXMCe1S+amEL65DwJS8FtzNuBUVY3/QgTIq3HGW4l/LMpgqYj9eNiUgp/NwB1b9kOweEJJLgqqrnwrm5ffvqoh+d1SbTKhmfaRc5hu2C6Yt5ZDilymvAKL2GJ05HFBCRNHIgnWgnfMZYUmK0OZP6m/u7pFyc1nOFOu0dT9fNdFuRt3WKlSgkFlMMYLJ+xqvowKCcI29ImawFkgLdCpVf/+PnJjL4ZUV+RXHNDmf49xCkLOUhMHdZokV998q2YTl+7fw+LLWWc9QsKBNoJ7zXxUS6SNjbhHvme/AxIN3LrOFSNlAMxm1tARaxd48+7Nn/UVNAitIR+M4TS4oXX2IScyTLzoLq2KlA2Gko3/SNnX+TG20wzKf8f1GDCt6Q+Hfm1h4Na7mD4KezvgSA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSVPR12MB827618.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(921020)(10067099003)(11063799006)(261022113327099003)(261022105027099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261102130727099003)(261009223027099003)(261026121527099003)(261022075727099003)(261026140227099003)(261028144727099003)(18002099003)(6133799003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ST1iUENqyECNGRqDwnDiZw0rgebcBJl71/19PdIP2eBn9Pg8Lo2qF7osUJ3/?=
 =?us-ascii?Q?/i35SnIjna1LRSUH0JG//bv67g2Selmpyvikk4/6OKVxg5rtOmC+XgnG8xZD?=
 =?us-ascii?Q?h4sXmPX932fpPyVn/TFx5yPUuHELcc5akMuHP4U5jke7A2CKT8dfl2s4eQS7?=
 =?us-ascii?Q?vCPtQVPa6YtFtXMJjzfeE7V8omPCHnRHaPDft6QtVyoele9GOBSmsGgKCD/n?=
 =?us-ascii?Q?mOwaxGLbebZvqac82JRhVCVyEZSiGFj+PpIQ0hvIBeYX2ET0T+EeDZ3ZuM7g?=
 =?us-ascii?Q?Y8Ht2E/+G36r08IJ1NN3dcRc0ju/R3ujfKzdLVGrSnCGNSDfmbHtsdzYZr/z?=
 =?us-ascii?Q?wWP1+UIcbhEl6QJxDuzuFSyZj0BMj+z5qzBHSwCd+koQ8/kpIj5P4TeMuFHZ?=
 =?us-ascii?Q?IBkLB4AFfjDU/W8+/1sCW5GdVoUvMOif6ze+0vLin97uuo7h+TowaoYLlSrQ?=
 =?us-ascii?Q?CMdAaiZvoO2xshYfvRVQoykdcHS5eHRaVCRzSp1j6d7VdFT5+JL8TRAoeEcL?=
 =?us-ascii?Q?hhmHv9N1KMyp1ZDrKOiejp9VDRMB3G7kkj3DHagldDaY541wGHuRh4mLnTBl?=
 =?us-ascii?Q?IremiDH3WITOyDJ/gYqbqi2MbwIJqHLD/4+4ObzYADxY5Bq7YoezDzf1Q9EV?=
 =?us-ascii?Q?QppMbMebB5akRaOxUVSHjhL+cYkISMDQ2jJ90b+DfN8CyXfk/SJkSutaZPmJ?=
 =?us-ascii?Q?9YkaV8GRWxZmEVM6hPpxQ8faGjc8wp3JFUJKhDhIlhGNFw+OxjdfS8oApfwJ?=
 =?us-ascii?Q?FtZJQC0442QVWtd+cjI0VHMaysEevb91yfF37jayVVpDEw8Br2ZtDIku3l1+?=
 =?us-ascii?Q?V0RJfxNdcvJiu05Rcnh0TOce6CE2ISUvnqwWanziNSShFl7OEHBCwLNHcpVD?=
 =?us-ascii?Q?EqW8MalvzxxTDKIfjOObEdaRVuPpzr5BnHQR7VYYJk1UcybsXpPn/Ox7Mzsb?=
 =?us-ascii?Q?TRnkMeISGYSozgDOG6AiS00SDjTvNQXTTrBjN18I7YnUIz0oTuxGbBG8i4Wm?=
 =?us-ascii?Q?jhPJiQDMQsixmEnUtOgmo5Ovyn2sKzpHXbmRL8d0h+IiRnt1t5FSU7OAlSpt?=
 =?us-ascii?Q?G/rquqauhXxKseRK5KT+llq6l+YWf70TDp/t+k7v8HngT8m1p09Ms5M5zYeG?=
 =?us-ascii?Q?lH6Mq9GfN4+hWh677j+gqa9AiB+EQEYRz9fJLyKgyp+X0nhUGzpBa3SmG/jk?=
 =?us-ascii?Q?Zqjm0SJkFmgm8rNkFURgBnr+X1SHYa5Xcr+KLDiqU6UP7XLeEOP7VBHfJyMN?=
 =?us-ascii?Q?o+WOLmLandqRJj0JRdDLdm3otHI5Xg3n0qWAjP1FlaW09ns3qjWs5pdzALoZ?=
 =?us-ascii?Q?HJH2W0TFzYr2qlkAOkDvUzuFQy4e4Hz/Iy03UH9Vpcl3WZN4+VmtNKsrngV0?=
 =?us-ascii?Q?n8GuhZ2R+rM+C17urlM32SFmVFUjkeRPrC28UKdW8CZmnxLn19QAm0bkVlX7?=
 =?us-ascii?Q?TzVNFrR+aPz5o3GPQO7Ljf9eg3WgX8RNTbTm4hbGyFBPkdaH2h/ge4SEHJ46?=
 =?us-ascii?Q?qFNZ12yhB+kPs2o/VgFalja537tAlXzjSlMhOyHoJU1hy/J1e/++xSwtL4mL?=
 =?us-ascii?Q?f7Nr4eeHZCEiImpJbiO2VnHY+uhCIfMNM+AEgwVHSWFkEyK+E1PVvvDO9T8k?=
 =?us-ascii?Q?40VFCkIrTSQLQhIGr0iCXyZwBX+yAgiVv/MaFipCB0nrUUOcO2wGyqIvn8V7?=
 =?us-ascii?Q?fgqIm35fEtp7wdcfbuF5bcFiz/lmk5ejxipQY2qJzfqoXx1Gh22fLr1mWGr2?=
 =?us-ascii?Q?yr91eumwwA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a230d14-2b0b-40fa-0bbd-08df528669a6
X-MS-Exchange-CrossTenant-AuthSource: LY0PR12MB727857.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 04:15:36.5113
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VLGIwgsmHlxx5vkVLycgvHyZfoEZx23JcoOzz4gpAlsSiM7RqYCb6Sh21VeN0GhM0/Q8TmGQxApMwZSy+tAh3w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB5602

Keep the region and DPA locks available to built-in CXL state management
when cxl_core is modular.

Signed-off-by: Srirangan Madhavan <smadhavan@nvidia.com>
Reviewed-by: Richard Cheng <icheng@nvidia.com>
Reviewed-by: Dave Jiang <dave.jiang@intel.com>
---
 drivers/cxl/core/Makefile    |  2 +-
 drivers/cxl/core/hdm.c       |  5 -----
 drivers/cxl/core/hdm_state.c | 15 +++++++++++++++
 3 files changed, 16 insertions(+), 6 deletions(-)
 create mode 100644 drivers/cxl/core/hdm_state.c

diff --git a/drivers/cxl/core/Makefile b/drivers/cxl/core/Makefile
index 4236908a1095..d2814c65f431 100644
--- a/drivers/cxl/core/Makefile
+++ b/drivers/cxl/core/Makefile
@@ -1,6 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0
 obj-$(CONFIG_CXL_BUS) += cxl_core.o
-obj-$(subst m,y,$(CONFIG_CXL_BUS)) += hdm_regs.o
+obj-$(subst m,y,$(CONFIG_CXL_BUS)) += hdm_regs.o hdm_state.o
 obj-$(CONFIG_CXL_SUSPEND) += suspend.o
 obj-$(CONFIG_CXL_KUNIT_TEST) += tests/
 
diff --git a/drivers/cxl/core/hdm.c b/drivers/cxl/core/hdm.c
index 00ea70f1c88e..1fabbd4a63a3 100644
--- a/drivers/cxl/core/hdm.c
+++ b/drivers/cxl/core/hdm.c
@@ -18,11 +18,6 @@
  * for enumerating these registers and capabilities.
  */
 
-struct cxl_rwsem cxl_rwsem = {
-	.region = __RWSEM_INITIALIZER(cxl_rwsem.region),
-	.dpa = __RWSEM_INITIALIZER(cxl_rwsem.dpa),
-};
-
 static int add_hdm_decoder(struct cxl_port *port, struct cxl_decoder *cxld)
 {
 	int rc;
diff --git a/drivers/cxl/core/hdm_state.c b/drivers/cxl/core/hdm_state.c
new file mode 100644
index 000000000000..c9cc019902ef
--- /dev/null
+++ b/drivers/cxl/core/hdm_state.c
@@ -0,0 +1,15 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (c) 2026 NVIDIA Corporation & Affiliates */
+#include <linux/export.h>
+#include <linux/rwsem.h>
+
+#include <cxl/hdm.h>
+
+#include "cxl.h"
+#include "core.h"
+
+struct cxl_rwsem cxl_rwsem = {
+	.region = __RWSEM_INITIALIZER(cxl_rwsem.region),
+	.dpa = __RWSEM_INITIALIZER(cxl_rwsem.dpa),
+};
+EXPORT_SYMBOL_FOR_MODULES(cxl_rwsem, "cxl_core");
-- 
2.43.0

