Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796457607;
	b=ABUUHbEo+md2V41lMT0aI9id3fdsnNunhWbZbdqyzih9IIQA9ulKkwqzv20rn4DCIuP6
	 c1aQo1bgGtBLNjW0QcA+ubrmkzU3EgS+D2NvQKVqSksQGh+orIWPJkEJ9sY1lEAIo5cBI
	 6tEWyoVFIJnmqSrEvcWuh24ZL05HESzYnC6IrPolQ4MBkKMthapHndjCP1tEfSxaaBSqK
	 wV51csRWdgV9iIjJE5I5n+WX7+nbVsX62t2te+fNzCur0VEAwSYhPCGgaRds+EOj6k93b
	 ZXOe2nQM55w9ClvtorxbFjgsNsf0SphdqEjcb3uD9n4rsM5QoNZZYEk/uwQKtiRWrrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796457607;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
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
	bh=e/dRJdLWkk+3k5SChp3bPxIU0hbfTZ9M15pKHq+B+Jk=;
	b=VkvQ8P4k23FOz5xnuJlw9zWPt00bVHcDMCp/qf8IV+eFRjoxOpvzKvFG7H13HkfhPWTp
	 cclTT4K9zVr2wJE5QAqxDvs/P/0oTBnaVg5hqcb7NqmlEcHHlndbyMgdYZMnWEWmtPG5v
	 WVItmAeT9cmCdng/btlAjUa2X42tUh6nJbp0z/GG0rCZizVDcp/fFcWzPCSsi8d4PV9zT
	 EY9fj10FiqUuVeieiu/yeF4aDUeNuRJviFGEwwIrwaFAWa/+5qRLaA1HpSO5k9vinUh8H
	 Dy7yafhxAZxt+nM/FcW2XnfNw1hDglWorTGm0gbjQrtC3dZ5cAT6K+I3lF46NtZEzlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="CrH/GNZ6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.63
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013063.outbound.protection.outlook.com [40.107.201.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AEFC606A330;
	Sat,  5 Dec 2026 08:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AEFC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CrH/GNZ6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GDy8Ye8YS2crpXW8navFCgKy4CErD+ZQZ0IHss6QlaxGN7qgd/RUej8+az6INBgus4CGbvPLqkyEOA3jFkO/m8aaBoZM3HuM9LFrNmdmuKEqglVyso41p3S4J2mNezYib3xPqFTn2ArC3beownnvLf3EH3QoBFTLKcA5TZmxZjCZL/xxlTXECEcRgAvHcMalUipxXQjUYPXHcbMJghvFoAZh0a0rGDX2dwgsoIfw0ybb8Nxur8t65PWycQraJj7J3H771P1FMKtE6WpNc96dy6E2cBBwbbT5c2fu/F6TWrdESgZXR2UrE7pOvsKSLzmRzCbmNv3Hlz1a4yjPcaLuJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=e/dRJdLWkk+3k5SChp3bPxIU0hbfTZ9M15pKHq+B+Jk=;
 b=biiYLOeJdkISHZlGi2Lv7Xayrjzf+KQpwuBszikQo+lAs4rJkCPqDXU+swXKEOE7gSA6/fv6hX4zoe7KXNRHEZvVG3NVS9Pn/sm10jrwbGGICY4Xzr6orepQDUe+MEPhaRVjdpHgiLfjPnuxyVorLDfFPMy1UjGFqtACw8iVmgRpiQEhMpg8x7hqdblrsuTmV2riI/LatnvBBlMmnlbBsoQMuYVJ84RzyVv4rjj8V788eVyTrchHeIu3brbyOP+Ia79C/OrL7rr2t4lP5wSFJr+wI9xdWJLRC7pWb2SnNgD4l699gDKTGZB0rF3Nu+fLweby1UyieGN81T2zGyqjPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=e/dRJdLWkk+3k5SChp3bPxIU0hbfTZ9M15pKHq+B+Jk=;
 b=CrH/GNZ65l5K0YuuZ5/Q5VXEh665xPDx64J5AgxfJYRegrSAzjwITA+5cAgfPFVDydyKU/3JiOsXXr0IbHrQR8avgJ1z2MMHVA1Y+rLYWOQM1o4QfeEgDZlnee0LWnOKcQSLp0lkLL5+KRpV+IhMSE/6flqpu9uNPxPE3EBhqSwkEXpHiiJ1uVcdyyKGbemKSy/gt2GVTSOOITO1xdSR/ZLUWXKWvQxkts3iad07RA3a8s71Ja+BWLCuQq2uqxdjHm9dn1M88w1OZkozJvcjHRgsaG87Ah1U+k44CJTFlsqf3+8uodfBEyN1sXS7qd04CwVRAgqgkjHfj00HbiaJ+Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LY0PR12MB727857.namprd12.prod.outlook.com
 (2603:10b6:408:3ba::5) by BL3PR12MB6523.namprd12.prod.outlook.com
 (2603:10b6:208:3bf::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 08:00:01 +0000
Received: from LY0PR12MB727857.namprd12.prod.outlook.com
 ([fe80::843e:82cd:41ca:f522]) by LY0PR12MB727857.namprd12.prod.outlook.com
 ([fe80::843e:82cd:41ca:f522%5]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 08:00:01 +0000
Message-ID: <6ae892b8-75e8-4deb-bd92-881abaae52f9@nvidia.com>
Date: Fri, 4 Dec 2026 23:59:57 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v17 09/19] cxl: Refresh cached PCI HDM decoder settings
To: Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Bjorn Helgaas <bhelgaas@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Ira Weiny <iweiny@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
 Vishal Verma <vishal.l.verma@intel.com>, linux-cxl@vger.kernel.org,
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: Li Ming <ming.li@zohomail.com>, Joshua Machauer <machaujo@amazon.de>,
 Alex Williamson <alex.williamson@redhat.com>, vsethi@nvidia.com,
 alwilliamson@nvidia.com,
 Sai Yashwanth Reddy Kancherla <skancherla@nvidia.com>,
 Vishal Aslot <vaslot@nvidia.com>, Manish Honap <mhonap@nvidia.com>,
 Jiandi An <jan@nvidia.com>, Richard Cheng <icheng@nvidia.com>,
 linux-tegra@vger.kernel.org
References: <20261105185917.2667656-1-smadhavan@nvidia.com>
 <20261105185917.2667656-10-smadhavan@nvidia.com>
 <6e795d77-081e-4c32-87ab-931d031a419c@intel.com>
Content-Language: en-US
From: Srirangan Madhavan <smadhavan@nvidia.com>
In-Reply-To: <6e795d77-081e-4c32-87ab-931d031a419c@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY1P220CA0034.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:4ba::15) To LY0PR12MB727857.namprd12.prod.outlook.com
 (2603:10b6:408:3ba::5)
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
X-MS-TrafficTypeDiagnostic: LY0PR12MB727857:EE_|BL3PR12MB6523:EE_
X-MS-Office365-Filtering-Correlation-Id: b21f1184-bbd8-40cf-c0fa-08df52a5c352
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|22082099003|18002099003|921020|10067099003|56012099006|261102130727099003|261026121527099003|261022075727099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	bjU5PXd1dlqKB15RrgTY6zvm9uHwZTgTdJXeB7FbeyA+K9P4+ry/MwJEcTSzQIAqfxeCa8MofwziIVvbTUZdNCNDScvw+0LzrQCp6d/5OoYOMDBR47M/KmNMF0bYIl1rN2g8hL6d2YSgIRzDAjl7HFCh/E/wU+Tg3sa84x08ENOslkcX7X8W15uxSGzHKiDi5SsBQXtfioQg3E+UK1PJCCKmmDCV+xzy+BXTeQDzWmKav4lFin7e8Sa5EEKSFTr+tkazFco1fESw+Ib8VDISLuh+nzcFV8ZjwAAfnHFpgP0TpL7fRrcPVDHqyuVP4/et+bz26OwiyfkCmIOziriRbVUOkI1F7WZDuUvnLTm54sA1vGsl4KxporduzLz1Xrk9qm1hIQS+8b66jfAQjDfc3aA1uwCAHy5DniKgKcCr+Yly5VBtvgl/H1n6hCtv+xR1lh+t2zdcaXDZEBs4incxiag305ZHxfWmojGUIBnjedW4cLOnpqypR0PJ3nX3LUuf41dZmKN0pnhQxWbFKi5K7/cqKWw8kF8Kuul6BqzqGI4oPxxUwanoZqbz3eaz7+IQ+vfWLdNiz0vPBpDQuiwvhkfFo8ryhhGPnaSK/ODEuhcYoPefLrzlmt0AJX8OiEphX/cHTQHg9p5mchZXnLow4T9ytlzjTYi3eDUDSg9iaJ+19gLGoifC3n0tqeFruTBH+JQ5iaYHzB0En6GfnN+k7A==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LY0PR12MB727857.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261102130727099003)(261026121527099003)(261022075727099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZGpNY3NFR1UzVm9LRVoxV2I2bkErTVBURDBuUXRCOHQwRTlEVWVkM1p1NHM4?=
 =?utf-8?B?ZVZzczZxRkxKWnhOV2VUbEVSM0NKZUhSMmsvaFhxRk05M0YvMm54a1JkcWRE?=
 =?utf-8?B?RDRkRVpyK2ZNUk1yWllGLzhqZnFPV0NBeE9pb3JsQTNjbGwvMXI5RktoYks4?=
 =?utf-8?B?REk1TjRTa2NycEVIOVRrc0U3a2VUWnNDQUpmMlU4UlJ3MXhwcEtXTEs3WXU4?=
 =?utf-8?B?UUtCWEllKzVSZlJsMXdRWlFwNHhGdGtzSmZqN3ZpK0lNUzRuNEg5dkt3cVA0?=
 =?utf-8?B?U0VkeFpnNzhEZHJWMEIybVNzckdWQjFDVEp0RFZlTXg4T3NMdmRXeDExZGJR?=
 =?utf-8?B?elN2NXg5R2h2MVI3VldBdGd3MlN2b0JRc2Q1cGtaTmY0QjAwUWN2M0k0ZytI?=
 =?utf-8?B?L1dQUVdFRFZ5WEwrTSt3YkJJbEV1V0lEZjlxZ3UrUEdpa3Vsa0I3U2R2ZlVD?=
 =?utf-8?B?SW5DVWFVTHBBelJkTWExUm5KOGRqcEJmaWlvSERRZmhHSFRaclJPUEtBUGkv?=
 =?utf-8?B?Nzh4dXQxMnFnK3Eza2kyWnhVTlR0QWE5T1Q2K3NCS053ZzRnNVdTMVNvS2F1?=
 =?utf-8?B?WVBXTjlmRUVqcmYrVER3a1UrZ1Qzd09pdm9CbnE2NlBxTHdZR043b2w3Q1NE?=
 =?utf-8?B?cDZ3Qm80RHB6aGZTeXJIVFRqaFZvZVRUZ2J0c0ZjNWpwMWg1UTFlelFHaXBy?=
 =?utf-8?B?ekNEcWozSmJCY2x4R2dqTHpWcGk0VDNhVDUvNjVWcmJYSS80ZEMwM2RoQ1lL?=
 =?utf-8?B?VmZHMFAvbVVhcDN1aUd3NUkwVCtiMkR5UytJWmFlQkduYkdrUFJtVzE1RjJV?=
 =?utf-8?B?eHB3UktQQ2pGY1haa09Cekg0cHI0OC9oWnhsV0oxNmdEK3NsejNSMnBPWnFy?=
 =?utf-8?B?OXdiVy9YUURsa1RKSCtwYlRtTkhlWjRlK2dvVzBtMUsrQU8rUHBJaW0vQkVj?=
 =?utf-8?B?UXZhclAwYnhFbVMrelk4SnQzNDN6cWNScCtpTEVDSE85VTh6WU02OFoySXZZ?=
 =?utf-8?B?a2pCRkl5Ujk5NkRXa2wwUENHeFZveHJxNkhCcy9GUHg5UWlPZEoyNkw0Q1Zz?=
 =?utf-8?B?em5jNVRsblk3LzVHQVYzYlp0SDljMFZ2RXJseEtwbDZTc2lLMWMyYTNHTm00?=
 =?utf-8?B?dzRkNlNNQzRTczRiaEhXZHQ5L1B5QUZEa0lGN00zMDg0VGlldVlpczV3bzRi?=
 =?utf-8?B?bk9CZnhxWm9MT21EeHZhTWdBZGpTT0NTK3lRbG1jdCtub3Ntd0RINjNQNys5?=
 =?utf-8?B?aFRyUEswaWRBRUZ4bk1KOWJTWExhQ0FOU3RSdkhFUzRsbENrV1ZxdlZha0Vu?=
 =?utf-8?B?WGlsL3c4TTRZQUlPZ3VRRm85WkVqWTdLVEd6MTdPWlBUS085NVJPOVNMN3Ur?=
 =?utf-8?B?K3cyWlRkVUtwektxckRVYi9URlV6OXJ4TG1mc1VENVhTS05pVnhaa3p2SVdO?=
 =?utf-8?B?bkRhMUJ1ZTBxSnd2dzBjTjlWR3lIRENoY2VWTklnR2IwRVdXWjNLeTdOb01O?=
 =?utf-8?B?cDBxYUE2dTRhNVZoRStJVXEyNWt2WERXdkNCQ0hrTzNQeWRMSEI3S08vc0s3?=
 =?utf-8?B?N1diVXFuNkc4ZVlRKzBNN25wREhWdVU1Q3M2UkpXVnAwVXdIV3hkbUgrM2FW?=
 =?utf-8?B?d29zL0cvUFlwSE5sdmJtcmVHY1pxbXk2bldyUFZqOElJUW9tNlVtRWRxdnI1?=
 =?utf-8?B?MitJZlBDZzRjUmV6ak0zZGcrUjYwVkJDaXNxdDBhZFVHdFEzRnU1Ymp5cFN2?=
 =?utf-8?B?OUtORW5ZcmdzS0pvL3RiUnlOY3Q2OUtLSm1ObW5vR0syaTNDdHAwT1p0eisy?=
 =?utf-8?B?c0ZrKzFqSzRjaHpaVmtpcGpxN0ljeDgwdHJodWQ4WWI1dTZIc0tjaDBkYnZr?=
 =?utf-8?B?M3o3RzFLeWd4TGNpemExY1FpdnAwNW11Z1Bmek1zSXJUL2ZoUnZic1MvSGc4?=
 =?utf-8?B?NFVySjRxR1JQaG44WXJrUXJ4a3JsSGQ2QmJadmNud1lXZHo1cUhWSmFYVzZw?=
 =?utf-8?B?Rytsam9HaHM4YTVGMWk3Nm1rTUpteUdOamY5a3V0Y0NZV3pScG1qZ1BFb2JO?=
 =?utf-8?B?dGs0bkpBcS9IWGJWZnJsRlc0MXNsVjlub3NDcW00SDJLNUp1UVJhdnl6eXND?=
 =?utf-8?B?NlJ6bWtuV2NpZkY1dnNTOGhMdmZrZ2ZwdTBjdk51dDNGV3F5Ny9Jb080OUwz?=
 =?utf-8?B?ZEZxMm1nOHVUT3hGTnl0SXZkQXVkNDFNdHYzTitaTkhJYUliUXdKNGhCSlVB?=
 =?utf-8?B?OHU3VWIyUEZ5bG5ORW5vV05CZndEeHlzRDlRZ2VlQ1dNeVhaQ2VGVHlVd2pz?=
 =?utf-8?B?MmQ3OXFkTzJvUDh3TVR6cEVlM0hYaFdvV2k3dHlTS0wvdVM3MVZLQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b21f1184-bbd8-40cf-c0fa-08df52a5c352
X-MS-Exchange-CrossTenant-AuthSource: LY0PR12MB727857.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 08:00:01.1775
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lBYwsfr2BhRrH60gLTyKnubD2EStTaHlCerdnLISvGD+WWRqVEXN06/ADSzla/9zADaQbScXX1U7ErGphE2auQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6523

On 11/12/26 4:38 PM, Dave Jiang wrote:
>> +}
>> +EXPORT_SYMBOL_FOR_MODULES(cxl_hdm_cache_check_decoder_count, "cxl_core");
> kdoc header for exported symbol. Also are you sure this symbol needs to be exported?
> 
> DJ
Hi Dave,

Yes, it needs the export. hdm_state.o is built in, and the only caller,
in drivers/cxl/core/pci.c, is in cxl_core, which can be a module. v18
limits the export to cxl_core with EXPORT_SYMBOL_FOR_MODULES() and adds
the kernel-doc you asked for.
https://lore.kernel.org/linux-cxl/20261205041453.3946529-1-smadhavan@nvidia.com/

-- 
Regards,
Srirangan
