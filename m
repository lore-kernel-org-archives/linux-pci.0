Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796444134;
	b=y8Qdwi28fX0rfW2lFJbbjm4WyWq9XQ1Bw+iXvQyF0VPam3GAeM7Cl1LiUQlsfu8047rU
	 XQ/lcqG762mcuLHHdJ7sOLX++QW/RDGdGlNAgzm2hNXJozZyn3Ap/BCIleBGaemuy+wmp
	 qCzH+zKmmS336gGsWrxNVvV4UbM+OgArHKAaxdibTEvzsQgIA5YHlEiR2AWH+QLzSg8Og
	 ER0RD6Cx4tQ4cK6gzd7bwHyqdS3iGTfnUPbjPsI5NVRWj+2m28w0PSJKwKG6/o7mF0l+r
	 qVyrG3K7TgtcD/A1SC935AEuuQy9JUZpylhlOWUuJobAaiIItkFTN8ZFXV4Q62IvCkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444134;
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
	bh=mUv8GCbT5IjrmIVq5At4oUKwK/CmCXBvIDaECprlbKI=;
	b=vN6jvRbJEkpgC1m4/d0S5t9JD4e68/+f7LIZKyBej+dDSAmJc4PIM2/GdEWLcbV3XEQo
	 /SriS174TdEH0fu2JWBQeV8MHf51zhYoG6wOp2+6e/PjtqFkjTO01tQTWiDtbId51LXJV
	 AwDLyaIokJu9bRY2I71dIAVt2h8mz/dFznLMGKqmHFMU2jUAoPwglC5XYlTWLIpWc2O0d
	 ssdqv3j0M5SGlXyl7cyxnS6XOxGPuNbyj89wZYGBR21QhluBIF4GNYFIKSHjSebe3Rq1+
	 ibMtcWnno/ZaJtlUI1kXL0QyCnb6B3RisWGHaEEs0SUj//0vQHSPVR0bogsX7nwWNSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OzUlIe+i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.45
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011045.outbound.protection.outlook.com [52.101.52.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D31606A335;
	Sat,  5 Dec 2026 04:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79D31606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OzUlIe+i
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ykB6MvDdNk5XIP0K0ZKGDaOCzLiRxBQ9fOWHC3zqsEqW6Wt+21ISw3Dzepuhs+yEwtBptvgd0cQQC0XpUqIyIOM3x+QuwlApi0BXjDLti0ilLrbV3Ena2SK/AL20jq7BXF6H0oQPbEr83ABeOxwAfMQ4h72UeNXVtXQxcJbK/0+TsLFl+8rHANEa41GLgyL0Z6RWvX5nG7USpzZthr5jjadO3cGEycjc9z6aMLmYmvn/2UQpq3HuDMhLVJ1yZYZnwGhBuz1c7XzsuyLvn3AavJH7Hgc7Mg5dnDzNTYBhe6SDdygvK2fOB/nXLRWMKgzDfDQ9IN4g+WAWnH/FohJAhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mUv8GCbT5IjrmIVq5At4oUKwK/CmCXBvIDaECprlbKI=;
 b=ALK0O0biMTUftKBTS2B7anyksp/T/3sI72+iB0awz8qrVkAxPDFPHxsMY/YDkYlFNe55jQTwmjtZtJAviDVbiyS8dGuvfNbxQMZmx+EjzhaQmuIsUr0ndkVZlV0HLWBf5kgWS10XbS5CIL+w8EmQjBXAwd58nEWzE/zrgQ/Sk9aIbJUWx6+dZai6DlYf9O20vTHplq6TUzMYhPSet4K1jGaVrnIe/3lSH7sU9hdLmWkAlVFJ8ltLQNfIUtuQeL6vc+y68qYoeye5UVNUFq1JWgM03QcBZljg/xMULvTDhHkcBRIFkHHKGs58iiAqQQSwavIU68v+HpVg1DaLIArgdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mUv8GCbT5IjrmIVq5At4oUKwK/CmCXBvIDaECprlbKI=;
 b=OzUlIe+is1r5nJux0Ht7gCESf35a30U/egNSS09a8NdMsFIl3HmS4bxYMbIzyz2CuFdwc9dzQmV4xy4FGGQuEPriwtEPl/qjK7/4piM/YKSL878LNW0emc04tFpu9I43fBhW5kXFDzXH3h1kVYaQL3WxNZXFBPy/vdSCku9lRlKWlkfEQBqJbRqDVS95CE1qsdDgcnPlSYl9giifR8BLLk/RKgtNbjjGNYND0iS7+qDB5YIuiI9T32h0LbXtkkPub3ni4Oe72VjulnJ8dNV152vUZr/wgGDD8h3DA2n0Tae4Cxv7Ej0AjZHIANX2hbWkFnduzeozdc/JGcJ/BCzyFw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DSVPR12MB827618.namprd12.prod.outlook.com (2603:10b6:8:3e5::24)
 by CY8PR12MB7489.namprd12.prod.outlook.com (2603:10b6:930:90::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 04:15:28 +0000
Received: from DSVPR12MB827618.namprd12.prod.outlook.com
 ([fe80::c673:6b00:5b48:b56f]) by DSVPR12MB827618.namprd12.prod.outlook.com
 ([fe80::c673:6b00:5b48:b56f%5]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 04:15:27 +0000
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
Subject: [PATCH v18 06/19] cxl: Move HDM decoder helpers to built-in code
Date: Sat,  5 Dec 2026 04:14:40 +0000
Message-ID: <20261205041453.3946529-7-smadhavan@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205041453.3946529-1-smadhavan@nvidia.com>
References: <20261205041453.3946529-1-smadhavan@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0127.namprd03.prod.outlook.com
 (2603:10b6:a03:33c::12) To LY0PR12MB727857.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: e6416171-a71e-4691-16a0-08df52866477
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|22082099003|18002099003|6133799003|921020|56012099006|11063799006|261009223027099003|10067099003|261102130727099003|261102123227099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261022113327099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	y6VGh9TzjlVKFIIOf6IxZ9T3x54D/GNTchkeg3KV2tcPVO7Pq8upouuT7oh0xmKUVr/JZUlZEiD948mHuPW3oqIP/rHrVzEyojkwlmgJtNn47DK2J6lL2N5hqYNOlabc211W3Xe/LXpFbcGzmh96HiznEOYasR8NVvZwh81FgJE6YmcJ7Mu5zzHIS4h8MIQg+7vHGWqd5wXhSc2udlm7FuV7fG3PjMT/HdRurniWS2eOxtcse3079MCCi3+12IKQNAXsRwlo3NvXSbam5El2EOsKwH9OV7D6TX8znSySJ5t4vwjcnPJ8alEZLef4bITDAxiq+UcZz7COiuBCrCaYbxY8hbjlDyq7pZ1sYvhrkyGpCYqjMQWf2IcIQsZQ4e9fB+I/XQew2yr/PZicwAJQgrf5+mm4M2Z9K+IXJeXpa26ArOiHBOJvf1euTEsS6cJYYeHo9Y0hsOn56S0g6WqUYpuU5eFoHOO65+9MaMzboeS+pV359/J75hPGyiEdxFRbtZhXQ0cMJfPTlm9j2nXzZrom3z1B/ewrSpwrqc1il8SDnR5BDYv8f1liz0xdmAPAAZiPklYFrUp0MjlCGtM0H7ycE7sSg63Mr8HOCWwHePc3o8ZoUsrXYgtU4DwsK1Z/jlDQdl6nzpdcpWPXFHlnGIyt7Nc9smTjWAaNJtQSQoR07Gxl0PCy/5Jv66bVzpT/8ROLpadK1i9YUUInzB/BDg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSVPR12MB827618.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(22082099003)(18002099003)(6133799003)(921020)(56012099006)(11063799006)(261009223027099003)(10067099003)(261102130727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022113327099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4/v8zA4MzL3aEgqhLp5ZCpvEZ2Xk+IhM3lBOn9VfZsHf69uQviFUnkmC0lK2?=
 =?us-ascii?Q?9pEbcUHSSomY9x6CCoU2seEwfcaztOip4gSZuoi7Hq1cVAY1tHTepyt2+jg4?=
 =?us-ascii?Q?jeVKEsfRjiosibFoe3S8sTmYuueqfLPrI8bInggaoiD6rs+U36M6LpzCUT5G?=
 =?us-ascii?Q?wn0uzwyspIELbgjqjytLxQk9jt+YANl3nj2M2/7p6gQJ+suWLrsnOVS0QlqY?=
 =?us-ascii?Q?FzPvOLvJBHNaf0pJL9D5jZ/hjfFyDTMeICONOO93tHmO5HqTlYLZdzBYs5n3?=
 =?us-ascii?Q?gqx20BA6fSAczOezH/3EwzD+LAsP3xnMeAxU44m9cZKCfs17hozS6ptFCpXC?=
 =?us-ascii?Q?ElHxaLEHRyH1mID7FPA1F+7s/ET3C9TwxXuap7jkUWPjc8ffZPkIUMqKl9Do?=
 =?us-ascii?Q?sO8nH7oA3LXvZeK1IWjObuIlkXZoVJne02FZcySJqQ1nruZxUxt0JyegDcIy?=
 =?us-ascii?Q?vVymbOoCBPjaiomfgo17PUHM3n2upj43IwXeL+/q/SsjQmGklBTBMU5ppMag?=
 =?us-ascii?Q?3dwu/qbVytRvEnwm1eEAThIXobRZBBSQz/z0OTtlBAOXWBf0QrobxGkVG88s?=
 =?us-ascii?Q?DS1W7EAda4ezlp+aDKBd8/ZdDoyoyiMEkmvgVIhWHasgWQieuQV6d7rwiih+?=
 =?us-ascii?Q?uX4yv5+01ORN8aZGpGixU0WOSDLwP+9ybXY4XlkLqYGhB5z8f1I8ToZ385ll?=
 =?us-ascii?Q?NWfyE8XAwyeZ9NAV7MsvgdluAXVe4gbQ08stl7PK10mnTtfpczPL+Jz0FLUX?=
 =?us-ascii?Q?XOWQDkyZpw3JZvClZocdhLl807NYPAjoage0u67E7+rIFx0EOZtNEeu2Pjvr?=
 =?us-ascii?Q?Z/z7NgQFsLNTG+F8D7gfHz2EpxLrWvLBoicIoSq/+eiOtwG/AI3wTin//USr?=
 =?us-ascii?Q?LaypjDdDZ1o7oqHlAS6h88NYaI6APhd3Fr+OZZEn/5DERJaUjidJbqEOu+c6?=
 =?us-ascii?Q?wkqcY0g/BOT91xpvU884kIXusvRLVgAr+2wnHlK9dumt27O3rpfVgnycNUta?=
 =?us-ascii?Q?hsGN9D0GUW6wR9Q449bq96M3sykIUkijoxN9yW5jU1AktubFyis/WvIO45T2?=
 =?us-ascii?Q?SFrxYANH/Atr+9Geb2Z671L3TGcBaCjxRn1ay2cnQUmNflgaM+UzmtjWgI6w?=
 =?us-ascii?Q?ZDUANGM+09tol/VG1+bnKtHb1RSBtayGnkUqlVtTQwM7NMENQ7RK8xoWGerf?=
 =?us-ascii?Q?9KyLRbC9hcB2XHoRaHggOEpZBYZdzp9e9Ju/UHCky7/sYhmqgQN94LyiWBwq?=
 =?us-ascii?Q?PPuQ1PJDJTKdSTA1uzrjf9OGuIghcJQi+dr23jbC8Hq12+2QQRE5p9ozCQfJ?=
 =?us-ascii?Q?xpNeFd2eCTLNk+UyePGHPNLTFvEd+VbxMDJWo3ewsj5GxS4LjkbM8HqL3CXa?=
 =?us-ascii?Q?Lg0STXoxxCHkfTzqM5DeayiZIoLleV0sdrFudty2rFusWDuipWWqjkBjyB3A?=
 =?us-ascii?Q?Yv07P0NDlTwn7JMv+SO5MU67xK8JPab404uMuKvWer7JrBGM8sDj2d5hpwKm?=
 =?us-ascii?Q?h3WN5q7tdQPptKihxVebOhtgE3RZZ9JVwS8PJr9NxB4jhYTmUGLsm4Q/0rao?=
 =?us-ascii?Q?8n8Th8dqMhGtZ1YF4LqOfYVfOKaQad+AfvP5NyML84U1SqVrk2s8pHfVFpth?=
 =?us-ascii?Q?+tIbi8YgEvmuQs8MIOpye9HMsC5x1xqNNqVDE+uFXmrrxMJ5lV8N9fzP0ylN?=
 =?us-ascii?Q?jrNj+8DTb/FsXUcSCuO9SrSfpbZj3fgSW9nCz0fgS4JRcj1G+d+W1eFQk/As?=
 =?us-ascii?Q?wLkbRqXq/Q=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e6416171-a71e-4691-16a0-08df52866477
X-MS-Exchange-CrossTenant-AuthSource: LY0PR12MB727857.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 04:15:27.8770
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6TgHF2LX1eMtUrp9McZm3atB9iKI+af2C6JAs6emNMmv/0SFIujGjc76JYl7YdfnBUr7x/mUa4TI0mk3IYhF7Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7489

The PCI core will restore HDM decoders after a reset, possibly while no
CXL driver is loaded, so it cannot call into cxl_core.

Move the HDM register programming helpers from hdm.c to hdm_regs.c and
build that file into the kernel whenever CXL_BUS is enabled, including
when CXL_BUS is modular. Export only the symbols that cxl_core uses.

Keep the DPA lock assertion in the normal decoder programming caller so
the register helpers do not depend on cxl_rwsem. Leave cxl_rwsem in
cxl_core until built-in cache management needs it.

Signed-off-by: Srirangan Madhavan <smadhavan@nvidia.com>
Reviewed-by: Dave Jiang <dave.jiang@intel.com>
Reviewed-by: Li Ming <ming.li@zohomail.com>
Reviewed-by: Richard Cheng <icheng@nvidia.com>

---
Reference branch: https://git.kernel.org/pub/scm/linux/kernel/git/djiang/linux.git/commit/?id=e0b476ea99567fb5aa416eac0cf61bca20724880
---
 drivers/cxl/core/Makefile   |   1 +
 drivers/cxl/core/hdm.c      | 102 +------------------------------
 drivers/cxl/core/hdm_regs.c | 118 ++++++++++++++++++++++++++++++++++++
 3 files changed, 121 insertions(+), 100 deletions(-)
 create mode 100644 drivers/cxl/core/hdm_regs.c

diff --git a/drivers/cxl/core/Makefile b/drivers/cxl/core/Makefile
index b2627933b7fb..4236908a1095 100644
--- a/drivers/cxl/core/Makefile
+++ b/drivers/cxl/core/Makefile
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0
 obj-$(CONFIG_CXL_BUS) += cxl_core.o
+obj-$(subst m,y,$(CONFIG_CXL_BUS)) += hdm_regs.o
 obj-$(CONFIG_CXL_SUSPEND) += suspend.o
 obj-$(CONFIG_CXL_KUNIT_TEST) += tests/
 
diff --git a/drivers/cxl/core/hdm.c b/drivers/cxl/core/hdm.c
index 89261ec3595f..c243a0f5fa08 100644
--- a/drivers/cxl/core/hdm.c
+++ b/drivers/cxl/core/hdm.c
@@ -733,35 +733,6 @@ int cxl_dpa_alloc(struct cxl_endpoint_decoder *cxled, u64 size)
 	return devm_add_action_or_reset(&port->dev, cxl_dpa_release, cxled);
 }
 
-static void cxld_set_interleave(const struct cxl_decoder_config *config, u32 *ctrl)
-{
-	u16 eig;
-	u8 eiw;
-
-	/*
-	 * Input validation ensures these warns never fire, but otherwise
-	 * suppress unititalized variable usage warnings.
-	 */
-	if (WARN_ONCE(ways_to_eiw(config->interleave_ways, &eiw),
-		      "invalid interleave_ways: %d\n", config->interleave_ways))
-		return;
-	if (WARN_ONCE(granularity_to_eig(config->interleave_granularity, &eig),
-		      "invalid interleave_granularity: %d\n",
-		      config->interleave_granularity))
-		return;
-
-	u32p_replace_bits(ctrl, eig, CXL_HDM_DECODER0_CTRL_IG_MASK);
-	u32p_replace_bits(ctrl, eiw, CXL_HDM_DECODER0_CTRL_IW_MASK);
-	*ctrl |= CXL_HDM_DECODER0_CTRL_COMMIT;
-}
-
-static void cxld_set_type(const struct cxl_decoder_config *config, u32 *ctrl)
-{
-	u32p_replace_bits(ctrl,
-			  !!(config->target_type == CXL_DECODER_HOSTONLYMEM),
-			  CXL_HDM_DECODER0_CTRL_HOSTONLY);
-}
-
 static void cxlsd_set_targets(struct cxl_switch_decoder *cxlsd, u64 *tgt)
 {
 	struct cxl_dport **t = &cxlsd->target[0];
@@ -784,77 +755,6 @@ static void cxlsd_set_targets(struct cxl_switch_decoder *cxlsd, u64 *tgt)
 		*tgt |= FIELD_PREP(GENMASK_ULL(63, 56), t[7]->port_id);
 }
 
-/*
- * Per CXL 2.0 8.2.5.12.20 Committing Decoder Programming, hardware must set
- * committed or error within 10ms, but just be generous with 20ms to account for
- * clock skew and other marginal behavior
- */
-#define COMMIT_TIMEOUT_MS 20
-int cxld_await_commit(void __iomem *hdm, int id)
-{
-	u32 ctrl;
-	int i;
-
-	for (i = 0; i < COMMIT_TIMEOUT_MS; i++) {
-		ctrl = readl(hdm + CXL_HDM_DECODER0_CTRL_OFFSET(id));
-		if (FIELD_GET(CXL_HDM_DECODER0_CTRL_COMMIT_ERROR, ctrl)) {
-			ctrl &= ~CXL_HDM_DECODER0_CTRL_COMMIT;
-			writel(ctrl, hdm + CXL_HDM_DECODER0_CTRL_OFFSET(id));
-			return -EIO;
-		}
-		if (FIELD_GET(CXL_HDM_DECODER0_CTRL_COMMITTED, ctrl))
-			return 0;
-		fsleep(1000);
-	}
-
-	return -ETIMEDOUT;
-}
-
-static u32 cxl_hdm_write_range(void __iomem *hdm,
-			       const struct cxl_decoder_config *config)
-{
-	u64 size = range_len(&config->hpa_range);
-	u64 base = config->hpa_range.start;
-	int id = config->id;
-	u32 ctrl;
-
-	ctrl = readl(hdm + CXL_HDM_DECODER0_CTRL_OFFSET(id));
-	cxld_set_interleave(config, &ctrl);
-	cxld_set_type(config, &ctrl);
-
-	writel(upper_32_bits(base), hdm + CXL_HDM_DECODER0_BASE_HIGH_OFFSET(id));
-	writel(lower_32_bits(base), hdm + CXL_HDM_DECODER0_BASE_LOW_OFFSET(id));
-	writel(upper_32_bits(size), hdm + CXL_HDM_DECODER0_SIZE_HIGH_OFFSET(id));
-	writel(lower_32_bits(size), hdm + CXL_HDM_DECODER0_SIZE_LOW_OFFSET(id));
-	return ctrl;
-}
-
-void cxl_commit_start_endpoint(const struct cxl_endpoint_decoder_settings *settings,
-			       void __iomem *hdm)
-{
-	int id = settings->config.id;
-	u32 ctrl;
-
-	lockdep_assert_held(&cxl_rwsem.dpa);
-	ctrl = cxl_hdm_write_range(hdm, &settings->config);
-	writel(upper_32_bits(settings->skip), hdm + CXL_HDM_DECODER0_SKIP_HIGH(id));
-	writel(lower_32_bits(settings->skip), hdm + CXL_HDM_DECODER0_SKIP_LOW(id));
-	writel(ctrl, hdm + CXL_HDM_DECODER0_CTRL_OFFSET(id));
-}
-
-void cxl_commit_start_switch(const struct cxl_decoder_config *config,
-			     u64 targets, void __iomem *hdm)
-{
-	int id = config->id;
-	u32 ctrl;
-
-	lockdep_assert_held(&cxl_rwsem.dpa);
-	ctrl = cxl_hdm_write_range(hdm, config);
-	writel(upper_32_bits(targets), hdm + CXL_HDM_DECODER0_TL_HIGH(id));
-	writel(lower_32_bits(targets), hdm + CXL_HDM_DECODER0_TL_LOW(id));
-	writel(ctrl, hdm + CXL_HDM_DECODER0_CTRL_OFFSET(id));
-}
-
 static void
 cxl_endpoint_decoder_snapshot(struct cxl_endpoint_decoder *cxled,
 			      struct cxl_endpoint_decoder_settings *settings)
@@ -871,6 +771,8 @@ static void setup_hw_decoder(struct cxl_decoder *cxld, void __iomem *hdm)
 {
 	struct cxl_endpoint_decoder_settings settings;
 
+	lockdep_assert_held(&cxl_rwsem.dpa);
+
 	if (is_switch_decoder(&cxld->dev)) {
 		struct cxl_switch_decoder *cxlsd =
 			to_cxl_switch_decoder(&cxld->dev);
diff --git a/drivers/cxl/core/hdm_regs.c b/drivers/cxl/core/hdm_regs.c
new file mode 100644
index 000000000000..53d2f236e49c
--- /dev/null
+++ b/drivers/cxl/core/hdm_regs.c
@@ -0,0 +1,118 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (c) 2026 NVIDIA Corporation & Affiliates */
+#include <linux/delay.h>
+#include <linux/bug.h>
+#include <linux/errno.h>
+#include <linux/export.h>
+#include <linux/kernel.h>
+
+#include <cxl/hdm.h>
+
+#include "cxl.h"
+#include "core.h"
+
+/*
+ * HDM decoder register helpers are built in whenever CXL_BUS is enabled,
+ * including when cxl_core is modular. Callers provide any required locking.
+ */
+
+static void cxld_set_interleave(const struct cxl_decoder_config *config, u32 *ctrl)
+{
+	u16 eig;
+	u8 eiw;
+
+	/*
+	 * Input validation ensures these warns never fire, but otherwise
+	 * suppress unititalized variable usage warnings.
+	 */
+	if (WARN_ONCE(ways_to_eiw(config->interleave_ways, &eiw),
+		      "invalid interleave_ways: %d\n", config->interleave_ways))
+		return;
+	if (WARN_ONCE(granularity_to_eig(config->interleave_granularity, &eig),
+		      "invalid interleave_granularity: %d\n",
+		      config->interleave_granularity))
+		return;
+
+	u32p_replace_bits(ctrl, eig, CXL_HDM_DECODER0_CTRL_IG_MASK);
+	u32p_replace_bits(ctrl, eiw, CXL_HDM_DECODER0_CTRL_IW_MASK);
+	*ctrl |= CXL_HDM_DECODER0_CTRL_COMMIT;
+}
+
+static void cxld_set_type(const struct cxl_decoder_config *config, u32 *ctrl)
+{
+	u32p_replace_bits(ctrl,
+			  !!(config->target_type == CXL_DECODER_HOSTONLYMEM),
+			  CXL_HDM_DECODER0_CTRL_HOSTONLY);
+}
+
+/*
+ * Per CXL 2.0 8.2.5.12.20 Committing Decoder Programming, hardware must set
+ * committed or error within 10ms, but just be generous with 20ms to account for
+ * clock skew and other marginal behavior
+ */
+#define COMMIT_TIMEOUT_MS 20
+int cxld_await_commit(void __iomem *hdm, int id)
+{
+	u32 ctrl;
+	int i;
+
+	for (i = 0; i < COMMIT_TIMEOUT_MS; i++) {
+		ctrl = readl(hdm + CXL_HDM_DECODER0_CTRL_OFFSET(id));
+		if (FIELD_GET(CXL_HDM_DECODER0_CTRL_COMMIT_ERROR, ctrl)) {
+			ctrl &= ~CXL_HDM_DECODER0_CTRL_COMMIT;
+			writel(ctrl, hdm + CXL_HDM_DECODER0_CTRL_OFFSET(id));
+			return -EIO;
+		}
+		if (FIELD_GET(CXL_HDM_DECODER0_CTRL_COMMITTED, ctrl))
+			return 0;
+		fsleep(1000);
+	}
+
+	return -ETIMEDOUT;
+}
+EXPORT_SYMBOL_FOR_MODULES(cxld_await_commit, "cxl_core");
+
+static u32 cxl_hdm_write_range(void __iomem *hdm,
+			       const struct cxl_decoder_config *config)
+{
+	u64 size = range_len(&config->hpa_range);
+	u64 base = config->hpa_range.start;
+	int id = config->id;
+	u32 ctrl;
+
+	ctrl = readl(hdm + CXL_HDM_DECODER0_CTRL_OFFSET(id));
+	cxld_set_interleave(config, &ctrl);
+	cxld_set_type(config, &ctrl);
+
+	writel(upper_32_bits(base), hdm + CXL_HDM_DECODER0_BASE_HIGH_OFFSET(id));
+	writel(lower_32_bits(base), hdm + CXL_HDM_DECODER0_BASE_LOW_OFFSET(id));
+	writel(upper_32_bits(size), hdm + CXL_HDM_DECODER0_SIZE_HIGH_OFFSET(id));
+	writel(lower_32_bits(size), hdm + CXL_HDM_DECODER0_SIZE_LOW_OFFSET(id));
+	return ctrl;
+}
+
+void cxl_commit_start_endpoint(const struct cxl_endpoint_decoder_settings *settings,
+			       void __iomem *hdm)
+{
+	int id = settings->config.id;
+	u32 ctrl;
+
+	ctrl = cxl_hdm_write_range(hdm, &settings->config);
+	writel(upper_32_bits(settings->skip), hdm + CXL_HDM_DECODER0_SKIP_HIGH(id));
+	writel(lower_32_bits(settings->skip), hdm + CXL_HDM_DECODER0_SKIP_LOW(id));
+	writel(ctrl, hdm + CXL_HDM_DECODER0_CTRL_OFFSET(id));
+}
+EXPORT_SYMBOL_FOR_MODULES(cxl_commit_start_endpoint, "cxl_core");
+
+void cxl_commit_start_switch(const struct cxl_decoder_config *config,
+			     u64 targets, void __iomem *hdm)
+{
+	int id = config->id;
+	u32 ctrl;
+
+	ctrl = cxl_hdm_write_range(hdm, config);
+	writel(upper_32_bits(targets), hdm + CXL_HDM_DECODER0_TL_HIGH(id));
+	writel(lower_32_bits(targets), hdm + CXL_HDM_DECODER0_TL_LOW(id));
+	writel(ctrl, hdm + CXL_HDM_DECODER0_CTRL_OFFSET(id));
+}
+EXPORT_SYMBOL_FOR_MODULES(cxl_commit_start_switch, "cxl_core");
-- 
2.43.0

