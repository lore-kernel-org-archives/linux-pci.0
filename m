Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797910242;
	b=pBbAQXs5V8sb59zhPYlPrmh0qqw1dCEnjEHw++PyIcnfPtJYYcEHVsvIqy2oemhJEVM6
	 Rv0+5XoF0O/x2lcsbayZ7Arm687e4UvcVRtIiNHb6bykiVdvw4hhdip+qa8cloTcmObDi
	 1xaMSRknm4l6C0ENXV1unzB9Q6nixx3jEurAgxRcCpBwyWlUxmHpHyU6dFJw+UpKIGfwh
	 LCHgNA2wF/yz9xzhUVsKJrjAP7k0mL/wSVAG2SM3iWqDzscwZF1wi/Gn0izZdlDUrLN6F
	 nwjTT+3Z/f74T5PcTRNhOGcz7uhMfolHnwylFzmBo3C1m6FYFhRnLyowpwA5kE/abOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910242;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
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
	bh=qUyxi7PqwYONnJxXXZ/w5bAo1OMGdIc88CvRHnk07HA=;
	b=agDZZ+G0zXd3AmIPU8YjCs22FY4hnGhxUldii5TOlVwz+aiE4b0jrZ717smdCzhdxXJ1
	 9yUOQRrBOG1FecklfGVdyuq6RU4xMeqhElwH1J2vlBqxIXcCEdA4Oso43ONqGW+3b+xce
	 ir5+89Q4nPrhHzvNIMlMaN0ZqpO1GQ7hqf7bpFpezFPiKtp8kdTtU8Yc900ESuNnsXYqa
	 2o9z5mvUNsbrNn5iUfAXSo1W1FNVhEPU/HmNZODLotsw4ptVAQ4GIPnWgppf8ZcCNYCfv
	 VU2XGuZPWKvhJOEzkiqkIzvjB028+cW5TLnrAW863kPop8QAEDFQJR0Xs6p2Zrg1dhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=woPPhFPc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.59
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010059.outbound.protection.outlook.com [52.101.84.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE473606A333
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 03:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE473606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=woPPhFPc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LdzmpTeQ52bUU1pL0inSvCTa1pO6NRGLAfnkd0VLn+XI+gjlGX+Ki6ykSeMuuHFMM4B+zvMXXxUinxWoJdlGJGtS+GJxEM2BnukdwBZIUPdZzLlUxFPgLKPl9AouM2Mqg6+1BZSXY+BpkkdODAVFylWc3v3+a6eqbwm+7KerGYrcb/qSa84zKw4pBBZbM5tTVyeSbOytJx4QF5a7bSKxBWgh6VAr46+7bhq+ApwvrhkapFok090fdoZEKQ0P0j+KAwG6SKh1s48LGcRVKGRMg5i12CO2kq/EKX2WYrqyvYbHNqlt4vpdQ+Y2ppKSZPO4nRbsy9DIaTHdwCiAqGy4nA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qUyxi7PqwYONnJxXXZ/w5bAo1OMGdIc88CvRHnk07HA=;
 b=U2ma9jxYkGpp/4lICOn+9F5zwPI7Vp/ZFiENg8tlSkMIj0hNPwrZ2KsVt5rad6CAMHStjZTjmAAOrP6zE9YzGmSQg/S888IsBZrlxxoVYMc828S0k/nRj0hQjENNyGReEU1yaNCdpsHVJoY920qsRYbjzSvFzHYiIWzoozH1bGhCN4iQRtdaQ/gpbZhArq62gI7Z5Cw4ZfXR5g/JPbt2aVDG1pp2EHUF/En2/ORLCWAJZN1rYAdjw26T9zvL3T4nS6S+l8kd+/XaoNJiuA/rz+MIj2x33tm+itLe8dkDRolCtO3Apt+6uS8KWmHRnwJaItC8XJuQFBAcrEcDgm5+8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qUyxi7PqwYONnJxXXZ/w5bAo1OMGdIc88CvRHnk07HA=;
 b=woPPhFPcWxuO6xpB6kugb8ma2fcTjrEmv98MmH992UCFoWyd6uGP3LkL9M3RH8f9nhxpH4J6VAaHaS6DQ+dD/kkqovuWHrg2dqjTxjqM/E8JcODZgAr9GLjLcAwPa15mg5i8DqjDLOl2DmN0FO2td7YViXa2KpaQpgfBsutZ5oXKqJAf33MW3K9lkgsgN+55JilM6PRrmJBxhIeGM9J0pzT3tY3GsbMtM+vrLfzFHDBBFWSaU04gLULBuaAeTP2JHWVhDDkHcs4CFOiGvpsFlgAKj6GyFdiHPeE/wq1KU9YkIaxMCvXhxheH1L8hrpk0o7GWMEP8sHuuSbaz0H01uA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com (2603:10a6:800:296::7)
 by DBBPR04MB7563.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 03:30:39 +0000
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be]) by VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 03:30:38 +0000
From: "Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>
Date: Tue, 22 Dec 2026 11:33:07 +0800
Subject: [PATCH 2/2] PCI: Resume ports with dedicated WAKE# IRQs before
 system sleep
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-pci_wake-v1-2-1079aef6697d@nxp.com>
References: <20261222-pci_wake-v1-0-1079aef6697d@nxp.com>
In-Reply-To: <20261222-pci_wake-v1-0-1079aef6697d@nxp.com>
To: Bjorn Helgaas <bhelgaas@google.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
 Linus Walleij <linusw@kernel.org>
Cc: linux-pci@vger.kernel.org, imx@lists.linux.dev, frank.li@nxp.com, 
 hongxing.zhu@nxp.com, Sherry Sun <sherry.sun@nxp.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797910406; l=2378;
 i=sherry.sun@nxp.com; s=20260723; h=from:subject:message-id;
 bh=dwfHYbP6xUjnLuMBFkw+qOxyIcUgOSsrJ8/YriY0zVk=;
 b=5ZNxBe0/bjEAJbDPOtP3rp0lmL1cfSmyL8aAxXLGX7jT8numMw6Zwx1w1ByUX0OpP0b9IzhAE
 is/tBOGEyhzAakvn2rrn0xaPMY2hWKJLrh/X4/GsqIiLjlO4nS+YIZ4
X-Developer-Key: i=sherry.sun@nxp.com; a=ed25519;
 pk=YnYnIFJ2l+5v951x9shBVfHhminNi+3LTfFa3PxSdnI=
X-ClientProxiedBy: SG2PR02CA0150.apcprd02.prod.outlook.com
 (2603:1096:4:c9::25) To VI2PR04MB11276.eurprd04.prod.outlook.com
 (2603:10a6:800:296::7)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI2PR04MB11276:EE_|DBBPR04MB7563:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5bfa2479-24a5-44e2-85df-5df139a4f2ae
request-id: 93c64ed5-5712-4287-3ad9-08df5fdbf2c7
X-MS-Office365-Filtering-Correlation-Id: 93c64ed5-5712-4287-3ad9-08df5fdbf2c7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|19092799006|376014|22082099003|18002099003|10067099003|261009223027099003|261022105027099003|261102123227099003|261026140227099003|261021123027099003|261022075727099003|261026121527099003|261028144727099003|261102130727099003|261021121427099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	a5DpVeYI/EsYWWGH0kAmOCJ98pdl4x+n4pJ/f/fl/9cEP3b9jAR2eFhM85GMW8DJWDaMjY9+0CAE6C7252Qu58/xbw0vSOjtEtUyhPDBzJTHc/SXh/9p5WCEc208OQhWDoQi0vCt3Zi6BTFJ8Iby1CqpFy4mwWp6oBIEwKaJgSX0Itq9hzyO4aXBq/OfcZUys2vEBvegzvcP8SpDvymTpLK3p1ZEeBBrOFJwUcSHRL+YhDLvE6d+pGGrod1hpBWAl2/XkdF4+cDyQluelmbLH3RXovSD5xVWEJ8q6BbFvAF1OFmo6/7wlEn5stiGYlJHKtfuKspHk8yfP5Ak025WXkiRTDTiuzvevd8eJetUeRfDUEpH7/gbSLxsv2Lm5mkOpCjjZygk9wrtT5lRqxQkdU4CFCszTaXMzHTB9/JPfbm50hTOgST9JP3Agnvkwyq48Nu12hgPvmjuyD/NhqWuLLIRpW2KZILlIMubz21SegjYIyLcvYRqNHrOSR+PT+EZeGxNdr9jGVTNykPVpoZ299eLr4/pNtQJAFXXQHkVh+hPJCyNcuHWjsZn04GcImH3IaP8QDGLi8JYijY7DR7Vu3XlV8JCLnenc1V6qbd7JYpzqlsL3e5nM68dQR84QTfXZFTxYlrIEJu83VPNFn6cCtrmU8Qi1mZZ1Sn/+dWwdgI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(19092799006)(376014)(22082099003)(18002099003)(10067099003)(261009223027099003)(261022105027099003)(261102123227099003)(261026140227099003)(261021123027099003)(261022075727099003)(261026121527099003)(261028144727099003)(261102130727099003)(261021121427099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cjZpSCs1SW1iMkF1c0Y5WjZWZ3ZGTVZwcUhpM3prcWxQMVVBQ1NHNEJCZHhl?=
 =?utf-8?B?enJXV1hvUFlnYU9qYzdKZ2hhenIvKzBtR3JjRkJDckNSSmM4akhhYXozM3N4?=
 =?utf-8?B?WVNhTVQ0WmZvTXJ2YzN0UlJzb1hIM0xGenhvVm5nK3JSdXVTeGhuZnJaeVpO?=
 =?utf-8?B?NVliVE9ydmVCdnVybzdPaXlQbDlmMzJJUEU1Y3BrT0N4aU1IWmNZWk5FOTR5?=
 =?utf-8?B?c1BmdVNhMDh6UUQyK0wvUnA0MHdVOEJnWjUrdkFvR2JiRFRhNWQrcHpvT3Q3?=
 =?utf-8?B?UDEzeXpHQ2ZUQXFQLzFFNUhsVnZKaVVZRWNsNE9WRWwxTzhjWkZad2RpRUN6?=
 =?utf-8?B?Z1R4d1N6elRxYjVRUmV5T1p3RS8zdHlpdUFLN01SR1liUlhQVXc4djUyVk1v?=
 =?utf-8?B?cy9WZk8xNWFhTXB1WWZBSXQ5Uzd1Sitoc25XTmtPalIvbmlPUzAyVVp6bGZy?=
 =?utf-8?B?TkxjcUhhWmpodjZxUVZNdFF2WUxqekphVW80OU5SVitmODcxUnluRHdBZTRI?=
 =?utf-8?B?d3NZY21IY2xiOEs0d0lIb1ZaMS96MTJlR3NjMHR6cVIzdWdFQmh1Nlh4L09Q?=
 =?utf-8?B?S0ZHeGM2RGhjQkwwSUJFS1hiSS80RUVtK1dLVFdFV0hCWGRWNHYwaE9CWkJj?=
 =?utf-8?B?N0Z0cnBDSFlDUUx3S3MwcnhwcWRqMVJZUXcwekNlcjd6Nk95V1YrU240N1J5?=
 =?utf-8?B?RDM2RmdDTCtTRGdKRUlOQkdzdkZOSVZPYVFVY2xtaTVKRWFWMVJyckNOQnp3?=
 =?utf-8?B?aHh6UlBuSWJzejM4VGRxNFRaSWxnclZ0OHA4bkkwVEFCak84N0h6WjltRGY1?=
 =?utf-8?B?eEhBbVRkeFhrOXZBZTRlcmlMb004b1luU2p3cjlMSHNyUThQZ1JEY2VvRVpy?=
 =?utf-8?B?MElrb2VxZFh5LzJtR1hXV0s5dHhsNmQrZTg5THQxMEFSQzZoLzZTUjRMVTdM?=
 =?utf-8?B?a3dKZ2pucmNQMi9hMVlUclBuY0h5RjQ2ekxENk9CUVlWS3RIQzlyb0t6d1d2?=
 =?utf-8?B?bTFBL3l0eVQ5dnFDNmNzTXlRV1AyVUU5RCsrN0g2RXROMW1jMy96dHdGbkxG?=
 =?utf-8?B?dllWSEJiRXpwQU5sbWJkaEs3dDFRZ0VrMXhIbVVXOHU5eVUrL21GcTJSOExk?=
 =?utf-8?B?Q2J6K01hMDI2cmxtSE1wa1RvYS9wNy9GMTZ3SnRLeEVONzZ3M2d0VXkxOGFW?=
 =?utf-8?B?VkdycXV6TzRjTGFRR3V1K3BNUVFqTE95cmxKN0swdUVZbG5Nc0xFRDJGSkxz?=
 =?utf-8?B?QWY4L3BTNVhITEIvcUpZWXBSQXJpcHpmMDRoUm1yYS9MOEZlT08yYVZUNXBN?=
 =?utf-8?B?WWFRZmlsSmMxZjQvZkhNdDdxTUlEdGM4RGliclJVYko1ZzlCSWFXVndmUEZu?=
 =?utf-8?B?N1BIazk3KzBQbXloQTNsRFp0SFU5bTl3dUpucFBINkhxZTR1blBlUHNHWnZ2?=
 =?utf-8?B?T2EvRktqYWs1eDVWSWdnUTVtaVh1ZzcrMkxPRjdUZ1hBckwyVG81SG1UQ0x0?=
 =?utf-8?B?MFhvMVA0aENKdFUxbWE2eG9IS3ExcVdnWVVPWDNrUnZ5UFU5NFE3TS92dDlq?=
 =?utf-8?B?a0NQUDV2WDNLc1ByM0hoa0dtY29hNFZzL0NyVkhabXRremQ1b292ZS8vTVBE?=
 =?utf-8?B?aVpOeFMyRDJuUkUxblhUcU9sQ1RuOFl2MGJnc0xmdEF4dTQ4YXR6N0Y5dFlu?=
 =?utf-8?B?N1N2Q05Wd2NaRFNqVTkrTXhKK0FZMWlGREU1TTJEYWczeUF2N2RHa1YyeE9O?=
 =?utf-8?B?UzFkOWc3dittNW51eGlrMDhocjJkaUR3S3VVd2xoaDY2S0hidytvbnRMY2cr?=
 =?utf-8?B?Q0wwbVJvWWlsK3BnOXNoUjdRUEdva3Y3QkNxYUlsb2pOQXBrRmdyNDhWS3pO?=
 =?utf-8?B?UUduTHZlb2p0U2JwL3dPUUVUVUZxR1RVaHRNOWp3S2dPY0lYYmoyZHRXUVV2?=
 =?utf-8?B?cm9tdG41aGwwUHA4VmZTN0hGbTNMVEs2aFJPdUlkOVdHQUU2NVlyTGZpS2FC?=
 =?utf-8?B?Mi91U3k4bnFnWVFtOHI3VTU4WGQyU2tVMkNia3FUMFBTdnhDL0dWV1Frazgy?=
 =?utf-8?B?dVRwUUNudWczZjZSTzRsOVdYdFZpUVl1Tm1tNnhsVnVrZGljTklqeXZ0Qjcz?=
 =?utf-8?B?Vk1hdHo3TmVrMi9XTDBML0RPWTJpTm5qMUFyeEdTekNna1JqQkhMRzRwK1FM?=
 =?utf-8?B?MjJ2NzdhR1p0SDR2VVdiZDdlekVUZGVsb2c1NVFRYkZwdE9DMmg5S25rczRr?=
 =?utf-8?B?VkNncTZaS2FiNTJITDBZZ3dPT1VxV04vUzhyT2NCU1MzWmhqSFRXaVQxNlFJ?=
 =?utf-8?B?MjU2cHJ0d1ZsRVRHWEZRcEd1NU9YRGhXVnFvNjNBTTR2Q0QrL3lHbUFNZ1Rs?=
 =?utf-8?Q?JBVgMchkqhJeWlxd+nrBZhgCSNKb2WTPNUfyt?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 93c64ed5-5712-4287-3ad9-08df5fdbf2c7
X-MS-Exchange-CrossTenant-AuthSource: VI2PR04MB11276.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 03:30:38.8627
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xZLH9utdH5ysvOOlkIZViERvmfP7iSsMIBWAwZhtyztq9CiJooiSeJfSNWVYY5chDx/bZuC5jTs+Q9CnvaJULJ7EZUkXWuozu3dVQwyjSNO/wgQPei1Z1KXWvx3CbIOu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7563

From: Sherry Sun <sherry.sun@nxp.com>

A PCIe port that is already runtime-suspended can remain suspended on
entry to system sleep when smart suspend is enabled. During system
resume, the PM core can set the port's runtime status to RPM_ACTIVE
without running rpm_resume(), leaving its runtime wake IRQ enabled.
The next runtime suspend then calls enable_irq() again and warns about
an unbalanced enable. This was observed on an i.MX8MQ EVK with an empty
M.2 slot.

Make pci_dev_need_resume() return true for PCIe ports with a dedicated
WAKE# IRQ. The existing PCI suspend path then runs the normal runtime
resume, which disables the IRQ before system PM arms wake IRQs. Keep
this independent of the system wakeup policy: the runtime IRQ may be
enabled even when the port is not allowed to wake the system.

Fixes: 071e245ab749c ("PCI: Add support for PCIe WAKE# interrupt")
Signed-off-by: Sherry Sun <sherry.sun@nxp.com>
---
 drivers/pci/pci.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index ab4d40500bf9..10c538931466 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -2980,17 +2980,28 @@ EXPORT_SYMBOL_GPL(pci_dev_run_wake);
  *
  * Return 'true' if the device is not runtime-suspended or it has to be
  * reconfigured due to wakeup settings difference between system and runtime
- * suspend, or the current power state of it is not suitable for the upcoming
- * (system-wide) transition.
+ * suspend, it is a PCIe port with a dedicated WAKE# IRQ, or its current
+ * power state is not suitable for the upcoming system-wide transition.
  */
 bool pci_dev_need_resume(struct pci_dev *pci_dev)
 {
 	struct device *dev = &pci_dev->dev;
+	int type = pci_pcie_type(pci_dev);
 	pci_power_t target_state;
 
 	if (!pm_runtime_suspended(dev) || platform_pci_need_resume(pci_dev))
 		return true;
 
+	/*
+	 * Resume ports with a dedicated WAKE# IRQ so runtime PM disables the
+	 * IRQ it enabled.  Otherwise smart suspend can leave it enabled when
+	 * system resume sets the port to RPM_ACTIVE without a runtime resume.
+	 */
+	if (pci_dev->wake && (type == PCI_EXP_TYPE_ROOT_PORT ||
+			      type == PCI_EXP_TYPE_UPSTREAM ||
+			      type == PCI_EXP_TYPE_DOWNSTREAM))
+		return true;
+
 	target_state = pci_target_state(pci_dev, device_may_wakeup(dev));
 
 	/*

-- 
2.50.1

