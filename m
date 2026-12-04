Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796404755;
	b=qEYBqQMI2cb+7RXhX4E3i1FoLitvuORo8oj48kizJWYOmq0KTlgR5hmQg+yrugrKnZv6
	 fnkdgqH/uL8P0+B6kC55s/tdZjc6/G7a6+Qq8tuLUbuoXM8gGEzW+Jzs1+73Y5trgTkx4
	 v3laloxb1VVM43VVSWmww77VV9FUTFE6P6FPiF1Am5PwKyScY6rVEswKi7rYEGGQmWOM9
	 4UTQs+ukXRxhlyABZLxWSYRLQorPnNFVltmDMDIyCkh7T/OTOrYgQUwxqVT671i3U7Jgy
	 +TXnDhCFuqZPIjc7AhW7uVQYgd5QYr4GQOkeQYngwjOkDc2piJJYJm38QzLhSUiAMPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404755;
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
	bh=vGCnVehqY4CfxpBkY1UYrck9E7hhugoA7aQKwdZhT/c=;
	b=otMjrCpOMUcdyjQ3klAN6mo1LkiU9PgXDwclPgP+Y8Z6gINvQ+eZSewYE2Xyh9FUn30L
	 z2djpOg8erJ4v9j1mCeJQyD4YhgdGWzI+BcQuY7vJ3UC5H1htJo+4u7qrqBCr81DG0/+i
	 t341dH/A5PyqwwyV1Faf3HBWI462b/JFQgvkqOiwCQZXlDGPocJFm92VSYDFVj7HERHW7
	 J+eSTsq4+FPFz0YfD6Jwkz1ouCfNwlj9Tb6WwUU1QNbPuc4AqjU+iHTAhVFgEm6dJh325
	 PKsUYzmKFopuSm/Jl80zszVRe2t+bbCb3fPOcePP2DU2RH1X8zE3kpCGoZWckZwG0qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DMWxBsq7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.26
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011026.outbound.protection.outlook.com [40.93.194.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E9E606A332;
	Fri,  4 Dec 2026 17:19:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57E9E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DMWxBsq7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A4ImB8eHnfJ7maf0bCIHzMzU/txGe41TGgo81wqBH7tPhUIotanFJi3KUkF2J/8AgmCbNLASLuWkvv23KH5u9/ZVmiu+lX8O37cnzyJjbgLzIhom3Qg55zVRjpgcJnX1YIkGVI/2mQIRz3hPF8rotEbM8GqrA8gUFm225P6t91HjE2uwN4oRE4+LuoVZAjwOi2iGmDFdbEFipGj2EI/vYiv1ZWFM4WMBBvH+Wtf69hL8g/Ieo782OBT3WUctVD1w/aE6XiGxZVCwcAxHiVip6FmmCw5qsw6OsxOXEdQW3iD65/GDMVOQwIOnn9jPRw6QP9LooOB4dV5zb5WpiST0Uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vGCnVehqY4CfxpBkY1UYrck9E7hhugoA7aQKwdZhT/c=;
 b=Ee4WakDKUGJ5O3rbAVPkfxKkcvo1x8fN3thUl7immUgpZPlofLfAsHfrklyYCgnOIA/myPByR2QEGKmZoSq5istnrCd5uVEMVWeMTOCYEgZwGIUsgluoj6Xkhd0wRCKNoFWByZA2xr3znIh5hjUgfpSZZjRkTSxmIXD+duFZKWji7L/fbU/R+PjDqRKPA2lGSRG7zoM2z31HcJiZkHdo7MvS/YiUwxlBoKrHDwHZnXsrura92az8eDIIOlhtF2gdg+JzvQkG6Y79kHVRkKrgRBcSYFIcZa6yFa96EAjngR+1SFUeELxEd4emUWed+zOp1Z6NrYfG2gXCyxVl7FzYqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vGCnVehqY4CfxpBkY1UYrck9E7hhugoA7aQKwdZhT/c=;
 b=DMWxBsq7Vzg/LvvqRGJJRXIqNCK5lL97Xa1K8I1pnO1+j1XP0+I1N6LZ9gLosv7pH5ZWqgHkyDpCjJDm2wggjOxY/SP2BS6cCGgdqh+KUxQB1zmT5+haiNjlrMuggaRHbwLA/RArUHA6VVCJTQ8cC6xd/7SxaNe7ei3LCQ7I/Ls=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5389.namprd12.prod.outlook.com (2603:10b6:5:39e::8) by
 SA3PR12MB7782.namprd12.prod.outlook.com (2603:10b6:806:31c::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 17:19:07 +0000
Received: from DM4PR12MB5389.namprd12.prod.outlook.com
 ([fe80::1f4e:98f9:2c94:8e4e]) by DM4PR12MB5389.namprd12.prod.outlook.com
 ([fe80::1f4e:98f9:2c94:8e4e%7]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 17:19:07 +0000
Message-ID: <290ebbde-e326-49e1-a72f-d5a7bfbc8119@amd.com>
Date: Fri, 4 Dec 2026 09:19:05 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] PCI/DPC: Increase recovery timeout to 60 seconds
To: Lukas Wunner <lukas@wunner.de>,
 "Ziyou Wang (Lenovo)" <ziyou.dev@foxmail.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
 Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>,
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Brett Creeley <brett.creeley@amd.com>
References: <20261106082612.1840817-1-ziyou.dev@foxmail.com>
 <tencent_BB887B4DB8D2131AF5026893E0FE567D6D05@qq.com>
 <axKZk6YJzi-gvlIR@wunner.de>
Content-Language: en-US
From: "Creeley, Brett" <bcreeley@amd.com>
In-Reply-To: <axKZk6YJzi-gvlIR@wunner.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR04CA0059.namprd04.prod.outlook.com
 (2603:10b6:303:6a::34) To DM4PR12MB5389.namprd12.prod.outlook.com
 (2603:10b6:5:39e::8)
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5389:EE_|SA3PR12MB7782:EE_
X-MS-Office365-Filtering-Correlation-Id: a62839eb-cfd9-4c8c-b3e8-08df522ab417
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|4143699003|18002099003|22082099003|56012099006|261022105027099003|261021123027099003|10067099003|11063799006|261026121527099003|261102123227099003|261026140227099003|261022075727099003|261009223027099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	D/I+I4AtORRWVusMcEWyS2UfOr7m8oRfAZOtUnBqTDzGcYVQU20/THNjF9RrsOEjfYTO0gg4FEiCaGLupKc0TZVpK54KFFdUQQYsypNClkM9aYFo1asMRlv/kG2SsodB3yvL8XGLWe2EWmKuQdBlGO68adZc72Rp7ptlqXAfLu6qPYazUo8Nc2JzLYl/u3JmwZOc2sKMqVjjq9dA77pFyUkPHDx0FdeGoGYCYVhqThvkUiKFaVz4sU2sQv7JhGMDooTtaahlHkBrpqjx+cjbHtH3hFs3VqsR9cB8vXp5O321VI/FFUS7Y3DZpY1n/CbxxJhbdiHn7dbpT9WinJsg0WLjV5GaJXD+A5zmM6nCQelsXl/F8CUBYCy2gBNNExWOJLMwy8zhu5HvIRHU4NkP4dkCzGGPgSwcf7ZranjrxzS0amOs/zCpcRIoIcli6Wug0mSgwH4tn/jgBhhCW39poKKs/IxHMC5QkwtoJ2Id0drEn44/1nvga/1Tibcj4eQBGEmfvS8UGi9O1ZMHRj3p4uL9ySS22+lxf9HjIfxedr6JIAVCA/46b8YA0zV5dqtIZ4LiwQ532nQl/tTHWFs3AD13I8wTnLLJDvvUOKoUO+G640+J+0iKRuuGMvselW7uTNidiwRKcRVYEICwKNTKrpOchI/ZV+HRMTYbhkb53lc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5389.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(4143699003)(18002099003)(22082099003)(56012099006)(261022105027099003)(261021123027099003)(10067099003)(11063799006)(261026121527099003)(261102123227099003)(261026140227099003)(261022075727099003)(261009223027099003)(261021121427099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NFJJTjlDeFBSalI4S0lQdkJ4Yld6QW1pRm1KN1FHdjJtWk1sMjdXOVh3ZHFk?=
 =?utf-8?B?c2NzaCtIUXgrWDJQY0Fnd29vM0NqdEZJbmpVVnp3RStSZUpLczVmS0svdzlP?=
 =?utf-8?B?U1ZxdVpoMHZWb04xREcvSENXbUpLV0p2MUQ2dHdWVkNueExEWkNCdUJTL0xu?=
 =?utf-8?B?ZTJpUDdlZE11UXlheWx2eTNJRmtWZEZqSC9FelBLTTdjbWZGNk10VEpITWkw?=
 =?utf-8?B?NTBWNXQ1cFlNSjl6dmk5WUphc0RXdU5XaEdxU1pVcU9sc1FwZ3VMbXlWaXQy?=
 =?utf-8?B?S1dVUUcyYmlTSkR3UnllVkErMmo0SjRvQmtjcFJZaTFiTXJXVXJqVkE5V3Qw?=
 =?utf-8?B?RUpVVzJnOFY3Tk9UeVpyZzFBWTVzNllyU3AwMG5MWk85Zyt3WWZNSzJnYUpS?=
 =?utf-8?B?QUJEbWJwVERLZnhROGdramt6aHJYVG92WWNDb0RPUFNVY1YyY0ptTUp1RFMz?=
 =?utf-8?B?VUIrU2hpSmFZL3dBR0RlS3VMQ1lLVjlyZkY2ZS9memtTajg1M0J2bU0vbEZM?=
 =?utf-8?B?UG1BSHRtUkxaUmtwR1hwdlhla1Q4U2ZlU1BkRkhOdEh5Vm85a2pudXJFenpN?=
 =?utf-8?B?U3M1OGpyOVZPQTFUVVZCKzlaVHdVUWZFbm5Ga1QzV2lLbkM3RldFWXRIQzhT?=
 =?utf-8?B?ZDRJb1JSdkdpL0FHdnB3ZmFURzl3SEZwRm1Vd3ZkaGlOeHBNeGloa3VzbWhB?=
 =?utf-8?B?cGdXQzFhTDh3U2RKSWkvSitYeEh2YnhqRkFjWG52K01aMVUyYkhQV3MwMTln?=
 =?utf-8?B?TDFyWExBeURYR05nVWFCOGhLeDVjL2syajFSb3FNR0JYVmRsd1pJVmhkREZJ?=
 =?utf-8?B?aGloMjhaYnc2OFNQNDFpT0R1UzRHeUtXOHhsYndKWFc2VTFxdjQ0U1AzOFZM?=
 =?utf-8?B?WmYvNEpOazIrYWYvUE5WbVgvVVludlFHaVdZeFk0TXhtWjM0c2tGbDJ6M2lB?=
 =?utf-8?B?cEpuZ1plVzQrQ2trMXVzRWYwN0lOWlkvQW1oZUhVb0JFQVMrRFBSNmI0Q0dB?=
 =?utf-8?B?OXdwQlJuQ2p1dk9pZ3pucGk1ekJQd3d2MERYM0daVmFVZUlqclZaSTFweWJo?=
 =?utf-8?B?OTh2THdYUkJGR3h6S1pVY3pNUFNRcXBtOVpVcE1qdjZrQVN0eWF3bmhjYVBa?=
 =?utf-8?B?T3NTb0pFd3F6ekJySFpqdXpSQ0xuS1JoWGJYVGNScE5EZnNEeFlpVkFrOW5T?=
 =?utf-8?B?dGtSSVZxb3dtSUw2Y0hrc29MNnpIZW82U1BHSlBwRVRVY2NBV2VNbmpEM2dE?=
 =?utf-8?B?ZWxhU3ZaM1RLb0NvZ1lwOUtZdjUwbjROSHdnZFNjMGlLUEVOdE5aRFJ4bDA3?=
 =?utf-8?B?S0YzWnUzc1huaHF3OXNJM0JCZlpQak1wYml5Ymp1YUpDRHdCNHlmOE5ybDBR?=
 =?utf-8?B?ZlY3bk85NTBXM2NnZ05iT3BYcXkxaVMxV1FOZWFjMTltUkk2MjJmQkxBajN6?=
 =?utf-8?B?Vk5nTVMzMFdKRldDR2gvQVkwT3RDV2xhakZiVU53aElIdE1VbU4ydjZsWFdO?=
 =?utf-8?B?bUVGVlZ3YnRLWTZmQnZvbkJ3UVl3WDh6SXhDS3Z4WEw4TnlFQmtNZEVERkZh?=
 =?utf-8?B?ZGhoU1dPdWF4c2QzdGE1NGpEeGVmRWRiQnBaMDlORXA0NExvU3ZvU0ZNcGhx?=
 =?utf-8?B?ZzRUcUJYVUFLRjM1VmpGeFd1TW9iQk54M1d3UGlaZWFvdnNLYmxJK2t4Rk15?=
 =?utf-8?B?R0FzRWczRlJKWVltR0o3Mnczd0E5SFE0UkdKeU1qNXF2bmdYVWJzKzk4Nzl1?=
 =?utf-8?B?SkNTdFZQT0pnNXFVbDRlU2tUa3lnRjY1ZzBPSXZucVNHTzdsWFZhUXdmWSsv?=
 =?utf-8?B?Vjc2NHJJMThwajZ6Nis4K3pJTmlHcW91cmZSR0JNc2c5RmZZNUlUOVcxUjlN?=
 =?utf-8?B?M2lReEtBbGxzWTRLTmtWVTJPR1lSMUEvam8rVWJOR0dHQ21IRGUySGFYcmVQ?=
 =?utf-8?B?TnU1MGdmemhheDIyYTRCMlA1MkdKNlpwMlVhamlTbkZwMyt3a1NmYnQ3Qk9I?=
 =?utf-8?B?TkpNV2tYQ1NKcGRDcENZVzRVZTl2NFRjbWptdktyWTlaTEhacEtOZUR6UGda?=
 =?utf-8?B?Tjhxb0tIaGdLUGZoRlFaT09BeVVHdWswRnBUSmVMUGhuaXRGYnNwYURuMklt?=
 =?utf-8?B?ZnJQU3duc2JRM295dEg5d1NPdFJXWU9kcjY5S0JSSHFBOXFyQTI1ZWZEcEVz?=
 =?utf-8?B?MVBiNkVTOGI4WXdicVdwNEJZZHlpNk9PU0V6NlJNb1RpZ2k5UWNhMXkvdCs1?=
 =?utf-8?B?Mk8wK1A4Z05aSS8vMEhaMjZpbzJ1TnZNRDFyb2Nxb0NJMWw5eGRpVCtNY2sw?=
 =?utf-8?Q?a6Ns6zvfMXerZfNK70?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a62839eb-cfd9-4c8c-b3e8-08df522ab417
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5389.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 17:19:07.5382
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RGlC8QLT0UhHkTcK0tk+LblSfcbdxFd/Oy31mFgGw0WaWMGoCHVBQidP2WDf2q4Xrb6hVJhah40YKzUG3Cq0WQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7782



On 12/4/2026 2:44 AM, Lukas Wunner wrote:
> Caution: This message originated from an External Source. Use proper caution when opening attachments, clicking links, or responding.
>
>
> [cc += Brett]

Thanks for the pointer, appreciate it.

Brett

>
> On Fri, Nov 06, 2026 at 04:56:55PM +0800, Ziyou Wang (Lenovo) wrote:
>> +++ b/drivers/pci/pci.c
>> @@ -80,7 +80,6 @@ struct pci_pme_device {
>>    * limit, but 60 sec ought to be enough for any device to become
>>    * responsive.
>>    */
>> -#define PCIE_RESET_READY_POLL_MS 60000 /* msec */
> Please delete the code comment above the #define (since you're
> moving it to drivers/pci/pci.h).
>
>> +++ b/drivers/pci/pcie/dpc.c
>> @@ -116,12 +116,13 @@ bool pci_dpc_recovered(struct pci_dev *pdev)
>>                return false;
>>
>>        /*
>> -      * Need a timeout in case DPC never completes due to failure of
>> -      * dpc_wait_rp_inactive().  The spec doesn't mandate a time limit,
>> -      * but reports indicate that DPC completes within 4 seconds.
>> +      * Wait for DPC recovery completion.  Use PCIE_RESET_READY_POLL_MS
>> +      * (60s) to match pci_dev_wait() timeout.  Some devices need >5 seconds
>> +      * to recover after DPC containment.  The 4 second timeout is too short.
>>         */
> After this patch is applied, nobody will understand "The 4 second
> timeout is too short" unless they dig around in the git history.
>
> The "(60s)" is problematic because it needs to be updated whenever
> PCIE_RESET_READY_POLL_MS changes.
>
> pci_dev_wait() doesn't use PCIE_RESET_READY_POLL_MS.
> pci_bridge_wait_for_secondary_bus() does.
>
> How about a one line change à la:
>
>> -      * but reports indicate that DPC completes within 4 seconds.
>> +      * so use the same timeout as pci_bridge_wait_for_secondary_bus().
> Thanks,
>
> Lukas

