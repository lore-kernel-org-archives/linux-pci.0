Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798513644;
	b=pGWpwZDXmzZB6xRf1+ZeWx7p3M+vl2x2+FxfZ62j9mlNPaR3yWskBBRoNLOV8RbGHLXW
	 3LVCSARiG0/Mnx9k3/AmjWbZ91VYetjj3IB0vQIaB8iWHvnwjwFw5zKOn14OGBRrbYn6V
	 98L9lk6hcPJk6kqYUEiqT8nDaX6kXrpvqBd7JtFerkrFfbPebQHwIKn6fPczIIdUdUQPI
	 lmHEpkaOdcaWBb0ohgtf2CdiP9Fr+PZbvflqL48cKoopHyBB0vBWM8tlxTFrR0PHrIboF
	 wJ2ogpZYEMUQwXbMGmxqqxC1yfc8ZPLWyTCDuUB8lsKi+ADWUGhwFxPEqa1tnUkjK6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798513644;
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
	bh=BfitQNMrBpeVyEIgOdTqNi7Kwep1Zc8h+hz5rS6ELr4=;
	b=Qbiq3Un349I/8LzsfSBcLbSqDvfARaLre7WEo1j2uSThvohpDcN79XTc8F6dvSQfI5eG
	 ESkY7pb0CF4NNNFtva7CIol5Wn7j4fP2GCvpiwVYpvaiSwLlBUuuPuYPbhLAVw+EsG9T5
	 Hh0CPJbW0ruooI/KL0LMwbvlUH0ejJcHhg2xn2NBWDEp5M0MZzYUAvOB+HWtINc5Mn2tH
	 c+WWkEYMqF6I73pUSh4U7KqCC8vMeWvijYpYWjIfi7gTOM5e/r1lDNKP7ZAVxArxmn5J7
	 VhCjhR8z+KTK/1nG1wd4IegfefrsDHr/OnHuqJGIhdkHdsGxo/m0bdlQmO4Odi7R1Fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Zd6lrIhf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.11
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010011.outbound.protection.outlook.com [52.101.84.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C48F606A687
	for <linux-pci@vger.kernel.org>; Tue, 29 Dec 2026 03:07:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C48F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Zd6lrIhf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ssJweIRacp/nhIG0Bo+3Ec4L9EhbFKzM0Kj7cAWLVsl89lxfcZuc/tqeGM3XdqP7zg97o6fg4Ki/MXqRQu3zsb+7cABSH6P8c6HEWcUN6FJ3lw/j4VdmF1uX3HMHzDjl9pxGGW1IGwiPDbpnaU3iR9CqRuoE46bF5i+4SxT88B08EohVQXQ6XG46minaWwi++8g/ecM2aOlCt+vBgNRT66YNg4BWszEYi8UMxnN2+xaTZW/BuDMas4KbEFGftaqChgikMao4enpcc7Anji3Ks/fayo+SIuJXefj2pSxT4HzufSXIeUlWj0vvFfLIg86zv7vwxBaRPFLRAPwFGwyRPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BfitQNMrBpeVyEIgOdTqNi7Kwep1Zc8h+hz5rS6ELr4=;
 b=TVp4EmAIK5UlhMDdyNu6rywxZinDJCNRFI4soXskdb8PI/uKAECAUBhU6ML2WQ+fGL+4h1OYcGzxOn8qfz8O9hyCpo5hQ5ghU3MrstEktq9MYtqIjEuQYZd67fbYpz+kHiZI6wGyHMI754AtSf0yjVNJHMNd51oMJ25LZHRhia+C7R2YHdXuBUIJlMyuVqKE/MjCeb0JTlYTnqC5rRM7+F+49jj6c0DJ6DPUCZ2JmIENOMuppj98NwTkgC3ZSClZBXD/5UYgzeVrzhMIATFiQaiXL4yxKcuPrI06lDEYkE44Lz9j3la6YjpXlKXpfqHs6ufXQ5rmAx3yon0DHh7Zhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BfitQNMrBpeVyEIgOdTqNi7Kwep1Zc8h+hz5rS6ELr4=;
 b=Zd6lrIhfIk2EMZVKNd3KGfgHZyG/iC2D35Vb9oVO2XLINQ3YL4R27pyLaWZsfuRMpc+HfC4lUq/nAqtDvsWAAPmxmxXPwUrZwCN7X1F+eeWo8vNyhyk/7/4wMPPCGPp0cBLV0g1KiVz2VLTT+hY9r4P4hl7HyWqD6N7BR+g0iE1TTklMjNoFMJCQaBWDnwAwajfk7LinHbmHBCM1ViR81xQcCMuDGtU6Tydb0bUOumN1xrLqpvmNil7SIACW7NOGFwd+xc1vmFfi9218YMpkRMw1ymAt3jpdlgLmgICiyRm00EltlRnFFRubGIdr7ogMhbA/THr1aY/MC5C7QsfsMA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com (2603:10a6:800:296::7)
 by VI0PR04MB10614.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 29 Dec
 2026 03:07:19 +0000
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be]) by VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be%6]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 03:07:19 +0000
From: "Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>
Date: Tue, 29 Dec 2026 11:10:10 +0800
Subject: [PATCH v3] PCI: Release the WAKE# GPIO if wake IRQ setup fails
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-pci_wake-v3-1-a94604f0545e@nxp.com>
X-B4-Tracking: v=1; b=H4sIAJEkM2sC/22MwQ7CIBAFf6Xh7BpYFYon/8MYgxTsxkgbMFjT9
 N+lvdiDx3l5MyNLLpJL7FiNLLpMibpQYLepmG1NuDugpjBDjlIgIvSWrm/zcFDfDkpp1FzVlpV
 7H52nYUmdL4VbSq8ufpZyFvP6J5IFcBBcaeO8lFo1pzD0W9s92ZzIuNb2Kw1BgPbK66aWHLX5a
 dM0fQHpbzML1QAAAA==
X-Change-ID: 20261222-pci_wake-8b577929078c
To: Bjorn Helgaas <bhelgaas@google.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
 Linus Walleij <linusw@kernel.org>, rathodpriyank@google.com
Cc: linux-pci@vger.kernel.org, imx@lists.linux.dev, frank.li@nxp.com, 
 hongxing.zhu@nxp.com, Sherry Sun <sherry.sun@nxp.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798513820; l=3656;
 i=sherry.sun@nxp.com; s=20260723; h=from:subject:message-id;
 bh=1wz04u/EJUfslFnTYn10tge9s/75nNw39ZbR6HUSnBc=;
 b=h9gAg4Uck7Pba78LVUgT0X3l2tfWNCxDIul3x9JAz2oTzkhf8c1vUfGEDeT6+c0RTGpELgdgX
 LN+bSDEhy+uCJ70M3/eZnFlb996vQXn50NP49fVJhJEp9+9gMa/sabt
X-Developer-Key: i=sherry.sun@nxp.com; a=ed25519;
 pk=YnYnIFJ2l+5v951x9shBVfHhminNi+3LTfFa3PxSdnI=
X-ClientProxiedBy: SI6PR03CA0003.apcprd03.prod.outlook.com
 (2603:1096:4:285::8) To VI2PR04MB11276.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VI2PR04MB11276:EE_|VI0PR04MB10614:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3d54ed05-1377-471c-96c5-22ce822c562a
request-id: 95cba7e0-7cf5-4d70-d45d-08df6558d967
X-MS-Office365-Filtering-Correlation-Id: 95cba7e0-7cf5-4d70-d45d-08df6558d967
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|19092799006|366016|23010399003|1800799024|11063799006|56012099006|6133799003|18002099003|260925021311599003|260925021911599003|260925022911599003|261022105027099003|261021123027099003|261028144727099003|261026121527099003|261102123227099003|261026140227099003|261102130727099003|261009223027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	3G8pqSwMJaer9enEn/QjaMtSy4/UYzD/qXLswx79ZH0uhptYsGygKvo7quVnBtDbhmMrXjqUrTMP4VXBzW2QjPx6eKfacOfOKpZri66MgTKjuSS+qDf/mjXPQuA3qzglBoiF5/Q2GryM92fBMrDSHReLyMNcHnjUID4znqsqy7wjMrDx3vbNRU6Bvb0M+0Xgg338KjCOw08qNl4qqqmWHSKO/JHnw/ecr6hdp8wbS/FroV3rvMrqLVwBbKVOexE2PA8R9/G7ceLgh6djPjmS7A5QF+nVB5rK/TuvxMxtV7g490r1Dr+8lkCIAp2unVKGKPnNtehJx50uFYnND1lgYJAmTTw3KCX45XIJfQ2ldUxgEnE2FvwuDmk+Evj3+BiIJu77NulTC6QXmKQkjrXLEgzVKdoxHWdyOjNrjHWxmKFLehSpKQHUr8l1brfJcCyf9MSzb+oHmQSWzzTkxTVKLJg1EIhQF7XjkNA7c6dw+cx8uDY5jPiuyIPVX0A4qch26TUq9/a8Bv/N9zUHm2R+UYzd8c9PZ3zTboqmvHFnV0lz0/KZw0cq9nCtKbKsfs069NCyWY7d3a3Ea4Lb2KBGenoSbP6Nx4gHrCL0LVRvz3nvaXKwH5zhq6T/wPV02bPB
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(19092799006)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(6133799003)(18002099003)(260925021311599003)(260925021911599003)(260925022911599003)(261022105027099003)(261021123027099003)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003)(261102130727099003)(261009223027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VWtLeVNiMmRPR0sxSUZIZ3NIWG9FZ1pZQVNtcGNRdFphUXVHUkp5cDJ5SVQz?=
 =?utf-8?B?MUpDdWp4Z1lzMmc2U21pY3dOZm45N05OUmVtR0tvMExqeVZzNXFEdXJsRElj?=
 =?utf-8?B?NEtPZUY5R2JEOUx2eXVOaDhRaXRRaElLdlZCYnNFSExpcENxdVZsOCtDeTJn?=
 =?utf-8?B?c0lZQXRxNFZENmROaXlDbmZJREJCZzJpaGdLUXV4b3FsbStyNk1OS1FKYVBk?=
 =?utf-8?B?WEZzbWhhT1RrakRpRUdlL0N6V3g0UE8yOGppN2FMcHlUUmlCcVIyVExJdnhR?=
 =?utf-8?B?b3V3LzNNNzh4SUw4K0R6bW4xQmtmY3pZM09yUXY5OWIvRWh3QmgvUzR6Uk5v?=
 =?utf-8?B?ZmhMZGNzNXd3cFFxdk5BWjJWYXlZeHdKK05qNjFoQS83bDZweWIva1ozbnhr?=
 =?utf-8?B?WDAzNjEzeE5QRzNGT0prSVZFYXJ0a3U2VlRTQTZCN1g5UkVSbWp0R1JUSmt5?=
 =?utf-8?B?RUVMTjZYQ0hUaFpCSlVwRFZXcGtoR0RSSnZvWVBoNU83TTVYWWRZTGhvd3JH?=
 =?utf-8?B?NkR0aUJEejE2d0MxaWpDcklIWTlERk4rNFBWbEd5STBOeU9LWXFCbU1Zd3dC?=
 =?utf-8?B?Ykl6YUQrME1UVFJCOUx5bGt0QUxlSlRDamt1aEJDT3gxNVNMc3o2RXViT0xT?=
 =?utf-8?B?TEQ0Q0RROGp0YUpQZEI3dXM3Ny9hODFEYmdVYWowK0gyell6UDVmRDNPNWtE?=
 =?utf-8?B?QjJvY3B2SGp3WEMrYzVDSi9talpkUHBpWWxHbC9zOGdDUU04MzhzSFNnOW1k?=
 =?utf-8?B?MXZIMFlNcjJPTlBFTHYvVjJGNlFnQ3NJS1gxU3pORE9taVMrZFdvTEtXYkI4?=
 =?utf-8?B?b0V0blc1TG9BMjZKWkt5aFMzUThyR2tndTEwT29qWUcydGQ5RitrWWxEaDZo?=
 =?utf-8?B?TlRyekR6QVNQVnNCR1lyKzQ2YTFtay9JUXorMWcrOFZ6QWxTbzNMV1pCK01k?=
 =?utf-8?B?RU9iZWhlRGhFaC9lZ25TdDhWa2R3dDhyeGExVDJIYVZ4Nm5QRlpmYjhFUlg4?=
 =?utf-8?B?aXYzOTMzMmNHeCtWME1teFAvVS9PQU1td25DVSt0MEdnUjMraE1hbUkxS1JI?=
 =?utf-8?B?SHFHRDh2Z2FQbTQxckdmQnFBTzBCQ3IvdzRwaUU4N2o0K2N6Q21rMENGbGFr?=
 =?utf-8?B?a3FHWmljanNDR0Zwa3A4VWVlMTg4NHNqZCtnUHFnMlR2enBuWGplZ3JzcVI3?=
 =?utf-8?B?Q1htMEpEUGZGTTZJamlTbURBVVFIQjhyWTdwbnhNK2haRkFRWC9XZXNLQlU2?=
 =?utf-8?B?NHBRdEdkTHdMNGh2QkY5alpVTkQraHMyWmExQjJrMW5ZakpVQlhHOWliUHA4?=
 =?utf-8?B?T0ZBOHNpeHNnZ01DR2hDSW5QOVRpb0Z2SWRjbW1raFBieE1XUjBSVHIwbmNC?=
 =?utf-8?B?UUdEM1g4MFhEY2pDVlFTZFVjWklRMUVLb0todFBkS3Z3SUZaZTY5YlV2eGpu?=
 =?utf-8?B?RkR4cmNkc0tpbDlKNkpPZTluRnBaY0IxOEFvcmpXbm0yNEJsMkdSdHNuUkoy?=
 =?utf-8?B?U09FWWZtTlNjTXlLRFJPNW9ERVM5R0hBdkE0MzkycG14d0xiY1JBSitjRjRU?=
 =?utf-8?B?RlZIcVdOODVxaTdwbEpORUduZkNBMXlySjZBZXN2QnRJNDVDcU9Oc2hxczd1?=
 =?utf-8?B?NjduK2xOclVvK3NxRjUzZmlhZGk2cmpiRWc2dWlBYWF5TVRxUVJkaGlyMzJW?=
 =?utf-8?B?MmFmMHExUGFSSmNMWWFlcytXeGxpNVNHejcvNmdIZzN1ZXN0Q09QOXFsd1dw?=
 =?utf-8?B?UEhlMDhlanR1aUE0aXo1bUFUVjB6U1VVdzZnUFh3RlV6aTZpcjhPU05waVFT?=
 =?utf-8?B?QXpKNCtBV0ZudGc4aUdNU1JUaGkwVGJBbTdCUnFBeTNYTVZjL2tzYlJiWW5i?=
 =?utf-8?B?TERGQVdXV2Q0enU5L293UXdyV2wzbERya0h4YWxHbUJ1ck1IMmVLNHFDNVlt?=
 =?utf-8?B?bHltcVBJM3lIYmg0UmU2RWZHRlJtT0tYTk11Vk5wS0YybVBxR0p0YkxjVFU0?=
 =?utf-8?B?czFqczFjQVJPT2lxb1pTN2RqSHJiRTN2ZElOYzNLQmFyL0VQdi8xYlJ3YUdZ?=
 =?utf-8?B?R2tSWTNaUkxGQVhpMDcxY1pBdmh1QlRjOU40cmMrQU5sWmR3WjBFTXBlQ25x?=
 =?utf-8?B?LzdjOVA1TnB4MzNQZVhnL2w1SEZUbHlJVTAzQUwwT1F3aXRwL1BpSGpQTith?=
 =?utf-8?B?VlFFdkdSNGZlN084WXdDV2Q5SE9VR3dqRS9heE9ZRGxjVDY4Ly81dzljVEp2?=
 =?utf-8?B?TG5BRkRRMms3R3hSNW9BM3RsWWJtOUJKZDVZbzZOLzN6dVNRY2l4V0pRNE9j?=
 =?utf-8?B?UGlGbFFuR3lPQjM5dEM5bWtlYWRkakxwWlNWS2ZIanN3VTlKaVhWU2ZEd0Nv?=
 =?utf-8?Q?Rzc8SVmApRhVQ+xVIX+H8n4cy33xrxZSBtIW/?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 95cba7e0-7cf5-4d70-d45d-08df6558d967
X-MS-Exchange-CrossTenant-AuthSource: VI2PR04MB11276.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 03:07:19.4644
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rO20H67olbupQDTXpF6EQNixIb3MS4RCmHOm4CWoFktZUv4n0Ut4jTXSdlQ8rTPREuY+ziThrqRrIF3zcMRMP7QMtFuFys6gVodcNdH6SM8KRAYAGKlnRcxH33Ryh+WU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10614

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
---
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
 drivers/pci/of.c | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/drivers/pci/of.c b/drivers/pci/of.c
index 03181e472f77..87882bd5a14b 100644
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
@@ -636,7 +637,7 @@ void pci_configure_of_wake_gpio(struct pci_dev *dev)
 	struct device_node *dn = pci_device_to_OF_node(dev);
 	struct gpio_desc *gpio;
 
-	if (!dn && !dev->wake)
+	if (!dn || dev->wake)
 		return;
 	/*
 	 * fwnode_gpiod_get() may fail with -EBUSY (e.g. shared WAKE#), but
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

