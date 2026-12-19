Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797641412;
	b=iTqKU42HI4CpljbkuSvCFmBz9u9XR+8B/0UTdysSMWxIS9mKs9CRzeFU/0KK6BNXc27d
	 CN5mkwQLHBwRsl5BvEiqUEjD2RlnkF5NTPahnWKfLGbyaVxByxwT8cZ28nS34k5YMCKd8
	 BSbnL/ekBybAnPVkN3RlDzB0OYE7nhuZWagB1ha0RlME1gO3UHyB1f8ZFEbWWISTAoQNd
	 s6xYY2b+5lvEn72IHieiBFJV30NthBXzkzCTGE5ZOXUYn9rqRfJtU1UtEDLlilxlvO+YU
	 B0oTTRCFWF/HSFKUinaje0uhpnUCvcqgJcy2Ime2HW7kY7Yi3tZI4y8YZNiNg9LmFXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797641412;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=/RZT97jMK3ZZ5fd9CefCOIF5IMzlJ6FZwa3p7UN9ujU=;
	b=MhHY/6DNCnKNtJ6muUvTWqGoI5PjclqqlZGWowTa6hazVrgCXoJQNf5MNOqegqaeDSKE
	 tIHVg3LuQvYBJE+R0mrM0ez2UMAqPdM6xPUnkizVpzIhtqBVuogjo94ABKHdiQmxXDH90
	 n/Tn5HtpKXuWYcilNhcQAezXrs+Ey+JGFTjcB6i2ELSvuDoJcC+M3gk42brY545RMaAxL
	 To26VLbWAcMyt1uMi9yjg7+VEStcynHarDLrFEGNZbpyNPgUGBpmXmsHD4lh8pP9DXxSU
	 7de1Utsn6GanZEa9VcLJF/S/mfoxsYgUJU89hGNwOBcFR+BRn+Cq5gUEATqPzDvD1Gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Vb8abxR4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.2
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010002.outbound.protection.outlook.com [52.101.56.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5482606A32D
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 00:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5482606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Vb8abxR4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qKgovdsGmxISMzPXkIodpMpPXrDbeJmjCM1H8oEGn+RwoecjVXE+I5G++7D1XYEJTSSQ1AQ0d0Xf4QboSxvf7KKtIu8fAMZsmSBpuuZsBsq/cxwj4d43y84Rr8AMcEmCCLSsDdybVN6MhERXJquNTcK8fZYZZ0EKhSEIH2WBdeKh9L0TH/jdghf1ymoJ/i3FSMdfujopGiznayv/ZJks5AhVmFm8RasopWZhAqzUge8Cj9FdvL/dXbhUa9lAK0DHw35jBVnypScNSUsxWB8Gs0i4PIHLYJ1Cr8lG+4sEARMhU4dEGhmEXKNi3Yzo+jJDo5HsHpX+8ebCuJyhkmVUJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/RZT97jMK3ZZ5fd9CefCOIF5IMzlJ6FZwa3p7UN9ujU=;
 b=Vtdbxnht3mfUuqpWoV0WOaf5w+ArZt5AY4d7ljuBNEWm97Gd7BDUpwIYHWijwNndySj3PuaXsT0QDFioj6FV1KLjiu5sI4673K3GHrh9w440xd2IxiYSwtd5MnOU0YrUOmx7wQCuKoPc+IRIMrqhx0s4xW4EVFyBMqYzkdE6obNZpglzfLOkSZklGp/vwk0lCJaDaGAVikduOo6Q8yd4Klq5uEAgNNtUK5ny4bIaUOKn6lXnxb+6827lu7RDi0+M1t5SP0VMJ0//7JdQoiO8Z3lz8WWBHvAbGbKuzC2ektiVKPre3DzJLve0WDLkjjSPciDgg32RkmkII1ryOJTHNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/RZT97jMK3ZZ5fd9CefCOIF5IMzlJ6FZwa3p7UN9ujU=;
 b=Vb8abxR4eV3BLOHdTBe8A6nm27KK4yEy+fvtG6vksJDEO06h1/FTiRjQuzeeVh+2ZEZzp7ECWcrUibhpR8XIbQ0vI1v7xXI8Du2w5X10Mrb8p/cVwTjAsfgRodJWYCj+MeBiuk/TJOewjawaCdTls8XYptcU2mnAJ9hUQhr/KBqNqc8WvBantcDCQet2dGe33Y1K/ybnkEnJUTHYVPlSzruUKnhcGjVduiyLXA7LUZyTZu9v+94kixBAObLEVGWrG3nTHs0Vpi3Wf9cHilPpCj4rNRbzFD+iGBgmZskx5OMK6C1PNyYoXr71mT6Neq++Q1482BYkYrglJykRFY4XRg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH3PR12MB9730.namprd12.prod.outlook.com (2603:10b6:610:253::9)
 by PH0PR12MB8008.namprd12.prod.outlook.com (2603:10b6:510:26f::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Sat, 19 Dec
 2026 00:49:59 +0000
Received: from CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128]) by CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128%3]) with mapi id 15.21.0731.009; Sat, 19 Dec 2026
 00:49:59 +0000
Message-ID: <a3d11d6e-6061-4065-9bd6-963cdbf9187d@nvidia.com>
Date: Sat, 19 Dec 2026 11:49:53 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] PCI/P2PDMA: Reset failed mmap page count before pool
 reuse
To: Andrea Parri <parri.andrea@gmail.com>, Bjorn Helgaas
 <bhelgaas@google.com>, Logan Gunthorpe <logang@deltatee.com>
Cc: Alistair Popple <apopple@nvidia.com>,
 Ilya Gladyshev <ilya.gladyshev@linux.dev>, linux-pci@vger.kernel.org
References: <20261219003149.13259-1-parri.andrea@gmail.com>
Content-Language: en-US
From: Balbir Singh <balbirs@nvidia.com>
In-Reply-To: <20261219003149.13259-1-parri.andrea@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ME0P300CA0028.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:220:20b::9) To CH3PR12MB9730.namprd12.prod.outlook.com
 (2603:10b6:610:253::9)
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
X-MS-TrafficTypeDiagnostic: CH3PR12MB9730:EE_|PH0PR12MB8008:EE_
X-MS-Office365-Filtering-Correlation-Id: 2114bb24-1901-405b-92b9-08df5d6a0252
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|376014|1800799024|23010399003|366016|11063799006|56012099006|6133799003|22082099003|18002099003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	t95t+iaoGRvCQKFUD/HqjtLG7YxP4i/efSl9OUKn4VpatFFjOX64hsxvbqDpSp6PyO0DqAimGT8sF0wLqYyuZmhGsh2JBGWFPEN1MaQUvMmpYgiPsyyEgnkZVKcHzCoPhpcuXF1Qa+P+ZQi2GmM3irk+vUFjQBiybBw/EhfyTWYH1UT4ftBt7tQMZkVwF8Kjc/loZUFpbwJPcJgvpDUs51vsEmC0ufkkl5EC9gALfBJMOpZ9u+OBKjvUD4qJ+r9Hlj5sT7Y19aaDBpFIzgxuvBqQN6zJsIr0GEy1ML0hjAARoZ+Ccvm4F6X1omllQtatxospXxRzIboYsQLZyf6A0VweaO2XBeuayLxdEljr8ru1TE8x4Ccbt+k7OwXMcctmHzJxrfBFtzpVFnqVFx8I2nnq4q3yWnLvajpu2bBPxlWP9Omh/ydRhi2zNSVBbg07u7u7CAepcb0xVy0RPikaj/8P8wBXA2mP4oww9897llQiJP/JYHuEmAf7fLgsvNqgTMzSXVj2VvSyJ/V5wXTSSk8eNU/4BsJuUQp/sYGSdhGr9YtLzfNcfS3XxWfBLsmcrjOl2pV13kmBaE5miT9SbqeSx7hCONGeF2DejoNm0MdgR6YHebmc6mEnAOlHYm1MM7ab1/uaKJ0oniakYUDDEf0lmikjPzfIR4q3u4R+wwc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR12MB9730.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cWQzRFhXSDBaZ1FBUmF1ajM0aE9vZGk2SjVVbzNONGovWGtVVWlOc3B3TW9s?=
 =?utf-8?B?dHU4VkxGc3M2ZUM1QjVyYXkzaHpST1gvZFdKSkZSRGtqVjNIaXdrWFRmenU5?=
 =?utf-8?B?Mm5tTEh5VWlUMjNyblIvMnZDaDFxLzAwNU9tZFJ3V1NHL1BIWU1RbS9XK3dp?=
 =?utf-8?B?MFNHN2VSQ1VaREVwb2FMa1FiekNnMXROVVVvbXBvdk1zZXF4U3dDWnpuUTR5?=
 =?utf-8?B?VDJUZVJaNEFRc1BhZDBsN2l6VWpsTGxESDBwYnpIUmpYMUw2R1l2RGN4dFh1?=
 =?utf-8?B?d1c2Szd1QWVqUnpVNXVEZU81VVh4c0o0ZEV3T3ZkUWJLdVlBa1ZzQ0hNQzdT?=
 =?utf-8?B?cU5KOVp6c3lFYnZOOHlVaThPa2lySUpzTGZhY2Z6ZDZ2OUV3aWpKWTc1aXIz?=
 =?utf-8?B?dDl0OFRKNXM3KzU5RnJGMytVaW85OUdkL3EvS0V3OURFQUo2WUhQY2NpRDYr?=
 =?utf-8?B?RUxtV0Z3czB1akF2QXA2T1Y0NVBiRGRyRkUybVNOVUpGZkdWdnVYN1N3bVlY?=
 =?utf-8?B?SVNvUW1KWDh6TEJFSDNkNzY5MFRWOC9UdS9qcEkra0l2UVB2aXZINlhpTmpy?=
 =?utf-8?B?VUQ3VS94K0FvbStZSFU5WDRVTWVVQXBveFowMUIvL3FTS0Z5Uy96QjJTRkx5?=
 =?utf-8?B?VlBvU1czRmE0RExzOWJVc2ZubEdRczRQZHRWZkJ6clg3RXdZcGd1THhJRkQy?=
 =?utf-8?B?Nmp5R2I5UHJvVzdNTjk5WVBFMXRyVUxzKzBjVWxXbG55LzYrSUpmQlByU0ly?=
 =?utf-8?B?eVlvYUJPNjNZUXVQUFc3aXFqaExkTW0reFlUMk83SkNjL0tSK3NnUWgyWC9s?=
 =?utf-8?B?bTh6bUgyYlNVc3FVZnVkVzhHL2lkeFlqNG52QjhMc1hxM0tDUTh4ZGFsRFdN?=
 =?utf-8?B?YzlmK0hTbHlWL2t5MXFEMEtsVGt6ZWRyWCtZWFM2LzYrNXh2Y3RjWmtEKzB2?=
 =?utf-8?B?eld5SWpHb2svVHAvUFFHb1FiRUFjbDlHRGR0T2FOK1ZQNDlWdVFDRDgydWY1?=
 =?utf-8?B?Z0dBT3pFZWdGK25icGp0cERiRkpsTFpWOW5WRDFGTExHSm9oRWtVTjMzTTVL?=
 =?utf-8?B?ODN6VjNsOFJjUzVPOWZ1TlhQd1gxOUVjVnZJaGJCSTVZMlg1N3hCTGdScWI1?=
 =?utf-8?B?cGZtSHhPY2VpTlBkRW1XVFRXMi9CYVdwVFdaNzJTamhpaE4xMW1hS1orYnN6?=
 =?utf-8?B?R2ZqQ0hFLzFEWmFNa1VOcStQSlk1Uk5wYmxLUDVYMXNKMGo3em14S2c3UWU3?=
 =?utf-8?B?Ym8wV2NrTGlpcVo0WCtJS29SSHVNY3NHazVhWTBNK09tK2kybUthZ3didnYx?=
 =?utf-8?B?SHU5MjdPbk5MdUlFZnlXSkpmaVRqR3hxNllvdjBER2JlOGZLSXgva3lqVUU5?=
 =?utf-8?B?SjllTHBFbVBIZmFndUZpMDlUTnVFemNzUjV0QlVOelpkQWVObUxtVTlkd3J2?=
 =?utf-8?B?RXpWRDZFc1RvVHpudkF3TzlXWXUwRjJWKzdJWTRUYk9QQ3RTRUpCcStiV2tC?=
 =?utf-8?B?Qk5ocEdmdlpkSlNvOGMxOVBLVEhDdlY5dk9KMTlZZlJXSmhqQkZZTlovaTY3?=
 =?utf-8?B?aVArU3dDSC9DQm5HRW5LdVBpU2Jtdy9WN2FISE5abzUzaUxrdjBGRXQwZGM3?=
 =?utf-8?B?c2IzL1dtZ1ZFenlQSE9LK3lpbk9OdmRxRCtPaEV4ajZDTXhJMUV6TlYyNGFo?=
 =?utf-8?B?QnVZWitlek9jR2t1b1pDeUNCOGRwR3RQRjVJcFZEdzFMTjhQczMzbWtQdUZY?=
 =?utf-8?B?OCs4MTJJV2FxUi9kQURNSGNiU2hVbzBpeXltci9DbWIvYm9WV0hnajArNWQ0?=
 =?utf-8?B?dXRVYjdvb3FjOWFHaTVDbzFueHBJcm5odmFvS21jam9mM2xPZVVtZTZVWDRX?=
 =?utf-8?B?b29DRzFyVEgyKyt0emt0dWtmWUx5U2pOdXBrUE02SGIzdVAvTkZ2NnVDTW03?=
 =?utf-8?B?Z0ZOY0lVWmZjOGJKajQzMEZwd2hVdDN0dm9wQ2I2eE5WU0Z3ZkxrZnNrVE9X?=
 =?utf-8?B?aDJJNG52bjhKSERaR01KWjliWHg3dTdLbzFib1JLS05zekw0TVY4d2xQalNK?=
 =?utf-8?B?WVFGWlpqc04yTU1SdUM1a29NQU1KbE96VXh2SzBmdXBpc2RaS2t1d21xWitK?=
 =?utf-8?B?R2hvVWtVK2g1YjBZWEorOG9udHNKd2FXT2NHamRoRVQvOFNucFcxWjArT1Ay?=
 =?utf-8?B?NkU5UzRSQk1ISzQzMVU4RjAwcTRWRS92QkN1UW1BUU9rSVF2a2xad0tpd0dD?=
 =?utf-8?B?dmNwaC9qUkt0NDgwVmh1UXN2bVdkSGJlYjNSczhqTjU2bFVoMTVHNExRRjho?=
 =?utf-8?B?aU9WbEZMTmMxM0JSZGlUTFhQN0hBeUN2VHhlSmVodVFvNDczNmNheW84UHd2?=
 =?utf-8?Q?f5Z0ZSuyjVAH4K158CGU4zd76owtRev7gt4dWyuEHXoWG?=
X-MS-Exchange-AntiSpam-MessageData-1: L5LElEoEpUl1Yg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2114bb24-1901-405b-92b9-08df5d6a0252
X-MS-Exchange-CrossTenant-AuthSource: CH3PR12MB9730.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 00:49:59.7859
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: a8DzPoSBEArSrw0c9yhDQzXSZSlps9AjpUxljrrKISuUpXOjE/c2PBI+zK+uGk4VV14P74Noz0aDIdqkILXSEA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8008

On 12/19/26 11:31 AM, Andrea Parri wrote:
> When vm_insert_page() fails, p2pmem_alloc_mmap() returns the page to
> the genalloc pool before resetting its refcount to zero.  In between,
> an mmap() through another open file of p2pmem/allocate can allocate
> and map the same page with count one, which the reset then overwrites
> with zero.  After that mapping is unmapped, the page never returns to
> the pool and removing the device hangs in memunmap_pages().
> 
> Reset the count before gen_pool_free() makes the page available again.
> 
> Tested under QEMU/KVM with an NVMe CMB as P2P provider, using debug-only
> instrumentation that forces -ENOMEM at the vm_insert_page() call site
> and pauses to hold the window open: on v7.4-rc7, the second mapping's
> count was reset to zero, and removing the device after munmap() hung in
> memunmap_pages(); with this patch, the page returned to the pool on
> munmap() and the removal completed.
> 
> The bug was found with the help of an LLM, which was also used to write
> the fix, the changelog and the tests.
> 
> Fixes: 83014d82a110 ("PCI/P2PDMA: Reset page reference count when page mapping fails")
> Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
> ---
>  drivers/pci/p2pdma.c | 8 +++-----
>  1 file changed, 3 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/pci/p2pdma.c b/drivers/pci/p2pdma.c
> index 9e6e22542a922..ecf242b308213 100644
> --- a/drivers/pci/p2pdma.c
> +++ b/drivers/pci/p2pdma.c
> @@ -151,14 +151,12 @@ static int p2pmem_alloc_mmap(struct file *filp, struct kobject *kobj,
>  		set_page_count(page, 1);
>  		ret = vm_insert_page(vma, vaddr, page);
>  		if (ret) {
> -			gen_pool_free(p2pdma->pool, (uintptr_t)kaddr, len);
> -
>  			/*
> -			 * Reset the page count. We don't use put_page()
> -			 * because we don't want to trigger the
> -			 * p2pdma_folio_free() path.
> +			 * Reset the count before the pool can hand the page out
> +			 * again. put_page() would call p2pdma_folio_free().
>  			 */
>  			set_page_count(page, 0);
> +			gen_pool_free(p2pdma->pool, (uintptr_t)kaddr, len);
>  			percpu_ref_put(ref);
>  			return ret;
>  		}

Acked-by: Balbir Singh <balbirs@nvidia.com>
