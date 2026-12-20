Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797779315;
	b=EO/pHAfxuit9QvJhO9uYYSBdjULSn9NIxo/VcPaX+KrvMDh++o5EYGscyaM1E/RNZHHL
	 CzKbA7O//AwFY4w07BkBHLA+VL/7cTFU0Ywyr3+1ZVoDpK7FAU5fUjGR8EmBLmJTw0KgF
	 EZe1+qscs7QHHOeDMp8AcQit/mk4YsJmGGBChJbP3Izp/tzaFURWQkjr+C0c4DZ7nUv/9
	 pR9NVpjZPu5sJUPBd14tBFSc3NxgeKZ1ZhG3DkVOO2iVQg2ocOAnbMTrmmgUFsbeRB5dX
	 SkfZweW4xwK1YBczCtqKlYNMBMhLJxDBnAXDwqB7Zy/4nAAgO3oKHTbg8+cDCIhOLKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779315;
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
	bh=KMaX/tYqGhJgHIyH6mzQ5eKqXFgnY4JLMNHdWg4B1Xw=;
	b=DBoKY1PM7dp3SO/wjgwIyUEpfHCMiQKmVXzQifzNEFnsbWnqKIksOrdAteWVzMqAbbap
	 dg30I9xvh7HL1GXa4snn2IQmm3neVgdHF/mvz99OmjCKFj/GcIPeaKPrX6vL44+ahsFUu
	 lp2oK9eYrzOEYrsmlfy/GAg/IhT/QGrTTjHesHgSdgVUajGJkfhQAgVw6fxGFQvz2OmOw
	 1PwmRivYHsa4vtgmwJ3ADGaJjdNu80OSjaxz5YYQIPze3tCLYEGZwr6zkI+vnzL8LVCAt
	 eFho00eCELkoCWfGWOSgEOG4TvhRQjcYazxCqTySderDcJMwEsO/k6uWbCK/pXUFcrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=W6qgrUVI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.2
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010002.outbound.protection.outlook.com [52.101.56.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6BED606A31A;
	Sun, 20 Dec 2026 15:08:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6BED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=W6qgrUVI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SUeLPo7nDLz+C8dgKfShILDX1DF6PpfhtGm5BO2gjujcf3IsWS/0BZ3RtaTqt2Qyxu/3rabNcdOZaqvnyLfn1HA+q97uh8d4sw2vIxTYYhpXkoFKPfZDYjhRKkG8A7KEwKhYq5FdUOgsZckeL0oFDgSkIBU1S9at3Uyl/vSZuIEHbrw1I4jXr0kdFN93XErVQMkDT+g/BZmSbMss5ZQuNp3w7yVXy5FWThe6BFigPpb2xVeiGeNkzZCLdKdPDk3psk6XPC/DmVSmI48SRwkBzl+XodmpHOK6UGRb77jL956Vsf91eIkNXI/BeumtjGEzykiVTpB2Tqrga+pBTClAhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KMaX/tYqGhJgHIyH6mzQ5eKqXFgnY4JLMNHdWg4B1Xw=;
 b=SR7G0VQglgerr9pSbUgwq6omV9wbHSKbwe8ca/1P6AEUXc4bWdcM4R1Kv31hsAuedzXWBopaz4BPQy12odlQs6jcvITnVeEMMtXY73m7Xz5Rgyrs1ops3+d0LIak1jTp3UHYc/JGpyHIulfXDskwMkijC1WPXpkgLYcRtb3sk2Fw8HoY5MB64MBXOVNlylkPU9RQr9lTxyngox5QgpL+eRV54f9tnjKbN46Cu8lh+Ed1nb6NF3HfyhHoxk34rR/6lI8eq9rHB3P4QqWkQbO/Wmv5b5hOw/3pvVTYU1a0zzFDAWDELo33tXZyqV//L5mjrfvkBNNXP53He8Le65JSNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KMaX/tYqGhJgHIyH6mzQ5eKqXFgnY4JLMNHdWg4B1Xw=;
 b=W6qgrUVIcPlf+rtMwOXa1kRrKqvFr/zHIgYamLHGaP9gTjuWpu4rWTqGN6cqJe9ylZTiQGKS/KQv9kE8df6xUnqSKhMpa6N3kKVXO3DZR/KyyU71XQmNZPUjoXN7+i+cDz+Ijq2kR8hwu1OIICBmGFoexhGZ2TifrqoOWMUYPZk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 MN6PR12MB8472.namprd12.prod.outlook.com (2603:10b6:208:46c::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Sun, 20 Dec
 2026 15:08:26 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 15:08:25 +0000
Message-ID: <19460bcd-eae7-4e29-9d2a-6b7e3645b782@amd.com>
Date: Sun, 20 Dec 2026 09:08:21 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] AMD Strix Halo: PCIe tunnel link-up too slow while USB4
 Root Port is runtime suspended, ASM2464PD enclosure falls back to USB in a
 loop
Content-Language: en-US
To: Aico <igotmysoul@gmail.com>, Mika Westerberg <westeri@kernel.org>
Cc: Andreas Noever <andreas.noever@gmail.com>,
 Yehezkel Bernat <YehezkelShB@gmail.com>, Bjorn Helgaas
 <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>,
 linux-usb@vger.kernel.org, linux-pci@vger.kernel.org
References: <20261219211716.211218-1-igotmysoul@gmail.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261219211716.211218-1-igotmysoul@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FT1P222CA0007.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:170:19::15) To DM4PR12MB5867.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|MN6PR12MB8472:EE_
X-MS-Office365-Filtering-Correlation-Id: e6ef7ec0-1aa0-4131-535c-08df5eab17f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|261021121427099003|261009223027099003|10067099003|3023799007|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261102123227099003|261028144727099003|11063799006|5023799004|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	m+YyrbzjBhqudtMovIQCZhX+E8LoqoPxqPLTBgh/muCf4JFqv/74yMk5MsJ1msRqo3X25ny/He1866PNkIsnADppBKCStDPVcfJY8ledJJxil0nOIYSN3R7WKa5W1zLSM++OiTpleljHkLfG/Y6iU3Lpc0kSkl8qpGJjF2KFazBQ0W53YjTFU2ovKWjOp0om90g+52JEqYQmEMlcyTvlRo7AL0ahkNHIVM9NiI2d8iOEDS1sy2JbB97PUmkTK8AoJNaFFyPTHJWlyUw67dI/LVHVkjJJyBmSbZfZArSXpUTMg8xYXzl+wQoE9ofy/OJ8ZTT3kDx68y3OzPYN8E4vwpHAB2tsdpfjizzROy8tonNStS9jeU+VYQEfDejgJN8HJNysvNyuI08/n9AW0vN1bkND8JAuhisWurHivoZVfe+m1JOWjgJabvLEfRacs0TI6iVhQ6t+n316kx/Zm8jiXLacLZBspD5/Kv/rnKImwYhOM6BA/BsERaCcBLaMAsTQu1Uj9esOyeb/6Hsc1LkozQglKV6IZ2kD1G/Tj8FFfvMulzgQTUO/7h+XrDEtu1UrbNwaey4pfWLk718VQCqFY4LB482qXY2wrCHLT+0ni1SsIRMC6Zp6l3eoI5kk+b8Js1GxKYbSDZ0xKHotdk5lsBMrtr+cN/rAyNwI/MlI+UA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(261021121427099003)(261009223027099003)(10067099003)(3023799007)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261102123227099003)(261028144727099003)(11063799006)(5023799004)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aUdsYXdYQlZpVXMraDBuanpFdklHMktiRmVEZHJjSmI5Tm5wNnZVQkZLYXVG?=
 =?utf-8?B?aE9CQ1NHbnEwZjQ5YzNHU2JmdHF6enNuSlN2enZ3OVg3MUNzN3hKenZCQ1Bn?=
 =?utf-8?B?RGJ4Um5SZFFwYUkxSmp0RVRmbjYzb1VGQTV6dXVvTGtIaU1QNE5jU3VJM2wv?=
 =?utf-8?B?d2FTb3RHREFMcG5EYWZveUVoMGhNQnFoL1A0ejZ2VGtpUENwNTZvOWhyMGUz?=
 =?utf-8?B?UnlrMnNvNWpvWGk4TkFVVk1pQ2Z5YUhpejB4UklvYUhsV1hiVmIwZHRPNFlp?=
 =?utf-8?B?bjJFVElOYXRFeTRSZzBWd0hJM2RzNzlkVkZCcWhKTk9DS0ZSbEJ3bUUwclZh?=
 =?utf-8?B?U1Q1cldrSDZ6c01uWVVIYkwzOWRvblB1S3B0SHdOM1JtMEtydmp2cG5nUU45?=
 =?utf-8?B?Mytib3JUeHZ4SU04Ulhxa2xvUzRyK3l3OHgrazhqb3kwbUpocWhqMCtyY1F6?=
 =?utf-8?B?enBCM2k2bGJyZFQvUjdzYnBCMldoVjUybzBEcEpXdFQzTnViT2tLK01seVBv?=
 =?utf-8?B?cTBzTVFydUU3RXRLM3VIWkt3ZENTQTZkNy82STQwbFVkb0drcWlpQzVFYXFK?=
 =?utf-8?B?ZjNvZDhoWjVYUU0ydzd5N282M253WGlKV3QzbUNxTGdiUVlEeXliTGhCKzBa?=
 =?utf-8?B?dG1iUVdscEo4eVFzVlZreWYra1oybS9iOUxrdVFueXJEeDJ2ckpIVTd4NEJV?=
 =?utf-8?B?c2E3QnFVY0s4NDM1ZnM0aTljMDM2ZTk1YUFteHVsMzBGb2tYUXBzeU5TQnFF?=
 =?utf-8?B?dEwvTGJUbmJLbXovTDkxOGpvdFh4eVNld1graTFUdktJMmkreEF3WlR4UlhP?=
 =?utf-8?B?bWtkVjYvY055THp6bDY0YlM4ZnNUZTVZZGVORzdUaVFZNUU4V3NsWlJiSVBw?=
 =?utf-8?B?MVd1T0tMUnBDZjFkZmkyTFE4L0E3VTFRckpXTEhNNXdBa3owTG1zVnJVOWxV?=
 =?utf-8?B?eWtqRU1oOXVZTG1wSDZiYzhwYWxtZlRpYm53VExMRmt5Tm9EeVVZUVFZUzdE?=
 =?utf-8?B?NWVhTktGR1dKc2ltQjZQbDNHS3lhMDQvRno2RzllOU1Id3FrNE8zQVB5OXBS?=
 =?utf-8?B?NCtGd1Rrd01XK0FLWTBiQktUcXVXb05SbkVmRndWbFQrUDBseEY4K0VBYkRi?=
 =?utf-8?B?MUpsbFIvdlNEanZDbHNoRkEwdzMxbDlIMWJjSmNTRUdLQnpjSmIwS1VPTjU5?=
 =?utf-8?B?TndMbHZxd3Rnb1hVZW4vRTlla0oxSVBRVm8yRVhlQUlPQnAzdThZcVBHbXN1?=
 =?utf-8?B?WVo2MUIybmJiMDQrTTVRMTV2dHZLQnZIdlZjSFVsOEJrWm5BRUc3Tmo0Z3g5?=
 =?utf-8?B?RjI4ZFBsbUxLQkd5OGh4NkVlUkRwa01aZ2dqTjdFeGtzeDBBaE9DMnE2cnVW?=
 =?utf-8?B?MXBuT1MxcjVtMENkTVRXcUVNWXJ1Q2o4eThnMXZTV0phSEZ3SUlUK0hHWWg4?=
 =?utf-8?B?dXdMaC8rcFNDRlhlOGtUSkg4K2RFNkZ6WUhPVnhaMHlJWHdTNG1GM2NPV1dq?=
 =?utf-8?B?RlNIMTdweFNvVm9CaXFZcXZqUU93UkdtV1FpRk1TYkM4bXY5b0FwSVNDN2l0?=
 =?utf-8?B?RytwWTJzNVZCNDNIZEY1dU9XRkZ3NGNycGFIZE5UNEhlK0YxdGJJUTIxcmkx?=
 =?utf-8?B?eW5ZQnloVU1YQWF4aFRBdWhKTzFuMmZZYWlzOGMzT2RWWXgzQW9nbldWeXl3?=
 =?utf-8?B?RHBJOG83UWJmenQ5ODdRRVpTOGU0WTY0U2szVEtjd0svYUMvaXNZY1E1WGR1?=
 =?utf-8?B?RGprWElhSFgzdnVaOGgydjJFZ05uZkFLVzAxOE14L2gvVU9pbEo0KzBpSkpv?=
 =?utf-8?B?UjVqeVZ1UHVBWCsxK0VwTXFYbG9yK3RqZVh0YXJPQ1h2SG43ck5WWHE5NHhJ?=
 =?utf-8?B?S1FhM0FTRnExOWNGUHJBNVJYa2FPLzkrdm5YQlZUNDhOT3hMRGVoVjhEK0R2?=
 =?utf-8?B?ZTZDb1NQb2lVdUF2VDRMbHZpKzE2amFtNlFWSTN5SlR5aHI0RDY0M3RaQ0Rs?=
 =?utf-8?B?eUdjeXVEam5vOFFweU1ocC92c0xNK3dVb2NyeEltbXIxM1lZZVpnWjlFdllJ?=
 =?utf-8?B?UFN3ejRQWXl0bCtqUHVvd3pnZTM2R3RMRDJlMXJVaDJ5OXlKay81T1RrOGFy?=
 =?utf-8?B?b0tPeUdMWFovOUZ3Q3pUd2FmUEhRSVY5WUExK3J2dnlYMUw0NFZKQW9uR281?=
 =?utf-8?B?akN5dkZvbUZJeW8yZ0dHWk1qQWZKdjZnR2hVK3NwbE5ZTzN3bTJmTm1qWFV0?=
 =?utf-8?B?OWYwaUFncHQ2dzRoeUdYZ2VLN0pERldRL0o4aXYxQmJacnB0azBwa1U1N0hD?=
 =?utf-8?B?NXZ4R21aL1lxbEwzdEFtOVJlK3A3WWc5eEhvd3B4S2p3YmY0Q3VnUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e6ef7ec0-1aa0-4131-535c-08df5eab17f5
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 15:08:24.6177
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RYdr6907+aJ4VFCnoi1XkoHmy7CdqqGqG60m5W6n+u3axNFLvI9D3L+u2DA0UJ6fqfuTzcsgZBirmeUyPjRLXw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR12MB8472



On 12/19/26 15:17, Aico wrote:
> Hi,
> 
> A UGREEN USB4 NVMe enclosure (ASMedia ASM2464PD) never gets a working
> PCIe tunnel on an ASUS ROG Flow Z13 (Strix Halo). The software CM
> activates the tunnel, but the Root Port above it does not report Link
> Up within the ~10 s the enclosure waits. The enclosure then drops USB4,
> enumerates as a USB mass storage device, and retries USB4 a few seconds
> later. This repeats until it happens to win the race.
> 
> Keeping the Root Ports in D0 fixes it. Link Up then follows tunnel
> activation within the same second:
> 
>    echo on > /sys/bus/pci/devices/0000:00:01.1/power/control
>    echo on > /sys/bus/pci/devices/0000:00:01.2/power/control
> 
> Hardware:
>    ASUS ROG Flow Z13 GZ302EA, BIOS GZ302EA.314 (latest listed by ASUS)
>    Root Ports 00:01.1, 00:01.2  [1022:150a] (ACPI GPP0, GPP1)
>    USB4 host routers c6:00.5 [1022:158d], c6:00.6 [1022:158e]
>    Retimers 1da0:8833 on both ends
>    Enclosure: thunderbolt vendor 0xb8 device 0x2463, USB 174c:2463,
>    bridge ASM2464PD [174c:2463 PCI], NVMe Micron 2500
> 
> Kernels: 7.3.9 and 7.4-rc7 (CachyOS builds). Both ports behave the same.
> 
> State of the Root Ports with nothing attached and power/control=auto:
>    power_state=D3cold, runtime_status=suspended, d3cold_allowed=1,
>    power/wakeup=enabled, GPP0/GPP1 enabled in /proc/acpi/wakeup.
>    Device links c6:00.5 -> 00:01.1 and c6:00.6 -> 00:01.2 exist.
>    pciehp: Slot #0 ... HotPlug+ Surprise+ ... NoCompl+ LLActRep+
> 
> One failing cycle with thunderbolt dyndbg on (power/control=auto):
> 
>    19:39:50 thunderbolt 0000:c6:00.6: 0:2: is connected, link is up (state: 2)
>    19:39:50 thunderbolt 0000:c6:00.6: 2: link width set to symmetric, dual lanes
>    19:39:51 thunderbolt 0000:c6:00.6: 0:5 <-> 2:3 (PCI): activating
>    19:39:51 thunderbolt 0000:c6:00.6: PCIe Up path activation complete
>             (no pciehp or pcieport messages for 00:01.2)
>    19:40:01 thunderbolt 0000:c6:00.6: acking hot unplug event on 0:2
>    19:40:01 thunderbolt 0000:c6:00.6: 0:2: switch unplugged
>    19:40:02 usb 7-1: new high-speed USB device number 10 using xhci_hcd
> 
> The first eleven plug cycles on this boot failed the same way. The
> twelfth got Link Up 8 s after activation, just inside the window:
> 
>    19:40:44 thunderbolt 0000:c6:00.6: 0:5 <-> 2:3 (PCI): activating
>    19:40:52 pcieport 0000:00:01.2: pciehp: Slot(0-1): Link Up
>    19:40:52 nvme nvme1: pci function 0000:63:00.0
> 
> With power/control=on:
> 
>    19:57:26 thunderbolt 0000:c6:00.6: 0:5 <-> 2:3 (PCI): activating
>    19:57:26 pcieport 0000:00:01.2: pciehp: Slot(0-1): Link Up
> 
> I also saw these on the same boot, but not on every failed cycle:
> 
>    19:38:17 pcieport 0000:00:08.3: PME: Spurious native interrupt!
>    19:56:05 pcieport 0000:00:01.2: PME: Spurious native interrupt!
> 
> The second one came at unplug. It may be the same kind of erratum as
> commit 86ac6bb68 ("PCI/PME: Resume Catlow Lake Root Ports on PME with
> PME Status clear") in pci/next, where the Root Port signals PME for its
> own hotplug event without the status the PME service needs to resume
> it. I have not confirmed that.
> 
> The tunnel setup in tb_tunnel_pci() does not resume the PCIe down
> port's Root Port. It depends on that port waking itself through PME or
> ACPI wake. On this machine the wake does not arrive or arrives too late.
> 
> I'm happy to test patches or collect more data (pme/pciehp dyndbg,
> /proc/interrupts and GPE counters across a plug event). The full
> thunderbolt debug log is available on request.
> 
> Thanks,
> Aico

Both with this issue and a few others I believe we're getting a case 
that the PME races with tunnel creation.  Sanath has some patches that 
will synchronize the PM state of the root port for tunneling with the 
creation of it the tunnel that I believe will help.  He'll post them 
when they're ready.

