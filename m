Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796099801;
	b=CAFpJO4mnQkgDRrkhFrCgU4ZeKDg7yx5orwM9F8mSTiwNbbKHdJbthJzPP3kse1tizl+
	 GoLgcGCjzW5GxPtOWG1d/adL3c1omnXP9dUDjbfr8zg1h3J87yXFiDVbaBXjI4GVUAOn2
	 ra3HCaODzANXMAbJcy6CelcQH1KZcsnqJDS6Bn6wQp5V+Bfz/rsT1tqqH+Obye2oFc0WT
	 Z3z/Lsr5cayDVHH0xwuqFMS/KgAPDU7VSRJGmFfRq8vkj5AvsNnNPvnCtFOJ0mNtdusF8
	 PFCx4R+Tre7bcPN44yqA7g9vZekRWqajuj91AupJQLwW/1woMce8w85idvaEBLhyxXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099801;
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
	bh=VfwFn1xBAZ+9GMhGvjk9SuHXuNGvqsmsDeJPcyAOSwc=;
	b=YV+WuPxrYORM92czLa2EKJU90pa30I/5YoB+1mp0XfXilZNV9uvS7Ee+zXyVuYwNnzpC
	 Y3ENTFHop15Ws+Landl9e6MrwiPxZh1vSkOt5MInYuASKg2N0j8jVOt+j3YebWxGSd474
	 nhOvD3+jpBEkZdYEkCJjAXBuEJh74cLZgKAKIUuOaVeyHTj9DFRw9DcCRPciSCq6O7lRC
	 IYeBJZub2mzqomNcdoGD53crZl/fha5Uydoh0PXYdjS5Gi++DYJab/m20fwfozQ1Jf5+j
	 PLoSHDY23OhVtUJfC+U6V6B5tfmyIvGQyY2r1qo1dqfPGND+DgKt77obpKbKq6sQQ4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YIoya2ZH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.33
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012033.outbound.protection.outlook.com [52.101.53.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 570F3606A31A
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 04:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 570F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YIoya2ZH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XWSOeSttO8uTbkr22l6ExAeGVldWFKRBQ0dlcgqB2WmsF6JpkdRNPXA9ei+EKqVlex17AeE/vc5J3ieFfwzvOLPTpNSaON5z/F3Eqcd0ipXFRlZ41sUeQq/5ZrUDANPSZFnJoVyLgDlQlQEs4lJzzlb3gOsj1JUpFaAhr6o2fD5G/OePzMDbNbg/gibhUgLdDK4PtHoionDIUIDE8u8/P9YWO6Q5MM8a7jg29SeOZTbJtHkchzigiobw2wDZ3Bku/0PNni2FfW84BhIA+E7/eNKoJZzozP8io0hyWb65Nw13laHT+otZJFEk2ENxgrVagvteNVgSnSZvER9RYqVi4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VfwFn1xBAZ+9GMhGvjk9SuHXuNGvqsmsDeJPcyAOSwc=;
 b=zU1bjE+59+bipWEY2f2cmLLKJcpgDXzLOezS5LDBnlfwHnSrgG3cn8DUBG3/F1otV+agwZPztSiuU54eTErMA0MyNISnOYGSzDJ8y8Mk5Dmkfwh3Pi2GtRvi9fwy1BHzDXmnrp8b8EVaUuXv4WUtZCUlhb8U/KSK9QdVqCbIV9h5IVSiQE5eZoCntScz5DVYIqUtyBubtkqSgIqpKGhQR20PtNlze5pdfOrVMkFEi6yesR4ARmfGnFxidZ4fRtdBkXW52Gx4O9wTrIaDBRhegFnqpknMhF/Rl0wWnQEfnGZOnx+xcC9kXjtoSTTBxInXSHE8A96yvDMlR+7dYMpF4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VfwFn1xBAZ+9GMhGvjk9SuHXuNGvqsmsDeJPcyAOSwc=;
 b=YIoya2ZHe94wz8pRk3ifpaS+g2TdpWgsO5vux//f+mLZ/OirdIwvT9zTp2HO9FIGdnC2AREHAMY0r41gOEfMD71yIa4QLZym+7UItsTlJvP08RCzY8y+Ab3pmt9g8n8yc00vEWGceSEFZHcIgpyCPpWXFtJeSb0VJBamEqAWPrw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB9174.namprd12.prod.outlook.com (2603:10b6:510:2ed::9)
 by IA0PR12MB8931.namprd12.prod.outlook.com (2603:10b6:208:48a::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 04:36:37 +0000
Received: from PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc]) by PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc%7]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 04:36:37 +0000
Message-ID: <bc2279d2-3b1c-49ed-b054-1f15e3844328@amd.com>
Date: Mon, 30 Nov 2026 22:36:35 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: Fwd: [Bug 222345] New: [REGRESSION] PCI: bridge window sized as
 plain sum of children loses NVMe/NIC/GPU behind chipset bridge on X670E (6.12
 OK, 7.3 broken)
Content-Language: en-US
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 bjorn@helgaas.com
Cc: linux-pci@vger.kernel.org
References: <bug-222345-41252@https.bugzilla.kernel.org/>
 <CABhMZUW75FuU4cYQ8qeWYv-An2_gi+gysb2UwRaSrEkMrzrtNQ@mail.gmail.com>
 <577d5815-afd4-7a59-b883-ff8a968ed62f@linux.intel.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <577d5815-afd4-7a59-b883-ff8a968ed62f@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BN9PR03CA0674.namprd03.prod.outlook.com
 (2603:10b6:408:10e::19) To PH7PR12MB9174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB9174:EE_|IA0PR12MB8931:EE_
X-MS-Office365-Filtering-Correlation-Id: 388b51ce-fa6b-40ec-ddee-08df4f64afb6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|4143699003|261009223027099003|18002099003|22082099003|3023799007|13003099007|261021135927099003|56012099006|10067099003|11063799006|261102123227099003|261022105027099003|261026121527099003|261022075727099003|261021121427099003|261028144727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	3/bYpHEVF15cDIUd/YP5AC098ZGAUnp1bomOD23Y2Y8qwugjRtq3bY5vM42Bw2g15dDCko/IMMeLYEfgyiD6EOy7xicRfvF2ntFxQzgo6Rw9WeEjPyZu7EsclwkJUKSC5avycUupBFm1RREQarZv7hEvYIAWYXPKHuaYh1dYUhNhyXqsiEnwsrkOUdGeWM6SsZxkgMq8SSpf1CtzRxQC88yetfSD0i0+qJFrr1oN1k0GY3vkkhIAy7nxDdB9xm2J1kL1RwPSzJ7WZQ91qBr4VAvyCh6MAbSMS6pdNqW2M1gp0+EIIqlnota6RGfpbqmfijYZNSCiBgsGAeoovi2SokpPlIdRyWb7rIo+2vEGvSsW89wyVqqPtC0jHMRHdbf3g0UCS1okoB9bR+Fb6NrLX8qWYMwZ4r+c4Nlv+iL4Oxm3k+nBRcAKV1ZxgOLHtwpJknpstmih4YuRA+2ZZYo9AHKQKH/jJ07Yf2QqxOIPdoDcrE/L8c2PIlMIL3Uezx3sAIWdc1HO0mSMMa57pmwn80Lzhie4tqxinkqEFxpg41OkHZS15aynGW+wopSkNsA6haikl0cTDcwdwmGxG1Tr+4TlKR+4In6nkvIGSfCni/8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB9174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(4143699003)(261009223027099003)(18002099003)(22082099003)(3023799007)(13003099007)(261021135927099003)(56012099006)(10067099003)(11063799006)(261102123227099003)(261022105027099003)(261026121527099003)(261022075727099003)(261021121427099003)(261028144727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QTF0eWpWN3RNdHBEOGVPcWlnOC9CcFJOTEFwZHNwRVlLM2hRd2JOWGJ4encz?=
 =?utf-8?B?MGRvanhtenRIOTh0MVpuMlA5S2ZCdE5ISDZrUjFSa3NTTE96cHJXT1BLRnZY?=
 =?utf-8?B?bU9tT3JZb1VENFB2UDRtQXNadklxQm1aWFVQR0VqaDN0VzRFc09ZUVFXZjYy?=
 =?utf-8?B?YkFDNXJIMXV6akI1Q3l2ZFJ4em56UlBUc3JadFE2SUViMGpkT2F0WmQzL1lG?=
 =?utf-8?B?ZlNNL1lGK3ZUK203VXU0ZmxzeDYvSHJkNENWanlOSlAyMlpUUnZMSE9Sbnpi?=
 =?utf-8?B?WitVY1ZaV1ZmN25CRlF5R1VtcUtta29QUkJ6K2dwYW1QcnRTS3FwMlN6REtp?=
 =?utf-8?B?THJnQjVXWnZkY2xmTzF5a1RvL3dGWjFKTVhFNnpLSTVlQTU1bjhLaXpoM0Jl?=
 =?utf-8?B?TFFRSHNjaTlPY0dqaTJOTVd1dFVvWUZKNE5WRFdtWGlYTStNVmhXbktYRkxN?=
 =?utf-8?B?VzFrUDgrb1NGL3h6WkZxS3liTEJZbVVXTkZHV24xTDI0cHdNcnY4TjNJMDFG?=
 =?utf-8?B?bEdnZGI5ODl0bytRZGNzakMxdXN3S3FnK1k4V2ExLzE4aHI4QzFTaVhkcVdC?=
 =?utf-8?B?OE5MRTI0TXZrV1d1Qkh2NXJOM0d6dlNHc1RyWnFhajQzQUF4WW9EU2RoYklU?=
 =?utf-8?B?SHF3OUlxQ0xPM3ZSUE5VYnV4NlJ5YUNTVWlxVjlFMGw4emRLaWpRZXZ0akVT?=
 =?utf-8?B?OXdSUWkxOEFFOEtrWjVwb0VLM1FyM2kycjNJeXB1eUVlUk9PeVVMRkRyWVJv?=
 =?utf-8?B?NjEvZDZ6WDhUU2VDQytyczFHN1YxQThhQitRY3BjY0ZMVzZsZjNHTEFwS2VQ?=
 =?utf-8?B?ek42R1dyM1dkRTgwUWE5N3AranNVb0g4TzNhV3IwSTlrL1VrSnlrNHVHNUxW?=
 =?utf-8?B?U0hkNUJTMk9YNFRzWm13LzNpaVJqcnI2d1hHcTFjb01QNTlKMFl6Q280RjVt?=
 =?utf-8?B?c1FLektLZmFZNXpZUzZzbzVOaWwyYnlUZjlONTJmTzg1VVlIU2dmTmRxQ3NW?=
 =?utf-8?B?ZWZEVDZXTWtucnpPOXVidXBtcCtZMXRORGgzMGI1dWNYQjI5elhYcVg1QzUw?=
 =?utf-8?B?cDMzd3ZiRFZWN2lEVUU0dUVJUzlwU1k4bEl0RlFmQ3ljbTZXZDhuVFFmY2c5?=
 =?utf-8?B?V0NqR2E2a2Z0c25Rc2NHcmh5MmlYWmphbkRIQmR6azdlSkwyenR2UlB6c2Z3?=
 =?utf-8?B?ZUJIRjdCTmR1cWpLSWlSZnRpbEN3eURoVkpYMUdJUmIxd2lEc0N4eUVWN1lC?=
 =?utf-8?B?dkFVYzRGYlRLTHY4SFB3K2llZ1V3cWEyOW5XVHZDN3dUZUoxYWQxV0RJamFk?=
 =?utf-8?B?L3pNRm1mQXErejl5L2d3SlVwSTd3SG9vNW9JMnBlVHp1bG5TOXMycmtsVlVW?=
 =?utf-8?B?S2FjNjltb01BSWM2a1F4bUltdy9SU01QamVsSW1YSXhsNy9yNlMvaUJCQll2?=
 =?utf-8?B?N1JNbzh2SmhiSWtNeXNURjRYUkJJSjRldEdpWkxGWVZRbmhHOVJwRVNNZHBR?=
 =?utf-8?B?RVI3TE4ydHVSTzlXUk00eENZYmkyQVRmT0ZkcnpzMGFRZUNJSkRIY2daUEoy?=
 =?utf-8?B?VDg2WDZvdVhjR1BlUDRjSUU4YnUxOTlvck5RTUY4WXBoK1RnUU5jcnB6aWpS?=
 =?utf-8?B?NEJLVGFRcUVxUStNa0NtL0dqRlM5d0djdUxkNm00TktkT251YXFzaG5aOWww?=
 =?utf-8?B?MVcrNUZSU1IzQ2tsd2xRYjlXOGZqa2xCeEh1MG9SV3REZ3Y0MFg2YXZVdlRJ?=
 =?utf-8?B?WHZTd1BRVkVMMkJ4eGQwTXMzMzNlRGQvNjhDU1NBdy9yVU1hQkZ3a2VzU1Jh?=
 =?utf-8?B?SXJKU0pJQTBpQ3JsRWRwMHRIRWlCQW5kaWlyMmM1bFRjWThxMzdxeEV3VG9s?=
 =?utf-8?B?TEJyYlRmM3lJL2EzMmtKQnRlY0FTSzhqVVJIdUNJc3krN3EvaXpxMTdEM3ps?=
 =?utf-8?B?OUN6UGR2M25zS2dpcDhiK2h6S0hQK3paRlljd0pyVStYUldXbUJxOGtjNERv?=
 =?utf-8?B?VWJOWFRsNGxYb05aMUJNNU5nZFd4NmNvVTFadFgrMkhWeUhUb2JTWUNiQTBy?=
 =?utf-8?B?eFUwa1RzVUN4MWVFY05xWE9Sd0pmR3lDOS9XdjRTNzI4Tk56S2tRTW5uamNa?=
 =?utf-8?B?YldhRWZKYk9pbkVFU1ZGK3dkdXlQT0hXZEw0RFhDWk4xcy9kbmtlNUt4NWt0?=
 =?utf-8?B?L3JUQXQ2V2ZKQzJJL1dJSEN0SEgvb2Z6VDFCL2JNd1JEK2xlT21hOW02em5M?=
 =?utf-8?B?eXI2RnZkRkp4Nkl5ZTQxSUdqTWZWSkxwcWQ2bmNwZExrSHpRTGRQaDZQK2I1?=
 =?utf-8?B?NjRyakN3VGRFQjNtNjVnRWd1ckxFSDI0bDJSZlluamRlYWRCVmcyUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 388b51ce-fa6b-40ec-ddee-08df4f64afb6
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB9174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 04:36:37.5455
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: riPMd2PNvZM+dZ+6WLtGrq3qrJR/w3S2oiKVs5WqDmJkROy7/VsUdBl9m4DY+xKVvwyZoiZjAUeXpz3mxRcxkg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8931



On 11/30/26 05:55, Ilpo Järvinen wrote:
> On Sun, 29 Nov 2026, Bjorn Helgaas wrote:
> 
>> [reporter in bcc]
>>
>> Reporter believes this regression is caused by 3958bf16e2fe ("PCI:
>> Stop over-estimating bridge window size")
> 
> ...Reporter also seems to have found out the in-flight resource placement
> fix & generalizaion series (or a part of it, to be more precise) already
> solves the problem.
> 
> ...And that series seems stalled because of the quirk investigation
> doesn't seem to make that much progress.

I guess my take on this is that we should do the revert and play wack a 
mole to add quirks if people come out of the wood work.  Those systems 
are relatively old though, maybe people won't even show up.

Your approach is most certainly more correct.

> 
>> ---------- Forwarded message ---------
>> From: <bugzilla-daemon@kernel.org>
>> Date: Sat, Nov 28, 2026 at 9:04 PM
>> Subject: [Bug 222345] New: [REGRESSION] PCI: bridge window sized as
>> plain sum of children loses NVMe/NIC/GPU behind chipset bridge on
>> X670E (6.12 OK, 7.3 broken)
>> To: <bjorn@helgaas.com>
>>
>>
>> https://bugzilla.kernel.org/show_bug.cgi?id=222345
>>
>>              Bug ID: 222345
>>             Summary: [REGRESSION] PCI: bridge window sized as plain sum of
>>                      children loses NVMe/NIC/GPU behind chipset bridge on
>>                      X670E (6.12 OK, 7.3 broken)
>>             Product: Drivers
>>             Version: 2.5
>>            Hardware: All
>>                  OS: Linux
>>              Status: NEW
>>            Severity: blocking
>>            Priority: P3
>>           Component: PCI
>>            Assignee: drivers_pci@kernel-bugs.osdl.org
>>            Reporter: bloodviri@gmail.com
>>          Regression: No
>>
>> Created attachment 311619
>>    --> https://bugzilla.kernel.org/attachment.cgi?id=311619&action=edit
>> dmesg logs for the X670E PCI bridge window regression (broken, pci=realloc,
>> acpi_enforce_resources=lax, v5-gap-fixed) plus the diagnostic patch and full
>> report text; see README.txt inside the archive
>>
>> Summary
>> -------
>>
>> Since the bridge window sizing change in 3958bf16e2fe ("PCI: Stop
>> over-estimating bridge window size"), the memory window of root port
>> 0000:00:02.1 on this X670E system is sized to exactly the sum of its
>> child windows (41 MiB) instead of being rounded up to the head
>> alignment (56 MiB on 6.12).  The second child branch (04:08.0, which
>> carries GPU4, a network controller, the root NVMe, USB 3.2 and SATA)
>> then no longer fits and all devices below it fail to get resources.
>> On 6.12.117 the same topology works.
>>
>> The 41 MiB window is exactly the sum of the two child windows, so the
>> allocation succeeds only if the children can be packed back to back.
>> At least one child is a composite (non power of two) window, so that
>> packing is not always possible, and the window is not grown by any gap.
>>
>> Environment
>> -----------
>>
>>    Mainboard:  AMD X670E chipset, Ryzen 9 7900X
>>    GPUs:       4 x NVIDIA RTX 3090
>>    Distro:     Manjaro, kernel 7.3.4-3-MANJARO (vanilla 7.3.4)
>>    Working:    6.12.117, same machine, same BIOS settings
>>
>> PCI topology (relevant part):
>>
>>    0000:00:02.1  root port
>>      0000:03:00.0  bridge
>>        0000:04:00.0  bridge -> GPU3
>>        0000:04:08.0  bridge -> GPU4, NIC, NVMe (Samsung 980 PRO, root
>>                      filesystem), USB 3.2 xHCI, SATA AHCI
>>
>> Observed behaviour (7.3.4)
>> ---------------------------
>>
>>    pci 0000:00:02.1: bridge window [mem 0xd8000000-0xdb4fffff]: can't claim;
>> address conflict with AMDIF031:00 [mem 0xd9200000-0xd9200fff]
>>    pci 0000:00:02.1: bridge window [mem 0xf2000000-0xf48fffff]: assigned
>>    pci 0000:04:08.0: bridge window [mem size 0x01500000]: can't assign; no space
>>    pci 0000:0b:00.0: BAR 0 [mem size 0x00004000 64bit]: can't assign; no space
>>    nvme 0000:0b:00.0: error -ENODEV: probe failed
>>
>>    The window at 0xf2000000 is 0x02900000 (41 MiB).  The child window
>>    of 04:08.0 needs 0x01500000 (21 MiB).
>>
>> Expected behaviour (6.12.117, same machine)
>> -------------------------------------------
>>
>>    pci 0000:00:02.1: bridge window [mem 0xf2000000-0xf57fffff]: assigned
>>
>>    i.e. 0x03800000 (56 MiB).  All four GPUs, the NVMe, the NIC, USB and
>>    SATA get resources and the system boots normally.
>>
>> The "can't claim; address conflict with AMDIF031:00" line is also
>> present on 6.12 and is non-fatal there (firmware SSDT declares a
>> Memory32Fixed _CRS inside the firmware-assigned window).  The
>> regression is in the re-assignment step that follows, not in the
>> conflict itself.
>>
>> Suspected cause
>> ---------------
>>
>> drivers/pci/setup-bus.c, pbus_size_mem() in 7.3.4:
>>
>>          win_align = pci_min_window_alignment(bus, b_res->flags);
>>          min_align = calculate_head_align(aligns, max_order);
>>          min_align = max(min_align, win_align);
>>          size0 = calculate_memsize(size, realloc_head ? 0 : add_size,
>>                                    0, win_align);
>>          ...
>>          resource_set_range(b_res, min_align, size0);
>>
>> The window *start* is aligned to min_align (head alignment), but the
>> window *size* is only aligned to win_align, which is 1 MiB.
> 
> This is intentional.
> 
> The alignment here only makes sure we don't violate PCI spec / arch window
> granularity (usually 1M). Sizing is complex and cannot really be
> translated easily into since alignment rule like this without resulting
> major overestimation space required (which would bring back a number of
> problems that have been fixed by in this area over the last 3 years).
> Thus, I added the separate gap calculator in the fix series you seem to
> have found out.
> 
>>   Up to
>> 3958bf16e2fe the size was passed min_align:
>>
>>          -       size0 = calculate_memsize(size, min_size, 0, 0, old_size,
>> min_align);
>>          +       size0 = calculate_memsize(size, min_size, 0, 0, old_size,
>> win_align);
>>
>> so the room needed to place children that cannot be packed gaplessly
>> is no longer reserved.  Here that room is 41 MiB -> 56 MiB.
>>
>> calculate_head_align() (introduced by bc75c8e50711, "PCI: Rewrite
>> bridge window head alignment function") guarantees a gapless layout
>> only when the children can be placed back to back in decreasing
>> alignment order.  At least one child window on bus 03 (04:08.0, 21 MiB)
>> is a composite size, so back-to-back placement is not possible and the
>> window needs an explicit gap.  The window size is not grown by such a
>> gap, so the second child is left without space.
>>
>> Verification of the diagnosis
>> -----------------------------
>>
>> Passing min_align instead of win_align to both calculate_memsize()
>> calls in pbus_size_mem() (i.e. restoring the 6.12 argument) and
>> rebuilding 7.3.4 makes the root port window 96 MiB; every device below
>> it, and all four GPUs, get resources and the system boots.  This is
>> only a diagnostic, not a proposed upstream fix, because padding the
>> window up to min_align can waste a lot of address space when min_align
>> is large.
>>
>> Already tried, no effect
>> ------------------------
>>
>>    pci=realloc, pci=nocrs, pci=big_root_window,
>>    acpi_enforce_resources=lax, module_blacklist=gpio_amdpt,
>>    Above 4G decoding on/off, ReBAR on/off.
>>
>> Related reports and current upstream state
>> ------------------------------------------
>>
>> I could not find an existing report for this exact setup.  The closest
>> ones are:
>>
>>    https://bugzilla.kernel.org/show_bug.cgi?id=221493
>>      X870E, same AMDIF031 conflict at 00:02.1, 6.12 OK / 6.18 broken.
>>      Resolved as CODE_FIX by the 10-patch series whose central patch is
>>      9036bd0efcb6 ("PCI: Align head space better").  Note that 7.3.4
>>      already contains that fix, so this is a further case that the
>>      head-space relocation does not cover: the window itself is too
>>      small, and relocating the remainder inside it cannot help.
>>
>>    https://bugzilla.kernel.org/show_bug.cgi?id=221205
>>      "pci=realloc fails on 6.18.16 and 6.19.6", traced to
>>      3958bf16e2fe as well.
>>
>>
>> https://lore.kernel.org/linux-pci/a5f23340-2b84-4734-be11-f5a97c188195@app.fastmail.com/
>>      [REGRESSION] amdgpu with Thunderbolt eGPU bracket fails since new
>>      bridge window alignment calculation code, bisected to 3958bf16e2fe
>>      (b855d99 in 6.18.y).
>>
>>    https://lore.kernel.org/linux-pci/20261108015109.65207-1-doug@calobrisi.com/
>>      Test of "[PATCH v5 00/14] PCI: Resource placement algorithm fixes"
>>      on v7.4-rc1 with four R9700s and two RTX 3090s: unpatched, the
>>      switch window is sized as the plain sum of its child windows and
>>      GPUs lose BARs; with v5 everything is assigned.
>>
>> Mainline as of v7.4-rc4 (drivers/pci/setup-bus.c is byte-identical to
>> v7.3.4 here) still passes win_align, so the window is still sized as
>> the plain sum.  The fix appears to be patch 13/14 of the v5 series,
>> "PCI: Fix composite resource sizing" (Fixes: 9036bd0efcb6), which adds
>> a gap to the window size returned by pbus_size_mem() (__pbus_size_mem()
>> after the refactoring done earlier in that series):
>>
>>          -       return ALIGN(max(winsize, min_size), win_align);
>>          +       return ALIGN(max(winsize + gap, min_size), win_align);
>>
>> Series and patch (links):
>>
>>    [PATCH v5 00/14] PCI: Resource placement algorithm fixes
>>    Ilpo Järvinen, 2026-11-06
>>
>> https://lore.kernel.org/linux-pci/20261106134341.39493-1-ilpo.jarvinen@linux.intel.com/
>>
>>    [PATCH v5 13/14] PCI: Fix composite resource sizing
>>
>> https://lore.kernel.org/linux-pci/20261106134341.39493-14-ilpo.jarvinen@linux.intel.com/
>>
>>    (mirror, if the above is unreachable:
>>
>> https://lore-kernel.gnuweeb.org/linux-pci/20261106134341.39493-14-ilpo.jarvinen@linux.intel.com/raw
>> )
>>
>> Question
>> --------
>>
>> Is the failure above the case that "PCI: Fix composite resource
>> sizing" is meant to cover?
>>
>> Test result
>> -----------
>>
>> I backported the gap calculation of patch 13/14
>> (https://lore.kernel.org/linux-pci/20261106134341.39493-14-ilpo.jarvinen@linux.intel.com/)
>> to the pre-refactoring shape of pbus_size_mem() as found in v7.3.4 (the
>> series itself does not apply there because __pbus_size_mem() only exists
>> after patches 10-12 of the series).  With that change alone on top of
>> v7.3.4:
>>
>>    pci 0000:00:02.1: bridge window [mem 0x40000000-0x452fffff]: assigned
>>
>>    i.e. 0x05300000 (83 MiB) instead of 41 MiB, and everything below it
>>    is assigned:
>>
>>    pci 0000:04:08.0: bridge window [mem 0x41c00000-0x43ffffff]: assigned
>>    pci 0000:0b:00.0: BAR 0 [mem 0x41d00000-0x41d03fff 64bit]: assigned
>>    nvme nvme1: pci function 0000:0b:00.0        (no -ENODEV)
>>
>>    All four RTX 3090s enumerate, all three NVMe SSDs probe, the system
>>    boots to a working desktop.  The window is 83 MiB, i.e. smaller than
>>    the 96 MiB obtained by reverting to the pre-3958bf16e2fe argument,
>>    which confirms that the gap is sized to the actual packing loss
>>    rather than rounded up to min_align.
>>
>> So the v5 approach fixes this case.  I am happy to test the actual v5
>> series on this machine (4 x RTX 3090 behind a chipset bridge, root
>> NVMe on the affected branch) and report back with a Tested-by if it
>> holds.
> 
> So it helped. ...I don't know why you only took a single patch and didn't
> test the whole series. The full series would have likely applied cleanly
> on top of 7.3.4. ;-)
> 
> The gap calculation is expected to help multi-GPU setups. But without the
> other patches, the placement may still find dead-ends in some cases
> (though it often works on its own because of the existing remainder
> logic).
> 
>> If not, I can provide full dmesg with dyndbg="file drivers/pci/*.c +p"
>> and /proc/iomem for both 6.12.117 and 7.3.4.
> 
> I don't think logs are needed because v5 series solves the issue for you.
> Unfortunately, the series seems stalled so I don't know when it ends up
> into mainline.
> 

