Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797927196;
	b=sD8Nj1pQQjNPy/6oP6Nednj/B1WCXqirL2YENAaVIegKcQW6xSoib893pqeQI9elq+Nh
	 5H/GpCOPY5Nhn8ouibfZ8g5AKX7XnFXriiqHcgqaQGZSw1MoL4UL9F2/X6xujy/MVYFdq
	 j2Z7vkXfGWv6Swr/u5sIw/ODtoyZCVIGj7YUY0tIKwpKEcNXefi3bY5WialZ490ZlekI7
	 EMRtsEY8riw/ynhyUl9pb0NhcOH2OXRrpS+n2BrSETTUbjWhi8Fc0uYf3PFTnAGo3emBt
	 j9rzObwRsvdLsD7La9FmhUkgRl3k6d6qx6zwIJfleU52Mo8qOxmNvwIa3OGXrqZ+MCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927196;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=PJpOe3Vej5ZVlH/u0aTIb3kEdpQnUgFVpNh01gSQYUY=;
	b=UBwkiqyhF4Sud/VlRz7nQQ1jKPdgr0CmP4SoghHWmgzNO+I+xb13DL6xAm2qd7l597LV
	 GJfDbapibUk3HBa6UE+wh5ySuUQ0zlKTe5cU0mqaxpAp9B9BTqbcDF633Tzs22GVHpKZk
	 xrIdJw2iqgHQ55P1FSiB9qmE50UW1HzNzqv2ZSwAX4tCKrlzna7UTECg6/qkRe5tt/DUs
	 wR6PJZN7S7Sv3LOGw4taQ7TcFdV3bEwWZeyYpjLF2mIIdjOrL8bu7M/hO8qpaayksZX1E
	 4Y2Udr56erRsbzQOzqHtDkWWozqdHwB9bK23Qeadzz5/Sa9v0eapUe3jS9eBxdrhQ0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=E3eYoZHJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.39
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010039.outbound.protection.outlook.com [52.101.61.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C25E606A31A;
	Tue, 22 Dec 2026 08:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C25E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=E3eYoZHJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XV2cdgPW/V4MwUIkj2XeHJqk8spYWlSCAq1wAp4B37EF1PjBV5cEBb9rnvcXjPsLSXxYPp6HuXGWAsFGj5sMkX3Yp0TiscZd0PJc1DUZM0fW5EbdA+9sejCCJHhS7rB7VqJgwP5tFY5NWqF2jGVqih1qPjs5U1JVew8bLJ9+FZ1JVucABbsdT/4P+FGWCpiV151dJ9zLlV0LMgHTF1sRnT84QUiO9uuy2Eej6RZ9u7ty5LahUucbeTnlvbACCARoI/WF92msIndS1iislH5MiBibK0CY8l10fI918C1glwJYePs4f9T7IBm7+Ak7ShXd9riKJ9CgSQou2OB/l6AWAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PJpOe3Vej5ZVlH/u0aTIb3kEdpQnUgFVpNh01gSQYUY=;
 b=ZmiVIRlYIcnSmkAY2MG1fWtGKRwFasVPdGQRacWjvykVBv0emexw0PxcaEfRyYeribG0i1mR04N+huReVFJ3zKtgOK2ubd7YxfNpjHCju5w3au9CqMAucujaYHeoClCwq/3JOC5G44b0zVnIV1OK+Na8bnywsny/S35YoA85l28E5z6bu5cfun4vreRIdbiqs9b+XyVmhSNdc3o6tpxKg6XB1m3kIZnafclj6/ynPXEABO6kqSAdNQ4jnd0SgkbMxPprxvx1C+CJ+bNUaqM+x2yrDrC2h+AcDiXOqshcp9zYMTn2x3H5UD2fxMRPKJg77R3X6JpoCT2HCdMcrGLIOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PJpOe3Vej5ZVlH/u0aTIb3kEdpQnUgFVpNh01gSQYUY=;
 b=E3eYoZHJl6tLVX0yKgwxxTLCGfdJ4GJgpWWUswy40dYRPbLibcEfozqMB2PGQinjqJikhCyHe+jwwvBMKhqgnWGyONTSvZtxGvj0adixCUzsO8hJoaF6rj0jszwHMqh80eBbNBXQkjChBycZZorI1YnqGPJ5qpubonFHW28fBODBujhEgYrZYb3SC04Pbba9C3SZTK+GHu++bWBp//iFggve/ucaEKQvPpkyPTlPGBvLczFlfHOinWiyNYJ7OQYA5xqkpGtkcgpVbApghaq9ZawrzQdJCkSMVYcl3QWe55+OhERHgdk4wRHJVrr5Q9tH//cckxJa1IpkvFGkp6fBAg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 (2603:10b6:610:302::6) by SJ1PR12MB6244.namprd12.prod.outlook.com
 (2603:10b6:a03:455::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 08:13:07 +0000
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17]) by CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 08:13:07 +0000
From: Kai-Heng Feng <kaihengf@nvidia.com>
To: Jonathan Corbet <corbet@lwn.net>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Rob Herring <robh@kernel.org>,
	Jon Mason <mason@myri.com>,
	Jesse Barnes <jbarnes@virtuousgeek.org>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-doc@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	mochs@nvidia.com,
	Kai-Heng Feng <kaihengf@nvidia.com>
Subject: [PATCH v2 1/4] PCI: Honor hardware MRRS limits during performance tuning
Date: Tue, 22 Dec 2026 16:12:51 +0800
Message-ID: <20261222081254.35582-1-kaihengf@nvidia.com>
X-Mailer: git-send-email 2.54.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR01CA0008.apcprd01.prod.exchangelabs.com
 (2603:1096:4:296::7) To CHAPR12MB999224.namprd12.prod.outlook.com
 (2603:10b6:610:302::6)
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999224:EE_|SJ1PR12MB6244:EE_
X-MS-Office365-Filtering-Correlation-Id: 2eafbaf0-252c-4328-748a-08df600368e3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|7416014|376014|1800799024|366016|18002099003|921020|261028144727099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261022105027099003|261022075727099003|261102130727099003|261026121527099003|261026140227099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	5y3uwcuU7d8OLUNYCBJ8iiJRMdlddmRmf/2BirTOt2cQd+uyrVU717xyHhf+PvfdzYofn637j52p96LBUmEfHoV+IzJVqhwyBxIa8ezM6aj7NPBYpvqhixJtoijTolplhocLKlP6mErkN4f9h3qKa543uxjGvqKEeB4G4Mr3vZgubKuAwMg8kKHwwu6EPBx0+aKmvyg4PJaaqRZGmd/pKApq3Nu7SMVssbRAGWvOqLQUneEaN2K3Hsp2ln4A7jwClMvrzR6cZE16+7QDTbQPgMsuYNaciSACnzpvWKHsFZ7IRqkkFREHBDed6M7Ip8fVxVRX6eqZtYOQTnJG6PKKBeLxYh/7avtaDGsYS1zgClcSHUK0V9nhCQlNFNfkymS+n41gFuWM9YZQFQjWXiudPaRBymOHq3YfUrqWQJ1la/vhs4JPTlwbURNR1+Nm1B4eGTv8dzkEj0uj9t6yIP4n2sas9e4fv+nJ68o8v0ImDqawCth/neqYhJ+cSvL6v/KepSIWO9H0twDd3qmzbKBS87pJgmXYgQGPUEd5EEFCelYvVGHzjEv0o8OXRXkNzTWUVoXLmUt28MGsE9FjF0idn2ytse5lOudolKU7Tv92rvv2qux7ewBnELwBRM3gFnqqUPivCuYPMHy4i4QJQnjStCcrGcg0SCI1lvIeyScOPrkypmniffNRM3QM5zi6DWtYS3pNSG3gBrUv0cfeKLJAlw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999224.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(1800799024)(366016)(18002099003)(921020)(261028144727099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022105027099003)(261022075727099003)(261102130727099003)(261026121527099003)(261026140227099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?5jwAYITFiUHLlx0qN52cGv2NfBCQ+pLT9mlTsksJb01task2RkEOmVeVKoNE?=
 =?us-ascii?Q?8XouMotqnBWGfmMtZQUwiUlCmulr4MJpfjyicwxg09/hO6yi3d8hEyC82M8i?=
 =?us-ascii?Q?KcR5P8FLqw/RTdlmsZX2Tv65je8QPg5xzEkyhLmxvWC5SEwk6rrc0JRAtEtW?=
 =?us-ascii?Q?ViIlUvWNHM6tViqL+Qt87n1nuxjS/uIYj1xQs7Lzzh9yLijHQHS+yaDzs9bl?=
 =?us-ascii?Q?9ZIT3SPq8FCw6uY6vUd5O2hpUzOGSDmo6FwCHC5LCKVIP2xWkhLUT+3QqsQU?=
 =?us-ascii?Q?J1//iw/aYP5Zi0FDlZStPho9tBUnIFgjICgUQaz7KahOtFSNM/aY0UMmOWuK?=
 =?us-ascii?Q?9dFntRLKhx+B35xKAa8z0j6uEilAUdAxnSvmFg0Sx0o5pwzGVQjdiQpWzOAS?=
 =?us-ascii?Q?iSgM+s+YLSjvLtIWg815uR8ASexrRCyIqE12Q4vPGNns9fb7RQ+Q195TPSLQ?=
 =?us-ascii?Q?gltdC2zdaufpxf1kUgYdPFDA8UWU9pCTEWE+5zqu2JxgxlFqEzmCogyThd0H?=
 =?us-ascii?Q?92in0nNwqHJr+aHyKc4iSb4Fi+4hqR0lJuuWafHZKl0BbGnDh50A1thrJ+qF?=
 =?us-ascii?Q?aslf74l3Y1fxpRSmexofeLCoOdzOdA3oLgfTBB1SZLAkjuj42I+rRwJtuqcQ?=
 =?us-ascii?Q?JkyD0KM4gGOhezinq+93IqSpPC1dD2gILwgNAnWcOC8VUoLRKaDL5FEH+P3h?=
 =?us-ascii?Q?fA/jHQAY9brXUtyR1orMl7WtflFSKWr+3+sjZLRhAPncyEWhso8xlAD4qsOT?=
 =?us-ascii?Q?mojvAaeyPnX+Hugblqcn5NulYsuUFel3CBSrv6HsiGgSyMGsorPStPIrNoa8?=
 =?us-ascii?Q?4wtSetoPJOXwvzNPxOTj6ze8UKJeKdUNnLnlUMRFT9MOYdK/67LtR95qaOnp?=
 =?us-ascii?Q?QNpjoqZxNypIqtcVwDfmHxALFYOQ+sgRVeCin82oPSDUzmqUnMtaTsM4uo8D?=
 =?us-ascii?Q?pM9upjUqGPWRp5Mx7jc3qx2BEG0X5pjIBHEN+biJPl5gwPQ1pjUsPED1mjGh?=
 =?us-ascii?Q?EPY9GKo6heP0sc06rGnadH6RoNeLmrplDzOLubjfA7iKmwanieX4cGcnXW1W?=
 =?us-ascii?Q?jeadbaeb/+dZFKbQWShK5qynXm6QYKeOLAshV1CSWe84c1s2zl84pWbLgFe+?=
 =?us-ascii?Q?B0L0p3OgTceeexsA56ykEH9INSY107VZdP0VbCi//ZDCh1vjU/DBCahQxwZE?=
 =?us-ascii?Q?ONfZDTVqNcOyLpsMDIokdNDM7N8sImzdVrdeyCD6mSDCNaX00+YdyF7u9fVB?=
 =?us-ascii?Q?z/awm41muUHAYI+S4HIj3PCPu7RlcWuZwervjfWYU4zqma5OtPH4nyTePZSw?=
 =?us-ascii?Q?MO6+AsCp9ikbjCfJqUIOFMA+5u+MyouRbvq+4kNCDPj4VJVHfxXgs+LhedGk?=
 =?us-ascii?Q?WiXA1zoXTQQUMoGJ/ll5RVpNS3lE7VJFXwSontn+fUyWPd99NIUnTK/bpih/?=
 =?us-ascii?Q?URpql5jGD5EDcUrD/th54Uw/E6g8bNsrdDBqnSC13tLPpEMOXjhiKQBNEIPs?=
 =?us-ascii?Q?Sq/EaIAbO7NIKO+yYWWukIOoRSeLw4gOLUrrXh7UHtG7cyKlQg0Mv9SHYhyA?=
 =?us-ascii?Q?+nEBh0Cw92EW7ldXHRt9ktucbnqF9FitQSsSEXptkWREvYR6f4I3ieZJzb0B?=
 =?us-ascii?Q?v3ozEEPBb6upJJgc/b6UT82CwmcYUBCyA5WzMijL8n3eFUsuk+15uzXEqnRg?=
 =?us-ascii?Q?os0TJGY/tWg9d5RCpUugZ6zx0fxL9ngaqQkTxCcCYSdYvt4oP7KIulEs9v9e?=
 =?us-ascii?Q?uiHzQ1IVHA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2eafbaf0-252c-4328-748a-08df600368e3
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999224.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 08:13:07.3636
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SZRNVwrM+tjgnFrekumVmg+z9K5q4qqc0vQfWFexOspWER4lwhQ2o/dKApYVseksmzfGc1LkK2NPqZ9oTj1xcw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6244

With pci=pcie_bus_perf, enumeration can program an MRRS above a
controller limit before the enable fixup runs. A subsequent driver
call to pcie_set_readrq() can also undo the fixup.

Record the existing Keystone, AM654 PG1, R-Car Gen4 and Xeon x2
limits on the host bridge. Apply them to performance-mode requests
during enumeration and from drivers. Compute the limit before
comparing MRRS to the current setting so the kernel tries to lower
an excessive firmware value even when MRRS already equals MPS.

For the BCM5719, check the ASIC revision when a request exceeds
2048 bytes. Keep the cap if the revision read fails and check again
on the next request. Leave the enable fixup specific to A0.

Retain the existing enable hooks and keep the MPS ceiling in place.
A later change will retry smaller values after an ignored write.
Those attempts also need to stay within the hardware limits.

Fixes: b03e7495a862 ("PCI: Set PCI-E Max Payload Size on fabric")
Signed-off-by: Kai-Heng Feng <kaihengf@nvidia.com>
---
 arch/x86/pci/fixup.c                        |  1 +
 drivers/pci/controller/dwc/pci-keystone.c   | 18 ++++++++----
 drivers/pci/controller/dwc/pcie-rcar-gen4.c |  4 ++-
 drivers/pci/pci.c                           | 13 +++++++--
 drivers/pci/pci.h                           |  8 ++++++
 drivers/pci/probe.c                         |  2 +-
 drivers/pci/quirks.c                        | 32 ++++++++++++++++-----
 include/linux/pci.h                         |  2 ++
 8 files changed, 64 insertions(+), 16 deletions(-)

diff --git a/arch/x86/pci/fixup.c b/arch/x86/pci/fixup.c
index 795d81c7a4de..ba0b1accf303 100644
--- a/arch/x86/pci/fixup.c
+++ b/arch/x86/pci/fixup.c
@@ -321,6 +321,7 @@ static void pci_xeon_x2_bifurc_quirk(struct pci_dev *pdev)
 		return;
 
 	bridge->no_ext_tags = 1;
+	bridge->mrrs_limit = 128;
 	bridge->enable_device = limit_mrrs_to_128;
 	pci_info(pdev, "Disabling Extended Tags and limiting MRRS to 128B (performance reasons due to x2 PCIe link)\n");
 }
diff --git a/drivers/pci/controller/dwc/pci-keystone.c b/drivers/pci/controller/dwc/pci-keystone.c
index ebf341b45cd6..529b415168a3 100644
--- a/drivers/pci/controller/dwc/pci-keystone.c
+++ b/drivers/pci/controller/dwc/pci-keystone.c
@@ -524,13 +524,19 @@ static int ks_pcie_start_link(struct dw_pcie *pci)
 	return 0;
 }
 
+static bool ks_pcie_is_am6_pg1(struct keystone_pcie *ks_pcie)
+{
+	u32 val = ks_pcie_app_readl(ks_pcie, PID);
+
+	return ((val & RTL) >> RTL_SHIFT) == AM6_PCI_PG1_RTL_VER;
+}
+
 static void ks_pcie_quirk(struct pci_dev *dev)
 {
 	struct pci_bus *bus = dev->bus;
 	struct keystone_pcie *ks_pcie;
 	struct device *bridge_dev;
 	struct pci_dev *bridge;
-	u32 val;
 
 	static const struct pci_device_id rc_pci_devids[] = {
 		{ PCI_DEVICE(PCI_VENDOR_ID_TI, PCIE_RC_K2HK),
@@ -588,10 +594,7 @@ static void ks_pcie_quirk(struct pci_dev *dev)
 		if (!ks_pcie)
 			return;
 
-		val = ks_pcie_app_readl(ks_pcie, PID);
-		val &= RTL;
-		val >>= RTL_SHIFT;
-		if (val != AM6_PCI_PG1_RTL_VER)
+		if (!ks_pcie_is_am6_pg1(ks_pcie))
 			return;
 
 		if (pcie_get_readrq(dev) > 128) {
@@ -840,6 +843,11 @@ static int ks_pcie_host_init(struct dw_pcie_rp *pp)
 	if (ret < 0)
 		return ret;
 
+	if (!ks_pcie->is_am6)
+		pp->bridge->mrrs_limit = 256;
+	else if (ks_pcie_is_am6_pg1(ks_pcie))
+		pp->bridge->mrrs_limit = 128;
+
 	return 0;
 }
 
diff --git a/drivers/pci/controller/dwc/pcie-rcar-gen4.c b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
index 05556a3dc725..37107ac27c5c 100644
--- a/drivers/pci/controller/dwc/pcie-rcar-gen4.c
+++ b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
@@ -616,8 +616,10 @@ static int rcar_gen4_pcie_host_init(struct dw_pcie_rp *pp)
 	struct rcar_gen4_pcie *rcar = to_rcar_gen4_pcie(dw);
 	int ret;
 
-	if (pp->bridge)
+	if (pp->bridge) {
+		pp->bridge->mrrs_limit = 256;
 		pp->bridge->enable_device = rcar_gen4_pcie_enable_device;
+	}
 
 	rcar_gen4_pcie_host_perst_assert(pp, true);
 
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 7c6f2aba8144..b5f42727ed0f 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5926,6 +5926,16 @@ int pcie_get_readrq(struct pci_dev *dev)
 }
 EXPORT_SYMBOL(pcie_get_readrq);
 
+int pcie_mrrs_hw_limit(struct pci_dev *dev, int rq)
+{
+	struct pci_host_bridge *host = pci_find_host_bridge(dev->bus);
+
+	if (host->mrrs_limit)
+		rq = min(rq, host->mrrs_limit);
+
+	return pci_quirk_mrrs_limit(dev, rq);
+}
+
 /**
  * pcie_set_readrq - set PCI Express maximum memory read request
  * @dev: PCI device to query
@@ -5952,8 +5962,7 @@ int pcie_set_readrq(struct pci_dev *dev, int rq)
 	if (pcie_bus_config == PCIE_BUS_PERFORMANCE) {
 		int mps = pcie_get_mps(dev);
 
-		if (mps < rq)
-			rq = mps;
+		rq = pcie_mrrs_hw_limit(dev, min(rq, mps));
 	}
 
 	firstbit = ffs(rq);
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 77efa4c5c960..f4761942d3ff 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -129,6 +129,8 @@ bool pcie_cap_has_lnkctl(const struct pci_dev *dev);
 bool pcie_cap_has_lnkctl2(const struct pci_dev *dev);
 bool pcie_cap_has_rtctl(const struct pci_dev *dev);
 
+int pcie_mrrs_hw_limit(struct pci_dev *dev, int rq);
+
 /* Standard Capability finder */
 /**
  * PCI_FIND_NEXT_CAP - Find a PCI standard capability
@@ -1192,8 +1194,14 @@ struct pci_reset_fn_method {
 extern const struct pci_reset_fn_method pci_reset_fn_methods[];
 
 #ifdef CONFIG_PCI_QUIRKS
+int pci_quirk_mrrs_limit(struct pci_dev *dev, int limit);
 int pci_dev_specific_reset(struct pci_dev *dev, bool probe);
 #else
+static inline int pci_quirk_mrrs_limit(struct pci_dev *dev, int limit)
+{
+	return limit;
+}
+
 static inline int pci_dev_specific_reset(struct pci_dev *dev, bool probe)
 {
 	return -ENOTTY;
diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 89a7c52ac3e5..b21f578ffa4d 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -2988,7 +2988,7 @@ static void pcie_write_mrrs(struct pci_dev *dev)
 	 * device or the bus can support.  This should already be properly
 	 * configured by a prior call to pcie_write_mps().
 	 */
-	mrrs = pcie_get_mps(dev);
+	mrrs = pcie_mrrs_hw_limit(dev, pcie_get_mps(dev));
 
 	/*
 	 * MRRS is a R/W register.  Invalid values can be written, but a
diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index 4a02fc80755d..01375476a744 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -2683,18 +2683,36 @@ static void quirk_via_cx700_pci_parking_caching(struct pci_dev *dev)
 }
 DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_VIA, 0x324e, quirk_via_cx700_pci_parking_caching);
 
-static void quirk_brcm_5719_limit_mrrs(struct pci_dev *dev)
+static u32 brcm_5719_chip_rev(struct pci_dev *dev)
 {
 	u32 rev;
 
 	pci_read_config_dword(dev, 0xf4, &rev);
+	return rev;
+}
 
-	/* Only CAP the MRRS if the device is a 5719 A0 */
-	if (rev == 0x05719000) {
-		int readrq = pcie_get_readrq(dev);
-		if (readrq > 2048)
-			pcie_set_readrq(dev, 2048);
-	}
+int pci_quirk_mrrs_limit(struct pci_dev *dev, int limit)
+{
+	u32 rev;
+
+	if (limit <= 2048 || dev->vendor != PCI_VENDOR_ID_BROADCOM ||
+	    dev->device != PCI_DEVICE_ID_TIGON3_5719)
+		return limit;
+
+	/* Keep the cap if the ASIC revision cannot be read. */
+	rev = brcm_5719_chip_rev(dev);
+	if (PCI_POSSIBLE_ERROR(rev) || rev == 0x05719000)
+		return 2048;
+
+	return limit;
+}
+
+static void quirk_brcm_5719_limit_mrrs(struct pci_dev *dev)
+{
+	/* The enable fixup applies only to the 5719 A0. */
+	if (brcm_5719_chip_rev(dev) == 0x05719000 &&
+	    pcie_get_readrq(dev) > 2048)
+		pcie_set_readrq(dev, 2048);
 }
 DECLARE_PCI_FIXUP_ENABLE(PCI_VENDOR_ID_BROADCOM,
 			 PCI_DEVICE_ID_TIGON3_5719,
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 4c1b1e557a60..9fc03a5e6504 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -660,6 +660,8 @@ struct pci_host_bridge {
 	void (*disable_device)(struct pci_host_bridge *bridge, struct pci_dev *dev);
 	int (*reset_root_port)(struct pci_host_bridge *bridge, struct pci_dev *dev);
 	void		*release_data;
+	/* pcie_bus_perf MRRS cap in bytes (power of 2, 128-4096), or 0 */
+	u16		mrrs_limit;
 	unsigned int	ignore_reset_delay:1;	/* For entire hierarchy */
 	unsigned int	no_ext_tags:1;		/* No Extended Tags */
 	unsigned int	no_inc_mrrs:1;		/* No Increase MRRS */
-- 
2.54.0 (Apple Git-157)

