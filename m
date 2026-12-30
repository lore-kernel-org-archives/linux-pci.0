Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798595584;
	b=NUUKrjegENfBSS3PMV+ROX6E4GD5MDZ4Wl7YDV5cPvkkTeQG2sOv5NE8a0siy0m1Xi+B
	 SThIvVO6g68P6LSj5Qk5aNij4yE/ggnKXLl+8tmnnt3FYc0IF6OIjVIUS8+A/Aoe4Y8kr
	 HA7sX47bSgLWLaeSlQp3ucs/GXE3TJwGrevw5BPJfj6NY8CAHAlh/aBifa9Ys1A6mbz5c
	 Dm3TNlKd0/lV5QF76Mk3e7JYJh4GO5DfV/Jy8vSf98ElluXVuQRYY28OAEt83D9N9fhBO
	 uqPwVMTBB2uX9O01sfCfwUytRBZP/R1iuc05TXs/JdlUC2yW0YypCmuqSecNuR20cBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595584;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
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
	bh=J2eZHuFZ4jvEkhXxnxEwtSCPwYauewu7ktq8+SvOfFw=;
	b=ArA4iiM68UUi7ltUOW5L6VelmPU0f4v9+pNG+2E4BbypbZyPH1jXyvQel1z47XktIfph
	 t9ftwQvGuCpIoB8uDiX0Q5ytV7n/AUV4tzIWJYIR1DnfFts5HnI1/TqPFJDuy7p7A32ks
	 pw/irpG2hnKVRomv7//FWTLzP5S9eN8Glym7przYs+F02o2rtjNfcwH7gXZzrNwjBov1I
	 UOIR0OuHvdAQazrGFhNJwogxlegLQ9EdIkbjfDjIXfCbd2rry+9JedJr7wb1b7FwBXzm8
	 v1iKzdj7GtSWXuHAJivgvr9fL4Ar08LC3MlwiDTXd4ZyyeFNRvBEwQYzrezyYLTQyjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=uuuN812+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.8
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011008.outbound.protection.outlook.com [52.101.70.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 785FB606A335
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 01:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 785FB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=uuuN812+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FLkXuYATUU5TcVAOZlWnDb/vPM0G8V6aQHFmh9egGPNQCFxHn9sg+dB+v2w8J85gc+xVcbBURtCURNVgcXPLVmQq3RAXhRd++Q2/6oKIftxL9X2YmFxp7gp/C4x3b8/FzGta9i/T2BNpY2Npxh8Um/K6oLpM1S+lsfIf7es6YzMpYw0Rc4NrQp6JXHihvrwU9or8VJvNVtUpwrL46u09aPEpMiAyHQp9I/yjehzUu1N5DaYsTmP1cDeNVY+Nujkd/UOHNtE164cK5/NcP5P5z2mRP4vUX10XyMLCLSklcne/xzAxkpBdsJTZqb6TI3XPbLfpbIB1NhBQa1lWT+F9Sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J2eZHuFZ4jvEkhXxnxEwtSCPwYauewu7ktq8+SvOfFw=;
 b=t6nMjH4DrkfdoGDtg48xlNXKt0jITbRHuNCgcDi/SDuWNEFN0+wH96f4ceqHGbEPtTgMuQGGmdARcWgnh+KhYGGBa9+5Cb7zQ0yRPC1RKiAFXA/tzmDxblqWScBcMJTMoC5mUMGxKbH1nLLFsp1O5emZQDimdx9iUsaBUt+jNAZMBxoTWavquFwz9OZs2fAsCxZMSqUbu3N0TB4Auh86JgGMSqY3LnBO9EDRv1BADJbzmN6WopEBzChJdBakJHZ4LT98x32jLuRACTEWT4cTD/JXC1RucuH+Ze7+Sru5tMH5Hm2o0hvpZogqoSoyVyyjdVjSLObYFdDE63BHrNeiWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J2eZHuFZ4jvEkhXxnxEwtSCPwYauewu7ktq8+SvOfFw=;
 b=uuuN812+3nafPLBRKGOgCsKhXrkZTN4rmnJfRJNti+lszA8KGxjlmg2eayFjy0/udR5k5dtKcWLDQgUm0clsrxNzUm4ymM4CEvZlNZgjuJTCzxtZxCqSWkkVPbj0C4XKLy4N+OgUmmVwQSFKorCyxItzn93FL1xnGKChJukVQFqmlenygmUNqyPomMS4VWhE81IrWHVyztBeTcTsOrCrzQNMdszVk/3U0Gm/dTp02hrPo/iNJiEDY4UTeXfmnKiEl8+o/FugSRTgCGowTC0oDVKjdlx3tHKZ73m0a2lfgUUnscidggR5lXf0PCfcJbHa0lJNkVR232Uz2pLOEQQ6tg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com (2603:10a6:800:296::7)
 by GVXPR04MB422012.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 01:52:58 +0000
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be]) by VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be%6]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 01:52:57 +0000
From: "Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>
Date: Wed, 30 Dec 2026 09:55:50 +0800
Subject: [PATCH v4] PCI: Release the WAKE# GPIO if wake IRQ setup fails
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-pci_wake-v4-1-a12ade18c1d9@nxp.com>
X-B4-Tracking: v=1; b=H4sIAKVkNGsC/23M0Q6CIBTG8VdxXEeDI4Knq96jtUYIyVrqoJHN+
 e6hN9nW5Xd2fv+JRBu8jeRQTCTY5KPvuzzEriCm1d3NUt/kTYCB5ABAB+MvL323tL5WSiEgU7U
 h+X0I1vlxTZ3Oebc+PvvwXsuJL9c/kcQpo5wp1NZJiao5duOwN/2DLIkEWyY2DCin6JTDppYMU
 P+ycstww8rMNArJhGOVqOyXzfP8ARL+3r8MAQAA
X-Change-ID: 20261222-pci_wake-8b577929078c
To: Bjorn Helgaas <bhelgaas@google.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
 Linus Walleij <linusw@kernel.org>, rathodpriyank@google.com
Cc: linux-pci@vger.kernel.org, imx@lists.linux.dev, frank.li@nxp.com, 
 hongxing.zhu@nxp.com, Sherry Sun <sherry.sun@nxp.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798595759; l=3708;
 i=sherry.sun@nxp.com; s=20260723; h=from:subject:message-id;
 bh=poBIRdVbH8/0xWsgODzgCABzjZgcXU9+/b+vzVv68G4=;
 b=I03mOqBfwHg1v4dm6f0qGXQCqF2Lfcadbf34Vfp3oJ9HUBwqbrspcd/Arl1czxOYl7r1WZyMS
 XZ3cqBC3X0ZBM1khVGWlj5c7tIIfKUuBtHLa/KFQh4pLNub3Eq7LgvP
X-Developer-Key: i=sherry.sun@nxp.com; a=ed25519;
 pk=YnYnIFJ2l+5v951x9shBVfHhminNi+3LTfFa3PxSdnI=
X-ClientProxiedBy: SG2PR02CA0126.apcprd02.prod.outlook.com
 (2603:1096:4:188::11) To VI2PR04MB11276.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VI2PR04MB11276:EE_|GVXPR04MB422012:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0c674eb1-f182-45ab-8afc-36be3fe8d5fa
request-id: 00c6e446-9069-495f-4b93-08df6617a070
X-MS-Office365-Filtering-Correlation-Id: 00c6e446-9069-495f-4b93-08df6617a070
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|19092799006|376014|261223233116899003|18002099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261021121427099003|261021123027099003|261009223027099003|261102130727099003|261022105027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	smegKso27pY7AIFkrYhKp0hkVhw2fzPVLzbcSsQ8lCCX1fOnNJd9fNjfbbcLGuOrrdVQTP+Ikzrcj4YA3LDpvufGAwUSrN945Roy3VMZUIC46+eQ6zskce7w54YaxnXO1FKD7guslSeh5UMTuwfdalIc5LVIToMZ0yw7VSPCFd3KPW33SiHT1HVv2mT+dEWek1XGN5MSEMG/0KVB2c0T3pdWMGdOstcrQZm2RapNvAStEvHbP96SxzUUTMLsdF0qd0QloaV6VHH3OeDYyWFUMkcEXfAHx+MfKjKM+m3GJl+wEvBn9VZysCJ6gy6WN46JsLbFDJSILJprSSMWEAgQgH3q5jatDKYEYdty0QbKtSBDv/31/Ivt4C8uSoZiEkFVwuSWN8CdulHAu7/iyDN91ILeqISUNNzrrRKRQo3WRwRoO+SfWKm+vGZ0NzRL8wAJ2f3EyDt1AQfj7JHAkHFIH88ijXcGjdfjQRNPm6EHBBLRIlpFB4Vdnye5zjYQCiqy7lZTDnIcwa6TNfDckbMNzbVHYItBqSrhRqVjPKPOGSoEludFg2YQPvhfnKN958H8gIxTvgWpBwDoIbRIQ2hil2AtmTwicfhoq+5XS+i/Msp+ltvkJDcLaa3fNBI8IwR2
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(19092799006)(376014)(261223233116899003)(18002099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261021121427099003)(261021123027099003)(261009223027099003)(261102130727099003)(261022105027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UkFMclVTUXQyR2hCdlY3NEQ5QnZTTktXV1RmN0xoeEJycGJ4OWVkdWRQREFI?=
 =?utf-8?B?V09QWUdZR0pNYzlTRXNZRFFtbVZ3NHM5M0MyUGRUVXJlWGRFYjhFUytSVHIz?=
 =?utf-8?B?YjV5Q0djODZqQ1lnMlppclp2TklFZXViQzhDVlNjbm9ZRzgwcnc1YW9RUkRW?=
 =?utf-8?B?dnNzaFJnTjE5OXpEeUE1L3NtOTVOUVB6WnhUK2FSYzdUS1RNRGRYM2pxcUt2?=
 =?utf-8?B?dFVrOUpwWG1Ud3RpQStDSW54ZDc3OWsrY0JCeTYyeE5MVDBKY0xDb3BiSzdN?=
 =?utf-8?B?Ujh4dFBId1d1SSthY3JjaWRHbnhxL0NkMUZzdEpsOTkzSzVIMmVUV2FITlNV?=
 =?utf-8?B?VjBZTnM1aHRseW5HQ2hxZGNDbTk0OVFxa2doZmljNlAybVkwVzZFdkdJMHh5?=
 =?utf-8?B?clhONmJ1dW1veDNKUW5adW9nRFdNZFdyMWNESURJd3JraHozN1BCZ2prSEp3?=
 =?utf-8?B?aFprK1QxZis1NVNLam9QamEzK1doSjlRbWxPSU5icXNRbGY2cTJ1MjBpRXZ6?=
 =?utf-8?B?UmlZM0t1ZU9Qdk1ObDhHOXQ2NDlxeFNlS3ZGZ3owNEs5SlhLdGVsNUZHWUVH?=
 =?utf-8?B?S3dCZUlyM2FPaU1zOW9RbVgvem4vQWtja3lIb09Ha2VoWXBaL09SYlE2OURt?=
 =?utf-8?B?aVp0T01yL1NOTHZvZFRDVExuVmIvNk5OaDlJZFU2K0RoUzVqNDRHaVFTUStH?=
 =?utf-8?B?ektORGszcnNJVVVWR0llUURteFpTWURhWjc1Q3EyaVFIYXZNRG9CWmdGUlVs?=
 =?utf-8?B?KzZ1ak5xWnZaZ0tDZU9YYUMxQ2RxWFJnL1pabTQvMngreXZvKzU0aTN3QXVE?=
 =?utf-8?B?OHNTOWd4WnRZM25hdEIvTldwRktUeUdyQkd3emJVMkNWUWpEQ0d6dmMwN2pa?=
 =?utf-8?B?c0REZ0syOWFDTlhqWHk2OVl5T01hVGVSeE5tVXdHRTFMaUlRclJYVmxoV3BZ?=
 =?utf-8?B?V214aFVuMVh1UlhnN2kvVkYvaG5WbGFDSmJ0eVREell6Z3d4YUZoemgzQ1Bh?=
 =?utf-8?B?V2lEcUpwdG02TldGY1FrLzRiblRWL2xJT29OczR2Ry8zRWo0MGxQYnNYZnZ2?=
 =?utf-8?B?bjluSElMRXhXNzBUOWlZMktrWmh5bm1TQVBjTzNUVnVUd0taNHo3bU9YWTJy?=
 =?utf-8?B?WkU3ZkV6NERvQ0hMTE5SZzM3WkxKNnVuSkhKdG05MXgxRURKWmZrZjl3cVY3?=
 =?utf-8?B?aTVvTGdjbkZ6S2pINU5jVnZlNFF6UGxIWmdwR2pWTTJ6S2R4bVNIcXhrOVVW?=
 =?utf-8?B?bml3NFdVL2VUaml6NGc0ZXI4dVpiazUyOFFXK0czUXBYczAxZmVnZ3pmd1dm?=
 =?utf-8?B?NStQS1hlcjhWMWFZZDV0WlJWbm5vWW1uMHJwcitrZmpub3B3WlczWFR2ckxx?=
 =?utf-8?B?VlFIWmI5QXVRREs5L2pKdjBnV2ZHUWVZK2E1dzRsT0lYRzlGWE5JcE1RblFH?=
 =?utf-8?B?cnlqUGNBTy9wTnRnTTFvUnRkSFRGdXdPT2c2RHh3NGI1M0QydWNjcUQyOXFq?=
 =?utf-8?B?akY4b0lPZGRxZlJ3cXRjNWIrRllmRGZXaGlXMW1JNjdoRVpRRXpTZ3A0MGMr?=
 =?utf-8?B?YzVhc2E3SFcyOURpM2RQMTRHdW9WdHk1WDJaOFVNNUNzckZFTGYxTGtHSkw1?=
 =?utf-8?B?THlQQ2ZUTlpKRXFnbGU1akgvcUI1RVhSMEZZNTE1Umw2S1R1K2ZXV0hYeWR2?=
 =?utf-8?B?VWw5NWU2TTZvaHBJNEUvSXE4L2NmZmEzM3o1bTVQcnBJYVJOeVB3Q29wU3N5?=
 =?utf-8?B?dTJQenFaRVVHUGJIcHBwRmdBYUtzblB5MGdVTEx4Wk5EZ0ZWL3BlVE5sTVI0?=
 =?utf-8?B?c3NQa05rdi91WEJ5Q09LL3V4L3lNZlVZOGQvZEpqdldJNldQeXFjME16TWlu?=
 =?utf-8?B?QmdmRk43WUpIb2xLSWJtZnNHalVwbjNHamdTaFExSG44U3dsV0hldGhkaXB3?=
 =?utf-8?B?dy9pWU0rU0ZhYzFVTWREU3pCRVdEZ2RtTkpYU1JSck14b05qUHYxdzVoNnlM?=
 =?utf-8?B?SmVmLytIcThiWmZXRzgrRmpBTkJyOW9EaFU2WnkyOEhEbEl5Y21wdUxpVlBF?=
 =?utf-8?B?bGxHc1Y1TmsyTkhlcldTcnFXSzRmZnhOWFllazVhZGU5bURoWnhGSUljdlRn?=
 =?utf-8?B?U1dOOVFjV0IzYjc2SnJ0bDlGdVJxdjNSNFJqNUxHeWJ0aDNRN1d2WDJxSS9X?=
 =?utf-8?B?ZytQY0dSaWtTUWZhN2R3NkJiZXNDREdyUTY4RWYwNDFadWRYTkpnMlhEZ1k2?=
 =?utf-8?B?VUJjZTRhYXdaNFRKbWJNR3RERGovVXNSTXBPSzgxcXcxSmdSTWRlQXlhOEZF?=
 =?utf-8?B?cy80dWZ5SGpiT3ltQUg4bXpQYnpTbkQ1SVBuNTUyTy9lQk93Zm9rdElYeUNR?=
 =?utf-8?Q?BPc/N6UG6IKZO3WCxTUx06j6h7ydCDr/jfMbI?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 00c6e446-9069-495f-4b93-08df6617a070
X-MS-Exchange-CrossTenant-AuthSource: VI2PR04MB11276.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 01:52:57.7737
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: huhCk45UXJgp3ataKbyDD2Z1JA/XP9StOOcdcNfIhxJe02McwsRMC7xRqbscPnRW4vrY8fgRUogPnRfQKbPKrqUBbFczxk2NmFhtw786MH8eDY+AqmIGuagaZjUTo69p
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB422012

From: Sherry Sun <sherry.sun@nxp.com>

pci_configure_of_wake_gpio() stores the GPIO descriptor before setting
up the dedicated wake IRQ. If IRQ setup fails, the device retains the
GPIO until removal and pdev->wake remains set even though no WAKE# IRQ
is available.

Return the setup error from pci_configure_wake_irq() and release the
GPIO on failure. Store the descriptor in pdev->wake only after the IRQ
has been registered and its trigger type configured successfully.

Fixes: 071e245ab749c ("PCI: Add support for PCIe WAKE# interrupt")
Signed-off-by: Sherry Sun <sherry.sun@nxp.com>
Reviewed-by: Priyank Rathod <rathodpriyank@google.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
Changes in v4:
- Remove the `||` check in pci_configure_of_wake_gpio() that was added in
  V3 since this is a pre-existing bug and should be fixed separately.
- Collect reviewed-by tag.
- Link to v3: https://lore.kernel.org/r/20261229-pci_wake-v3-1-a94604f0545e@nxp.com

Changes in v3:
- Use `||` check in pci_configure_of_wake_gpio() as suggested by Priyank.
- Collect reviewed-by tag.
- Link to v2: https://lore.kernel.org/r/20261224-pci_wake-v2-1-9f7f9d86029a@nxp.com

Changes in v2:
- Separate this patch from the V1 patch set into an independent patch.
- Use if (!dev-wake) instead of if (!dn) in pci_remove_of_wake_gpio() as
  suggested by Priyank.
- Link to v1: https://lore.kernel.org/r/20261222-pci_wake-v1-0-1079aef6697d@nxp.com
---
 drivers/pci/of.c | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/drivers/pci/of.c b/drivers/pci/of.c
index 03181e472f77..83934ad409e1 100644
--- a/drivers/pci/of.c
+++ b/drivers/pci/of.c
@@ -589,14 +589,14 @@ int of_irq_parse_and_map_pci(const struct pci_dev *dev, u8 slot, u8 pin)
 }
 EXPORT_SYMBOL_GPL(of_irq_parse_and_map_pci);
 
-static void pci_configure_wake_irq(struct pci_dev *pdev, struct gpio_desc *wake)
+static int pci_configure_wake_irq(struct pci_dev *pdev, struct gpio_desc *wake)
 {
 	int ret, wake_irq, irq_type;
 
 	wake_irq = gpiod_to_irq(wake);
 	if (wake_irq < 0) {
 		pci_err(pdev, "Failed to get wake IRQ: %d\n", wake_irq);
-		return;
+		return wake_irq;
 	}
 
 	/*
@@ -616,7 +616,7 @@ static void pci_configure_wake_irq(struct pci_dev *pdev, struct gpio_desc *wake)
 	ret = dev_pm_set_dedicated_wake_irq(&pdev->dev, wake_irq);
 	if (ret < 0) {
 		pci_err(pdev, "Failed to set WAKE# IRQ: %d\n", ret);
-		return;
+		return ret;
 	}
 
 	irq_type = gpiod_is_active_low(wake) ? IRQ_TYPE_LEVEL_LOW :
@@ -625,10 +625,11 @@ static void pci_configure_wake_irq(struct pci_dev *pdev, struct gpio_desc *wake)
 	if (ret < 0) {
 		dev_pm_clear_wake_irq(&pdev->dev);
 		pci_err(pdev, "Failed to set irq_type: %d\n", ret);
-		return;
+		return ret;
 	}
 
 	device_init_wakeup(&pdev->dev, true);
+	return 0;
 }
 
 void pci_configure_of_wake_gpio(struct pci_dev *dev)
@@ -647,17 +648,20 @@ void pci_configure_of_wake_gpio(struct pci_dev *dev)
 	 * has no retry mechanism.
 	 */
 	gpio = fwnode_gpiod_get(of_fwnode_handle(dn), "wake", GPIOD_IN, NULL);
-	if (!IS_ERR(gpio)) {
-		dev->wake = gpio;
-		pci_configure_wake_irq(dev, gpio);
+	if (IS_ERR(gpio))
+		return;
+
+	if (pci_configure_wake_irq(dev, gpio)) {
+		gpiod_put(gpio);
+		return;
 	}
+
+	dev->wake = gpio;
 }
 
 void pci_remove_of_wake_gpio(struct pci_dev *dev)
 {
-	struct device_node *dn = pci_device_to_OF_node(dev);
-
-	if (!dn)
+	if (!dev->wake)
 		return;
 
 	device_init_wakeup(&dev->dev, false);

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261222-pci_wake-8b577929078c

Best regards,
-- 
Sherry Sun <sherry.sun@nxp.com>

