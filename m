Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796444174;
	b=A0MwnqMZ1WH2ExXjRoBZkMBqAdRRhkW5K1mUe/15eoMF5B3CuU5yKCgWnuQA/YnFIArL
	 hROtQoWLKpM9IETQPIq965W8EVmP5YsA7kYYHslIw1GZ+4azAHN0W7MNaMBWDYId1Knla
	 yrrvefG4gyoYuoMnIpFqd0Np+XvaBV50+u/M+7YSVph+e2uqkR2p+GOiDrMoUVNKwsUK5
	 qNptrJq6fdfc0azfCPgBlaDFdrRJDJ3LqZLp80UWqBlsOSytlfnbhrEj4G/EazFgm0pZG
	 tXliiccPvLxHHv2JYi2F+KleDSinmYjFElo6N1oqBGNjOanWA7uGJmd9SSmIFsT3qNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444174;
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
	bh=qQ1sYqSQ5qUydavZweD4N1ruNzPOxljf+7LEuU3Glcc=;
	b=vqcp4ORGVBPVskBuKo2g50KYl9ignBTmspilX5WwIVtkzgjBAtaiARdWOLb7GuYQUTjs
	 lza9i5mQVSCk7/JL3my0ZqdiO1w0qbf6jzEyp6GwQVoYPoqGsjIgIvDnv4L4+d5+mbu70
	 belZc8MaB14yiiVkC4mR75N0ZHbZrHLHVca11Gkn6L4ul4XdItdAZ5fxPOqPGNbQktnjV
	 qXopgONLXgIHxNBJS06q+SWsDorEtdFaDA1n/ab2FZ/7OymY4Q+5yahbyJsXuNBX53vON
	 lxm+Z76+su6oicfG9gU7ViRDx/LURrUpvq4e9XGPk5bKYmlb301dTspmK7VmnxOzJBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=meYuiSxT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.25
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012025.outbound.protection.outlook.com [40.107.209.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A43606A339;
	Sat,  5 Dec 2026 04:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05A43606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=meYuiSxT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dyxSn+A9Q8CXWSpqirzVyiSoSN0htKRtXbhphHg3ZOHMS0TlpeVZb7Lf3Gv/9aN0lwttiVxu4xcoZeCsXFtm7y42zRZC7sFYo1Ii2qDZeTFpXxNtpDk+NnmKelH6u0JyUv3fOUbKxL0uN+Ow5FJxp0kWBph4oiHj7TmRzaNObMfBgUyF3lKf8djAAlDFQqIhUzTr9P6FvDGIYbS1XCJniXErBvJ0vfjLFR6X3x4r3blalcQTG+6OteabTDPLZnHUcl7G9+quFi0LWBHRbDmWxxMLuuNcmwlfF/h3bNb4ks+77tBesc4drAsni6nD2mnuNl6M4LgevuQumoNdwG5Qwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qQ1sYqSQ5qUydavZweD4N1ruNzPOxljf+7LEuU3Glcc=;
 b=v3G9m7LY90XA5JExemsGPqGAC2gwVz0W5F8Kb/dh+KF4cSXfpXgNpMPUUGJBwjco+5GPYWKVK6cBcMCczwV3urkHC0SHVV89CcLTgB1mDvUw4I2xFWe9Acu81MlA12LvQnS/IJzUXSQ6QbChZgO1kUjTbmAEmJR43KOM4uPcftk3FHe8J6uN0x5+ssv5l/5aYmwKnHjwW665hDxkEw0yZG9jH7qOHulqCPA6GntW3qSQtw01d+Ymb+JVSa7/wP/e2ldxgKRKIX/pdB0UDYKPzBXWMhuTb83elEDmfPCWeREWfkbD8Pe/BZwwYAaRBPrk3dOTQXlj8I+ObZqu7acUlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qQ1sYqSQ5qUydavZweD4N1ruNzPOxljf+7LEuU3Glcc=;
 b=meYuiSxTKySWRF5yvP9eMgkkteP8Se7vQa/370gXFFouwbHEx7Wv3cJqRs4JAWDdToapKxxfAD3s8TT1NS3+psLM9R9FMX0wiSvfxP3jaeBonYGDYwm66sbhyVB7gMwxIHH1XPQmM8sHtFenFceOTU+ucY1ucut0iyCt1hPW1zcHQ91S/mUoKiIhZnGiDWVUqsTJ9D7YN4HnO5Q7u8rjwqCu8Gh0JE2WCpzJM8S2aDMOXM2avftwNuyOhLar2ruBs7X1T6gsajTgmxUXYn2XTJtZaNktpIIVDBUC2i8JlXGa1lFkuhGuxdRwX7kLTgHqHr+mpHqTrLko2IfxwKBUMw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DSVPR12MB827618.namprd12.prod.outlook.com (2603:10b6:8:3e5::24)
 by MW4PR12MB5602.namprd12.prod.outlook.com (2603:10b6:303:169::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Sat, 5 Dec
 2026 04:16:09 +0000
Received: from DSVPR12MB827618.namprd12.prod.outlook.com
 ([fe80::c673:6b00:5b48:b56f]) by DSVPR12MB827618.namprd12.prod.outlook.com
 ([fe80::c673:6b00:5b48:b56f%5]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 04:16:08 +0000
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
Subject: [PATCH v18 16/19] PCI/CXL: Expose CXL Reset as a PCI reset method
Date: Sat,  5 Dec 2026 04:14:50 +0000
Message-ID: <20261205041453.3946529-17-smadhavan@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205041453.3946529-1-smadhavan@nvidia.com>
References: <20261205041453.3946529-1-smadhavan@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR04CA0018.namprd04.prod.outlook.com
 (2603:10b6:a03:1d0::28) To LY0PR12MB727857.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 6727cca6-134c-4696-900b-08df52867cc4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|921020|5023799004|10067099003|11063799006|56012099006|261102123227099003|261021121427099003|261021123027099003|261009223027099003|261026121527099003|261022075727099003|18002099003|6133799003|22082099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	zzItwRGD5hRARVbm2SuE1oliYxNEwlhyvoDAcjKv/ouzouQk5yvnIGEtpLsO7kezfELB5hCij7VL8aSGUe1FingPtlM9DJ3jXsKZEVyVqXduRbH0qIfjOPzBOuS/moqJrNLOtNvwTtu6+BA0bn6LF5LZNDy+6JTQ2kce/7vQIQukWAznG9dj0emv9RjD8ZvPHl/rKy2f05MdBHXGGpGiykePqfhCbKizojiv6b4W9kR7Y/YxivGPZggexOdq65eqmVEQIfsza/2+mp04X+anEpzaUu1EteTDyHsoTTZv7bPkqyR+yhV6yy/OQdKMv+TAYIsCDidipmdlL0/2tyqHCCnv+NwbphV+8raTko48RdNxD1vjGSNx4hipHU69/g8gvBAbfoP13dvRxiFaWa08FBPFHEvcUXrVce3rMEloY8z3Q6lA/Rg0VL4J9lKY19BdUp0+9dl1m3i6IIJOWgiXh62jlKWu+H3FN0IuJinDAx9qSN4e0+ofIEyjrjdtsJzEVphTyi7LBjyBV3az+cW/QKfMpzdBl5Il+ntcSy8xQH2ljVajjk/znyx6ZESINPvaT7EVYoJcVSl0lI2kUYaGn1UaxfDPOb3qgMWNkBi1qF8nDEaYGedUlj5bmeL0Q/10pYdYO3eUaz8L0SeOJPRFyuoVvt/87rPN5Qimkdn3z7KC8BZgwcG4paL7aE6N42E0v0nGT9ymiSdpvJFreMQLDA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSVPR12MB827618.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(921020)(5023799004)(10067099003)(11063799006)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(261026121527099003)(261022075727099003)(18002099003)(6133799003)(22082099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+GTt9S/QjX2sxEyNAUOUriF1PKvF4rXQtZEpqSP0jZGmH8dUCNaj434KoQi0?=
 =?us-ascii?Q?RkrTKbp7TsiLPUOkbGIaOaResy3lHnAEoNgw9gIrFmJaCaINSD6mDxx+RbOD?=
 =?us-ascii?Q?8zn0gjGAbn3S9V54+AqWl8iHpROcMc7KIJSyJE3QdUwDJuL6m0lyELD2HEOD?=
 =?us-ascii?Q?3MUr/2xpVi4Fgfc/QUIfScEqMJ8AVNARp8Pteemv5g+Nlq094EdCKvjjdAG0?=
 =?us-ascii?Q?NX2EhMjhdnPc6LY8nQZfjZgAGf9EPfTHbOSpEIBT3uz8KkkADaVPUvB0r+Wk?=
 =?us-ascii?Q?6XDyvVd4a99e/JXXsxNMqaY6rL10tgtT6rFrWFLfQxt2/RAg4wUgkzVGDbJa?=
 =?us-ascii?Q?VgUSLIL1lNPmo4d9IQfJ9H452QmvcVIRxl+kSgkYnSITIM8tXV+XqHU0bjfn?=
 =?us-ascii?Q?mYwHKsSo4ADcABgNyFcR2fmoB7/dJgApb6EOcu8iHR1o43q+mrCPjgShsbOC?=
 =?us-ascii?Q?mlGfgkSDgDtalruyrEEPh9xC6Yprbw2X3TJAh8jGEVlKrfxrowiluiqeLtJw?=
 =?us-ascii?Q?6S7/nLFCQCpj/ssE6rPhxRp1QvWoIpmZnfjWxL3T5d4dCq1Z4Wqi139zopaG?=
 =?us-ascii?Q?duaetdWObQuA322w3kUsqKRU0IV8l9pPf2894223KnQ7AAwIKTxzhZ0q+A+R?=
 =?us-ascii?Q?cStqTmAtGgb3w5YaXIxjyKtDePSxbUBY77BPo1IQwoQ04d+JMn6VGlqqvMu1?=
 =?us-ascii?Q?LrCzXCpLwbSCeV5YPvlgOKhFSoif+LIISA5xpL2Gr+bS97znQok2ypJEZhe+?=
 =?us-ascii?Q?WjDZnSwSBU9kxZFrMpNIQe1ngeiPxVks9PWeUKKdoyeFb7iRAXOPTMKlnK7w?=
 =?us-ascii?Q?z9XQYEK2kA2emCYfG/IDNeOHaZEUjSzO2Iv9rs+RKFFYHSmPvuh9XbuvLVkt?=
 =?us-ascii?Q?IXfhJmGcj1dBsMy9DVOwdl2z4pwUURKlXey7cjsa/Xv2ItoeROXI1yC9+AFS?=
 =?us-ascii?Q?mJqSzT7L2IU3hXz/xgbxqHdNZ34K8DZCKOYOnGCeqEDMx13B4CVqfT93OuB1?=
 =?us-ascii?Q?2nUzqJIg/jjOBaUcGRw+5oMiv/VoAMS1SOLEu5v7IYzcmz6wkEppHLz2NeVU?=
 =?us-ascii?Q?oQUL4ceyU7BiGUj3GIwMjRk0FMhe/2jBGu6V+vaPa5uTPgMzJ3/W7x00fkJV?=
 =?us-ascii?Q?HZ87N3rDOW9Cu+tZIdnPBbm03mn5hFm4yrEUPjNhGpuzoO3/fPDOxtHBLo+2?=
 =?us-ascii?Q?68v1hZOi7ELnnnbKu7jTMCXpEODlnXEGQCi45Z4RHG+BKBhEr1HN1cRdL7Bg?=
 =?us-ascii?Q?vKjnrYlFOWX62lZltm/7R1A0t8IOJavOvWpc/tRwXDOtedlTD/eHz6ahAeEV?=
 =?us-ascii?Q?a+Dytmae/yUP/lzzVqVIniE8D5JGCugRQzv52t8boHaW0+X1238xsSk4VnGH?=
 =?us-ascii?Q?2zo3vvlHa3itqBYgUB3boFpC4bdEBXCeg0TjOUSfeSeRP5lv2KtrrVSpWSDE?=
 =?us-ascii?Q?YqOtmseZXCTFDyYUvlgWdEMKsPECEzKcxegPyEcbm395fBcjgBXBCuK0vV10?=
 =?us-ascii?Q?of8TgHDVYWwUnm44ofcSVNGOXw/1t4NEx8SAyk8vLJZZL47aGU2X3Kh9RmmI?=
 =?us-ascii?Q?ek58tUFZ+8ehCwNuR+03SWhSbUwgAYtq7r+8KRg0CPbpew8rmehZN9YH99da?=
 =?us-ascii?Q?aYMheQuPwww5cVJy54h8Gu+SEnVhneq9te3Xxe/4Pq0MWePWJquo+mbpXSHz?=
 =?us-ascii?Q?varpMpOeMEP3FZscPcahTa2wVxzVbWHASRIhwmtK9ENZqHHbuNtI1TIFuGDO?=
 =?us-ascii?Q?GmQvG7ZREQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6727cca6-134c-4696-900b-08df52867cc4
X-MS-Exchange-CrossTenant-AuthSource: LY0PR12MB727857.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 04:16:08.5893
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iu5bO9uEY0nQrueixwOpybzBb09B+vbl9jEnIFOQuelpfOVb+UKi+B9e8pBuE/IeHcv4S57QpXZg1xQeIKZjvQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB5602

Register cxl_reset with the PCI reset-method interface and place it before
FLR, which does not reset CXL.cache or CXL.mem protocol state.

Return -ENOTTY when device capabilities or function scope do not permit a
reset, so that the next method is tried. Refuse with another error when
cached HDM state or required cache synchronization cannot make the reset
safe, since FLR would not reset the CXL state.

Signed-off-by: Srirangan Madhavan <smadhavan@nvidia.com>
Reviewed-by: Richard Cheng <icheng@nvidia.com>

---
Changes in v18:
- Return -ENOTTY only when the device or its function scope does not
  permit CXL Reset. Refuse with another error when cached HDM state or
  cache synchronization cannot make it safe, so a refused reset no longer
  falls back to FLR, which would not reset the CXL state (Sashiko)
  https://sashiko.dev/#/patchset/20261105185917.2667656-1-smadhavan@nvidia.com?part=13
---
 drivers/pci/cxl.c   | 10 ++++++++--
 drivers/pci/pci.c   |  1 +
 include/linux/pci.h |  2 +-
 3 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/cxl.c b/drivers/pci/cxl.c
index 1053aa2f6607..cc2d5a4f67df 100644
--- a/drivers/pci/cxl.c
+++ b/drivers/pci/cxl.c
@@ -814,7 +814,7 @@ int cxl_reset_function(struct pci_dev *pdev, bool probe)
 
 	rc = cxl_pci_device_dvsec(pdev, &dvsec, &cap);
 	if (rc)
-		return rc;
+		return probe ? -ENOTTY : rc;
 	if (!(cap & PCI_DVSEC_CXL_CACHE_CAPABLE) ||
 	    !(cap & PCI_DVSEC_CXL_MEM_CAPABLE) ||
 	    !(cap & PCI_DVSEC_CXL_RST_CAPABLE) ||
@@ -823,7 +823,7 @@ int cxl_reset_function(struct pci_dev *pdev, bool probe)
 
 	rc = cxl_pci_read_config_word(pdev, dvsec + PCI_DVSEC_CXL_CTRL, &ctrl);
 	if (rc)
-		return rc;
+		return probe ? -ENOTTY : rc;
 	if (!(ctrl & PCI_DVSEC_CXL_CACHE_ENABLE) ||
 	    !(ctrl & PCI_DVSEC_CXL_MEM_ENABLE))
 		return -ENOTTY;
@@ -831,5 +831,11 @@ int cxl_reset_function(struct pci_dev *pdev, bool probe)
 	if (probe)
 		return 0;
 
+	/* Raw reset callers may not have saved the PCI state needed for restore. */
+	if (!pdev->state_saved) {
+		pci_err(pdev, "CXL reset requires saved PCI state\n");
+		return -EINVAL;
+	}
+
 	return cxl_reset_execute(pdev, dvsec, cap);
 }
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 5a8338340d23..9ab647719c9f 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5204,6 +5204,7 @@ const struct pci_reset_fn_method pci_reset_fn_methods[] = {
 	{ },
 	{ pci_dev_specific_reset, .name = "device_specific" },
 	{ pci_dev_acpi_reset, .name = "acpi" },
+	{ cxl_reset_function, .name = "cxl_reset" },
 	{ pcie_reset_flr, .name = "flr" },
 	{ pci_af_flr, .name = "af_flr" },
 	{ pci_pm_reset, .name = "pm" },
diff --git a/include/linux/pci.h b/include/linux/pci.h
index f62aab652770..6dba622430f4 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -52,7 +52,7 @@
 			       PCI_STATUS_PARITY)
 
 /* Number of reset methods used in pci_reset_fn_methods array in pci.c */
-#define PCI_NUM_RESET_METHODS 8
+#define PCI_NUM_RESET_METHODS 9
 
 #define PCI_RESET_PROBE		true
 #define PCI_RESET_DO_RESET	false
-- 
2.43.0

