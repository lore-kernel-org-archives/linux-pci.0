Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796313480;
	b=dcf8OLRjtpd2/wKh1u0WR6CKKkEO2MM84wHe5pHvQAvCgonh7pdUv75WEC33CHNkHiiX
	 DN0HJTmIda0s7xHEMXL9hwvJSRFEa5XpvlbPMJxJjJI4UR7J9kTUPXVpSLCY2eQ7b+zNH
	 WfHCBsQPVoq+q1pPHJ8fMbnAW09e+wvmQVjgujpmx9dV3Ho2Z4Sq856RQbxwN5b7wvgnP
	 1ncDUMyLAUjNK7xrSkfkz7tcp/ZA9B/BlbhXHR3vYmDFm8/pDjE6iVBZaD7LiBPvqc/Xg
	 PZIqBE0gaiTXbe7mr1cFCQJiuuyoIcA+Wa8C7LVQqpPlcbn4RqYM5UW2PoHGjqR5Pjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313480;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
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
	bh=FoyQC3e4r2TZQcsaxQJTyNExFs/fs/SyKuONtPk1tN8=;
	b=HBQxZ7KbYt71JNSELoNh8W5CdhoEjK26LGn0m9jUNAERJ9fW63xljijt9QkadeVyqG4t
	 DBCkwSmAMEzHryHtZgN59u/8sPI6nnb0dBxu3VTb10hHJa5jluIVBp3Fqm5MJTrLVexRt
	 fA28NRnQvp5OOPuCCfW6mSjrjE/afoVRhE4bAL5WzWT1Rjl9iD5uFjCziNdpoA2UW7F1V
	 QsjHtBSrWDR2cG2z4EW8BGH7nbWJBp+7Y7HY0TjmtP/7hdDY1/gq8bHmCbJxYOnqbVbAz
	 MKe0FY6CB3qkfGmLB/a56PJzfNq6nH+nVKRxKEK3CWbv6gvD2WfzPJSepqDAImpsfEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4VpdUAGd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.29
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013029.outbound.protection.outlook.com [40.93.196.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253B4606A322;
	Thu,  3 Dec 2026 15:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 253B4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4VpdUAGd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QxIe5IdzNDds1ZzSwkCKv784/1UBbmLuP/SnHFdCnZhvUIl1MwphwS+DMhbaoqyxAIsFJNoqOCmRSyHi4+OkGQGszEM3uUoB5+80v49OXWo8YQlrFSsqwPvdInNKSFzdeoKm0XbDI4uoHJ5U4skSlC7dY4FgUecCrXtnpvJEOCgnHYa8JTBpxtPuGGL91x7q29jIWDwzleMdCveS4TzMjFNEr8wYpHAm1DlI2DRFWY5GM0ZL91HlnhkNBmsvlmNvMjbp+h+xBoPgxnK0/17P8elMPHtwftEsums1BErW1tRVojsz13nTRsP/P7dRsGZoa5/Cg0pDcDZ0nGRth3jT/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FoyQC3e4r2TZQcsaxQJTyNExFs/fs/SyKuONtPk1tN8=;
 b=Guv7B9GlfzTQ068/0na+v0m+Rn4GVcNHvQ2K5Iblf2o57qkxRElYKMJsUGqBVv9IpXy1B2AQLkW2Ig8hyOCYffOBqL/9gxpJVHPTbgxzQJA11Rx7ZZ06F7uvFebKKfNxcK8LF5JH5K1ZBcRc6ZLZSDiZO5YigoeJqYRQxZRJ5/9L66ezyLPmzwaDNBy3MlC1rrv1OaNlKPiXeDm1Em/jdigx2YwJ8h1BH5gpJlR87/6hc0YWLkzIG/7QKu/L7x8wXn+exzRPyYguE/LzMvJg+Xa7ZATn9TRXGdHMujqtaQINYRBavshWHaNswpc7kt8V1AMtkMCpAa3Dk0LWN533Lw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FoyQC3e4r2TZQcsaxQJTyNExFs/fs/SyKuONtPk1tN8=;
 b=4VpdUAGdiVBVOGzjNbrV8s1zFloGYakNeG5+xUqkevFPWcUoRM3Rpjxf2inum3b2hY8yx/rREYdcLYEwrsuFq6WFJZV738sim1QAuWfBxa/gQjeNqGkb/Sv1tRLbnAb6TwP4lBYbJ3naVPTdawtCHbjD0jcDt9BbrX/A83og1Pg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from IA4PR12MB9809.namprd12.prod.outlook.com (2603:10b6:208:54f::19)
 by SA1PR12MB6776.namprd12.prod.outlook.com (2603:10b6:806:25b::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 15:57:53 +0000
Received: from IA4PR12MB9809.namprd12.prod.outlook.com
 ([fe80::7ed4:b317:635:cbe9]) by IA4PR12MB9809.namprd12.prod.outlook.com
 ([fe80::7ed4:b317:635:cbe9%6]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 15:57:52 +0000
Message-ID: <fad2f3db-c5d3-4209-b273-6feae3fb7938@amd.com>
Date: Thu, 3 Dec 2026 07:57:51 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 0/3] PCI: Allow a device more time for its link to
 return after a reset
To: Lukas Wunner <lukas@wunner.de>, Brett Creeley <brett.creeley@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org,
 linux-kernel@vger.kernel.org, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>, "Nikhil P. Rao" <nikhil.rao@amd.com>
References: <20261202-b4-pci-link-up-timeout-v1-0-04fba0824d63@amd.com>
 <axEsGQFPAB64sahC@wunner.de>
From: Eric Joyner <eric.joyner@amd.com>
Content-Language: en-US
In-Reply-To: <axEsGQFPAB64sahC@wunner.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0130.namprd03.prod.outlook.com
 (2603:10b6:303:8c::15) To IA4PR12MB9809.namprd12.prod.outlook.com
 (2603:10b6:208:54f::19)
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB9809:EE_|SA1PR12MB6776:EE_
X-MS-Office365-Filtering-Correlation-Id: 56aacfbc-c952-4a2a-1210-08df51563034
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|11063799006|4143699003|18002099003|22082099003|10067099003|56012099006|261026140227099003|261028144727099003|261026121527099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	PyLWBrWvmP9B1CGKYp8U+bokdo3QxgKQHDJpPJk9d086m5a6758l+PvM1+h5UrvTg5QDMFw0KHRyZ36uzOT0tuUiUaU5aomOYlFPUIxRWkxToe735oPgbJqeiUeHnpuI97WO+vEfIFY+MXTdIc7sEd++CHQ0nFZTQMJ/OO4xd/NsY8Xm4cFAv40URJIoJtsvXV+avE40iU5kwV0aoDEvxxTovHCZNMKESN3Spnfh1RffC4juli6xlwFqKu/NYxthQjZVx9z66Ahtev/bHQoD2Iqrm8quX1qZKgcsfpmAnW7b/6JQnPfJp6fu0sGilA+JkWb46jeSKIXbfviggAnJoSBuFf0b9lQwvYefDziZP/HCfMd1H1GXrYf6UoEWuwjKdF6qyfnThsmNh1Cc65teSuXj4pX6I5LKg7bC49kvFl7xcB3eUZLvdLqyzxAThn9+bSEoOusQAhnrzRP1NW2nnCG0zsCaebU3c/NMZQVdFe9NL2FFwjM0YQLgzh9T8jeuVoJS9XR7Os4a9hqBJmAFiSr/ZBnCJdaIteMeq0dw3Lt5I7xVL0XPG/fD++1MiZC+NaiXE9rBmPD8Q8gmdVPbnROrTGHIb7h57LAtRpwahFOeXcykYZrhmF8xlPNIBvTUxP85jRDCtkUm2tc39yOeQ28dytFF6cj5LoG3t+/YiXY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB9809.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(11063799006)(4143699003)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RUFoYlhMTDVkRVVTbElLeFduY2p1OXVBZE5uZG5NVHR4VGdBSVIwWmlHMVFv?=
 =?utf-8?B?Q2UrbFZnSHM3U3hwOVRIeUZmR1lGYVhyWkR3bkxoK2d6VDZXMENFcjViUy80?=
 =?utf-8?B?Z0RIMWh0TTdrK1phcWNNUlVKNkp4emVvS1BBUWNScWNKdUN4d1QzR21veDRl?=
 =?utf-8?B?amhJdS9WaUFrd3JpV1AyZUZxdjRPZElDcGgvWWtpaWxtVUhLckp4czhHRjdk?=
 =?utf-8?B?blNqQzdMTDY3SDNpcElKd1RSZFk3bGZkSUZIZUVKazVKanhqTDRxN3BMMGVX?=
 =?utf-8?B?ZVRKYlpLYm1ma2Q1WE9hV2ZGTzNWV2s5Ky9DWHBzSkkxK2FDaDN6VVZ0TFBM?=
 =?utf-8?B?NlNlMjJxbFV0UEFjbzlGUTdacXh1QmtwMUtGL2JGTVFOdnFLY0lTcmRWalFH?=
 =?utf-8?B?M3RNdzI1cGkzZXp6R2JEem9nZEZEQWRPVjhibGVSZldoalcrcHRZT2pVS3ZI?=
 =?utf-8?B?ZmNhUktLaFIzWThYZ2xCUTVueXdPZzlNbmJKQTZ6cUo3ajREYzc1aXlWdDg0?=
 =?utf-8?B?ZGJqK2hvMlQ0bWFQOERiR25Sd2tpcjg5MlpLR0RiZ0g3NnhEb3lMOXNFYXZE?=
 =?utf-8?B?cnllWmlHVmpFZzVla0NkTEsxRDQrc2ZkTDBKT2FpZnB1NkdyaGU2WlVNUG9h?=
 =?utf-8?B?dkVDWmJQdjMwOStQSTZoN1JNSzY0TnF2WHR3bDYwalVKN0JWR0RoaDczR0Rj?=
 =?utf-8?B?ZWxXZGN1SEM0azZ2YUJEMUZRNTNERjlTZUZjRmwrZG85bkhMeTJ1Rzk5R0Y3?=
 =?utf-8?B?VzlYaTJ5bjRnZk1jZHJ2NkNZcDJabm0xeWFlUzV6S2xsVk9SK2lFSXR3ZDF1?=
 =?utf-8?B?VVFyUDduRXpvWWNubWVlWldxVmIzTDZaakJFanNnQkpjQ0xEa0o5TXpDYTBQ?=
 =?utf-8?B?TVVaNjhUUW9YUTZEWVBGamJ6N3RNRTRpRnlzTlpBU1JTRU5VZ2EyS1VsWnBI?=
 =?utf-8?B?amd0ZUdpSkt0ZVhLNWRLQTVud25nNmY5SWJYN0xtcGRVWXBHci82NmVsemxW?=
 =?utf-8?B?MVU5UWhGZW95N01GWW1ac2xWYVJHaUQvcTZodUFyQzlCWGpKbzZrWExJcHo4?=
 =?utf-8?B?eFIxTkZEc2VpbkJVbFY2Z0JXRVR0bHB2eWdVZFNIUUZXTjBqWlQydnl5SmhH?=
 =?utf-8?B?V3c3Z3Nvajlpb2M1QkY2QXI4YzVXS2dnYjJuTklhaE84bm4yN0pWNkhFanNL?=
 =?utf-8?B?bVZIZittUzlMWFQvaGRIalBIZU5Xd2FibUUrQURqU0FFQzM0ZW1nZXZCL1h4?=
 =?utf-8?B?YzZsY0p6U2llMHU0N0RJalBhZkpUcDlXMHlnc3EvOGJFeGl0c1pVcEFJenV4?=
 =?utf-8?B?MEkrKzlmaDdralRmMWlkK3VmNG5qT1VyV1lieEg2TjUybGQ3T1IzWTZsS2oz?=
 =?utf-8?B?UXBJQlVoUkR4WE5KK0dvNjU3ZllONi9vdEg0a0FQUk96Yjk1VjQ3VkFDS0ts?=
 =?utf-8?B?d1VpUVREOE5DenlsUDg1VG4vRmx0dEFyNDYxaWxsYWR4VWpKWXptQXUwbG9E?=
 =?utf-8?B?VzcwRjVTRXJWNG1jb2hWek9oZVVrcHp0eXpXOXFZUVZCN1hhSmhYNWF5MTVm?=
 =?utf-8?B?Zll0QWtJdDJFU0t5MmQxcVVKZzI2bUprYW9hWHQ2VWMwOEJmVWZDdithWVMz?=
 =?utf-8?B?bmJLN3EzdzRQVlAvbDdRZFNSMC92MXBuU0ZNa1RGOTNCOThNMlEvakVFdWRp?=
 =?utf-8?B?VUFHOERQMGpaUUhlL0VyQlZnSE0reXppc1ZxWUUza0huUWRHMzJXOTVuV0Z3?=
 =?utf-8?B?QkcyQy96K1k2YklOT0RKaHl3TkV4MEdvUmFPWkREK2hSTWE5RFFzV1lEbVNF?=
 =?utf-8?B?L3BReWxhLzF5dFFtbnRwNjJTeW9RNTJRMXAyaldhNUlVMC9HbmxEZnViT01V?=
 =?utf-8?B?OWovWFl5bWNPVFY4L1lnZzdCT29KamNEUDhKWmdpVkI3Qnd0dEQ5dkVMUjdn?=
 =?utf-8?B?R05CQitGaEV3c0Erd3JRRDA5UkNhMlEwclFGSk9ReXU0aThacWdhZytROUcr?=
 =?utf-8?B?NG5ZT0R0SE9IaHNZaDVVVVhtSnBkZi9FSHZ0TzRzOUFqK1h1Q0JoWDUzN1lX?=
 =?utf-8?B?Ri9KcjNEbzNqOXh0MWc4NjFBa2U4blVqNmdMQkZoQWFjWjRld2ZyazdJZm42?=
 =?utf-8?B?REJXQ2dhOE9mT3lDRXJQaWw1V1RpSVoza1BoWlF3K0puRUdEUXFDU2gwL1Bv?=
 =?utf-8?B?bXRjakk4NHZPS1VVYVF5MmF3YVNybEtaeDQways2dTFnUzFQZlZtUkdVRjRN?=
 =?utf-8?B?dlJ3VHkzWVorTHNqcjd3RkY5UzVXd1BaQVB1SGo0VEI4OStWY2wreUJxWjFL?=
 =?utf-8?Q?g/Qf+8OLc/HHTsHUeg?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 56aacfbc-c952-4a2a-1210-08df51563034
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB9809.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 15:57:52.8904
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: odkAGBkwYhPYpV4IHAjWzwMpcV/xsVm4NWsWZ7tmaB+Zj1gZRomVfftP903V7K6Y
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6776

On 12/3/2026 12:45 AM, Lukas Wunner wrote:
> I'm wondering if it would be possible to detect in the driver's
> ->error_detected() callback that the card is undergoing a power cycle,
> wait 12 sec if so, then when dpc_reset_link() brings the port out of
> containment, the link comes back quicker?  Maybe the ->error_detected()
> callback has a way to talk to some OOB management controller on the card
> to detect a power cycle?
> 
> Thanks,
> 
> Lukas

Unfortunately, no, there's no way to do this; the driver cannot talk to the OOB
management controller directly. That would've made this problem so much easier
to solve. :p

- Eric
