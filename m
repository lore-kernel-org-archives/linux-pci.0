Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887804;
	b=mOPcfbf+0b4F/AkEY2Jf8jWWapz4mz+Ty8yN3UYWPmxT49s4VDd3K7EsI1IOOg3nV8iq
	 DfU1AcpkSbh0Z+WQuyFl829uVV8Zn4wZ/TdL2jI+cTvTow9IsR68TxVar8jc3zA1Ab6+C
	 0IZ9M6xdy41wSZe5VUOmo4O1wcIOsQDlRKeCKhLcWsP4k/zpW3pt9JbY3PGJ/tBOAb+Ax
	 5F7+Y8WCq/MIOhV9vcEuV9bQmFi8Apw+qGhFjTvkJpg7BkFqjQb2kzb3NHJu2uSnC4Ts3
	 To40YHsfqCMnP8HTc6NdKSBGcKAOZHhmADRNeq56fUt6eJobYgwDfB2KumS4GOlxpFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887804;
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
	bh=G5i3EPU3MaokLQOObyW3v9ppChPm05KTFotRM5TrRJQ=;
	b=4EUhLuINo71XaL+RFac/0wkTQ+SUmLJ0MeQM5hU1wytrNccd/wmbMJ3Q8EqChHptLNw7
	 xuBRUTpIOaO1qEOF2b54rCt6XDCC3IRK6b3Ru89u8SkJU607muyaMgI/7aUKyzmKA/vis
	 Ek/SGywYzukIGb0KLNq7ec7sHO8N+IXPs++HkczYcVYocZ7w2ynKMorGi1pa9dCVvOQHm
	 Yu1mSfiw8N5fO31vWcdGf/Ry61/5EJrXyIdKtEl08q4sZpocepSn6gAdt/Yfzd/IW6zPO
	 QAkDIhbjZMTFv9HkrG4i9bKCiIzghoa1qYT6fi7x34fHsUS1nPNXYF7sAgcTKTibfrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=FoV+da7P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.135
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11021135.outbound.protection.outlook.com [40.107.74.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D25606A32E;
	Thu, 10 Dec 2026 07:30:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52D25606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=FoV+da7P
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wAV2THBsxe5rAcAu5DEWjgVx1cczcMZR9X39zSP1x8RyValMD8InqwiHiOnknlYH/HQ1QjPcpAnd/NLZO6o0kAK1P88LwzhEeUPufOVwB6kv7RSP+Uk5OgGETK7FGVsi2A8qc878qAhRx8yk7KrzI0wRFPay1GSIa1k9M5xydzPMbEPAVJ3OlXdZhvxoEzzCk6OujkKXLGvH+s+xawRwZDQFUuNQejxXDk6f2QhLZ/JvaThMGY/rkiXq+/bgugVMqfQEojZpmvP4TBtHXIJ844qGuWeDMgDFzdhnCR2XulwrJ8dAL3vCIvwAmPI6SWQEucuLrYmrW7q0ipK5dMgEDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G5i3EPU3MaokLQOObyW3v9ppChPm05KTFotRM5TrRJQ=;
 b=v9nB7tihT8rDk0hhj76Hl+O1rM6UCLjeHwr+3zkulzsWL45dJLTJA5nGsyRwJWFFpgsgt+yJFlb3UjKkhzGsYWTFpPtEwOLTmXPXg6FGKq5XcK+lcUsGdFzC7DOgObQ/WLqPX+sFTj1Zys3c2OPTCbh0g7IOFJrTZ9KZtGSZwcVjeyqqzmcaUyIb9BlGo9Q4KZrhQOFk4O1mLoMmSqfIrJasbUmy5thkt1ZE7H8wXE3kiuso+t6KArB5Sdkwi4uOqRHS4Cix8/Grq5K5gQSBgGYczXcd75kW3TOQrW9mhqsV+9CC9AgE4uc0+9MPmjwPXrMO2x2p1NSEEgr0B5/TzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G5i3EPU3MaokLQOObyW3v9ppChPm05KTFotRM5TrRJQ=;
 b=FoV+da7PlU/jxE3f2uOBxfJnhC6JbOc5krptDn8xSPrLPDwcx+Swblw0NeCHxBHYbZgwCAOAAGtUBGnHuX4xPomgOQq4vUKzFKA+J1o6EVQscNyGkuXBV7YjSSzY+692HG1ceLKb5oD9SkBaTJwNKXNm1SAOhW86EyzzDUWeyw0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TYCP286MB2146.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:158::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 07:30:00 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 07:30:00 +0000
From: Koichiro Den <den@valinux.co.jp>
To: Manivannan Sadhasivam <mani@kernel.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	Shawn Lin <Shawn.lin@rock-chips.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>,
	Jingoo Han <jingoohan1@gmail.com>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Niklas Cassel <cassel@kernel.org>,
	Wilfred Mallawa <wilfred.mallawa@wdc.com>,
	Serge Semin <fancer.lancer@gmail.com>,
	linux-pci@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 02/17] PCI: dwc: Factor out the PORT_LINK_DEBUG1 link-up check
Date: Thu, 10 Dec 2026 16:29:36 +0900
Message-ID: <20261210072951.3662349-3-den@valinux.co.jp>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210072951.3662349-1-den@valinux.co.jp>
References: <20261210072951.3662349-1-den@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0051.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b5::14) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:325::11)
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
X-MS-TrafficTypeDiagnostic: TY7P286MB6866:EE_|TYCP286MB2146:EE_
X-MS-Office365-Filtering-Correlation-Id: 39cefd5d-6478-493d-6beb-08df568f65e3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|10070799003|1800799024|7416014|376014|23010399003|22082099003|18002099003|921020|261022075727099003|10067099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261021123027099003|261028144727099003|261102130727099003|261009223027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	7NAuF0TY9qutmi9Ysg2c8q3qrQ+JkOzw2YwC9+EUtYvy9C5XWlxdwiyWPIrDRffWrCDdM+CY2xtSxSPi4GXlDBZNiob+1ddu+0xi7gnsMJcaQmd6FSuZvHVmXB55AAIbVpsz4UAIxAdwRrlZyqfWq+K7YhjsrIneWmfh4F02XIqEbZD9Vpt3zQlLCWXvuuhbWtpCaYF6/tlvNTo+m870klR+lwQVPkrdwrWL1wOoxcvLPl5DLiVdXzwqfaOnrIdSy5fvoLrCGN1ag9tukB/l4DzM+PZghScZ8CV5XqkaIlJTA+OI877Y13FWVQqw9ut1KEuyLG09NuXCY8S11L8Oq9KAbVMjfcHrMMFALPQcrzr/LE83en62B/6JxBlb5lVfMS6K+Jb/ySm3zuJvKfb9UhnXcWSdKN9CiyZ+7rWe4Wk71RkDh0wLZU7bm7a2hV5svtJMwnb956RVyHfE8l3316sQw5d7Bw1x/2V9JENzp6afIn1ZoW8l77cypLihwJ7qxYr3XDaHyUn8ak9aVOECYVhH92nVO9YoHVF943YvYzsteP5L7gxDVK6MZqxtQCuxPRQhifx8Cinlead8/aQ9Y/uFup9ugNc//qfnhAwa59kBxmFGQumZrMpA40o81o6PfZEob9PyNyRToxBJb5+PTyP8Ei8oSkVId0OSrmLGriSi2tCxL8OKXzfkwgw1gN/pVH6TsRAndOjZ/3QaoXJLTA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(10070799003)(1800799024)(7416014)(376014)(23010399003)(22082099003)(18002099003)(921020)(261022075727099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261021123027099003)(261028144727099003)(261102130727099003)(261009223027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?N/XG/3/DygUQFtieTEL6KLSxcLDRmlWlUoWCzwVMzSQHSgP8qeXBql1evwPL?=
 =?us-ascii?Q?NdSjPzWrdHji4eUZIqB4U7F6kH+Y3l9E99xMFAUDEqiMTm6f/FNpamij8VQm?=
 =?us-ascii?Q?FDC9CRN5mIgE4akpaLyw9xMtnvvebsN8QR4sP/2evAB64FQNjk2H7RXnX6Y3?=
 =?us-ascii?Q?0EMKfTsGlq8+krTc32t3Xo3JAe/X17fPEiar3XH+5KgJ9s/8UwSrtreiIa7Z?=
 =?us-ascii?Q?Lf5feRk6fO0pchdrWs/+iQskcxrLMwCg4dDtL5jZ1GPVOg3mFnxRn/F2KjAD?=
 =?us-ascii?Q?g0leXovVkRxLvW2TPjUQvUOCpVkXBn9ejjqIRdMrwPyFiqoxjgWx9XC9OP0r?=
 =?us-ascii?Q?g0ktlal0omuiodg7usNrYQuSKh/LgPprodFsRRVJ9x81gtdn6ETAns5bwBoO?=
 =?us-ascii?Q?a7nQlFbcEu5WMU1zRRaCdTH5dOK0cqSEqXPXy6l5x9J7Bm8l+18O/iTBK88E?=
 =?us-ascii?Q?JU3X45SPNhWHn21XIv+cbF/hb7ATmwl4h2RC3hDVUY30YLcB/qja5Yzdn074?=
 =?us-ascii?Q?mgJK/Bdepv8dQLMqLX+yz9xIks6iyivrOMRKIk5P50ec6ZiYGkXXQRiYTfp9?=
 =?us-ascii?Q?PGxs+AZC/ze3f49lsUct3aARqWxViP6bZLXsi/veU34WU4aXtPw927dCPRYR?=
 =?us-ascii?Q?BOZjEzglLB1GchN0RNtP8kjfbXQBLmJ6D17bD0By1Lq3hDtHT0MliF558bqA?=
 =?us-ascii?Q?1+8A5v7JwrT1+QT/npo2AJA9GpJLg92OxDkHs4uuMMVjhQVvYF4k3bqFFOs4?=
 =?us-ascii?Q?CVWQjbN5m/F0AEiDfwuwo72MMfZuIPvdGNiWPf57y1SfKa8+9Nztk3LjsVo4?=
 =?us-ascii?Q?7TZrywWm7tUpPS6b2DCjic44FLxD8Lt37+KcKvNZbKfE+L27rAWdmrV6Zst7?=
 =?us-ascii?Q?pB9AG9aFKt8+VvKaImUqz56zkmR9Z1+m8oQIOJQVs++60NWG1WFGiMj7GoqF?=
 =?us-ascii?Q?MIGW3h96rUWN1I70Q4DCFAiwjyXstxziqXzzoBHA8pMrWSk9CFobDkIT9fzq?=
 =?us-ascii?Q?jg2NKOLaVbVLyEQPRZ3Odf8zeXdmmecLV9rkckxkh/Phrd8frAVZYH8/JdFW?=
 =?us-ascii?Q?lQzwJHuruuymRkW3thUFHp7L+kLUMeUIww7ifRSdHzyrSPaW+uXqL84KxUIU?=
 =?us-ascii?Q?GDJvuEN0vg05vVDZgPBtyf6tC/S5vPynsd3FdTNBBpCqV9DWy7Q7txVwTqq9?=
 =?us-ascii?Q?EZfm35aH0wisGYdFjJOU4C0NUvM6fB54+MvKgfY1Msgs/24XwCkT9DAOhRcm?=
 =?us-ascii?Q?Vqlu/qTEQQpyLRPmZ3LxkbSpxo2GPsCR6Wh419kilxZQOlUPEdi3Altulw5c?=
 =?us-ascii?Q?sBrds1XExcayWiKw9UPo6WD8+8rItU8EfYYj3QcwYQFZXui+5kKKAxvHnaRf?=
 =?us-ascii?Q?1TYuQiqjBUtiRMWlsZdHfcqIlw66hb6+6Bx+Tj/DE1jANiSWrKPaNH2f8Uyk?=
 =?us-ascii?Q?PCMIhvlorEWsrgUmh4p4nvufDjrTci6CRdZma9Eqr73kLSrlllOPt8b5az6j?=
 =?us-ascii?Q?fzQ2fEIXeBKnoboQBgI3TD7pSAcD8Ztua6bPnf/lDeLq+/KN2j1Ll2zcaxAq?=
 =?us-ascii?Q?OJeWUPaOo1KMn3Di5VqYZ8/byB5Fxopdk0OrAfWqKR+F4sj6wZcfR0iBuDLb?=
 =?us-ascii?Q?2/Jg0zV6YtuEhEIJu6vbuYzRTYXW6pum17TTdb8+UhYXz/G4iDDtBhxg0RvO?=
 =?us-ascii?Q?TSe6GmZun2K+Ybva16I/nYAy8GZwS4N0XzaZAZgOX2G5m78PMUDiEon8Z+IR?=
 =?us-ascii?Q?6O6dHsEtVVbAywk9QfnpA9TDofdPFY2WC3VQNASyq1rEyCBT8Yjv?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 39cefd5d-6478-493d-6beb-08df568f65e3
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:30:00.1507
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MbJos1suHVXOUJDsYWh8Bs2Bo3/Ha5G/zJwY2rOgojX6wyJRwJ1hpR3WktH7Ww80KDZsN9bSqt/3AFY+eomhqA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB2146

dw_pcie_link_up() reads PORT_LINK_DEBUG1 when the glue driver provides
no .link_up() callback. A callback that needs a platform-specific check
on top of that register would have to duplicate the register read.

Factor the check out into dw_pcie_link_up_debug_check() and export it
for modular glue drivers. pcie-rcar-gen4 will be the first user: its APP
link-up events remain latched after the link goes down, so it has to
combine them with the live PORT_LINK_DEBUG1 state.

No functional change.

Suggested-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Reviewed-by: Shawn Lin <Shawn.lin@rock-chips.com>
Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Signed-off-by: Koichiro Den <den@valinux.co.jp>
---
Changes in v7:
  - None.

 drivers/pci/controller/dwc/pcie-designware.c | 15 +++++++++++----
 drivers/pci/controller/dwc/pcie-designware.h |  1 +
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/controller/dwc/pcie-designware.c b/drivers/pci/controller/dwc/pcie-designware.c
index 44f8125b9251..19c173c490a0 100644
--- a/drivers/pci/controller/dwc/pcie-designware.c
+++ b/drivers/pci/controller/dwc/pcie-designware.c
@@ -819,17 +819,24 @@ int dw_pcie_wait_for_link(struct dw_pcie *pci)
 }
 EXPORT_SYMBOL_GPL(dw_pcie_wait_for_link);
 
-bool dw_pcie_link_up(struct dw_pcie *pci)
+/* Link state from PORT_LINK_DEBUG1: up and not in training */
+bool dw_pcie_link_up_debug_check(struct dw_pcie *pci)
 {
 	u32 val;
 
-	if (pci->ops && pci->ops->link_up)
-		return pci->ops->link_up(pci);
-
 	val = dw_pcie_readl_dbi(pci, PORT_LINK_DEBUG1);
 	return ((val & PORT_LINK_DEBUG1_LINK_UP) &&
 		(!(val & PORT_LINK_DEBUG1_LINK_IN_TRAINING)));
 }
+EXPORT_SYMBOL_GPL(dw_pcie_link_up_debug_check);
+
+bool dw_pcie_link_up(struct dw_pcie *pci)
+{
+	if (pci->ops && pci->ops->link_up)
+		return pci->ops->link_up(pci);
+
+	return dw_pcie_link_up_debug_check(pci);
+}
 EXPORT_SYMBOL_GPL(dw_pcie_link_up);
 
 void dw_pcie_upconfig_setup(struct dw_pcie *pci)
diff --git a/drivers/pci/controller/dwc/pcie-designware.h b/drivers/pci/controller/dwc/pcie-designware.h
index 677e5423c5e4..82e1eda771dd 100644
--- a/drivers/pci/controller/dwc/pcie-designware.h
+++ b/drivers/pci/controller/dwc/pcie-designware.h
@@ -623,6 +623,7 @@ int dw_pcie_write(void __iomem *addr, int size, u32 val);
 u32 dw_pcie_read_dbi(struct dw_pcie *pci, u32 reg, size_t size);
 void dw_pcie_write_dbi(struct dw_pcie *pci, u32 reg, size_t size, u32 val);
 void dw_pcie_write_dbi2(struct dw_pcie *pci, u32 reg, size_t size, u32 val);
+bool dw_pcie_link_up_debug_check(struct dw_pcie *pci);
 bool dw_pcie_link_up(struct dw_pcie *pci);
 void dw_pcie_upconfig_setup(struct dw_pcie *pci);
 int dw_pcie_wait_for_link(struct dw_pcie *pci);
-- 
2.54.0

