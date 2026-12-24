Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798138269;
	b=bVMQgHdnCcJVlhJhY5ORMN0Jz/1VcSiMOT3jVtM5HAswA4VvpAzxnPJSCmrnDt0qjYnu
	 0QgAiEORm5s7tF4ftA7GI07vpnU+jicHXftYEVwKhORte9/wLMHK4mH4y1BHx6S2Z6mNJ
	 Ea0nuub+qSNijmm8bXHDLRdJ+LawQZWKylqiuYA3YwgD1TFh8QgS0IIPVKVII5mszGqlA
	 xCjfmfbAycNd+3Z5gCAGCvJzH1Gv63wDk6yZgtaSHjeMBva86cBjVBQ/X+niqmRk/8+qq
	 zSe2DGo1tJnz8WxwRy1+YkkzXIHFgKsbpBIRH1hhUI8K+c6395V0Ydk1X5BNEPxFWCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138269;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=JE85iNszG93FhenIy8XOXxXLcY8f5k0QUBzq25I7YrM=;
	b=D/TXQnS28CHK/8fmxq82fVicqv57z0JiNNp/xPVT2so2XtPgI4rSCdLu321j2xiJwqLw
	 LMpdJE5kl5Vf+CUz4OlluY40Hz2g5/Qe3rY9teNPcuuO0oEVZTUQfMnDG91nHnlHfU/xo
	 626GmTLHLesrtWN1fj6SWwz9zMpZTBtigcjhgk6blvG/2HuHdRtYWFRmCvaMIqTpMGmGC
	 KYfOnGzBpcbDYMaRV8bUx4tISaaYdcgZsRCLpfvVPSpgxy/e25ehZUVhdN6OLBEPFJIrS
	 nYXq5N4kA3+CgBfPNdJ3Vun7Kqi5X2iAleoule7PUI/4cOWI3czg8jx3zxewHgMjXeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wcW5rbdJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.48
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012048.outbound.protection.outlook.com [40.107.200.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E8E4606A321;
	Thu, 24 Dec 2026 18:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E8E4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wcW5rbdJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BuX1QTcOE/kRowWiXea2/sp8fbAZD/RhtnArY38vFdNZybIbvZjOzRG4B65ePk4+3w2/VCfAAN0BrPtxI5G79hKPtEgiYHan59R6DCIvP6i6XwO9PTcM46hTCCkGBde9TjGKGx39nlx8EJ8e6MdWs4oWuyDPFm6bZsYk0jl+PE6TF/KOmwabxlnHm343WH3l6PkRwp0xf8hQqzHW3cA152osKsG+BB6nHWXOnVyOcTnyT1TX4XraZdJZ9yQl6BeS2yZv+Zwd1WTCYWpyq/NnErAl2MPbt4v4vcRnX04Z8PobUwD3XrWToqOY+0ACOQorfAEodAkLfwS1QJyqO2SVqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JE85iNszG93FhenIy8XOXxXLcY8f5k0QUBzq25I7YrM=;
 b=rlkTX2V+/ZArCBPSRohxEN89MBJr5kLocj3/mDxtPuT5sfDyTMXDne+2fW2oFYm0sr1+OI4nu0nXZhIzbt50IvbUiUmCYZcuBqbTGqUrvcZFzSDhArTue7bNMLMfNYknrTnDpb8/IQ+/XOccaiXyS0ALXSEBIIrjXWEe13Lv+yn3UJzojKkiY3U2+WypvkW1xN/B+Re7v6iSY4JPX0AOyUs3He4JPMoS7iVhK7G0Lwp9xathQG5FaPqOxX0LS8yt7vPLBdnJvRm826VplHDP5mGMgTFDzERK7jhl8QlfzPnMIuwlJp7kw/hoSso9izTKIaB2aftDx+EM+HxwIsryEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linuxfoundation.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JE85iNszG93FhenIy8XOXxXLcY8f5k0QUBzq25I7YrM=;
 b=wcW5rbdJaH17+9/r6maINv3P+1iAvzXJtTYkl0zBjRH5t2Zx8WDSDYpO4pOpYaak5TrF0K+u0sJGYSF+fABLhNQO11747f/vZ6RApj6s+YlZmTSzluaqKhm3KxRVvJM2ihIwRuQaXBF/TwikOzxVXQcWoh2YD9bMxcdG7CaKFoE=
Received: from MW4PR03CA0116.namprd03.prod.outlook.com (2603:10b6:303:b7::31)
 by PH0PR12MB7905.namprd12.prod.outlook.com (2603:10b6:510:28b::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 18:51:05 +0000
Received: from MWH0EPF000DD30E.namprd05.prod.outlook.com
 (2603:10b6:303:b7:cafe::62) by MW4PR03CA0116.outlook.office365.com
 (2603:10b6:303:b7::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Thu,
 24 Dec 2026 18:51:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MWH0EPF000DD30E.mail.protection.outlook.com (10.167.249.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Thu, 24 Dec 2026 18:51:05 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 24 Dec
 2026 12:51:04 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 24 Dec
 2026 10:51:04 -0800
Received: from xhdapps-pcie1.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 24 Dec 2026 12:51:02 -0600
From: Devendar Gali <devegali@amd.com>
To: <gregkh@linuxfoundation.org>, <arnd@arndb.de>
CC: <linux-kernel@vger.kernel.org>, <linux-pci@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <devegali@amd.com>, Thippeswamy Havalige
	<thippeswamy.havalige@amd.com>
Subject: [RFC PATCH 1/2] PCI: Create OF node for AMD/Xilinx endpoint 0x5720
Date: Fri, 25 Dec 2026 00:20:50 +0530
Message-ID: <20261224185051.160503-2-devegali@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224185051.160503-1-devegali@amd.com>
References: <20261224185051.160503-1-devegali@amd.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30E:EE_|PH0PR12MB7905:EE_
X-MS-Office365-Filtering-Correlation-Id: 132b5e7f-051e-4853-8d31-08df61eedd79
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|261223233116899003|1800799024|23010399003|376014|82310400026|18002099003|22082099003|10067099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	RH4ZmG/x+GCJIMwut83muTMHhCtiFsf+kixnH4TIhgxlBqic6z/Jz3YfLjVx1LWxrfpVoC44Rrvq7WwLoIPCcWV2tIStvsGh0PVCBTjkuJJsUOG8rgxQYoCKXFk0t/SYXv+HFcdPMrb2EElmg6bLuE5aFlDgvCFktkTmn4QDXzYnMRLq+l/pnlnrY8/egsuwdyT7yF6OHUo+1IGSW+1pZZBJ52Q5LPPPzmnQi9InjzwCUA2RO/0esumKYL7AvjC0StJMb3ORZklDYMpYsW/Rj0QwLyEkG+2Dk36J+XjGky7qdEEmnppQybskPDO7n3qNZzM1PuQbiEMGusrlWSNrqh5h3H1Xbsd+zRc98mvCrs4q97YlVqqxC2Z+m4vvyw13Rw7cUOi/xcS9CWpCJQ+VbVT1x8M+sBAkoU7dJYuMoguMeF6MszSdGw+gBSSBj6xO4bbshjxGcsKVg9jtokdKvS/pmcfjHII8KqzCgHaKgjun2sTmgmAnPleTTvD6cak49FBPvhgAO4ENrTiu+oPRImJxO4Pcebcv27wrlEsD9pwyHVLwS6x1sAi3wQ+xXN07HINKtE62MO1Rnw53FjlaKWTISEsFfDA1URZ09Nvo5vLCi3BcSlgP2ViJrxrLsGZFfO4M89wrPvZuXi3bAnf/9CETVkqxMdCZ4zaNHckQ9bAdrHWuPuDAhU5OamkWTxQvRYVbIfeS9HbC/TP03zIw+Q==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(261223233116899003)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	zXcSdLDI9t/ZJVLrUFJozSi90dMUKQkR5pXIDCXK6PBgOISzFBuucaLU93lC5neXZTEqJzMwPCbRhG3qqXx3OG3GoY2K2Kox+eXEU+RF4RHM7U/Yy0HNDwzxUT92j5bA/nI2jB3Q14KZKSnEQA7hCW4RqToX7hMR7PGyJ2AZ8LhNbmqk1Hopz2OrSHWy2UJy5VwGkqZw6+OVjo2egRdYOxtKDIaaGi5fbN/CIZe8wTV+Mq2Lh4Aha+qJO4toxnV2bjI/5NNbKxlY+CiYoE+faCaJrnzl8HDPJ0KZXSt197VLXVLh+FX8Vb1Ss0/FBATv1vCkhSsiTZJaQ3wdy6qtctibFWGKFrksIiSE5rrs9KbAV1nmOhpcZ1zUg4mk0j9MZw3S6MxlEeln0ErAwXJCY0IpEvHvkm0gFk9oamH39sik1YNYkouUNSaZoZvcWmMz
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 18:51:05.4344
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 132b5e7f-051e-4853-8d31-08df61eedd79
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000DD30E.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB7905

From: Thippeswamy Havalige <thippeswamy.havalige@amd.com>

Add the Xilinx PCI device ID 0x5720 to the list of devices for which
of_pci_make_dev_node() is called as a final fixup.

The peripherals exposed through this endpoint's BARs are not
discoverable and depend on the programmable logic bitstream that is
loaded. They are described by a device tree overlay, which must be
applied to a device tree node for the endpoint. With
CONFIG_PCI_DYNAMIC_OF_NODES, the PCI core only creates such a node for
devices that opt in with this fixup.

Signed-off-by: Thippeswamy Havalige <thippeswamy.havalige@amd.com>
Co-developed-by: Devendar Gali <devegali@amd.com>
Signed-off-by: Devendar Gali <devegali@amd.com>
---
 drivers/pci/quirks.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index 4a02fc80755d..023d9f6d255b 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -6561,6 +6561,7 @@ DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0xa76e, dpc_log_size);
  */
 DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_XILINX, 0x5020, of_pci_make_dev_node);
 DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_XILINX, 0x5021, of_pci_make_dev_node);
+DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_XILINX, 0x5720, of_pci_make_dev_node);
 DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_REDHAT, 0x0005, of_pci_make_dev_node);
 DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_EFAR, 0x9660, of_pci_make_dev_node);
 DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_TOSHIBA, 0x0220, of_pci_make_dev_node);
-- 
2.43.0

