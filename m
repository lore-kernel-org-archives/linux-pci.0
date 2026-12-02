Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796247775;
	b=cZINyJ1fDXPoNrSQj7XkIDMZMsIBcCugYe+EOYhmjNu6j+N2EsNEsAgdZYWpcs/H95oy
	 zuuwtX05KPuUT4D88ot88nxGI7PhKWH72s0G/O5zGJbFg+43albYN+UTsCAXip6Xjwral
	 xnI5GCmjb1Ke/JVub9ofdoHMT9vJkqAVSwQs505h2C4r5JmNdsuZkc+wmo779lvJ0w+4H
	 niITVTr+zE1IutLGXymrIoHGGH3j0Prp2hMFZ/vudSKX3z6A4lOTyxTXwEErjSzOLyjGv
	 lwdmJTPKvtK8If9PtKmHFNNuyzdWQ7zJQsx9usIVqPPhmqV2Q3bvMD6G893n21NFHXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247775;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=x4wwNnuUwg44CL+LOBoKxf+bBwl094CyM+JU7MeJgqU=;
	b=CW0khDuIgarVwpkqp9k0MaEm3a5TW8LnX6Q2pLrnRNPGrQLmf3rQH1MUaU1RgPCA0bCq
	 l1mlNlx8ivQ9rAboAMWtdBrqyGk8M2rOrOjr/VlESrxzFaLXClxFBQ4m7ZnY7FEUArG2A
	 1603QEiDP789zUUtG6wWnxa9iZosyUzThnm7juQtNsxACjXy8EZmjfpXiP6QR5aL6P5zi
	 ZPii7elLuths+z0gtow8wSl1q6ttf6WU2knfqvNJzEfUNO1+b7VCe3cE3lr9Ea2iWXr6F
	 UN9maHAGmJ7xEh2MHRPWeglDYxLF2pQl7nUySc/TU6J1lSwpWOzJhFX7ETaRqVIemeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Gg2aqBp1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.31
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012031.outbound.protection.outlook.com [52.101.53.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CAF1606A322;
	Wed,  2 Dec 2026 21:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CAF1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Gg2aqBp1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UX+OGdE41f1f4B++DHLbTODnrbD8X3pc2urAVx4GQ9UNyhkbb3HqwIiC+fFiB3/qcnRIruBGXb2X9/KB2RXhptpy580bX1yuSKjaMN3cpPfn0A+cGGdY0QVaC8L6pHrHoJ8jKYyChzYC74bl1d1HtDeTDmFEYqFkxS/hHb/JPwKegC6RyJKS2+Jw1ctJFvquhjPzfvVsXi5d5DgVEhRlu62qEX4dozZC1/8NRxmRtQL6D8s0iC26hcEyU0yvzIdzgD5Cch6Wy5sz2WcUttk30eOABeZy/8u8Tlyssljni0WCZTpWhrwsXPuo8Wj//c4WaC+0Ftf3YOyHK2Cf/xqK+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x4wwNnuUwg44CL+LOBoKxf+bBwl094CyM+JU7MeJgqU=;
 b=ZyNLjU+PitzzbiaU4wtVnF9fb1SqM2iSBHoLMgfPRTS8jlQGwj7bi/9jkVt7Czhnh/lYgkfeA7jxSEiQNW/DhE+kD7pMfFQ53iBv7WYTg/RtyKGaMxfLEZMk46NlEplAINXYbYor1yCb7ablCMSkSyaaGhE62/JRAExQ3N8xhQuKtLgTk/DQ9Xdq0s0drnmx2jUVyOfL/lFIgvQL4uDnHsy5ZKkoGy9Ge0OmOPGtCG4no4tKTZJVgQudtxMrc81Wt7kwuNXCssJaVl65GhQsq4CsLO8/gd/xhqhblChMZ1gvlfdP2VFAf9zMeKLjB4e3479snTk7SxIXSk6PdwiUjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x4wwNnuUwg44CL+LOBoKxf+bBwl094CyM+JU7MeJgqU=;
 b=Gg2aqBp12Nm3ybNWM4epevOG6KR1cdkElGy3ugg9okUeIPxbbePuM3QnX/mYulS+9ubCCnNXBdcySXxwab3xZMMStZwH24nIoWoPeu0CA7nRJvDjJajYi35fzL3qIAnxwsFMox0/G+9eS3tVyKRIHOUxjnqVSAmy6Ack0n6zB+M=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB9174.namprd12.prod.outlook.com (2603:10b6:510:2ed::9)
 by SN7PR12MB8792.namprd12.prod.outlook.com (2603:10b6:806:341::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 21:42:52 +0000
Received: from PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc]) by PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 21:42:52 +0000
Message-ID: <e972b506-a4d4-484a-b92d-ec0b776d76dd@amd.com>
Date: Wed, 2 Dec 2026 15:42:49 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] x86/PCI: Work around AMD erratum #1146 on Family 17h
 root ports
Content-Language: en-US
To: Anthony Pighin <anthony.pighin@nokia.com>,
 Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: x86@kernel.org, linux-kernel@vger.kernel.org,
 Yazen Ghannam <yazen.ghannam@amd.com>, stable@vger.kernel.org
References: <20261201041109.2656367-1-anthony.pighin@nokia.com>
 <20261202170954.148541-1-anthony.pighin@nokia.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261202170954.148541-1-anthony.pighin@nokia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH0PR08CA0007.namprd08.prod.outlook.com
 (2603:10b6:610:33::12) To PH7PR12MB9174.namprd12.prod.outlook.com
 (2603:10b6:510:2ed::9)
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB9174:EE_|SN7PR12MB8792:EE_
X-MS-Office365-Filtering-Correlation-Id: 02f8c39c-8ab4-4151-c2ee-08df50bd3786
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|6133799003|261009223027099003|10067099003|18002099003|22082099003|56012099006|261022075727099003|261021123027099003|261102123227099003|261021135927099003|261102124527099003|261021121427099003|261022113327099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	lqo8rdUzM+YO2oWVzEp1nllgjLqpDalB4vrukKDr6IU9zykgOdLVFNiCPt/mZphQHZxtytc01lsZL43dWNm66LGTtXohYGsInPpi4mF4i0JOFpboa8JiN2codaPdpzZ+w3+OVVF+Pv3jm+qZOfc0HcGzaRPVO6ly9o3gu9A6RJhO3F6AI0kOuZD4ZhjDaA1BOHi84ajHWFwWYbRz671oDwJyLWTOJY+6H4DnTE21YFZAVPaCRSU0LKR2z0zGlZE3u7g+PjrtaHkFWWi8M/6ylRjMM2yZCfF1jSrlYWB6rEnudtB/xo2vwxgVcaHX4/JDbbWf6jOyWdkVb1usut8vayD5YpM+tQpUIfgmdgR2jqC7qrHi7aKWXXTOtGv32cKHNWfX2bSjGekPqNLy8GzfhFmkp7KkD8mlI7DyryTcMvi9vCOC0Ay9gU8c4PD0vQwdK5aqPg2tkU0b3opgFOxQxs+CV+ldSZ2KP8kt55wCIDr4kA8oZidbQmkMbIa3yl5JNU9QmP2t01aNhFapfC/ggL2Iv2j32cK9CncG/N8o3g5K16i53CNsbdxWIhnVmgLRg7hwZBcjGT6Ga0sjDee4R+s18XnZQ8mmyDtE033TtElvUc2ozs4UcV6ZF8XFcEX2
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB9174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(10067099003)(18002099003)(22082099003)(56012099006)(261022075727099003)(261021123027099003)(261102123227099003)(261021135927099003)(261102124527099003)(261021121427099003)(261022113327099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Q2U5bjNOaHdESFg4enF5NHBYcEFtU0dWU1FWUGdBVERmUi9WWUIwcGpvbzVN?=
 =?utf-8?B?dWlodEcxQTMvM0tQRTU5WGJaTG1naVUyTmZmRGV0WC9QQTdEMEd6b2hsMUV2?=
 =?utf-8?B?bUw1d3daeUNTUloxcGI2TC9lZThzUzV0SkV4T2VBRUkrTFduU3VOckJQSWNI?=
 =?utf-8?B?Y0xValBqZG4vN21zdFA1Uk14UnFiVUgxaEZWazBiSEw2WTNPYzhFL29keHo4?=
 =?utf-8?B?Q2pZNVBMSUhTbTlrcUFkbDEyNFZCZmh2VjZSSjBYdGROMTZMbmQxZktRUVQ2?=
 =?utf-8?B?d2NRRE1XODBDK21PNytNdFBSbXlFNzJqQ2FpeGpuYm9GNStGTEZ1SUFxZldz?=
 =?utf-8?B?dnRWMlF4TDg0c2tIUEJxbHVpRmsrNmtxTDVqU0xlR085cHB6bExjRElvbUxR?=
 =?utf-8?B?SHlIRVhtZjZROGJZTVJJcUk0QXRZdTZ6anQ4VkNpQ2pRTE5DMEw5WmF4bklq?=
 =?utf-8?B?a2hsaWF2VGU4RGczNytOaHViZEVpV05PQ1RHN0x2UDYzbC81L0pZbS85OGg2?=
 =?utf-8?B?SnB5MXRIME9kQnRWOWU0bkkrZm5NS2lPNXR1d1RTSTlWdURaQU5iU0xMdEJM?=
 =?utf-8?B?WG96NXhObjY1RGNjWHdOWjNrMExsQWdwYWtBM3crV2dOUWVIZXJOUUI5RTJS?=
 =?utf-8?B?dnc5bkVxV0xMWlpFR25jc3JLc1ZQejFWWHFjUmlWdkVMdGtOU2dmRVp1WXd5?=
 =?utf-8?B?R2dWT2RsV3Fra2xBOWp3MmFqd0xHT0s4eUtoVHFuR2krdGllcnJVdTF2eFlC?=
 =?utf-8?B?bGprWG9EbWpNSEZuV3dkWDVBd3UrZHI3UFZvckZTbWp0Tnd6WGJrT3NNOHkz?=
 =?utf-8?B?eE56dFd0N0hqSmVlU0ZWeTk3VmhPOGVSTS9QT002NUtzaFRUMW0rS1pRNzd0?=
 =?utf-8?B?cUZId0NPTjJYelhxUzBBVFllNDByUGdpT2J0NWsrcFhuZXdudXVDU1N1R2lp?=
 =?utf-8?B?WjNrZ2U0cjluUXhlWDZmRDFrZUV3Z2l0aGxITlJWYldoOUluV0RURm1GRWwx?=
 =?utf-8?B?dEZuSWVDVkJVNC9yVGh5YkhpL0s5ODc3bWxBd3o0QU9UOEk1Q3F4ZHlDOGh5?=
 =?utf-8?B?cVBPNjlxS1VkZGM5dEN4bEdEeEdXclVOYlhXK2xpaEFnYm1XcjRFV2xZQ2hR?=
 =?utf-8?B?VjM5NzVqa3BJaWw2L0lpNGl1VncyYVYrQkdHY0Fya3EyZWc1K092c0NYaUNu?=
 =?utf-8?B?aUVHMTR6czNZNXJrWmhqNjA3YWs1VnhaMlNOV2N6L0RkWWVrZUFiRU51VU4r?=
 =?utf-8?B?TmpFOUZENkxaMC9vdE5LVmxmakszaStzMEVCelA4VnRpcW5Ja1RGc1ZzMm5q?=
 =?utf-8?B?dWJ0YUdOL1c1Z3FBMEtlRjZ4bGRpR0M1U2gzQlE3SjQvMzhOVCtzdTRDMkxH?=
 =?utf-8?B?RTd6aUdDakU4d1J6UWM4WVhIMms3OWwvN1RuNjdJd3NhYmRpZHAyNzNxbE5w?=
 =?utf-8?B?MDhKRjlzaWFrQy9ZaHFTUm1XZDRJZ3dMTzcxRUdBOGZuREgrdkIvZ3M3S0Vl?=
 =?utf-8?B?NHNKTUJKejlEM1FkdDVlQW9MZE9XcVprOUtPck13MkFEQzRpWlNtS2Q2YU1w?=
 =?utf-8?B?STV2VFVhd3V3VGd4bUFMdnBZeTNMZ3RnQXFtMGxKVlZPM0dTUXlMWWVZWVJH?=
 =?utf-8?B?aE4rcE1WanhOYktheW85NUFscDlMQjF5cm9SS0JOdTBVUk1MbEVRd2d5SnBw?=
 =?utf-8?B?enlEbGlhZTF6Z0ZwYmhka1VLSTRjZmJZc0ZEQjBpeTFzQVRzQ0pVLzBUNmUw?=
 =?utf-8?B?YUxpcHYyVVpSTm02VWIxUlhDNHorU0NpTEhMT3VIakVhdC9lNnhDcCtpTzBD?=
 =?utf-8?B?NUowV1dEeUV0b2ZGVGt5a0w1K3RhWUs5dnNxVHYwUGNoeFNKbDdxV3JFQ0xE?=
 =?utf-8?B?UVdGeHlTbVNBcjgwU1ZuRzV5T0tjT2JNUTd4YjFybDJ0bVFKa0NIdUFoSEll?=
 =?utf-8?B?VjcvNDU2c2xNWVR1OFJsV0Ezb1U1Zy9mQS9PMGdkWEFFS1VVSG1GSENvWkdY?=
 =?utf-8?B?LzNVcjBIVjE4czlBL2Z4blAzZlJQMFpCNjVpSk5rVVNjYXhibkRMMzZ3Vmd2?=
 =?utf-8?B?aFNkZnM2aUR4OVhjLzd3KzRNNnBwUEd5dkJCTTZ2VlR1RGxoa01TeXJ0UXdD?=
 =?utf-8?B?Uk9PdWZYWHp1NnpxamVSTDlJTjQwZUVGVWdobW9NcnRNUXlXQTBqTm12QmtV?=
 =?utf-8?B?eG9INlNzd3RKd2xXMjJXWWE0NjQzYzNYZkZ2MkwrdVFVMmRCWXgxN2tveHU0?=
 =?utf-8?B?aExRWTFycjUvWDEveGZjZDJVc1RKMDJwM1Z4Z3krS0w4bGtKaTFWK3hVOW5E?=
 =?utf-8?Q?yhRl4BhePgKXdk6c3+?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 02f8c39c-8ab4-4151-c2ee-08df50bd3786
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB9174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 21:42:52.1979
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JmWVPZ937h53UWucDn4uE26OzU1lfIUvbeDUu9lyko6PrgX0zcJG7dfFjVW3ohw0NBfaHGjhR1eTt65U6ar4FA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8792



On 12/2/26 11:09, Anthony Pighin wrote:
> AMD Family 17h Models 00h-0Fh processors are affected by erratum #1146,
> "PCIe DPC RP PIO Error Reporting May Not Function Correctly". The RP PIO
> SysError register in the DPC Extended Capability has inverted enable
> bits, so its zero reset value enables System Error reporting of RP PIO
> errors on every root port, and the processor may mishandle such a System
> Error. No fix is planned. The documented workaround is to program bits
> [18:0] of the register to 0x7_0707.
> 
> With the register at zero, a config read to a root port whose link is
> down (e.g. after Link Disable or during an endpoint reset) completes
> with an RP PIO error that is escalated even when all RP PIO errors are
> masked. When that coincides with MMIO to an endpoint behind another root
> port of the same PCIe controller, the system takes a data fabric sync
> flood and resets. With the workaround, the same reads return all-ones
> and are logged by AER as Advisory Non-Fatal errors.
> 
> Apply the workaround on Family 17h Models 00h-0Fh to root ports that
> implement the DPC RP Extensions, at enumeration and on resume, since the
> DPC state saved across suspend does not include this register.
> 
> Link: https://docs.amd.com/v/u/en-US/55449-PUB-1.21
> Cc: stable@vger.kernel.org
> Signed-off-by: Anthony Pighin <anthony.pighin@nokia.com>
> ---
> v2:
> - Move the quirk to arch/x86/pci/fixup.c and limit it to Family 17h
>    Models 00h-0Fh, the family we were able to test on. On a part without
>    the inverted register, writing 0x7_0707 would enable the escalation
>    rather than disable it.
> - Erratum #1146 also appears to affect Family 17h Models 30h-3Fh
>    (revision guide 56323), whose root ports are 1022:1483. That ID is
>    shared with parts the guide does not cover, and we have no way to test
>    them directly, so extending the quirk is left for future work.
> 
> v1: https://lore.kernel.org/r/20261201041109.2656367-1-anthony.pighin@nokia.com
> 
>   arch/x86/pci/fixup.c | 27 +++++++++++++++++++++++++++
>   1 file changed, 27 insertions(+)
> 
> diff --git a/arch/x86/pci/fixup.c b/arch/x86/pci/fixup.c
> index 795d81c7a4de..c3d008e0032a 100644
> --- a/arch/x86/pci/fixup.c
> +++ b/arch/x86/pci/fixup.c
> @@ -1180,3 +1180,30 @@ static void quirk_tuxeo_rp_d3(struct pci_dev *pdev)
>   }
>   DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x1502, quirk_tuxeo_rp_d3);
>   #endif /* CONFIG_SUSPEND */
> +
> +/*
> + * AMD erratum #1146 (Family 17h Models 00h-0Fh Revision Guide 55449). The
> + * DPC RP PIO SysError register has inverted enable bits, so its zero reset
> + * value escalates Root Port PIO errors to a System Error that the processor
> + * may mishandle. Write the documented value to disable the escalation.
> + */
> +static void quirk_amd_dpc_rp_pio_syserror(struct pci_dev *dev)
> +{
> +	u16 dpc, val;
> +
> +	if (boot_cpu_data.x86 != 0x17 || boot_cpu_data.x86_model > 0x0f)
> +		return;

My current feeling is we don't need this check.  0x1453 should only be 
in this system.

> +
> +	dpc = pci_find_ext_capability(dev, PCI_EXT_CAP_ID_DPC);
> +	if (!dpc)
> +		return;
> +
> +	pci_read_config_word(dev, dpc + PCI_EXP_DPC_CAP, &val);
> +	if (!(val & PCI_EXP_DPC_CAP_RP_EXT))
> +		return;
> +
> +	pci_write_config_dword(dev, dpc + PCI_EXP_DPC_RP_PIO_SYSERROR, 0x00070707);
> +	pci_info(dev, "AMD erratum #1146: disable DPC RP PIO System Error escalation\n");
> +}
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_AMD, 0x1453, quirk_amd_dpc_rp_pio_syserror);
> +DECLARE_PCI_FIXUP_RESUME_EARLY(PCI_VENDOR_ID_AMD, 0x1453, quirk_amd_dpc_rp_pio_syserror);

Can you do a second commit that adds the other platform you identified 
from errata?  I would prefer they're separate so that in case there is a 
regression we can revert one without affecting both.

 From what I can tell 0x1483 is used in a system besides 17h/30h, but I 
would expect this errata is technically tied to the PCI IP (NBIO) and 
the reuse in another system would mean this errata applies to that as well.

By doing a second commit we can at least clean up if that turns out to 
be a bad assumption.
