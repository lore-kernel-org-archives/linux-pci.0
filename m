Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796748773;
	b=XBm3j6JE7gAw+zfLisfgS6zQYgy2Cy+tV0cm9xwc4xxhy7XdvuAavQkqQF/ojUEtmNre
	 AVitWxpwNmuhR/Ers97joqXo1z9MevOGhgGi4UqzWkAdTbSrpJ/bSq8BeU0p4s0X7000L
	 grg/VnqK6R2mbY86YntGPmG+3KNaIVT8+9sLKF0k4GukDT4Ixed3CbJxzZX0zCiXtGmf1
	 Tkw0eJa/aanHLWbmkT1mOjCl1iIOUQMuWi8sQILZ3MywGF4cB01FL2oZ3CF1REaGxzFHh
	 IvPVrapp3utQvJMP9lThBbHE9gX8XGaaiqO77L13FAEYawVbov8dF1z4rKmWdrfqoMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748773;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=gIe7zJmnOkfFu+8fmmq9UVZn00/T0cHwrbQriYxCHXQ=;
	b=34gO0SeN4zRaqNUrmJ+YxXnpiro05vO2k2gXfFyiMyGMch7M5mqaZjVe7e8qiC6RTdYL
	 l+gIplo/08xh8JfT/Jyz6J7qICwO+PoLalxR6en+H58vc3WuVdFstS/mCWF0Q5AttoQhZ
	 JPh6dUTvA69SKBC335IKR4M5b0rF8OJskScdM5rg7KqsCFZeb2R5TqZJOeJaueUIlFjQy
	 UaEQ6FwB5E9fvwMfZjkBzmbJmYWuq/GOjZ+oPn/PSSaEg9ovdI/742GoorOFu+TXCtdRj
	 +CC/5StQGsaFXz8qPiw+h6pFh/iwxTa+aJ8XQmYdg4Bd30JD9xj8crt4ID3GEfNW6Pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=LYIUUnBx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.10
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013010.outbound.protection.outlook.com [40.107.159.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C39D606A335
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 16:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C39D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=LYIUUnBx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pPKVpiUHGiotqj666wRzJ1/c2BxeqLQCHtDyhFUv1tCbnZcC1hJtmkED2kgLszK7AcFJ7PONFINQNtIX9SHIWtni+xyxCuho9t8jZr1DXx6zrCENn4/m/APD+Pw1A5aK1s79QwILARjYciYtYG2T2F8R24bidsUveQKhgKQ76bYWhWQU/TsaDc0O7czo6APcSTEBSKApaI/gejf0U2d4NTeCUudEtMjKo/4tHWXVRwb4A01hfeT6/3OihnFzVCFaTKMy8qWigtUaOV34riAqrL6J2AyEss2qc2u0uH89N/YcetUzr6fTKktgRviAsMROE59lVCZwm7o839ht6asI+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gIe7zJmnOkfFu+8fmmq9UVZn00/T0cHwrbQriYxCHXQ=;
 b=QNFw3wAR2HncwCIICTLAWEH+Ys53tK8SALo7kRoQC6GsQ+EXM6qtfXQPdbMR6cBJh5MCDooVo/4xHa4h5g4Y1S9nuqoUNpysa0QTbqnb/L+cex229AX9oYTWzqe9mNRnKU0TbYmzKKrSA9zG25/znJq9om+1PmaTElk2Q3obQy6F1fdj/7dJh2nJnzeB92mGPvlXqbFudv7f77h4eEYT93sD/l3VeQIjSyMpwmiUKwQXk7edhFwnR5zObHMUW8t8E+Kx4jVDSTDMJJgsnqx262oXPlMDvqPyx9lxIE5LpFaQY1fxnH4VE6eqShSFaYsM/B2JQUmn0ROyNOWtpM/TFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gIe7zJmnOkfFu+8fmmq9UVZn00/T0cHwrbQriYxCHXQ=;
 b=LYIUUnBxDacEBl3f30AuI26a/RHwhJzaFvNKHTicErKhKl7bLlBgQ/9i8BW3HCzt6yXKC2hK96Bnfs6KE+bPUB5R3mh4ZjFC/AJSn2zKq5SZ3BNSEqWZS4FcJWxzd37lTl3qmU3406eNr6Lmt2chkQ6m0zwFZX3qj12iEmCaS/666lwb+ultNCzsnwnNERwX+BkxIJAa8rJThhpyEuRJRa+CrAbzcqLli977K92/mOf3sVQwuyrdDJUqxvX116CXYwroHKmXOwHlE32a172/N23t3I6887et5mBIGQrV6HxGgPh+TCP6PjOEQeJsjHgImZNcd7W1VFjy98fS9j/jHQ==
Received: from AS4P190CA0012.EURP190.PROD.OUTLOOK.COM (2603:10a6:20b:5de::12)
 by GVXPR10MB8827.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:1de::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 16:52:41 +0000
Received: from AMS0EPF00000567.eurprd02.prod.outlook.com
 (2603:10a6:20b:5de:cafe::11) by AS4P190CA0012.outlook.office365.com
 (2603:10a6:20b:5de::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 16:52:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AMS0EPF00000567.mail.protection.outlook.com (10.167.242.117) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 16:52:41 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 17:54:03 +0100
Received: from localhost (10.130.77.120) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 17:52:40 +0100
From: Christian Bruel <christian.bruel@foss.st.com>
To: <christian.bruel@foss.st.com>, <lpieralisi@kernel.org>,
	<kwilczynski@kernel.org>, <mani@kernel.org>, <robh@kernel.org>,
	<bhelgaas@google.com>, <mcoquelin.stm32@gmail.com>,
	<alexandre.torgue@foss.st.com>
CC: <linux-pci@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <fabrice.gasnier@foss.st.com>
Subject: [PATCH] PCI: stm32: Skip polling L2 acks
Date: Tue, 8 Dec 2026 17:52:39 +0100
Message-ID: <20261208165239.962501-1-christian.bruel@foss.st.com>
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
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS0EPF00000567:EE_|GVXPR10MB8827:EE_
X-MS-Office365-Filtering-Correlation-Id: 0a0c1158-e220-4ca1-aa38-08df554bac60
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|376014|23010399003|1800799024|11063799006|18002099003|13003099007|10067099003|56012099006|261102123227099003|261021121427099003|261026121527099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	nqEjMc8YsGGRl84m5PleiRoxjn4uOtiBGjkpunN0OqOC8wtW+g+mvkXlAxffHZ+lBFF9FOfwCUxkQCt8vQQ8oYVzmF+xNkLTt7jr3J/SjTuHVM39iC/6lSHZcNg0h5yllkHde9BAEPPNQGI8yXnEIq2GMOES/MzM7B007/PugWrlSxxTupsGC3OgVt83AQaOdBXXU4mfROJQPocPaijBpDaKcOgpmNHcD0OX3IjI3T1SDrF8edSk4qaegvYJbGmYhzyzvx1PNVZt8mHtWznZ3c++BJdchT9WATlugXuE2YyqGuuvNg4O5sr3xXCMyRJDQ7qW/UeklMWBDRtzcbFb0U6tbk/LNLdcpAclE9Z2Cl/MUUTk43wppXCzzzVWrpNpfYOJknCxnzvDioOCHdY3HqfH3f1u+xFn/8KHJwWiOJKQMtp4bn/7NGkJqcoDDnNlvq9xiUnHR8ZWIzFKATo6uOE5ayIlT5zX4QCbiOS45/1epLB01gNy7bxwNer4D9tMJp0SGgB1bfBP70VfZxXY2kljX9/8jYlmXatCS9O5NePxSKjyyD/xtOsjINcO+MIsLDtcz4stHDeJtRkOEdBvGOZk3Lw2lL3Wfyg5Hoi6a8ClzGePkf0zxjMKqMGDVlLDQvTkGHNWQwttCQLafTP5YH0IS2sHE0EFRSDVq+cbXfQ=
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(376014)(23010399003)(1800799024)(11063799006)(18002099003)(13003099007)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261026121527099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	kdx036CD6J/X+eXEjyHeksHjMQRMv6XE3m4444RemzJAqMNaMiHcexMKL4n2DHy/FpwddoqY1Mo1b42DcilOnVR2Re5ej4skk1MldV2A4IzFhbVLywfY147zryCsC1u0Q3MTPeyJnlk0R6XcBiUtznb7SfPgr6Sj8wxrg01xVaAGYYeNz783OguVz7PjLDPBex+zwXpD3+24yPzH2/JYhy88tx2bFhGb4lAvS3DnqTu3orWrfrxSiZQTtJzYJkydWZJBHe6hsEPckfejPifbvlS0/VMCAmF1YmLAkBlxCUQgMDGwcTBYBmIlzMduNxqh4erNxqj/iA/PJ82GIfV8oUIT7nminC6Ah8XqV4iz3Sd1SF+Yt8YJSGvbhg4lelI9Xw1HpIPcKooF2yhM+XlWxxWCakcSQSVtPADImautBqsLcLctOVw9u4lUDEf0Ydw9
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:52:41.2074
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a0c1158-e220-4ca1-aa38-08df554bac60
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS0EPF00000567.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB8827

STM32 PCIe does not support L2/L3 Ready, so the poll is not
meaningful here. Thus set skip_l23_ready to skip polling the L2/L3 Acks.

Similar issue was addressed on imx6 platform:
https://patch.msgid.link/20260114083300.3689672-2-hongxing.zhu@nxp.com

Fixes: 63a562b33a9c ("PCI: stm32: Add PCIe host support for STM32MP25")
Signed-off-by: Christian Bruel <christian.bruel@foss.st.com>
---
 drivers/pci/controller/dwc/pcie-stm32.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/controller/dwc/pcie-stm32.c b/drivers/pci/controller/dwc/pcie-stm32.c
index 8aeed0feea7f5..164352a41d43f 100644
--- a/drivers/pci/controller/dwc/pcie-stm32.c
+++ b/drivers/pci/controller/dwc/pcie-stm32.c
@@ -311,6 +311,7 @@ static int stm32_pcie_probe(struct platform_device *pdev)
 	}
 
 	stm32_pcie->pci.pp.use_atu_msg = true;
+	stm32_pcie->pci.pp.skip_l23_ready = true;
 
 	ret = dw_pcie_host_init(&stm32_pcie->pci.pp);
 	if (ret)
-- 
2.34.1

