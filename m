Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797959240;
	b=Se9Oj0EGoJMuOkBs9MxnPXLm+g0sFGXAKRsLsXrBQUG49buiKaoFCLUffrajqWylcW+8
	 yMO9sZTNHWV9LVbKDIp7gEocguJ3V89ijiM5YFGg8ymZjl7m3N07vn1u+1LlwTjKgu83i
	 C59BD3RyEvmv6tRcMqaLhLtXSuBBFrS1/X9dFkiyAUR4Yvb72F/iFMRjDvQiz9WeNAmX2
	 uZL+z/0Kmtk6BfXAwlxkuroBEa1GGknFblGXCNHbfZza9pjRKjUhsQsgkkNteg7L03zlH
	 YNGj9wckGdA4Jik+dfe7+3DUgk3OOmCMUPq/gVWbJPhz2RPxHgV8UH470mC4ap2/+3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959240;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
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
	bh=q6K8sUjEC3PB+6jgeEcH1A/yqNqfJM92sG8pZEluYkc=;
	b=S2opuKVZP0uaA4FMmPGFBh/Na7xH72L+odqV4M5DI96lazpAImftyxZOIkfg0fIFWAYI
	 UaNFx0JgXGx4wYAek6QsBd9JW5qPek2jQDjWG57HKcbzdQ1aQPJY9W4ZzH8qE052uU8fI
	 FT7JHoxAiFIxG1iVfb4l9KZJR6JDMABef1Vf4JQOaJC47eguLBpEGIOStr5WBrHYI2mkI
	 ishYQ/i0ukJK7svXM2CtXA6kA1qx8ezfm4rt6KVCKfKUOKHNyOQQpTM4FuJ07lGK58YGv
	 Xb0xAG/HyznxhkT4qazBtJqcCY+U3YdJ0BpVWltVD0shC0YA3oJtCsmZZ83IUWMafJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1U2VZ8Y4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.52
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012052.outbound.protection.outlook.com [40.107.200.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48544606A336;
	Tue, 22 Dec 2026 17:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48544606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1U2VZ8Y4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GQDygKcEjJTeloPWJr9idcsFBpCu34ZbGfVSHsjNxin9Ss7nEh+d4/ICtim3h+BVeBRMPiG4xLMvK5LAcOV7vJN6BdunZUH8qc6rwKTKvI7BasZDBjKwT6d0OTlNlQuiyg1EJ9P4t9Wt+6H/4m5PZRVPWsnAUs02QEpKCPKvMZiZmdXBqvR24TBrLHBE8YeCLp9sZ31EihsgYvEowxRq+8hnOVnXRKmOWMzxa9rDROEi8+EXvYBZQ+arTFWBv7e/kOhqSMepsC2Mny9limqHOK3Aez1HN2ZetC9OPtwFH5cPqcHeztZhEnFH9evOWd8pmbraCMWsONMZlUbWXe9UpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q6K8sUjEC3PB+6jgeEcH1A/yqNqfJM92sG8pZEluYkc=;
 b=PhNrlzcW/xTXXxws3S4FDwm8C4Te+QpVeE1/ZHjCPqEgUqWyykYx6BXwWaEB0uYpn+8oKUefjE9nGIeY5xw5riUR6R0LwLN6lJ3Tk655RFkuPbKrs327xYpkewkPAzn2e6sOdg3lIazI06UbQZ+auianpauWOzq6Da9xDessTGsmXoAhsWeNhLPHiFk8Cwcwk/m8CM/jZRLzF8xcL3ZKPTffBQC4qPU7nToBEDa0NtHGjP3eoS/wpMyXqPtoe8f1+mPnpoqxgfb48r2w0Wns8HRE2god2tAPMSPxKLOouW9sMuRakTUTXnSIr2jsSBfqeUZ2IrZeze0WUskXkpEHvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q6K8sUjEC3PB+6jgeEcH1A/yqNqfJM92sG8pZEluYkc=;
 b=1U2VZ8Y4MzuCcA+eDVSXwz01oSNkF+DlZtH9lmSEx2G8s7ZJWZOvppQQJlPa62uL/gsT0Fz1LTmznIK3aCMIzTqtwxa3lQDtxOGyMNaLoHnteuQq0cEKB+MUApAE+ZggCMYuf55xjNi551eFXMT3/MexeySeEXQHt8HsnerbTwM=
Received: from LV3P221CA0015.NAMP221.PROD.OUTLOOK.COM (2603:10b6:408:2c6::9)
 by DS6PR12MB176549.namprd12.prod.outlook.com (2603:10b6:8:468::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 17:07:13 +0000
Received: from BN5PEPF00046987.namprd02.prod.outlook.com
 (2603:10b6:408:2c6:cafe::34) by LV3P221CA0015.outlook.office365.com
 (2603:10b6:408:2c6::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 17:07:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN5PEPF00046987.mail.protection.outlook.com (10.167.245.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 17:07:13 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 11:07:11 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
Subject: [PATCH 0/3] PCI: Disable native PME on AMD USB4 tunneled Root
 Ports
Date: Tue, 22 Dec 2026 11:06:44 -0600
Message-ID: <20261222-amd-usb4-rp-no-msi-v1-0-2edac94e0a1d@amd.com>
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
X-B4-Tracking: v=1; b=H4sIACSuKmsC/yXMTQqEMAxA4atI1gba+AN6FXFhNWoEqzTjIIh3n
 zouv8V7FygHYYU6uSDwV1Q2H2HTBPq58xOjDNFAhkpLRNitAx7qcgw7+g1XFayszZ3hImNTQQz
 3wKOc/2nTvtbDLdx/nhPc9w8a23+CdgAAAA==
X-Change-ID: 20261222-amd-usb4-rp-no-msi-9114b0e53e09
To: Mika Westerberg <westeri@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
CC: Andreas Noever <andreas.noever@gmail.com>, Yehezkel Bernat
	<YehezkelShB@gmail.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar
	<mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, <x86@kernel.org>, "H. Peter Anvin"
	<hpa@zytor.com>, <linux-usb@vger.kernel.org>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, "S, Sanath" <Sanath.S@amd.com>, "Natikar,
 Basavaraj" <Basavaraj.Natikar@amd.com>, "Mario Limonciello (AMD)"
	<superm1@kernel.org>, Freeman Z <SHD-ISAC@outlook.com>
X-Mailer: b4 0.15.1
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN5PEPF00046987:EE_|DS6PR12MB176549:EE_
X-MS-Office365-Filtering-Correlation-Id: 99791b5e-360c-4f89-c9ea-08df604e05ff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|82310400026|7416014|23010399003|32650700020|36860700016|6133799003|18002099003|10067099003|3023799007|261021121427099003|261009223027099003|261021123027099003|261026121527099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	U2MDPkNZ0LUcgMeJfNdnq/wIMzVjbi68vyXrncL/IZKYzJuAsD5UM+gnmgdzfun/ZE3JZzvxdGdb+fcq4mWPMDMrqy81gvhlOCuDtTD//l9AuJFXMO0eeRLPzDaORRkGLBSlKVOLJ/9kQVdndKT/B5H+zFHKRKwYn+9twAG72XJyQxergm2cWp/91d8ZIwyrLWwIiuWh1l+MtToYWpYhFRINwt4yjrI/qvsMkEdXOW0/3qrWtgst/Sxo0cKUm83saCHUWP6SYntuhLm/mB6ZLHrcODkqXC4OGzPMgmudxYk0de51NcIjeXiwYfEbOWrUIp0zLWZQa3L+ktTJIUF68V2wPtlal3kG1n95U33yoToG8IjwXzkQgW5VlOloIqamkIdzTBN5kTz/jwn3kFj9tpbdXP/5M7kD1I0p8EfE2Hxmxy5uyWnKWNT5FdnkFLpicc8kbq4uRPBV+/d87YviCxEshQFBsEngTDS4eSzILcu2hV/GH5hHT0Zqh4EcdqAy1aYTV806aUNy2E2d9dEjq7l0fVU+XVPaxLC+TFfGU1IX+3JQZenpbO6Q2eusSdfXKrMYjkS5ukkOBhqu6KVcAyE1jBgKXdy23bnYcxCPjP+0ZNVtTbLzpJ3zQFXJ+iwIe5nAna49TIidqWdY9safoAoVhbdBxwwush1JukpLEkRkhcGXejZP8xQAfxjuIBEcVHOUv7FVhINQ7Ian/TxV9w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(82310400026)(7416014)(23010399003)(32650700020)(36860700016)(6133799003)(18002099003)(10067099003)(3023799007)(261021121427099003)(261009223027099003)(261021123027099003)(261026121527099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vZ5nqdtSoTMNS1ah9YTh3Ntdec5WTDwbH3QTIJbnSIIcV37EVZfcgX/BkJO6cI6O7JFZ7imISVdxDGWu8jyIvgq32hvFlE9b5nJyDB8L97GKy8p2jhKa55SjbhkeevRB5bgkh8dRHFxyXGIyDqwQFY+l8xr3lL0kF0iS46rlNpIj3+kvKDxVJ2n+ln1afZ69w8b7IbHXZRPBw3zEFcwcswqW6VAPiIU24HxdEAs3n1ntfPufN3fWVYC4ZxhL4gWd2Cb9AiUKury04daeVG+iOcrLNSXuiVxznJTQhvqtDCmI+FWrQUD/IbNLcWM8aRwz346Spd0JMoPthMWrcH8an5lzRHEMIOJrVKPcDf+z067tEgxaKMnUCwCa2DaXdVDQHeduXNpMLy4CXMZ7Ap7+M4S0yMmi6Q0ojjwq1aPSIUuDZ6eJUH8YMc6w9QM6ogR7
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 17:07:13.3821
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 99791b5e-360c-4f89-c9ea-08df604e05ff
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN5PEPF00046987.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB176549

On some AMD platforms, a runtime-suspended Root Port used for USB4 PCIe
tunneling cannot deliver its own PME as an MSI: the platform returns
Unsupported Request for the MSI write while the Root Port is in D3hot.  The
UR triggers DPC, which disables the tunneled link, so a device hot-plugged
in this state never enumerates.

The firmware also signals the same wake as an ACPI GPE that does
Notify(Device Wake) on the Root Port, and that path works.  These Root
Ports have no INTx pin, so MSI can't be turned off without breaking
pciehp.  Instead, stop using native PME on them: clear PME Interrupt
Enable and don't bind the PME service, leaving the ACPI wake as the only
path.

Patch 1 moves PCI_CLASS_SERIAL_USB_USB4 to pci_ids.h.  Patch 2 adds a
per-device flag so a quirk can disable the PME service without touching
MSI.  Patch 3 sets it for AMD Root Ports whose "usb4-host-interface"
property points to an AMD USB4 router.

Signed-off-by: Mario Limonciello (AMD) <superm1@kernel.org>
---
Mario Limonciello (AMD) (3):
      PCI: Move PCI_CLASS_SERIAL_USB_USB4 to pci_ids.h
      PCI/portdrv: Allow quirks to disable native PME per device
      x86/PCI: Disable native PME on AMD USB4 tunneled Root Ports

 arch/x86/pci/fixup.c       | 38 ++++++++++++++++++++++++++++++++++++++
 drivers/pci/pcie/portdrv.c |  5 +++--
 drivers/thunderbolt/nhi.h  |  2 --
 include/linux/pci.h        |  1 +
 include/linux/pci_ids.h    |  1 +
 5 files changed, 43 insertions(+), 4 deletions(-)
---
base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
change-id: 20261222-amd-usb4-rp-no-msi-9114b0e53e09

Best regards,
--  
Mario Limonciello <mario.limonciello@amd.com>

