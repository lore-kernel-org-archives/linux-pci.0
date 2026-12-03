Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317635;
	b=3DL6zIk8Bpvyv2EEWZoeMbvo2dhsRnwv98hdE28/tIig/DAqbDomA+8cHYwyWKkLQiUo
	 hIv3DMCK+9vuWtItWO+mDdPy2PY8wOgjvrq8jEw11154GQTupwKP3aW/shWQn7yu/sX6O
	 eNiR4zT5yiwRtdxOhOdyEbhGwNM730bk1f95GrXsIXcd2dTCxHHlvEaEbKG2sDLRtJTqt
	 s7SkJVVJhdlmW5dAcoPtDxMfTdvI/5b5fpzWDuIVr/oSgYPOhSV3c1bwOKDE5gdnPQ7ef
	 PcFhJtf0NyL1CnLaOIiTV4w4Th+5bRUREP3UqhhXBmfPiZiF4fR7qnE/aj+L03ylfHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317635;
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
	bh=uoBsVE3BvaBm5vf0cgKfXGne4hJ4yWApFCWOfJw/6vk=;
	b=zamF7KfA7G3iNefRSLWDeWCXApzuLf+eASS8+rKXYFsD8DcXRZ9MPXpeJww7j4GBCpmj
	 eWKlNW+p0P9DmFExZgXQsHFN6iKwQnj2O1bvya5xURyQro/qbvSvEs06gs1i0ZyR//jWB
	 XDitcnBB1/5iUO4vVTQtE7KQLuAfXDdq+SDXIuvLKEcElaxiyhogSpfwpwlFMFsjoMWL2
	 3WoceLfY8Y5L+u/t/q6UoHbsRDEseUBUdETqgFuNcDBH64BuSIUyyRuNY+cMFvvDIuwE2
	 DLlM+Yz+Sm7j+8tWOuq73B75NLLa619x8wOBAe+9rLCGU4XvXcti63sYm6GbiotXlpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AwllBti+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.8
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013008.outbound.protection.outlook.com [40.93.201.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 716D7606A333;
	Thu,  3 Dec 2026 17:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 716D7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AwllBti+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RL8MsIX/pDVx4qRWPGoSdMXR6tVZt6wILTE0hWZKX1ErkTtNpLjqwG1WL0d7GZPOOMe1KPnhFJpwq40o9Q0bCh/tfn2C/b7ccTAlgOYJX0/LtFzqxZ9uG5Nzf2NppCAawkDsHv2jzN5y+KqvYD4/d1PVXnyxiP0nn9PP65byrdduJ3618LWMoWmE4jcpsGI6ZkKP6NvaWvtJoX2r9u0RZp2SqRgnH8sbvhVReTAcKu15wb2eDgWIBnPSL0/mVY2taNQKK4xvbQRCEQ7H30siDUH0aNSsjxgfl7NbtGpzvXCJ8BJc2iaLqA1gKTvokmGZi8hLh8/SLUcz1MTgjslxiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uoBsVE3BvaBm5vf0cgKfXGne4hJ4yWApFCWOfJw/6vk=;
 b=hMpZKdQNhcGG7HmvfkrGo2SONCkvMFX9in/hX0a1oGHBbcIInc8ib0vC9EBPNk5q0sTOdfJt7DxgtAVgIrmcahwmtvj7rsANswxAhhS4OJJjy92ZG5eaoFAHANqhn/YbNLsUvdzKC0TS/fpyZ4PlQ19EC3K1D4u/GHdgSi+A4IwwcSRlrryGMhqdGUqSE8D+awmXmnWeHae4HxTi6+elslrsDi9F8BnG2eR2wDmAsNBvd/Z3BD97cLehvqnGESQfe8A4jHwaNEWfwVBiI5fTy4b2ny0INWMX00NnTKvr9W8V4kgTVXKUWTUbBBIqvBotS1TKDJDhHpDX6NdujXAQTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uoBsVE3BvaBm5vf0cgKfXGne4hJ4yWApFCWOfJw/6vk=;
 b=AwllBti+UXk1D/m4BELS2bNMrZrB6/Gn+GbAfOKR95QTWYhOpyfUk/b2c+c8sneQIyj6XsB3qmjU6lpyXDq3iS+UcIjTVYiH05LYakcb+AclTj7nKhKLrxrWD7+0m3B3FKFu84pIrSbhyWBf7uVKYgkPofmCXPIlDP6AoN35qUg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5389.namprd12.prod.outlook.com (2603:10b6:5:39e::8) by
 BY5PR12MB4243.namprd12.prod.outlook.com (2603:10b6:a03:20f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 17:07:11 +0000
Received: from DM4PR12MB5389.namprd12.prod.outlook.com
 ([fe80::1f4e:98f9:2c94:8e4e]) by DM4PR12MB5389.namprd12.prod.outlook.com
 ([fe80::1f4e:98f9:2c94:8e4e%7]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 17:07:10 +0000
Message-ID: <6cf80656-5573-4951-9773-dffb6b0505db@amd.com>
Date: Thu, 3 Dec 2026 09:07:08 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 2/3] PCI: Allow quirks to extend the link-up wait
 after reset
To: Lukas Wunner <lukas@wunner.de>, Brett Creeley <brett.creeley@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org,
 linux-kernel@vger.kernel.org, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>, Eric Joyner <eric.joyner@amd.com>,
 "Nikhil P. Rao" <nikhil.rao@amd.com>
References: <20261202-b4-pci-link-up-timeout-v1-0-04fba0824d63@amd.com>
 <20261202-b4-pci-link-up-timeout-v1-2-04fba0824d63@amd.com>
 <axEpmfJ5h5Sm5awr@wunner.de>
Content-Language: en-US
From: "Creeley, Brett" <bcreeley@amd.com>
In-Reply-To: <axEpmfJ5h5Sm5awr@wunner.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0037.namprd04.prod.outlook.com
 (2603:10b6:303:6a::12) To DM4PR12MB5389.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5389:EE_|BY5PR12MB4243:EE_
X-MS-Office365-Filtering-Correlation-Id: 59c1721d-1f84-4b29-5162-08df515fde4a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|4143699003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	9PAgEuemJCy9y87kfE1egIBRTuMV8u/7IMWySE/p9zHWEfsKCV89vXgb9M62e+PTSk2ni+J/25FfZg3JZtG5wrcar3EmHu+XGsff3qRYu46SZGSpJb+ko5Igd8tMslzij3tz3lj+fy89p1zB4daM+RVZmNVTVZdRZZPghWcKBcgSnWDF1mDr6TFrSvRjkhZXPbTXmo5/a3V4XSrXo/5/rC4Lx0OTZM3/pHX5cIaGe7tuVDqWNDEndYGxrF8X1dufBi8aj0iyvA+h203uAWKSQ7u3tXOT29//pge+TN43lTmD2/cPCa8ErjqFx2r55+f+rCbVjTBMz/2YYbdoi89LwehAlQXT5wyvYcGlEwUWY2ibdMhypCeaSCLFzihFYujB96iBWNUb+r8pBPR8nOKvgAmZyfi2ojhAx1R4A+BfF2S00zH34R0fTGVChsfOM3nQsGIOGv69OiF3vYzVTUwZhj3Tx07ujwHZ+bfRI8C+40/PnJDFKJoAfyaVI0Au5a7ofta4A35UxdoPxrzXSbq5RVRuCBDl0UrCbUj77m9VRFEMrqhcpR8munRGcH9l1SOhyFeUWzkBrHe4StLrqk3hWmO0wsmeTu29poVRs9nZaa8tvDoxRi6Bz903VQ6969PLg2xi0qCCn2pibaVPAuZUUq5ISgCeTYH2n1lH4MJ85wM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5389.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c2R6OXZNaGRYOWhLQkNnK0tJbnhadUZMdFhPVk91ajR5bTdrYXJ4b3Y3YUN6?=
 =?utf-8?B?aEVyVWs2VEtiMnJJTE4xdWN1UStldWc0REh6MnFkMFI3d1NyWXNienhWdlJ6?=
 =?utf-8?B?RW9Iei9qdzNxc3M1YmF1WkFCaG44dkNDMlNuYUN6UjNIbGFFRWFlQm9nSXE4?=
 =?utf-8?B?VktvM1hnemdENGVZajVPMEFjZkI1Ymdhd2RMajB6WURRTjBiZzV4bUgrVFVo?=
 =?utf-8?B?TXdwazRKU2UwRWovVnRzUzBtTkRPRlNHc1c0WmJZcnlNMjgxVW9ZcTIxTi9E?=
 =?utf-8?B?Y0pSYWI4a2Z1Rm4xZ0JlOTNsaVlqZS8rN2p6TGp0VW13eVZ6RVkyRXZjR3FP?=
 =?utf-8?B?QmxMaXN2U0thZnA0ZU8xL2M0aHZRUE9zcUxFcHRtdlY3R0hIVHVsYzlraUF6?=
 =?utf-8?B?THJ6SnI3dGYzRnhaNndFaktIYk5WdXhhWW5HL0hPYys3ZjJTSmk2U3A1ekNo?=
 =?utf-8?B?MUxZdC9ORThxTmxaZUpuMm1KSmI2amcwWml2aUJZRFFWVG9JdmtqWHhKdklj?=
 =?utf-8?B?RjVvTTVLeFVFNXQrbVM2eGhIbEUzT0FoZExYM2xWYUxHb2lsUGJGeDhpOTlY?=
 =?utf-8?B?THg0bzlIa0EzOFdiSFd0SG1ZRDVuKy9Md1JtdUUxeUVySXlZbUFZd1VLS212?=
 =?utf-8?B?REpkSW1rZktwdWtKVlh5Mmh0SkZmR0tsNWFvaCszM2hsMU5RdHZXT0FJZVNS?=
 =?utf-8?B?YW1WTWM1NENDaUd2N3pMdHcyVVZLemUvUzVCM2tpRWhUWWtTSjJMa2FCdGZa?=
 =?utf-8?B?WkZCN1I5NDdqSmRMUytxeHZJbjNnMFlmZGRXVnRteHVEeHNzRGM0ODkyNU5s?=
 =?utf-8?B?V0NmYU5NWitERHowcFF4bjEzTmVIK00rdUxVSGFzNmNuU1FQc3BTRVZRd29R?=
 =?utf-8?B?WFVtQlRtQmYycDUxTzFjTTJpQnl0NW5YdVpBaEs0ZUpsR2ZCeFZOeElpTjZX?=
 =?utf-8?B?L3lmTGg3S1dNWHF5ZnZmVEhmMkQ1YXJIZ1Ezc0U0L0RyajZuQ0FDbzhwdXp1?=
 =?utf-8?B?T3NBZVJTUXhCeExEaUVQeXRMSS8rS0JkamV5N3NzRnZwUzFURlNrdHlDMFFl?=
 =?utf-8?B?RHR1bENxeVBhS0w3STBSQ2tFWWtMS05ONzVDR2Q1V1dCcFlzQ2ZtQk5QQTdm?=
 =?utf-8?B?ME03Q0RqWC8zekxNekJNL3oxVlJwb1JjL2syNXMvNmRqa1Vvem8vWDkvRUVm?=
 =?utf-8?B?eFE2amhvYWFWVEVZSUxhOU0vMnZxbDhXNzl1azVQbGRiSVNIeEVJSVBaN3F3?=
 =?utf-8?B?ekNlRFNOa0pFRVprSHFFc0xjdDJvWlM4L0FFYys4TXhvZE1LS2xhWkJsTG5P?=
 =?utf-8?B?QzVCRlVBODdUdkFFZEV1cGFNNnVyWndKSjl3Sis3b2E5VXhvTXowKzZ4NnRU?=
 =?utf-8?B?SXJTWDZ1YmJJMDk1eGdRL2VZbmNHZDFGd1NpbkNsU2pUaWZpQTBFVjBJL3Mr?=
 =?utf-8?B?V1lMMDFvTTFBbTl5ekhnUnQxTU9oZWRCajY1KzY5bnJUYXB0ajJQcVh1OG1M?=
 =?utf-8?B?ZnZxN1dXL1hodFZydkpvUzlCMGp0U2duYXpXUHNJMUhEVGI2UzJodnRDZWRi?=
 =?utf-8?B?SnBRVVh0MVNoREYrYzlPeFlRdHFqUVBmK0NEdkdsUXR0U2gvZlRnWGRrWmdL?=
 =?utf-8?B?MTliT1hyQkdCK1dMaFhxdEh1U0ozRUN5SUE5Y3oxeUNCZkY1Uld6ZDZQYVB0?=
 =?utf-8?B?clZxNGFqeWdMcHl6SGpLUlc1SWZBbFBrKzBYTjIwWmJRLzhiYzE1Y0Y5bWhR?=
 =?utf-8?B?S2hRWFNmUFUxbFJEYVpqNGVxQXRXaHozdEF4TDUyRlVrMlVSWW1tV2Q1cmhs?=
 =?utf-8?B?aHUrZHZNaHZBSWNNU1g2eG4xR0w3WFRwNjN4U0VMelZLSjRQVzFhME9QWFI2?=
 =?utf-8?B?Sm1BVjRZaU5VaU1sNS9sMEN3WisyTHZtQlNqaUhYV0M5c3RRem9oRTVrd1Jk?=
 =?utf-8?B?ZUU3NFZkTnNwc21rU0FjeTdiTEg5U0RDWW1nd3N0TXliVEM3bXZ2WHZJME9U?=
 =?utf-8?B?eElMYVgvZS8yczdlbEN3ZFZBcitKeDh0ZWlVN09lZlIwVmVHNGZWWFROdVFx?=
 =?utf-8?B?dDdaMFk0a2JFUE9ackdwajFuNmhENnl4aTJTYVFWdVhhQnVuMEtmREZIZHBC?=
 =?utf-8?B?VnF3SFJYSGNBYWxhUE0vTE1rMkc5SEYwbE14U29EZFEvcDlyckVLOWtZSWdr?=
 =?utf-8?B?aWxRTkVJWmh5WmRxdjQwdFdqQllaSWFrRWJvVWR0b05XcmE0NVVHN2t4NVNF?=
 =?utf-8?B?TzVkRktvNVFrQzR0NDRibmxzZDkwOUlmZS9CNThrQ3NzVEpLWXdDUjg1UTNn?=
 =?utf-8?Q?iRJo6dLMhsy0X2Fg6Q?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 59c1721d-1f84-4b29-5162-08df515fde4a
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5389.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:07:10.4866
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hiMPrxcG+u1xBEleWAoizJbzKhIwRGUUHx1IyKB9i98duN/3yj9+lEPxSIZ0L90pwyHth6oE8WdcmcCAVTOAtA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4243



On 12/3/2026 12:34 AM, Lukas Wunner wrote:
> Caution: This message originated from an External Source. Use proper caution when opening attachments, clicking links, or responding.
>
>
> On Wed, Dec 02, 2026 at 04:43:27PM -0800, Brett Creeley wrote:
>> +++ b/drivers/pci/pci.c
>> @@ -4614,12 +4614,14 @@ static int pci_pm_reset(struct pci_dev *dev, bool probe)
>>    * @pdev: Device whose link to wait for.
>>    * @use_lt: Use the LT bit if TRUE, or the DLLLA bit if FALSE.
>>    * @active: Waiting for active or inactive?
>> + * @timeout_ms: How long to wait for the status change (in ms)
>>    *
>>    * Return 0 if successful, or -ETIMEDOUT if status has not changed within
>> - * PCIE_LINK_RETRAIN_TIMEOUT_MS milliseconds.
>> + * @timeout_ms milliseconds.
>>    */
>>   static int pcie_wait_for_link_status(struct pci_dev *pdev,
>> -                                  bool use_lt, bool active)
>> +                                  bool use_lt, bool active,
>> +                                  unsigned int timeout_ms)
>>   {
> Can you make it so that pcie_wait_for_link_status() doesn't take
> an extra parameter, but uses pdev->link_up_timeout in lieu of
> PCIE_LINK_RETRAIN_TIMEOUT_MS if it is non-zero?
>
> That would simplify the patch considerably.  Patches that deal
> with non-conforming hardware should be minimally intrusive.

Makes sense. I will fix in the next version.

>
>> @@ -4833,7 +4875,9 @@ int pci_bridge_wait_for_secondary_bus(struct pci_dev *dev, char *reset_type)
>>
>>        /* Take d3cold_delay requirements into account */
>>        delay = pci_bus_max_d3cold_delay(dev->subordinate);
>> -     if (!delay) {
>> +     link_up_timeout = pci_bus_max_link_up_timeout(dev->subordinate);
>> +     extended = pcie_link_up_timeout_extended(dev, link_up_timeout);
>> +     if (!delay && !extended) {
>>                up_read(&pci_bus_sem);
>>                return 0;
>>        }
> Why is this needed?  I'd expect the control flow to just fall through
> to the !pcie_wait_for_link_delay() at the end of
> pci_bridge_wait_for_secondary_bus()?

After taking another look here, this isn't needed, so it will be removed 
before another version is sent, which simplifies the series even more.

>
>> +++ b/include/linux/pci.h
>> @@ -434,6 +434,7 @@ struct pci_dev {
>>        unsigned int    no_bw_notif:1;  /* BW notifications may cause issues */
>>        unsigned int    d3hot_delay;    /* D3hot->D0 transition time in ms */
>>        unsigned int    d3cold_delay;   /* D3cold->D0 transition time in ms */
>> +     unsigned int    link_up_timeout; /* Link-up wait (ms), >5 GT/s ports */
>>
> I'd preer link_up_delay for consistency with the other fields
> in the struct.  I'm not sure the >5 GT/s limitation needs to
> be mentioned.

Also makes sense. I will fix in the next version.

Thanks for the quick review!

Brett

>
> Thanks,
>
> Lukas

