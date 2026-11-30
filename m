Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796080874;
	b=lSPYMXv7wKc6spzlx3Ou9/bu5LRxbn5dUEwb+LExba2rBEIR4IiikKessi0YdXgc42ns
	 hyESN/2uOwQDKaGmueY2Z7CLMTpwrzz/99V2Ne9PJ4VqVciIzoDWWn6WEKhMi8zAqgx2N
	 PJOekv3gwRzN9d6AicXNpOZ1phvRUXMS1pxmwJztFbH0KcBIBDLcwH1aaHLtGXvkZCVSS
	 YLCROK77D/fGoU/4MWcwPfc7U3+Ms/2Z7y9FOj97L1WK43yESFlJE3zVHQ05EVQzVZw7P
	 bCmxlPqPirkeuWVluuifxFPMoqxB0dn/8OfQm3d1qlX6OBsyeT2X7KuOC6pwEqf/vWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080874;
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
	bh=zTkSGIezKsFnx5ungu5E+1x9ME7vZIpk9PqN/4DH0uk=;
	b=acR4Eg9KyO6oVs7gvH2oJfm2QynvyI0HxxZcffn5qRv8Q275X1M0gsYyE0sxIZgtEkMW
	 80WImagkrjD8Jc1q6Vh4VrJN7kQ4If2nlBfoBW6SB3YfTNUM1A+oGoKTk3PTf8xngTk6h
	 MvWrbvE9/luBakavj3ZZsdveceaOYjxyQSykJrJwD3uHbn77oSHLk378xUJXsZlJW58BU
	 Zg5TbA/1t2eZwaP5UoshYNdYXTZbAuCRLSqhpI/DGj65XUHNQCU3TK9cz5eOSOuVvUryP
	 GiSsiKKrzC1wrQcg2rANgQgeaiep0l+BnnH/WUSg7wppGcLhEbqA/LxHXxjIU1jNF3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VDdAxxsi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.10
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010010.outbound.protection.outlook.com [40.93.198.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B644606A31A;
	Mon, 30 Nov 2026 23:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B644606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VDdAxxsi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zG/Zb0mv19m1W3jbZ0ilWlnR3o4e8FyNwTr10Q0L5Yy+FCuQMJvf0a6wB8rzGhaSMbExUYgIcyC7blxdUQCnk3dlI8Fexi7t1YNhNXEaz4IZOlawH2ZcgoffokydT8Dj22GAcWqkuizZ20urfbysEczkmI6SsFBKTVTD7HH+EiinQz0iIo6vF4o+S/xDw9qKYHARh6Mziq+11W0Qi/QPx/iuNwQtEbg0lPMFEbqP05Tl+xTRr+35Emm80gJZhgBF1TC/Gjle1ljbtNqnd0GFzkBteE5CUEjEK9UEdeoqy16jArG808BF8em7uot7wvO0jbQVp+ij7loIkC5U3deT5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zTkSGIezKsFnx5ungu5E+1x9ME7vZIpk9PqN/4DH0uk=;
 b=DUg3DBd35fJoOvhU+cxa8JbcfXQsVtetepczYK9mgMwWve5OtX2Phj31/+JOjFvK35dwr+1aX6WYblS/shcyLf93gZ5icD7zNF0UG9/nVRsb5XmuKHZsYv9rwhrTix1Ss/saA1byRniDnRhDJX9AfNtZNbqW9ZxrWSeRpYHaTKqm1CefXI2ioxZIRnc4n2+zH4Co7qI63nOV4OUccQi0cYCYucjXnX2GA9e3UkrHQMeiZbjwanrIGL681n2vf0IgAcMiVOwOJn4zKM9KWctXWj87hiEhqX88RrozwOvR88Xr31GPShJYFimLuCmg3GeQM1HL+cuehQoM0DWVMA2o0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zTkSGIezKsFnx5ungu5E+1x9ME7vZIpk9PqN/4DH0uk=;
 b=VDdAxxsiaw1PfoD8VHKq7pTorTk6CxhMazMil9P3zBLZbZyq0M2oWAMCpfQmlAA+hUqhWs92vjtAgW17Wkc1VOjOZfUXdYmLoD07tHbn96CU5i2v6uxy+eqr9s32wTO2VxhjbQ9kHqA+ISdwctHlW7IjjBjmIls4sdFn3ifO3JE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CHAPR12MB999249.namprd12.prod.outlook.com
 (2603:10b6:610:300::24) by IA1PR12MB8466.namprd12.prod.outlook.com
 (2603:10b6:208:44b::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 23:21:06 +0000
Received: from CHAPR12MB999249.namprd12.prod.outlook.com
 ([fe80::1cfd:535b:cec6:5077]) by CHAPR12MB999249.namprd12.prod.outlook.com
 ([fe80::1cfd:535b:cec6:5077%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 23:21:06 +0000
Message-ID: <7913b752-ab8b-474c-8841-69674de2ff8f@amd.com>
Date: Mon, 30 Nov 2026 17:21:03 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 00/25] dmaengine: Smart Data Accelerator Interface
 (SDXI) basic support
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>, David Rientjes <rientjes@google.com>,
 John.Kariuki@amd.com, Jonathan Cameron <jic23@kernel.org>,
 Kinsey Ho <kinseyho@google.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 PradeepVineshReddy.Kodamati@amd.com, Shivank Garg <shivankg@amd.com>,
 Stephen Bates <Stephen.Bates@amd.com>, Tycho Andersen <tycho@kernel.org>,
 Wei Huang <wei.huang2@amd.com>, Wei Xu <weixugc@google.com>,
 dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-pci@vger.kernel.org
References: <20261103-sdxi-base-v4-0-3668ccc7aab8@amd.com>
 <20261130182942.82006-1-ravis.opensrc@gmail.com>
Content-Language: en-US
From: "Lynch, Nathan" <nathan.lynch@amd.com>
In-Reply-To: <20261130182942.82006-1-ravis.opensrc@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SN6P244CA0001.NAMP244.PROD.OUTLOOK.COM
 (2603:10b6:805:106::24) To CHAPR12MB999249.namprd12.prod.outlook.com
 (2603:10b6:610:300::24)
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999249:EE_|IA1PR12MB8466:EE_
X-MS-Office365-Filtering-Correlation-Id: 9f237ac8-fd38-42d6-5806-08df4f389bc9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|4143699003|11063799006|6133799003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	TI5ZHxbpOltFIaL27rhTDjq3dqX3GepBHYzMnt0u167mQK0bvKR7y+i9AiJTRiufss/uSvOWXA88SIogT8oJGJtHvuxsk9S36/1Q/nSiBfbkibtT1ETxU/1HiMSgAZZbXwyEkwRpOWkly2n9cdpSbj3VXDRLvLgN6NVAJ3cb5Wzd9erYu1351gYfIECK3MXb64TulGpQghu9s+UwvB5yymEBfbAKO0gSeyrumJOl2aYOHcX1zUeX/BvKbBW1BVSphpiex7x5dIHj3pQhtG3BqpcC3WawoDGKkd9Cfwq3WLwxYqCUYP/B3VhK6Bl0WQaX2+sfK+cMWMnOZ/MxjcXd/ZZPq7ADdXo00fQonDQkT+iiAVGJfvotcbeNb4OXC0+z90W9qVVZRGpccoA7sGeaeYC2jeiUB+TDlKDej8H7uzNjU/jJWmF25shT0MrsYE1kCuUy91AObUX8RA+IAF4dCVhzjNqFaXbtlwzkNRERfe12ymhUID0yAShXueuR/ZTDYZCc6gMUZ6iV1I31dWPyxvczfNWqHbtU6G9g6129C4nElObp5QZfuHbA1BGLhvTtVC/Phr6NUHy2XgdhbTXBHbsZfCqO0JYYU3zn8dhdXoXNc5H21Y7MudRDBsfGeoZgQ/XKp2U2gDahOaDikIxN7uf31sau4U75XE1xqMFxbIk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999249.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZXNZNjRWaVNvUDBCdlRsTHNxU2ZadGlnYWNiM0xaSERZeE5QQUdQbUpRV3hw?=
 =?utf-8?B?RDhiYmR6R2hLZFlvTnB5VjlOWk9YYmpxbXVKK2NEQS9ZWTdEU2hUWDV3Q1lH?=
 =?utf-8?B?MVI2Y1d1M3VOL0padUlJYXhlZFdMNW5zZWMxazI3elQ0dEw2Y0hjSk9md1hX?=
 =?utf-8?B?R0JLbTE2YVJNMi9iZnVPOWphdlBPVTdTL0o4VlgvbWl1WmFsZmNjOUZYZnNO?=
 =?utf-8?B?MXNGZzBZRkpwTTQwM0g3RklHY3lMU3VSSEpmQTEyMkx3a2x5eXZHU3dlYVdS?=
 =?utf-8?B?c0dYY0h4VkRveW5jOWtyVkR0cFlmMFdLbGRhOElyS3QzNmJRUm8xQ0VxdG51?=
 =?utf-8?B?RS9iQ3BtZ01YQ25haTNUM29meXB4cXFySStiUldwUFlqNzZydWEvRkplYTlQ?=
 =?utf-8?B?eXZKWnhiTzVRZHdnTU5halNCVGdWWkpxcHFTOWlaaVh1dEdhRTNCV2pmOEps?=
 =?utf-8?B?U1FmTk8ySUM5ck1VTFVpcndlem1iNjlWeWJPNjNRaWJsMnhhakU4V2FxLzRS?=
 =?utf-8?B?OGpyVEM2Mlg4dWRrK3hPdFowNC81TGVVLzZ2amhlTnZ1cERDaG4xZS9TREMx?=
 =?utf-8?B?Zi81YXBKZDh0NGRxTXhoQ0tBRnhjWVlPczVUSm9IbzFrazZmNDlHR1pkM29x?=
 =?utf-8?B?VFVETnFUVHlLaGFnOE9CblZ1QVdnNHNUdEhMdVZTM3pRa3duSWxoNFpZY3JD?=
 =?utf-8?B?ZHV3V0l3UTZCeHlWTzVRYytQYmx3UmhaRkgrUDY3K290ZWhlM3VUL1JLN1J2?=
 =?utf-8?B?NDZBQnZiL0VFZUs5ZHE0VTNaWkorWEo5eVRJazROKzBJRDhFNUdwUnNVdzRR?=
 =?utf-8?B?VXJFL0xlM2htL1lyVEtRVU4wTS91L0J0OXlBZFJEV1ZjMFVoaS9aY3RNNmUv?=
 =?utf-8?B?VlZNYWNKVWlmY0FITk9RZHUwZjJzeHdLQXBjZ1JKK1hCVE9LcVBDZDF6UmRq?=
 =?utf-8?B?RGMxSmhaZlFUVTI1Q2VseVYrVTk3VUJnSjlCU0YyTUhPUm81cWIwbTlYSlA3?=
 =?utf-8?B?bHNMU3pmT1ZsS1Z0WnY4TnZPcWxRU2RjQldjVGY1NkdMdUZZdUh4MkFJRVVR?=
 =?utf-8?B?dzQwR1RFeFNJSkN1ZmNnaFYzaUhCM21zaUZZekhUWkZLQ1dFZE1yeG9WSjVS?=
 =?utf-8?B?YVB5STNuWlJhcXFxL1FyL2lKeUV1b3JoRWN5NjdlcWFTNUdHRW03SmtLcVVl?=
 =?utf-8?B?V1FscXBENGJMRE9ETjk2R256VWxXekV1Z1BkdVppS04xekYwdTFaS0lObWow?=
 =?utf-8?B?QzVFQkExV3laS2VXcmZ1T01MTnE2M3IxM29ydDkvcHVFTjNjVFM1MGw4cng0?=
 =?utf-8?B?UWttR2ptUElYaTRlb25BeTJaNUZoYUI4ZzdFanlwd1loN1FBVnJoTnc0bFhx?=
 =?utf-8?B?blI1ck9ZZXAxK2tlbWhoM1VpZVUwTHRWZXFyaVEwRjl1NW5JYS9FTS9WQlBB?=
 =?utf-8?B?dmFTQjRnVDFNYkl1ZytXL0NLM0gxbGJESFZaN3VSVjdkb0xqclR3bzFSZEI4?=
 =?utf-8?B?NldkRU5XRjlFQjg0NnVRV2NmUVhxVElBbnpIYU92SzhDaVRWUnNrcHUyaVNp?=
 =?utf-8?B?YkI5SktzWFBIUVIzejNVaEJUTERaZ21naVVuSGE4ck1weFBkNUJMNTdLa2RR?=
 =?utf-8?B?ZENsK05uTW9aU3BpdU9ucXJsdklHQ1dKYlBYa3B4bFAwcmdYUHF2dFljTXFN?=
 =?utf-8?B?Z0IwVFhKcWVoL2xuUWRlRUxRZkJGOURwUE9VVXJ4ZzFOcVE1Z3REZ25zbm0y?=
 =?utf-8?B?T2hXV1dEWFBXT0liM1c0Ukwvai9zU1BtWG9rM1ljZzdoRVlacEFOVXJJMUpT?=
 =?utf-8?B?bThwS3E1K1V6ZHJOMmgwYXdXM2U1bE5kWlkvN1R2bUZwLzBRRWk2SVFxS05q?=
 =?utf-8?B?R0ZTei9tSko3RDRFc2hqOENtZE9JSlZ4NEE2Z3M3eWFkQmRtb1c4QnpwZ3lE?=
 =?utf-8?B?WkZiSUI1Sm1acEpJZFJDeWJ4REtkc2gvWlhickR6UjFhamUxbm9lMXVFR3E2?=
 =?utf-8?B?Y2VRQ3F6ZW1DMXFmVFpvZXcwRXBJeUF4N09IZmdZUG9SVmhIUGN5dDAxNk1i?=
 =?utf-8?B?dTZ1OHV2b1FZSHNSdXFkYktNSGR5YmFBZGUxN0RWS3VsTk5oUEJ0NERpVW0z?=
 =?utf-8?B?Q09VZEdyYnZFRHdERmxZMzhHM0xEbnJNaFd2SzJVMGlwcllLcG1YTjVDaFYx?=
 =?utf-8?B?L2tIU1p3WUlQVzloenNxRm1GVlc1Yzc0c0tJSVN4RnBoUy9ETytGMTN5RUdv?=
 =?utf-8?B?UmZ5a1dMK2Rnd05wVmc5NnhiSVlMTjVvOXRJWHRzN2hZK2dJOGhadnhQOFp1?=
 =?utf-8?B?eVF6LzdWOUdwcWpVL2dGTEJHNThvbEZ2WjdiWm5TcDBjTXo4ZURsZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f237ac8-fd38-42d6-5806-08df4f389bc9
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999249.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 23:21:06.1429
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: letKjekcpSMaaFH0WLiSn+CPxz2+urU4CoRNY3ZJpmwKqFSKRX+2fk8GbLzNymCpi1qQTe9NFvc4vpPYDr6nxQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8466

On 11/30/2026 12:29 PM, Ravi Jonnalagadda wrote:
> - Both functions probe with max_buffer 11, max_cxt 63, 140 MSI-X
>   entries and 64 vectors allocated.
> - dmatest: 37.8 M tests, 0 failures.
> - Placement test: 16.2 M copies, 0 errors, 0 mismatches.
> - Stream test: 6.8 M and 7.0 M copies, no DMA error.
> - Placement test throughput, streaming, on the first function: GB/s
>   = total bytes / wall time from the first submit to the last
>   completion over all channels, median of 3 runs:
> 
>   size   | channels | DRAM->DRAM | DRAM->CXL | CXL->DRAM
>   -------+----------+------------+-----------+----------
>   4 KiB  | 1        |        0.6 |       0.6 |       0.6
>   4 KiB  | 4        |        2.1 |       2.3 |       2.3
>   4 KiB  | 16       |        5.8 |       5.9 |       5.8
>   64 KiB | 1        |        7.5 |       8.7 |       8.4
>   64 KiB | 4        |       16.0 |      23.2 |      22.8
>   64 KiB | 16       |       23.0 |      41.9 |      36.8
>   2 MiB  | 1        |       23.0 |      40.6 |      40.9
>   2 MiB  | 4        |       24.1 |      47.7 |      47.9
>   2 MiB  | 16       |       24.4 |      47.7 |      46.5
> 
>   * At 2 MiB, from 4 channels on, both CXL directions reach about
>     48 GB/s and DRAM to DRAM about 24 GB/s. More channels share that
>     rate evenly.

Thanks for sharing these results Ravi. Can you share the code for this
workload, or at least give us more detail about how the transactions are
submitted to the engine?

