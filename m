Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796848425;
	b=Q+tQAC/2+djVt13JxLO5qEo6niR9Fesqwc3gNiwbdVIdHjUGAuP35a/lZAckzjQPNJeS
	 BKjcqO/a5E/LC4Z61knNZJOD5Xel1+J8Qz9UNCU3LUlnZJTo+8M2Makxa7v+J8YBPVwYy
	 PGsMkLnyxB0Lcbi21A/zeUVSlbBpsgqolgu7/l7wqW+3F43ErRnS7vq18Dt3hFdnxTfMI
	 j++kre0x5dq3e7k1sCNIrVjkYFjnq0rDxUSZmuPGiacKz5ctrdiE/8qBvhuFw+Ev7dngM
	 rPNlagrrxJ+bUEYyYmREOZEvRg5xX/pIUQLEtA1ylhqdIB+EmywbxX0oXhor32ywGZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848425;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:From:To:Cc:References:In-Reply-To:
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
	bh=zobnizhSk2sR4FsVN2NX9QeSAJMHsb8wJvBZpTVOQXw=;
	b=lVN3G6s6t9PjHIb0m5r8fKIHDloPyCHq9j0HoZRjipAoktKZSTWMY+1tn+0MFgNzugjJ
	 +IsHaBk+yBaewodWdLAf4bBkGEvaJmrADpWQGzIPid8dNltEOPnd/+HPLrwLfkIBI66SC
	 VKE6af1uE5/9+/4I9mO136HXV4i40Wk4Z4Teuc8k1fuaG/5sFblEAnC0U2JfbpPzJ+OtE
	 pE8rQVdYZQLFiImc2xRKibuvMRhhW99earauFxcvne6cYjeK22RSWQpfKN7Er7vQZniv7
	 9z2/uMtACjiwLzBC3kcoPg7YP8FXXXkJqIDsBrRfLk0Zu366uM3E8u1CzAynu4TimjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2DKrYxn5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.47
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011047.outbound.protection.outlook.com [40.107.208.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E72606A31D;
	Wed,  9 Dec 2026 20:33:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93E72606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2DKrYxn5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uVtk49A9BQCMf/HQjj95EBCctteGnnzKG5GfqjSqGDtAkCbbf7flP+8iHaV1j8ZoyT8Grohind9JOrmGgLLW6/fZ9Xffnohj8d4Yo6vEfL7ieeMtVLoH/i+XWPwmORTRkn+7O3p4EE7HQ36WJTSol9Z7hnHWLrDYTRbsAEurcCG4VLMpaRfp5/9cKogomddypF/ASsupRviNCbK1jCT8wVgRl+b84AVAHaXAeKv2KDHsQnhyUWFzEfI4AermjnxCxAclFbTq0N0nSPu7ThIiF4MeuD99kwZBi5ntgjAT20FTIjhPeKl+p9uM9FQTWHO2foqjVtX+CJyfNNl3MM64AQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zobnizhSk2sR4FsVN2NX9QeSAJMHsb8wJvBZpTVOQXw=;
 b=F37MzfQUqq8ivR0UVmBn7l5SCI3trZ0Stcvx8Iahk+LP3cAT9IMX7/LxJ6sf2ipidi45UYuRSAVZyJ7sX8Tctyn0irSclojx6ru2aFj0/SB25HXcTgykNZwHfeI6BgYT7otu9tITX3OwBfSG/TQOpIN9kfmgnVtlEVlSIaE82B4KdGcOUnMLeYFc7C/5QjgIRRvoucGdwvKaLzLM0L+z8doUoD5fgGWoFHYIPE8uwR2mBG7ONnVsFL1cXzU+qHNDyBykq/6JaEhRzXfzuVvdTqwq2D2lwLxHyOOsBDUfUsZZIhsjsE4J6AFjbYzfsTyYeCDJvu/+J4HjMS+GNk0s4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zobnizhSk2sR4FsVN2NX9QeSAJMHsb8wJvBZpTVOQXw=;
 b=2DKrYxn5JHPpWq9UpxGOD5CFF2Qdblo9e9QNxnVqKxG68a9xdEJ86lvVCqcm9err1XWiVTkUURY+VFAmz3cDZ7i5a36phUFoYwws8YanLIzpvSrbxnDxUKp8sgnt0Vh89+/4zhM/RNA5/Nfln5UtS5V/M11cBF0bWKfxfY6os4Q=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 MW4PR12MB7440.namprd12.prod.outlook.com (2603:10b6:303:223::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 9 Dec
 2026 20:33:41 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 20:33:40 +0000
Message-ID: <ab61d621-8e32-4e31-b18b-6ccbc7c3537d@amd.com>
Date: Wed, 9 Dec 2026 14:33:38 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/5] platform/x86/intel/pmc: Put devices in D3 during
 suspend
Content-Language: en-US
From: Mario Limonciello <mario.limonciello@amd.com>
To: Yogesh Gaur <yogesh.gaur@intel.com>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 platform-driver-x86@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>,
 Thomas Koch <linrunner@gmx.net>
Cc: Xi Pardee <xi.pardee@linux.intel.com>,
 Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>,
 "David E . Box" <david.e.box@linux.intel.com>,
 "open list:PCI SUBSYSTEM" <linux-pci@vger.kernel.org>
References: <20261209053109.981058-1-yogesh.gaur@intel.com>
 <0d1d7925-419b-4c7c-8e07-657085b16e5b@amd.com>
In-Reply-To: <0d1d7925-419b-4c7c-8e07-657085b16e5b@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CH2PR15CA0030.namprd15.prod.outlook.com
 (2603:10b6:610:51::40) To DM4PR12MB5867.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|MW4PR12MB7440:EE_
X-MS-Office365-Filtering-Correlation-Id: 58ee17e1-e540-463d-b22a-08df5633b5db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|7416014|1800799024|23010399003|56012099006|261026121527099003|261009223027099003|10067099003|261022105027099003|261102123227099003|261021123027099003|261022075727099003|261021121427099003|261026140227099003|261028144727099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	9GU5FYhDyGr+BTTIKsc7Xe3wOfiRsdGxUE93zYwOKu2yuuVUiD7+sT8+C4EFN68AiBJt8qX9eNLKsp0OsQI9aOjQWQw49l83M0jNPU6Yg2mwipl9PnWlpjUBpKfx08t+3gOcFaoMlMP3th8gvByqyYORRj7ErSwcwE/6iADdJ3tuC00XcZuuYiwaWRDV7J75vAYacABnSOCIAE35zE4iTQaCpHVmfDkibgklGmrJjxTVm0AnP2CTCUxMYWKCJkvprz3KeyHFfHUP7hiZc3YfuTe58eSz+bhdHWfq1ZWCgdKGk0M8oogmW4r9n7idC1k0vGImEo6cu695fElikFmm3yPezJinfQ7/iuMGGGKQv3hFIjX8cvaiq94EpmeFqWS1bnppM38fbrMoTymFBmXSKj/OhPR4J9Uaw9D2FEAafnPd/iSDbv35sQ65HwnZ8hAgL+bU6P/rW/3Ym86qzfp5AYunEYOpGZ/FXwL4feVhjb3W4yJUGkcVaJ4wq6F6XT+KtLGCEOYQHOrncpEfNAAOhAUIIuFYLx6L8hb/Ict0whDoAokyxqIcv1Kq0nW4zUcr9GnCtPOL8vqbEg0FMAeN0oLpUsfn2Ba9KLy2uNrD/hZPSnFZCnt/fSyRO03ExKbR
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(1800799024)(23010399003)(56012099006)(261026121527099003)(261009223027099003)(10067099003)(261022105027099003)(261102123227099003)(261021123027099003)(261022075727099003)(261021121427099003)(261026140227099003)(261028144727099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WXpTWThQN1BzVVpVUjg0bDR0N3lTOEtNbVlUT1NWNGVKK0xXV3Y2cnhUOFpH?=
 =?utf-8?B?VFNxa3hJTm5ROEZleDdkN2xxcGJTWkVET0k5OWp3cVR2M3I1OFZ1UktCY041?=
 =?utf-8?B?cjIrdlJKRmJvRllFemtXd1JmaXVmY0RnSDV0L0Y5TXJYMGtJeDBQVnppNzl5?=
 =?utf-8?B?WHVoTzRFK3hSdXdvL2k2WEw2elR4blA5cHd0SVhyWWcydURPeEgrazNKd20z?=
 =?utf-8?B?aGJLQ2htamhtNGsvbEt1eHpYaTk1QzNKbVd2N1JWY1ovNGMzS29WY3hkY2FZ?=
 =?utf-8?B?Yy9BUHVKMEtuWlBGM1hlYnNQdllmNDQ5NTFITURrT1N0S2VwRVh4Z2VMbDVt?=
 =?utf-8?B?L29USlVuYWhlc010ditxQTBtSExWMHlvRmJwZHhxOTIyWTY4RzhiR3lyeTU0?=
 =?utf-8?B?K3lISzUza0xKU3hYTy94Q3BRKzBmU01SM09jS0lqb1Y3U2dRcHo0VGJjbUxH?=
 =?utf-8?B?ZGV0NHBqYXBvSFFlZmc0K0JiQ0NPV2JhN1BvMFJ3ajd0b3Z1SUp3YlVhVU8r?=
 =?utf-8?B?dzNXaUFLemE4Qzk2a1kwaDFwd1lqZGhESzl4QUZkWjVGVFBIR04zZ3YrOEFh?=
 =?utf-8?B?Q3BNZ1VCZlpMWFN6eVl1TVdxVnFzVHBmL0dpTzFxYlJMYXUxTHVXNUdkTHF2?=
 =?utf-8?B?RHpBdGtYaUUrWFR6djZDTGVpQUZ5ekU5aG9PSFpYSHVaeUJiTzZ3MkFLTGNx?=
 =?utf-8?B?R1ZKWjYrb1ViNUFON3Y1OTdPRk84OG15eC9rTXlLcmVzdXBGWTZIa3lMclI5?=
 =?utf-8?B?UWVtWEVSMThUTm5Hc1QrQjVBdVREM05vK2NMNDJ4ZUNEM3J3WFg1bXJhbWly?=
 =?utf-8?B?S2ZkbllyODFaVkcvNlJDYzlRS0h6M2sxMytYa2Q0bm1SSzdEYnlkeXU1UExC?=
 =?utf-8?B?elRBRTgwT2tQL0ZZUkdTeUg1a0xIV0RFRDB5T0k1THgzRnRhRlFQYmhSR081?=
 =?utf-8?B?N0trNWNJanc1MTh0REd2UDNveVgvYkRVOTg4ZkNoUzJHOFBHYkdyS09nbDBs?=
 =?utf-8?B?RWNBUGlPRW8reERyNFNaT21RbVJpbVVSVzZib2Q4RmlGTTZhOWRqd3Jsam42?=
 =?utf-8?B?ek5lMG9kRHA4ZkNkQjYzSHFmWW1mMkIrOFBhWnFpNG1DRm9mdDFPYjZiQSsr?=
 =?utf-8?B?VmdiWlFqWkZWUUdxZjF2RUZ5MFhSL2lDanFTdms5Z09xTDZuYVEyQ2Z2TGRT?=
 =?utf-8?B?NXoxZFY4VExzWHJQelRWV2VSRVFIVFdjQ0tZN1pIY3IrVTN3UHpHVDJiRlpL?=
 =?utf-8?B?QVBnb25YSlZ5Si95eHhkdjRrZlprWDR4bmVIOXNLaHZwRVByTVppMmx3a2dt?=
 =?utf-8?B?MHNnQ1ZOem9qMHZrZlgrVkYxZjMwK0UxbmtyVzF3YkY2MEE5aUEvY0VQU055?=
 =?utf-8?B?MlkwR3F3a1lNZDZDVkd0SU0wM3dBMzh2STBaMkJVYlptbW16M3hnditwZ2xk?=
 =?utf-8?B?NkNmTzlVZitaS3hBVUpjMHlZTXlwSlhpRlZVUzFuY2MvUHNpWDBvRUpwZWZE?=
 =?utf-8?B?VWlpbW1pcTkzM3RMMUpQTXBMRkJkNDIxeHJ0SkpFVW9VZXRPRkFsWlJMRTZJ?=
 =?utf-8?B?bm1iUGZnRnBIaVFSdzRrTzlDU0pRLzFCbFdaV0tYQldLVkQvcnlJRzlGSHI5?=
 =?utf-8?B?eGRtS3VkdWVabjMrcnB6L3BwV2I1MzRTeGtxdWM3dThzT3BQZjNCbkU1RTNw?=
 =?utf-8?B?NGNmVTVHY2NKNFFSSXJMWUtHZ0FvQ3hSR1pYRXZvSm1xbmNnbFp5UVR5cHdL?=
 =?utf-8?B?eXl6WUM1emNCU01UaU8vZDkyZitSbkxtT2QwSkZET1M4M1ArM3RqekFYbEs4?=
 =?utf-8?B?Nno2bVZlampySXA1MGwySHFUZzRUVi9ENVRiQWZzV1BKa2c3ZlNuaWhPbVB0?=
 =?utf-8?B?enFYNGJJclJ2UndySzhYTEg5OUxrOWNFYUxtRENFRWdNNk1wNC9vMWliTnVr?=
 =?utf-8?B?QjV6NTRLUUNoYU1MbndBbjdmQjZlVXA0N2VzY21HSnhJeEpIOGdFOWhtb2Iw?=
 =?utf-8?B?SXBxY2dBRFBsd25zOWl1MHBBTmhHUFZDaEdYV0tWdTBNUHJtQWRldEVyR2FE?=
 =?utf-8?B?Z1N6TVJ2dS9zZGFnbFhvUWx3bWdpWE9nRnJMTi9COEZkclVkQWx0MjFrMFQ0?=
 =?utf-8?B?RFFhekYxL0lLVm9EajVMNDFLSElJOWhJdUZHUXNzdU8wbWJDS0NUWXBqaWx2?=
 =?utf-8?B?RlJkbjJyRFBWd0hwMzJhMXVKSC9LdWZvUXNsM3ZYTkExemp5ZXpyeHY1YVpj?=
 =?utf-8?B?eTR5OTRoTkVIOXFVeGxmbGlMOFhldzZzcUFPdGtJTG01TGtwNUxKVzBuWGVT?=
 =?utf-8?Q?ppFmTHCIQGhnEDDhCw?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 58ee17e1-e540-463d-b22a-08df5633b5db
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 20:33:40.8807
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EonU/9T52ZroZLIj5xTlsGe09OfhOVvV5N9bJOIeFho3Qu7/6ea3d2nyEz3g16DwPRIcemnoxmDsECDZH27OoQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7440



On 12/9/26 08:36, Mario Limonciello wrote:
> ++ linux-pci and Bjorn (PCI) and Thomas Kock (TLP)
> 
> On 12/8/26 23:31, Yogesh Gaur wrote:
>> The MTL, ARL, LNL, NVL and WCL PMC drivers put driverless devices
>> (GNA, IPU, NPU/VPU) in D3hot only at init and on resume. A runtime
>> resume, for example writing "on" to power/control as TLP does on AC
>> power, brings them back to D0, and the PCI core does not lower the power
>> state of unbound devices on suspend. The next s2idle cycle then misses
>> PC10 and S0ix (Ubuntu LP 2173730 on MTL).
>>
>> Each patch calls the platform's D3 fixup from the suspend callback too.
>>
>> Yogesh Gaur (5):
>>    platform/x86/intel/pmc/mtl: Put devices in D3 during suspend
>>    platform/x86/intel/pmc/arl: Put devices in D3 during suspend
>>    platform/x86/intel/pmc/lnl: Put devices in D3 during suspend
>>    platform/x86/intel/pmc/nvl: Put the NPU in D3 during suspend
>>    platform/x86/intel/pmc/wcl: Put the NPU in D3 during suspend
>>
>>   drivers/platform/x86/intel/pmc/arl.c | 24 ++++++++++++++++++++++--
>>   drivers/platform/x86/intel/pmc/lnl.c | 12 +++++++++++-
>>   drivers/platform/x86/intel/pmc/mtl.c | 12 +++++++++++-
>>   drivers/platform/x86/intel/pmc/nvl.c | 14 ++++++++++++--
>>   drivers/platform/x86/intel/pmc/wcl.c | 12 +++++++++++-
>>   5 files changed, 67 insertions(+), 7 deletions(-)
>>
>>
>> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> 
> Isn't this a workaround for userspace making a bad decision?  If 
> userspace sets sets to D0 that's basically "user intent" of device being 
> in D0.  I genuinely don't understand why userspace would change an 
> unbound device to D0 on AC.  It's just going to raise power consumption 
> of the hardware and furthermore "lead" to problems like this.
> 
> ---
> 
> But ignore that for a moment, why doesn't PCI core clean this up?  I 
> would think it makese sense even for unbound devices in D0 to go to D3 
> during the suspend sequence.
> 
> I don't think it should be the responsibility of individual drivers to 
> do it.

I did go and post a patch [1] that would let PCI core do it, but Sashiko 
found some pretty big problems with the design that now that I think 
about really are real.

Link: 
https://lore.kernel.org/linux-pci/20261209-pci-suspend-unbound-d3-v1-1-8a868d59765f@amd.com/ 
[1]

So I'd say this is back at either take this series as is or fix 
userspace not to put devices into D0 willy-nilly.
