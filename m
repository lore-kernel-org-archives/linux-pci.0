Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796444152;
	b=fx68+Eud2EbjSfr2+5nmiLwRBLdtyYwI6H9gOzl1KbFrOhdRAPQ3wUKP9yvaFiZ8j0lC
	 dFGNO2nAdywtwnXMVoD4tAiolGHgLnoMbF4uXDCa03nY6G1dgfbEjesPGWy/n3yvg+AAD
	 4T4ibBSFtizl7djuQnH+09U5v44fs4zLE522gfxsol3s4rbsQlaCJJC1JvmKvDwv7CC41
	 2DFsbVFjdiRegk+7XBfPNnZX8BQemjH4SH3iJ6FheLVrsnJBnLgDlcC9k7nk1EsJkFW2P
	 kX7Dcv1/3VCDD0sYAg6rUIwBYrGat66yGEEO4x6cZt+NESnQu4I++sLXoW9eorVEKqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444152;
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
	bh=8Qza3L3HL4i3LBLIXn2V8nuiuHHtTSAetoZua0kwTUM=;
	b=UOLN/fL5ekXDTwyGOwXVaPUk5DqUdCn0ZVN2MKG2sLntTV+Yzj34JwE5wDk+jAE1RiC9
	 jyfphReJB+RDp5KZaE6mL16+0f+C/S10ZgdTMfWKiJL54N1b7JWoqea6vvsGtxGfZagDg
	 HHAFbizhVEeX0GjGoSp7txrVU/jy6tuHVVAnAFi+Sy53ImMndWCHGFFEWaLJU5w8LeHwv
	 KhaONG4QTmzhgNn8q7u58PHDP2Ik+so0NqL9rlI03haG8gxNhpY1iUiHBCF3VSjEC9dtf
	 8NGJYwFs94tMo14uPZjEQfGd8n99EhuUeymn30thb3XlA/aofxH2h3ickyufKY+GdXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=e7oe7QO2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.38
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012038.outbound.protection.outlook.com [40.107.209.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99DC0606A32D;
	Sat,  5 Dec 2026 04:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99DC0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=e7oe7QO2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yzWxSTjBH75gZwXIW8fP54r7EBN7VTZhJDevbJmTYMQmL5xAbRLTP2xYmYXokyfnAAN0g6OZVXdf19EsQKadFqX3bYV3EBv9AzQrvZBFo86tWccIcBSoB53VyBcVPrSJXVkbd05NhGukktJNWuzCVshCUuyWuwjSpOkgsOrakcdJLfzB8yoXNun8sXTajcQdUcMUOLC4kEO0U+SbMk2r1Wdv32yh2RIlsi834RSHZ6t/d75LMdmTaaqW7EebKvMZNBu/TuroEwsUYWBP0W6PtnIuT6kouJ5XflGYRUMaulDNirfhrjLqCsJVvBo86aMDTqNQyRqkDHA5y7qHfnc6zQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8Qza3L3HL4i3LBLIXn2V8nuiuHHtTSAetoZua0kwTUM=;
 b=tZhc4IgJXEBOOHeRq4jqGk7PsaNwGCLW2GwW9EbxwshDvYAgvSZvBNfuZst+JrR3paJbao68NRjhdemODDuPDFn36xphsCMIFt4ZhYzKPzmpQyf4YrnvwwMSktXdYTubDi+n8bfblPTpZ1d9Mj92k1/ACBWkzW0aQbMYs/DBj5yR2KesJbutQk12jUmvg8XnW/kUE7btNcsczOYOokCBumqEhCT+Hw9mA5IB5GnMwb48+jhgh3zxssekJWH5tEI5QRoiNAfgyMU9b5BtRh7m9JYsT3zmhyZ9b1QzZDXSQc5RujazntFX/Rf7emqTteXeFWThHcGmrBxUhaZjnVMgVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8Qza3L3HL4i3LBLIXn2V8nuiuHHtTSAetoZua0kwTUM=;
 b=e7oe7QO2JDhPBUcI0Ax7ndUtYG+QcVZNFGJf1f9cxa+DYqog4AveZUlUoN0rjiZqm8jQY+mVC1NqFoIIJo9+hWTV8OvTYUqi0OBafBRbbimUvD2Rf1S4t96Vm/VB0tS6nsZ2dZqqEpHyPc9803J4vkWbuMpYuDiYSCoBSYGjeCL6pE6HNzjnVEDsoys7OMbjx2nKNWb5ikLn5ShDuF00WclA6rToWk5W8R85TrZ6IKogLfDipOHqe25D74ym6/IErXdzkXJYKCyUGV3DtgYBkT5ycXOlQxKKWDzClLUMquvJX6IWhKn06aKGLwDTsoyzuDPSnka5BB2RU6z4DpWc9w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DSVPR12MB827618.namprd12.prod.outlook.com (2603:10b6:8:3e5::24)
 by MW4PR12MB5602.namprd12.prod.outlook.com (2603:10b6:303:169::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Sat, 5 Dec
 2026 04:15:47 +0000
Received: from DSVPR12MB827618.namprd12.prod.outlook.com
 ([fe80::c673:6b00:5b48:b56f]) by DSVPR12MB827618.namprd12.prod.outlook.com
 ([fe80::c673:6b00:5b48:b56f%5]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 04:15:47 +0000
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
Subject: [PATCH v18 11/19] PCI/CXL: Cache endpoint HDM state during PCI enumeration
Date: Sat,  5 Dec 2026 04:14:45 +0000
Message-ID: <20261205041453.3946529-12-smadhavan@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205041453.3946529-1-smadhavan@nvidia.com>
References: <20261205041453.3946529-1-smadhavan@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MW4PR03CA0100.namprd03.prod.outlook.com
 (2603:10b6:303:b7::15) To DSVPR12MB827618.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: a897e90f-d632-4d6c-b012-08df5286704c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|921020|5023799004|260925021911599003|10067099003|260925022911599003|11063799006|261022113327099003|261022105027099003|56012099006|261102123227099003|261009223327099003|261021121427099003|261021123027099003|261102130727099003|261009223027099003|261009220027099003|260925021311599003|261009221727099003|261026121527099003|261022075727099003|261009221227099003|261026140227099003|261028144727099003|18002099003|6133799003|22082099003|13003099007;
X-Microsoft-Antispam-Message-Info:
	fvdXNNp+1gPHSBvbVWjf/viyWbs1eH9sNO8X2+/U+YOjENQnn8fAl5dW4EXwWfrCGZVwwV3CjwmA35+uQabwfjwvctMxaSrBJj1JykfvYA2/on1F/1W1DPUqVWPN/Nga/mZzxXbc/b3wXoyrPPVUuPqlv4RWnoVx1PlwEj3hVPSolJZhqt9KZxrBxSsC04mCxoeUCE4B+LEA8gSJ2m9NK6hsIxj1DEy/3jE9wppmSIOlIru1BYRpcEIX/Wp2uycgf7VhPOJZBa3iHykX5BZM8Aok4+6+TZS1iRcs2UhjaOir06V+ghJC+izPI7bTnHCt5Dy2S7DD2FueMBVhf0oAXSn/tTo6fzxFXkvmjtd3TEyhK/1jdY4mabVWioLjBGEdyqmiG+Mw0+BwboUCgZMeoP6zDtaoQfmKp+hSH8GfwSw6SiC+uWjN5fTkQcwEqF6aatGcUCXQL2LDFqUq+peM55eR2F/mr+pjUvAlWYS6BLneyaGuCgwHNMM+SLFi/qbxL6L3hal2FTc4uV6DTW2kv4bE7VbKVjt5foPpmsWb3mwTc2/DE0698NGtg6Hq/+IOdaPJBWeyuMrlZONb8YEvut56PfB3GezwcBTAW+eNoCFmIH7sxS3LarXpOk9TFLIp0uMaNKalWIYhC3AAfP7TTRS5Vu3pRXhcwZyXntFGmQ6zJMO01eZTf/FPVMgDeIFE2EEcsmyahVBRlnWtr9qjqw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSVPR12MB827618.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(921020)(5023799004)(260925021911599003)(10067099003)(260925022911599003)(11063799006)(261022113327099003)(261022105027099003)(56012099006)(261102123227099003)(261009223327099003)(261021121427099003)(261021123027099003)(261102130727099003)(261009223027099003)(261009220027099003)(260925021311599003)(261009221727099003)(261026121527099003)(261022075727099003)(261009221227099003)(261026140227099003)(261028144727099003)(18002099003)(6133799003)(22082099003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?VYTERvlSfsyrkANfjA8LkoH3SswMhqLewXKCe1CfXXLmC8iNzdXOHC7kWuxO?=
 =?us-ascii?Q?KtNBKbBkvAa5e48AGxIRibajcwSSLJ/YLNQ4RDKW0wVci94EO1Y1J44E+WSq?=
 =?us-ascii?Q?+BsE32Z422EvAnY9lPH9BnuPymd0YZsvxg25oIjPQbsUhmdBgy13M7xcjvCS?=
 =?us-ascii?Q?cKNMJJVbnMZqS8WOiy7CtCh4Mx6OHFYi3yQVAZ4a6bWRgghl4Wup2mN8WAjl?=
 =?us-ascii?Q?kam/7zC3gdJKlXyioJfswdmhVxDjG+usZj0bGrSTyPsAuUVHqZ8907bBX+cu?=
 =?us-ascii?Q?iKjfXcZm0KOEZb5kjI40ma9Dy0oW6O8cDf0C3+irc5LErZUx05oFSNHup70G?=
 =?us-ascii?Q?+N5MWnoQMi5T809I2Hyi9x8dsMALlnBIpxh8ILYBpQG7IvDJdl+EOZfwYMR3?=
 =?us-ascii?Q?DZht6ch7yqEQDGkclCN/++2VpQvvveMQx/JlxAcXJX2ZTvaaldH7miCjJTCa?=
 =?us-ascii?Q?32tgSM7BEyUtXqCbOFQjuJwajj7+Lvp2FjBRWpRE3U3ySP8acta5eRwTmrwL?=
 =?us-ascii?Q?/Ap/fzn8UirDdWBT7ns8SZEc1J2DApPhC0jBDauURTr1AzSdJpNpEL5mKnKr?=
 =?us-ascii?Q?scRXR0NofkMtIXV6nvChDQkOpFC/UE6NBaCbZyy0JuGhR8wP/PcFpeqtG9Wg?=
 =?us-ascii?Q?J1QKU25dGI1PDg19XjD7bE6WGY7NrI93AWeJN8k75XJdhzI6yN3zg3B4AAHa?=
 =?us-ascii?Q?USmllJccgAPTaJhEMB23oYGKIOlmPgZZCVavas44vhY+m+LN2DaQD4QlFiHU?=
 =?us-ascii?Q?xHSSSYT4SnBsK0Eyg9ILvju9uKWofjm6jodNDW+1D1hfRklzHf74QqNhhRIX?=
 =?us-ascii?Q?LjVS2eVVmVcIKK4IkXRvCpLxkkEkFBI4zSKpa6XFWB2TA49HLCbwabD+/zdS?=
 =?us-ascii?Q?dz8cJGhU4pFrEODn1OqmmotJZVONWpgdcisZOiSP220bSGWz1Inx+IIdrJtK?=
 =?us-ascii?Q?fIINJN0NlvPPyAs7bTSmpLQObeo2RQ9wlCarJ1OKWdkGJNDDTpOKGmuSB5QO?=
 =?us-ascii?Q?6jxJW4j1+GK1uz7nu9JMa/0iIsPg9djBVzPGAJ+QWDAJsSRE12i5GbwDmcKK?=
 =?us-ascii?Q?2fMNeufLGP7gSOiAcnDlEss5izlqHYxKTIXEU1OuccqzU3pAymitsnsQXKhG?=
 =?us-ascii?Q?HNWNCv3nst+/iw0rcvfXMyR06EXWwFqwY+GB3FesbWIzIiD7/OqcPiHFP8cW?=
 =?us-ascii?Q?45XyF0iJrlbE3xI130Js9ENu1pPg/7FC0r+Ghbf3MkK5iPOkhoDn5HQTgWYy?=
 =?us-ascii?Q?i8v/ESolullSeUXzVQLSi7gcKSTSPWH6P0u6DoG9FB+mBqFiIn+PPbiNCeuS?=
 =?us-ascii?Q?7KrEsCi6T9yNj5opHe91MdQFr/1+yoTnEIw5N0LUO715aGZ/uRkwbtgVs75S?=
 =?us-ascii?Q?8IxJm+eiPkS7CP5G2FYCztp50tooHhw+eG/JeA8p10cnlyHIHMWlyD/xL4b4?=
 =?us-ascii?Q?lAQwLqT/7mO0810Ivp4hKu80zISBGMa9GmcTZ1bPbvmJy3KVh11sJimHGaIp?=
 =?us-ascii?Q?inh+I7pgRglGaf3oTLAjKQ4wWPgSTjZPfARGs/owTXDSpJwZLiV0BXvRwWzD?=
 =?us-ascii?Q?7+wx7Dd/p9RLh1Ai/TPeYC5ybfZwgUlq4bryuhN6XqfKTiVE39tNaTxUU2uG?=
 =?us-ascii?Q?l072Q4tvEDu/gSWUDlEXxkGjAwZ5xvCzQ8CgFnKZm1RtKQC8AgOQmFa9xD75?=
 =?us-ascii?Q?6e2/LOP5LsHAEAcAD6E54uwKLtSyLnoqiBze0Vk35MsGfuPVaEOU1cdxe12f?=
 =?us-ascii?Q?McewTwRYTw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a897e90f-d632-4d6c-b012-08df5286704c
X-MS-Exchange-CrossTenant-AuthSource: DSVPR12MB827618.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 04:15:47.4525
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7Ai0ehIAe2REwqpm8tApCxUfv1XyESFeyfA+ZCG7ACCTWhXBfLUkpcg65Pl9EakjCcdDmBx7+vsMmkWYlOFE/w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB5602

Cache HDM state in pci_dev->hdm after BAR resource setup and before driver
binding, so reset can restore it without a bound CXL driver.

Limit caching to devices that advertise CXL.cache, CXL.mem, CXL Reset,
and Reset Memory Clear. Save their HDM register location, decoder
settings, and Device DVSEC state.

Validate capability reads and decoder counts, and restore PCI_COMMAND
after temporary MMIO access, reporting restoration failures. Publish the
cache under the PCI device lock.

Update the cached global control when the CXL driver disables HDM on
unbind, so a later reset does not restore a stale enable bit.

Preserve the register block BAR and offset in struct cxl_register_map, so
the cache can map the HDM registers again after a reset.

Signed-off-by: Srirangan Madhavan <smadhavan@nvidia.com>

---
Changes in v18:
- Drop the cxl_rwsem.dpa locking from the cache helpers here, since no
  reset path reads the cache yet; it returns with the readers in the
  reset locking patch. Free the cache directly on release, simplify
  __cxl_pci_hdm_read_info() and move the publish comment above
  guard(pci_dev) (Li Ming)
  https://lore.kernel.org/linux-cxl/e8084759-ce40-4a74-b47f-cf62080be7d5@zohomail.com/
- Reject all-ones reads of PCI_COMMAND, the DVSEC Control register, the
  global HDM decoder control and the decoder skip registers when filling
  the cache, so an unresponsive device is not cached as valid state
  (Sashiko)
  https://sashiko.dev/#/patchset/20261105185917.2667656-1-smadhavan@nvidia.com?part=11
- Move the register block BAR and offset fields and
  cxl_dvsec_hdm_count_valid() here from the register helper patch, where
  they are first used (Dave)
  https://lore.kernel.org/linux-cxl/8f06ddfa-1c8d-4421-a830-8429b9e5ee88@intel.com/
- Update the cached global control when the CXL driver disables HDM on
  unbind, so a later reset does not restore a stale enable bit (Sashiko)
  https://sashiko.dev/#/patchset/20261105185917.2667656-1-smadhavan@nvidia.com?part=11
- Add cxl_pci_read_config_word(), which maps a failed or all-ones config
  read to an errno, and use it for the reads checked here and in the
  later reset patches (Li Ming)

Reference branch: https://git.kernel.org/pub/scm/linux/kernel/git/djiang/linux.git/commit/?id=b12baa1105f33cc1a10f9c9c0c6376194397d9f3
---
 MAINTAINERS                   |   1 +
 drivers/cxl/core/hdm_regs.c   | 102 +++++++++++++++
 drivers/cxl/core/hdm_state.c  |  46 ++++++-
 drivers/cxl/core/pci.c        |  38 ++++--
 drivers/cxl/core/regs.c       |   5 +
 drivers/pci/Makefile          |   1 +
 drivers/pci/bus.c             |   1 +
 drivers/pci/cxl.c             | 226 ++++++++++++++++++++++++++++++++++
 drivers/pci/pci.h             |   8 ++
 drivers/pci/probe.c           |   1 +
 include/cxl/cxl.h             |   4 +
 include/cxl/hdm.h             |  14 ++-
 include/cxl/pci.h             |  10 ++
 include/uapi/linux/pci_regs.h |   2 +
 14 files changed, 445 insertions(+), 14 deletions(-)
 create mode 100644 drivers/pci/cxl.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..48d16dc4be46 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6735,6 +6735,7 @@ S:	Maintained
 F:	Documentation/driver-api/cxl
 F:	Documentation/userspace-api/fwctl/fwctl-cxl.rst
 F:	drivers/cxl/
+F:	drivers/pci/cxl.c
 F:	include/cxl/
 F:	include/uapi/linux/cxl_mem.h
 F:	tools/testing/cxl/
diff --git a/drivers/cxl/core/hdm_regs.c b/drivers/cxl/core/hdm_regs.c
index cc5d77c4abf5..cc99ae83d1cd 100644
--- a/drivers/cxl/core/hdm_regs.c
+++ b/drivers/cxl/core/hdm_regs.c
@@ -2,6 +2,7 @@
 /* Copyright (c) 2026 NVIDIA Corporation & Affiliates */
 #include <linux/delay.h>
 #include <linux/bug.h>
+#include <linux/device.h>
 #include <linux/errno.h>
 #include <linux/export.h>
 #include <linux/kernel.h>
@@ -190,3 +191,104 @@ int cxl_hdm_read_decoder(struct cxl_decoder_config *config, void __iomem *hdm,
 	return cxl_hdm_unpack_decoder(config, id, ctrl, base, size);
 }
 EXPORT_SYMBOL_FOR_MODULES(cxl_hdm_read_decoder, "cxl_core");
+
+/**
+ * cxl_hdm_decoder_count_mapped() - read the decoder count of a mapped block
+ * @dev: device for error reporting
+ * @hdm: mapped HDM decoder capability
+ * @size: size of the mapping
+ *
+ * Return: the decoder count, or a negative errno if the count is reserved or
+ * the mapping cannot hold every decoder.
+ */
+int cxl_hdm_decoder_count_mapped(struct device *dev, void __iomem *hdm,
+				 resource_size_t size)
+{
+	int count;
+
+	count = cxl_hdm_decoder_count(readl(hdm + CXL_HDM_DECODER_CAP_OFFSET));
+	if (count < 0)
+		return count;
+
+	/* The last decoder's target-list high register must fit in the mapping. */
+	if (CXL_HDM_DECODER0_TL_HIGH(count - 1) + sizeof(u32) > size) {
+		dev_err(dev, "CXL HDM decoder count exceeds mapped register block\n");
+		return -ENXIO;
+	}
+
+	return count;
+}
+
+/* Read one endpoint decoder; a disabled decoder keeps only its id. */
+static int cxl_hdm_read_decoder_settings(struct device *dev,
+					 struct cxl_endpoint_decoder_settings *settings,
+					 void __iomem *hdm, int id)
+{
+	u64 lo, hi;
+	u32 ctrl;
+	int rc;
+
+	ctrl = readl(hdm + CXL_HDM_DECODER0_CTRL_OFFSET(id));
+	rc = cxl_hdm_read_decoder(&settings->config, hdm, id, ctrl);
+	if (rc) {
+		dev_err(dev,
+			"CXL HDM decoder %d has invalid configuration: %d\n",
+			id, rc);
+		return rc;
+	}
+
+	if (!(settings->config.flags & CXL_DECODER_F_ENABLE)) {
+		*settings = (struct cxl_endpoint_decoder_settings) {
+			.config.id = id,
+		};
+	} else {
+		lo = readl(hdm + CXL_HDM_DECODER0_SKIP_LOW(id));
+		hi = readl(hdm + CXL_HDM_DECODER0_SKIP_HIGH(id));
+		settings->skip = (hi << 32) | lo;
+		if (settings->skip == U64_MAX)
+			return -ENODEV;
+	}
+
+	return 0;
+}
+
+/**
+ * cxl_hdm_read_state() - read endpoint HDM decoder state
+ * @dev: device for error messages
+ * @hdm: mapped HDM decoder capability
+ * @info: state to fill; @info->decoder_count must be set
+ *
+ * Return: 0 on success, or a negative errno if a decoder holds an invalid
+ * configuration, the decoder count changed while reading, or the device
+ * returned all-ones.
+ */
+int cxl_hdm_read_state(struct device *dev, void __iomem *hdm,
+		       struct cxl_hdm_info *info)
+{
+	int count;
+	int rc;
+
+	info->global_ctrl = readl(hdm + CXL_HDM_DECODER_CTRL_OFFSET);
+	if (info->global_ctrl == U32_MAX)
+		return -ENODEV;
+
+	for (int i = 0; i < info->decoder_count; i++) {
+		rc = cxl_hdm_read_decoder_settings(dev, &info->settings[i],
+						   hdm, i);
+		if (rc)
+			return rc;
+	}
+
+	/*
+	 * A changed decoder count means the snapshot no longer describes the
+	 * complete hardware state. Reject it rather than publish a partial cache.
+	 */
+	count = cxl_hdm_decoder_count(readl(hdm + CXL_HDM_DECODER_CAP_OFFSET));
+	if (count != info->decoder_count) {
+		dev_err(dev, "CXL HDM decoder count changed from %d to %d\n",
+			info->decoder_count, count);
+		return -ENXIO;
+	}
+
+	return 0;
+}
diff --git a/drivers/cxl/core/hdm_state.c b/drivers/cxl/core/hdm_state.c
index ec335ac21ad4..ddb69411de1c 100644
--- a/drivers/cxl/core/hdm_state.c
+++ b/drivers/cxl/core/hdm_state.c
@@ -1,21 +1,52 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /* Copyright (c) 2026 NVIDIA Corporation & Affiliates */
+#include <linux/cleanup.h>
 #include <linux/export.h>
 #include <linux/io.h>
 #include <linux/pci.h>
 #include <linux/rwsem.h>
+#include <linux/slab.h>
 
 #include <cxl/hdm.h>
-
 #include "cxl.h"
 #include "core.h"
 
+/*
+ * CXL state that must stay available while no CXL driver is bound: the CXL
+ * locks and the per-device HDM cache filled during PCI enumeration.
+ */
 struct cxl_rwsem cxl_rwsem = {
 	.region = __RWSEM_INITIALIZER(cxl_rwsem.region),
 	.dpa = __RWSEM_INITIALIZER(cxl_rwsem.dpa),
 };
 EXPORT_SYMBOL_FOR_MODULES(cxl_rwsem, "cxl_core");
 
+void cxl_hdm_cache_set_dvsec_ctrl(struct pci_dev *pdev, u16 ctrl)
+{
+	if (!pdev->hdm)
+		return;
+
+	pdev->hdm->dvsec_ctrl = ctrl;
+	pdev->hdm->dvsec_ctrl_valid = true;
+}
+EXPORT_SYMBOL_FOR_MODULES(cxl_hdm_cache_set_dvsec_ctrl, "cxl_core");
+
+/**
+ * cxl_hdm_cache_set_global_ctrl() - record a global control write in the cache
+ * @pdev: endpoint that owns the cache
+ * @ctrl: value just written to the HDM decoder global control register
+ *
+ * Keep the cache in step with writes made outside decoder commit and teardown,
+ * such as enabling HDM when the driver binds and disabling it when it unbinds,
+ * so a later reset does not restore a stale enable bit.
+ */
+void cxl_hdm_cache_set_global_ctrl(struct pci_dev *pdev, u32 ctrl)
+{
+	if (pdev->hdm)
+		pdev->hdm->global_ctrl = ctrl;
+}
+EXPORT_SYMBOL_FOR_MODULES(cxl_hdm_cache_set_global_ctrl, "cxl_core");
+
 /**
  * cxl_hdm_cache_refresh_decoder() - update the PCI HDM cache from a decoder
  * @pdev: PCI device that owns the HDM cache
@@ -91,3 +122,16 @@ bool cxl_hdm_cache_decoder_count_match(struct pci_dev *pdev, int count)
 	return true;
 }
 EXPORT_SYMBOL_FOR_MODULES(cxl_hdm_cache_decoder_count_match, "cxl_core");
+
+/**
+ * cxl_hdm_cache_release() - free cached HDM state
+ * @slot: cache pointer owned by the device
+ *
+ * Called while the PCI device is being released, so no driver or reset path
+ * can still reach the cache and no locking is needed.
+ */
+void cxl_hdm_cache_release(struct cxl_hdm_info **slot)
+{
+	kfree(*slot);
+	*slot = NULL;
+}
diff --git a/drivers/cxl/core/pci.c b/drivers/cxl/core/pci.c
index d0da38763b4b..a9d33357d095 100644
--- a/drivers/cxl/core/pci.c
+++ b/drivers/cxl/core/pci.c
@@ -212,22 +212,31 @@ static int cxl_set_mem_enable(struct cxl_dev_state *cxlds, u16 val)
 	struct pci_dev *pdev = to_pci_dev(cxlds->dev);
 	int d = cxlds->cxl_dvsec;
 	u16 ctrl;
-	int rc;
+	int rc, ret = 1;
 
 	rc = pci_read_config_word(pdev, d + PCI_DVSEC_CXL_CTRL, &ctrl);
 	if (rc)
 		return pcibios_err_to_errno(rc);
+	/* An all-ones read must not be written back or cached. */
+	if (PCI_POSSIBLE_ERROR(ctrl))
+		return -ENODEV;
 
-	if ((ctrl & PCI_DVSEC_CXL_MEM_ENABLE) == val)
-		return 1;
-	ctrl &= ~PCI_DVSEC_CXL_MEM_ENABLE;
-	ctrl |= val;
+	if ((ctrl & PCI_DVSEC_CXL_MEM_ENABLE) != val) {
+		ctrl &= ~PCI_DVSEC_CXL_MEM_ENABLE;
+		ctrl |= val;
 
-	rc = pci_write_config_word(pdev, d + PCI_DVSEC_CXL_CTRL, ctrl);
-	if (rc)
-		return pcibios_err_to_errno(rc);
+		rc = pci_write_config_word(pdev, d + PCI_DVSEC_CXL_CTRL, ctrl);
+		if (rc)
+			return pcibios_err_to_errno(rc);
+		ret = 0;
+	}
 
-	return 0;
+	/*
+	 * Refresh the PCI-core cache from the live register even when
+	 * MEM_ENABLE already matched: a reset restores the cached value.
+	 */
+	cxl_hdm_cache_set_dvsec_ctrl(pdev, ctrl);
+	return ret;
 }
 
 static void clear_mem_enable(void *cxlds)
@@ -266,13 +275,20 @@ static int dvsec_range_allowed(struct device *dev, const void *arg)
 
 static void disable_hdm(void *_cxlhdm)
 {
-	u32 global_ctrl;
 	struct cxl_hdm *cxlhdm = _cxlhdm;
 	void __iomem *hdm = cxlhdm->regs.hdm_decoder;
+	struct pci_dev *pdev __free(pci_dev_put) =
+		cxl_port_get_uport_pci_dev(cxlhdm->port);
+	u32 global_ctrl;
 
 	global_ctrl = readl(hdm + CXL_HDM_DECODER_CTRL_OFFSET);
 	writel(global_ctrl & ~CXL_HDM_DECODER_ENABLE,
 	       hdm + CXL_HDM_DECODER_CTRL_OFFSET);
+
+	/* Keep the reset cache up to date. */
+	if (pdev && global_ctrl != U32_MAX)
+		cxl_hdm_cache_set_global_ctrl(pdev,
+					      global_ctrl & ~CXL_HDM_DECODER_ENABLE);
 }
 
 static int devm_cxl_enable_hdm(struct device *host, struct cxl_hdm *cxlhdm)
@@ -317,7 +333,7 @@ int cxl_dvsec_rr_decode(struct cxl_dev_state *cxlds,
 	 * capable, there is no point in continuing to enable CXL.mem.
 	 */
 	hdm_count = FIELD_GET(PCI_DVSEC_CXL_HDM_COUNT, cap);
-	if (!hdm_count || hdm_count > 2)
+	if (!cxl_dvsec_hdm_count_valid(hdm_count))
 		return -EINVAL;
 
 	/*
diff --git a/drivers/cxl/core/regs.c b/drivers/cxl/core/regs.c
index ef7c236b846c..a20cea3cf760 100644
--- a/drivers/cxl/core/regs.c
+++ b/drivers/cxl/core/regs.c
@@ -300,6 +300,8 @@ static bool cxl_decode_regblock(struct pci_dev *pdev, u32 reg_lo, u32 reg_hi,
 	}
 
 	map->reg_type = reg_type;
+	map->bar = bar;
+	map->bar_offset = offset;
 	map->resource = pci_resource_start(pdev, bar) + offset;
 	map->max_size = pci_resource_len(pdev, bar) - offset;
 	return true;
@@ -324,6 +326,7 @@ static int __cxl_find_regblock_instance(struct pci_dev *pdev, enum cxl_regloc_ty
 	*map = (struct cxl_register_map) {
 		.host = &pdev->dev,
 		.resource = CXL_RESOURCE_NONE,
+		.bar = -1,
 	};
 
 	regloc = pci_find_dvsec_capability(pdev, PCI_VENDOR_ID_CXL,
@@ -354,6 +357,8 @@ static int __cxl_find_regblock_instance(struct pci_dev *pdev, enum cxl_regloc_ty
 	}
 
 	map->resource = CXL_RESOURCE_NONE;
+	map->bar = -1;
+	map->bar_offset = 0;
 	if (index == CXL_INSTANCES_COUNT)
 		return instance;
 
diff --git a/drivers/pci/Makefile b/drivers/pci/Makefile
index 41ebc3b9a518..7a5d9f7297e9 100644
--- a/drivers/pci/Makefile
+++ b/drivers/pci/Makefile
@@ -34,6 +34,7 @@ obj-$(CONFIG_PCI_P2PDMA)	+= p2pdma.o
 obj-$(CONFIG_XEN_PCIDEV_FRONTEND) += xen-pcifront.o
 obj-$(CONFIG_VGA_ARB)		+= vgaarb.o
 obj-$(CONFIG_PCI_DOE)		+= doe.o
+obj-$(CONFIG_CXL_RESET)		+= cxl.o
 obj-$(CONFIG_PCI_IDE)		+= ide.o
 obj-$(CONFIG_PCI_TSM)		+= tsm.o
 obj-$(CONFIG_PCI_DYNAMIC_OF_NODES) += of_property.o
diff --git a/drivers/pci/bus.c b/drivers/pci/bus.c
index 655ed53436d3..aad567fb7c56 100644
--- a/drivers/pci/bus.c
+++ b/drivers/pci/bus.c
@@ -359,6 +359,7 @@ void pci_bus_add_device(struct pci_dev *dev)
 
 	/* Save config space for error recoverability */
 	pci_save_state(dev);
+	pci_cxl_hdm_cache_init(dev);
 
 	/*
 	 * Enable runtime PM, which potentially allows the device to
diff --git a/drivers/pci/cxl.c b/drivers/pci/cxl.c
new file mode 100644
index 000000000000..56119e3fd03a
--- /dev/null
+++ b/drivers/pci/cxl.c
@@ -0,0 +1,226 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (c) 2026 NVIDIA Corporation & Affiliates */
+/*
+ * CXL reset support in the PCI core. Cache the HDM decoder state of a CXL
+ * memory device at enumeration, so it can be restored after a reset without
+ * a CXL driver. HDM register formats and programming live in drivers/cxl.
+ */
+#include <linux/bitfield.h>
+#include <linux/cleanup.h>
+#include <linux/errno.h>
+#include <linux/io.h>
+#include <linux/ioport.h>
+#include <linux/kernel.h>
+#include <linux/pci.h>
+#include <linux/slab.h>
+
+#include <cxl/hdm.h>
+#include <cxl/pci.h>
+
+#include "pci.h"
+
+/*
+ * Read a config word. A failed read or an all-ones value means the device is
+ * not responding, so return an errno rather than a value to be interpreted.
+ */
+static int cxl_pci_read_config_word(struct pci_dev *pdev, int where, u16 *val)
+{
+	int rc;
+
+	rc = pci_read_config_word(pdev, where, val);
+	if (rc)
+		return pcibios_err_to_errno(rc);
+	if (PCI_POSSIBLE_ERROR(*val))
+		return -ENODEV;
+
+	return 0;
+}
+
+/* Find the CXL Device DVSEC and read its capability register. */
+static int cxl_pci_device_dvsec(struct pci_dev *pdev, u16 *dvsec, u16 *cap)
+{
+	*dvsec = pci_find_dvsec_capability(pdev, PCI_VENDOR_ID_CXL,
+					   PCI_DVSEC_CXL_DEVICE);
+	if (!*dvsec)
+		return -ENOTTY;
+
+	return cxl_pci_read_config_word(pdev, *dvsec + PCI_DVSEC_CXL_CAP, cap);
+}
+
+static bool cxl_pci_bar_assigned(struct pci_dev *pdev, int bar)
+{
+	struct resource *res = &pdev->resource[bar];
+
+	return pci_resource_len(pdev, bar) &&
+	       !(res->flags & (IORESOURCE_UNSET | IORESOURCE_DISABLED)) &&
+	       resource_type(res) == IORESOURCE_MEM && res->start && res->end;
+}
+
+static void __iomem *cxl_pci_hdm_map_regs(struct pci_dev *pdev,
+					  struct cxl_register_map *map,
+					  resource_size_t *hdm_offset,
+					  int *decoder_count)
+{
+	struct cxl_reg_map *hdm_map = &map->component_map.hdm_decoder;
+	void __iomem *hdm;
+	int rc;
+
+	/* cxl_setup_regs() populates hdm_map, including its valid bit. */
+	rc = cxl_setup_regs(map);
+	if (rc)
+		return ERR_PTR(rc);
+	if (!hdm_map->valid)
+		return ERR_PTR(-ENODEV);
+	if (hdm_map->offset > map->max_size ||
+	    hdm_map->size > map->max_size - hdm_map->offset)
+		return ERR_PTR(-ENXIO);
+	if (check_add_overflow(map->bar_offset,
+			       (resource_size_t)hdm_map->offset, hdm_offset))
+		return ERR_PTR(-EOVERFLOW);
+
+	hdm = ioremap(map->resource + hdm_map->offset, hdm_map->size);
+	if (!hdm)
+		return ERR_PTR(-ENOMEM);
+
+	*decoder_count = cxl_hdm_decoder_count_mapped(&pdev->dev, hdm,
+						      hdm_map->size);
+	if (*decoder_count < 0) {
+		iounmap(hdm);
+		return ERR_PTR(*decoder_count);
+	}
+
+	return hdm;
+}
+
+static struct cxl_hdm_info *__cxl_pci_hdm_read_info(struct pci_dev *pdev,
+						    struct cxl_register_map *map,
+						    int dvsec)
+{
+	struct cxl_reg_map *hdm_map = &map->component_map.hdm_decoder;
+	struct cxl_hdm_info *info = NULL;
+	resource_size_t hdm_offset;
+	void __iomem *hdm;
+	int decoder_count;
+	u16 dvsec_ctrl;
+	int rc;
+
+	hdm = cxl_pci_hdm_map_regs(pdev, map, &hdm_offset, &decoder_count);
+	if (IS_ERR(hdm))
+		return ERR_CAST(hdm);
+
+	rc = cxl_pci_read_config_word(pdev, dvsec + PCI_DVSEC_CXL_CTRL,
+				      &dvsec_ctrl);
+	if (rc)
+		goto out;
+
+	info = kzalloc_flex(*info, settings, decoder_count, GFP_KERNEL);
+	if (!info) {
+		rc = -ENOMEM;
+		goto out;
+	}
+
+	info->decoder_count = decoder_count;
+	info->hdm_bar = map->bar;
+	info->hdm_offset = hdm_offset;
+	info->hdm_size = hdm_map->size;
+	info->dvsec = dvsec;
+	info->dvsec_ctrl = dvsec_ctrl;
+	info->dvsec_ctrl_valid = true;
+
+	rc = cxl_hdm_read_state(&pdev->dev, hdm, info);
+out:
+	if (rc)
+		kfree(info);
+	iounmap(hdm);
+	return rc ? ERR_PTR(rc) : info;
+}
+
+static struct cxl_hdm_info *cxl_pci_hdm_read_info(struct pci_dev *pdev,
+						  struct cxl_register_map *map,
+						  int dvsec)
+{
+	struct cxl_hdm_info *info;
+	u16 command;
+	int rc;
+
+	rc = cxl_pci_read_config_word(pdev, PCI_COMMAND, &command);
+	if (rc)
+		return ERR_PTR(rc);
+
+	if (!(command & PCI_COMMAND_MEMORY)) {
+		rc = pci_write_config_word(pdev, PCI_COMMAND,
+					   command | PCI_COMMAND_MEMORY);
+		if (rc)
+			return ERR_PTR(pcibios_err_to_errno(rc));
+	}
+
+	info = __cxl_pci_hdm_read_info(pdev, map, dvsec);
+	if (!(command & PCI_COMMAND_MEMORY)) {
+		rc = pci_write_config_word(pdev, PCI_COMMAND, command);
+		if (rc)
+			pci_err(pdev,
+				"failed to restore PCI_COMMAND after CXL HDM cache init: %d\n",
+				pcibios_err_to_errno(rc));
+	}
+	return info;
+}
+
+static int __pci_cxl_hdm_cache_init(struct pci_dev *pdev)
+{
+	struct cxl_register_map map = { };
+	struct cxl_hdm_info *read_info;
+	u16 dvsec, cap;
+	int rc;
+
+	/*
+	 * The PCI device lock excludes other initializers. CXL drivers bind
+	 * only after enumeration, so no cache mutator can run yet and
+	 * cxl_rwsem.dpa is not needed to publish.
+	 */
+	guard(pci_dev)(pdev);
+
+	/* Avoid duplicate MMIO reads when the cache is already present. */
+	if (pdev->hdm)
+		return 0;
+
+	rc = cxl_pci_device_dvsec(pdev, &dvsec, &cap);
+	if (rc == -ENOTTY)
+		return 0;
+	if (rc)
+		return rc;
+	if (!(cap & PCI_DVSEC_CXL_CACHE_CAPABLE) ||
+	    !(cap & PCI_DVSEC_CXL_MEM_CAPABLE) ||
+	    !(cap & PCI_DVSEC_CXL_RST_CAPABLE) ||
+	    !(cap & PCI_DVSEC_CXL_RST_MEM_CLR_CAPABLE) ||
+	    !cxl_dvsec_hdm_count_valid(FIELD_GET(PCI_DVSEC_CXL_HDM_COUNT, cap)))
+		return 0;
+
+	rc = cxl_find_regblock(pdev, CXL_REGLOC_RBI_COMPONENT, &map);
+	if (rc)
+		return rc;
+	if (map.bar < 0 || map.bar >= PCI_STD_NUM_BARS ||
+	    !cxl_pci_bar_assigned(pdev, map.bar))
+		return -ENODEV;
+
+	read_info = cxl_pci_hdm_read_info(pdev, &map, dvsec);
+	if (IS_ERR(read_info))
+		return PTR_ERR(read_info);
+
+	pdev->hdm = read_info;
+
+	return 0;
+}
+
+void pci_cxl_hdm_cache_init(struct pci_dev *pdev)
+{
+	int rc;
+
+	rc = __pci_cxl_hdm_cache_init(pdev);
+	if (rc)
+		pci_dbg(pdev, "CXL HDM cache init failed: %d\n", rc);
+}
+
+void pci_cxl_hdm_cache_release(struct pci_dev *pdev)
+{
+	cxl_hdm_cache_release(&pdev->hdm);
+}
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 77efa4c5c960..ea5126e86f4a 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -736,6 +736,14 @@ static inline void pci_doe_destroy(struct pci_dev *pdev) { }
 static inline void pci_doe_disconnected(struct pci_dev *pdev) { }
 #endif
 
+#ifdef CONFIG_CXL_RESET
+void pci_cxl_hdm_cache_init(struct pci_dev *pdev);
+void pci_cxl_hdm_cache_release(struct pci_dev *pdev);
+#else
+static inline void pci_cxl_hdm_cache_init(struct pci_dev *pdev) { }
+static inline void pci_cxl_hdm_cache_release(struct pci_dev *pdev) { }
+#endif
+
 #ifdef CONFIG_PCI_NPEM
 void pci_npem_create(struct pci_dev *dev);
 void pci_npem_remove(struct pci_dev *dev);
diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 9a178e0e5f7f..f4ab10994908 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -2491,6 +2491,7 @@ static void pci_release_dev(struct device *dev)
 	struct pci_dev *pci_dev;
 
 	pci_dev = to_pci_dev(dev);
+	pci_cxl_hdm_cache_release(pci_dev);
 	pci_release_capabilities(pci_dev);
 	pci_release_of_node(pci_dev);
 	pcibios_release_device(pci_dev);
diff --git a/include/cxl/cxl.h b/include/cxl/cxl.h
index 713bce162bd0..d9e9b3ccdd4a 100644
--- a/include/cxl/cxl.h
+++ b/include/cxl/cxl.h
@@ -149,6 +149,8 @@ struct cxl_pmu_reg_map {
  * @base: virtual base of the register-block-BAR + @block_offset
  * @resource: physical resource base of the register block
  * @max_size: maximum mapping size to perform register search
+ * @bar: PCI BAR containing the register block
+ * @bar_offset: register block offset relative to @bar
  * @reg_type: see enum cxl_regloc_type
  * @component_map: cxl_reg_map for component registers
  * @device_map: cxl_reg_maps for device registers
@@ -159,6 +161,8 @@ struct cxl_register_map {
 	void __iomem *base;
 	resource_size_t resource;
 	resource_size_t max_size;
+	int bar;
+	resource_size_t bar_offset;
 	u8 reg_type;
 	union {
 		struct cxl_component_reg_map component_map;
diff --git a/include/cxl/hdm.h b/include/cxl/hdm.h
index 6c5b369ce490..e424ccfcf152 100644
--- a/include/cxl/hdm.h
+++ b/include/cxl/hdm.h
@@ -26,12 +26,12 @@ struct cxl_endpoint_decoder_settings {
  * @hdm_offset: offset of the HDM decoder capability in @hdm_bar
  * @hdm_size: size of the HDM decoder register block
  * @global_ctrl: HDM decoder global control register
+ * @dvsec: config space offset of the CXL Device DVSEC
  * @dvsec_ctrl: CXL DVSEC control register
  * @dvsec_ctrl_valid: whether @dvsec_ctrl contains valid state
  * @settings: per-endpoint-decoder programming state
  *
- * Publication through pci_dev.hdm and all mutable fields are protected by
- * cxl_rwsem.dpa.
+ * Publication through pci_dev.hdm is serialized by the PCI device lock.
  */
 struct cxl_hdm_info {
 	int decoder_count;
@@ -39,13 +39,23 @@ struct cxl_hdm_info {
 	resource_size_t hdm_offset;
 	resource_size_t hdm_size;
 	u32 global_ctrl;
+	u16 dvsec;
 	u16 dvsec_ctrl;
 	bool dvsec_ctrl_valid;
 	struct cxl_endpoint_decoder_settings settings[] __counted_by(decoder_count);
 };
 
+struct device;
+
+int cxl_hdm_decoder_count_mapped(struct device *dev, void __iomem *hdm,
+				 resource_size_t size);
+int cxl_hdm_read_state(struct device *dev, void __iomem *hdm,
+		       struct cxl_hdm_info *info);
+void cxl_hdm_cache_set_dvsec_ctrl(struct pci_dev *pdev, u16 ctrl);
+void cxl_hdm_cache_set_global_ctrl(struct pci_dev *pdev, u32 ctrl);
 void cxl_hdm_cache_refresh_decoder(struct pci_dev *pdev, void __iomem *hdm,
 				   struct cxl_endpoint_decoder *cxled);
 bool cxl_hdm_cache_decoder_count_match(struct pci_dev *pdev, int count);
+void cxl_hdm_cache_release(struct cxl_hdm_info **slot);
 
 #endif /* __CXL_HDM_H__ */
diff --git a/include/cxl/pci.h b/include/cxl/pci.h
index ba7a4ab9c458..b15d7e415e27 100644
--- a/include/cxl/pci.h
+++ b/include/cxl/pci.h
@@ -4,6 +4,8 @@
 #ifndef __CXL_CXL_PCI_H__
 #define __CXL_CXL_PCI_H__
 
+#include <linux/types.h>
+
 /* Register Block Identifier (RBI) */
 enum cxl_regloc_type {
 	CXL_REGLOC_RBI_EMPTY = 0,
@@ -22,4 +24,12 @@ int cxl_pci_setup_regs(struct pci_dev *pdev, enum cxl_regloc_type type,
 int cxl_find_regblock(struct pci_dev *pdev, enum cxl_regloc_type type,
 		      struct cxl_register_map *map);
 int cxl_setup_regs(struct cxl_register_map *map);
+/*
+ * CXL r4.0 sec 8.1.3.1: a CXL.mem capable device reports one or two HDM
+ * ranges. 00b is illegal when Mem_Capable is set and 11b is reserved.
+ */
+static inline bool cxl_dvsec_hdm_count_valid(unsigned int hdm_count)
+{
+	return hdm_count == 1 || hdm_count == 2;
+}
 #endif
diff --git a/include/uapi/linux/pci_regs.h b/include/uapi/linux/pci_regs.h
index facaa324bd86..ca3e77b72d87 100644
--- a/include/uapi/linux/pci_regs.h
+++ b/include/uapi/linux/pci_regs.h
@@ -1352,6 +1352,8 @@
 #define   PCI_DVSEC_CXL_CACHE_CAPABLE			_BITUL(0)
 #define   PCI_DVSEC_CXL_MEM_CAPABLE			_BITUL(2)
 #define   PCI_DVSEC_CXL_HDM_COUNT			__GENMASK(5, 4)
+#define   PCI_DVSEC_CXL_RST_CAPABLE			_BITUL(7)
+#define   PCI_DVSEC_CXL_RST_MEM_CLR_CAPABLE		_BITUL(11)
 #define  PCI_DVSEC_CXL_CTRL				0xC
 #define   PCI_DVSEC_CXL_MEM_ENABLE			_BITUL(2)
 #define  PCI_DVSEC_CXL_RANGE_SIZE_HIGH(i)		(0x18 + (i * 0x10))
-- 
2.43.0

