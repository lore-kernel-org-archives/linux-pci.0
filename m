Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796309816;
	b=rTe7z97tQjErtJsbJ5uUs7Ru9SJAYYlka/eZdF/aYROh1Gs2rgBwQob0jzhgzfTVoAT4
	 +sZ1phk8xL/8gbIkmPVpmpErQIMBmMSb2OpnzzvAAztXdXas4YXFw2bSEpd8PgyQ7go6g
	 YvdbdQihyxAUviUffUogNd/5ojF+Yt087kXFqnVY1QCtOA6bjJiiUia9BrSi0pn+pfxYu
	 nBS7vAdg8XqN3SYjyycSr2pL1xAHwPT+49hA0VU5q5ymycMBtfOwN2OMHbBuWtVp5HMIp
	 x7wsYCWXvRir3f/RAZ5p3G38f2mtCs72QiJCm8h/8lMcZaLOb4uRYKShWZ56hNhiFtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309816;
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
	bh=QLaZg3NPXmPtk57Bvs9PfF756tOUbsMtTei0i1vczb4=;
	b=M8xVLo3e1uNxDs2P4RFioEqMEyrOkEF0TiNpHIMAb7BkRG2nl95ZP6ZPFsEc34ol3gdV
	 q0WevDQZV4rRtNCUjkNFrmF1LUBFVg9loPfX3vupRfjQmLvzDstRTfEzXZ/NWrqXzQZZU
	 AIabPlvdMtZX6k994SGysHo1R04+QeizANzEIVl0mvNAsMYcv3StkyMmKh70iBXkMf5d9
	 NbK7WtZfwZvtpEVIKD0dWND3KCq6tUPOhjsA4+4xNHTJWhGHwp64qQFsnm6DlGJkECENg
	 Y7Qtm1kJJdS4T/ap68mCwacgGLwqR10E3FcsDMqokx95IAMX3luwX0W9o0vGG5f/slw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nokia.com;
	spf=fail smtp.mailfrom=nokia.com;
	dkim=pass header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=E6qXnjIE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.24
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010024.outbound.protection.outlook.com [52.101.193.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0956B606A682;
	Thu,  3 Dec 2026 14:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0956B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nokia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nokia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=E6qXnjIE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FOgH+1SwJIB9rITSw4sUjv2DRIo/KQO5A7QvUq1txnOfImKjc8VhBwKZ36+c4gtyu73ZVtIkPJ/SDXAPUe99DlADKyiD5bJxg59n8qlth5SuQRz0We0eOAy9xB2a5MeoQNDuBQhlrxBeP4iDLOf42UAP2UQVi5G3YmCAPvcZB5XBcreV4GUGi3ibcYOu20RVKSD5unskALhVoCigdVUrb13qhvv2mvIyjDpKlErgoaiQImPCoIW/pnzTHIjwhu1iq3aOW/299Ay+h+Zyp/K7bZIl5H/B9SPBNgSlymr0Ttzdc8s2LfR/RiyDoOO9ryX3hCCAeXMdN5NKVgk7PRwj2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QLaZg3NPXmPtk57Bvs9PfF756tOUbsMtTei0i1vczb4=;
 b=hYAfTzN0cBXmukqKLxcf9q/nxyhiXzOVHwbrHiu5ysjlkJPNkuib+fLyXIHvSLuCAsbNQTl4ouAzKu/EAJ97iVCzWy+r+LKPAp6PhOfr1MAWI5Z9zUFqh8zCdWW/n2yTyGxEEin+yA0inKTh7YkbYe++Lq1Q861gOqOXfhzn09MThd45j9pVZFUisZJIjqkNJftw6ZFwlz6MPzgkGZoaR2xbmDbizdUbU8R8dB8Z2M1zDKixud3QZBdXUbGkIIlNp//FM1mgMJL+Pvpg3t+9tbo3XUgyQhLnZsWw9PfWJDVxmCWtfTKH+3QJRXAWLv9IdwqPWa9YTIiJujyvVXBqjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia.com; dmarc=pass action=none header.from=nokia.com;
 dkim=pass header.d=nokia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QLaZg3NPXmPtk57Bvs9PfF756tOUbsMtTei0i1vczb4=;
 b=E6qXnjIEyWRlRQfmIit/36pwqTVuxpnOQCsxMiUzXYDO71nAchxEhTDGm9uRXSRVsyNWa59PB3aoTZV0XyqjLN2SQHRJ3clxBbE6I7w3mCSMc35lKr9n6RQQlmdBPN5ojIsaeOBEy5p5pPztf43PMU3Lg+u7cLK0pX4OdRL+R+egwHolAbWn5F3LdwMDyr724QVxM9vLkBtlzcp3ZUBCIxcEwwZVQCnmYiYNKYqQaC9mQwkaUn79c8u5gJiXCm9+I6qDA0DfDeydWX6Q5Hq9ID6zyKRo43/IG//3kqkUt3NYgn0jRCN2gktOJidDjA3R0S9rFIUUNitJt8HL8+8z6A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nokia.com;
Received: from BN0PR08MB6951.namprd08.prod.outlook.com (2603:10b6:408:128::14)
 by LY0PR08MB666962.namprd08.prod.outlook.com (2603:10b6:404:204::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 14:56:54 +0000
Received: from BN0PR08MB6951.namprd08.prod.outlook.com
 ([fe80::4dd1:e1e:56b0:b178]) by BN0PR08MB6951.namprd08.prod.outlook.com
 ([fe80::4dd1:e1e:56b0:b178%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 14:56:54 +0000
From: Anthony Pighin <anthony.pighin@nokia.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org
Cc: x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Mario Limonciello <mario.limonciello@amd.com>,
	Yazen Ghannam <yazen.ghannam@amd.com>,
	David Laight <david.laight.linux@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] x86/PCI: Work around AMD erratum #1146 on Family 17h root ports
Date: Thu,  3 Dec 2026 09:56:46 -0500
Message-ID: <20261203145647.707695-2-anthony.pighin@nokia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203145647.707695-1-anthony.pighin@nokia.com>
References: <20261203145647.707695-1-anthony.pighin@nokia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SA0PR13CA0016.namprd13.prod.outlook.com
 (2603:10b6:806:130::21) To BN0PR08MB6951.namprd08.prod.outlook.com
 (2603:10b6:408:128::14)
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
X-MS-TrafficTypeDiagnostic: BN0PR08MB6951:EE_|LY0PR08MB666962:EE_
X-MS-Office365-Filtering-Correlation-Id: 2e605d25-9eaa-40f3-cec0-08df514dab38
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022113327099003|261102124527099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	vHuE7z46tp7incdIskcaxUfTD8Ngr2jim4gmHZRbhTnFCWrOoQjBbN2bpq46yCxRXVHJNMTYt/eL9Emr3b7Cdho9SZ5O1g/PpnBviwryb8dNaG7rX7Pf1Emz6g5mDcDKNggvRSXqSIA10bq7v3T1j5gjGWxhuAAmNw2/6Eb/++2x9nUOKKuI4KQNRlQ8D8cFk+DHjbgconp2iUPL/vSuPoCCffC9wNa59EJewGpp/seX7Z2mLMXcvsf0NHgtlMlMfMWLuUP1tMsOcprSXxlCuE+6zEd367e1CUc8257jeNI9Xrm0RQ3Sglmh3zD0qprtE4IVGsuw8cYcrN8bdFjCsMx0IckbUVys5CAJeTzzAnMjm8TxtAUsxJs4gQ2uyOtUx7lh4Z6KD4LtvQdMxNfP6cb/tNCH2VOg4Xd7nCSIvI4b7MrmRY8Mwtf48gin0hPqCKlI3piMH5N5Lyu2ILyNvXDOGNl4mi4B4n2JqSsMnIJ8QFotNakpM2tpMsIj2BsKQMJVkEOt33lhxK2CJx1YJcIkCvpjprwBExlKtcqCM5H6gq2LncniVuasAS6FMtvAa/9aVZ5rVsy/Duv3fQ/+BslBe2Ew9ZAaNX33Dp8W9adUUpICp1cxmhVDnwbTisQH
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN0PR08MB6951.namprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022113327099003)(261102124527099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?WHR95omoS72tPFZPsi0sikidD1xQedr5qpGvol+R9HfuFdJUA89LhkPQtNWA?=
 =?us-ascii?Q?TmQ8EtgDKsSDsgXxXdHg3R7V0n0tBxshQ/CDmgJ9VdXMvJuqd8Hmw9cHqDJe?=
 =?us-ascii?Q?Tse9hQx/XHXh0Ox3olPPCL9BCAbHkT2X5lrqRt8I83MoQN2IBA71ohQMP/xa?=
 =?us-ascii?Q?zpF6i7ZinSIjUKV6CV4dxplpPg0JvPqGgQ3Ja9aSBS43dBdX6DllMvUomsNH?=
 =?us-ascii?Q?9zEObTqQansDgfvtgAJoIG0I5RUQW8k6E7bv2NSSQ6eSB9myr0w1ic9bmKYc?=
 =?us-ascii?Q?XwOeieXbhUQ8kCcsojls1bOaKuYEKzy0m0LKoozXq0WiK4I26IGRBsJv4q5g?=
 =?us-ascii?Q?7zfAAXCT6hEoJ7f7RAn/gVFcyUkYSLvL2H+0JlXLYuomB1d2If2sCpozYQze?=
 =?us-ascii?Q?Zy+8cTquVp2LM8Xw8SCc8sr7hA/kw75TWnj5JmpXZ1ORsEUvR71vpk0I4TRC?=
 =?us-ascii?Q?9LHGRQI5l2AmkmHKoSRGCRxZzbunIJxpBvBIedXp8y3GWDO+82xEb1vTTCZc?=
 =?us-ascii?Q?Hre4SjYhHk0qT4ZSEGO9zCbEC3TBPZEdgeiKcIHEUmQq8qXHweR6V9hO34Jy?=
 =?us-ascii?Q?tu1kZZR2sQO3idzMDXV+47by+YDw5WBzbcDXH5wYQaQ9MNAZv3UReg3cqYBV?=
 =?us-ascii?Q?nlEfCrKYa0bFnImMI3/LsdnXPCdujwghQwjzjxenCE4yz+VDz30Wj60vMMAZ?=
 =?us-ascii?Q?kNut+4X656SOBZIs5TgPfzA16fuWlv+y7LO2bFUXnzYHfZe9f0qIW5CNY2nR?=
 =?us-ascii?Q?G537zXsXuACUBey/DG/b1tJjhbsvPSddWxGyCcgo+hzzie2rgpuiFujIXkNf?=
 =?us-ascii?Q?NaY4tut/J2by61xR1eBzpLJdiiNtXYFBzTjCCz/yYng877GOhqYn9DXlVEoo?=
 =?us-ascii?Q?C5dysFWhSM4nkDokXRp+Cwnvq6fuoy8fnn5eQF05oUbHrhRVAZtZi51OJJqT?=
 =?us-ascii?Q?u/3xph3AL2JM28KINM5UvcgdxpFfBBmUbCiDZGLcA4wOkvd96U25BMA34GqK?=
 =?us-ascii?Q?txFmVFnALJOLK+DwwNeuIC8lxO1hvfyK6SmLqiXwDY1qUqdm9e6PDJJkJhht?=
 =?us-ascii?Q?ZdpY7WOEvcEhaeJLvlKK62mdLblyqETkFAo41q2uyws/yOGYkyH9m9o3kVxl?=
 =?us-ascii?Q?SNgc8yNxiBCvMr+rNlD/RhmddOgnCWLOovGMuE0rZwqSDjcSJ+mReOXFDARU?=
 =?us-ascii?Q?8UwIYRjNblVMgPz0HwFVNfVXxqZSSmkf9leDsPXKN7lgbiOm08V4L2cCOsoc?=
 =?us-ascii?Q?FQwV69okuZofBMSe9TEJDjF0eVEgamq6llY8TtRMK1H3VWV+Yxu+4JhcrGLK?=
 =?us-ascii?Q?D/wy9d3nlXySNtR0bnnMF2x6yiS+7dw3mOPZTtBVgRQxPMeG6YuKHr5nFaCX?=
 =?us-ascii?Q?Wb+asBxRMdxlbMLhVdCnD91bp98wvJEstaTlLkM5jAqqeN/XMvnuMfxpcBUT?=
 =?us-ascii?Q?ZGgpam1Q3HijRNDDGsf/vHRA8iagOwQ2Ea51QhVUhSQ89K5oy/9gtzB3crMa?=
 =?us-ascii?Q?mMyOAuvnsMtjcIOskxiDzVco9NJOaB9BmGsg9fy+obaLOR1FV9xYvuX7BRTF?=
 =?us-ascii?Q?mRut81vlTn0DX2lFkmzrKRIMXBp4DwOd6qjadsey8HKSbyikEQZrqUJNQZDD?=
 =?us-ascii?Q?TC5I0JPzK4Ru0kHdn+DX3+wyGTzNYFFqCYZRbRW7fi96xDbhJckzGwRa/Z0t?=
 =?us-ascii?Q?YvfZqr8jIOb9RkONX5Cz/hxj/0Xcuz4Yu7vVAn7ys7XAyzS30shkgX1G4+iu?=
 =?us-ascii?Q?a1Q5bL0+QQ=3D=3D?=
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e605d25-9eaa-40f3-cec0-08df514dab38
X-MS-Exchange-CrossTenant-AuthSource: BN0PR08MB6951.namprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:56:53.9832
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TBwSfQxkir3UtnX+jbcUwwfAoDFboJDzuOKj+XmLRQuDaRH1I3B67zP82lMZiGcFMhOrJsH+os0loWU+CB1G5ej1NDdoeL6XaxkbOIDBeMw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR08MB666962

AMD Family 17h Models 00h-0Fh processors are affected by erratum #1146,
"PCIe DPC RP PIO Error Reporting May Not Function Correctly". The RP PIO
SysError register in the DPC Extended Capability has inverted enable
bits, so its zero reset value enables System Error reporting of RP PIO
errors on every root port, and the processor may mishandle such a System
Error. No fix is planned. The documented workaround is to program bits
[18:0] of the register to 0x7_0707.

With the register at zero, a config read to a root port whose link is
down (e.g. after Link Disable or during an endpoint reset) completes
with an RP PIO error that is escalated even when all RP PIO errors are
masked. When that coincides with MMIO to an endpoint behind another root
port of the same PCIe controller, the system takes a data fabric sync
flood and resets. With the workaround, the same reads return all-ones
and are logged by AER as Advisory Non-Fatal errors.

Apply the workaround to affected root ports that implement the DPC RP
Extensions, at enumeration and on resume, since the DPC state saved
across suspend does not include this register.

Link: https://docs.amd.com/v/u/en-US/55449-PUB-1.21
Cc: stable@vger.kernel.org
Signed-off-by: Anthony Pighin <anthony.pighin@nokia.com>
---
 arch/x86/pci/fixup.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/x86/pci/fixup.c b/arch/x86/pci/fixup.c
index 795d81c7a4de..d8ea0e5292ae 100644
--- a/arch/x86/pci/fixup.c
+++ b/arch/x86/pci/fixup.c
@@ -1180,3 +1180,27 @@ static void quirk_tuxeo_rp_d3(struct pci_dev *pdev)
 }
 DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x1502, quirk_tuxeo_rp_d3);
 #endif /* CONFIG_SUSPEND */
+
+/*
+ * AMD erratum #1146 (Family 17h Models 00h-0Fh Revision Guide 55449). The
+ * DPC RP PIO SysError register has inverted enable bits, so its zero reset
+ * value escalates Root Port PIO errors to a System Error that the processor
+ * may mishandle. Write the documented value to disable the escalation.
+ */
+static void quirk_amd_dpc_rp_pio_syserror(struct pci_dev *dev)
+{
+	u16 dpc, val;
+
+	dpc = pci_find_ext_capability(dev, PCI_EXT_CAP_ID_DPC);
+	if (!dpc)
+		return;
+
+	pci_read_config_word(dev, dpc + PCI_EXP_DPC_CAP, &val);
+	if (!(val & PCI_EXP_DPC_CAP_RP_EXT))
+		return;
+
+	pci_write_config_dword(dev, dpc + PCI_EXP_DPC_RP_PIO_SYSERROR, 0x00070707);
+	pci_info(dev, "AMD erratum #1146: disable DPC RP PIO System Error escalation\n");
+}
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_AMD, 0x1453, quirk_amd_dpc_rp_pio_syserror);
+DECLARE_PCI_FIXUP_RESUME_EARLY(PCI_VENDOR_ID_AMD, 0x1453, quirk_amd_dpc_rp_pio_syserror);
-- 
2.43.0

