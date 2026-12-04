Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796353542;
	b=ERwGU6oi6YVSD+ZC0dZn1qE/eG5KAQJsn5tQVS8J7BoIvnBMShImV0MFcII2yoPTtyaw
	 jCWa90/DJVlnGIf1CdrfHQgtTfCisC72DDxlJ6brO7ZQ4Hq24WbBgVaKJ+JoPdPJ94ZGD
	 mW58tjxYE0dRAWBTdjfuYnL0tWoQy9GhgIbTVv6T+mCvFeb75clWwOKbwS63vVZg1ZBtX
	 f62kH9/maEdx2xepsm4ie5BQDPB5sabUZAt+YGuWipKtJvZvw3z7nLqbPNI+NSfL0JWNy
	 Ntll3Ds28IdGti/MBV3EC4QTtvJi+vrHfXuKWNzi7nfGzJwOk2t8fxx7Ttx0Daktu3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353542;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-Id:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=BhCkNTEXjE4uvKeg47AE2RV602ag5B51GDrHVDRicog=;
	b=IvTge75XoYksvV1iFQ4aHxx9Qeyyc6nthOmy7LV3diribSj2V9K4G+3NPQyyCQ6Fdy1C
	 wcmlQ9L/3yRQ73DU3EklWiEIouiY0HwqgGAfWxRynV2t4/SP5r9WChIPSRYU2UcZO1nis
	 myabqOHim49yB1rcIe4wbIJwE88+Oc2IocDdeUusmhubshAepXgC6PT31sHIhadqHy0I1
	 uKCbepnZmucTh6SozuJrlYv/jLrKLbju7sOhCs+0rwDOZHoKqXqxK2EXbCcSXZ6HvUJYR
	 9/2I1azKHyiTCYxiWe4gelxixyL4pekXXca50SC+NOxx6UoU2+NyyeG8YBuPf2juomw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MmSl7P0H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.26
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010026.outbound.protection.outlook.com [52.101.201.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5FE8606A322;
	Fri,  4 Dec 2026 03:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5FE8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MmSl7P0H
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zOrNYzrZSxvT8AS9Px2XD3b31eS4rvpsiRVXVua+tygX8YMhRlMTiEYGnvawZF5UXCNzg4slxQUIKVNX4nS5YxZkaNCWnk6+05gwMa5GwEqH5R0bhNWxW3Qf5aPF3z2vYmXbTGd/RLbAcpQyEdoEsgABNMkSVB0iSm/R8sci5gsY28BDfs1RLkohAwHsYTngvFGY59WNDqsotrmpCpE2718CjxYxQjGDjI072EpI7dUlOtzU3QorJaiZU0USTQYDvkmWaE/KAliv6Sv4iMdfWqr88FESAFSw/mfjKcwHNdUnYxFWmpcxfx4YWxnMs79GWLV0Tlap+C16ddxNjcacqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BhCkNTEXjE4uvKeg47AE2RV602ag5B51GDrHVDRicog=;
 b=VLoeOFB+2/+uUolaeDVLRnJJvPhURzdKQULld41NIrPLYvlt2VtB0+zIw4wxtRGBIalr37IiKTsBAQhNj7lHPI0/oucUSUvTgHMcYXt3Eg38ay2/djacm5kKk3t2ueFDQGMR8tUFf2h7RaQlNvwrZFkU3bJPN/9mcESqYbys/as+80y9mxMWPw3tr2fipeNQI41ncubflPe1hAlDy+cDk6kZa6GpYbZEJbsaKbaFjpdwd/K1by/2hNBtlT66Fa+ZrNgAGCQBIPBWiiMNls0N9KweVKtgLdn7zTiaYjgA5ll7bnS320jwLJ0Y7I3AlFaSwhmWDXIDPND21TW5Mfe/0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BhCkNTEXjE4uvKeg47AE2RV602ag5B51GDrHVDRicog=;
 b=MmSl7P0Hu+VDwHXxkTqzOC0YSw3bnMJzV8qrPaQEOF2dXEH/vgyjoUPiCHW4yyHGzhpXDL8kxCcNH4t4pm3YTxy+ni1l8uwhnil+S+3J9hgzXsNmpk6A1aqCCVXTXc/RIZIA0WyE4UmKTrLRL1dsvC1JSU67upcnRTVqYnJp8EcOhcM+BkI+A3/NQhrrDoW4mLf8NTKRH7mYiNSaTeR9eWgyMCQxJSgCEInPfP8VPMhU37gcum25hrhmQrTAynTdNjhNTORJ2v6BSSOXPdFenDctH8QZd8sNlYWuDUSIpH+ffiCOVsLgBbtknN1HiJCQfBUkPfnJVPT+JH/S8yv7rQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by MW6PR12MB7070.namprd12.prod.outlook.com (2603:10b6:303:238::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 03:05:37 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.012; Fri, 4 Dec 2026
 03:05:36 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Subject: [PATCH v2 0/5] Tegra264 GB10B boards the bus
Date: Fri, 04 Dec 2026 12:05:12 +0900
Message-Id: <20261204-b4-t264-igpu-pci-v2-0-e36cd85f4778@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNQQ6CMBBFr0Jm7Zi2NgRceQ/DgrYDjIktaaHRE
 O4uYFy5fMn77y+QKDIluBYLRMqcOPgN1KkAO7S+J2S3MSihSimURKNxUqVG7scZR8tYmVrbTph
 aEsE2GyN1/DqS9+bLaTYPstPe2Y2B0xTi+/jMcvd++fo/nyUK1K7SF+daYYS6+cyO27MNT2jWd
 f0AMa/YEMMAAAA=
X-Change-ID: 20261021-b4-t264-igpu-pci-8b94cf0b91ee
To: Bartosz Golaszewski <brgl@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Rob Herring <robh@kernel.org>, Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-tegra@vger.kernel.org, devicetree@vger.kernel.org, 
 Mikko Perttunen <mperttunen@nvidia.com>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev
X-ClientProxiedBy: TYWPR01CA0033.jpnprd01.prod.outlook.com
 (2603:1096:400:aa::20) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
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
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|MW6PR12MB7070:EE_
X-MS-Office365-Filtering-Correlation-Id: eba30f10-0056-4770-0339-08df51b377e8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|10070799003|1800799024|366016|376014|7416014|11063799006|261009223327099003|261009221727099003|261009221227099003|261009223027099003|261009220027099003|3023799007|921020|18002099003|261026140227099003|56012099006|261021123027099003|10067099003|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	+9+r16UXoJ+eGOmo3j5cglIarGZABD7NfSbePZ7leVDlPEqu2hXP31gU+8xB8FwyvvtAdaI4QGvIMdJOUnD3bdkEfkyzr2bueAGobmym4pQDso2mq+MzDMBZ+lqHbLYW83uvDnQHGZrsmfzRE0zT4aDJt5jn1J3r+vRXsMK/fZg1Dt1b9qzM/XIE7e9gEFAMNdzur3deajI1aZ3hdBO/+siUt3MsIRPHdWNaGVZ+F50ZO6zSCE6g/qPoa68Z2226stx8CbEn6WqyYCwXTK+dEnsibrGMnWbgULGbzqADle/g3r0ZozQ/cR2qSl4C+8PxVC6xuCvJvQqelVAFFURXztDLCQDyxlmUYbr5kQ2w95MPAYR5Hh298o8Pe9ppEZKlifT8nnpdnm7RmweX49ktUi6l+2UMcM2fs8DyKI2if4BJzVdvcnqH/WXggQQgtUAGhvOJ+2EECITpe8WM7Oq1kC9so2ji1GmbAl5U/gKD48tRssG7QH4NVSS4jBVIokK2bhH+kRgIvUUPRtV28mNZIIAzp6obPV30cyYq3D0lKgLOzpKpwT/NUsAR8F3UhSxRZCcijJsyyJqMUVH1j4c8B5vW0bQPssjpTe97UP6r/r/CRpN7Te627doL/w4jJcv1eZOZwNz911ujBm0R+nooF5BwxGiCiZWmECE6a/d1csY4yJSNraORScI0FbDUHpx4JYwPoQVUeL6LUEi63gQe6A==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR12MB9161.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(10070799003)(1800799024)(366016)(376014)(7416014)(11063799006)(261009223327099003)(261009221727099003)(261009221227099003)(261009223027099003)(261009220027099003)(3023799007)(921020)(18002099003)(261026140227099003)(56012099006)(261021123027099003)(10067099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VnFVSndXbGEyVmJQNHdLYlhvckpYWDNkL3dFSEtvQ3BHYktPWWQ1UjB3QjNZ?=
 =?utf-8?B?UWFpa0dwZlg5NXFWYU5GU0U2MEE4TlRjN1NVeDNPUXFWTy83d1ppUUYrd2ZU?=
 =?utf-8?B?UFEzdWlvMUVFazdFNkFMZlRNK1F5VVNpTi9qZkV3VHZPOXVuUVY5cHpGZ2VP?=
 =?utf-8?B?ZHhYL3hSLzBTMzB0YUVvdHVmUU5XWUZ4YnFpUGhvYVhNMEtZcUlwU09zMU9a?=
 =?utf-8?B?ZEpKelBvTWhNUjNGLzdZYngzMUM2ZElPSHlyMnREMWh4RGlldnlIeVdiY1ZF?=
 =?utf-8?B?aXpUQi8xKzZDUjZwc29RQ3ZFUk5udTBDQjdydzJWNEFSQTZUQ2JSbnRvZFpo?=
 =?utf-8?B?SjhEZXh6LzVXWXAyVHpkRFJEZ0hHM1FkVGFON2h0d1hzdWIxQTBIQjBuZ2Rn?=
 =?utf-8?B?V0FxM3pIWEw3ZDM0T2NEdFoxM3NpdkRaNVpNYnQwTyswdHVDMFcxRDBFV010?=
 =?utf-8?B?Z0Yra0Q5SWZMRk1aQytZZVRsN2VjL1pnTTZJUFFKTmtHeWc4d2xtS21teUkz?=
 =?utf-8?B?UlFsLzRPNTMrSnZabkpEYUs4V3BjaS9FVWhWSGo5R3IwREtlc0xlUnRYNUdZ?=
 =?utf-8?B?Q25MMXhaazVkQld2dTVMNlRkUWlqKzB6MmRpcEgzVzZHVEFXVEFUZUgzaXdB?=
 =?utf-8?B?TWd6YVNMMWtMTDVZblR6eXpKZ1oxQzZ2UnVmdDdOWGc4MkdpWGFXb3ZQSnND?=
 =?utf-8?B?WmRoUVd2d0dMM2xmZDhZWTVUQjQxMWpFQ2tvQ1Nwbm9ZNjdNZXowMWhOYnNC?=
 =?utf-8?B?alpHMlpieE1RZ0RlTWtUNCt5aFgrczBPNWxJT2Nla29FeW1jWUdxVm13M25D?=
 =?utf-8?B?TTlYSTVESklSaGRyaU9Zb3NhbDg0V0xEV0g5cWE2QVlYSDhvcFVDRldVbFZt?=
 =?utf-8?B?eXpXTXhzQ1BJU0U5OEs5dGZ3cFk2WjFha2lwNzBORkRJMW0vSHFpUHRCbTgx?=
 =?utf-8?B?QkM1M1VKSVFXWEtVL1VlZUJON0pMWUJyNFVINExVb2lLbTZHMjFTbzQzeW1k?=
 =?utf-8?B?R29MOG5jSTluSTV5TWFIWXhQVkUzc25KKzc0Ui8rbXNRd1ZCWlVPVjlLRWdx?=
 =?utf-8?B?MTRUOURJU0pzYkZqa1JVUDg3VzZmV3l1Kys1YUppa2h0Wndrek9YVFFaT0Uv?=
 =?utf-8?B?aTJxaFRqbjl0UWtHY2dndHUxaTRXNllDOEdXOTF5ZVdSSUhuV2xnYUhodVJK?=
 =?utf-8?B?WUNaTGovL1lYTDFKYUI3UGhIeC8xY2RHSTFCQ2FOMnl0ZnhIUEF6SllCcjBu?=
 =?utf-8?B?Qk9YWFZXcnJleVZYWktBeVhrVTFkWFBzNVlORlBCcWI3QVYwNllBdlBNdmJZ?=
 =?utf-8?B?cjRqMnlzZGNHblN3L2NRd0JuTm5tclpwS3FsOTFRLzgxZzNPQnVvcFlyVVl0?=
 =?utf-8?B?SVlWdzU0U0F1V0ZtVkJ1b21qdEJFa0YvbHpuWWdTTlR2Vk1qNVJnRzZLMksx?=
 =?utf-8?B?ZHE5TXJLMXZ4Q1h5eXYrQXVpcGsvZk54SEphZ1MySEJFVXlwaWtaNmdvTWVC?=
 =?utf-8?B?YWt2aTl3M1ZtbXRQaExsQWcvTmNFUXAxNFpxU3NsOTdxOGhiTWY0Q1VtSXFC?=
 =?utf-8?B?VHdVcDdLaERRTVkrVG1kVGVhTmFMUWVpRFFsV2QwUlJDKzFNY1FkeUxTa2tQ?=
 =?utf-8?B?QXdtT01BamQxUTgvRFVCMWJhTWxZMDZHRDcrNjc5ZkVyZ0YxaXhRdVVWNU13?=
 =?utf-8?B?NkxlWUdpQkNLanFtalJub1VSQ0g5OE8zVGZtT2tFWW1qTDF4VWxuUVVrNTdl?=
 =?utf-8?B?WjJ4d0dXS2c1TFFyYzBhV1BhdnpTNktYQVlaYzFhSGJ4WG9iY09iODZqUWtv?=
 =?utf-8?B?b0FoalJSK1p2NnJhQUJHOHJvVjlOOTcwNkxIdU9wWk5tQXVYeU45Z0tOdzZw?=
 =?utf-8?B?dmJaSXBlK211b1NKYi9YMlBuRUJQU2oyR0xPUUJyQUl5UzNnSVkzazUxWTk5?=
 =?utf-8?B?TmJwY043dlRQYzd5NzV1RHJidm9NMVhzdDNsVVVNS3JzT3ZFVUNPdzkwYzUz?=
 =?utf-8?B?QXZBclMxdjJhclhYOWRiNzJRc2xVQ1JTVWFPL3hhT2s3cjFmZllKQ0dWOW81?=
 =?utf-8?B?MkxNVUN4b1hvVjVnMU9kaHloYTFxSDhnYkhvdHpZekFPeEdFaWpvMERDVDdk?=
 =?utf-8?B?Q1ZFSlpnQVJoUlRrT0t6MCtHN2hTN1dIVDEwM1Avc1JwTWoyb2pMRHhXRWhX?=
 =?utf-8?B?ejhyczVWNm1ocXN5dmN4YkQ0dGR0YnlsK2huQTBLc3lWcHdMRG1HUjVsL29q?=
 =?utf-8?B?U0RCdjVNaFZjalN1L0l3LzVLN0ZPSjI2TTJheW14SzFoYmxNK2h4SHVlQ1k4?=
 =?utf-8?B?MEV2MzRZc3JBYk02WWppS1pwTEdLVzJidjlSUi94WHc3Nm1nQSsvazI1Mnpn?=
 =?utf-8?Q?iuP7JZuyxGKv0jCHyi4fYbURM6kbyAOYbgY1KsUTx1GdU?=
X-MS-Exchange-AntiSpam-MessageData-1: cumWtKcB8qdkmQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eba30f10-0056-4770-0339-08df51b377e8
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 03:05:36.4757
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cib30u/mm2dQD85NgnjeCOOx/qi9nOBpNGRYYLE+M4pTqKfIDjaku2xvGuc16MaQMjf/fgeSHylyPlWcSm6j5g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB7070

The integrated GB10B GPU on the Tegra264 SoC is connected to an internal
PCIe bus. However, it won't enumerate on the bus unless its BPMP-managed
power domain is enabled.

This series uses the PCI pwrctrl framework to allow enabling the power
domain before enumerating the bus, and adds the device tree changes
necessary to make the GPU appear.

Patch 1 adds the ats-supported property to the Tegra264 PCI controller's
device tree bindings.

Patches 2 and 3 enable the pwrctrl framework to detect device tree nodes
with a power-domains property as needing a pwrctrl device, and add the
GB10B's PCI IDs to the match table.

Patch 4 updates the Tegra264 PCI controller driver to call into
pwrctrl to power up the endpoint devices.

Patches 5 and 6 describe the GB10B in the Tegra264 device tree and
enable the PCI controller (and ATS support) in the SoC device tree since
it is chip-internal.

All patches are independent of each other (apart from patch 6 causing
device tree warnings unless the binding patch is applied).

Thank you,
Mikko

Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
Changes in v2:
- Removed dt-bindings change as the binding is added in the dt-schema repo
- Link to v1: https://patch.msgid.link/20261029-b4-t264-igpu-pci-v1-0-4d843dda0b02@nvidia.com

---
Mikko Perttunen (5):
      PCI/pwrctrl: Enable pwrctrl for devices powered by a power domain
      PCI/pwrctrl: Add the Tegra264 iGPU to the generic match table
      PCI: tegra264: Power endpoint devices before enumeration
      arm64: tegra: Add node for the GB10B GPU on Tegra264
      arm64: tegra: Enable and mark the Tegra264 GPU PCIe controller as ATS supported

 arch/arm64/boot/dts/nvidia/tegra264.dtsi |  8 +++++++-
 drivers/pci/controller/Kconfig           |  1 +
 drivers/pci/controller/pcie-tegra264.c   | 22 ++++++++++++++++++++--
 drivers/pci/pwrctrl/core.c               |  7 +++++--
 drivers/pci/pwrctrl/generic.c            |  4 ++++
 5 files changed, 37 insertions(+), 5 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261021-b4-t264-igpu-pci-8b94cf0b91ee

