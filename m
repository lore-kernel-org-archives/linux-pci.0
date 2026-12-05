Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796444148;
	b=y6/HbPzbRyKfdIqqAekunTr/GQzsgD6htup7k9Q/5/9OZKjklrH3Vo9jeP26kyYfIbaW
	 LaO5qnL4qCTl4lLMKdZQBF6nwQDJg/dxm0XZQaQsSlevNMyc7Yh1bEoktTA73TJMGrQNq
	 dHTbLQUaehEEjjNRSUxY/mUcnIImzkWfyhNCV3xjiKbVC2TXNBwGbCyMy6deo6S/Hjtan
	 cInpAffMnbtE3xto0EydQBySRU4CdEJm2Uy5Y8+VwtTymzRo5H4xD6a0nctt8AGZfyi6w
	 aLy8jiVUZSMCA7AGfjuC6IdDdmc+uOjOeC/mrwAKxeHNL3p1oSZNC2NM2V21NXPZRfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444148;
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
	bh=S3eEZBww+l1Gh1vnsF1Oubi6+wZspQxDOV8tZk7oDHI=;
	b=doy8SuqMyyMVbS0f6xnAjsOouOWflpV3iFVXa/tp7qZaFbdLMB7HONIrZZsE1+2YiTcy
	 t5f9V1bp9KOf70g62YVODrMttPolVF0/1kvQysUdjTtJ8A4d71ai3kir2wpZeSksClPtC
	 tcEG21obQymlmhRH5fQ8O012qwC/ZBOLgY8XvJWnx2+Op/FGwe/R2H+qM1aWyttDvvr2g
	 cpICcaL1TV0RngrqS6cwHdNbSgUkArwhH8o7HUYbggmJYF4LpCg+ejwHqm4GJjzmifQs4
	 etVBjlmM0kV0iG3GAylvO4h6Dm1JpevJ+Bth4TAHBxSIG6JerwA01PGqm1j/YOfwO8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sX425UZu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.67
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012067.outbound.protection.outlook.com [40.107.200.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB40606A338;
	Sat,  5 Dec 2026 04:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BB40606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sX425UZu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E8y8G5s1rXXkDORdQqp/nu64QnPiWI9+SAiniQ85bfpcHgZEboSmf2GdhEXOONuWJ+VEwhAUIMJ0kP4quY8Hjpgz0I7TjpO6sF02vnMPi7MIRoLedj9uPgfJglR2d63TFEFRwLXbCBk7iewJTQCCjr5jPEavOKMKLcwDHWDeblcYccmM+xLaosVbRPacbohRudyU84IeGqguRp68UW4GT20S2kxX9KCfPTSN2WrrLCi1hLtiD6n8h/vhttB+Fu1XrjawXP2lwHYezOn2kuY3KhOxNibs9YZidMxGwneFksNl8vDrPNmgEiRJuUKjyKR2ohbbXa3ZOJufHPWZSQF8+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S3eEZBww+l1Gh1vnsF1Oubi6+wZspQxDOV8tZk7oDHI=;
 b=HuuZ5GYvv/FLjT+OHkUG/YjnQBogeEWq76tDL+h7U3jOm0z2M0tiaBILbFr12YPloDbVcvZQ1JICZkuARZ+Dszt6pVoO/ZuY+2aabvu54XAJxGPi4FrvWAtgcUV+E4xQMQv/pHwofmJZ4yd7NEVlMmPJmJu2EIcifdqmIH8EyD3m30TLelks4MVClT3aGXNc4TqusDRfllHjaVUWdAOP06M0QwZ1aFm3qIu1w2JaxIasc21Ft9Fx0D7eszWyz6a9jS+xZR5Si49PB9IJPH6UBOuZ2nMdURUsUFUa8AYiXVwiB2B36j1RACrwBNyGWgoo9IBCiDYuywwkjRpZ84hmTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S3eEZBww+l1Gh1vnsF1Oubi6+wZspQxDOV8tZk7oDHI=;
 b=sX425UZuR6TS1ZAS5GQtDyWsvpvZ2NK8JaxVgcHU4suGGHa86Oy3QnsxgFdOcbXgVqH9Jg2LsG28z98ZgAuKM53gvEwFEQIEGBUSFNPoc5p2I0ka57J/XygQLxkPmKZtA7RqCdjQx02YUOn+HR3R/Ep9aVZYCBwrcuPntwF1/WWv4FFGjpfTrm8yZn5U3bBchFVPg893NMEGM6dLPXHTQezvYT8lx278NQjPQs/sKkFUC1FCOyty4ZbFbegm8JORqHUKXR0dwrJGpv2YcB4WxJ8YKCNJ/+0BXlDIjdwE5FKNIYztCWx89Qey/fUP8XZYyfRSfAG5Jyw5xTfxATGdJg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DSVPR12MB827618.namprd12.prod.outlook.com (2603:10b6:8:3e5::24)
 by MW4PR12MB5602.namprd12.prod.outlook.com (2603:10b6:303:169::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Sat, 5 Dec
 2026 04:15:44 +0000
Received: from DSVPR12MB827618.namprd12.prod.outlook.com
 ([fe80::c673:6b00:5b48:b56f]) by DSVPR12MB827618.namprd12.prod.outlook.com
 ([fe80::c673:6b00:5b48:b56f%5]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 04:15:44 +0000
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
Subject: [PATCH v18 10/19] cxl: Build register block helpers into the kernel
Date: Sat,  5 Dec 2026 04:14:44 +0000
Message-ID: <20261205041453.3946529-11-smadhavan@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205041453.3946529-1-smadhavan@nvidia.com>
References: <20261205041453.3946529-1-smadhavan@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0067.namprd13.prod.outlook.com
 (2603:10b6:a03:2c4::12) To DSVPR12MB827618.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 4467900f-642a-40e2-404d-08df52866e65
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|921020|260925021911599003|10067099003|260925022911599003|11063799006|56012099006|261102123227099003|261021121427099003|261021123027099003|261102130727099003|261009223027099003|260925021311599003|261026121527099003|261022075727099003|18002099003|6133799003|22082099003;
X-Microsoft-Antispam-Message-Info:
	FxH57KfAzfbo7cRSQ5zVaqhfDRq3PwxieSo8afVNAOeBVfQIa2/6DpwJO5FRK92UvV3lAFTwjfYd+rogPXZStoVZR6I0K7dy7P/sB0oxya83Idf+tYGoOHTYXQ5p1LPOpiGNqwU36jCy4ENf0xg8nD0tkN9FdfEnSKWda/7jRpUtu6AEbmmUqbq9PHiTRfjB451B1POTFlA1Qb3pwz54mHKVg1YBqOTiqG1n2pagBoL5d4DgFT26Q0JtnrzJnXVoyX+Iz2U29vZxu/m2QnOWuqt84/wu4OkgJQo798D0LPs8ekoAN5907457pfs3UOQLhREPQCeig6xuyp7em/5Mm60huwOAJ8oS5E3VCUcoZLiWgmAu4R+3H+ZLAf4ydlIEYNiwb9gxaFF53k2MkH7G4JpMN+liDDwTw3/iycw/q58sjyca4CtAfm+job3662RpkjVqQdBEak/V4jiGSnEj4OSrQ1aIel9fHO3W/XdrXrIS4TsFC7EWCYCzMrCwj3VsVqTdHLprYlQEU3FodoK4ZBHnCawWR6AtcS3Q0BVxJmCwFPQCjqx+G7WqikOp4ZlfK0xl7j6fDhbMu3+6mMMcagx6TuESYEgqn+qiWuk4w1wazhAvLKO9+RvFDiN5c+CxXsmLhmfcPBfv82TIAq70CR4qkPMWR1dCq5SPqAn4jixLOCj7IxF3CgNyEWt+I3ny8nqBPdsjN/GACEpYDBqT3A==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSVPR12MB827618.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(921020)(260925021911599003)(10067099003)(260925022911599003)(11063799006)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261102130727099003)(261009223027099003)(260925021311599003)(261026121527099003)(261022075727099003)(18002099003)(6133799003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ejCLMYBj8FM7ZagKz4PZvzGdeyqP9+RGbt18rM0mLAPu00fpj3dhiePf/+Sd?=
 =?us-ascii?Q?WjwWNNd1hiZ8vHBB10hPHrldb866pz2zxoLEtcDzhQMh+20QHI7Vk8JLs7re?=
 =?us-ascii?Q?R0HKgRq8NAdEfM4T8eZVwe/ciSkv4Gg6t4pZ8tP6B/sBeKKPysLTN0+4DmWL?=
 =?us-ascii?Q?jDcRtCgt/7AgKVrH6VfReXbp5sv/93yqW5OetY/7uo8rIEQY4F3MYVV94EKV?=
 =?us-ascii?Q?7RTA+TGOCBnZIOUrjYQGmAJ3ovY+XfAqi24ZrtPLJaXiI+A2g36HEmpsTqKm?=
 =?us-ascii?Q?0oozzSDe3JMMhgeNp52mVCleZf/iW08ujb10vXkl9la5YAPR0PiuY5dVA+DB?=
 =?us-ascii?Q?qzUOPxfzqaNLBhwNjWMU+7GRZo4Aos/0dVGxuaDMatEL8/jqZhN6mMeAAmQG?=
 =?us-ascii?Q?PWHSfWRtVNtcsGec94ygEo1xF6rx6zYAncp3mRqDf9IMUNeI5CXqfNjWnSEN?=
 =?us-ascii?Q?mmh6FQ/kUFDm9xL/1JKUAJpiT5aUeF1BcTwfRfKzcPhuLycAUSZsxMbHuSg7?=
 =?us-ascii?Q?d1ZKp1jRpQ77Wzazb0EJ2spqVd0atjcH5SJiRZPgXZe+tp5MOURDCGfYtFnu?=
 =?us-ascii?Q?XVDUh5IQs1WVydBqDqjAfVtOcvliz5vl+qAHxuPSMfJ6tV3Y9sKw+XlGecBy?=
 =?us-ascii?Q?sezuV+TsIY2p7o2uX1JzydKQSytAg6VQGVqzqXEZCm/F9iUfVOsKAf6D8iTy?=
 =?us-ascii?Q?Pc5LdKsSOBC0oL28TiVygFPXrGvi6vczHjilk7laUDsqpvXrqY57pT6zxoai?=
 =?us-ascii?Q?av2IzHHI4sHRMkVwRozFoDoccoKCzEZF+W50T+hy3nxBQLaGelODxQ3nez56?=
 =?us-ascii?Q?FKYdvakBzuKKqLvrt60KbI5qaxT8NTiTrDzNkeFy+iizOLI8LtJO6OWUhTA9?=
 =?us-ascii?Q?LcLTuxsYRUZzQBb6egJlifKVdS6h0HsXQySDOlpBPOVNCtWGr70gE1YXqS7o?=
 =?us-ascii?Q?NePCQhzl6QibQBScc9N/bt6slIUq6SVlKlVOPF8laqRSy58Irp/x28qeQHj2?=
 =?us-ascii?Q?DMlTizxlaLhS+fxWqUJkMPAo/TV29btx1VywnpYkgRfWyUSoVeF7ZKp5RuTI?=
 =?us-ascii?Q?5oTBmXOAXjFIHYL++sCQp5PGXO6XV9uNbaZMlaE0iS8zex24V0Md9HUvultd?=
 =?us-ascii?Q?CbqIOgEn494djNx5CpISLsep18+iAnywkfcN0YZqUV1BL6f1Z1Fz3iE+zZm5?=
 =?us-ascii?Q?kVP7/bFgHVwxuHCpp3d6dBhEf2XL614QP6KRErUNUzhtr+E0xN2IfPD8h+Ez?=
 =?us-ascii?Q?TFUiFvB4HJmX0fs7lTtx0vSfd0i249K95jGm3PFc3sEkAENPux86NjuF+rvf?=
 =?us-ascii?Q?uGJZkp7fHki9Del06xXfxq6/0v2DiXwXc0T71vAWOrr8TyIlyq4Q8gkWKzx2?=
 =?us-ascii?Q?BOucasFFmBdQZhNIw8PeBSUyqudgbgF4GwUzwAY0ZpjwfIfdsb4Yu1SVJVPg?=
 =?us-ascii?Q?CgfQeU09HjpFt2uveFu1+5TxUASPcK0xeOEt5US65TWygn072OnNYEszUlVi?=
 =?us-ascii?Q?dEmfcmDwjaq8PNNit2Gfkz7D54N1afKd7Gw3QAiWWBWHPX10T/ji633mx59d?=
 =?us-ascii?Q?jjpCO+AZ9HYsAhfFhGXIyv3rucwXkrq/6VrCcIJoMSo9O2uuB3dG2VGgyeYH?=
 =?us-ascii?Q?ZneDMnuAmimuTDTUZiUHsnhzb0wDOsSMeUUD+orIop3V8hOeGn15gXQwBx31?=
 =?us-ascii?Q?nWD0M9pKbuGPagwSAZFG95uzNfN6b+7yq2SQUaxfDS3wnZI9crL4AGPDaooi?=
 =?us-ascii?Q?TaOyF/S45g=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4467900f-642a-40e2-404d-08df52866e65
X-MS-Exchange-CrossTenant-AuthSource: DSVPR12MB827618.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 04:15:44.2242
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nmLegZQ8gVDF8WzuWzmpab/x/zbnmAJwMmgDXTyK5i2JQsRlVeLthX33AiJk2saOGAOuHIwX4RmBPX+qb0Xhvg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB5602

Build register discovery with the built-in HDM helpers so PCI enumeration
can use it even when cxl_core is modular. Export the interfaces used by
cxl_core.

Signed-off-by: Srirangan Madhavan <smadhavan@nvidia.com>
Reviewed-by: Richard Cheng <icheng@nvidia.com>

---
Changes in v18:
- Keep only the built-in register helper changes here; the BAR/offset
  fields and cxl_dvsec_hdm_count_valid() move to the patch that uses them,
  and the exports use EXPORT_SYMBOL_FOR_MODULES() (Dave Jiang)
---
 drivers/cxl/core/Makefile | 3 +--
 drivers/cxl/core/regs.c   | 4 ++++
 drivers/cxl/cxl.h         | 3 ---
 include/cxl/pci.h         | 3 +++
 tools/testing/cxl/Kbuild  | 1 -
 5 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/cxl/core/Makefile b/drivers/cxl/core/Makefile
index d2814c65f431..c48a1d67b8bf 100644
--- a/drivers/cxl/core/Makefile
+++ b/drivers/cxl/core/Makefile
@@ -1,6 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0
 obj-$(CONFIG_CXL_BUS) += cxl_core.o
-obj-$(subst m,y,$(CONFIG_CXL_BUS)) += hdm_regs.o hdm_state.o
+obj-$(subst m,y,$(CONFIG_CXL_BUS)) += hdm_regs.o hdm_state.o regs.o
 obj-$(CONFIG_CXL_SUSPEND) += suspend.o
 obj-$(CONFIG_CXL_KUNIT_TEST) += tests/
 
@@ -9,7 +9,6 @@ CFLAGS_trace.o = -DTRACE_INCLUDE_PATH=. -I$(src)
 
 cxl_core-y := port.o
 cxl_core-y += pmem.o
-cxl_core-y += regs.o
 cxl_core-y += memdev.o
 cxl_core-y += mbox.o
 cxl_core-y += pci.o
diff --git a/drivers/cxl/core/regs.c b/drivers/cxl/core/regs.c
index 41416fa2ce4a..ef7c236b846c 100644
--- a/drivers/cxl/core/regs.c
+++ b/drivers/cxl/core/regs.c
@@ -200,6 +200,7 @@ void __iomem *devm_cxl_iomap_block(struct device *dev, resource_size_t addr,
 
 	return ret_val;
 }
+EXPORT_SYMBOL_FOR_MODULES(devm_cxl_iomap_block, "cxl_core");
 
 int cxl_map_component_regs(const struct cxl_register_map *map,
 			   struct cxl_component_regs *regs,
@@ -532,6 +533,7 @@ u16 cxl_rcrb_to_aer(struct device *dev, resource_size_t rcrb)
 
 	return offset;
 }
+EXPORT_SYMBOL_FOR_MODULES(cxl_rcrb_to_aer, "cxl_core");
 
 static resource_size_t cxl_rcrb_to_linkcap(struct device *dev, struct cxl_dport *dport)
 {
@@ -648,6 +650,7 @@ resource_size_t __rcrb_to_component(struct device *dev, struct cxl_rcrb_info *ri
 
 	return component_reg_phys;
 }
+EXPORT_SYMBOL_FOR_MODULES(__rcrb_to_component, "cxl_core");
 
 resource_size_t cxl_rcd_component_reg_phys(struct device *dev,
 					   struct cxl_dport *dport)
@@ -656,3 +659,4 @@ resource_size_t cxl_rcd_component_reg_phys(struct device *dev,
 		return CXL_RESOURCE_NONE;
 	return __rcrb_to_component(dev, &dport->rcrb, CXL_RCRB_UPSTREAM);
 }
+EXPORT_SYMBOL_FOR_MODULES(cxl_rcd_component_reg_phys, "cxl_core");
diff --git a/drivers/cxl/cxl.h b/drivers/cxl/cxl.h
index 9575ecd27ed8..9f8eb2cb4fcc 100644
--- a/drivers/cxl/cxl.h
+++ b/drivers/cxl/cxl.h
@@ -245,9 +245,6 @@ enum cxl_regloc_type;
 int cxl_count_regblock(struct pci_dev *pdev, enum cxl_regloc_type type);
 int cxl_find_regblock_instance(struct pci_dev *pdev, enum cxl_regloc_type type,
 			       struct cxl_register_map *map, unsigned int index);
-int cxl_find_regblock(struct pci_dev *pdev, enum cxl_regloc_type type,
-		      struct cxl_register_map *map);
-int cxl_setup_regs(struct cxl_register_map *map);
 struct cxl_dport;
 int cxl_dport_map_rcd_linkcap(struct pci_dev *pdev, struct cxl_dport *dport);
 
diff --git a/include/cxl/pci.h b/include/cxl/pci.h
index 3e0000015871..ba7a4ab9c458 100644
--- a/include/cxl/pci.h
+++ b/include/cxl/pci.h
@@ -19,4 +19,7 @@ struct pci_dev;
 
 int cxl_pci_setup_regs(struct pci_dev *pdev, enum cxl_regloc_type type,
 		       struct cxl_register_map *map);
+int cxl_find_regblock(struct pci_dev *pdev, enum cxl_regloc_type type,
+		      struct cxl_register_map *map);
+int cxl_setup_regs(struct cxl_register_map *map);
 #endif
diff --git a/tools/testing/cxl/Kbuild b/tools/testing/cxl/Kbuild
index e49ce644b4b1..446e571cf6d7 100644
--- a/tools/testing/cxl/Kbuild
+++ b/tools/testing/cxl/Kbuild
@@ -59,7 +59,6 @@ obj-m += cxl_core.o
 
 cxl_core-y := $(CXL_CORE_SRC)/port.o
 cxl_core-y += $(CXL_CORE_SRC)/pmem.o
-cxl_core-y += $(CXL_CORE_SRC)/regs.o
 cxl_core-y += $(CXL_CORE_SRC)/memdev.o
 cxl_core-y += $(CXL_CORE_SRC)/mbox.o
 cxl_core-y += $(CXL_CORE_SRC)/pci.o
-- 
2.43.0

