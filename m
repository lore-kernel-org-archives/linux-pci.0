Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796258621;
	b=LxgTEm2oCgbVp2HLKRjHK3NTajOpVjv2IBoO/PVlYed4jsbgY71NQ1IeSymqLUxRgoFh
	 dXymAoIprLTxH4j0MVeICbGT8jM9MKhQxbfN7/b4Ogv1SgIVJiBJ0AB/ZBTQshtaquYTO
	 wZAJ/j8B/9H5W4Vj7OAhdJGGBLYD9sxRPDRwbx6iO7MVQRcpjzwiNyao4HaY7sroyopo6
	 xGREZXb++9X7JD+PxhXGZywMRvoeX4Il4eDkH5F3fYx7BAutBsMqtTHAI1r0v78fZAmPC
	 ebCEOKs8C2GQ2zzKSig3lWAhJMwUymXF2Z67Rgxlf8gtNzCJuv4a9sUC116G6EcDsFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796258621;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=cD/SmKJIq26izandvg4i1xKyBb8mhQX8hzVfNN41T4s=;
	b=CbD2gbZAZ7Mo09XocUwDIyX/pg9tVJZzGRtOd5zYcmt54EFHU2yMtAwwEkPldyNHIqjB
	 kuyjO1WZcY6Z/RfP4QIlRwjLlwHIoUdjShn39GFbDcvmBIsWLDNM/AhvIRW2Jzz4+eg90
	 JyBcT+X+B48ZGlDhUgytef2FQZnn2lfu2WbhcGF9a2X9hhd4way2tWBand/CCLSVwwKGs
	 tqvR41FEDc3pCJn6GPLqVKte2enI4VyWy2kRbBrqnvAB7+AC7B3LiwjCPSTlMcu4CECQm
	 Vfb83LSjaNVK99NA7TfCIUefp2dJmOP4wqYeAMNaiPaB9YFpVCWGBFkMxjgoaSyLu/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZUdQLsK8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.67
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013067.outbound.protection.outlook.com [40.93.201.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C02B5606A322;
	Thu,  3 Dec 2026 00:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C02B5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZUdQLsK8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JpmpxqwShq0ZUNpYo5B2DZ7wbKlZycatbGm8YW6wyLceX8N3Sp0S2hpS9DME2IPmX2eiShwUhjEa6jlccqKSucoXZzThc1tuADLFrk4pObKH4LM5uYUMW58Pl2dSlgmVQwKi9Kd35ztXKJ4+DDvKPNTFxcVNUsX+MlP0fMl3zQNayF0DKMElkQ2C15qdxPlWS9WgKFoV+N/7N++KQMBL8IKLGlA2qtnuBfPcVbtO4Mkd3E3c+aozdjIQj49/1fSIDGrwszIXH3KsybOMi2PLwxUzfe0nkm8UxMyVGbd9RnOO6uNAU0X3p2fvYBh3zxnSU0biIYT/LDWsX2gw+AUGXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cD/SmKJIq26izandvg4i1xKyBb8mhQX8hzVfNN41T4s=;
 b=t0/JaA2AE5qZxVicDCq6A4NZbpQKZFNY6NEUSD/z3qCnl7MExipjW1Uj1zOZ3sBfVmbH5t4uMu/CD+ywh5XCFZh0XSleW8DmrGTCF4vM6LpYOjQGK+DsRUBolETWXGhZcAV+OYAdOt2S1MsLNCH37emkLZF/xh0knDtd63pQdG8MH4S80mlTSjMBT9h0Yrafdh3mY0ifhQuUtz/5x9h5Ujf8c9oPhxtRcyQPgjGMVQ1A/x4UNoAez0xPsBWX+aGcTKUhMU04egBNnT02iIAEDCKjtTjIU22QsCQo/z8TGPZf/88/ycMJqTzO8/xTb3MWltnkTZ5UOzRHgX0thu8QLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cD/SmKJIq26izandvg4i1xKyBb8mhQX8hzVfNN41T4s=;
 b=ZUdQLsK8E2DKA+uwqc87ubndkBD3fwhKOsNz+mpfXCGerUFxoLN5Tdq1tSr+HDqFvvBS3OMcyPm4qlM168bHEqBF6M7pGZZjHWAdGCNY9Iqp+PYa8du1vh3aCHrlEffdDDtflaqi25gyRAvAMBmiHtG4/dp9VtUHf4IKTllHOjA=
Received: from BN9P220CA0010.NAMP220.PROD.OUTLOOK.COM (2603:10b6:408:13e::15)
 by DS6PR12MB600424.namprd12.prod.outlook.com (2603:10b6:8:499::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 00:43:38 +0000
Received: from BN1PEPF00018070.namprd04.prod.outlook.com
 (2603:10b6:408:13e:cafe::64) by BN9P220CA0010.outlook.office365.com
 (2603:10b6:408:13e::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.11 via Frontend Transport; Thu, 3
 Dec 2026 00:43:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN1PEPF00018070.mail.protection.outlook.com (10.167.245.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Thu, 3 Dec 2026 00:43:36 +0000
Received: from BELBCREELEY01.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 18:43:33 -0600
From: Brett Creeley <brett.creeley@amd.com>
Date: Wed, 2 Dec 2026 16:43:26 -0800
Subject: [PATCH RFC 1/3] PCI: Add PCI_VENDOR_ID_PENSANDO
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261202-b4-pci-link-up-timeout-v1-1-04fba0824d63@amd.com>
References: <20261202-b4-pci-link-up-timeout-v1-0-04fba0824d63@amd.com>
In-Reply-To: <20261202-b4-pci-link-up-timeout-v1-0-04fba0824d63@amd.com>
To: Bjorn Helgaas <bhelgaas@google.com>
CC: <linux-pci@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Lukas Wunner
	<lukas@wunner.de>, =?utf-8?q?Ilpo_J=C3=A4rvinen?=
	<ilpo.jarvinen@linux.intel.com>, Eric Joyner <eric.joyner@amd.com>, "Nikhil
 P. Rao" <nikhil.rao@amd.com>, Brett Creeley <brett.creeley@amd.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF00018070:EE_|DS6PR12MB600424:EE_
X-MS-Office365-Filtering-Correlation-Id: e943c3bc-51be-4bef-0313-08df50d67773
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|82310400026|376014|18002099003|22082099003|56012099006|10067099003|261102123227099003|261021135927099003|261026121527099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	hQ7SO0K+vDzDycCr9kmxNKYhINygjjXcMYByRTHD9eTULH7CG+vGUmrQvXtmhS3IteQwWIa7UUsy7DJWOkv6ARHxtHrj3kQ2Meiuu7KRR9086/o+Mp3poyJXQVNimNRqOVzLmV2aApUOdokiJhg0hhkr1NEN4XXdMAB5AX1RWFjOnP/vTJBVmJ17DFZy7QdF112vS1ptRPLVqPmXMZHEsbExwx1xI77IB5WSq2NiM4zPTXFcqMPXaNICd94awkfH8zRHK5TIOUl6/jq+jfLenrTOVH7Pxxwm3bHvU3vpOrl5OzL8UW11ebmnJcaU+vIUgkOrZulczJ8jB8gCUDqX4OwNQF977pLwUGoQAvPgRV9ygnFUAi6lTwQsvXfDvWpEv2r1iBniSOfEcC8IiCELgZOSF6mV8X4k3P0Lf2nsphe/51jVElXm/Uc7pzn1ggDEE6e0ja8eazWRib1yuC+rFbE5BRpd3US8gDyXqfJyRQSuFAVGFXP5uLqQLhPq5h0/ZebGpM6olpMRD99UxUJg4g1YLrQJ5FVp2lQHBSrcKos4fLqiMT9OLv8gvnsGDg773zknutGsY3lygdFoe/27Z22whHE7bFSlEm2VlVaGCHd8B5o4X5eyHUTj9TBakbPiNLTlv6utKWqmd8BieIi1xkbtl6GujztLuYwlcafhEzPJ8yVJg4dnVgm+2TxkhRaWFLScZxETdWA9P0o52XJEWg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(376014)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261021135927099003)(261026121527099003)(261021121427099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	xCGOrDIvygR3A9Lvu5jdRAuAdXaHGFhwFRGd7yWquzfcNR2l3F6Ojtq0p36MejfqU1TFxtgS61auyRrhBNqPTFrZ08SHcEvWTlh/+iVso7U7/kPqW/R0hc8tcP0BCuCww2VLvYPRokHKpbxWr/+8oRpwRhr0rcy8PhYy0AUH6bFnUcXj5jD2CL+9VnFzjLJ0C3TQYM+NFPmFwYQ7eMXBs8xmn9/1OsF2t9ei/qv1RFfXTi/pdCpJSzr7MXUbSkfta846DS2eN73wBtkCmLbT/oxy8Bxcx2sIAgO8NqeKnM5GpjXNe4wEAbcg40mlCqtO81kLE7jtqxYNBBfzgHditYcACBLxhj7FVIt28Sl+FffBJ1zwQjo1brCN7m9WnM2IfsQGY5VBJfj8v70a40yOUZuUgpKATv/4rXmh5fF++qyYge2aig+zzqnVMAZp/2lw
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 00:43:36.6732
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e943c3bc-51be-4bef-0313-08df50d67773
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN1PEPF00018070.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB600424

The AMD Pensando vendor ID is defined locally by the ionic, pds_core
and pds-vfio-pci drivers.  Add it to pci_ids.h so the PCI core can use
it for a quirk.

Signed-off-by: Brett Creeley <brett.creeley@amd.com>
---
 include/linux/pci_ids.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/linux/pci_ids.h b/include/linux/pci_ids.h
index 030c86dd6d67..ee8831233bbb 100644
--- a/include/linux/pci_ids.h
+++ b/include/linux/pci_ids.h
@@ -2623,6 +2623,8 @@
 
 #define PCI_VENDOR_ID_HXT		0x1dbf
 
+#define PCI_VENDOR_ID_PENSANDO		0x1dd8
+
 #define PCI_VENDOR_ID_TEKRAM		0x1de1
 #define PCI_DEVICE_ID_TEKRAM_DC290	0xdc29
 

-- 
2.43.0

