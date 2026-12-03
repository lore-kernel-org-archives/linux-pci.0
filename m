Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796316448;
	b=jlxfX7cZ3zxBLKJDO12fSBc4nM4KuP8C2CAB7LWDqxuF11G7jRYC/0YJ5Ix5z5XIEZy4
	 fs7PDY3z69jPBLQXMRO1SRv2d6cGSW+aAY+7mGw0ICwfgvRnI3ubLX+74CrEEPZXpsllF
	 r7nc9kpdlegpjzu8b8PIlBcPdK6R02uzWYNBv7OfUpIfm7NWQ4xCL9skD2tQIqGmTH+EG
	 60S5wZqdzJl8nNa5KUHCLsLyAAXkNgqaMn98nfWHdotoRu6apfW/1arJNAXkCA5CNGu0h
	 pah/e8sfOj4iL8xcBlaEqbSZ2rdGQl6SjQVbjSQ8FumX9jxxW6zVLkn/I0Wh8QJ8ZYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316448;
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
	bh=mZFGJODwt13Kaxo/nSWObq657hDmWxnqau/49CLycLo=;
	b=UEsvhJY5LzuCcxxSoPmS5yAipl+iK1iI6c46qaoW+NrP6dnjJWse9zLW5jM90cUmrPJS
	 UbAmCH5Xj2bKs4WBQRsnvsOZmVhCbbDuIoF/hI7dDCoVuufNl7CK+q0fr8zhJQKkGqxw/
	 mD8mYjn1yxI4haplUidTYSKeo2+HMOZuZHjUjGsnwMnKeJlYxdZYflLgeT+YQuxl0BI8w
	 4y3bjLcsyxendf4z/vKsBmlShff7BO2eRWPnMlYgWq+XpJSwQY9YBJgDvMPJ3rZ+Q3Jm2
	 yny0CYwgalZPzo93D5YlRzhskkRKM0JzyZTKe/BkyA15qUCZtAZymeR6xT3YqeVO4KQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pc4kbgWP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.6
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010006.outbound.protection.outlook.com [52.101.61.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09962606A322;
	Thu,  3 Dec 2026 16:47:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09962606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pc4kbgWP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wC4FP0pwIH6zeyH5XiZwfapbCJ92Dibc9Rsl2A1O1u64oopNEEmfo+oi9MRGCsOwXARrJXLKl6Hmg47l9Or7RR6GF48FQ5IizaNYxgelZFMSH/X4S5ICMkNO5+sAaJLj15EwWgjVmcsfZh42VIAP/wzxBOLIUNzPLePtDC7CMM+amVz1XwMpuNlwbsfQ3aYl0lhbHqgGdceVIyUXfCj6UdqVIiIFFrqz0IySsWZR4llbcZ8zAapDHIrAJsm3yZaEjA/zIqYVEM2JHH0YJAHGzGT3iIU0A9GtHhLsP1Np0oEmjecV7X/X7zDLz/KBFHI8/5f2ph5xY6HaSqWOWef/dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mZFGJODwt13Kaxo/nSWObq657hDmWxnqau/49CLycLo=;
 b=oDXbCkr4/0ndigVGLVVI8DW5U1A70stoNAfzqjBnoZ4it448StVSJJweT4DWmzRuImUnkym1PDTgxfGjpvDEQf71GAW+IZg6flxnE/ikVIRqpq0CCdrgwSP30oye1LK9Sc8ffBD5/sJxDI5kzQNuJq5BuRrV1cFgE+t0WM4uqrt/8OZlXylwA3hrr3zHw6z0y/R52Omn7Y7rZKuFxtDvaVbNMzvUuNc5+GbN+4rzVYj8D5eX+rsnJ9CwMlBDrep+PoUObx/TTB8ynyP9fZmiinQn2WPU+1yDClyCL8XxttfI5ZBZv+42kvLzW/ED5jhcocxA/RNL+FXeUJl/EuFlSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mZFGJODwt13Kaxo/nSWObq657hDmWxnqau/49CLycLo=;
 b=pc4kbgWP5udVtFPW3bm0E3bsJFnZRebmvHHx3Q9k+fN75hNWQJmIh++H8u2nDvA9QHpazOjvDD3VE8Qlcg/0kKn+Oc6QU6JqBAS7AwNj9elsetGHJZWvJR7+Sl2rnkA4NUtw0ea8m4mytnG16QQmX2jy8dbQdPx3sbBiTHA04n0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5389.namprd12.prod.outlook.com (2603:10b6:5:39e::8) by
 PH7PR12MB7795.namprd12.prod.outlook.com (2603:10b6:510:278::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 16:47:19 +0000
Received: from DM4PR12MB5389.namprd12.prod.outlook.com
 ([fe80::1f4e:98f9:2c94:8e4e]) by DM4PR12MB5389.namprd12.prod.outlook.com
 ([fe80::1f4e:98f9:2c94:8e4e%7]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 16:47:19 +0000
Message-ID: <54d90117-eff7-406b-b3f9-edb30414997e@amd.com>
Date: Thu, 3 Dec 2026 08:47:16 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 3/3] PCI: Extend link-up timeout for AMD Pensando
 Vulcano upstream port
To: Lukas Wunner <lukas@wunner.de>, Brett Creeley <brett.creeley@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org,
 linux-kernel@vger.kernel.org, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>, Eric Joyner <eric.joyner@amd.com>,
 "Nikhil P. Rao" <nikhil.rao@amd.com>
References: <20261202-b4-pci-link-up-timeout-v1-0-04fba0824d63@amd.com>
 <20261202-b4-pci-link-up-timeout-v1-3-04fba0824d63@amd.com>
 <axEqTO8ZA7iiEYky@wunner.de>
Content-Language: en-US
From: "Creeley, Brett" <bcreeley@amd.com>
In-Reply-To: <axEqTO8ZA7iiEYky@wunner.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0209.namprd03.prod.outlook.com
 (2603:10b6:303:b8::34) To DM4PR12MB5389.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5389:EE_|PH7PR12MB7795:EE_
X-MS-Office365-Filtering-Correlation-Id: fc5c1147-28e8-4df4-a2fc-08df515d184e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|4143699003|22082099003|18002099003|56012099006|10067099003|11063799006|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261021135927099003|261009223027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	z1X2318GpRp4TXFqEZLI0ubvAMP1XcOrUd9/9xx5axQucUGcAa6eKMHtesqYlD4203D5pLmi/7hpTQZNwGnHAvADIRn/mymdV+IpA3IKBIp0+FznezwY0MYxeAtyZENqumrH5uTreqGemJGal0lc6vYeJo1ltvWSex6MlokPXIRDyRK4+OtTsve9xW1SWoA5rfc5fwLZ66UVTLjhlCXR3Bowlq8MU50SOQiNr7Ew4bNpQmkqLKhGHsyI7zExcf27rnXgTcYLr6RUmRl0S4GJKJA1xshUEjhFzWnZfd0GJv4mFTGWAFa9sqD6yPPX1lgqqwAFpH6Sa+aTda25CA3pqce3ab1WbseaQDw7ONH50xcqxG066TuOwmMPJ9ElQxL/MW5BsAGj8BuYfY8BLFzVte8gFCCKz5AV7IH4IryzlFg4e8ZxDvNiuNh5CJ/zO5d9nZFfPW0wpenUq9fn+eNco06dCdBu4w1O4viAM0ZTsmGIgDbiL4GVaB8Q9fsJQxDEYP2c5qXfoo30XKljNi/u9BWAA9QzEEDN9UO4gsG3lI1SUjg24HyRiAKtur2N58GunEVhhncQS9bhQENnm7B+pFgLznizGtU4164JLGty7UWXIoSllLO/EqEf041F6pIX4A5wjZt990w4LQUZHhkeAMg67jJdwmNnBq0OUN+uPUQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5389.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(4143699003)(22082099003)(18002099003)(56012099006)(10067099003)(11063799006)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021135927099003)(261009223027099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cVFlM1Jlc2J6dy8zR1Avc3B6VENkMmNaRGtwcnFwSys5TDVxK2NndlVlbngx?=
 =?utf-8?B?Vy9zWjdNMjNERjcxZWRCanVnSitxQm1kWjhBblFGdXdCTnpIbTBtMW8rVm9l?=
 =?utf-8?B?ZlY3aU9Qb3NzdEgxcUZBQ3BuVkJpK04rM3FnVG1mcDl1V01KMjVva2UzejF1?=
 =?utf-8?B?Qy82L3d1S05kR2pIcUFMTHk0VGhqeEduV0kvcVd0TGs4ZkhSdFZYczFOMldF?=
 =?utf-8?B?YnZwdXNtaUsveFg1TGhrbWthOHM5L1R5NitWKzNSVlU2c3FySzhCVnI3Z2RL?=
 =?utf-8?B?djcyYlUzeG1DRkcrWGpxczdDSVJ0VWhDUGNpbHBOeXN0NE51SktXRkdLa1d4?=
 =?utf-8?B?L2RlU244YnVYNjBjVzZSaEpXcGhLbTVMVnRqMEp2VURsendSdjh5STN3dm51?=
 =?utf-8?B?dVJXMnRnajBrLzhSRmthb0o0TmFWbzJoem1BUWo4alRFaTNyZXlGUWxtY2x3?=
 =?utf-8?B?UmttRXVlZWpOOEZzRnhKMFdXNjlvSSs4M05ZNHNaL3dhaitDZTFiaWphYW9u?=
 =?utf-8?B?SmJmWFIyU3A1VWRRREJFRWYxcHZHOWNrTmNTZG5ZUUViSG5ZdmFuRFFBYlo3?=
 =?utf-8?B?cC9HQ24vTEdnQkJlMVhBQ1dlRXJ6NHk0YWhWUVc2SmFWZE5iWENDbnd1YjdB?=
 =?utf-8?B?cGhyL05JU04rYnFUVGtaWGN2dGhWUGNFUmwwcmRZUkswU0ZWTmV0NVlCa3Zn?=
 =?utf-8?B?b01yeGZHekM3d2Y2WW1JaC9EUWhnY0p6N3hlWGJxS0RRQjI1ZUhiUkxHZFZu?=
 =?utf-8?B?WEthSHAvYjlHY3JvM21nK2ZUaEFpRmR3RG1xWUNyVksva01pbkJFQituNitT?=
 =?utf-8?B?RkpuWXJMcmo3czh1K0lwaWxiV0xacDNYSHloT0pqNXhlUk56TnJTcFBhVHJW?=
 =?utf-8?B?YmE0cVR2TUw5MjdSNnJKbjdTY1dPNDdJV0RVL3l5N0dmQW5xeDJ2czBIckFT?=
 =?utf-8?B?YjB1QnlwYXVGWDRVUHp2L1hrd3dnZS93K3N4TFVNWGhDUEpPUE9WOFgrTWF6?=
 =?utf-8?B?V1VYbDlIK1RPeUgwU1IrYnRzam5wNjlNd2JxS1YyK1k4NzJDVTh1NG9QV294?=
 =?utf-8?B?cnVieVZtSXJ6dFFwMEd3dktqZ1lWYnhNOEFxSVE2clhHcEhqSTgwQVBwY3ph?=
 =?utf-8?B?U09zZDAzNVQ1aTRITmpxT0Z1TmhmSjhjZVZsdVgwVnJ3UWVDbEk5NXhKbXpK?=
 =?utf-8?B?MFQ1bXVxRDY1b2hGL0IrbEtPR2Y1NC9qTXpqK1QvcnR6T0JMdGdCcjFJTVpq?=
 =?utf-8?B?bS9uc0VXQmxYUFNDd1ZlUXBiK3VZa0FoSG9OZTlWS1EzYmxnMnh0VktJSkxI?=
 =?utf-8?B?cVhrbHFNK0M2Y3I2NlYrd0I1OG5lZW94blRkTTNNUkxFOXQyTUJRQWFvTG0r?=
 =?utf-8?B?Z1VESm9QYmVwYVVrdzE3NllYWEVQaDNIa1NyYWJuUDFSanBsanFUTnpKeVMy?=
 =?utf-8?B?MnA5NGhPVS9sSFFFYmxlczlZakFLUlRkY1JKMmN6Wkp3NVF1SkNhY2gySnQv?=
 =?utf-8?B?L2liZW81M09LTmM4eEd2MXBtNmtqNEZaLzJ6R1d4SExGQmZwczhTM0t0MVJ2?=
 =?utf-8?B?U0R1dVdvNW50NzhobDFCV1o1cFVXYjlweko1em1tVE0xM3c2Ri8ySEdrVW9Y?=
 =?utf-8?B?NmJwVDR3U0RQaDREM2YxOWZ3bTR6SXVXRnI4ZWtNOUdTeTg0RkNUejdCTkxY?=
 =?utf-8?B?cFdGYi8xZysxOHBHNUZQUktOZmcrTzAvdDJ5djJhS213M1B2YkJOQmNFamhN?=
 =?utf-8?B?ZzBPTllRYitjWFpFYnRGSWFKaHoxcCtFMG5rUmlpVktvc04rNlRiYWFOZzdx?=
 =?utf-8?B?Nm5kNTFsWUpqWmR0ejFQWWpHRFp4TzFlbE9QMVRFazY5N0l2UEViT3pqQUFQ?=
 =?utf-8?B?VmRtbEF4aVFRdW9GZnoxRW1hTCt2RnpGR3VXMU5ZTCt3aFBSNDZtUEpzQ1VI?=
 =?utf-8?B?Rm4rSWFZUjZRQU96V2xWdHlEY3FKWk8rMVYrcnNlMWx6bUFHTVlkay92TWtK?=
 =?utf-8?B?VTVlYVI0aGxhbGRHYlFkR0pncWl3aHZmNGZ4c3dWOWFWTVM4REUyT1RVM0la?=
 =?utf-8?B?Rkp6NGVoOXNNM203TVZsTlRpNWdnUHFrQzJQV0hKRUpNbUM3VWdvajlsRlFU?=
 =?utf-8?B?TkR5anVJWFA5OFQzbXBlaURTd1lJazI4cFc0bURKR3czWFE1QXVadGZMZWN0?=
 =?utf-8?B?M0hpMkpubUkwdlVOdFJuVGQxOVBUcDdyYWgwRXJoY3ozZkRTcUd1NU1hUTZq?=
 =?utf-8?B?RktoQ2RlY3E2djlnUmJIdjBITC9jRmRlOHNRcWlzYUxPQXA1VS9YQm1GVG5H?=
 =?utf-8?Q?gCj3gdUx60tQ+sfLrI?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fc5c1147-28e8-4df4-a2fc-08df515d184e
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5389.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 16:47:19.4496
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZsRvaUljLnEB+B46R+hArwflANlX+bkN7HEv6rhOySa5SohSTofVgHsrBOh1elitLfJj46wqkF2C7gqRPn+ytA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7795



On 12/3/2026 12:37 AM, Lukas Wunner wrote:
> [Some people who received this message don't often get email from lukas@wunner.de. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> Caution: This message originated from an External Source. Use proper caution when opening attachments, clicking links, or responding.
>
>
> On Wed, Dec 02, 2026 at 04:43:28PM -0800, Brett Creeley wrote:
>> +/*
>> + * The AMD Pensando Vulcano 800 AI NIC's link can stay down for up to ~12
>> + * seconds after the card's SoC is reset.
>> + */
>> +static void pci_fixup_pensando_link_up_timeout(struct pci_dev *pdev)
>> +{
>> +     pdev->link_up_timeout = 20000;
> Why 20 sec if only ~12 are needed?

This was the worst case that we have tested so far. We wanted a buffer 
in case there are other situations where this is worse, which would 
require a future fixes patch to increase the delay.

Thanks,

Brett
>
> Thanks,
>
> Lukas

