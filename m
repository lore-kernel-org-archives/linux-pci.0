Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887804;
	b=xoKk8ENQwtMb5tJViRaMq7deKcxpMupfJYxi+p1BsIjCDK+xaOYW5cQKngxE19DkgcYl
	 M+bDizo8dUjQT6UIdS5tsIYMz3lSqTPlI/5wUcCYYh1tu/DXZiTksIpS/6dZHVvfcJsNn
	 cgHWPqwlSeACy3F/ocnJJSy/xPQCMk1UJGcbGexTck91Rm7BaWmrTrUy9+82fDr1iXe6r
	 XZqBdpSlxvDZHreQhqXmkVCB0OS9ukhu2hryfCSY/IIk0ac9IqS/YlZUBG4qnxxpo21Kb
	 7ZexvsoxbBh/Nq+aHpv7vj747+EQ5AImNkK4E43Ufn5HJafuk2HxnRf6bPvB1rOL84w==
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
	bh=iELmLTb2VNfnpRORZv+x7h08DI3zMzNecSenUheP1rw=;
	b=c2mCbNgOggch8eDiTBEaMWq5Xb2grBo1Il3kga06xlRECBXmGQnmDkiIgYvQ9orvXa0i
	 E4hvJAdjJgU1sJWSn1FbVoU5y6Di2LYQLpaQDC6e5Ey+hXpVSvx9pnXYN70n3+Qk6rhN/
	 f3X+YPeVJk5SC/CVjLAah+ZJohW1xiER7uggZll7nSnbzmGhpJ7MtXS7/QQoQSlkLylP1
	 kpSlkmQGzsSWNqKjbSGpKy4yS6FT+xmZhiui5wGXhr3uUKBOVdtWveR8Vgpjp3LUga8Y7
	 4Bwd/KwRZbYYdqegsmwknr7Qs3iUr7Z9CzMAZSm7Mr/RFqFB2r1TFZ60R5tu30gIrnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=gzV2mmQU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.135
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11021135.outbound.protection.outlook.com [40.107.74.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A18EA606A325;
	Thu, 10 Dec 2026 07:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A18EA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=gzV2mmQU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ILFLmXo/uFJ7lBcvOGBD7PL/fF5EQAz0N1KhW75MhQ80vMItxbVMpcnMehV6A8cfV29uTBeSrKi7ZRJlI7GEqHjX6PInPBz28VaPJYqzN8kPWV8VY2ce3b92XayptvDEHwOn8p4yKCbk2EvynmTztCJyXIeHwrhebPeWp9FdhMD38HPb27E1SNHcO2sJ8z0oojdh3RB+mywCvbIVrYmR4ENExAHx1WMLoN8e1DBSYlZU5FkM0ACqkLYuE67ElvE7RpazvBlc7xcgfkdV8N/s6LykoSsmZj+b4HuxZG25Efz25ieXq3ur8sE7YFMzOglIt1ZI5s8ES1d7RjOzzinDYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iELmLTb2VNfnpRORZv+x7h08DI3zMzNecSenUheP1rw=;
 b=uVz0nMJyZxIvfwEB9t9PNtEt6oJVlks3cU3RLFxVWgG5wMubJD6srJXmME5nQ3Pytb/PDr/GxPRwWzEtdF1unjq3JHxaEG69h7vm0GavtUyDmiSSSM72pqlo6svNtTyp+IpsaalIPYn4mfe3x4kHqKwOSqhco0TefS9NUO086honY3tqE2ikZ6+1H8mSgidDSHktdL59qUqVn0fx3mi4/u/EKmoIN461Ucvzoe3KWlfzuSOywWUMKGEeCPWouFKQUG/A86vnSP+ui1YCTB8lhqO27a/6VvBoG3UXD6lGU8QsNbvTpieppiMxxAv5iFfzI2UNMTpwTFI7KrF2RgTG7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iELmLTb2VNfnpRORZv+x7h08DI3zMzNecSenUheP1rw=;
 b=gzV2mmQU+m2na9PUyDJpsSu6ZZc5c1WvMcgAlBxaucSZGXPvikCEyY/Z4DY6VwVagvoGhKBOxvH1sfbNZ/KBGodt6RhqCvUFJmVKKAqZnPSc3C7NGxP35se0lER11mT1+8ogRbbSMmTkSjKyWQmCBqHFv+Q6BpJa5jhB1haorGw=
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
 07:29:59 +0000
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
Subject: [PATCH v7 01/17] PCI: dwc: Add Renesas to the RAS DES VSEC list
Date: Thu, 10 Dec 2026 16:29:35 +0900
Message-ID: <20261210072951.3662349-2-den@valinux.co.jp>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210072951.3662349-1-den@valinux.co.jp>
References: <20261210072951.3662349-1-den@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCPR01CA0185.jpnprd01.prod.outlook.com
 (2603:1096:400:2b0::11) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: ffa8437b-bbff-4cff-d3ed-08df568f6522
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|10070799003|1800799024|7416014|376014|23010399003|22082099003|18002099003|921020|10067099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261009223027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	BmlTUIpOazq79yyDH9U8kJJe7D8OTk1gC0H7jYFj24nVueeRD3kMez+RcjBwgb1CHf4Wd3K/ll5eZY4wb5aM6jG2u08x8r4JAmzyNfXN3Crx8YxV9r1lSqQOSlGT2+ODQHjDQ4aFS+Cikwh6esllgSrPWTjmbhV/N4tLVIIdhHAMc45jeGlkhyZ9ZU28WQaKRvdlJDQ4SMUR9irX9b/tD8Cqb7FdaI4nuwShOZ14Z88qcxaeCL9/NyiHgpeyP6SQF1fbooAjiGoXfg8DBW/mwelVv9xqyej3f2bl4GVVa1cUcDaVLmGVuVsbQLj/Lhl8O03H3ADrPGRl4BOZH7ueFS5xnIbhQqGp+IE1oh9DsVu0SoIXH5vwj48/Fr6LZjBK4Q06nYarNHn0Ui/EJc/H2u7/qlj2sKoL905ZR7yPA5jp93hJvjkidYCoEd5flm1gUvrIrWiC1ecpDgi/U5pxFcxzwq9i6dJTGeZJjdgvbk1SpDd+0RS5DJ+Sa0gcmuYgG+EPCpkRmi6bRJvYcm/S3PRhD1kBGoL3XnGRoLMfkYEPaIGrrVQjPDDKv9LNtVQYrlC6SuvNDvDkMbwo5eXRGdr2tGleLcTGxIRwAI4969ZuL8YYHB7qgoF4G4y/wbwE44al6Il61UhHizcoWu9xoJXXqLA3Jy00t9R9KRLPV4pzQySuUpPGb9fPjo9T+sg4ZNpGF9BatXEfJZoceCpcHw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(10070799003)(1800799024)(7416014)(376014)(23010399003)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261009223027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ooHsZbsJ+J6VD4s6AdLsTK4HVXc3WVSzkZYtENnSRsrTT9xvqfCkarWh5nhm?=
 =?us-ascii?Q?Bn72Zd8TaqB0s2RSWIg9HSnG2QgqSh1Os6tqPheSdGAVGYXK6ZKRwzv9bi7N?=
 =?us-ascii?Q?3hVhYWcKkF3lw+eoF4VWOaLKniGOvkN4XCv6C4wuaKKWJkbZ4XmRyTodJHq6?=
 =?us-ascii?Q?IfvnaDr4ZK9yyu9ltjJQZkZiNB2E/XTVPg8yut2kqLNCa+tvxPlk50mRViD8?=
 =?us-ascii?Q?OencfGecWH7uSVJs6Hmri1W5JbSS+PsynckPvDjW9Fd44s1riNX8w2HAn2NL?=
 =?us-ascii?Q?HKeq+lRnZ9gpRgasA3D16+5DphCFvbNeGAjHVxABXxGJBMEu/3PM+RKFgOYE?=
 =?us-ascii?Q?AyWbWj+XEeiOKEYHfA6nEfY7ZijFIpBOZ8WYIwcPUXxyUWnK1+mKs6iPMHhT?=
 =?us-ascii?Q?015WN0qBxwD7mKAnFOChrnrs4OEqjKB0XThHXc9G/p74N+QlIEuekwdegfMj?=
 =?us-ascii?Q?xmY7XCBpvMQQIPOgC0JP7cuF+VdW59koZY9SO5pSNIqlZEIxGc7RdY/Y8k7/?=
 =?us-ascii?Q?UTaHv6aBPSh8PpLVu+4xSS8AwYOEAywNM/XyqRZGQsfzRliSr5qy+IEZ1WSo?=
 =?us-ascii?Q?RZwHBrrX4sFiNw+JTuNEvT4w+cbl+dyPEOVATvNoDja78x0pk2FQjo8jSObk?=
 =?us-ascii?Q?cgjDQqQF9NMuJf1ibqqhRdcVYLfcYoWpLCTHg0/5tZjszvRYpH666zpqhcBL?=
 =?us-ascii?Q?kD7LIKQWBWbi3pol40X1Rr01l5N2rr4c1xflzXvh4Ep1Uqky66rKDnoINdqg?=
 =?us-ascii?Q?nh+8keWYO0i1UwwfhkQSEF4b5L6TmPRLj7BL23RoRoRTqz70sXMOU2XuPiQ7?=
 =?us-ascii?Q?uSss7A6GGsU1fAI5BwgizSFTPe0oOksE3rfQBOKOc5zDJFJNOTj1UBEy5OOm?=
 =?us-ascii?Q?+L2J9FBlVPhUd3d4DIL1a5onaQy4GOPS08SAysACRSRwCF6gGS+ikHkp4NPI?=
 =?us-ascii?Q?jRBTwk1PHMpaOv+Ubj0zhsRyCE3dOP9gGi5jewDnRkErcTGqRVZVy39mCKa0?=
 =?us-ascii?Q?j9Adryg6KxLisNY4SuIeE8g8MeeCd3JwdSgaVFiR7oeGj8HJKPUlYb0xEihl?=
 =?us-ascii?Q?EVIWZnRjIOyAJi8VfCE9ZFAv1AFLbJZ727aPGvs9EYkSYMm7tP9rtyg6kc29?=
 =?us-ascii?Q?TSvZT8mz1OEnz6ri6J+v0HA5Ies1ykPHaOT2Hr5fIvurfx45WCV8IUTFYeEX?=
 =?us-ascii?Q?Akzoq2VQBx5lypYxI4Mmw7Fn/MFx0MrobbS3951hOWVd2unpgBJaVPJBEqUV?=
 =?us-ascii?Q?QOPnWHnuKX3XCkKl7ihXIKaAsd4SBSBp9HoMaCwOmk0e9841lRPajkPMoXxq?=
 =?us-ascii?Q?eyocK14ToLi3p/4RrpyDLOAg89VIGm1MlwGopLXwwBsTDpGgG3wVGFdZnTXi?=
 =?us-ascii?Q?OBhigCWwuUfHor4YVMoKXUrxv2xCXV0H690/vz/+QvQB0RbPcCSqdiKE5Nnq?=
 =?us-ascii?Q?yER6skUucme34qSTQGe3Ybe34fIwAD2DRTq/VoWZ9RI1U2RKmwPaaVxbSOi8?=
 =?us-ascii?Q?weYo+JOmFzt/FpFolre9HdcVLbMDZoVTmbi0GW/Hy9lUmR9EX6y9PEcJDmrK?=
 =?us-ascii?Q?i16EQax/LutlqYe45cA7KCF/uKW84ytvTl3CbUNkmDditOSV3ufo9gvLpjjc?=
 =?us-ascii?Q?fU+NR6TmEKotLVwpkofbj2AIHY4KxjEHSrqbTV3DRp9KpkSslSI0J/zF9Adf?=
 =?us-ascii?Q?Gq0FmzQlwxX9RV5KPXmwDNVtR7V9bDnm0cmsrZJs4ww43r/FM3552X86afmf?=
 =?us-ascii?Q?nj2kHDdOsOBi0mBNqphCGjXOnqROdHuqZuFgEVUZ+Zai4xKITgIN?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: ffa8437b-bbff-4cff-d3ed-08df568f6522
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:29:58.9342
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +uy0h+KrXkdCwAVQxMP3CTvaObxJJoIcRTXTcK5thXtxCvwIsBKCbqt7pvKZO7VaUhh/xJzNKLO1T+Bt+IPFuw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB2146

The Root Port on R-Car Gen4 SoCs (DWC 5.20a) carries the RAS DES capability
with the stock DesignWare VSEC ID (0x02, rev 4), but vendor ID 0x1912 is
not in dwc_pcie_rasdes_vsec_ids[]. Add Renesas to the list.

Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Signed-off-by: Koichiro Den <den@valinux.co.jp>
---
Changes in v7:
  - None.

 include/linux/pcie-dwc.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/linux/pcie-dwc.h b/include/linux/pcie-dwc.h
index 097e806c714c..e5693895dbd5 100644
--- a/include/linux/pcie-dwc.h
+++ b/include/linux/pcie-dwc.h
@@ -38,6 +38,8 @@ static const struct dwc_pcie_vsec_id dwc_pcie_rasdes_vsec_ids[] = {
 	  .vsec_id = 0x02, .vsec_rev = 0x4 },
 	{ .vendor_id = PCI_VENDOR_ID_LECARC,
 	  .vsec_id = 0x02, .vsec_rev = 0x4 },
+	{ .vendor_id = PCI_VENDOR_ID_RENESAS,
+	  .vsec_id = 0x02, .vsec_rev = 0x4 },
 	{}
 };
 
-- 
2.54.0

