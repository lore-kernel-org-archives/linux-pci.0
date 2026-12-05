Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796444114;
	b=tahUmc3Fup/J1tdOq4J9NQ9ZDLLv3FkPWOT9RGfd6PJa2RN3Y0ZPCx0wFOJv43OzXLgF
	 Fu+wtgu/KS2YfsGnXPr6zZEp7KTrA+20A8yQJuIZjhFwGabdb4OA3zf47dXN9PTdPr/PG
	 IW483nZshlKn0rvCHvoiKACjYImfsgtm3JPfHjVeUF0Ofl7i5KEqz5+V3Q93FphYSEPE3
	 E31nobQ8+qfq69LgZhu4ktrCqe6nmeCzFUQQsMi4VFubg6mv1micTPJdgoYgjQhCI2cvX
	 iAQas0e67kExrZyyjR0tp9tDmbQAnUBMK5W7qSE73CbPSotMpYDAbMZASMY0/qGBHgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444114;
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
	bh=5ZyeGvvUZPqsO2aQSeCi6jx14oKExYEWMlq4NBddIfg=;
	b=cLl+aeJg7eM68H2yCTSQRiPFZdYH5iTTrKzJeOJi5jgMNbKYghnvbCRCEa0FeYQZMaxZ
	 nPMbCw21T1KeRY8T0x8rh91aNRzHq5jt+BViR9P+lXDfhGL9Cv43jKE3FjwHWvJpl+hAo
	 4bfDAsA8AuchfhnMgogGlKnM25ABntF8m5tkQDIcN4d5+C7vFpZ7kaqonZjBaiWFaMyD4
	 jpNI4UAXwnPQPjd3GpLPXiPpZhNtOrteSfid2Ohi3iOi6sD6o3WoIWb52mf1xSJDm/NWn
	 nTNes27XKRMLUqCxH+mXTdWDzj1P0m+NPeixPQBZhW7p484/33amab/rAbu2URulQHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FX2ARhp3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.26
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011026.outbound.protection.outlook.com [52.101.57.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F36B1606A336;
	Sat,  5 Dec 2026 04:15:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F36B1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FX2ARhp3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eL3ubuHay0pejSH/MNNSj7E8pwLKd0ZU7RUwGU82orb/fPYBq3W0IGrvtApdjVGfE9mfOtwu/szawYz6GVH2rQ694PTb7yi4kGNN4d2VMwp+Y485SOilADfDAyV1xigu71m1WLh2lthROnr4MdngoX3US2fbIW2uHXVmBvaM99hbg89+++2RIEhlevcYmdooL6uMXTe5v39oPCmhao/3nuBv8pCVCKNxzFYd7YnoeEcaBwmZd6hg8iBZ5aonjb/qUicfy5gqdAwHKO98HS6gvT+tJb53k1f85p/dxt2UY4oGIsIT9PjttyA0dqbpWkG9mWKoRzWARjIX9J1yVyZSjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5ZyeGvvUZPqsO2aQSeCi6jx14oKExYEWMlq4NBddIfg=;
 b=evsQ8knH2qb8ce3dB6P8j9LWYUV+IC5wobIWoMP75iEXBS4n8N4MvJHy+TESE6y2a+J+WYG/v7ROcQ0UsSuhmBd5HWrRrAFY3i/vsRKybVa3RypEiGZ+6WzbtyD5zYqSDo5Vw4SObwYKx368pR686V5nz9lfGGPQdFINiG4MqaKW8Xqo0kzmtKkMI/gJ+XhsAkS46JP4iAXZjgKm4S2NCNaSOooo9djuyU9OXiwNKHevoXT3UCLcAFS7iPrsD5h0rs/rz5taUxpOp57ypUAUL6hFC7M1xNYhbfX7fU6hIImKzaVtRehC85zLpOzDWvFa7iwTlrJu5BXsNi2MkKAb2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5ZyeGvvUZPqsO2aQSeCi6jx14oKExYEWMlq4NBddIfg=;
 b=FX2ARhp3ayDM6UPJGOedXuUCPhYK1FnkQcHItteMHoVZLznvtFml7vBlAmGyGKTmHefyowBCYbqo+kGlL3juH1LzKKY99jD78w5pXIwSHbOfbnHqPeeq1mFhwFi9Y52F8FK8Y+TEEEu+AiaYjW+cdMoIeTz5GOlsOskuszp3Gwnc2WYvHE21uLRqUenz7UH0+B6WTfO/PzHiy51wvM6ubM1YACO+o4MPZwgeqPjkkgVzZeoBG1o1Cbg1w+qRcHYHV7F2F0KtAJfTen5uffaObQfZ0o4abYtvxveKqTzJHim9lNluAmAZ81oiGqUgpdnFBXUzoi3KrjLL1orf74U0lg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DSVPR12MB827618.namprd12.prod.outlook.com (2603:10b6:8:3e5::24)
 by CY8PR12MB7489.namprd12.prod.outlook.com (2603:10b6:930:90::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 04:15:08 +0000
Received: from DSVPR12MB827618.namprd12.prod.outlook.com
 ([fe80::c673:6b00:5b48:b56f]) by DSVPR12MB827618.namprd12.prod.outlook.com
 ([fe80::c673:6b00:5b48:b56f%5]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 04:15:08 +0000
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
Subject: [PATCH v18 02/19] cxl: Share CXL port upstream PCI device lookup
Date: Sat,  5 Dec 2026 04:14:36 +0000
Message-ID: <20261205041453.3946529-3-smadhavan@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205041453.3946529-1-smadhavan@nvidia.com>
References: <20261205041453.3946529-1-smadhavan@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY1P220CA0047.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:59e::9) To DSVPR12MB827618.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DSVPR12MB827618:EE_|CY8PR12MB7489:EE_
X-MS-Office365-Filtering-Correlation-Id: 7ff4127a-0ed9-4fd6-898d-08df52865946
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|22082099003|18002099003|921020|56012099006|11063799006|261009223027099003|10067099003|261102130727099003|261102123227099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	rFVzlgJvUSkUZgRREDtnspsm4DZbzpNS50/Z3zVIpUdFRTfQMWARoHHh7sEK9HjPAhkx1ubsv08WERkM7fgE0jMNaPqIls92QSKfuhQaqEFAbWcX+Nfuu7+bED6y3DjLO55e+FySyVgGouCGYV61NkVl/SC2uj/m2IhlS+5C4faheng7HACYU5Qu2/ad4P79nhP9n5maJy9fXCf1ci62eI2ymVguC5X6WgIRq2/sS+YKPiF/qVnI4ofnXdpof91uP2LTx831/pkjuOOj+kzalwP15nJA6/hpiI+ONioi0SYDKXSuAjtqNwuSvyakAt7aBhv5t7xRYBmoHcSg04nPHAuAGqmngLlcytyuRGKBvCeqjkqiY14KAWu2WUM5gwY+Uxak8A4HwhjZu92/Mxly8i7XDie/CGLixC0j3gdavHPiUIyr+eDRoacCAagGx1EFOU4EKEywmAcfzMfMBSAmxdHLECZ16IB5W4d5gnewWV+a9Fa8zZx/zS/LZXezEdYDXlPL2HNHf+g5BLNNYyxUFBb/+1HscLxBCIQI2lXSxL8MW/1T/4A0WtY35AmiSey+zGkH2jO197ZOexlkrLu+cxTtQOXZaRNlJIRYiF3qc2Wj2aq92EgLlmuQCkbF0ph01MNFz2RAbF9mLuBLFpN6Y9vPxfA5ZANHL4qwBPtZO2cfzPaYg0wQVhulp2j1J6oaKlGALveVFehHbfqfLejfRA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSVPR12MB827618.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(22082099003)(18002099003)(921020)(56012099006)(11063799006)(261009223027099003)(10067099003)(261102130727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xwzl+sR5C7G5pyxUxaBUouxTNX18QEAVmINeyxgcjCEslR1WV0SYc8RshBRQ?=
 =?us-ascii?Q?dF/jAhl6RIgFw2+oPk9LPpZCgKdHeslvk+XMjUB1t+FZ9ARXoV1bsk/nZE9L?=
 =?us-ascii?Q?x5kujFJUTNmQkHJ22GvvCIUaYKeaH1PkQoAbuKb9uLM7cnfM4WrKjHg0Y9cm?=
 =?us-ascii?Q?qcg0Z1+0OKOyacqF0fQ9heZWfCRiVfsP38o3TiWN5blkicgv2/JfaS9YVU71?=
 =?us-ascii?Q?8eSjbtgn7JAEPTPu9CBe63d+8AvacsmOvPi1Ln06ICp7xBEtuDmFxxXAZpTY?=
 =?us-ascii?Q?S5rMcT5HZk4yRE2+q32me/YgWlpxAhwSLC8QMCzksv8UgiEnus6e9yvKckxj?=
 =?us-ascii?Q?wielnb4nWBioAZPwtdma7Mezfezkda1Vpw5P3L9JdiX3qrZIzuAIPmtxPdKg?=
 =?us-ascii?Q?AmVwb48vMDvDjPxVi8faG3VdpUp6sH2XUgCIMBXAIe15PU/RoujyqEy6KNuU?=
 =?us-ascii?Q?eqaPuCbCXfObjUX1trepsU+6zAtNhFuy6RGgxBsSv5P3o24JwFcqvTrV+zyz?=
 =?us-ascii?Q?6YILzXw1NqJzTqyOqNcTEYOw3FzOX0svmIgQFDyfi2+GB49sHE+KsMgg+JBS?=
 =?us-ascii?Q?7lg43aby42nbTCmjP5uvqrCTJ0DVIPV/YxefXYwqKhBmUfjNGrDn/r026VSD?=
 =?us-ascii?Q?Pwv9jFk+FS+YuszKPac0YYbr0jQIcke2HBTrJmDItydL8cZdxwU2wiG/ztXJ?=
 =?us-ascii?Q?0yF/0XFMpRacfJB0CVQipVirRgZ0aLExmq3RO3+rgzWBdYTVjHPlK4RY/VUV?=
 =?us-ascii?Q?FR62jujkBSuBgecOHVOb4siEsgKxUKI5Q4GArT7QOHhirz6Xl8CMKXd8lx3e?=
 =?us-ascii?Q?4ldi1bMpnN7h9hZ+ZIiWfpqm6NhzLrWeP+Y0z9prNOCOjrr3K+jM47OfE3Zs?=
 =?us-ascii?Q?niJ+YV+yY2C1JAWGJtt8XnAuQzM7obb2KPt8PEg32eVKyXu02ISvlzNYpS/T?=
 =?us-ascii?Q?nXxIOilemuvY3FEpLiGoqTrBWCHsCNszwYmN/CLLgRyYFYZDQR5cyXjR/iPF?=
 =?us-ascii?Q?+U9Cr+WgDbV+mGsoSIWwox476Vq7zUQn+/NO6evswkhs7TnLqQ3J7CWVayhM?=
 =?us-ascii?Q?7vkTz23fd6q5xfoDIW7z0cxSQpgbY7rP8KS0Z7rnFcVKoLsk/OEGsjW9DcI+?=
 =?us-ascii?Q?vAxu9qxcdAAPGT/DdL4fuI319csY1pVIr1ncTY01Ifdryt9o+zesUl0Jz+ax?=
 =?us-ascii?Q?/z9Hc8qc494P6/HUvycPoGdzMkcyhzwX21v2VlEj+mCUOaD1wDmmLYjoScGm?=
 =?us-ascii?Q?e30Tzp3eLb4+ysE9uoHfP5/x/mQvhB5jNMSyMSJ8yKwwAvmzSAIvHX1uJroP?=
 =?us-ascii?Q?vsLtuNqxSYZ1GgrZJ+rEXi1+du2KYMXuU9tM0ZbKkd2U76fdfexeAxZlecBG?=
 =?us-ascii?Q?EPSuHNRj6LBRQL5FAklbrJy+xHeUvmgi3uo43pY/WDErDtNVZ9bgheyXrus7?=
 =?us-ascii?Q?A6Qs2a/rH2WNmTsjV/MvsxcWqTQoAl6CjcUIXBpqeYkRDTMexLBADijXE3c4?=
 =?us-ascii?Q?xqB+c3WSdbStIgMf+HDmhxeYGRuO5Nto5mVRIeYQT/TOCQn3oMkxdUvrQZCb?=
 =?us-ascii?Q?sDQFE5gW+Ov64tgzLRVhazMso9bNKOBcy10XHHNirWfEw/5+98U7TZnN51O4?=
 =?us-ascii?Q?feFjCJSsxPu7AVeujc2TL6s+M89qhR1Rn0cchICj0LbLu7KN4VetgcYA75Tq?=
 =?us-ascii?Q?GFG5Eu1YyeIT6BXavllIu9IXRAlrmT19q8LBXiRI/igjv8pgs7bVog783kDK?=
 =?us-ascii?Q?NgeyDkyWDA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ff4127a-0ed9-4fd6-898d-08df52865946
X-MS-Exchange-CrossTenant-AuthSource: DSVPR12MB827618.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 04:15:08.8057
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Eu85y+auwdxUeKz4x1nKk2F0jeUzggnmdybOhDfTXliJNlfMwU9ksU8tTGvjrwQtDnGl1mCycgHYbEwiwe9+Hw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7489

read_cdat_data() resolves a CXL port's upstream device to its backing PCI
device. HDM cache updates need the same mapping.

Factor the lookup into cxl_port_get_uport_pci_dev() and return a referenced
PCI device to make caller ownership explicit.

Use automatic reference cleanup in read_cdat_data(), as suggested by
Li Ming, so early returns release the PCI device reference.

Signed-off-by: Srirangan Madhavan <smadhavan@nvidia.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Dave Jiang <dave.jiang@intel.com>
Reviewed-by: Richard Cheng <icheng@nvidia.com>
Reviewed-by: Li Ming <ming.li@zohomail.com>

---
Changes in v18:
- Restructure read_cdat_data() around a cxl_cdat_read_validate() helper
  and __free(pci_dev_put), removing the goto/out layout (Dave Jiang)
---
 drivers/cxl/core/core.h |  1 +
 drivers/cxl/core/pci.c  | 67 ++++++++++++++++++-----------------------
 drivers/cxl/core/port.c | 26 ++++++++++++++++
 3 files changed, 57 insertions(+), 37 deletions(-)

diff --git a/drivers/cxl/core/core.h b/drivers/cxl/core/core.h
index 79918fde1575..ee639ac2c670 100644
--- a/drivers/cxl/core/core.h
+++ b/drivers/cxl/core/core.h
@@ -157,6 +157,7 @@ long cxl_pci_get_latency(struct pci_dev *pdev);
 int cxl_pci_get_bandwidth(struct pci_dev *pdev, struct access_coordinate *c);
 int cxl_port_get_switch_dport_bandwidth(struct cxl_port *port,
 					struct access_coordinate *c);
+struct pci_dev *cxl_port_get_uport_pci_dev(struct cxl_port *port);
 
 static inline struct device *port_to_host(struct cxl_port *port)
 {
diff --git a/drivers/cxl/core/pci.c b/drivers/cxl/core/pci.c
index 125abb36df7f..1dd16d0f17f6 100644
--- a/drivers/cxl/core/pci.c
+++ b/drivers/cxl/core/pci.c
@@ -556,6 +556,27 @@ static unsigned char cdat_checksum(void *buf, size_t size)
 	return sum;
 }
 
+static int cxl_cdat_read_validate(struct device *dev,
+				  struct pci_doe_mb *doe_mb,
+				  struct cdat_doe_rsp *buf, size_t *length)
+{
+	size_t table_length = *length;
+	int rc;
+
+	rc = cxl_cdat_read_table(dev, doe_mb, buf, length);
+	if (rc)
+		return rc;
+
+	if (table_length != *length)
+		dev_warn(dev, "Malformed CDAT table length (%zu:%zu), discarding trailing data\n",
+			 table_length, *length);
+
+	if (cdat_checksum(buf->data, *length))
+		return -EIO;
+
+	return 0;
+}
+
 /**
  * read_cdat_data - Read the CDAT data on this port
  * @port: Port to read data from
@@ -564,26 +585,13 @@ static unsigned char cdat_checksum(void *buf, size_t size)
  */
 void read_cdat_data(struct cxl_port *port)
 {
-	struct device *uport = port->uport_dev;
 	struct device *dev = &port->dev;
 	struct pci_doe_mb *doe_mb;
-	struct pci_dev *pdev = NULL;
-	struct cxl_memdev *cxlmd;
 	struct cdat_doe_rsp *buf;
-	size_t table_length, length;
-	int rc;
-
-	if (is_cxl_memdev(uport)) {
-		struct device *host;
-
-		cxlmd = to_cxl_memdev(uport);
-		host = cxlmd->dev.parent;
-		if (dev_is_pci(host))
-			pdev = to_pci_dev(host);
-	} else if (dev_is_pci(uport)) {
-		pdev = to_pci_dev(uport);
-	}
+	size_t length;
 
+	struct pci_dev *pdev __free(pci_dev_put) =
+		cxl_port_get_uport_pci_dev(port);
 	if (!pdev)
 		return;
 
@@ -606,30 +614,15 @@ void read_cdat_data(struct cxl_port *port)
 	 * bytes for the DOE header. Table data starts afterwards.
 	 */
 	buf = devm_kzalloc(dev, sizeof(*buf) + length, GFP_KERNEL);
-	if (!buf)
-		goto err;
-
-	table_length = length;
-
-	rc = cxl_cdat_read_table(dev, doe_mb, buf, &length);
-	if (rc)
-		goto err;
-
-	if (table_length != length)
-		dev_warn(dev, "Malformed CDAT table length (%zu:%zu), discarding trailing data\n",
-			table_length, length);
-
-	if (cdat_checksum(buf->data, length))
-		goto err;
+	if (!buf || cxl_cdat_read_validate(dev, doe_mb, buf, &length)) {
+		/* Don't leave table data allocated on error */
+		devm_kfree(dev, buf);
+		dev_err(dev, "Failed to read/validate CDAT.\n");
+		return;
+	}
 
 	port->cdat.table = buf->data;
 	port->cdat.length = length;
-
-	return;
-err:
-	/* Don't leave table data allocated on error */
-	devm_kfree(dev, buf);
-	dev_err(dev, "Failed to read/validate CDAT.\n");
 }
 EXPORT_SYMBOL_NS_GPL(read_cdat_data, "CXL");
 
diff --git a/drivers/cxl/core/port.c b/drivers/cxl/core/port.c
index f3705ea44db7..e4d593a36514 100644
--- a/drivers/cxl/core/port.c
+++ b/drivers/cxl/core/port.c
@@ -34,6 +34,32 @@
 static DEFINE_IDA(cxl_port_ida);
 static DEFINE_XARRAY(cxl_root_buses);
 
+/**
+ * cxl_port_get_uport_pci_dev - get the PCI device for a port's upstream device
+ * @port: CXL port to map to a PCI device
+ *
+ * Return: A referenced PCI device, or NULL if the upstream device is not PCI.
+ * The caller must release the returned reference with pci_dev_put().
+ */
+struct pci_dev *cxl_port_get_uport_pci_dev(struct cxl_port *port)
+{
+	struct device *uport = port->uport_dev;
+	struct device *host;
+
+	if (is_cxl_memdev(uport)) {
+		struct cxl_memdev *cxlmd = to_cxl_memdev(uport);
+
+		host = cxlmd->dev.parent;
+	} else {
+		host = uport;
+	}
+
+	if (!host || !dev_is_pci(host))
+		return NULL;
+
+	return pci_dev_get(to_pci_dev(host));
+}
+
 /*
  * The terminal device in PCI is NULL and @platform_bus
  * for platform devices (for cxl_test)
-- 
2.43.0

