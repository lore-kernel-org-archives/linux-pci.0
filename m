Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796309820;
	b=eH3wrXJx50nin6tgYLaI/RD0ncg6nhORO1MWH3Wn2LgBrD1Pkj/Y5m0Y/RRkBtQ9siGr
	 Bfct4TR6GziqEOBFTtSLapftk3Q5bmvJcJSxr+1fjs2Qaj1A4HYszEzoRa2luEw4a4efh
	 5iLPrKsf5xZ/K4gyRxVjhh+hselVKtVlRqloB1w8glAx8s56/S0FSz82MmNQK8VKHo/oU
	 jc5hXgeVdD1bGhBeUj7now4lqauyRlbJ7k5hiL2/Ls96GVFn7dbcUOZsbW+4RYEp7ZYjX
	 qYXWX9V4jwu/8s5cEsxMK2pDIi+4sFQCWkeko8M5hqAcEDAthZnnGzDXRRVRmegrnqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309820;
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
	bh=6Z3mFzcuUGLi0DFB6NoWywx3fmbWEKRHhw3QbZpAtOI=;
	b=1c5+RyGGbydplS0ciNSa58u7p9mFDYsw46FlG7zu0NkEW0CiKKxgnbN5HLbMQWQ+YK7n
	 h6x1UMhgo5CJWRx7XX8nH8bcaQqmJzTD9jd/mFDEhLrvFEdt3GvTfeyArK8sR1dZlk4KA
	 LZsuzBTemWXlRiTGz3SEmJZnSXCvDtf+yeojWXl62rqoNdoU+0/PzQSpQIo78RpZImqJI
	 Yeiti/qxUGXyTGWfJPWt7r0nkO2kf4N+A4uAftP1rdSXYKQ+C8Qf5PDEk1QeSuyQ8fdo7
	 wDveVf/ycwCBQQq5+96eihrf0cJNylP+8gXutr6TRU8ahFaiQfw9N5HPPVH3gZnYMvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nokia.com;
	spf=fail smtp.mailfrom=nokia.com;
	dkim=pass header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=sR13U596;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.45
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010045.outbound.protection.outlook.com [52.101.46.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D538606A338;
	Thu,  3 Dec 2026 14:56:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D538606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nokia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nokia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=sR13U596
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Iyo/zDO0npj8DubENJ8jk290ceVpHDvLVUo0nCdehf2Dcayb4B/Byabr4MEW8b+iV4/FgrKYS0bDP+4dN+E0M9qDPigZKibMfQeYkW7dJ2GkHGtcZclWOUZ86RJrZfBnROoc1Q7ZTqYAhwFq4R1eBgwFblbQyxjmLkCAm8pa9tgBAd5gMyP6Bzeq79fjbYdnLHRrrmpvLNLsozZTTwr+uWNJeiBpVStmN4Gm7NQ874tVsaYFLAvsNvh9CQG1OSkmxb9H16b9qLqES71g41a4WpuQMKtbM88JDWO5QfhyD9IM3J6NOpDDAOqbLWYclrvxH0tBEeFZjFKBZrOPVCEk2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6Z3mFzcuUGLi0DFB6NoWywx3fmbWEKRHhw3QbZpAtOI=;
 b=UMNeu6XxlFg3AEIkE0yRCJ395eBr32ZRDiPiefrtx5HH00I6Buh5EP+drI4nW3suUUekZSdNzJqUpBpznfAhDk1pKe+cuZg49xyTcDedgIyUvF8xAGjfdIQnLSgYrPEBvUS6vCUerKXiSgugnDAQuny+L01zPTtq2Xgd77KMp6HjKZW03DHfLa4bTm9+hlzlheZC/YCoU5Ssi8gm4k3oFqoU81fgWUhur+XOlen7lC2gkEjZ7PKDvjgGyIetevpjcAf/OUpuJK26kUiR+iDx3hUwF+lN1kUDF/y9H5DxB5tYNssLoRac/1Yw6oM0pCZpUrGJvcYAZcR+2rP+iQDnCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia.com; dmarc=pass action=none header.from=nokia.com;
 dkim=pass header.d=nokia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6Z3mFzcuUGLi0DFB6NoWywx3fmbWEKRHhw3QbZpAtOI=;
 b=sR13U596lG9VMOG2fPY5AUitSD4HEBaRygpFZrscJyHZ/yFEIIxG4r/EYtgAecGqrecL5tPWXCoMLzjbBr9SefzCv89/j/76dVastD4JomuMzIn0px0kJo37Ju8p5Kx6U9xQnO5jsCL0CiZmtvlbZnzUgNIu8Dlve7QvJwItfrEcsRgtcsSmNNnP8v49dbLIt5DZ5NrB4u27NPYHse4fCxKWH23rRg0zbb1jzlBr4C0Y54lHJGt8ngNk9O01hVZS+eSnpwUyfg8yze0Qo1Cc+QypCZXE0wGH2O5U1g9LsF8hBnIIBnjz37GyTJ4+m4WpXdYlk3VsGe/HSOcOWWn4lA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nokia.com;
Received: from BN0PR08MB6951.namprd08.prod.outlook.com (2603:10b6:408:128::14)
 by LY0PR08MB666962.namprd08.prod.outlook.com (2603:10b6:404:204::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 14:56:58 +0000
Received: from BN0PR08MB6951.namprd08.prod.outlook.com
 ([fe80::4dd1:e1e:56b0:b178]) by BN0PR08MB6951.namprd08.prod.outlook.com
 ([fe80::4dd1:e1e:56b0:b178%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 14:56:58 +0000
From: Anthony Pighin <anthony.pighin@nokia.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org
Cc: x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Mario Limonciello <mario.limonciello@amd.com>,
	Yazen Ghannam <yazen.ghannam@amd.com>,
	David Laight <david.laight.linux@gmail.com>
Subject: [PATCH v3 2/2] x86/PCI: Extend AMD erratum #1146 workaround to more root ports
Date: Thu,  3 Dec 2026 09:56:47 -0500
Message-ID: <20261203145647.707695-3-anthony.pighin@nokia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203145647.707695-1-anthony.pighin@nokia.com>
References: <20261203145647.707695-1-anthony.pighin@nokia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SA0PR11CA0170.namprd11.prod.outlook.com
 (2603:10b6:806:1bb::25) To BN0PR08MB6951.namprd08.prod.outlook.com
 (2603:10b6:408:128::14)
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
X-MS-TrafficTypeDiagnostic: BN0PR08MB6951:EE_|LY0PR08MB666962:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b7d4f3e-8833-48c0-fe22-08df514dadca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022113327099003|261102124527099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	q2bnNyD9/nIMaPz9+Y+aP3W276nlP7Zd/IouDvnlHsVZ5tUpUe5O0EO8TDeCX9QklatnNJha0PmZcFODepXSOBRtyuoxNC0gWx2AqdzBP3MwRbp+T4wuQiv2qot6OWu0txeaJZyLhei13mA3Tqq5YtsEbWbOTCZULsoT+3ltKR8t2VMiEY7sYXdbbCxwwVFQzJYRayzXpxHO/K4rT9woDFaggl93Q/hopK87sboIXOwMNqraGHy3lnVR4af6vGBiIJNlbavxQMBxezaF+tVj1MrUbdLxJuppB/HOF1hzxBmQRS7ttbdwDl8ce2l7N7vjElqEGZxsp1MqfYh9chD3YSJ6cg4R6ESaQu5nkncoFCUwWrSaK+7OLxoECDqS9ZksyXSacGCNIr6KWimcNax+YzJsrdozfKu1Z0QZdzdlrJAWKbYJYfp4RqR2XtGJmcQhZ1VWdfFh/AEwopAEcId6h/Db1dUthJ5CXqWmkNRpqWP2obm/c0ivL98XJW4FsAa7/hteKBqwyW5mlPxuo1XrzNop1dal2QhQevavA3PTWkVvma1MUwWzzMH5jpP+esuD5/2LLmNjnv0uiHdGJ9ny+GhrQMUDBx2FK9ILq1M3Kd96BEdsVps+EWVXqvAK1APz
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN0PR08MB6951.namprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022113327099003)(261102124527099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Jp4L2ryHM/pdgARfyuuJIOzfGdiTxEjks+IWFMJeevxuAjs3Jt7s6igPBBR5?=
 =?us-ascii?Q?vqGyNACbzRHhF4uJeVocH+nmZcWv++0ss1kk/0ghBlWy0cZovA+ylJsGoqYK?=
 =?us-ascii?Q?hwWPUqlLEeb/tY2u2ppSyutYqONDca0n2/wVVOkE/ZxZpaxKkuZmeajKzwpH?=
 =?us-ascii?Q?rmaZRShuDSZeHDbUkw+g6iV3VH/zc+Jw4CGOKS5JBxTqdigrGLzdBDfCmFrB?=
 =?us-ascii?Q?YOoDekbEiE82HRsfwV57ZdPcwunZSbqzfYnHZJf1rR6NxMY579OcSh3XTORj?=
 =?us-ascii?Q?aSYPMXxMcgatoL/h+hjKMonhjxBttqggohxThvVmcvSNyvp0rGcoeN7vvJQ3?=
 =?us-ascii?Q?y941CvlIFgKqdh8uuJCVhAPxQJPYrLQJMKq6Mbq2qeCJkPoIPR81rpuvD1AP?=
 =?us-ascii?Q?FSFW8zN+6601vfKAXfyKQ/qCzZpHTJR4WlkUJJyW6QukTec2JH4to5ZxMr/D?=
 =?us-ascii?Q?NrUA9jrE6+H4hyqnskoboSjzJmhhgGKK79aPmf6w1x69YxFvAPFOAfL+IF6W?=
 =?us-ascii?Q?1QfS/nypZyMHYTIT5X1D/TBIYGojES0PBG4AfSyEpOLDIt8RaJ1zxrpCW011?=
 =?us-ascii?Q?kUT6DJ+sEo28LjFzmbXqDfIKsKHl/Zhu8uWtzNVE8J8h7rXC6pMSQm+rTg4Z?=
 =?us-ascii?Q?7erC54NDUYbt1Ob/bM9edBWExnb9QlwzM2VY7qmeeVMKH/v2jiSmBImiPvwy?=
 =?us-ascii?Q?GCeL4wlVIkwvyAOR8ljhc7VxnWRmxWeaBW9BrZOaqqx7Do1MJNofaHfCDCIh?=
 =?us-ascii?Q?nX68n3ZCyz7rlhIhklkaRP+Gvdk3Scn6iy0RczLcWrFEr5oOTlr4q2FiqmTC?=
 =?us-ascii?Q?EtfBEITiVV2NhtdwFLIrQqWyWrBYUnxcguKVldVFwMjRzVfzSNb8wzwZwKSE?=
 =?us-ascii?Q?W8K84MIJ0iXeZNO4b1NGvCpI865mCUzLidfOUsI3LAmFgniBMuiXRvcO4NRG?=
 =?us-ascii?Q?APa3hUFIbuykWyRU7bx1QoNcYeIItiT8OXr7+6CEmM6ffLzrIr8W5NUVRHyf?=
 =?us-ascii?Q?yPMcD4yyavP9EKci0g7FzMQzE8by7f8fY1h+a+cQUYvraKL4H5dV7IVfeB10?=
 =?us-ascii?Q?gYLmKOjriNIwFS37jkXpX0SIKsD5b5fLH6BvBhuV6whl8HDlJjWHGg9QzRx6?=
 =?us-ascii?Q?7MdnUDd31F1+O4BsrpBZwNA0b9blaEj3Co2pi8E7nysPJK4RbrfNvhMewzUp?=
 =?us-ascii?Q?OHMyVCm+PqGZSobf8Fy4GrF9Z634s+aTaYLYSOVVPIDqd3tm2Qf4WqXuoWUF?=
 =?us-ascii?Q?pG1whXsbW/p8n4yB8dQ4SQc/mGNyGTNSFZ17bBMP2+NXYbggkfM8XCOyxPa0?=
 =?us-ascii?Q?zHVrn46gl+BR7SqTP5hfnO7MYSMCBjpCgXT/Whw1zZA6TeJINSO5IxeDU186?=
 =?us-ascii?Q?KXTO2kb2Qg3wEUnyg1PpVJD7j07WxDOt+NHAB/B8rYNKeWjXKFWdLv3Bjuqi?=
 =?us-ascii?Q?FWKwP9akEa1OrfPxiHgouf5iNP5uIGisPfOWLYiqJ2ZggmyKv6bbbU/+UQIh?=
 =?us-ascii?Q?5TURnlRNwYDMzeqriXhvp9PzwuxNV+5kNvfsrxB/VFV+1kzz8HnNSY5PLeld?=
 =?us-ascii?Q?gkcipwpTFhMvlpuI3cZYJ6vD8REva6m4Q1vZETjc+HEAdhTtr1o65LMjFnlP?=
 =?us-ascii?Q?4kRkJn0Y6XHgpGS65BL6YLk+QXYiWH/pbqc7ygT5m/jp3XYlT73v+Z1kw42j?=
 =?us-ascii?Q?hwYsKNV6iPuJkvsKqwC9xz4oBxdgx7g1VMF0Dzv8upbhGTLv0ORoTZS1if34?=
 =?us-ascii?Q?zEZRspc5CQ=3D=3D?=
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b7d4f3e-8833-48c0-fe22-08df514dadca
X-MS-Exchange-CrossTenant-AuthSource: BN0PR08MB6951.namprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:56:58.1575
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Dx369XqBeqZv9/8hcSsIVoOQizklu89bP3hPc7vbBfRzgNHvtSiSLiNCEAxmDeReD1AiW5NveVIAtXUqG6rctLmZkH9fkiHvxa1kxYpWkcs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR08MB666962

AMD erratum #1146 is also listed, with the same workaround, in the
revision guide for Family 17h Models 30h-3Fh (56323).

The same root port is also used by Family 17h Model 71h and Family 19h
Models 00h-0Fh and 21h, none of which a public guide lists as affected.
The erratum is expected to follow the PCIe IP rather than the processor,
so apply the workaround to every such root port with the DPC RP
Extensions. This is untested on such hardware, and is kept separate so
it can be reverted on its own if that assumption is wrong.

For reference, the public revision guides list #1146 only for Family 17h
Models 00h-0Fh (55449) and 30h-3Fh (56323). It is absent from the guides
for Family 19h Models 00h-0Fh (56683), 10h-1Fh (57095) and A0h-AFh
(57926), and Family 1Ah Models 00h-0Fh (58251) and 10h-1Fh (58730), each
of which states that errata that do not affect a product family do not
appear.

Link: https://docs.amd.com/v/u/en-US/56323_PUB_1.03_RG_Rome
Suggested-by: Mario Limonciello <mario.limonciello@amd.com>
Signed-off-by: Anthony Pighin <anthony.pighin@nokia.com>
---
 arch/x86/pci/fixup.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/arch/x86/pci/fixup.c b/arch/x86/pci/fixup.c
index d8ea0e5292ae..be179e81550c 100644
--- a/arch/x86/pci/fixup.c
+++ b/arch/x86/pci/fixup.c
@@ -1182,10 +1182,13 @@ DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x1502, quirk_tuxeo_rp_d3);
 #endif /* CONFIG_SUSPEND */
 
 /*
- * AMD erratum #1146 (Family 17h Models 00h-0Fh Revision Guide 55449). The
- * DPC RP PIO SysError register has inverted enable bits, so its zero reset
- * value escalates Root Port PIO errors to a System Error that the processor
- * may mishandle. Write the documented value to disable the escalation.
+ * AMD erratum #1146, listed in revision guides 55449 (Family 17h Models
+ * 00h-0Fh) and 56323 (Family 17h Models 30h-3Fh). The DPC RP PIO SysError
+ * register has inverted enable bits, so its zero reset value escalates
+ * Root Port PIO errors to a System Error that the processor may mishandle.
+ * Write the documented value to disable the escalation. The Models 30h-3Fh
+ * root port is also used by Family 17h Model 71h and Family 19h parts that
+ * no public guide lists. The erratum is assumed to follow the PCIe IP.
  */
 static void quirk_amd_dpc_rp_pio_syserror(struct pci_dev *dev)
 {
@@ -1204,3 +1207,5 @@ static void quirk_amd_dpc_rp_pio_syserror(struct pci_dev *dev)
 }
 DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_AMD, 0x1453, quirk_amd_dpc_rp_pio_syserror);
 DECLARE_PCI_FIXUP_RESUME_EARLY(PCI_VENDOR_ID_AMD, 0x1453, quirk_amd_dpc_rp_pio_syserror);
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_AMD, 0x1483, quirk_amd_dpc_rp_pio_syserror);
+DECLARE_PCI_FIXUP_RESUME_EARLY(PCI_VENDOR_ID_AMD, 0x1483, quirk_amd_dpc_rp_pio_syserror);
-- 
2.43.0

