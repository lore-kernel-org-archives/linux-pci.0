Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797837708;
	b=gB+WN1PqQvvbCc5cL0eOEAd4rZOFGZAk2+vUUdVd1U0lOS/pBop5vOAvvMBpWbmPvghY
	 ZxVNjABvXQ+et0g49G4tdrNve+bGyaEP2q2vRymXoCOYLn7eiDueFy3x6EFpz8DgzT0bw
	 T/rWJS3b1dJTGXKH60ZH+zjeWQ+QkGgLyaJ6ZnjVWRyT30d2z7yaGe5ycwAYxp3eOKKci
	 IXik96d0u+j3GRo99PjlvFmY52bx/4NoWtvVTHGa35HOSwkO80W1sqXvoNoYwGjEzR61N
	 /sj4ilyO/anIQp7OLFUzoF6R0ZwqBY+vlM6HzcIbm5QpCH9FgcBQRz1A2zzF1xD8qYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837708;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:Content-Type:Content-Transfer-Encoding:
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
	bh=tkn3WI3wbEAroJhhqN/yhVIJzA22Z/LboE4ve1sV6rQ=;
	b=ssTMIgpmYmIxEDLge+V8QVOwCYoXe3K3LyF0O4rWgaoDzxktdG3YFMOrBBV34U5pMxau
	 QgJkljMuTEmdn8Pzd5Kf5wFsD4d+4SnEEpanrkzDqBJFbyii1NgNoLYzfn/NKxmS7qOIf
	 565Bv/js5uQMYVQrEvqoLuWdbfzrVQxUgCN40dqSQT5IIBV+MkH+NwjnEih2gA016h0JV
	 hy+yzWEYE1p0MmCeVMBNSMHTXDPlp9yOiu4gBZOBr657rX8nuzi7ZH5Udi8yHvv5Ghqs0
	 4MLN1GTQXaf2i/ziu5wz5eNNy53QcGF44CHSSFnBO3HEigF7cmYHjMCvUCn3smytkTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UPXhDtMK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.35
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011035.outbound.protection.outlook.com [40.107.130.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C499606A333;
	Mon, 21 Dec 2026 07:21:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C499606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UPXhDtMK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xtOCQ/2ApIoU2nteVRQb0j6P6zLAyWgtXepMuXYSAxOrwSHOFvo/n2ighy0DWj059rNCv9ao/GjNDl2z2P/8FkDRhcXZ4su6kjtPGn0byCOy+n5xSO6qaOT8QT99BKKdojgjOhiGXl5S4F2oN2ahlF8lg2HgTkKf2ovrs6bsLpnFdJ39YOcTZBNZZw12RObzokE0VEdUg/uoLO+kf/+vgAXnVcR6yVY62W9z0PGqixbQLfISBf6hTe43GZTUAnUWG4oNl9jLSTZv5VXoVgj1sojGnBzF4CLlvSVISADCh16kxkGLNVfPcZf4gvFIR3fe/HXiONo0tymlnJg41PTWsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tkn3WI3wbEAroJhhqN/yhVIJzA22Z/LboE4ve1sV6rQ=;
 b=pjIoshqeuZebW8mDNgNYi/OclAzdB5m8l1H29+Uf4JEn9dZbPHlxeDnl7Wz63Udzm7JijgaWbyS1BejY11jiMBysq5x02DF3suZFvSidu8YyYeUgMHbc6TTn5VDYFlv5Iojm40TAd5DwRDS+MGiCaez95NdRj1DYDOe5k/vkBttpdHaWZe+3KL+nn+QiXz6CNQn+S0LU693eGReCarbfn6pV8/+m2c8yyq3B8CZXwo+MveHbc/Ioy7msaI+HZeEhobASICFw0rae83F0o7//up3ryHkqqyGPMR7B+zpDmuY468J78UnkWv7g1BjazuomW1EpbHrvVdulhOeLBaeJtQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tkn3WI3wbEAroJhhqN/yhVIJzA22Z/LboE4ve1sV6rQ=;
 b=UPXhDtMKNE8IpDorHG/qnyAhl2ZZjuMHTURsLi2dktSGQPmYCYujwftNcA2gNzlMUEF5xMs3cfuBbVJ2USfNuarEbAtFQaP+zaED0TG8phdgicqDmVFSibW/Ebkyli3LC6udR17FbLkFzue/ZpICgC9D1ZMoDQ4dXV1YR/o9cLs8a7+T7KUPMsgmQoYkh1PZQ7S914/1m95nyWq4xdrhu82dlarl/nhUs7zu8aY1BgQx9Rj9tJI0hPjD+KaNvd92lRt1Tgo5hqVOLgozq1AJmEzMSCLlWsNrUcu09kprFDTek5ddEmaOVJRdWsV521FBRXtCpmCKbPHdZc3I9YTphg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB8096.eurprd04.prod.outlook.com (2603:10a6:102:1c7::19)
 by AMBPR04MB12312.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 07:21:44 +0000
Received: from PAXPR04MB8096.eurprd04.prod.outlook.com
 ([fe80::68be:f721:5000:3f2d]) by PAXPR04MB8096.eurprd04.prod.outlook.com
 ([fe80::68be:f721:5000:3f2d%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 07:21:43 +0000
From: hongxing.zhu@oss.nxp.com
To: frank.li@nxp.com,
	l.stach@pengutronix.de,
	lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	mani@kernel.org,
	robh@kernel.org,
	bhelgaas@google.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com
Cc: linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	imx@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Richard Zhu <hongxing.zhu@nxp.com>,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v2] PCI: imx6: Enable clocks before COLD reset on i.MX95
Date: Mon, 21 Dec 2026 15:26:46 +0800
Message-Id: <20261221072646.3996416-1-hongxing.zhu@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI3PR03CA0010.apcprd03.prod.outlook.com
 (2603:1096:4:297::7) To PAXPR04MB8096.eurprd04.prod.outlook.com
 (2603:10a6:102:1c7::19)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB8096:EE_|AMBPR04MB12312:EE_
X-MS-PublicTrafficType: Email
client-request-id: 91d4ba1f-9315-41b3-9fe8-1c8459ba1c7d
request-id: c7172556-a6a2-42b7-e43e-08df5f33109d
X-MS-Office365-Filtering-Correlation-Id: c7172556-a6a2-42b7-e43e-08df5f33109d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|23010399003|19092799006|1800799024|921020|11063799006|18002099003|6133799003|10067099003|3023799007|261009221227099003|261009223027099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261022075727099003|261102123227099003|261028144727099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	NJUMsEO4w9qYueGsFsjGiUdlKtgN5yuE+JmHjtzwUbi/mA9RUzp5w7Mx8xtqdqiulyGonmwEfB04/1g8XRbSKtQI2xOtKhjKx3GKt0KnibCIR8A9oBoUIkDAtx5agQn8IQjDkcWeEd8OJlJj3amSfY3fcgkzXMKPLF3ZoF7fIq01JG92xpjapGp4LBm0xzDF/OAr8Dx7RULYcmZ4b8jfLuOGMpxs7EdBmCE72bTB0nhfHVlsr3x7u+1I1vyAXkPVRiPhqYAmbHNH8KCiVD4uHcawQxW6XmxXS1ZESaF+RHgvvMsjyUVwWrqk978APweQhtQnfrZEPx4BU2pwmpxFYUo6Sdz1BM40SI4dmkIhuXEBGuvfSOT0mIbWAgIupMIzbuO8sa50DpNOcg37JNqoDfE2KfDOpQTW18WUDdvKJFtKYy2fykmFzSg8h5X6oQ+owU9vR0j1/QXCWopYGpBHr9BSQl2aqTePq/QmXbMBcImV9tTBTZOKHVdyE8wM47bgheB9VgX30Ze0gc84t8dwcq2I0Bi8CvMuPNn9UfkH9vTs6DhH3QaLMftn6bC4kBFVwmlu5Bsgyfau8RH9hWm/8VC2wGPowbAUnkWGBTL4YM/BvahVzZYldRKKnZTH405CI9kkgCXhYgoMP1wqKdJm55p63yh7rff/b/RtPDoKxruir5CyK79hqm+KlAQhssfuQVuCLf0xHB7zvUgrofiO3g==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(19092799006)(1800799024)(921020)(11063799006)(18002099003)(6133799003)(10067099003)(3023799007)(261009221227099003)(261009223027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(261102123227099003)(261028144727099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZUlRanFtTGI2alpzdFJBTW84LzQ1RXBTSWhyb1A3R25xRk8wcWdBejdnK3Z3?=
 =?utf-8?B?ZHV3U3NwdHduQVgzdnBBVnhvdkttcDNuaFVUN0tPZmFPTnZDQ0JmdUdxTXk5?=
 =?utf-8?B?dnErUUZPTVNuUXF4aXl4eXpLYkdMN1FWRGp4K1RWa3NmbE5WOGVjMzNkQm5m?=
 =?utf-8?B?V1FaVTRISnBtZzJVOCtrOTk4NjFTSmJyRlN0TjVlRUlGOURIVHRPblFjR2Yr?=
 =?utf-8?B?dENCbnVoMWhSRUZ3SWpMU1NaNmpHeFkrM3lZWVFkMklqU1o1TVI5d29PR0J5?=
 =?utf-8?B?V0t6R05kY21qK1dwSlFWeXRhbnllOTkyTVp5VVdwYy9tcldGdzJtVExTTWk2?=
 =?utf-8?B?UEliR01nTXpjdTQ1ZzJhdFJ3MlMxU3RoZlNRbE5KRVpWTFVRUlMyZ3Ayc1Jh?=
 =?utf-8?B?RlBNQzN1K1owR3Q5U01RMG5Qc25MNy9RWUF2OUhHVWxYU1ViVzgyQkkwdjdY?=
 =?utf-8?B?bzJBV05ON0k1NmNINlp4enhvT1EzNGxjWTlSbFg5Vys5VGJPUGl0dGZpaExP?=
 =?utf-8?B?UmRYbExWVjlUbG13cWdKNWpKTDV6SUJlQjdqMFJtU3JPemQvcWpuNGZpMmMv?=
 =?utf-8?B?THpiM0hmZ3dJTFA4VWhtVXIzOVJyYUE1SHVPZ1BRSHZueGVOMkVBM0FoelUv?=
 =?utf-8?B?TTNhcm9mSEt5NHR0alkxTlNhYS9kU2dqeEM0M28wTFNlTk5KNFJIT3RSbVBK?=
 =?utf-8?B?UVpHaXBPMmRDOGI1VkNqa2p2bk4vT2VQK2t2bElyZ1FseWYxSFoweFRNT2ow?=
 =?utf-8?B?dmJBOWtuVVRPVjJwSXVjanRvM3hJNjY5c0syYTZPbWExMTZvWFU2U1UydnUr?=
 =?utf-8?B?aUJCcFZyQ0pQbEF0UHpBUnF5b3BBUDNYbW9wY1pCdGxjUzUxUGhhMldGMlFE?=
 =?utf-8?B?Qk1mdHZNVWdHOEtEeEVjUWg5SmV4VDhkZzNnWlgxWVZEQkVCUkIyUzJzT05H?=
 =?utf-8?B?dDZ4azQ1K2JibjVxbVBxTWhhby9vYVVqbnI4SG9aNEJQSTl5Zkl5c2hHc2FS?=
 =?utf-8?B?Q28yZjJ4QzBuQ21CeXBhT3ByZ1cwemhlSHVVQks4TFFXbTlJaGJrQXp2OEVh?=
 =?utf-8?B?RXRBSjZEcDRaVmtzMmVQSG1aZUJzR1pNVWxSTGNneUdways5YlhTUEV4VGNt?=
 =?utf-8?B?VXdSQmxsUmtqK0xubjQxOFZ0Tlo5S1d2WjYxdjJwMkVwQ3YzS3pvUnZHcEpx?=
 =?utf-8?B?UkFZaHFTdzd3RHdjWVFBUjcwaDlPTG9aRXVzcUZyVUljZ0Z0dm43dnZPeSs3?=
 =?utf-8?B?cyt4QVpGMndwTExmMTlJbUJrcEhNQ0hGRmM3NGVQUEpqaVhvMDl5amZMVnl3?=
 =?utf-8?B?VUVoRDdxRjdKcWYxemxTK3NZWXhMY1BsUmFNOVlIYUF2YndiQnFKc1N5d3NC?=
 =?utf-8?B?WWNKNjcvYjNpcHQ1Rk5US1B5Nm1GdldXWGxpUWlFK3ZnV0lScXF4MXp3YUFC?=
 =?utf-8?B?L2VmRC9ydVQ0RUQ5WnJyMk1rM0oxNXhNbS9DK3RYRzN6VkJkQWpiN290ZlE4?=
 =?utf-8?B?NUFWMEI2QmlIL0t5czRuWU1KcUFVdWYrdkhtSi95YXplazE5b1ZLZ1E2MjFV?=
 =?utf-8?B?YUtNV00wQU00bWxRVkg1UDlkNDhPdk1mL3IwTEpldjJQalVhN29IaGVVZWhl?=
 =?utf-8?B?OE9rR2pUL3lwVjc3VmJtT2FTaEIzUFozYjN0RmV2RU12d3VFeTFob3YvcTZm?=
 =?utf-8?B?VmFwcnhNL2pqdlo1VEpRZENoUXVicWRERjN0QUFDSHdEUzRmbUM3UjFJL3Ez?=
 =?utf-8?B?NEk5VWd1NnRkbWtzK3laL0c1K2FOM012c2tpdk1GWFFPeXUxMG1WOW50Lytq?=
 =?utf-8?B?NUxXMVVIdjdlbnpzUmdIOTRRNjJadkNBUWd5SjFxN2d1TmNVV2JRSTZ1L204?=
 =?utf-8?B?dE5EL21VWnN6bUM2eHVCQmVKZTJkbXJYeGFEMTRNNGswcjBMU3NFekdsZFly?=
 =?utf-8?B?dWVJT3NpMmRVQndPK1g2QnJYeUEyWlk0RWlOSmEwZHRrRDNUMXlUSVFhbm1J?=
 =?utf-8?B?NUFVVzJnbXdwZG9ZTVBlWWw3VGtzTUpsMitJQ0pEUE12VUdzTFdlNHd2QWkw?=
 =?utf-8?B?ZC9iaXltSVBJZ0pYUVM3bnVMeVowTTFSVW9FYnQzanR6eURQaXQ0MnczVVVo?=
 =?utf-8?B?UXRVQjA5TnpXQ0g3Tmt3NjNqajRDbTVRa3Q5WUQ5SFZJSmp3djgwcUpqN3R1?=
 =?utf-8?B?WnRGTWM4azBOSzIrb0lMa2o4Uno0dENrVytSaGRRcFN4V0wrK3VkQWtqY2JM?=
 =?utf-8?B?WWdrbmNHTmRaNVlWL3plcG9yYXl0U1VTUE9tNWpkWWMxTG9ZYVc3VmFLeTFH?=
 =?utf-8?B?MUlaY0JuSTFtTlkwbDRIVmU0eGEzb3RnaVlzOEt4UW55cDB1RStBMmtGN0dj?=
 =?utf-8?Q?Vnx2/ouG9zV7ubNGtJNAbkAJ2uL0sxic54Vu5?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c7172556-a6a2-42b7-e43e-08df5f33109d
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB8096.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 07:21:43.8637
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bMeoIyMqyQG+jy+hEruPcyzu3iFLHAktxyGAd9W1n7fqkCi/fSKtRJ2JXpbt1kvb3AwJM4JQ7KGcYWzU2Uj4N73Ev1gWP7VWLCO0OHNlu2eRvMtwwel2jkp24lFCJEh1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB12312

From: Richard Zhu <hongxing.zhu@nxp.com>

The i.MX95 PCIe controller must have its reference clocks running
before the COLD reset is asserted and before the REF_USE_PAD bit is
configured (see the “PCIe initialization sequence” chapter of the
i.MX95 Reference Manual).

To comply with this hardware requirement for i.MX95 PCIe, decouple
clk_bulk_prepare_enable() from enable_ref_clk() and start the clocks
early while keeping ref_clk_en low until after COLD reset. Other i.MX
variants continue to enable clocks after reset configuration as before.

Fixes: 47f54a902dcd ("PCI: imx6: Toggle the core reset for i.MX95 PCIe")
Fixes: f5c04da3a12b ("PCI: imx6: Add iMX95 PCIe Root Complex support")
Signed-off-by: Richard Zhu <hongxing.zhu@nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
Changes in v2:
Regarding Sashiko' review comments. 
- Add Fixes tag.
- For i.MX95 PCIe, decouple clk_bulk_prepare_enable() from
  enable_ref_clk(), start the clocks early while keeping ref_clk_en low
  until after COLD reset.
---
 drivers/pci/controller/dwc/pci-imx6.c | 41 ++++++++++++++++++++++++---
 1 file changed, 37 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/controller/dwc/pci-imx6.c b/drivers/pci/controller/dwc/pci-imx6.c
index 3917e11dc632f..b5d1341a693a7 100644
--- a/drivers/pci/controller/dwc/pci-imx6.c
+++ b/drivers/pci/controller/dwc/pci-imx6.c
@@ -155,6 +155,7 @@ struct imx_pcie_drvdata {
 	int (*select_ref_clk_src)(struct imx_pcie *pcie);
 	int (*init_phy)(struct imx_pcie *pcie);
 	int (*enable_ref_clk)(struct imx_pcie *pcie, bool enable);
+	int (*pre_clk_enable)(struct imx_pcie *pcie, bool enable);
 	int (*core_reset)(struct imx_pcie *pcie, bool assert);
 	int (*wait_pll_lock)(struct imx_pcie *pcie);
 	void (*clr_clkreq_override)(struct imx_pcie *pcie);
@@ -817,6 +818,18 @@ static int imx95_pcie_enable_ref_clk(struct imx_pcie *imx_pcie, bool enable)
 	return 0;
 }
 
+static int imx95_pcie_pre_clk_enable(struct imx_pcie *imx_pcie, bool enable)
+{
+	int r = 0;
+
+	if (enable)
+		r = clk_bulk_prepare_enable(imx_pcie->num_clks, imx_pcie->clks);
+	else
+		clk_bulk_disable_unprepare(imx_pcie->num_clks, imx_pcie->clks);
+
+	return r;
+}
+
 static void imx8mm_pcie_clr_clkreq_override(struct imx_pcie *imx_pcie)
 {
 	imx8mm_pcie_clkreq_override(imx_pcie, false);
@@ -1449,6 +1462,14 @@ static int imx_pcie_host_init(struct dw_pcie_rp *pp)
 		pp->bridge->disable_device = imx_pcie_disable_device;
 	}
 
+	if (imx_pcie->drvdata->pre_clk_enable) {
+		ret = imx_pcie->drvdata->pre_clk_enable(imx_pcie, true);
+		if (ret) {
+			dev_err(dev, "Failed to pre_enable PCIe CLK\n");
+			goto err_pwrctrl_power_off;
+		}
+	}
+
 	if (imx_pcie->drvdata->select_ref_clk_src)
 		imx_pcie->drvdata->select_ref_clk_src(imx_pcie);
 
@@ -1459,10 +1480,20 @@ static int imx_pcie_host_init(struct dw_pcie_rp *pp)
 
 	imx_pcie_configure_type(imx_pcie);
 
-	ret = imx_pcie_clk_enable(imx_pcie);
-	if (ret) {
-		dev_err(dev, "unable to enable pcie clocks: %d\n", ret);
-		goto err_pwrctrl_power_off;
+	if (imx_pcie->drvdata->pre_clk_enable) {
+		if (imx_pcie->drvdata->enable_ref_clk) {
+			ret = imx_pcie->drvdata->enable_ref_clk(imx_pcie, true);
+			if (ret) {
+				dev_err(dev, "Failed to enable PCIe REFCLK\n");
+				goto err_clk_disable;
+			}
+		}
+	} else {
+		ret = imx_pcie_clk_enable(imx_pcie);
+		if (ret) {
+			dev_err(dev, "unable to enable pcie clocks: %d\n", ret);
+			goto err_pwrctrl_power_off;
+		}
 	}
 
 	if (imx_pcie->phy) {
@@ -2197,6 +2228,7 @@ static const struct imx_pcie_drvdata drvdata[] = {
 		.select_ref_clk_src = imx95_pcie_select_ref_clk_src,
 		.wait_pll_lock = imx95_pcie_wait_for_phy_pll_lock,
 		.enable_ref_clk = imx95_pcie_enable_ref_clk,
+		.pre_clk_enable = imx95_pcie_pre_clk_enable,
 		.clr_clkreq_override = imx95_pcie_clr_clkreq_override,
 	},
 	[IMX8MQ_EP] = {
@@ -2256,6 +2288,7 @@ static const struct imx_pcie_drvdata drvdata[] = {
 		.wait_pll_lock = imx95_pcie_wait_for_phy_pll_lock,
 		.epc_features = &imx95_pcie_epc_features,
 		.enable_ref_clk = imx95_pcie_enable_ref_clk,
+		.pre_clk_enable = imx95_pcie_pre_clk_enable,
 		.mode = DW_PCIE_EP_TYPE,
 	},
 };
-- 
2.34.1

