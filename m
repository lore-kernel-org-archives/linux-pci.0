Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796377881;
	b=djj23H/aPS3OsvCWJnoDekojs2ncfsZd+x7jTPNGJGzI0q+fGxZi10G2fo+NIKZneiXk
	 NhoVTGs2mE4rjp6HGjP8l3S4Y0lx+6XDADmqFUwr5PejIN2DCLURaT9gLw40Vn56uUK4O
	 BmLeCyctEtM9FAfDDmkEwK+KHAK8Lhvl+7uN3KKzxSg8s5h5P2w4KmJwL77OEWyOejMEz
	 a61I+XC5+coWoL6iGiD4/Plj0WTwdOFAxdjXEsEmLfQmK0IIVeiTtGYkeK6afepnhofVT
	 aaSqLm3g3tsOCeBSeysZST2KPuyoQQQ14RVgM+jzPUypWbEwF2vpfdkyxgn3HUzPaLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377881;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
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
	bh=H0TAYqibr8KrlSmAYpi/n2nJs5mAxV09NRxkbzJCc8k=;
	b=XLemXiZcQ2PPUu0EBIY+7Gh2lHHFN23Ti4j1gs9y7umoQPNOUQuLoXVWT2JKBazsEgNK
	 tYBWBi4YgvJRg4BZwRLD8PRkPAQjjTFxXNTW8NISg6XJMkdSYESCCqvSZVMStpRFPiwTo
	 i+/3owrtYTfp3QWje4Lu6Vr3qB32bJcOl4RSduY1B/rIfGKuvdB9KmnoLfWLBx58vWIwm
	 R9jMHdBhMqwozzN1GGtajbnyk60BW4fMCReBvmT17JV8EIYee1e5PNUEXJkAQVY33Yvvp
	 kYWJg/gVk5ZhjA+CwpDiUHjp/CGZKmw4GFw0gIxisU9ZSMXf0TMFjxJnIjon1WsflTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=GPTRIU5F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.56
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010056.outbound.protection.outlook.com [52.101.46.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC6B606A322;
	Fri,  4 Dec 2026 09:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCC6B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=GPTRIU5F
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J4POPX3ECTp8OSYODWXszQUZUqUn5mPhBjuuGOCCUVC3GelZV6SOn8Xb9xsNRbDxlEjMZmCbkGWVMFs70FXsG43zMFKsNUbi+rLWp7ysFI8qTVJzjijT4xHPAmyYlnohLXEELl0cZltRIKsi8VDnbmuC8+EMv+hM3Poc6mmOMnMtJnFdJ8VQrTbhZScnZaUsMvNj/yyW0xz+Z2vBrbu+Kc6gkGznMWHYpA3fU6gCdlWW9c1qzOy2CUl1TQ8aKeO1noI7ofFYUlaIZzC56RyoYBqm9HgO3nKLG9nmEn64bXjNa+lAjSwso867RVl1Wd6wnP7PQ+TEAIzOYpcMC+vudQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H0TAYqibr8KrlSmAYpi/n2nJs5mAxV09NRxkbzJCc8k=;
 b=FT+2UK1fOBH3NT8qhdV4Wega3+zfKZyaFFE83AbhXyq96ucu98crWG9iUrESgnG5+kiorXe4mVgevCwmGDqdvDvXbCRelFz5E8QCzqqiQ3a3s28aOYc2+xl+ivXzfr9LflsMl+z5Wpa/9eZ7hHbZhsgiVFa3/hItb0opT4Tq32u/1aqQ54m1gGWnGwQskqDpeSc+YH7JETxV26+amrUie+ovHq2jqP3wX+a9dPoXMv91P1wsPwMOn+pdCDIqzZUUN9ufmthSQ8QhC819Fxc/4EzVg+Lq6mOM0/5uTA0o8xCyJNdPM6oP1I3wI2MFBEx3uN3zjjxq1Sz1G/10Hg9tNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H0TAYqibr8KrlSmAYpi/n2nJs5mAxV09NRxkbzJCc8k=;
 b=GPTRIU5FuAMCgintg7JjL0+Ym85Y/SvtSnOUfwq8z9kga1+39g2yDcqPDzfT00xFTnT+9YpZTSAICHoySmFuvuXuLVnAjR2GZfLZBHxd9IGMhBno9Ee9UO20WPLgRRZRkBzSoXmat/qIO3TiwAlIBrmcuMJfjmaf+lZQMGKjr3UERLAMQWDSvFXtnkGBN40V4ayLeeESEKOcuZKCkpUOLtKJC3NHHnN88DdR3fVCjzOwYCwUPppVA/vXq5ODoD4Sjkl74rqX5n4I/xmU3qhfTNIrJ6MksZUOdDNeCYTu+fihTWSVo5FDOmsJS18ZhA8DTWI3YXdkqk1CHF00KRuitw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SAWPR03MB989178.namprd03.prod.outlook.com
 (2603:10b6:806:4d3::18) by BY1PR03MB7875.namprd03.prod.outlook.com
 (2603:10b6:a03:5b1::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Fri, 4 Dec
 2026 09:51:18 +0000
Received: from SAWPR03MB989178.namprd03.prod.outlook.com
 ([fe80::433c:5b4a:9497:d73e]) by SAWPR03MB989178.namprd03.prod.outlook.com
 ([fe80::433c:5b4a:9497:d73e%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 09:51:17 +0000
Message-ID: <0b7b2629-1a31-429d-bbce-dc1062b8e211@altera.com>
Date: Fri, 4 Dec 2026 15:21:11 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] PCI: altera: Convert root port IRQ to a requested handler
To: Manivannan Sadhasivam <mani@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, Krzysztof Wilczynski <kwilczynski@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Dinh Nguyen <dinguyen@kernel.org>, Rob Herring <robh@kernel.org>,
 Marc Zyngier <maz@kernel.org>, subhransu.sekhar.prusty@altera.com,
 linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Radu Rendec <radu@rendec.net>
References: <20261014100723.1643089-1-mahesh.vaidya@altera.com>
 <auRrmtLrRv3fOsXA@debian>
Content-Language: en-US
From: "Vaidya, Mahesh" <mahesh.vaidya@altera.com>
In-Reply-To: <auRrmtLrRv3fOsXA@debian>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0140.namprd03.prod.outlook.com
 (2603:10b6:a03:33c::25) To SAWPR03MB989178.namprd03.prod.outlook.com
 (2603:10b6:806:4d3::18)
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
X-MS-TrafficTypeDiagnostic: SAWPR03MB989178:EE_|BY1PR03MB7875:EE_
X-MS-Office365-Filtering-Correlation-Id: e3eb1b90-2d83-4c2f-904d-08df51ec2472
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|5023799004|11063799006|4143699003|55112099003|261009221727099003|22082099003|18002099003|261009223027099003|261009223327099003|261009220027099003|261009221227099003|56012099006|261021123027099003|261026135527099003|261028144727099003|10067099003|261026130827099003|261022075727099003|261021121427099003|261026140227099003|261021135927099003|261021130227099003|261102123227099003|261022105027099003|261021133027099003|261022115727099003|261022113327099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	mZaPxb8rKyJv21bKMsi2Ie4mvh4n2FGFgGUik8QlhGwNabnlmeA4NxGsPn2AvVdn73l/0isxnH6E2QGQWKSlbu6f3qg9BwNNACQEUVC5dQPt6Kex/G1IGXEdxP8WiVIkWkM+qOAbU0WoIB2jyo5NZscCfb6CnjjotA6j/ieFdKdx9eqpVB56Uw1n1BagbW1mu+Sh1H6NF8yoTK3+NGW3UjVLODgOVY5EAzNX8fYJ8x/Zx9jJB6kcgzyql2Yylm3vB6aXdL4hxAvzRT27ltrQC8ib3ItVwBHJLIFy2/DGLHht0m3fhD/gAk7Vt2hBPnX2pIbeC2ot4W0dOYdrNmukFfm9lJhWESgWuTMi4xCIPHF+19X0q3S3M4T6Gz0Jm8QqwdFqWrOZZDQDdbeN+BjYyye7yc/hSsTP2KkbX5hIzHspHpvKqzrsATRLh6By1Vyklkkzv7I2atLZilRqeGCkMGuYwKNTL281aBJc0BRzDwke2NG1AUL9eape9A7PbkttDsL+T0nYsuFy5nDGtZEbXdwCUcOI9h5fKNwe8W2sWIEAHmsuNBzj0JCtHBaa3OHCesFJkMY0m2zbq9wmI3Bu0AYPMVWl2sg3meGHrIqDXPY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR03MB989178.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(5023799004)(11063799006)(4143699003)(55112099003)(261009221727099003)(22082099003)(18002099003)(261009223027099003)(261009223327099003)(261009220027099003)(261009221227099003)(56012099006)(261021123027099003)(261026135527099003)(261028144727099003)(10067099003)(261026130827099003)(261022075727099003)(261021121427099003)(261026140227099003)(261021135927099003)(261021130227099003)(261102123227099003)(261022105027099003)(261021133027099003)(261022115727099003)(261022113327099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RDM2UDFRc21ZYVZmUXVzeWJrNnRlSS8vWW8xTWJuQ0pqSFE4ODJkakRCNjhF?=
 =?utf-8?B?aHZrSFFka3V0R2k4T0ZqS2wzbnFSdGFaSWE4WDQ5L3N0OFhZYllOeDQ1eDRv?=
 =?utf-8?B?dVlKMmZVUzIzRE1xOVlRUlhXQ1ViRUNqZnkyc0x4eUEzRkt3MWkwNjRwY1d6?=
 =?utf-8?B?VFRXRXBsWVJQU2d4RWdBYjkvZElIb0wwTWN0b24zeUQ1QU5Id0lrQ0h2WEdD?=
 =?utf-8?B?S1ViN3labWYrUklRMC9ObmdLd2J6eDJFK2ZTSnMzanRpK3h4MkljRGxnM3Ro?=
 =?utf-8?B?S3NsYWFkdFE1RlE0YXY5SGphMWMzOEJkaHVWWWhMMXlETEhRS2ZlMlc4Tkk3?=
 =?utf-8?B?ZFFJUytla1YrTys4TzRnZ1ZKY3JCUXI1V2lyVWxEL2xpMGFOTHRtdk5zVnAz?=
 =?utf-8?B?c2Vub1gvZEpoRXgwblJSZ3NZeHpGTFVaSGRGZUtxTWp5RkVXOUJDTnRzckM5?=
 =?utf-8?B?emhOQ1JkcHFqeGNJM21TK01EVUc1c05NTEdsaEljL2VEbmNVcytrd2FTdlIy?=
 =?utf-8?B?MTBWaFVOOVF1aTVGUDd1d0R1eHAveWZ1SC9ieVF1dGNhNTFEdHVKYUR6ZGIz?=
 =?utf-8?B?VVl4MURuVjlvR0xiU1Y1RWpldnpqc3RiZ3ptY3JUSmRpUDFPRi9xMjFxU3Jo?=
 =?utf-8?B?bnJSV0JzL2ZZWU5HaEJPdFB2S2J3SW05aG9ZWlZCc3ozLy9oay9md0hVa1F2?=
 =?utf-8?B?ejlQTFpnY0psVml4Z21Tc1pzeDBxVnljUEU2REp0VGVOMXRaUjR3bU43U09p?=
 =?utf-8?B?KzJGdnJjTkl1eU9CbllpOTJOMDhRblFVUGJxNW1MVzQ3SFRoalVDOFdZYUFm?=
 =?utf-8?B?UlZWZ2k3bUF5c3Nicnc5V3AwbnVpcVJHKzlRakNLTVE3NENIbXRXWjc3Tk02?=
 =?utf-8?B?cDhLbVFwaXpTZS8yZ3lSN1dheVcwVi9RSVZxQk9EUEY1ZkZSZkZLR3o5aHcy?=
 =?utf-8?B?WldvNkcxYjRmVXBodGd6N0tGcXJLVlZjSEY4ZHppYm1JMEY5TEFUdTJHckkv?=
 =?utf-8?B?WCswQzBxZkFmL2xab2VuSG1uNSt4UytPN2p2M0VSN3FodFN1VVlRSGI4NFRk?=
 =?utf-8?B?cTlnWnNYaXhzbXY0K0tzNDFMREdXZ1FaUDViZ3JiUnZzZFhtL3FlQ3N4emhB?=
 =?utf-8?B?cXZYMndFRUNrU2JGMnFYWDQrekRsSTRYNG94VEUvdGlHWEJIaHJlQmhCV2Vl?=
 =?utf-8?B?YXVxRFI1ZVcvRThDcnBWL0FJUENQRld5MHVuWWhZOXdIQVFpQ2VWMWZiLzhp?=
 =?utf-8?B?S295MnB6WWZNNlJCNmMxaldVOVVmTWFpdWMzUUxmWDJGTzRGWW9HMUlGTGov?=
 =?utf-8?B?MnowK3czRTlUQ1A5R2ZNcS81OW5yVUoxVVgwUVAyZlJwZ0dvYVNuU1hmQWUr?=
 =?utf-8?B?QW9xZm5MZUVzaXVpTGlMemdFbVk3V0J5Q1hsNjJEbTNKWER1Sk5vczRNQ3pG?=
 =?utf-8?B?VGp4bXdvcnY2UENmM3NHemlzMWlUUFdidUljQ1Ayb3A2VzFSNXNLV25CTzBs?=
 =?utf-8?B?akpneVJ1eDgrakhGcDVKcWJjTnVYV0Z4OUtMc3o0TXpSZFdCZDBsSGRzYVpD?=
 =?utf-8?B?QW1mbHU5aDFvQTUxUkNqYU5IekxYTmZoSk9Nci9qblMySS9EL3hVMis4V0t2?=
 =?utf-8?B?OFY2OVJCR2lZM0FKbFlGUFgxdEdlT090WW1SWGR2TVg0MUV5L1pDSHNCY09U?=
 =?utf-8?B?QjE3eHNiUmlpTWQyL0tZNEljM0Q3M0twMXR2cWhnZGQ1eXh3M0dvSWZZbkl5?=
 =?utf-8?B?N1ZiMldxaUFmVTNoUjJwWmtCenRSR0JKUW1Dd1NOODB2OXNMeUdsL2ZzSWVN?=
 =?utf-8?B?dVdnY2MwMHVTR0xSYXZ2K3BkMVhESVJoYkxUdE90OEk1S1ZiWHc0b044SFNN?=
 =?utf-8?B?UFpORXJHVW16clhvdEowM1lrTnJ6bUhoenVsZjd3UlNLWTg1TEMrN0hqSm1J?=
 =?utf-8?B?WWtnaVplYllzYkZyVUNiSHhKejl1ZkttMUhXN2lGVXlpbTJiOE1GYmJ1bTZE?=
 =?utf-8?B?L1pDZU5kaGdKMUwzU203NmdaeDZDQjd4dTVqZHJlZHIyd3hBdzVHYy9uaWx0?=
 =?utf-8?B?eEV5RG12SUZMY2RwMGRTQVpKSEFQSWxjVzVRaXF4MjJKVnZIMmM5ZTJSUk5i?=
 =?utf-8?B?WDh3WHp6Z3NRRk53U0tuemNheW5xdjhXRGlBV0dhcnRtOU5PVXNRMWdvZ29P?=
 =?utf-8?B?LzEvM2NCVkVXcm84VHNTYytqa0diZFdwbzZENHpkandSNnFMbjNxTFFDdlcy?=
 =?utf-8?B?eXorNzNnTTRIL0JVN0N1azI1LzhIRWwybW5McmkzSmFRTGVkVUpobGNoZVJr?=
 =?utf-8?B?UFhqdUx4M3dVOEs3dmJYbmVVMkNhaDJpd2wwajlUdDQ5ZTFnRjhRZz09?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e3eb1b90-2d83-4c2f-904d-08df51ec2472
X-MS-Exchange-CrossTenant-AuthSource: SAWPR03MB989178.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:51:17.7048
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0EkIT1p7S3OrSDJrZDZA8GFMFxo70syDlkTEgaqSTANxqqIbd0m/MHP3MlGstIflOtCknYmgF9W214unoA1kvewzkGE6vJDYPGTOhFB4ZLA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY1PR03MB7875



On 30-10-2026 15:35, Manivannan Sadhasivam wrote:
> On Wed, Oct 14, 2026 at 06:07:23PM +0800, Mahesh Vaidya wrote:
>> altera_pcie_irq_teardown() removes the chained handler before removing
>> the INTx domain. Removing the handler prevents new invocations, but does
>> not wait for one already running on another CPU. Such a handler can
>> therefore access pcie or pcie->irq_domain after they have been freed.
>>
>> Chained handlers bypass handle_irq_event(), so synchronize_irq() cannot
>> rely on IRQD_IRQ_INPROGRESS and may return without waiting if the parent
>> irqchip does not report IRQCHIP_STATE_ACTIVE.
>>
>> Convert the chained handler to a requested hard IRQ. Request it only
>> after creating the INTx domain and call free_irq() before removing the
>> domain. free_irq() then synchronizes against any in-flight handler.
>>
>> Use IRQF_NO_THREAD because generic_handle_domain_irq() requires hardirq
>> context. Use IRQF_NO_SUSPEND to preserve the suspend behavior of the
>> previous chained cascade. Request and free the IRQ explicitly because
>> automatic devres cleanup happens after remove() returns.
>>
>> Fixes: ec15c4d0d5d2 ("PCI: altera: Allow building as module")
>> Reported-by: Bjorn Helgaas <bhelgaas@google.com>
>> Link: https://lore.kernel.org/linux-pci/20260430204330.3121003-3-mahesh.vaidya@altera.com/
>> Suggested-by: Dinh Nguyen <dinguyen@kernel.org>
>> Assisted-by: ChatGPT:GPT-5
>> Signed-off-by: Mahesh Vaidya <mahesh.vaidya@altera.com>
> 
> Thomas, can you please share your review?

Thomas/Bjorn/Krzysztof

Gentle ping. Anything you need from me here, or is this still waiting on 
an IRQ review?
Still applies cleanly to v7.4-rc1 and pci/next.
The sashiko review of this posting came back with no issues found:
https://sashiko.dev/#/patchset/20261014100723.1643089-1-mahesh.vaidya@altera.com?part=1
I do not think this needs an IRQ maintainer ruling, IRQF_NO_SUSPEND
just preserves what the chained parent already did, since
suspend_device_irqs() skips chained descriptors. Happy to drop the flag
if anyone would rather, or to send a v2 without the Assisted-by: tag,
which the process docs have since removed.

- Mahesh

> 
> - Mani
> 

