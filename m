Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796149383;
	b=bXQUjOxzYmNJ1GpyLUIHt/MjZctRNllo5cMyULZY8N5Xkg2LeDfHU2Z3ZCWSRcT0GhF1
	 6vGxpYkMLRlJ+9LwnrLkZkEbboogwSDtNg4LYsicsqPFkB8kupvELfmSbHsyKNF4YSAii
	 dQFf6MBVBbhglLrXprDVD+c2AOi2ZL4VqE5TksTVEPifu4BzQPNnCz6xyxS5bBk1dtJHn
	 0J4cgd2rWROyh9ieNtvO/yCyqiyRa0Zkm+NN4ep3KX8V9JPZKMzTq8UCFpVniYPJ4I6bp
	 tC6tzl1rTr0oGUF2x5eaRhbM9BiK1WdY+BJNTRv0EF9vZqTjjaa2MbFtPyiX7zH5GDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149383;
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
	bh=+zHc1WmreP9mbFIYVaBXYa3s3XfG1TnndDY3GEaJCYQ=;
	b=e5hl4ZwsBwZZdhByIDDGp13HGkPPcoVtzuoP5Q4+AhFYWtBCtkxReEao9vgH/647H24Y
	 qorYLpTz74ycOrwi7hOe3g3vq76zfOYfQE2tUKwYDbJ1qWe+NeWKEo3MUF9kzRRMiqWwj
	 kCmRvMWJUfNU/OmQxbyd+2+wA3FghMf4pGp4bRT4zDQCkkqedAurrS9UnXpdSGmX+N2z1
	 1ZQu5dqtdZgSRVSERVoBCLBlytEwSjxdDWxdv11ybPYc08L/UUp8S/Nx8Ht4kOLRKK+KX
	 8mDZlq+539dwPiAl8DJT3VarBEjKfDlReJIOWhdRr/bO5t13EJOECW8kvmfZpVo5GtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4o8RMLmr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.18
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011018.outbound.protection.outlook.com [52.101.57.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF878606A322;
	Tue,  1 Dec 2026 18:23:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF878606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4o8RMLmr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WoRItuWYyybJPWf1ccng6WVn8k0YknBlTb/PuVAldAb1B1y29OSTPAGd9yDVr2z2OETJ67ijRxAj9LEMwji/ZmmJ572JdtF5VCPl9IgpUkWf0CsxmRfnysf8oZnY3Uu+2c3jNWoUd4uNEnsa/H0hZ2o02AUzbEzIENBRh1Yc4/zFxG6bd0lnuUMYLr97seF0wv/WQZwxCwJd9DNJ3swh9q0c3P+FqOFKLb2z8uXolhmKMTVCAe1FM75+XINkZsb5EcP37k7xImEQNdfrIXMhVYhQGDCmz+c627URqbcSJQD66MHyUm50rgSFQADGzTfsyMsdFBMEvA26o0jkS5YIuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+zHc1WmreP9mbFIYVaBXYa3s3XfG1TnndDY3GEaJCYQ=;
 b=KuEZTJAAcSAIvhPgM4VWDxt0FHkpv0x4G0eSwgfgdeK1Z7lkjtI2AMfjwS7GADJ+Ty/rgj7cYQKuAETvyUlpBQnwPVxpYS7DlD9nPHPZj953xkS9hhLY96u9zK3xlN97B6aJB8hVTF748e4tlJZj571/0c4oA9XJyJZPL8UZ5oOLVR6Ng262IgzwxlA+8YD6s4Wztc7++jLe43+RrI+oruBECAWaYzA/r+fiWbQJhqrgj0yzSdRkYWoc74EOuzbVMgDfAopQqbmHVm66IZDJv95IC6Oqh5WctVnyep9MtUiOF96kp8XfKQ3n1y95XfnO6V2PXRW2Gr1Qx0DFcxbP2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+zHc1WmreP9mbFIYVaBXYa3s3XfG1TnndDY3GEaJCYQ=;
 b=4o8RMLmr4EIfiX+GF5IPnkNPd1wtELgPg11ROVedwkCdS6jZ70XaBAIbWfr/LjzZdMIcCjQa4WMgiy0PHmv1ia3cK/o837Q14BybgqJwh4fVH0z//Yf4dvnuZ05GrLRLLdRKB7ZURvO9N9wOagrC/96um0E3dBouR9xidVaTFpM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB9174.namprd12.prod.outlook.com (2603:10b6:510:2ed::9)
 by SJ0PR12MB5633.namprd12.prod.outlook.com (2603:10b6:a03:428::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 18:22:52 +0000
Received: from PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc]) by PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc%7]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 18:22:52 +0000
Message-ID: <53d7a9d6-ee99-4a96-90fa-2adec61efc3c@amd.com>
Date: Tue, 1 Dec 2026 12:22:49 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] PCI: Work around AMD erratum #1146 on Family 17h root
 ports
Content-Language: en-US
To: Anthony Pighin <anthony.pighin@nokia.com>, bhelgaas@google.com,
 linux-pci@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, yazen.ghannam@amd.com
References: <20261201041109.2656367-1-anthony.pighin@nokia.com>
 <773e190f-29cd-4502-ac8e-e4f91762d148@amd.com>
 <20261201181925.3256089-1-anthony.pighin@nokia.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261201181925.3256089-1-anthony.pighin@nokia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DSZP220CA0018.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:5:281::16) To PH7PR12MB9174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB9174:EE_|SJ0PR12MB5633:EE_
X-MS-Office365-Filtering-Correlation-Id: 48f2ecfd-92d4-4f0f-1a05-08df4fd81c60
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10067099003|11063799006|56012099006|261021121427099003|261009223027099003|261022105027099003|261026121527099003|261022113327099003|261026140227099003|261102123227099003|261028144727099003|18002099003|22082099003|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	WgRna98BdhTl5MiUS4Dxuy1bt6OIwtR+VEW4TEEvDy3Dt2r6kQdkNz1RAEVJuy3yOlfhwOtlgL/qCStorcq5jkDvt08X443MkUYPoGd5UTqDBavCGVg1W8jLfiYeY3F9ypu2oGTMoGaR1mjFyniW8hi4VZGYS/63+ZESA71iVyjoHeQTTKizU2L5Prnr8R/nwsMB+SKQPv7xXlxJTSoLr0VKd3ZuXxfwnHIwRfEm2+PIAk8IG7mmnuu/2oEDaNLNoTs7jwGYbNFqfz5jCV1aaIR5h1fdzbxMZ9PwUqWRZbevRCB79hJ9mbp/kGyZpgin9bN5tzQ/9KeRWrbbOgZ3PNFJ4qNFSAQKF8LW6FMNMSX/uDYIgjWGYAprk0J5Ll37hAYZMGQnTepe9bNHzu0zqCUuCvxjVjui1DASNMQSTwUv4LZ0mBF+qQ7L2KrFl+5sAiQX91KUeHJWrflPeHEndbCbm25idsn0XgVnZoVG/S4XHtqNvabq7R32WVaG7f5b8uvIbFZ4MfexiyG+xZKasiWhI7lowiwPBsJZ4aE7vgJyudjpkFDB9I0jITfESlM8vywFTZs/DRnHcgLdM7Gm9svhCyv6syXtfvbptdrmRg+stN2Fnwvqc61XcWp1nJG3XLlLHhUw1AI1hnFo0Gq8z8dQKqBsXpVFYFWNDZ35LQo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB9174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(11063799006)(56012099006)(261021121427099003)(261009223027099003)(261022105027099003)(261026121527099003)(261022113327099003)(261026140227099003)(261102123227099003)(261028144727099003)(18002099003)(22082099003)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?U2JHZlA2bFVmWG1sVnBoQjRUK0hqemU1SVVESTFDL2RyQ2NHN1l6TE1iRGdB?=
 =?utf-8?B?UzA3bnEweVhUKys5ZGJzWFdDeUdhQlkvZDk4MjNodG9ZbnZFM1JXN1ZTU3ZO?=
 =?utf-8?B?UmtnOGU2aFBxMlVIYTR6U1VFb01GV3NXdXZ0L1VIQlVwaURPVUxReVNXR09N?=
 =?utf-8?B?cTZJOWMzR0hYNjRBWjc1eDZPWGVIYk0wSzhMQytDUElxT3B4OFYyMnJ4aytD?=
 =?utf-8?B?b2JGMGxmc1FDR0FuRmpVclBvcWVabGVyMTQ5allYdXdxWjk5aWtmRjQ1YnpS?=
 =?utf-8?B?QTJwbHlpZTFPSmlGVUlVcmR6aTBJMDNkNDNuRTI0OStnS2xmcERTR1QxaWtD?=
 =?utf-8?B?NHJ3a2hOc0h5OS85a2ZYRWFTK0cvRXRaeUlxUDVjc25xOGVaaHR2ZVlMbFFt?=
 =?utf-8?B?bkFxNUorMDg4WEVhdzB3TCtsY0s4NlhQaFh5MGFBd0IzZGZMejh5RmVDMmRW?=
 =?utf-8?B?eW83RFZyYUw1bGlZNjZXWmovRlQ0VTZLKzFFQjdwRzRWTDJBb251QTJ1ZFJG?=
 =?utf-8?B?N0ozSUlocUhSbDFkMEQ4UTM2L0JFZVRvZkxmRUNDTnFvT0cyMWZScFZhWE8w?=
 =?utf-8?B?eFdBQWlZaUIvUFVsM1RITVh0Zk9YUG8rQ3NsU0VJc2tLVDIzWTlHZmtRV3Jz?=
 =?utf-8?B?YmszbXUvRm14U1hNeDBSWEFjQkM1VnZEM0RlMVhTVDArT0VGSXBUZDFMbkNZ?=
 =?utf-8?B?cExEbU1YejdscW9kdnI2eDA4a25NbWFZaEtoWGxOR1pobHZ4R2NNN1FTSi9p?=
 =?utf-8?B?dHFWZnIyRzd3QzcwbHpEMi9sOTUybXFKZlpQZjgvU0Q3Z2k1ODUrTGQrckpa?=
 =?utf-8?B?TnowQm9RVmRpN3VPblZ1bVNVY1ZoTS9EL0M5RDkvTzdwUzJoQ2VsRnJTUWx5?=
 =?utf-8?B?YVRReWlwaGNISHpJVFFDVDVYbkZwV2xzN2U2NDludDkyMkIwWmg4SW1KVG9q?=
 =?utf-8?B?R0VOMTAwSzgrVTJUZFpVdnkzVnJEMXBuSWlpUHlyVTN1aWZJblU3UzN3VFg5?=
 =?utf-8?B?SmthOEpNM3FxR3dwU2p0WnFobzRuUWJxQnEvWlNFM25jNUoyYlYydUhVQUEr?=
 =?utf-8?B?Q1l4SlgxSnVKT05JTjh4azY5bUx3QUk3RmcrQmlBQWZVS01ic25GbE1mVWdC?=
 =?utf-8?B?UlQxRSszVEMyeEo2Uk9tVyt1Q01jdXJmdFZINDFVcC9HM2lDL2RsMVo0ZDAw?=
 =?utf-8?B?SVZPa045SW0yOXk5RVlVdjBSTlVKRnFFa0s3SXhXRFlBaXBXaTM0R2NSMTFr?=
 =?utf-8?B?VWpFd2FLU2NGWmVoU0pTU1BuSWYxWmxsRzFTQnBkMzZpOTRZdFFRS3pXVDZq?=
 =?utf-8?B?Nlg4ZG5HaElkUG91cFluQTRKdjNkNEFsTUljOXZSYTQ1SVB0MTQwVFZSd0R0?=
 =?utf-8?B?cFkvYXYwT1A1NU9mK0h3bjdxZDFld2ZyV05sOGhoU25iQ1RpaTd1VkNyY1dT?=
 =?utf-8?B?VmlaUlpoUE5Da1BuMDZmWHlCcGRDaTEwYWc5SE5Dcnk2VWk0UDhkZXZ1d1kr?=
 =?utf-8?B?T2lrdVphem96cDVzUDdhSVA3Qk5vQ0J2SDZWNCtENURPM00vWkJKOFh5S0dB?=
 =?utf-8?B?VHljRm8vUjBQVXJCTWx5WHJtYmZqRERDWWVoTll1VGp0Z0hpaGxoN1poSy9R?=
 =?utf-8?B?MVFSeFAwcytvK0ZxWmRIWG9XNWV5U3BJTHE5ZHVubnR0ZzB4d2p2NWhsQ0h3?=
 =?utf-8?B?TnVjZXRFLzdkU0FSZmNyTzVFOTJYM0l6UjRrWmRJYkhUVjUxcnlsYVRGVUQ1?=
 =?utf-8?B?SmZYMzNqTWVvd3VTNVJzbFhWbDhkNy85YUxKUzNsYS92N0VBMnRQdzNxbmtT?=
 =?utf-8?B?SjhxQ3p3ZTNGSmdrcURoWThpa2trd3NaSXZaSGpOWDUzaFoyWi9kS2ViaHZI?=
 =?utf-8?B?VFRhNUdENTcyZXZ0eEg2czYyVmFzQUhxdE1JUmR4S0dtL0tZbEhlVnFvc2dR?=
 =?utf-8?B?OEVvVmE4VDQyb2Y3YmhpTkhZaElqUFlDVFVtc0tFWEd0eG5UVEhUYjQ2c1Rj?=
 =?utf-8?B?UldMOXNRMVA0L3VKMG5SY2dsb0J3c3ZWRi9PdDFSNUNvdEQ5ZjA2S1VoY3o3?=
 =?utf-8?B?SnVjY05Ta1Bqa3pJU3cvMWFuWThhU05LNVVWZUVQbzZaOExkTnFxZ2plNEFF?=
 =?utf-8?B?akk2RWF5WSt2RXpoQ0RoZ2FJOTBSQ3lQTGNUTXZHbmp0T0luUkRvcEFXdjJ6?=
 =?utf-8?B?MVE5Uks1c2lheVFtZWcxa1NZMHdXdThiOUZXeERLTDJCKzhmU0pEcm93RElo?=
 =?utf-8?B?YXpkNjVYY0V1WXNpWEhnWHlZNjdqbnk3TTYvUDRyQTM5Sll1Y0t4TmJveWJL?=
 =?utf-8?Q?PWVEjKTUeGPCmh2E9G?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 48f2ecfd-92d4-4f0f-1a05-08df4fd81c60
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB9174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 18:22:51.9178
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 35TMAeNZzy+gD4GBxQLvcYqVfTOPe3ZavCtWLoWWHC+vARtRIjgnQJvkV6HnRhjWDAsDJp2/0BqeL6dtauzUcg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB5633



On 12/1/26 12:19, Anthony Pighin wrote:
> On Mon, Nov 30, 2026 at 10:17:45PM -0600, Mario Limonciello wrote:
>>> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_AMD, 0x1453, quirk_amd_dpc_rp_pio_syserror);
>>> +DECLARE_PCI_FIXUP_RESUME_EARLY(PCI_VENDOR_ID_AMD, 0x1453, quirk_amd_dpc_rp_pio_syserror);
>>
>> I would think this should apply to a few more device IDs besides 0x1453.
>> Is that all you saw on your 17h/0h system?
> 
> Yes. On our EPYC 17h/0h, all the GPP root ports enumerate as 1022:1453, and I
> didn't find any other AMD root-port device ID that exposes DPC RP PIO.

Got it.

> 
> You raise a good point though. Before I widen the match list, there's an open
> question I'd rather settle first. The quirk keys on device ID, but the write
> isn't safe on every part. On a part without the inversion, 0x0007_0707 would
> enable the escalation instead of disabling it. I've asked for confirmation of
> which processors are actually covered by #1146 (and whether any expose their
> root ports under other device IDs). I'd prefer to hold at the verified 1022:1453
> ports until they answer, since scoping this correctly may mean pinning on the
> SoC family too, not just the root-port PCI ID.
> 
> Thanks,
> Anthony

Since it's tied to an x86 design and on-board can you move the quirk to 
arch/x86/pci/fixup.c so this doesn't compile on non-x86?  If we need to 
do more matching of any kind, that's a better place too.
