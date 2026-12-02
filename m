Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.189.234
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796213230;
	b=fAiFrqYl7Pqmi3TOSgA/Ie7fKTWMVxO0UnEiGLbznSfdmHpfemXHLJEAiP0uAxBY9QGN
	 wLMauXwWjVwZ2j6Psp/14DK5afDiZQvisO1S/iMKljmHXe/PoEq3S8hX1SSNTBQ44LSan
	 RxvqyEN4rwNAnIiyIaeSIHscYE+POAKYTCm0gCoEkTTCckuBkZnijgt2zlonXgxac7QIW
	 0Db90JxAu83WgzjLy2/kxEoFjFVjO9LzYhg75WCATQkkQjcGIfKPCHmEhsfWQZsHrMF7q
	 PWXtEacIp0jIWiYi4m03wrwvJDVSb4bxX3AiQlk02ysGs4n8uqbEOax8zyO2sgGM2Xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213230;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-MDID:X-PPE-STACK:
	 X-MDID-O:X-PPE-TRUSTED;
	bh=SksrYdNz5d7s71mTq9XlDB9RdXALvnrUAqfwdyJUha4=;
	b=WjBT9qR5wj7MKqnnqR1aik9PxbuJE1Je0PlsD7MkxwjFStgx8gDT2X9Vm/P3CGbmCVC7
	 yEk7XX5YsK2Cld3d1Y4uExxaZjqR4MK3WGSCAlbVSSveC6REyLp8LhMdrd/p2RbJyGPve
	 dkHNwqTyE55gkp7C1yi2JvFgRU9UhAMUHXoMkwBsogblmktSSJ0+jIHcQv8tp8LLY6Jbi
	 k32SH+L69+0Cb4uwMOnxzdSzxV4juNBzYv9C+d+t/4pu+2qcLCW62kkXPD8q5D+nCSJl7
	 yHIenIbyhqeX0NZmahaXzmOo9RKRqpAbPucLz2kSy2qQPA+exFL9M9N0/XCYu/AKWFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=lamco.io;
	spf=pass smtp.mailfrom=lamco.io;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.189.234
Received: from dispatch1-usg1.ppe-hosted.com (dispatch1-usg1.ppe-hosted.com [205.220.189.234])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A9C606A697;
	Wed,  2 Dec 2026 12:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A9C606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lamco.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lamco.io
Received: from m0423495.ppops.net (ip6-localhost [127.0.0.1])
	by engine.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTP id B68616005D;
	Wed,  2 Dec 2026 12:07:03 +0000 (UTC)
X-Virus-Scanned: Proofpoint Essentials engine
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11020083.outbound.protection.outlook.com [52.101.56.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-usg1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id F04E82C0073;
	Wed,  2 Dec 2026 12:07:02 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O3ACtJBoc6tdivlfulc0Et99/oz+s9qdqAxO7B10ufljw40kc+DnZPNRTLNsDVHD4t0o+QIJqQmSLy025nFVq+FGO8KwYIK8YoMGPvFUlRhP8nA9tvrsOhp3L4695Vf7mdCbxJRM2SgHRPTkCG8N7P9kYfSjqHeuuC9Vmzm7FV8tN0ImSvgF3FboHDgFAd430G4zkTcRQDs1ITzuqCNFArtp606hbWxY1uiZuzDmWhIWlYUt4Bue2sz07othV0BhZJ0nqx30P26nKXHOP1DHEyx2tThx3iLdofEQMfN+Q2N3al3942jv9thmgG5krnL9h1YI1msdKIAILzp8gu/wNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SksrYdNz5d7s71mTq9XlDB9RdXALvnrUAqfwdyJUha4=;
 b=V7qOHo5UkTF5BZU6RMNyjUJf76bEoOKdDnWDYNk04b20Ne1Mezcy/8mseuzSI519+36eo63+BKWZKglQu17xIA2kZPLBiKGVFGbbQ7zsrkbA4qeHDOP8MQ2kX2KCVB/KV4LMzBmTH7/187w/ZMIewoiOyjevNfNmtYxdJGAicAEPPAWokhoFVBfJOA10gwcm2rk/r+SgABj2I3A2xYPYbFyWvhV4RWX4kC/vobRq0QCdDZD16FcMjgN40IT5BJOUsnmP9VV8EjbNiaaaT7kohDbdSKQ6vv/ju0QlGSelr5ZRzUOHa5g5W9+g6Y8kXnRzzNycttKE4TKsGzMjNw+ZGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=lamco.io; dmarc=pass action=none header.from=lamco.io;
 dkim=pass header.d=lamco.io; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=lamco.io;
Received: from CH0PR07MB9822.namprd07.prod.outlook.com (2603:10b6:610:190::5)
 by CHBPR07MB436237.namprd07.prod.outlook.com (2603:10b6:610:426::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 12:06:59 +0000
Received: from CH0PR07MB9822.namprd07.prod.outlook.com
 ([fe80::87f5:6b57:7b0c:97e0]) by CH0PR07MB9822.namprd07.prod.outlook.com
 ([fe80::87f5:6b57:7b0c:97e0%5]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 12:06:59 +0000
From: Greg Lamberson <greg@lamco.io>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
 regressions@lists.linux.dev
Subject: [PATCH v2] PCI: Don't move a window's start when it holds a
 non-power-of-2 resource
Date: Wed, 02 Dec 2026 06:06:54 -0600
Message-ID: <179621321433.1105012.12699444202985653339@lamco.io>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CH0PR03CA0293.namprd03.prod.outlook.com
 (2603:10b6:610:e6::28) To CH0PR07MB9822.namprd07.prod.outlook.com
 (2603:10b6:610:190::5)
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
X-MS-TrafficTypeDiagnostic: CH0PR07MB9822:EE_|CHBPR07MB436237:EE_
X-MS-Office365-Filtering-Correlation-Id: cbe532f6-cead-412d-9f21-08df506cc434
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|10070799003|376014|1800799024|10067099003|56012099006|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	WhsjkIsVonJAQfuFpvms24G1iA2+868k/uWG0/wvTYp/EAxqOUDK7oK9/bIt/zHCL1qtKl0HqQcs+GzVUWiAJ5dKw3RaRbbVXTauFGTDpyJkMpGvuYiIaiLLR4s8pWaWYKv5A+R8HDM3DmeDoe5rqXacopeJjaXobk4qtIfDH5IBkehblEIrFs5PneVKsQWwG+HwmCvyPGAaELUDMoHGuv1hoPy4JEfMmiL49frjcz4n6H8HpnIAdFerBlrrP5W2g4H5iuUF9R40WTqs+MfBxfdU9HdZIrEMneGGDRyNF6t6zi7Gtl00BjW81AcEccypvJFnw5ccyd+F43//c4qpN0mUo5T2pv27Q8TAh0K0D4NFJmmawuXZ6QwGMyC+gQR+p/uZggsRfkYF2d5Z/i4BDQdRXUjJlHpjXkAL7R5JB8Rk5RybVYKHPDJ1HbztGnKO2hcvJOVT4IgX9WMcFBZe0KIWTOKKoa9VA5jF5uG4zfITqps7rhbmA4pTKqenK6szpKW7N/5FOKNrGe9YhGoFom4LUUTp9MRAlScmWpQatJN/gN2URzQfRz9Qgn5jFuL5Gq7Qj4YxJQM8hkzKKVGGjydfJ8Mgj9oqDmFtSE8FsBvYv9WxFySyXqaCPY92gSrj
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR07MB9822.namprd07.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(10070799003)(376014)(1800799024)(10067099003)(56012099006)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(18002099003)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dWFUbUk5V1lUOTV2T2ZuVzFiZkd6STl0TW1rWGprZ0xaVktmSGwxSDlsSjZx?=
 =?utf-8?B?ME5hN20rMVFIY1hKWGpCaSt4UEpyU3M3N2xoaURVQXpVTUQxWXBBWm1YcnBF?=
 =?utf-8?B?d2w2aklhSllkSzQ1TUl4TFVmcU9YL3ZUaERDWUMvNFJFaWlkOUpuY1FFQUZ6?=
 =?utf-8?B?ZmNDOEE2TzhoOUFKVXZ4cWRuanovRFZwS0hUTS91ejBsQkNPRzAvRkJ5azE2?=
 =?utf-8?B?YVFCWjdwdVg2anR2OHU5cVNQRDlzWWI5RGl5RFJ2WHBKRnJYYitXbWhNVkFz?=
 =?utf-8?B?WWFlRmdsU2F5S05GWkRXT1hiYnJNY1RvckV0UTdzVjh4cXZDdy9ObTdpU2pH?=
 =?utf-8?B?djQwQU96QjdoNDJyV3NhWWVvM1hWU0FIVGxkSHN0QWc5dnJxN2NHSGdTcDNG?=
 =?utf-8?B?QTJucVQvQk0zbk1IUmFuZDAySElQbTBEV0xZYTIrN0ZpQ01uU3Noa2N3bkJr?=
 =?utf-8?B?YTJSUGZmM1BUZjY0S0FZUUt5emhNd0NoM0pBbE9POUxQRCtleGVVUnRoZHRC?=
 =?utf-8?B?UEJOM2F2RjF3NGRRNVZJT0RZa3k0S3k5bTJFc2NXdmlRTnNDNkZyWGcxdjNo?=
 =?utf-8?B?ME1RNTJiYjhRdVhPNzRyQTBWRHMxZEJVQVNJTjBpVVVieDJVdGx2UjBKeXFs?=
 =?utf-8?B?TjhlSitJSEFhY2ZzaVFPT2lvYUNGZU55eXpsTXJWaW5OOEdlL0t5bk5jNHk2?=
 =?utf-8?B?VnRiekhMaWFLZ241c0hDMkUvcDBBUmpyWTFtMmJnTmZVNzgrYkRGY1NPN3lw?=
 =?utf-8?B?bVFiNW5xYmthS0pGRkszTHp2MW9yQ290dnJzUHh1NFAwS2Y4ZGdCWXh1N012?=
 =?utf-8?B?U1djRnNEbkpKalFRaGpEVm9FU2I0N1BleGdMc2tQbnlCbTRpRTBUYzU1TG5v?=
 =?utf-8?B?WjB3TXhHOW1EOThVaWpyOGkxRk9DT3NRYUs0V1ZvdWcrMjBndXMrUFdMc1FV?=
 =?utf-8?B?VjdndzRhTlk2ZWNKNnFQMkpOdU1tbmRBenE5WW1Lb2laajVVVndrd1VtRkdp?=
 =?utf-8?B?MTdkelU2czU5TE94UTBMT0xTZ3RUcHlUTTdUQTdiUU5wY3JtbTZ0VTVGK3NV?=
 =?utf-8?B?cWFlZ2dCYzRsUk0rMzBOeXBaakFDVUJwREdTWldEZFMzUHhlRjVWcjJDZ1RI?=
 =?utf-8?B?RXFvdUVVQmdIU2taaStrMWtjMTBEK2xmRkZ0ZlA0WFlvNEJidHMwa0xEZXR4?=
 =?utf-8?B?WWR4UWNrUEJmMzVMa2FpSzZNTmZkbUhWUENQNUJyVjcrcG53dlVKRWlXMFdH?=
 =?utf-8?B?eUFsODZMNzl4MEp1WG1NUWh2YVhPNUp6R3QxU3ZSREI1MzFUMDRoVFlzcUpK?=
 =?utf-8?B?aVlzSHpIUDd4VXdNb2pINkFnTHRnc2YwU1NTcG5lekVuamRSSDJITmZ3V1JS?=
 =?utf-8?B?ZEJCNlpuT2RsZVcwK2xzay9JUVdmZEhnbmxnVVMyWURIVXNNdGdJc2cwYS9D?=
 =?utf-8?B?bGY2My9MTjRNY1phZ1IwQ1NuQVhZQWRVZW1yZlZHL1ZNZUpDVjJ3UkNWTERM?=
 =?utf-8?B?MUUxV2VtVnByVEtnd0ZzanhJOU1OUmZ6UHZJdWp6ZHJXRTd0TDZUR2M4bGhW?=
 =?utf-8?B?WWc5UVJNNE14bmZlL2pkK0JodElKODJPM1JFWnJnak5uclFMZVpaZWdSaitW?=
 =?utf-8?B?YW5PT2ZjNFF6UWlsc1gwZUhtNms4WS9vZjgrN2lXb1JzMzZnRkdnR1FjSVJS?=
 =?utf-8?B?cUg5TEJCOGMwSkdWL1VqS1ZOdlR1S3hGd1JuVHRWZGFxWk5wR0dOY3gxUnhz?=
 =?utf-8?B?Wnl5aE9yWklGYmJJK2VIRklJSW95MHI0T21ORDVlSGxsYUtYMG9tN0hObGNX?=
 =?utf-8?B?bUhkbDMvc09TTE9vS1hIZHJzcFIxR0JqYVQreGZQbEY5SGhMRFM1azA3dnVV?=
 =?utf-8?B?SlVBLzFiM01rVUtxNklGeGdheWY2NTdqNkpFV095TzdjVVMraGpzQXZLNSsr?=
 =?utf-8?B?T3pzT3ppRmlhQ2FDbElZdDdrbDF2aVZ4azcrcnoySlhvZjF5cWUwTTVIWUlL?=
 =?utf-8?B?dytQVzFhNE1xSFVZcWQzVFFSdTU5Vm02WVNKZFFoSUp4dUNwV3F0ckRyOFBI?=
 =?utf-8?B?NnM4VXF2d2gvaGNiYUZ3Rm5QQ28rVkxYcWhRKzB3SmZURGEvdUd3T3FSc0dy?=
 =?utf-8?B?WnFxMWVQVUc5STY3a2x5dk00L0hTbzY5WVA4ejVaMy8xTWMrUWh4TW8weEhL?=
 =?utf-8?B?MnRlR05lMHI4am93cVlXMTdhSnlFYjdMUDYrRDd2alMzSldEWVl3LzJlMVk3?=
 =?utf-8?B?STdEVE9vUkpZdTZVZnI5QTdSNWd5WEI2OTZ4KzZtTTdRbk1zb25qcG50MGx2?=
 =?utf-8?B?Z3JDSUtvSlFQTlowK1pkSlBxZzJSTWhRcThCeTRsbEEweGZ6d09EUT09?=
X-Exchange-RoutingPolicyChecked:
	o03m+QdTBT8lOH+KAydpyUPLFrYlPUFILysxcT2/g6fCp3alyAi5ewfuDFtRoLSW2L0VzTuqMzqsJSBek2NlNNR4dfRyiNiP0avyfMaFhwM0VFxQ1xBmHUzIuv8HJeq5v4nurEU/xEQVV+tsQuuDyWBXcbzOVjFM2OpE3/o1QlbbgKezXcyUqjlAeosh+67r6qgh5D3xbFlgbzBT5Jqw/sInSTlhkcMSH+/EprTmINS84frV/pZYrnELzS3yVwgm80QnXuKP01Y0Dgte63pIzuLlS/V1QOl3VmkEZ/DbNZu6MI5HtyJW64XMEI2O/+R3lw8Wc5gMuM17pa9xTBmetQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	9EqplE9a7umxfvMK4Pskg960eoYcTz7neBgtVP+gtNuITzxY/1FCWJGP+pWdO1xH+DwuzpCdT0zSQ8mT5/zgfk18UzJc3OH9NkfNVIZ3C0nN4X9Qr/chcfi2RVgb56Mokd5hA2BbNcPcb1jX8AwTHM110qrhadsBTyLNRDesdZqxJSZxiTuzpPA0q+6osOUAz/uG/jGpwr3glXfuz0RgQt+D2qQWhyh25vmAqDiP0xiCdf4tcEs+kizw6YmzhKgjy1Dn+T1UtQJFCefXSr1LTNcqLssnSgPbuw9Kg1QVaZrJ82ak89rOTYdpAyZNJR1dNU9lUwwHYZMIqgt5X9J29YlWK1jhS1FMy696+OCXImWUUwxO5lXzKHMJFKXJLgTTEaYWYsAFgaV4JPHeCnDb5aNOBo7+4dSVjrSp90fEraBgw6TNESvgpSR6i/Mm/mP6GoILJLxig0nM0+nJSqjcY9jGzbyrwpXvZCUhk9SYpuwOZ0exMkxeSW+n1Uamg0xEgm4C2n/sZs9gKLcdpCqg5gx0gqyV84+OAtmTtVVMAO2tdntsmv6roXLX/+ORCEZlOldW/073RE2hrxFqzvVVy865AWJTdc4H3Kgn8wR9U2A=
X-OriginatorOrg: lamco.io
X-MS-Exchange-CrossTenant-Network-Message-Id: cbe532f6-cead-412d-9f21-08df506cc434
X-MS-Exchange-CrossTenant-AuthSource: CH0PR07MB9822.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:06:59.0819
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 41970caf-9d15-4ba7-bce3-02b104df56b0
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XOhKR775pquIMyZ3vzR5qbGgf0YfnVL9I4W4zk0ykQHnTh2+5wE4a+5fgPfD/+yJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR07MB436237
X-MDID: 1796213223-bhE7doh8Ib2a
X-PPE-STACK: {"stack":"usg1"}
X-MDID-O:
 usg1;us-east-1b;1796213223;bhE7doh8Ib2a;<greg@lamco.io>;d5d2f66e84e8b4dfc0a4e4ecd43d31e5
X-PPE-TRUSTED: V=1;DIR=OUT;

pci_align_resource() moves a bridge window's start down by the part of
its size that isn't a multiple of its alignment, so the smaller
resources can fill the space before the first aligned address. That
relies on every resource below the window having a power-of-2 size. An
IOV resource is the VF BAR size times TotalVFs, which isn't a power of 2
unless TotalVFs is.

On an Intel Arc Pro B60, BAR 2 is 32 GiB and each of the seven VF BAR 2s
is 8 GiB, so the window needs 88 GiB plus 128 MiB, aligned to 32 GiB.
Its start is moved down by 24 GiB plus 128 MiB, BAR 2 is placed at the
lowest 32 GiB boundary in the window, and the 56 GiB IOV resource then
fits neither below nor above it. Since v7.1, enabling SR-IOV fails:

  xe 0000:03:00.0: not enough MMIO resources for SR-IOV
  xe 0000:03:00.0: [drm] PF: Failed to enable 5 VFs (-ENOMEM)

Keep the aligned start for a window that holds a resource whose size
isn't a power of 2, directly or behind child bridges.

Fixes: 9036bd0efcb6 ("PCI: Align head space better")
Cc: stable@vger.kernel.org # v7.1+
Signed-off-by: Greg Lamberson <greg@lamco.io>
---
Changes in v2:
- Look behind a child bridge window even when its size is still 0. A
  window that holds only optional resources, such as SR-IOV BARs, is
  sized 0 until its own bus is assigned, and v1 skipped it.
- Test the size as a resource_size_t. is_power_of_2() takes an unsigned
  long, which truncates a 64-bit size on 32-bit kernels with
  CONFIG_PHYS_ADDR_T_64BIT.

Both came from the Sashiko review of v1. It also pointed out that a
child bridge window whose total size isn't a power of 2 can meet the
same pattern. I've left that case alone: Most windows that hold more
than one device aren't a power of 2, and keeping the aligned start for
all of them would undo what 9036bd0efcb6 is for, which its message says
is sometimes required. Ilpo, you'll know better than I do whether that
case needs handling.

v1: https://lore.kernel.org/r/179619168710.49678.17788537403657229665@lamco.io

I tested v1 on Proxmox's 7.3.5 kernel with the patch applied, on an
AMD Raphael board with the B60 behind the card's own switch. With the
patch, VF BAR 2 is assigned at the same address v7.0 gives it and all
five VFs come up. Without it, the same kernel logs the two lines above.
The v2 changes don't alter what happens on that machine, and I haven't
booted v2 there. v2 applies cleanly to pci/next and mainline, and
setup-res.c builds with W=1 without warnings for x86_64 and for i386
with X86_PAE.

I used Claude (claude-opus-5-5) to trace the cause and write this
patch. I've reviewed the change and tested it on the affected machine.

 drivers/pci/setup-res.c | 61 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/drivers/pci/setup-res.c b/drivers/pci/setup-res.c
index 376f09630a4a..5c86a680db89 100644
--- a/drivers/pci/setup-res.c
+++ b/drivers/pci/setup-res.c
@@ -260,10 +260,60 @@ resource_size_t pci_resource_alignment(const struct pci_dev *dev,
 	return resource_alignment(res);
 }
 
+/*
+ * Whether @win of @bus->self holds, directly or behind child bridges, a
+ * resource whose size isn't a power of 2. An IOV resource is the VF BAR size
+ * times TotalVFs, so it's a power of 2 only when TotalVFs is.
+ */
+static bool pbus_window_holds_npot(struct pci_bus *bus,
+				   const struct resource *win)
+{
+	struct pci_dev *dev;
+
+	list_for_each_entry(dev, &bus->devices, bus_list) {
+		struct resource *r;
+		int i;
+
+		pci_dev_for_each_resource(dev, r, i) {
+			resource_size_t size;
+
+			if (!r->flags || (r->flags & IORESOURCE_DISABLED))
+				continue;
+			if (pbus_select_window(bus, r) != win)
+				continue;
+			/*
+			 * A child window that holds only optional resources,
+			 * such as SR-IOV BARs, has size 0 until its own bus is
+			 * assigned, so look behind it whatever its size.
+			 */
+			if (pci_resource_is_bridge_win(i)) {
+				if (dev->subordinate &&
+				    pbus_window_holds_npot(dev->subordinate, r))
+					return true;
+				continue;
+			}
+			/*
+			 * is_power_of_2() takes an unsigned long, which would
+			 * truncate a 64-bit resource_size_t on 32-bit kernels.
+			 */
+			size = resource_size(r);
+			if (size & (size - 1))
+				return true;
+		}
+	}
+
+	return false;
+}
+
 /*
  * For mem bridge windows, try to relocate tail remainder space to space
  * before res->start if there's enough free space there. This enables
  * tighter packing for resources.
+ *
+ * The head can only be filled when every resource below the window has a
+ * power-of-2 size. A resource that isn't one may be larger than the head and
+ * still need its own alignment, so a window holding one keeps its aligned
+ * start.
  */
 resource_size_t pci_align_resource(struct pci_dev *dev,
 				   const struct resource *res,
@@ -290,6 +340,17 @@ resource_size_t pci_align_resource(struct pci_dev *dev,
 	if (empty_res->start > start_addr)
 		return res->start;
 
+	/*
+	 * @res is the allocator's copy of the window, so find the window itself
+	 * among the bridge's resources by type.
+	 */
+	if (dev->hdr_type == PCI_HEADER_TYPE_BRIDGE && dev->subordinate &&
+	    pbus_window_holds_npot(dev->subordinate,
+				   pci_resource_n(dev, res->flags & IORESOURCE_PREFETCH ?
+						  PCI_BRIDGE_PREF_MEM_WINDOW :
+						  PCI_BRIDGE_MEM_WINDOW)))
+		return res->start;
+
 	pci_dbg(dev, "%pR: moving candidate start address below align to %llx\n",
 		res, (unsigned long long)start_addr);
 	return start_addr;

base-commit: 647e1e846730c6aad27e9b858df292f5d4377f63
-- 
2.47.3

