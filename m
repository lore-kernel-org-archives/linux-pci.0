Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796444163;
	b=3YH5J6VicNjNHmjqBNbvP/doKSi4wsZkXM2pJFhYxZQ1Wkl9nq1Hb9zC/4j9YfACgAZs
	 9PL5YU+zKwneI+dqWoiAnFAJ3T28dICLv0yxJUXj6gJU61IQpsN2hUol9jr1XsCPfqIhI
	 slsX1k5tf21cj1bDrObMtdzdFAUkzig5xHNz59s2JdKDGqYc1LR7Jry/W/W6y72T7ARrr
	 02+rNr2smmhN6pGflQALQgw9y82YEVPftczdfrdGgUBXgzLj1TMRLvQMpCFU6aMiid1jm
	 V2vSzu+pFcjq0fOLKW8v2BL9o9204pl6fFnksjYub8gsoRZIXDzXwIT0vxGcRP/+dkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444163;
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
	bh=HNTx3YsKUOrwQW1xbwfO5HPGFahmI+kKsh8s626L1vM=;
	b=Te5I06GiMDdU5B78CwwiaDC7Adb2LO2AvEmZRQytqXYGYs3/ZxXK4/Fonwa363tYlR7V
	 iqN693+gZZ4pcGjKIZIe9t+z/qsd46OmijsQmAwu76yvc+sekfn7//IgNhms7HR6JeQaA
	 DrhvmnPmEgm/hHwonGz+I6khJpp+ylnTiBzJHWbZkKfnjcpMTFotF2DaParF2DSzV7IZR
	 IEzz5ZsOsZff3jD22twvfRLj35j5W3ksYWHL4UuwdyfANwGLyxzs9ozy5oXtaeoqJBynY
	 kI55i7OzwFvhtMeACW0wxMhGIiawvLo8Rcztlt1TMsw5PsWpEkKfUJkXp5ATfpoK5xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=X3AFqz1S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.23
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013023.outbound.protection.outlook.com [40.107.201.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DBA2606A33C;
	Sat,  5 Dec 2026 04:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DBA2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=X3AFqz1S
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n8R7Bgys6OMaOsXvNXxxq75tLVdXPfQqsHvv+sVZRGsXBfHmsvhqXiE+djgQW8wL9ykGGugG8vDo5XW3RMRsTal8J5TVg1F6ZaX9RQ92k/2uPioto25H1D6638NN2nXqyJ4KddYlwg+1SjI+RKsbPBtN2tGqELfIuU+f3a1+23R4QvYWrErnQFdmc9U/GS/pbMNjy0CjU2Et192VHugIeFahPnQcv0NAJ/W0PVZ1/DDZHKp5+EBEObHydliY5BlJVQeajJ5qSmOjftDcK+tj15J1+Qtj65XVOIKjAYkZQdlKUyN4bncauj6aADxriJWM382HCHnByGNfTlv/pWwlHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HNTx3YsKUOrwQW1xbwfO5HPGFahmI+kKsh8s626L1vM=;
 b=H6Cc3oXqQhtridSmD3tAqN9I4N7gyG518iWziDhqvzSp/CCVC7p48ktf/rwT4kJrewGIN9KUzfj0JeW8N+s9umVX2ToBoHf+CclKypWQUOcWycPeH4ljYCjD+3WApJslBed/uLqHwgDJt5DlcHFwXxMR9IkSPq+OFKdE5C0a3dwvHMQG1GqvkjOtR/9lufGUYFGzkFluDWnAEveVSKHGuSmIwWi/dKUByoxvcO9u/P6jLwXbYBKb/Pa2/r1VztezQ6kpVRmNmIMtj9jGHa3Jw9kq4Q3py4yqBzJUZF2+IQtwU/gSdPsOfqm82vS6UMbmelCt0Jy1cqbyYBBATnmWsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HNTx3YsKUOrwQW1xbwfO5HPGFahmI+kKsh8s626L1vM=;
 b=X3AFqz1S/vSZtcKwZbJ/LIc6Rr4edjEdPCa3t+gGNxy8ldgALp+2D775vPWT81lf/Gkjpw/VfJ909GpILU2gNjjyi8ZDmfzKB2xB/vj+nMIwZUroaj5DeypNQweishV1M4EphE2DqqojskAHxmUPPTKI7e6lyiaCt1RiBemj9qqcO0pawo3sOQ5arpLvAdzNLfgUMYSjF8fiHBJW7CfD0SVZBc+aAhKROF1PFfUpMY9CHtmboPcpCNV2wbruHbyC823WNje6vMwjBVhDE3WhuYo+PHlsOdAEWwY3Ivbto9b++fRimMahSq7DnaXlb1orGKYs00jo7T9HinIYrP/sXA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DSVPR12MB827618.namprd12.prod.outlook.com (2603:10b6:8:3e5::24)
 by MW4PR12MB5602.namprd12.prod.outlook.com (2603:10b6:303:169::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Sat, 5 Dec
 2026 04:15:59 +0000
Received: from DSVPR12MB827618.namprd12.prod.outlook.com
 ([fe80::c673:6b00:5b48:b56f]) by DSVPR12MB827618.namprd12.prod.outlook.com
 ([fe80::c673:6b00:5b48:b56f%5]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 04:15:59 +0000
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
Subject: [PATCH v18 14/19] PCI/CXL: Reject reset with unsafe function scope
Date: Sat,  5 Dec 2026 04:14:48 +0000
Message-ID: <20261205041453.3946529-15-smadhavan@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205041453.3946529-1-smadhavan@nvidia.com>
References: <20261205041453.3946529-1-smadhavan@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR05CA0193.namprd05.prod.outlook.com
 (2603:10b6:a03:330::18) To LY0PR12MB727857.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: e8a157df-f1bb-4283-405f-08df52867738
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|921020|10067099003|11063799006|56012099006|261102123227099003|261021121427099003|261009223027099003|18002099003|6133799003|22082099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	chtMdC2sCAaLSb9Y7ERUqteXuGRteIyvJBpbaYw1Atv3N0+pWFD2inZi0Ckb46j7ujmht7V5TY1Qvq0w+DuJ+1e1hPJ2mwFqB5Bujcyd8dGlPpVZfeGv8ZXTLEvn5MAdT+zr3fZ3FWaXz5dfla2mib5zOXohms9LKHrtC9TDNmAmEQqwVWdMU6kdL2OwUPRtoNDbPUbHY6zVYA1Cr8R5kCqxIsjI6C2XrmSlCUk3dzp4NKAcw9E5P+w/H/RikYrblJ0EiV8GR6JH3SFfd5k+/319yMz98KisCCCt+rEdzrblam1rvdGSzvMZTTWAPU6Io4hxPOrjWZNTLK8su/JtSrbwggPCeYZ+vLxaKDntWWl5wAwReht98YtFeRx0J4v5DXQHzT+gR1arqwrJUdfu2dXvqCEEZ0ZTZ40wL3uHUrfTW/8HguYgR8c93MCKiIyWsnVXn/uf23qXaNcEi7Gg3rV4ApDDVQUgNpJhchPdnQ+eb3WomgCc4tIQgAa2nfDsLXXzFzsfaj07Sn0ooI4k3F6/OBlxMn75GxdOE5dWOz3L2NsmCfP1wfKd6DYSGi9KieGxvhlaqzLAmasUqm8zh/HmCs2mnnOgntyq2XLAlAQjFn+L2uBTc57VplSTtk/1SfcD7bjyRXuoaqL3vHp9DtTQZfNIHD4YRjV/jrHl7YX4l2EOpHifSlZwT0vNHNnHeaCFZ8hlfGWPON2xtUOW6Q==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSVPR12MB827618.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(921020)(10067099003)(11063799006)(56012099006)(261102123227099003)(261021121427099003)(261009223027099003)(18002099003)(6133799003)(22082099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?d8x/Edy6iOG1kw2m1xQvohNzpHJ0my2eOWgvLdxGclJN3iz8izA/m0r9sBa3?=
 =?us-ascii?Q?xQEipJ2DxtcBB/ZIUrFcIjbJOZsMsQpaSw8ZvSBg+ghE5kKvcYhGMswG+C82?=
 =?us-ascii?Q?3pgPv+r/69B60T0M1W0rHwIIwoazN5MGOxo9/ql3CXkDeihAz8hCkhtU+XCJ?=
 =?us-ascii?Q?ltgM1B2XgMqwGB0dlYF1YNrAllwa9/0yF5hz1yUKnZlTcMYeUDtoa9AjgcCV?=
 =?us-ascii?Q?KPVmN9d4zBkl0K+2zPmczgohvUiJnevIKFmGcdQQrH8Sj8o6/ifQr9vceEzi?=
 =?us-ascii?Q?0jgzfvBDZ+/vVgGYrb4Po38DvxOAUkPQLGjy6P6WyCb6wrJyIn60QVWMHPSj?=
 =?us-ascii?Q?+TKqLRDvMsJDJnnNHuZ2JabBS3NcYp0A6AZjR4pfliaGbGelw7VrolHXLAUm?=
 =?us-ascii?Q?ANAS6hl8UJGTmzF+WNsjXPLopzcJfPUPyIYlF/OI3E3Nagu5j8Rw37cbLDj6?=
 =?us-ascii?Q?joNZHhbMc2vNqs0PAUxtpyDq6/KoZOq/drq+Tr18BAz+4V8HArwhr0iobgoL?=
 =?us-ascii?Q?XuDY35ZWTmUvF3psPeDIkrdZDz3waA1q1x2GmWRhn9B1CaFIvv/U+vAYRJCl?=
 =?us-ascii?Q?YB7GOUd4Wkhf2VAh20SDMpPwIvVebZh+FxekpD5eHNto1YIKIAMEVhbb3QKS?=
 =?us-ascii?Q?Ik22J2Ll+b/FElgKcPAhn/K3EB88xW8pv7r1Eur9oH0IJmSUDak2+HoSDfcl?=
 =?us-ascii?Q?CAcD+zKgmsuhecclRUxpyoo9N+4xpF5BMSEd1NSfU78h7eH2bnQYjcPEFRp4?=
 =?us-ascii?Q?hYD55EpJ4oEG+1VFdKGvjj66siP5VYj2jJCXpjYNmbDKmcVaL2sN/uX4P/Ot?=
 =?us-ascii?Q?YcRbDYCx/B/HLmaKRmRv/xvhEIaYeM2lxRnz3+d/J3iukkjsiDekBPn6QQ2X?=
 =?us-ascii?Q?0mMJzTJb1cPVifXYNzn0O8VoEgZH5qOkguzhqWLZ4k6FTzT1QMJeMu7G91Mu?=
 =?us-ascii?Q?hkXoGDutTiOj1U7ngykU2DB3BJu7+McLP1iZAO1cP+RMpo0my2WAYQ5785JM?=
 =?us-ascii?Q?B4PnG2dDE4agV0FPoCSPYki71vNdUYMtoxzgZ1a9a3n6y+R2P+7k3D5MyIam?=
 =?us-ascii?Q?TQY0HkoItPxr9GHE47gF0xRnEqy8pR5rp4o5+ypbj3y85x1ePOsGUrVq3Mvr?=
 =?us-ascii?Q?3OdWvr1pfcmi9576jfMSNuEzob7Xr+3si95S+PqS8DAYKGw9rX1CqAi8q5xa?=
 =?us-ascii?Q?ovmynCZI5/xH282NJQKkkOekSRuxTMplIIj2HcYFzqz5I8RLN9o7Aisd/xUe?=
 =?us-ascii?Q?RaLXuwleG9fJmQgwiIWyZL87VMzTIYVRrlQdlbfhTg60FVTeVkkpvijN5GG4?=
 =?us-ascii?Q?fElC7LIdD28se1CKUQJt/m1r+cRLZO7+4BlxYbqMhbEoRpDprKU8dbMBVoSs?=
 =?us-ascii?Q?jHqZMdHWnJpSVC3PCnQ4Xoq5mVtuu1GTCT9hBtWvkWUDQExR+wBPMetN29zR?=
 =?us-ascii?Q?Bv9T1t8ga88R3b0AYjtm6KjuQDCcqAJof8Qa2efCPUbFjb7O8jjwZfVKA1sL?=
 =?us-ascii?Q?l/Q0CFZTbu4/tS6+IObyXV0rv7l6ianSYXR6l24EzEfDV02TukiNDWvYPtGY?=
 =?us-ascii?Q?MGRxVw2cQP2Ef0KfU4MYoXWqwDk2RdwzEyjz+c/LeTjsB+Momk9fH70yyzwy?=
 =?us-ascii?Q?UDj0LkYE78AMBLfe2obQ6FnPo1Y0sNF8aJM9SRghDx0rrKKRx+kYd7T0EwZJ?=
 =?us-ascii?Q?a7TiLMmSoOk84JLtV+mg96wr5epHEvySf8sjdv4wYqsm4FomQ+N2ni2ogzTw?=
 =?us-ascii?Q?YOSmFNPylQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e8a157df-f1bb-4283-405f-08df52867738
X-MS-Exchange-CrossTenant-AuthSource: LY0PR12MB727857.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 04:15:59.2806
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CiYkuGygakSUzO4+uzudANzcl2pvNmEFZAE1LjQRxYGuX/BtfOTTqXWFn6fBuc6I0f/V7MoSuzi5SgTvMjY85w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB5602

The per-device PCI reset interface must not reset sibling functions.
Reject cxl_reset and cxl_bus for VFs, multifunction devices, including
function 0 of an ARI device that has other functions, and PFs with enabled
VFs.

Suggested-by: Alex Williamson <alwilliamson@nvidia.com>
Link: https://lore.kernel.org/linux-cxl/20260626160846.426e71b6@nvidia.com/
Link: https://lore.kernel.org/linux-cxl/6a50441e2bb5e_3cabcb1003e@djbw-dev.notmuch/
Signed-off-by: Srirangan Madhavan <smadhavan@nvidia.com>
Acked-by: Bjorn Helgaas <bhelgaas@google.com>
Reviewed-by: Richard Cheng <icheng@nvidia.com>

---
Changes in v18:
- Also reject function 0 of an ARI device when other functions share the
  bus, since ->multifunction is not set for it (Sashiko)
  https://sashiko.dev/#/patchset/20261105185917.2667656-1-smadhavan@nvidia.com?part=14
- Check for ARI siblings only when the reset executes. While reset methods
  are probed, the device is not on its bus list yet and its siblings are not
  enumerated, so the check could not tell whether siblings exist and rejected
  cxl_reset and cxl_bus for the first device on an ARI-forwarding bus. Found
  while testing on an ARM64 system with a CXL Type 2 device.
- Keep Bjorn's Acked-by and Richard's Reviewed-by, since only the point
  where the sibling check runs changed
---
 drivers/pci/cxl.c | 10 ++++++++++
 drivers/pci/pci.c | 13 +++++++++++++
 2 files changed, 23 insertions(+)

diff --git a/drivers/pci/cxl.c b/drivers/pci/cxl.c
index c90715c5a6d5..0c60f6d7bb4f 100644
--- a/drivers/pci/cxl.c
+++ b/drivers/pci/cxl.c
@@ -579,6 +579,16 @@ int cxl_reset_function(struct pci_dev *pdev, bool probe)
 	u16 dvsec, cap, ctrl;
 	int rc;
 
+	/*
+	 * ->multifunction is not set for function 0 of an ARI device, so look
+	 * for siblings on the bus. Skip this when probing: @pdev is not on the
+	 * bus list yet and its siblings are not enumerated.
+	 */
+	if (pdev->is_virtfn || pdev->multifunction || pci_num_vf(pdev) ||
+	    (!probe && pci_ari_enabled(pdev->bus) &&
+	     !list_is_singular(&pdev->bus->devices)))
+		return -ENOTTY;
+
 	rc = cxl_pci_device_dvsec(pdev, &dvsec, &cap);
 	if (rc)
 		return rc;
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 7c6f2aba8144..5a8338340d23 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5064,6 +5064,19 @@ static int cxl_reset_bus_function(struct pci_dev *dev, bool probe)
 	u16 dvsec, reg, val;
 	int rc;
 
+	/*
+	 * Reject VFs and multifunction devices before walking the bridge's
+	 * capabilities: every VF behind the same bridge would repeat the walk.
+	 *
+	 * ->multifunction is not set for function 0 of an ARI device, so look
+	 * for siblings on the bus. Skip this when probing: @dev is not on the
+	 * bus list yet and its siblings are not enumerated.
+	 */
+	if (dev->is_virtfn || dev->multifunction || pci_num_vf(dev) ||
+	    (!probe && pci_ari_enabled(dev->bus) &&
+	     !list_is_singular(&dev->bus->devices)))
+		return -ENOTTY;
+
 	bridge = pci_upstream_bridge(dev);
 	if (!bridge)
 		return -ENOTTY;
-- 
2.43.0

