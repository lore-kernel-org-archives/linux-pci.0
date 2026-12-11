Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796979557;
	b=fCBV90ae9CtLbd3ZbIp9ELZXmKlI8yVyaoJK1gaEvCYz13wRsIGuc6D5EvXmncqa9ged
	 398SGS6x5y9OvQ5x2JVHqDP52teFYGD1eX/Y1zeU0csjpfTcEUHxijFBDKXpsy/w0dvaE
	 RDGpIMUOc/9ZlFfshtN7SXL+fnxaxuntMz9lTiiEpJuafQSOgZCQeXzy38aWdMg3x/LRK
	 1k7q3l95HEh/IQJmF/esY1BoWFMVXy6kMk+d8UjXetEeJVcJt0n/GoJq5h3t2zl0WY8DT
	 f0CmLuqBjanOUvcN0jBjMZ6d75FLkjX0/TCRhjEGVnPDaxZ1JIXUQCBmpP9FobhzrZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979557;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=u3pF1gqWQy+grYmQmryAbzDpc5tYswz2uxmSMCLk2t8=;
	b=x85IyFMOvHMTAPqeXj3MecggRigErXtQ8gYul8hxWo5c9keWea5t8wtevXi5dKEMtmoI
	 CAufMNimgyBXOmBEeC5WXKQiGai4sjOdl/v3DkbBVWJNegpYHU9yDdtw2DO3OaYs8GNDV
	 MY/Qu0m3YHSSE2wKLH+TJt3xFXeUIPNsHn4h1ZWUUkqjaKFx8As/XbVCwAdZgsatY3904
	 4kvzRI3bNsa1+XzxRZgwqIOiB7BRWK8f0TKAR+MvL71LTrO4vPmvgXaaYZLrq4Qpswyhd
	 6rxSdd9tS8cPY5Wn52qv1eGgEWhosswquj/GxpAK8JEBZuu0FSe3CaLxGP3zJLEHGQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="U4B/XCCZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.10
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010010.outbound.protection.outlook.com [52.101.46.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1217D606A681;
	Fri, 11 Dec 2026 08:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1217D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=U4B/XCCZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gqRtACpqoqMcHvvmfMRl0lyicqA1Sa0pEpp38Lf3fMkpDnofFy+f5Zyomt41lYH5r0ZgbPBPhHjAeS5IvDJ2B0iaZt3oPkbZDTd2PkChPFbNB6gROjOrspAqODyscAd53bZCJFIOai+lXPY7BwCdteyCTCMSCKT4/I1pgyw16k80y7ySYxNJy2YBm7HFbzMt6yT2J6rni0pbyJ0N9Yn+Z/fUMoQ6ObOLNH64dQGQ7WVoxxZKYsxVZoZYy4HXPL7H8AN6toIcQes5foJfsOV2JxzDZ6Vw8Ph1hFGXszZThhGuTUbZccCfr3jRZjAy3xumeFfigXe2T5/kzoa7eI1RVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u3pF1gqWQy+grYmQmryAbzDpc5tYswz2uxmSMCLk2t8=;
 b=wyEecapww5sUpgdGbGb423SZ7QWyTPwRo/Ys6zvXX+B2sVK8O0s/R8Lkj/8fvt85PZhdGiJJdOjGwuH0g8BgB/7CB6tgOTYRbrfLC0dH5J0YlnaxMaDOzRA0wtfE9kxcMEFijUuiYQUwDfd4/d7kKJU0sfUlIaDKbsUGXyeD1fa7V47yXIWu+0Sdlsw52Ro7e3KgEY9lgpLv8JSxSSgWv8yQ+Hr/01nBqv1D6ZM2qMNhLeyWnOJ7sZeYOB0xSWulhEG6ULnnJNppoNUnj2280Tjz7GxZTzYwy0Jeu4ulcPHr9glZJZOaE2Qm9T7dJlue8g71mtkVogcUpXF0q/ekyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u3pF1gqWQy+grYmQmryAbzDpc5tYswz2uxmSMCLk2t8=;
 b=U4B/XCCZH9pie4bwUDDNwRD+tOSpKCGMwNbPTteEcodhfIyfDIRDZ2gGmzURC04KLEvoLkeb1Cb3/oWkpsT9XFrB9eoZ6bIJbKFEfeIlFHpGa/mrCHtBy8etoElHxp28rHy5h+9mLvAGGLdr9+XRQKU57/890il3S9EC7krNzR0=
Received: from BL6PEPF0006F233.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:20f:fc02::70d) by MN2PR12MB4440.namprd12.prod.outlook.com
 (2603:10b6:208:26e::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 08:59:09 +0000
Received: from IA0PEPF00000046.namprd04.prod.outlook.com
 (2603:10b6:20f:fc04::1aa) by BL6PEPF0006F233.outlook.office365.com
 (2603:10b6:20f:fc02::70d) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 08:59:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 IA0PEPF00000046.mail.protection.outlook.com (10.167.249.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 08:59:09 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 02:59:09 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 11 Dec 2026 02:59:07 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <linux-pci@vger.kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
CC: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, HaiJun Chang
	<hachang@amd.com>, <linux-kernel@vger.kernel.org>, Emily Deng
	<Emily.Deng@amd.com>
Subject: [PATCH] PCI/IOV: export pci_vf_drivers_autoprobe()
Date: Fri, 11 Dec 2026 16:59:01 +0800
Message-ID: <20261211085901.1051266-1-Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000046:EE_|MN2PR12MB4440:EE_
X-MS-Office365-Filtering-Correlation-Id: c537e571-e8a6-4722-5812-08df57650509
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|23010399003|36860700016|376014|11063799006|6133799003|261009223027099003|18002099003|261102130727099003|56012099006|10067099003|261022075727099003|261102123227099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	oA1XTMrhSWdEt9PpPoNqxPJzMKUJnJtwC/othTQG1rZJajJCgEddDvHRR/serklmL4KftIWhORwxI+pJdhodwsHA9cK3Q2gSism8NqX2LMjs3F1qKHxl8vNwWeV9Vrr6mul6XKJ0qPFsAXFuwlubitP6pOQ+VAUx6q78i5Jtx8vzG0VKYF09NqNGlYXaSn7G0HRhsOSG/X3yEObeMdX6CPo023ZgBySIDFp1HZpV3pz1h0CF+A8xM9anr2/FJE+Rz/7U6HyelgFu2bkBQ5rWakAINa87K0ZccRzByM7UZiUA6ST67brJ/WNwSz3UjWgG+xe6KuPSbQ4NoAMBiEeD/6zHN7FQ+URgZ69+fqrDI61GeeCHmOuYBD8pKgsAFheEeEWZwZfqzeT9Maetvr6pbUnMHnq/PkKB2Xl6jgAKux/T5qjpu3cn1OjjIpW9DaIbMhhB/DmwzXV0zdiEevc+DabMKIRs0/O9GKpDe3325AAgRW1InGXRqydsAuvi8oaO4TxiBQQmUQi6AHpamtvw7IY88gEb6bhWNjtvNFF6HZ4vvVRBSjM8A33BKsqZMan3AYkuPn6+EX7+0cAQYzYjm6asSJuH8ZGANV1G44FpnH8DhiV4hm8+TkOzieuUBdRceU+Zmb3wh6GgbboMw62MAq6s0scLB3deYvoLCLL7P35zlkuGYR1oT53fayMVvoG//bLBvDHjrLmyuem3XmeWMg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(23010399003)(36860700016)(376014)(11063799006)(6133799003)(261009223027099003)(18002099003)(261102130727099003)(56012099006)(10067099003)(261022075727099003)(261102123227099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	C5OU2KI9WojHLwI+fn3KBftyMD+ax86vQNWJZcBO2dsKAfHjiSfv9I5FhHiNdEFzgsKmF5XcEXOQFVYgUaESVc8wZm8JgZr/Z6VgxKahmSaT5PMQseA6iNPNYigEmdBE5Jh4Ew8hbB/DRpjknn/jEP6vxaK7FyiiQKgTehENPl6cDIN4nYQICcXeOvyUMgYL/4SrPAsOTI+XwG4GgrrZ5O60PqZsKEKsjXln5yGVnjHZavH0V88djKxl4h6hqQ1V88KNVeXV9tG5aUf6GxFx/4Io18XrH2tcv/6utjfAbsdZAWMkUVGPwuoFOIABV1lIODjxGG3mnFN91mCwWiNUpN9JadTAo8HSBjjmf1H6v8hIG8K2h9/Oj0XcqtMuTwgORfN1SQL0KEg+XkTcRpNQaRR5iHvNavwaWo6oStfywNaoGm8EmTHVezFLvZyX+YnE
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 08:59:09.7254
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c537e571-e8a6-4722-5812-08df57650509
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF00000046.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4440

Modular PF drivers that call pci_enable_sriov() need to clear the
per-PF VF drivers_autoprobe flag first so newly created VFs are not
bound by the host driver. The sriov_drivers_autoprobe sysfs attribute
exposes the same flag to userspace, but an in-driver enable path cannot
rely on that race.

pci_vf_drivers_autoprobe() already implements the update for built-in
callers. Export it for loadable PF drivers.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/pci/iov.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/iov.c b/drivers/pci/iov.c
index 9d408fb8ac25..14133afa7d20 100644
--- a/drivers/pci/iov.c
+++ b/drivers/pci/iov.c
@@ -1133,6 +1133,7 @@ void pci_vf_drivers_autoprobe(struct pci_dev *dev, bool auto_probe)
 	if (dev->is_physfn)
 		dev->sriov->drivers_autoprobe = auto_probe;
 }
+EXPORT_SYMBOL_GPL(pci_vf_drivers_autoprobe);
 
 /**
  * pci_iov_bus_range - find bus range used by Virtual Function
-- 
2.34.1

