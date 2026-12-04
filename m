Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.101.56.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796408179;
	b=BAuiifd2niEdIhtjMwByatkw1PNA/gt02fXn6POfgAWY0aX0DBWJsbhQ345HPUy6GX4M
	 fCgSDP42CDjaU0osECR3gdGpzKVnRIDHup/77nPv1jsKJv5r4+m4nSfKPCaZkvAwZ/mON
	 poxAOhxekxjIZa6M75ud7/xLqpTehyDqcuFoa3g2GqP0rGIvmwblcVFgDNcx1u302vJKK
	 J1Qc5i4m6mue0tKabcc0qr5eIZ3UoaKco3HPEEMryf7W2f+/8Hxphjzdsl2px2xQlxFEN
	 eL+dEs8m8u/V21jZDQeDogc+pNQUN4ZVj804o9tn119IuAUmbJQAKsZRXlZnT21yIxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408179;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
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
	bh=tFbzXj1zM/pUBetSvI2QeSXq8mbBDkxgO4MAotu5oVQ=;
	b=revxhjjTjZ+mCVsRVcEDuN0yhX+XpKLK/ySw0yfWbMO5lWa4ME+ujZF/xbgpMI+Ry4wZ
	 aqoWAZZ2koUtE/Mf8+LuWAOYXw920x0r9/6/qSHidwcV1eupmZpqoKSXkOsfJc/baruMX
	 +4geTFhi+zOBQrmSmQF4ErdvqlcPB/y9vupuyXWFj0jXOewZwJCyo4GuHUebPzjRpm+GJ
	 vo8cRqxJhyTDbbzaLyPMxVlzmpzMEvI5sG8DPFsiz+xcO2kdBQwmaSXBaz549YEUJW4Qj
	 tVx/iRNS+4cI3Zm0JNaHe9bPNffQsB0p+gSLNQJ8lcHaui0UOA8NUvXPYIEQW8O4qVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="jMAFVee/";
	arc=fail smtp.remote-ip=52.101.56.3
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010003.outbound.protection.outlook.com [52.101.56.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E76D606A32C;
	Fri,  4 Dec 2026 18:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E76D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jMAFVee/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o4T/Z6vHMytiIK9t2ub40o8fWUzkZ4Q1ghIi4IeoIL/ggLjGNF1H7Tl6bJn1er3U3EVBzRWMrtLjPOzghkWmkdghaC2JSMVXwhvd5igjANE42ZE5t+jb32FDEWxWXykp2ktnYMIQTqgzKvpFL15gOJlcUObllM6i2U4d2IAHXarug1nyQj3gxJt8jK0q/lIZGfWE3B0vkQGtHmaD3g0/j1VmbEZ2EGPyxM1Y7m+xIBWkMTMsGm8a6tSZ1qLbPWd1jIOwM2ksHfn35VZd0L2x+0MJ/VPHxQR7OrfQcOcXusjJ1uhOdHk7UvhVXrzvEiSS+p4EUYCNLPXCjL06DI3Z5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tFbzXj1zM/pUBetSvI2QeSXq8mbBDkxgO4MAotu5oVQ=;
 b=fxb4vFDsqxFPx4DeH6gvWWNQd2bD+Xu/yK2qw+MBwUAOPaS2SnnARtgmO16HyvRob2131/ouxz8kTnQWsm7aimyQL92IWSX7l7FgP61F8n0z21r6x42yyIA7tbGJws9pWHt63FXQ9d567Jg+7p6Ji0vmm+aaQa7stjJXk0rX1biV1CwhiUH42T3PgPXSGUyUPzjSV53n4ZMCnYE2ssTUq54hbO1E+sxtaGUlyxrt02WDhihtTBrW8I3kVFSMEOJ+UTNvN6IroiM/qrvHcfOIfHXfhJixty69oee7QuBXmnXhh+/aYqELkraLge7BNgeHP5/QyiAvaha+RDnBSYy1hw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tFbzXj1zM/pUBetSvI2QeSXq8mbBDkxgO4MAotu5oVQ=;
 b=jMAFVee/EABkCtMUh493h/D2STnsvTK5THLrmv5WzosbiO1kEfxgCk8AeAoPg9ELYn/EZiG0DJItKul0fNYeRGjMzqWQA1hFkLRCrmpoiIf8avhoVna80R7aL5qSVeRVgGFQWuEvWtMQIIkQxvXazFbZDrziaXCNqHgBih2Gwn4=
Received: from CH2PR16CA0003.namprd16.prod.outlook.com (2603:10b6:610:50::13)
 by IA3PR12MB870165.namprd12.prod.outlook.com (2603:10b6:208:711::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 18:16:16 +0000
Received: from BL2PEPF000352CD.namprd02.prod.outlook.com
 (2603:10b6:610:50:cafe::5d) by CH2PR16CA0003.outlook.office365.com
 (2603:10b6:610:50::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 18:16:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BL2PEPF000352CD.mail.protection.outlook.com (10.167.249.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 18:16:16 +0000
Received: from quartz-7b1chost (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 12:16:07 -0600
From: Yazen Ghannam <yazen.ghannam@amd.com>
To: <bhelgaas@google.com>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-acpi@vger.kernel.org>,
	<linux-edac@vger.kernel.org>
CC: Yazen Ghannam <yazen.ghannam@amd.com>
Subject: [PATCH v3 2/6] PCI: Add pci_clear_and_set_config_word()
Date: Fri, 4 Dec 2026 12:15:50 -0600
Message-ID: <20261204181556.1418843-3-yazen.ghannam@amd.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204181556.1418843-1-yazen.ghannam@amd.com>
References: <20261204181556.1418843-1-yazen.ghannam@amd.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352CD:EE_|IA3PR12MB870165:EE_
X-MS-Office365-Filtering-Correlation-Id: aacdb205-839a-4394-cada-08df5232afc4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|376014|23010399003|11063799006|261009223027099003|18002099003|22082099003|56012099006|261102130727099003|10067099003|261102123227099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	IYJfairXyGDpAwiwtFhgxmC48VvsPHT18m/ouierqPqiJcs3oqX6D3WolJjJL8gNdGaLabMBZKZV+WWWRZXS79IqwwCNnuN0VKkDPtS8lce6ivXeQqU1x2XjuA87wofCaEDGtZU0lQKrLqg9DCawrs6wPJBUAfIlrr4nOpsOsuyUgDhzcvQlnwnrpAPtdL5Ybm5+lF9lnZZDYBmBYFZ+Zj8vp1thrWwl3ILu8XCfTC+XBf9jcrpvrjVseeRnmCU/tl5TDsHsTXNuJ1rsPma4VTIOkAdcna7Jmev+ZeEmUTguqgIsOboJp0xMGnn3a0K213Xm6qwtfqEH7sATA+baYiymEHbqO8yD8pj1mHSwBFuJzs8h51pTXOQx+mmuTowfls6a2Fkhm8nSEENckJd971Vj8k763In+TsibkeuNNayTnsEIgkZtVRQGwxTR+LxhuYLLo1s69G9/sX0nOEiMKmbc4t/u+qIJzVoHlrwzX6ERzLDWyYZt1EXIqhN1ivMVDlQW3+ylhXjJ6icyx/DKjF+8CgLGxbaoNI8seUVIwl4FzcDkC0s18YDYQXtWEY1/iZaQ7vpAV1e7+k0J+Z5UDmtlsu1WoSQ5obEPnnpq2B0mm/t92yOHmkt7/ozadib2Sa3HVY4xLXnePNsju0qXie8un0E1JJR2D4RRppcQ38x9iJ8UAoSfzoykSwvWkfdmFtVIFycGXjKj1xKdEQHdBA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(376014)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102130727099003)(10067099003)(261102123227099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	HjaW//alu4gV77dv+a/BvELqV4nUQGPqDuGDoQd+P2ufsL0VLSTaUyftCbdRmKAVH5lAadiXjXlorL3TUKOvpWQEzqf7uhk2LgTStvxYqcTMyz9Xi58jtTtbFp5vPeTwrMTkhlatb1CKNfPKfD47iyd4TPMBLMIfWYNzoLZnK76tg1vaPxnOaPOKJEQHt3QJB1zuzoiP+6hA+M6oJOZtbKpmAj+5/XrkQftZNMk38XlVAs3nON4PUD/aohWRFXYxDYoYszdaGLOru56FiyquBO5jHRsQaGIw69K2HbszgaVsk5n6UiQzoc8G3Em4w81YZL7hu0L8tfrOuy7NKGAv6eRNjFmB7L805gD1uwkZzBYJJiLLUBuhseSgjISPcFLR7s/ySUGpMP78ifnO9HblMDN58op/KSBId6z7Zhz7jpNPR1xG4mSDK0jwCIPLNP/9
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:16:16.0304
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: aacdb205-839a-4394-cada-08df5232afc4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352CD.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB870165

A word register that shares its dword with RW1CS bits cannot use
pci_clear_and_set_config_dword(). Writing the dword back would clear any
status bits that are set.

Add the word-sized counterpart. Only the PCI core needs it, so declare it
in drivers/pci/pci.h and don't export it.

Suggested-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Yazen Ghannam <yazen.ghannam@amd.com>
---
 drivers/pci/access.c | 11 +++++++++++
 drivers/pci/pci.h    |  2 ++
 2 files changed, 13 insertions(+)

diff --git a/drivers/pci/access.c b/drivers/pci/access.c
index b123da16b63b..38619bc9c7f9 100644
--- a/drivers/pci/access.c
+++ b/drivers/pci/access.c
@@ -613,6 +613,17 @@ int pci_write_config_dword(const struct pci_dev *dev, int where,
 }
 EXPORT_SYMBOL(pci_write_config_dword);
 
+void pci_clear_and_set_config_word(const struct pci_dev *dev, int pos,
+				   u16 clear, u16 set)
+{
+	u16 val;
+
+	pci_read_config_word(dev, pos, &val);
+	val &= ~clear;
+	val |= set;
+	pci_write_config_word(dev, pos, val);
+}
+
 void pci_clear_and_set_config_dword(const struct pci_dev *dev, int pos,
 				    u32 clear, u32 set)
 {
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index aa392bb6a482..2f21246380dd 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -286,6 +286,8 @@ void pci_dev_adjust_pme(struct pci_dev *dev);
 void pci_dev_complete_resume(struct pci_dev *pci_dev);
 void pci_config_pm_runtime_get(struct pci_dev *dev);
 void pci_config_pm_runtime_put(struct pci_dev *dev);
+void pci_clear_and_set_config_word(const struct pci_dev *dev, int pos,
+				   u16 clear, u16 set);
 void pci_pm_power_up_and_verify_state(struct pci_dev *pci_dev);
 void pci_pm_init(struct pci_dev *dev);
 void pci_ea_init(struct pci_dev *dev);
-- 
2.55.0

