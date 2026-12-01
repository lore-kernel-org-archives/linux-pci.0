Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796098277;
	b=CZKhKBNlTNLr2BadkHdKP6CfYrKaM7VMLoAaVrP05x/9cY3VgWOmbH7QJdvYDc4z4WbG
	 g4Go3iu/raGczPwzQ/Am2k+A1etsu9RUQh2Iw28P7+PJMt6dW6pWwxVjqRGY/mI6qSQgz
	 PcX8bzXsPOrODY3UDXA+i6TpA5ZVFigrKPhZFdO0gw7hhJNOs/g+VXzuan85kEc8iq2Jm
	 xJ/Y2uc7LS7QEZvh2B9LJaBrKElA31nU7NoUkHLTkm+Q/FfHCDZVgqm5Tp8MnKx2rYOhn
	 af7/17yneZUYBdQLj5GQoMY9P3jy0SzdFauiBDcKQ5AE7YC6qtyCKqJKtU/hh+yk8ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098277;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=tH8UgPND6/MoQMYHsaT7RYYDioDl18NwPV5qSGdnk7I=;
	b=WZHFugevw5LyyTW2Am2mXIoOky5X6ZI6RpDkvoc8PW6RBIQjYNut9v9ZO5tSVe1R2K8t
	 pi9phqyLlp1COxCsDIC1YPNxrtY642NZa85IxuGU6raxCc2YIHvDxBH/xp1BeA92gQ26L
	 F2WGuNpPEl00nzE52tXRqE79Z0vGFBQ3km5bbFuQKehf8FJyc815vv1uw7f9gBPuBz7EH
	 dCeLhVzAvNbT6gojthDI5PmhtXWYxNdbXRwHqkIrKu8cNub1jAV2gQ3vz4yn4v3sL4oVF
	 jJRSUjFZbGYaWK5jN9pDFUoz7y9VwK7Vo64vDnggFqw+R00X7enl9rvxTRzb8jL40bQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nokia.com;
	spf=fail smtp.mailfrom=nokia.com;
	dkim=pass header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=G5ewFLMF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.2
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013002.outbound.protection.outlook.com [40.93.201.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE97C606A31A;
	Tue,  1 Dec 2026 04:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE97C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nokia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nokia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=G5ewFLMF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Iu2q06gCDTyUbUJR7J2sq/l2R5zKiXqL3UFccxFQzqg6hgo0kwdOJv7r2Crq3iHrBBsl3m6OKiHzjywk8p7aIWjtWMB2XuiJQv4XSw2R5nKPOug+B5CtWqMfufO3C8WDNFtpNb1fFGPcorisA+lp6p5TqG8tiWMPpSLM8f+d9uvkcOcj5FEWdaRys0OptbT6ummEMv0Mjguoqp1CdEFv7xHOrVDJfRRIoMe3UyrRFKyWYkNWMrM6+g9WYvmZJnWqMuyTk/axUkO9KePuLJuYi2PEcRxyNxVdGmHxgwzy9ZKy6lbu91GUPN8Fyszr8Lmb7E26dQE9WnGwGHioqVZPLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tH8UgPND6/MoQMYHsaT7RYYDioDl18NwPV5qSGdnk7I=;
 b=dm9vC6FSIkTiTJjyd2/+aukET5Q4YvBCjfiaeQwdxHAG+SAnSbQcgrjfAZT3aoE0JkzxVVAI96zsd7nr4YIr0LPjZ9hlhdRF7cmf3v3V9psq8yKhCn7Ydh99vYxb5R5I4ctGH2wDJzTABit0zS1qUEXkfksEn+vAFzNCyi9rq3rhBaS2dHxHHpAncCCztUN7OdW5LKZonwE6pfWKaeedm33/ZAT3VD2jj9+xGZs7V7aYTn5GTSFbRGPvfH9hXygjzl+BPl0oIil97wdaeOEok27CZbeeCdYpg0qo7u3A3dmOHMC0uPFMZFE5iPZmFkipPCXUt4MuP2yabqcXbXCaaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia.com; dmarc=pass action=none header.from=nokia.com;
 dkim=pass header.d=nokia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tH8UgPND6/MoQMYHsaT7RYYDioDl18NwPV5qSGdnk7I=;
 b=G5ewFLMFgTh9E/bmu2cG6G8vvsjHlgg3Z1Z7BU4qHVAU2oLbjgQcioF/Nc5/GgqMN5SaVM5ZyHkJBB+E+++vZElyvnGhGPtpIvc/H7CmWHq8UZXLHcuigkHaYlzSqdbvFRPb0ZR92Y7HvwIRRdTjT95QJLp6F13PTxgOK/f3s9BD76fAoSHHUH4QGxV1tTbkJCexxPMdlgSGxiwlsRgG/IyI9nS8qM3Qb+OmmVn5cWUdmrsPzwbJzOlaKnrB6qoNCyMaTKp35+5MceWXj2jyKxuUd2QB012EoikUPGpMC1Inb/0Sfirz/GbuUYSM02NABAFEPh7P540PC/VghJx1FQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nokia.com;
Received: from BN0PR08MB6951.namprd08.prod.outlook.com (2603:10b6:408:128::14)
 by DSM1PF5E0EC3B9E.namprd08.prod.outlook.com (2603:10b6:f:fc02::40f) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 04:11:12 +0000
Received: from BN0PR08MB6951.namprd08.prod.outlook.com
 ([fe80::4dd1:e1e:56b0:b178]) by BN0PR08MB6951.namprd08.prod.outlook.com
 ([fe80::4dd1:e1e:56b0:b178%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 04:11:12 +0000
From: Anthony Pighin <anthony.pighin@nokia.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Mario Limonciello <mario.limonciello@amd.com>,
	Yazen Ghannam <yazen.ghannam@amd.com>,
	stable@vger.kernel.org
Subject: [PATCH] PCI: Work around AMD erratum #1146 on Family 17h root ports
Date: Mon, 30 Nov 2026 23:11:09 -0500
Message-ID: <20261201041109.2656367-1-anthony.pighin@nokia.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH2PR16CA0016.namprd16.prod.outlook.com
 (2603:10b6:610:50::26) To BN0PR08MB6951.namprd08.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BN0PR08MB6951:EE_|DSM1PF5E0EC3B9E:EE_
X-MS-Office365-Filtering-Correlation-Id: fbb8ceb2-fb41-49f0-344e-08df4f612273
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|6133799003|18002099003|10067099003|56012099006|11063799006|260925021911599003|260925022911599003|260925021311599003|261022075727099003|261022113327099003|261026121527099003|261021121427099003|261009223027099003|261102124527099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	B9g6CAFM8RaTU1FuviQ6LaD8JW6FHIVQDFweXMTWtSlzh0mg2YFFXCxrF3vbFG63jwFc5r49kt3pTkX//H5x1XyvC7nZ2M43hXNZFVHJDwvm5yNp00blhkNgcm7IeduHlWeh6UlWxixcZlrocu2cgi9P3RGRaCledjEJAZczIQgVhZ4VKVIAnxQ5GCj+8V0Q/vfOn3xo09yTFEyGxvH/oy/VTqIglabt06jKTIxBDHSlguoHOjz8BfTVJzXv2PcB07Q8eKO92iuJVjHfE8M680hTtNKctMO6WdQId6znjFU89L0hs5lxWPSnsyGQNTvncQHLfO/UmrmsBuHAzXaie32MkPvf+bQovQYc/EU3p27p/pJh1ltDyfVDACOBfmJm42mqsdF3jZ7yuW8+MWkEUzC8ZuOb67pxMf9G2HLcPogo8gzzlfZpeUhrlbblbCQ6K6DWrHSPdZ8V9k7BAMTZaYEq9Si8rOtGVWhiKx58G5GN7GZY8Otb9k3CaswUpKsLdQSVHitALeat47t6hFnvXPLIYE05adfuNnSLmyxCQb93PzVJXDsCHgxF+D23/9lRQYxtCIySy1jRlQ72vo6eX4tFN0iBx917a6nfmf60ovhBou9qjfq8ulP+RMdFTXA5
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN0PR08MB6951.namprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(6133799003)(18002099003)(10067099003)(56012099006)(11063799006)(260925021911599003)(260925022911599003)(260925021311599003)(261022075727099003)(261022113327099003)(261026121527099003)(261021121427099003)(261009223027099003)(261102124527099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?CISWKWuDXzAcvQjg1eBwvt7BH3HWawzAZuVSGUeCjrcski0RTr1XZoUp6V3s?=
 =?us-ascii?Q?W42GaPRQ80aCVM5LbhNzi7o3Wrda8b+IHVkFuvREpdTGvVPiIIdGQiYTeiDg?=
 =?us-ascii?Q?9s3XtrEWIaHaHTvZPzK2WOizcSqKPQIOcTJdYksz4u8lFiOYVCJKi5c4eD6j?=
 =?us-ascii?Q?oaSGNMs79KDGvpujr+cxIHX8tBI60k5wgvwtUgIexH2JMg7gYo80uQZ50k4g?=
 =?us-ascii?Q?Cj02NrybUQ8YtAWexEYz2D4oAz0DRCrSFjMR1rwJ1gZllQh2NBrUH/edpoGF?=
 =?us-ascii?Q?6MCQqqJJoviSscwAg1s/qx1y308Oqew5IQw5kHt1uMQE5xzz79B+KlOpKoML?=
 =?us-ascii?Q?9JjwaL91tnfTZELHslhu+ROMSQbsxE/J87oar1K9EdkCRP+5+Qb+Yn2ZU3lN?=
 =?us-ascii?Q?LGhx1PHZ4YniM/Nax4bbSnllzXFfoTxaN/hLMcImeA8aDLd1EOcEccwbL6d8?=
 =?us-ascii?Q?fceFICPPV+aWj2ioCamIhsi0SLSiX5a0MwbdR+e1T9BLuP9zVji2wSg0Ikd1?=
 =?us-ascii?Q?9J7cv8cL6q0jzn2QzswrulIP3CgIMYzTW85NOmz8quycjWVCT88bABJlhkxO?=
 =?us-ascii?Q?VdpodlHLlQkS3XtBJyK2xi/rlWRPlur3by3V0i4Xr7EuuHFnf4XddB96gxYW?=
 =?us-ascii?Q?+P09lskNW6xQ9eMqmE8q0rbu+7UT3H5JEEdpP+loL+CjQywM7GSGl8Wf8os9?=
 =?us-ascii?Q?+y7g8lbpSoUgCI8AhJbC4rEYv0JWXPCniAYw0w/CHMoyk84IE4fSGF8ZL40p?=
 =?us-ascii?Q?jwKkqrkf69qfO8502//V/vcjeSGIttwFMAwrdd8xkAdT+Vf4TFWlsEdqv7Sz?=
 =?us-ascii?Q?U+pLJ1iSKiSEJGp1sYI6hj/PgwAfOi+b74K4byssmeyht6e1Nzdeq/fMiak9?=
 =?us-ascii?Q?Hdd/EraTta78FFO+AAPqlC+xFGjMwjy856UNhj+/p8HgzPdVEY3+kLIC0xiu?=
 =?us-ascii?Q?F3wsnXrCyAtReY9SgH6I/4deGq/frEPUmy5ay6fLQVBGQ3XRvklUQfN/80fX?=
 =?us-ascii?Q?VWWZxC/Q2aMeoKHj5y9QtYifFbAWleh0WD+1ZxxPYC4MfYSqJl/79QiWxX8s?=
 =?us-ascii?Q?MDU3KfEKI+171k/wgoBFs64TiwKdiN1tBo7I/6HHGnR/VBAwgrnCxXIq1kp5?=
 =?us-ascii?Q?vAnpVM32kzsq3JOvkUfwVVdvJnpU/lbsg/jxfhUwLt12DG1thRMgi/7pbsKQ?=
 =?us-ascii?Q?vA2ol7LJWjG1ESf6tkNn5l2CSB/12FJEgJiggTewFMfQMwvozL9IAeX+AuO0?=
 =?us-ascii?Q?VjdhVhAH1rg2Cu/uVxhuOG7rYw076gBosis2/JqkWkqdJ/PYx3TMhQPqN4a/?=
 =?us-ascii?Q?2ER/u6CMBXm8WkPZgFyRijHAkejfLEX+v/Ax1+lBKh1CgH1u567YXCqYBlL4?=
 =?us-ascii?Q?t62tzmSrX2LVjjwTM4as+g0ATJtfZUNI3f0HlGJG0uPE8Im3OIIn43YjRcuP?=
 =?us-ascii?Q?sNkHAulmOME6UCrDuv2RBonCcpa7QGKJhBOvWjxob7zBhl7vVhBdW2LeE3cU?=
 =?us-ascii?Q?dlzAXaYCy9itEV85BerO/rYzynT0HLblwVyMJ5YsGiOwfJg0AquhQ1phijSU?=
 =?us-ascii?Q?ZO2581oXvuULSA1+ZtpzRUSrlyuGFtrJTYhZ8+pnfU8KjxsU7euHYOoAYBJD?=
 =?us-ascii?Q?dW0pAU/J50s46zM2laRSdHYsUXuc77neTZpkxQTYssFeLtsi3EcpytRTrT+W?=
 =?us-ascii?Q?0FWr/PNPDmrFa2nmVuPncYKxa19HjfP+69f6cck4N1bywGtdBp3P4mR4oKnq?=
 =?us-ascii?Q?O1QuqwQb6w=3D=3D?=
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fbb8ceb2-fb41-49f0-344e-08df4f612273
X-MS-Exchange-CrossTenant-AuthSource: BN0PR08MB6951.namprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 04:11:12.0785
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bcLxpj8o7EX/x2PhZcmWbu+TrFRHEWyH396vKiwTRyKyE+0k6rhMKYkv9oxrOKMuxcyh8rx7nHD0pi/dVNp2NZ9LdSgoQWGmcJGysdQEBCc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSM1PF5E0EC3B9E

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

Apply the workaround to root ports that implement the DPC RP Extensions,
at enumeration and on resume, since the DPC state saved across suspend
does not include this register.

Link: https://docs.amd.com/v/u/en-US/55449-PUB-1.21
Cc: stable@vger.kernel.org
Signed-off-by: Anthony Pighin <anthony.pighin@nokia.com>
---
 drivers/pci/quirks.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index 7f1f47ea2ee4..9b7512776870 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -6550,6 +6550,30 @@ DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0xa73f, dpc_log_size);
 DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0xa76e, dpc_log_size);
 #endif
 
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
+
 /*
  * For a PCI device with multiple downstream devices, its driver may use
  * a flattened device tree to describe the downstream devices.
-- 
2.43.0

