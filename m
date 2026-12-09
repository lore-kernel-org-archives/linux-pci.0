Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796848359;
	b=3t9b4m9qpHyMM04WFMtfE+RW5u5hWjalaL7vXRARZV7MIwoBAsqsvcd2F4QpkJvb0oI8
	 bleJcQbrUkDCHflPvvTaTR++sGeb6JVW3HnCBzIpeP4k0IcR9ovTBYNrscWlK3liNJ6YX
	 TwR5RcdTcRP3ceslvTOMTuR0Xqt0r4/FReoRPIw+qMVZ4psvWE4ol7TQKC/wBuKWX8iuI
	 jcH/VvSCskfV+rUgfjLMnL1ISbcj/RhV2uLA1VZFmAAnWrmIFK8m8ZZhyKKAF3+wKmGUx
	 6+bUxWcl8LAeNiwA9bvB2Aqt36LNGvweAfVTq3cz1/nZTpeARsJWqbaldBIhIbbW57A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848359;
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
	bh=xghLa7R8hxxA71fHtJ6fPvZRk38AHs29cbZcbIANQrc=;
	b=nTtm71rUF+c6i7Krd52VEk56FSmdts6aE/NLGgLgv8rcSlrFmlVd9js+HzGdIQkS0T7M
	 OuMJFHau5wq+OCH8k2KSl26SHEWv0p7t62DkOCMH3/2hEs8HnCYTuoFbaIvE5vv0Rh9/v
	 l6/oRv2nteA2azXwUpIdihyJz8Z8gphpxTkPkoLbcZ03jWv2SjQaALfKMLYBxX8fQNZUI
	 wRYRzM6R+dkKLtRdJKErGM+Bwoz+QTClp+LbeuPZeNpI/ZBX0sGHJtlggxxY2u7GlSCDF
	 AnJwGjV1lc6/f2Y6VmUO6JU/32YyZPiU3yElbOzXX3OI7zzvUagYIqWgM8du7FIB2wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=B9wxQU5D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.30
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011030.outbound.protection.outlook.com [52.101.52.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88EE4606A31D
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 20:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88EE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=B9wxQU5D
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sGrlIEPiKbfkX5a5g+WGT6/o+LGDBw+0KoMeDDHxnG/14wTiOxQIiVpXHxlD29NrxbqpvwoeJuq50EuippOu3XHiRHZvBo2QzuUM7WrGS5MXcdI/xV5r3u0PLBezDvj+c02U8ChiqWraE/PeyDy48nZjrH4JhsR0db3UrTqUQcfLcqqZMN8JMpXNfHONwLTRizbexEsqfJSqtZvhupMEXgnGA9JDsYaKxaOX7RUMSOL9wCEhwPg5i/sT86EghkC+xDTTgMHAODtHPpC/6PG0rnpsoODSTUZAL/jkvcSM9J3GzYrrYrBznUK1swdbzVgMv4n+FwMloV+fX+Llow7VDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xghLa7R8hxxA71fHtJ6fPvZRk38AHs29cbZcbIANQrc=;
 b=quDmQ2Nhkx8h3Cnc9yHaRPN2kwyu2UmP+cEo/FsSM0poSDNrCXyxH6Afcj5eNa6r+b21FagZmTIe0qXWCEVM1OJ1qUA92/ZBvFY84tsJRS6OET67uK66rEJ8a7dQ4h58eho8QQbpWj1tLS8jTPSR7N+8jt6ePWVjMhlxC1IblmPYPhR0vze7b3nFAA1C8xaqBd3UUItpDAvHDVmatBd0bFPA5YdNwP/WUqgpzUD7B09TXKS9Bup4aaY/Kw5ma6OEr3In1ZiFvX56ZmcMc3jfkx4hZLv2e54i4m53um2byqlYZ8Df+XrubmjXIRPRZbCYduoBe6cCs0nKLSjzGlgryQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xghLa7R8hxxA71fHtJ6fPvZRk38AHs29cbZcbIANQrc=;
 b=B9wxQU5DsGHL3SlWlLs4jOqKRryYSlujyxN8GJ0GjGVvCMWCXuavwT2H7iu1llcqPLNIkYijqWP7Id8D9wCuEnEoqjV7DwgBvNu8hCKpELwHEUpa9cdsxnTxdaiLof/w1EH4cQ/GTPsZRj/6VAH7plyB+sAactbFCvTvYv6jsNs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 CY8PR12MB8215.namprd12.prod.outlook.com (2603:10b6:930:77::10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Wed, 9 Dec 2026 20:32:32 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 20:32:29 +0000
Message-ID: <7e9cc2c6-f031-4a0c-b130-c075e87b88ba@amd.com>
Date: Wed, 9 Dec 2026 14:32:27 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] PCI/PM: Put devices without a driver or PM ops into D3 on
 suspend
Content-Language: en-US
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org
References: <20261209-pci-suspend-unbound-d3-v1-1-8a868d59765f@amd.com>
 <sashiko-outbox-259608@kernel.org>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <sashiko-outbox-259608@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH2PR15CA0019.namprd15.prod.outlook.com
 (2603:10b6:610:51::29) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|CY8PR12MB8215:EE_
X-MS-Office365-Filtering-Correlation-Id: 29534da1-76ba-412a-755f-08df56338b6d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|10067099003|261022075727099003|261009223027099003|261026140227099003|261022105027099003|261028144727099003|261026121527099003|18002099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	PeLr1yM/mfpB6RYaLv9JsmPrvbLuxY74cE/pTJ5W3pGYqjg62YxVOLVqTknQeNGFU2NIbzO5A1FBgl7iJrN19cmVhehb7ziTdb8rSubV3EEjUvIouj9ebtZUTS6q041YDJNsM+tHt2x2feBDKoNrhJiHRYInfOiF6y4Q5n+eyS+ZJSg1GwonihotR+fJ7TYjCRfGRg73c0CnPvgzyKkwiWr4IU44Bj4ZoU0lET8QDKW4siiAuX33EtrWOD16AkNtZO9CXIFXeLtaN8CIrcL061JgZRBjKOkPC4TW4jHYVecWts6s3Ow7qfdGxKHM7jM82G33SPlh9c0GNec3rF/xqG/T5zbnBzv2n/ZQdYl1brHJL+WRFZ8ijSy7HiCeHe7wWpsKD3z1F/01YWUwpHTQhjo3wJuHzeSfbccKk17G//WQgWg8nVV2s2iJMgY5B+oB+YDvz136SJvnQb+cuby4FrROmskjuK31/MY1b4LiUZjpIzzDHkUBX8jbw1OoMC3x8KtEkDfVCNxUpAWF1lL/EogfnBVpvvtbtc3lSJLbdNcTgBl5onrhX0ami2880P37zyXCBY3xSCvT42kJzBXet4VD99Bs2oCop0EkyaM2dzh02Y8YLo+mzOXyni1/TMgc
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(10067099003)(261022075727099003)(261009223027099003)(261026140227099003)(261022105027099003)(261028144727099003)(261026121527099003)(18002099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?elZHRjVSUko5QjI3b05pQnJ6UWJXZ00wc1g4TWZFenV6V0JKVlFsbjE3Zy95?=
 =?utf-8?B?VTdRS3JFWEE5UkF5WDh5dVlOeTlKSmtrVjhuaGhuYzlIR1I3a1FybnJJK1Av?=
 =?utf-8?B?VmZabWczd0U2SFpTdVpJMmhNd1g4bHFRR2hIVENnK3dvNEJGby9PSHF2cTZZ?=
 =?utf-8?B?YjdPa0hBRlcvQ24zbTZnS1gzSG1MY0V6MUZoTUdDQnlmUlNLTUFlM3NsQnhO?=
 =?utf-8?B?UG9UVm44NmhaNUpMZ29iM01rSXZMV09HZkNmb1hHYkcrdjJpWVlzalZRd24x?=
 =?utf-8?B?OTJPYjJnNXJGUXZXS1MyM1lHQ2o4RmFSUXFxMjgyemtFRlNsTlZuaXVMVHZ1?=
 =?utf-8?B?Y01kbURoQUoxVmg1Y3d2bW0zVmwvZWp6dzhsb3g4a1oxK3Z0Tzk4NmE1c2Ji?=
 =?utf-8?B?QXFBN1ZWM1RvODRvQnJxNjR4YS80WUhZOG1jZzhiTHpOZldUT0tEeGE4dHBY?=
 =?utf-8?B?V0Y4eEN5d2lmK2ZkaDdBNFhMWDVyNmpTTWdINUZSbktjREFoR0poVWRSdUo0?=
 =?utf-8?B?NjVYMlEvQUtyTGs0YnZBUEJIdEJibzQvNEdZQ2R4a2xSS0t6VVhqektHVGcy?=
 =?utf-8?B?NFRGVXBIVUQ4ZFZ6UE9QSTR3Qm9nRkRGTnRjMDVUdlRZcUgyRnAxallLOEdv?=
 =?utf-8?B?TXhWc2puMG9YOTlQSjZPVTI0dHRZbmptWVNrZjJlUEFNR0xEM2NBYkZpWkRQ?=
 =?utf-8?B?TFlZMit3Q2hJNHVBSGZJdEQ5RjgzK3VhOXZsczdDdms3emhxTk4xYU1rVGo0?=
 =?utf-8?B?bWt0N0lsMTlYV0pNTFVmOEVkNTk1UklMYmdGNUFyb2Z4cTN2WnVMczBRcG9Q?=
 =?utf-8?B?bFVValZsYjJ1KzJaUmFiejRlMUw4aWMrVDJ3eDBnZjBsL29UTHFnQzkxMk5h?=
 =?utf-8?B?UkxHK3ViS1lmOUMxdnRSTlJISEoveDF4QmVObVV6Mmh1TW5EUDFkOUpvcWF4?=
 =?utf-8?B?cHBhamp6WHZQaGk4WWhFVjFqdjFXbW9oSmprWm15VlNmWGJpQVZRUWxFSVZn?=
 =?utf-8?B?dW1vVFgwZHBpbUhkajR4NitZS0pPZmxuWmZuRE5POFo5SW9UY0I2VTNNUVI4?=
 =?utf-8?B?Z2k4SUY5YlQ5S0VUUGdZeUQyQmFkT1BYZnlHQUF0b0dpZ1VldCt4RDlPMkhi?=
 =?utf-8?B?TXVOcXUyQUYreE5NTFEvMTRyaTZrRCtIdkV1SEdRYTRJS1lXUlJwRmIzZDdX?=
 =?utf-8?B?ZG55aU04bzRpWmR4V3dxckpVM0xFc0ZWb1V1WHJUQUJLMU5NVG1tc01NaWxO?=
 =?utf-8?B?ZWRZVVNBSkpFUHNnZkUzMzZkeTRjNzM1TCtMY1ZzU2VlM3hUTlVVMEFMays0?=
 =?utf-8?B?RXFJTk1rNTdQVGdYUHF5TUYxK281MmNCSGJpSVV5TldIMXY1ZnNQbHd3U2lG?=
 =?utf-8?B?NTJxeTdrc2MzeXplYVh6N1F5Q1A3aVVMTGZXMnNkcmh0WWY1b2o1M3hWOGlK?=
 =?utf-8?B?OEx0WFNqanE3ZkNZMzVHRG9EMUl6b1l1bzY1b2ZURTJIcXFLMXJwY0Q4YjhX?=
 =?utf-8?B?NUlpeWxOallkcWlZZ0k3dUpoaDRBMW83UHdHbTg1ajBIYkR5a0hCWktNeGsy?=
 =?utf-8?B?ckxrT0NtQWk5WllsT3dJa0NrQUx3b1JGcjVqeGpxTlZubVlKYnA4WE9vbXlM?=
 =?utf-8?B?d2VHNHY0cDJ4Uk95ODQxMHBoM1dZT3ZPNCtTd0VCR3BPU3FhSTVLZW9vdlpm?=
 =?utf-8?B?a3FLSTZQaXN4aTFmNkVVbVRiSkZrY09ock51QUpnU041WjZOSGlaNW5qQWdN?=
 =?utf-8?B?RTZnMFI2elAxRkJhajU3SlhmTzhOUDA0bFF1ckxFOEN1M3I4OEhrUm4wSVhC?=
 =?utf-8?B?OTZRZ2lvMi8rZzdpZXVTMUNJek9CN1VlM2VOVkZQeEhBb3UxS1hDNk9penNV?=
 =?utf-8?B?OXc0cEQreWJWaHlYallSQzFwOGlCNVNzaW5iTHRJRjZ1OVdsNzlQNDhkUWND?=
 =?utf-8?B?RDRtQys1VTNJTUdvVk9pMGZMQ3dQT2Rkb0hlNnJHSVZadzd0REUvdkxVdEo1?=
 =?utf-8?B?Q0tLSzZXckx2UXRQMTBUaUk4MllzeFZXNEtaRmNIV0dvakVNR2c5eWY1aThr?=
 =?utf-8?B?RElRS2xFN2pmZEtJNjY1dTE2T0t6VXk0eWFQU2Z5S0xocFFVdkhEWmU1NnNv?=
 =?utf-8?B?TkxaS3BHRkNPVjVrSXFRQXMwNVhURFN5V2dGa0xhTzd3WEtEa210VHoxTHdv?=
 =?utf-8?B?dkN0bkpDdUx1QVpuK1NGK0NtK1RLTTQ4N0VINzhqN29UYzBTclp0VDFQVDFK?=
 =?utf-8?B?U2Z5NVBFQnRlRTdVQWowb0IyeU1xMGpIeTluZko3dTVQS0UwV3dtMGJYanhy?=
 =?utf-8?Q?y+gutdkQixQwp+kfrg?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 29534da1-76ba-412a-755f-08df56338b6d
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 20:32:29.6188
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: r7PJ4m0prl1Py8YgFkFR5hc33kR4p79QTgsc6kWhccxmyHYFyzhHP0CZ0cTiPPS2lCOd2u+AavjLbO2dlUEFOw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8215



On 12/9/26 14:26, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] PCI/PM: pci_pm_suspend() skips clearing state_saved for !pm
>    devices
> - [High] PCI/PM: pci_pm_suspend_noirq() puts active !pm devices into D3
>    without resume
> --
> 
> commit e47dc4574c05c9821b25f212f047d284dcc67885
> Author: Mario Limonciello <mario.limonciello@amd.com>
> 
> PCI/PM: Put devices without a driver or PM ops into D3 on suspend
> 
> This commit removes the !pm early path in pci_pm_suspend_noirq() so PCI
> devices without a driver or dev_pm_ops fall through to
> pci_pm_suspend_noirq_common() and enter a low-power state during suspend.
> 
> Link: https://lore.kernel.org/r/20261209053109.981058-1-yogesh.gaur@intel.com
> 
>> diff --git a/drivers/pci/pci-driver.c b/drivers/pci/pci-driver.c
>> index 2748ca22e9cf2..12dea46cd967a 100644
>> --- a/drivers/pci/pci-driver.c
>> +++ b/drivers/pci/pci-driver.c
>> @@ -966,12 +966,7 @@ static int pci_pm_suspend_noirq(struct device *dev)
>>   	if (pci_has_legacy_pm_support(pci_dev))
>>   		return pci_legacy_suspend_late(dev);
>>   
>> -	if (!pm) {
>> -		pci_save_state(pci_dev);
>> -		goto set_unknown;
>> -	}
>> -
>> -	if (pm->suspend_noirq) {
>> +	if (pm && pm->suspend_noirq) {
> 
> [Severity: High]
> Can pci_pm_suspend_noirq_common() skip both pci_save_state() and
> pci_prepare_to_sleep() here because pci_pm_suspend() still returns early
> when !pm without clearing pci_dev->state_saved?
> 
> pci_bus_add_device() calls pci_save_state() before probe, and
> pci_pm_runtime_suspend() sets state_saved on unbound devices while
> leaving them in D0.  Before this patch, the !pm branch saved state
> unconditionally and did not touch skip_bus_pm.
> 
> With state_saved still true on the first suspend after boot,
> pci_pm_suspend_noirq_common() skips pci_save_state() and
> pci_prepare_to_sleep().  On resume, bound !pm devices then have their
> live config space overwritten with the stale pre-probe boot snapshot.
> 
> Staying in D0 also sets pci_dev->bus->self->skip_bus_pm, blocking parent
> bridges from entering D3 and defeating s2idle D3 for driver-less devices.
> Clearing state_saved for !pm devices in pci_pm_suspend() would also need
> pm_runtime_resume() first in case the device is already in D3cold.
> 
> [Severity: High]
> Is it safe to put all !pm devices into D3hot or D3cold when no driver
> callback can quiesce hardware before suspend or restore internal state
> on resume?
> 
> When !pm, pci_pm_resume() only restores PCI config space and calls
> pci_pm_reenable_device().  A D3hot transition with No_Soft_Reset cleared
> or a D3cold transition resets device-internal MMIO registers and queues
> that s2idle previously preserved in D0.
> 
> This regresses bound !pm drivers that do not expect a D3 reset across
> s2idle, such as cxl_pci_driver (active CXL.mem), riscv_iommu_pci_driver
> (IOMMU registers not reprogrammed on resume), idxd_pci_driver, and
> pf_stub_driver with active VFs.
> 
> It also affects actively used unbound PCI devices, such as display
> controllers driven by simpledrm or efifb (losing UEFI modesetting on
> resume) and the AMD IOMMU managed by amd_iommu_syscore_ops, whose
> syscore callbacks run outside dpm_suspend_noirq() and dpm_resume_noirq().
> 

Hmm, well so I guess this second claim really points out that this 
really is a design problem and I didn't think it through well enough.

I guess I'll withdraw this approach.
