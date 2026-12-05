Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796444173;
	b=GJRCNCBom7lE/ZKotocrcHu4+VAzI2t17KUyS2mUt16td85dcry4v/Td1r10Tc0io6yE
	 2QlXcBU/u8A/vMRplr79qgjutXhIqJx8BWdTePbryXlp8seyyPjNyQswPtMfYY6X7B0XT
	 +iSj8tH8SPCEjxdaoEjtTLCF5934a4e9VXCXrqZOw0IdQ0Q4ISqJy58RbKG5Ja/eszjFz
	 wyoL83Sok1RzRHbPgG6iYm8r16i9sZeNhOTKGGcKUMsk/WG5tzFV6HJl+U0tOnXzwC3/E
	 yKJOTTH4V0h0vMBifISBViWwxFoKIqG9cV25NHMaHG0yfbo/fmJQWAzydYrZ/sVHy5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444173;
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
	bh=tQO7rH4a0XPBllGIo+DjI6PU6r5dFHCblGVZqPCWcJk=;
	b=Rz18sSZ3kmMgaEiPWeTgWdGWgM83fLpOoW/3dPXI8bP+tQpFaIdaowq/auoDrwcqe26Z
	 ukGa1YbI7MDGpzc9PPiDaYX6AxMNieyDn1Z4EpZpz+5u045zXpXKbwhxMYnhH/sFt4Euo
	 +EibaSr1a5aaNX/eO3E8rtWCY885qsdRHtKDMg13o6lua8lpYonWyFpD26J5IH2nhOZSi
	 dAvpn8w0GrjyvAbGmezrNDhC/O0pSfkRrU8cpKibs+HxnKaatqt27vU8IsABKV8xLp+dT
	 rU+qZ1WvZyVWp/X8FS/vGNLzteikSAilsw2bAADA/5Cbo8PGXXe3PplXXetThTtqIaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Pc2U8L+c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.25
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012025.outbound.protection.outlook.com [40.107.209.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F55606A32F;
	Sat,  5 Dec 2026 04:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09F55606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Pc2U8L+c
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U4irA4fRG4b8TSi8zYI3Oh8kqI7rQABqfAsOQZwCDSzUdIQEwGBwrNRn41tP+hnIfLnsDPqcbjSD8CWMh37/wykwSyZKHyjl1gmbK49lA0M/ORF6oJYLSQyR2MdresF8MXAtlPn91BZ0mlJvUPtaGj/rypFD18Q9z1YpI2UvAqHD7nYVmwNsfmXADR/jAs/6YLGsmcyGn9WWbSqRZSWqlwFkalVcTk8BAf7kHHRv03+vWhpYiVYlQajUn8EpqAqbOIFrh9Tks58WqjGNW78PGoeEGBa87IJYRj+YjZAUm9uRgSllT6Q3ZRhRvGukQwbjUnomt1Efu/oX/njlvCzpMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tQO7rH4a0XPBllGIo+DjI6PU6r5dFHCblGVZqPCWcJk=;
 b=wlCg6Vb1A3eH9T8fIZSdzvwLLQ0sS+/OsAf/7kikFTXujr7M9+m5COwICXxPMLt1UBc3fe1/zF7F86C2/Q98H1TSDXzpz06P1rkstlPtEkqX7SYpiKtyy4xGOcd/U/b83j/or+wvmIon7TsjM9xUDE44YxgirOJ9xKqrmNX7w2hAievsRwVj04OkT20NUi8Y4cVTqlF5uVKVZVZAdBGRe61OHpk4XrLofvR7HL68II2lyy8w/8e+AUa6c8JRaG7yflboXyI8EJuYd6Pk65CE6/QXmV5uTJZ72mqIc2EOI4cmLpaDZgcMM0HT98Gw2QEkMee7wT/SiwSCRDa8Fn7VBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tQO7rH4a0XPBllGIo+DjI6PU6r5dFHCblGVZqPCWcJk=;
 b=Pc2U8L+cl4pw4WuxhXJ6l8ubxPlZvR3gOKwoG4XaO2CVYrmBiPKUS1bVAq9LSlcq1kI44NoNoWxsV/++0fbqT6WkppaHSMcTtWUsInT4em/pDKMYILXn4iYR6PNPFXWkohSik83OK7+UANI8Oe5a0p+k19I6UAjY+0C50nbJwDDA/w2TYeS+ue3G6chjO0rhZ5wVWKRvOtlUnzUwuKpbDf1vWwuYLn7P92NEejmwzQpfxz57j+lLi+G/MHLtxDcKF15LAsb0wErgYBEy5FBzqtFNSiEjdXmurmJToJYCs2BlTVmt18dKmpx6AuxIxcl8ORRYgkFCpqiGUJkXssNdKw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DSVPR12MB827618.namprd12.prod.outlook.com (2603:10b6:8:3e5::24)
 by MW4PR12MB5602.namprd12.prod.outlook.com (2603:10b6:303:169::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Sat, 5 Dec
 2026 04:16:03 +0000
Received: from DSVPR12MB827618.namprd12.prod.outlook.com
 ([fe80::c673:6b00:5b48:b56f]) by DSVPR12MB827618.namprd12.prod.outlook.com
 ([fe80::c673:6b00:5b48:b56f%5]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 04:16:03 +0000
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
Subject: [PATCH v18 15/19] PCI/CXL: Restore CXL state after PCI reset
Date: Sat,  5 Dec 2026 04:14:49 +0000
Message-ID: <20261205041453.3946529-16-smadhavan@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205041453.3946529-1-smadhavan@nvidia.com>
References: <20261205041453.3946529-1-smadhavan@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR05CA0135.namprd05.prod.outlook.com
 (2603:10b6:a03:33d::20) To DSVPR12MB827618.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 769826b8-c9da-425c-ff5b-08df528679d8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|921020|5023799004|10067099003|11063799006|261022113327099003|261022105027099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261102130727099003|261009223027099003|261026121527099003|261022075727099003|261026140227099003|261028144727099003|18002099003|6133799003|22082099003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	KR+UUHiIawWWJqqh+RxZloRRU9/T65bt23i4lR/38PR4WZ1aC+9Lycn6haAPXL945MstCLohUgzGHpP2LFGSqk1Cw1tiZUk2OinedikNrcn3Fi7XJiWxzxVdONINBoFNCLzc+EivuirlO/y5tpmzXzySwLx3ZU7O5g8EnKZb7wMEQsqFYbhHzaxHgE9oRj/5bsvC4TbNBeMXCjUCmkFa5w5mBdg552ajHGKGNWLjVJHvBbMOKZUCURC0v2sm8z1qVmlfBq8Ex4vn+DsGPVP3P0JUBv0Bi2Gi4FjvSzlYqq1JkMb59gVJWk0Gb1j+MlaRZR76xC1Als6NLXbT1VJpz+batV2owO90gMQYaYjKFILCXWaHXGQix+xgyFrqBXA9n6q89cXuBLpfx04X5EZghfJ/sOesHOyr8ELFnBiIwpu8G90OaCnbXt5JK9UgtL6tMvQgtcSENqHer3LEQDGb+ydhMQRRbeNDHJ1htM1eWnX+SxLomR1S+s+wdTjnN9lfAM0bY6ZTAT5nD8pvavn71vZJCeGSFY6Uen9g0nJVJVsRSmBP5oj+UajLKofT5/9uB58YINKrb8JROcLU6RV5Icicw5CUaiW396wc3O/SnKveSdwYeZDc70tyDYvfhRyWB85QYndLxUyPFKicwn5fL0X6zlkSNaS5kVPt2/HQpQZhefipRJbqn4unKiGM4jut9flDQXHo8i5fObs2F/7oAA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSVPR12MB827618.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(921020)(5023799004)(10067099003)(11063799006)(261022113327099003)(261022105027099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261102130727099003)(261009223027099003)(261026121527099003)(261022075727099003)(261026140227099003)(261028144727099003)(18002099003)(6133799003)(22082099003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4TxUYrqHLKSKy4VFDPiJj3jAi1+YNnf3663Cy33DVVHXsccHTuuEVkr7n2np?=
 =?us-ascii?Q?S9+8jRDc9B46IjDmX/DH4ob1qJRLVjWWgeB14MMoo5cLafSM1fsKS0qcS9YZ?=
 =?us-ascii?Q?a6F595fcS9slODAF41y4NjXYzgfb9iOt9co61qNC7gjMV/8x3zFOe/ExemlH?=
 =?us-ascii?Q?6ujwqlbtN8LfE/AJ9ToEplJsj3bRB4h69u4/FZb7DV0krDfe/YynzNSFDmp6?=
 =?us-ascii?Q?p/f4adQeuTLgkfUStrimpS32mtftSytM0CqzTcsk23IphDzpPps12eUylHoC?=
 =?us-ascii?Q?33mgY4P8eEsUEZCFuF1GCGSHNXmbpjZ/Cx1kGhl5mYeZloJW+lPUZ6vIDAK7?=
 =?us-ascii?Q?nsZ/wlPCZ/kAZntih7pcySZYrDa4Jhv8ZOAIDLHkbGDKHxkF9lGQCG7sE8pW?=
 =?us-ascii?Q?+szJCoMDQ16vyxsxw35BBxTuVMIqBGBQUnQkPTJzAFM136MeAzCEikJDQeXI?=
 =?us-ascii?Q?QE+lkFrraHemAE4jaqcUmZT/UzcLGmZfoiQCht4Bre8pQ3hhGFcxdHhsoU9d?=
 =?us-ascii?Q?hXQJ8eRLXav12jzqzDm7nptkhEHZhVxkDAZP+5A4U9U/KBLvuPGo50mwgSD7?=
 =?us-ascii?Q?uuvZUhRo5aJRkFMwEMf01ZYFHt7KDJX61EYRxaN7lobDxq8LIvZQAf7eX10W?=
 =?us-ascii?Q?phiwgfqd2UCAiju7vtJRG1fsIAhOPbWX+4RxtXw+CXdDWfyHcSdFClEjnJdy?=
 =?us-ascii?Q?I+jId0b2xRVZgcaPG5+ge49AHg0J9r6NQWFR4DHzJwUBUgSCbAeK34+PBXpL?=
 =?us-ascii?Q?IkEl584ClCMcTxw3iu6C+5Gf6UNRKtq7iEoeJ5aI8G6bELPgcPeZH75gFFrl?=
 =?us-ascii?Q?UzHk9+o6CPfS5pnuX2txtlqY8T5aTUw0CflhGWK8HL3O0aT4X1RVCe2metVG?=
 =?us-ascii?Q?6xO+I6Ku1FdxxNo+u2nYQIQywg6EXY/hM+VwnREzrgQbK4Kgb3zmJGlteLbm?=
 =?us-ascii?Q?REoPE7Flv0+aFuV8UWxEEQSKMA2ImgHU4EBhLcr6n4uSXhheIavTj9oN9CYI?=
 =?us-ascii?Q?2xs+bcU/dHR7Afr1/nJGYYgrN0OL98J3pF4qGcUBaCkDQMpeXcClIq3dfZMv?=
 =?us-ascii?Q?9QOVXVgGtnJmN/LCEGhFiqrgOPO/0VzGKQqfw1A1r21Am+lyvU/Sl2ywlNBC?=
 =?us-ascii?Q?6xBXgVqqCUwuaSLLjuE4zPjQOVHUc1h412PzBjyq9CmeaH/+0HIOUgZQOqaX?=
 =?us-ascii?Q?FNI/fLH+X/J2ch7NfcuzOLbRTd1O6nuAbbjgRYwlaIMxsPjr88UblWLDKuqT?=
 =?us-ascii?Q?bXu7aiPPRmkzVVHSNSboIAdgTb631Y6lIRPf/dBjbobV5IzRb3f6P81hkoUV?=
 =?us-ascii?Q?EnjU6KZwOdqFU5zB5HXBvTjwTHsAEZHwbOhERtc84ukmFDAxHan4Q5vNHTpp?=
 =?us-ascii?Q?XVYQZWSICo8KRIWPTz6z330swgycRckL1wVs7ZBYV1F7ej6AAN4XXvMLYf1+?=
 =?us-ascii?Q?IgzXc5dbdNqt9bPUz3Ir7gEGuAA1jHoP9YHpyEnoN/nd7Epy5sWPJN7oaDVl?=
 =?us-ascii?Q?u1oXgFL98wsyaUZWmSgGKDkegNN5MOGCxkkMrcLA4DgdPea6IzQ+uJ93HaTH?=
 =?us-ascii?Q?YUlod3d8REuTscJUGtrpG7HnsdScPzJDZpJF5Ob5L/kVveP+sPix5+l6cHqk?=
 =?us-ascii?Q?QzHk2y45ilOPjZIb+O130BL0SbP0L7DoRNia1aK7HYDA96ul6eI6+9f0fzyy?=
 =?us-ascii?Q?8uDd9WxjSTtUtTervsJKXtVsoar8XGvl/d2dAEAlzu7Cf4qyqFRZeHLXDvDh?=
 =?us-ascii?Q?Bp+gw0Gh9A=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 769826b8-c9da-425c-ff5b-08df528679d8
X-MS-Exchange-CrossTenant-AuthSource: DSVPR12MB827618.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 04:16:03.4480
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1cnH74Or3WfOnsmxZz62wByULz7z+6c9WJxErk9I1gmOkHi6tsZDvEFsucYLdcPjASQZX9Wys9LCqwbu3JAe3w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB5602

Restore the PCI configuration needed for HDM access, followed by cached
HDM decoder and CXL Device DVSEC state. Set Lock On Commit before
recommitting a cleared locked decoder; leave surviving locked state
unchanged.

Stop at the first restoration failure and preserve a disabled PCI command
snapshot. Keep IOMMU exclusion active through restoration and post-reset
cache invalidation.

Program the decoders from built-in CXL code that takes only a mapped
register block, and keep PCI state handling in drivers/pci/cxl.c.

The restore helper structure and diagnostics follow Dave Jiang's
reference implementation on his cxl-type2-reset branch.

Signed-off-by: Srirangan Madhavan <smadhavan@nvidia.com>

---
Changes in v18:
- Restore the state in a short region-lock window of its own,
  cxl_reset_hdm_restore(), now that the lock is no longer held across
  the reset, and let a region teardown write the registers again there
  (Dave)
  https://lore.kernel.org/linux-cxl/5616c825-454e-4eba-9352-b06d98dc123a@intel.com/
- Follow the bus reset rules when a CXL Reset fails: save the disabled
  state if the cache policy cannot be restored after an aborted reset,
  and keep caching off after a reset that was started and failed
  (Sashiko)
  https://sashiko.dev/#/patchset/20261105185917.2667656-1-smadhavan@nvidia.com?part=15
  https://sashiko.dev/#/patchset/20261105185917.2667656-1-smadhavan@nvidia.com?part=18
- Restore the DVSEC Control with CXL.cache off and turn it on only after
  the host caches are flushed and the cache policy is restored, so the
  device does not cache again before the flush (Sashiko)
  https://sashiko.dev/#/patchset/20261105185917.2667656-1-smadhavan@nvidia.com?part=18

Reference branch: https://git.kernel.org/pub/scm/linux/kernel/git/djiang/linux.git/commit/?id=81fff5893a3140361cac625b09ada798afb92e03
---
 drivers/cxl/core/core.h     |   2 +-
 drivers/cxl/core/hdm.c      |   2 +-
 drivers/cxl/core/hdm_regs.c | 177 +++++++++++++++++++++++--
 drivers/pci/cxl.c           | 249 ++++++++++++++++++++++++++++++++++--
 include/cxl/hdm.h           |   2 +
 5 files changed, 403 insertions(+), 29 deletions(-)

diff --git a/drivers/cxl/core/core.h b/drivers/cxl/core/core.h
index 715097894144..7aaa4e305a4b 100644
--- a/drivers/cxl/core/core.h
+++ b/drivers/cxl/core/core.h
@@ -145,7 +145,7 @@ void cxl_commit_start_endpoint(const struct cxl_endpoint_decoder_settings *setti
 			       void __iomem *hdm);
 void cxl_commit_start_switch(const struct cxl_decoder_config *config,
 			     u64 targets, void __iomem *hdm);
-int cxld_await_commit(void __iomem *hdm, int id);
+int cxld_await_commit(void __iomem *hdm, int id, bool committed);
 
 int cxl_hdm_unpack_decoder(struct cxl_decoder_config *config, int id,
 			   u32 ctrl, u64 base, u64 size);
diff --git a/drivers/cxl/core/hdm.c b/drivers/cxl/core/hdm.c
index ebc9995eec1b..15ad06c6b5c5 100644
--- a/drivers/cxl/core/hdm.c
+++ b/drivers/cxl/core/hdm.c
@@ -874,7 +874,7 @@ static int cxl_decoder_commit(struct cxl_decoder *cxld)
 	scoped_guard(rwsem_read, &cxl_rwsem.dpa)
 		setup_hw_decoder(cxld, hdm);
 
-	rc = cxld_await_commit(hdm, cxld->config.id);
+	rc = cxld_await_commit(hdm, cxld->config.id, true);
 	if (rc) {
 		dev_dbg(&port->dev, "%s: error %d committing decoder\n",
 			dev_name(&cxld->dev), rc);
diff --git a/drivers/cxl/core/hdm_regs.c b/drivers/cxl/core/hdm_regs.c
index cc99ae83d1cd..358e2ba7495d 100644
--- a/drivers/cxl/core/hdm_regs.c
+++ b/drivers/cxl/core/hdm_regs.c
@@ -52,7 +52,7 @@ static void cxld_set_type(const struct cxl_decoder_config *config, u32 *ctrl)
  * clock skew and other marginal behavior
  */
 #define COMMIT_TIMEOUT_MS 20
-int cxld_await_commit(void __iomem *hdm, int id)
+int cxld_await_commit(void __iomem *hdm, int id, bool committed)
 {
 	u32 ctrl;
 	int i;
@@ -64,7 +64,7 @@ int cxld_await_commit(void __iomem *hdm, int id)
 			writel(ctrl, hdm + CXL_HDM_DECODER0_CTRL_OFFSET(id));
 			return -EIO;
 		}
-		if (FIELD_GET(CXL_HDM_DECODER0_CTRL_COMMITTED, ctrl))
+		if (!!(ctrl & CXL_HDM_DECODER0_CTRL_COMMITTED) == committed)
 			return 0;
 		fsleep(1000);
 	}
@@ -92,8 +92,12 @@ static u32 cxl_hdm_write_range(void __iomem *hdm,
 	return ctrl;
 }
 
-void cxl_commit_start_endpoint(const struct cxl_endpoint_decoder_settings *settings,
-			       void __iomem *hdm)
+/*
+ * Program every endpoint decoder register except Commit and Lock On Commit.
+ * Return the control value to write; Commit is not set in it.
+ */
+static u32 cxl_hdm_program_endpoint(const struct cxl_endpoint_decoder_settings *settings,
+				    void __iomem *hdm)
 {
 	int id = settings->config.id;
 	u32 ctrl;
@@ -101,7 +105,17 @@ void cxl_commit_start_endpoint(const struct cxl_endpoint_decoder_settings *setti
 	ctrl = cxl_hdm_write_range(hdm, &settings->config);
 	writel(upper_32_bits(settings->skip), hdm + CXL_HDM_DECODER0_SKIP_HIGH(id));
 	writel(lower_32_bits(settings->skip), hdm + CXL_HDM_DECODER0_SKIP_LOW(id));
-	writel(ctrl, hdm + CXL_HDM_DECODER0_CTRL_OFFSET(id));
+
+	return ctrl & ~CXL_HDM_DECODER0_CTRL_COMMIT;
+}
+
+void cxl_commit_start_endpoint(const struct cxl_endpoint_decoder_settings *settings,
+			       void __iomem *hdm)
+{
+	u32 ctrl = cxl_hdm_program_endpoint(settings, hdm);
+
+	writel(ctrl | CXL_HDM_DECODER0_CTRL_COMMIT,
+	       hdm + CXL_HDM_DECODER0_CTRL_OFFSET(settings->config.id));
 }
 EXPORT_SYMBOL_FOR_MODULES(cxl_commit_start_endpoint, "cxl_core");
 
@@ -220,8 +234,7 @@ int cxl_hdm_decoder_count_mapped(struct device *dev, void __iomem *hdm,
 }
 
 /* Read one endpoint decoder; a disabled decoder keeps only its id. */
-static int cxl_hdm_read_decoder_settings(struct device *dev,
-					 struct cxl_endpoint_decoder_settings *settings,
+static int cxl_hdm_read_decoder_settings(struct cxl_endpoint_decoder_settings *settings,
 					 void __iomem *hdm, int id)
 {
 	u64 lo, hi;
@@ -230,12 +243,8 @@ static int cxl_hdm_read_decoder_settings(struct device *dev,
 
 	ctrl = readl(hdm + CXL_HDM_DECODER0_CTRL_OFFSET(id));
 	rc = cxl_hdm_read_decoder(&settings->config, hdm, id, ctrl);
-	if (rc) {
-		dev_err(dev,
-			"CXL HDM decoder %d has invalid configuration: %d\n",
-			id, rc);
+	if (rc)
 		return rc;
-	}
 
 	if (!(settings->config.flags & CXL_DECODER_F_ENABLE)) {
 		*settings = (struct cxl_endpoint_decoder_settings) {
@@ -273,10 +282,13 @@ int cxl_hdm_read_state(struct device *dev, void __iomem *hdm,
 		return -ENODEV;
 
 	for (int i = 0; i < info->decoder_count; i++) {
-		rc = cxl_hdm_read_decoder_settings(dev, &info->settings[i],
+		rc = cxl_hdm_read_decoder_settings(&info->settings[i],
 						   hdm, i);
-		if (rc)
+		if (rc) {
+			dev_err(dev, "CXL HDM decoder %d has invalid configuration: %d\n",
+				i, rc);
 			return rc;
+		}
 	}
 
 	/*
@@ -292,3 +304,140 @@ int cxl_hdm_read_state(struct device *dev, void __iomem *hdm,
 
 	return 0;
 }
+
+static int cxl_hdm_decoder_uncommit(void __iomem *hdm, int id, bool *retained)
+{
+	u32 ctrl;
+
+	*retained = false;
+	ctrl = readl(hdm + CXL_HDM_DECODER0_CTRL_OFFSET(id));
+	if (ctrl == U32_MAX)
+		return -EIO;
+	if (ctrl & CXL_HDM_DECODER0_CTRL_COMMIT_ERROR)
+		return -EIO;
+
+	if (ctrl & CXL_HDM_DECODER0_CTRL_LOCK) {
+		if (ctrl & CXL_HDM_DECODER0_CTRL_COMMITTED) {
+			*retained = true;
+			return 0;
+		}
+
+		return -EIO;
+	}
+
+	if (!(ctrl & CXL_HDM_DECODER0_CTRL_COMMITTED))
+		return 0;
+
+	ctrl &= ~CXL_HDM_DECODER0_CTRL_COMMIT;
+	writel(ctrl, hdm + CXL_HDM_DECODER0_CTRL_OFFSET(id));
+
+	return cxld_await_commit(hdm, id, false);
+}
+
+static bool
+cxl_hdm_decoder_settings_match(const struct cxl_endpoint_decoder_settings *saved,
+			       const struct cxl_endpoint_decoder_settings *active)
+{
+	const struct cxl_decoder_config *a = &saved->config;
+	const struct cxl_decoder_config *b = &active->config;
+
+	return a->id == b->id &&
+	       a->hpa_range.start == b->hpa_range.start &&
+	       a->hpa_range.end == b->hpa_range.end &&
+	       a->interleave_ways == b->interleave_ways &&
+	       a->interleave_granularity == b->interleave_granularity &&
+	       a->target_type == b->target_type &&
+	       (a->flags & CXL_DECODER_F_RESET_MASK) ==
+		(b->flags & CXL_DECODER_F_RESET_MASK) &&
+	       saved->skip == active->skip;
+}
+
+static int
+cxl_hdm_restore_decoder(void __iomem *hdm,
+			const struct cxl_endpoint_decoder_settings *settings)
+{
+	const struct cxl_decoder_config *config = &settings->config;
+	bool retained;
+	u32 ctrl;
+	int rc;
+
+	rc = cxl_hdm_decoder_uncommit(hdm, config->id, &retained);
+	if (rc)
+		return rc;
+
+	if (retained) {
+		struct cxl_endpoint_decoder_settings active;
+
+		rc = cxl_hdm_read_decoder_settings(&active, hdm, config->id);
+		if (rc)
+			return rc;
+		if (!cxl_hdm_decoder_settings_match(settings, &active))
+			return -EIO;
+		return 0;
+	}
+
+	if (!(config->flags & CXL_DECODER_F_ENABLE))
+		return 0;
+
+	/*
+	 * Configure every decoder register, then set Lock On Commit, then set
+	 * Commit, as CXL describes. Setting Lock On Commit before the base and
+	 * size are written can make a device drop those writes.
+	 */
+	ctrl = cxl_hdm_program_endpoint(settings, hdm);
+	writel(ctrl, hdm + CXL_HDM_DECODER0_CTRL_OFFSET(config->id));
+	if (config->flags & CXL_DECODER_F_LOCK) {
+		ctrl |= CXL_HDM_DECODER0_CTRL_LOCK;
+		writel(ctrl, hdm + CXL_HDM_DECODER0_CTRL_OFFSET(config->id));
+	}
+	writel(ctrl | CXL_HDM_DECODER0_CTRL_COMMIT,
+	       hdm + CXL_HDM_DECODER0_CTRL_OFFSET(config->id));
+	rc = cxld_await_commit(hdm, config->id, true);
+	if (rc)
+		return rc;
+
+	if (!(config->flags & CXL_DECODER_F_LOCK))
+		return 0;
+
+	ctrl = readl(hdm + CXL_HDM_DECODER0_CTRL_OFFSET(config->id));
+	if (ctrl == U32_MAX || !(ctrl & CXL_HDM_DECODER0_CTRL_LOCK))
+		return -EIO;
+
+	return 0;
+}
+
+/**
+ * cxl_hdm_restore_state() - reprogram endpoint HDM decoders from a snapshot
+ * @hdm: mapped HDM decoder capability
+ * @snapshot: state from cxl_hdm_cache_snapshot()
+ *
+ * Restore global control, then recommit each enabled decoder in order. Leave
+ * a locked decoder that kept its programming across the reset unchanged,
+ * after checking that it still matches @snapshot.
+ *
+ * Return: 0 on success, or the first failure.
+ */
+int cxl_hdm_restore_state(void __iomem *hdm,
+			  const struct cxl_hdm_info *snapshot)
+{
+	int count;
+	int rc;
+
+	count = cxl_hdm_decoder_count(readl(hdm + CXL_HDM_DECODER_CAP_OFFSET));
+	if (count != snapshot->decoder_count)
+		return -ENXIO;
+
+	/* Restore global HDM control before committing individual decoders. */
+	writel(snapshot->global_ctrl, hdm + CXL_HDM_DECODER_CTRL_OFFSET);
+
+	for (int i = 0; i < snapshot->decoder_count; i++) {
+		rc = cxl_hdm_restore_decoder(hdm, &snapshot->settings[i]);
+		if (rc)
+			return rc;
+	}
+
+	/* Flush posted HDM writes before restoring protocol enables. */
+	readl(hdm + CXL_HDM_DECODER_CTRL_OFFSET);
+
+	return 0;
+}
diff --git a/drivers/pci/cxl.c b/drivers/pci/cxl.c
index 0c60f6d7bb4f..1053aa2f6607 100644
--- a/drivers/pci/cxl.c
+++ b/drivers/pci/cxl.c
@@ -1,9 +1,9 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /* Copyright (c) 2026 NVIDIA Corporation & Affiliates */
 /*
- * CXL reset support in the PCI core. Cache the HDM decoder state of a CXL
- * memory device at enumeration, so it can be restored after a reset without
- * a CXL driver, and implement CXL Device Reset. HDM register formats and
+ * CXL reset support in the PCI core: cache the HDM decoder state of a CXL
+ * memory device at enumeration, implement CXL Device Reset, and restore the
+ * cached state afterwards without a CXL driver. HDM register formats and
  * programming live in drivers/cxl.
  */
 #include <linux/bitfield.h>
@@ -16,6 +16,7 @@
 #include <linux/jiffies.h>
 #include <linux/kernel.h>
 #include <linux/memregion.h>
+#include <linux/overflow.h>
 #include <linux/pci.h>
 #include <linux/slab.h>
 
@@ -237,6 +238,183 @@ void pci_cxl_hdm_cache_release(struct pci_dev *pdev)
 	cxl_hdm_cache_release(&pdev->hdm);
 }
 
+static void __iomem *cxl_pci_hdm_ioremap_current(struct pci_dev *pdev,
+						 int bar,
+						 resource_size_t offset,
+						 resource_size_t size)
+{
+	struct resource *res;
+	resource_size_t hdm_start;
+	void __iomem *hdm;
+
+	if (bar < 0 || bar >= PCI_STD_NUM_BARS || !size)
+		return IOMEM_ERR_PTR(-EINVAL);
+	if (!cxl_pci_bar_assigned(pdev, bar))
+		return IOMEM_ERR_PTR(-ENODEV);
+
+	res = &pdev->resource[bar];
+	if (offset > resource_size(res) || size > resource_size(res) - offset)
+		return IOMEM_ERR_PTR(-ENODEV);
+	if (check_add_overflow(res->start, offset, &hdm_start))
+		return IOMEM_ERR_PTR(-EOVERFLOW);
+
+	hdm = ioremap(hdm_start, size);
+	if (!hdm) {
+		pci_err(pdev, "failed to remap CXL HDM decoder registers\n");
+		return IOMEM_ERR_PTR(-ENOMEM);
+	}
+
+	return hdm;
+}
+
+static void cxl_restore_pci_state_for_hdm_restore(struct pci_dev *pdev,
+						  u16 *command)
+{
+	u32 saved_config = pdev->saved_config_space[PCI_COMMAND / 4];
+	u32 restore_config;
+
+	device_lock_assert(&pdev->dev);
+	*command = saved_config & 0xffff;
+
+	/*
+	 * Restore BARs and the related PCI state needed to reach HDM MMIO.
+	 * Temporarily alter the saved command value so that
+	 * pci_restore_state() enables MSE but cannot enable BME or INTx before
+	 * CXL state restoration completes. Preserve the original saved value
+	 * for the outer PCI reset path.
+	 */
+	restore_config = saved_config | PCI_COMMAND_MEMORY |
+			 PCI_COMMAND_INTX_DISABLE;
+	restore_config &= ~PCI_COMMAND_MASTER;
+
+	pdev->saved_config_space[PCI_COMMAND / 4] = restore_config;
+	pci_restore_state(pdev);
+	pdev->saved_config_space[PCI_COMMAND / 4] = saved_config;
+}
+
+static int cxl_restore_dvsec_ctrl(struct pci_dev *pdev,
+				  const struct cxl_hdm_info *snapshot)
+{
+	int rc;
+
+	if (!snapshot->dvsec_ctrl_valid) {
+		pci_err(pdev, "CXL DVSEC control snapshot is invalid\n");
+		return -ENXIO;
+	}
+
+	/* Leave CXL.cache off until the host caches are flushed. */
+	rc = pci_write_config_word(pdev, snapshot->dvsec + PCI_DVSEC_CXL_CTRL,
+				   snapshot->dvsec_ctrl &
+				   ~PCI_DVSEC_CXL_CACHE_ENABLE);
+	if (rc) {
+		rc = pcibios_err_to_errno(rc);
+		pci_err(pdev, "failed to restore CXL DVSEC control: %d\n", rc);
+	}
+
+	return rc;
+}
+
+/* Turn CXL.cache back on after the host caches are flushed. */
+static int cxl_reset_enable_cache(struct pci_dev *pdev,
+				  const struct cxl_hdm_info *snapshot)
+{
+	int rc;
+
+	if (!(snapshot->dvsec_ctrl & PCI_DVSEC_CXL_CACHE_ENABLE))
+		return 0;
+
+	rc = pci_write_config_word(pdev, snapshot->dvsec + PCI_DVSEC_CXL_CTRL,
+				   snapshot->dvsec_ctrl);
+	if (rc) {
+		rc = pcibios_err_to_errno(rc);
+		pci_err(pdev, "failed to enable CXL.cache after reset: %d\n", rc);
+	}
+
+	return rc;
+}
+
+static int cxl_restore_state(struct pci_dev *pdev,
+			     const struct cxl_hdm_info *snapshot)
+{
+	void __iomem *hdm;
+	int rc;
+
+	hdm = cxl_pci_hdm_ioremap_current(pdev, snapshot->hdm_bar,
+					  snapshot->hdm_offset,
+					  snapshot->hdm_size);
+	if (IS_ERR(hdm)) {
+		pci_err(pdev, "failed to map CXL HDM state for restore: %ld\n",
+			PTR_ERR(hdm));
+		return PTR_ERR(hdm);
+	}
+
+	rc = cxl_hdm_restore_state(hdm, snapshot);
+	iounmap(hdm);
+	if (rc) {
+		pci_err(pdev, "failed to restore CXL HDM state: %d\n", rc);
+		return rc;
+	}
+
+	return cxl_restore_dvsec_ctrl(pdev, snapshot);
+}
+
+static void cxl_reset_save_disabled_state(struct pci_dev *pdev)
+{
+	u32 *saved_command = &pdev->saved_config_space[PCI_COMMAND / 4];
+	int rc;
+
+	rc = pci_write_config_word(pdev, PCI_COMMAND, PCI_COMMAND_INTX_DISABLE);
+	if (rc)
+		pci_err(pdev,
+			"failed to disable device after CXL reset failure: %d\n",
+			pcibios_err_to_errno(rc));
+
+	/* Preserve the pre-reset snapshot if PCI state has not been restored. */
+	if (!pdev->state_saved) {
+		rc = pci_save_state(pdev);
+		if (rc)
+			pci_err(pdev,
+				"failed to save disabled state after CXL reset failure: %d\n",
+				rc);
+	}
+
+	/* Ensure the outer PCI restore cannot re-enable MSE or BME. */
+	*saved_command &= GENMASK(31, 16);
+	*saved_command |= PCI_COMMAND_INTX_DISABLE;
+}
+
+static int cxl_reset_save_restored_state(struct pci_dev *pdev, u16 command)
+{
+	int rc;
+
+	rc = pci_write_config_word(pdev, PCI_COMMAND, command);
+	if (rc) {
+		rc = pcibios_err_to_errno(rc);
+		pci_err(pdev, "failed to restore PCI command state: %d\n", rc);
+		cxl_reset_save_disabled_state(pdev);
+		return rc;
+	}
+
+	rc = pci_save_state(pdev);
+	if (rc) {
+		pci_err(pdev, "failed to save restored state after CXL reset: %d\n",
+			rc);
+		cxl_reset_save_disabled_state(pdev);
+	}
+
+	return rc;
+}
+
+/* Caller holds the region lock and keeps device traffic isolated. */
+static int pci_cxl_restore_state(struct pci_dev *pdev,
+			  const struct cxl_hdm_info *snapshot, u16 *command)
+	__must_hold(cxl_region_quiesce)
+{
+	device_lock_assert(&pdev->dev);
+	cxl_restore_pci_state_for_hdm_restore(pdev, command);
+	return cxl_restore_state(pdev, snapshot);
+}
+
 /*
  * Prepare window. Hold the region lock only long enough to capture the HDM
  * state, reserve its ranges and mark the device as resetting. The caller does
@@ -300,6 +478,25 @@ static struct cxl_hdm_info *cxl_reset_hdm_prepare(struct pci_dev *pdev,
 	return ERR_PTR(rc);
 }
 
+/*
+ * Restore window. Take the region lock again to write the HDM state back. The
+ * pending mark stays set: the caller does the host cache flush without the
+ * lock and then calls cxl_reset_hdm_unmark().
+ */
+static int cxl_reset_hdm_restore(struct pci_dev *pdev,
+				 struct cxl_hdm_info *snapshot, u16 *command)
+{
+	int rc;
+
+	cxl_region_quiesce_lock();
+	rc = pci_cxl_restore_state(pdev, snapshot, command);
+	/* The registers are usable again; later teardowns write them. */
+	cxl_hdm_cache_set_regs_offline(pdev, false);
+	cxl_region_quiesce_unlock();
+
+	return rc;
+}
+
 /*
  * Offline window. Called right before the device is reset, so that a decoder
  * teardown from here on does not access the registers of a device in reset. A
@@ -501,7 +698,9 @@ static int cxl_clear_memory(struct pci_dev *pdev, int dvsec, bool initiate)
 }
 
 static int __cxl_reset_execute(struct pci_dev *pdev, int dvsec, u16 cap,
-			      struct cxl_hdm_quiesce *q)
+			      struct cxl_hdm_info *snapshot,
+			      struct cxl_hdm_quiesce *q,
+			      u16 *command, bool *attempted)
 {
 	int rc, rc2;
 
@@ -518,6 +717,7 @@ static int __cxl_reset_execute(struct pci_dev *pdev, int dvsec, u16 cap,
 		return rc;
 	}
 
+	*attempted = true;
 	cxl_reset_regs_offline(pdev);
 	rc = cxl_clear_memory(pdev, dvsec, true);
 	if (!rc)
@@ -529,27 +729,37 @@ static int __cxl_reset_execute(struct pci_dev *pdev, int dvsec, u16 cap,
 		pci_err(pdev, "failed to clear CXL Reset Memory Clear: %d\n", rc2);
 	rc = rc ?: rc2;
 
+	/* Restore window; skipped after a failed reset. */
+	if (!rc)
+		rc = cxl_reset_hdm_restore(pdev, snapshot, command);
+
 	rc2 = cxl_hdm_quiesce_flush(q);
 	if (rc2)
 		pci_err(pdev, "failed to invalidate CPU cache after CXL reset: %d\n", rc2);
 	rc = rc ?: rc2;
 	cxl_reset_hdm_unmark(pdev);
+	if (rc)
+		cxl_reset_save_disabled_state(pdev);
 
 	pci_dev_reset_iommu_done(pdev);
 	return rc;
 }
 
 /*
- * Three short region-lock windows surround the reset: cxl_reset_hdm_prepare()
+ * Four short region-lock windows surround the reset: cxl_reset_hdm_prepare()
  * captures the state and reserves the ranges, cxl_reset_regs_offline() keeps
- * region teardown off the registers just before the reset starts, and
- * cxl_reset_hdm_unmark() lets decoders commit again after the host flush.
- * The wait for Memory Clear, up to 100 s, and the flush run without the lock.
+ * region teardown off the registers just before the reset starts,
+ * cxl_reset_hdm_restore() restores the state, and cxl_reset_hdm_unmark() lets
+ * decoders commit again after the host flush. The wait for Memory Clear, up
+ * to 100 s, and the flush run without the lock.
  */
 static int cxl_reset_execute(struct pci_dev *pdev, int dvsec, u16 cap)
 {
 	struct cxl_pci_cache cache = {};
-	int rc, rc2;
+	bool attempted = false;
+	bool keep_caching_off;
+	int rc, rc2 = 0;
+	u16 command;
 
 	struct cxl_hdm_info *snapshot __free(kfree) =
 		cxl_reset_hdm_prepare(pdev, dvsec, cap, &cache);
@@ -558,7 +768,8 @@ static int cxl_reset_execute(struct pci_dev *pdev, int dvsec, u16 cap)
 
 	rc = cxl_reset_cache_prepare(pdev, dvsec, cap, &cache);
 	if (!rc) {
-		rc = __cxl_reset_execute(pdev, dvsec, cap, &cache.quiesce);
+		rc = __cxl_reset_execute(pdev, dvsec, cap, snapshot,
+					 &cache.quiesce, &command, &attempted);
 	} else {
 		/* Nothing was reset: clear the mark and drop the reservation. */
 		cxl_reset_hdm_unmark(pdev);
@@ -568,10 +779,22 @@ static int cxl_reset_execute(struct pci_dev *pdev, int dvsec, u16 cap)
 			return rc;
 		}
 	}
-	/* Restore cache policy after any attempt to disable caching. */
-	rc2 = cxl_reset_restore_cache_policy(pdev, dvsec, cache.saved_ctrl2);
+	keep_caching_off = attempted && rc;
+	if (cache.cache_disabled && !keep_caching_off) {
+		rc2 = cxl_reset_restore_cache_policy(pdev, dvsec, cache.saved_ctrl2);
+		if (!rc2 && attempted)
+			rc2 = cxl_reset_enable_cache(pdev, snapshot);
+		if (rc2)
+			cxl_reset_save_disabled_state(pdev);
+	}
 	cxl_hdm_quiesce_destroy(&cache.quiesce);
-	return rc ?: rc2;
+
+	if (rc)
+		return rc;
+	if (rc2)
+		return rc2;
+
+	return cxl_reset_save_restored_state(pdev, command);
 }
 
 int cxl_reset_function(struct pci_dev *pdev, bool probe)
diff --git a/include/cxl/hdm.h b/include/cxl/hdm.h
index eac5600d2849..a7e342bf645e 100644
--- a/include/cxl/hdm.h
+++ b/include/cxl/hdm.h
@@ -60,6 +60,8 @@ int cxl_hdm_decoder_count_mapped(struct device *dev, void __iomem *hdm,
 				 resource_size_t size);
 int cxl_hdm_read_state(struct device *dev, void __iomem *hdm,
 		       struct cxl_hdm_info *info);
+int cxl_hdm_restore_state(void __iomem *hdm,
+			  const struct cxl_hdm_info *snapshot);
 void cxl_hdm_cache_set_dvsec_ctrl(struct pci_dev *pdev, u16 ctrl);
 void cxl_hdm_cache_set_global_ctrl(struct pci_dev *pdev, u32 ctrl);
 void cxl_hdm_cache_refresh_decoder(struct pci_dev *pdev, void __iomem *hdm,
-- 
2.43.0

