Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796826988;
	b=MEZg7QqycCwAMRPNBL8W3d/Dapdoi8IdN2UTK/JPcmuRXFJYEjVGgpuhAxWsxL8C+dY4
	 oLBau4NTuOK2yuHSZqzevWE2Mgj6ztIoL9H7QjYGo5xqYNt1y6Wd7UvdMWPjEL8yRvZDk
	 L3o6R5OZ5OsMgitJA34OOssNqvvI4lE65WKmTF9Qe3tgAsim9NiDqDeMXq0BOYeo0vOeB
	 sSzb0S5jANtFGYsVfhzyBvO7pcOdqOutc7S7SLdwqmZEdjHWta/QeSWsjXawPrXZ+EaVi
	 yvnKgShEhQOMZB+0aEQDH1YS5qsjADYTFyASk35nni/31OcHvEEvqCXT1klPx/+4+lQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826988;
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
	bh=EUeQ/+5Y1FcIVaRghgdlNe8KKVsn6EK7owHP6w50JzI=;
	b=A6p0XV4aIjoPat4s0Ag3bcL4EK+3a+HRPshjjChJDzQv1ZZiygObcfExgIoUgSDAll8Y
	 SwM/bapdeGDo5uY+ctCidlCYUjyZStfBpZiZKy2RvqzHpdsb+N1wSA0k0PIP09YDyL5Pn
	 Sn5fM0Nzu4gZctJwTfQDNPeY2JGc8zojeAdef7t9zey4tcwGrI6ZtDjXukI7n25qvP1XQ
	 NLsu3W5ADI8VHum5dQNA7qow1sXnUxtRqnApJ58aARL2PQBLQJFfSSI+ffcl4rpYlgriu
	 k/YSh+R0RawnTG/HPH5wPLGl1zGGsm38yhT2zhHDn/V0+HS08ExxvWFX/QyZsY/GYyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jX1oT7mU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.0
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010000.outbound.protection.outlook.com [52.101.85.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B1E7606A31D;
	Wed,  9 Dec 2026 14:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B1E7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jX1oT7mU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wfBEgoZ9P1Os97prXWasimkuq8FHEY8WhR14NkdFTVnpHC6c91ION+h2RzGPgu7BC9y+JW7P2Xlx0ZzG+ggjGzb9uE/kc4GC0j4ot7HMndf/Vz+uyImEX1iSAuBgx1p0jpL9JPApIaAkt1oyHv5Vmlb70LK/4EHTunLWROSdIjvQWRqWogRTeQg/zcoEgz1DigoBrlQByopdZP9RYuspWaTz2u3c1ycPsSxG4e6IW9fJJsmPYxHv/TdF2Ej3koj2zuXMa8yzvbHFCXyCZntXnp2aAkPKcV09EQYkbkMzQANp18RLCENZIvyRbmEmApT8aSF26OguK+1tmIJBLBGFgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EUeQ/+5Y1FcIVaRghgdlNe8KKVsn6EK7owHP6w50JzI=;
 b=wHT0G4UjSUEWsJIcYP9DHjV2R01jdSNKBiH3ZvKrcPG7F9WX6UPP5YGuJmsGQCtnvlFitBQW1MsHT5ZElsmA7fmr/sur58RocebF0JPck9iqj2Wnaf7i1GLOB7AOysWgNKGGkuL52hD0ZI+gXE2DKESvosL/+fSgAsTky3oNCdPtwVa1Zk18eiBCFIOarPBLLtDkgr2el6OqpZUZKpmcCW0PP9ukZ5jY9nqpljJVsZe3T0Eplk/kvQHGRYGyKf5pNRn/G1Ecu3iffpGOHyEOTeaqeN82I6dRrkY6K6Jp47NF5MfNnHk++keOtCNljomYs91g/cnJn8QPNdsrrrAPLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EUeQ/+5Y1FcIVaRghgdlNe8KKVsn6EK7owHP6w50JzI=;
 b=jX1oT7mUy7YQDfPjahqXI3HBHNS2Sm3MjtmyZRTulAfiSpvFWZ956xgOjndQPZubdITcsC7nqWxdGT+2mgxUIaMyoY9+Gx6oFihQiszWAQXAvLu1icAF7I1ms2uOcYNlw7QRavQ2FxM4CWti0B4dH4wN3pRI7xCG/BoNlzAjAV0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 DM4PR12MB8473.namprd12.prod.outlook.com (2603:10b6:8:183::14) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Wed, 9 Dec 2026 14:36:21 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 14:36:20 +0000
Message-ID: <0d1d7925-419b-4c7c-8e07-657085b16e5b@amd.com>
Date: Wed, 9 Dec 2026 08:36:18 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/5] platform/x86/intel/pmc: Put devices in D3 during
 suspend
Content-Language: en-US
To: Yogesh Gaur <yogesh.gaur@intel.com>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 platform-driver-x86@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>,
 Thomas Koch <linrunner@gmx.net>
Cc: Xi Pardee <xi.pardee@linux.intel.com>,
 Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>,
 "David E . Box" <david.e.box@linux.intel.com>,
 "open list:PCI SUBSYSTEM" <linux-pci@vger.kernel.org>
References: <20261209053109.981058-1-yogesh.gaur@intel.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261209053109.981058-1-yogesh.gaur@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH2PR18CA0036.namprd18.prod.outlook.com
 (2603:10b6:610:55::16) To DM4PR12MB5867.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|DM4PR12MB8473:EE_
X-MS-Office365-Filtering-Correlation-Id: 8251be13-a0b1-4851-17d1-08df5601ca8a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|7416014|366016|1800799024|11063799006|261009223027099003|261021121427099003|261021123027099003|22082099003|18002099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	3/oPZe/vxM9oduz0jWpsKwn/PlpH8xv0sPcsl87m9xtWCFHw3LdajAOdTDzRbVKCMGFPsjUQ616VeqRX18OPLznjlGVW9HwfwwrsNTYmuOyEOzQDRzM78DNavvTjrCTgCbrnDi/nSNtIwVKZzHq3WjuBtrP1+QsFNOeX0LZ/ytijYut6D659Oh7mc+qX5byHZvzqQuwW9dFaqGYX0XIAhGxCSHGHb+TpCu7KWrQAStme4vEl3vzJYy8SqIUPT5zvEJ+uS8U3SO9xI4hcTEo0TT8ZLZT0nbOsHxSTBKHBS0C8JjJ6uiwBS3eGowBHpc7eCmqEchHpN/nmElEWh44nAWfyNw35VDgbLoop0vg3dRa7uwGAogmjNYSl5vGgA3x99ZGFNvBC63BjwNi8Ijqj+mRiyDSneOPIaj5pf4x7tj0+ApJ/MfFJDEJkbklHtsAAJcNPLIRUBiQpcysrCpwF1UkxCy4HA3ZGutTVvRl9ePjrH+3KA+D+dsYtJiqptf46BqJVrIC3xXpgT7+vNZQQX/a9nbuaCzHZDudF6q/WR30EKF91rtzsLPz/AyRzQzbddFt7RYQtfGRsxqtO7bREeEwR55j1jM6EuUF4yEOGfXqteq+2U0dTCdpRtirDtJvGKbQcFD5116E+ZzVsqkoPI/t9FerX74hrqSnQyjbH36I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(7416014)(366016)(1800799024)(11063799006)(261009223027099003)(261021121427099003)(261021123027099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UHpUZzBzdTRRd1R3RGMzTjhIb2RDZXY0VWRHVkpZZThlcDd1MEx6dXBrL3Jt?=
 =?utf-8?B?QzNJL3RlTXp4NFVGN25iZUJkL0drckRsZ0o4Y094cE85a0RTZnl1amVvazFS?=
 =?utf-8?B?MDB1bjk5RlJuYno4dXl4bmRXN0p5TnhqZ2xISHIvYndjRG11SFR3WjlPbHJk?=
 =?utf-8?B?alo0OTVFbllSTWlkbDkxUUtYYWFPWGk4ZTlacWlKY2c3aUpwbUs2VEJRZ3A3?=
 =?utf-8?B?cGhVT0g2a0E1OEkwbHVERFhRWWFKMGNPazR2bHN6U3l4cGVQaFltREltcmJR?=
 =?utf-8?B?OUliY21lSi9sajdiOFZ0dy9PSzhvcGtBaUdEY29na1NJZU5KZkIybWJXbWRh?=
 =?utf-8?B?UDgraGVRajFZVEZ4ZkI1QzVmd0g4MXNIWklGYWkzN1N3R1ZPTVVXRys1dlMv?=
 =?utf-8?B?OFM5THE2TTE3d1VkOENwVG1ucDVLcER4bGNkWkVHODdyRGVqWFNYQUVaTUVQ?=
 =?utf-8?B?d2h6L21TaFJybzRaVWJRRjgwNGJMQS9Ld3IxRVZacHd1bkZ0R05wZG5RWlNV?=
 =?utf-8?B?SmtYQjRyZDAzWTQ2aWxGV3RQZ0tnMTg0N2paMHB5ZWZ5M1NCTG11ajdSV1hx?=
 =?utf-8?B?WmNwazcxVlNQa2YwVGNWQWowa0VyZ3NZZmVwUGJQYUN6ZFAwMWVSSHN0bTFz?=
 =?utf-8?B?ajIza3FPYldSY0ozeWUzZUNYRmdRbGJxZkxXcUVSZVJOVkhuT1ZtNzBOaEZo?=
 =?utf-8?B?dnNDNlhnQWVGTStKZVUzTUhQd3NsZm5oYnJ4OUk1OGZmTE8yREhMNzJ2Ymd0?=
 =?utf-8?B?YkgyV2RURE1Wb2xRTlRGYS81cnM1N2pNL0ljOWFTaDYwVm4zdUNwTDBaSi8x?=
 =?utf-8?B?NTQxdVhJcGdrNnJSakVya0RkMmdWeXI2UFFjZXJ1aWZkUU81emsyREF4Zzk5?=
 =?utf-8?B?U1JMcitaN0g1TkFOYUVRSHcwK244NElXdDBMNzRjd201cEQ5UU9Rbkd6QWEz?=
 =?utf-8?B?SzN5NEt6RmtLV040QzlvVkVoWEJKZFBWV1B1ekppYU8vc2ZXY1JZdVpUUWFv?=
 =?utf-8?B?OXpRalZMRjRXZTZldHJManlVWjBGUE00d3Njd3ZOR1FFZU9vd2d1RHIveUtw?=
 =?utf-8?B?ZEo1NEcwTHdrN0NBWk42bnBBZ0pZSkpCQlJIYWk2dmg5UE5uQ3QrL0VMSkpN?=
 =?utf-8?B?cm1kZ1pnNm9ORHJRL0dBOFVsYnBvQUUzOWpWVndiQjNrY0paRlJxaGY1aVpI?=
 =?utf-8?B?ZzdvVStHZTk3ZkxKZkNvTHppelVjbmh5K3B1RHgwWG5RZkpIamJuNjZaYzBt?=
 =?utf-8?B?L3VrcG5zVFp6YTZqV3N5S09EbldkcXFXNnUvNUZWOHFjK3ArQXd6S1JRekZN?=
 =?utf-8?B?TDZ2Z3RMdWErbkRhWHRkVWl3dlBtdnl6eURwK2hrMlMvSlhZZ3Fhb2VqbG5q?=
 =?utf-8?B?LzdNOTQxL3VmUlhaR0JZSDNiL0RneDkzWVN3YjVWV0FUUnlkUzZ0VEQ5NFZX?=
 =?utf-8?B?SXhuVjdQdUFKZHNqZmVwb0FWSDRVQkVRU3NpaHdRR0dSRWVacGs2d1FvR1BR?=
 =?utf-8?B?Vk4ySGlXZVU5T2I5THk0elUwNC82Szh3SUpyb1djQ29NZ3o2Qm1KNC9ZcGZW?=
 =?utf-8?B?c3c0M0thcUtNaFc0dGM4RU9tb2NONno3cjg4REdEUC92UmlPSnhCZkFabjZs?=
 =?utf-8?B?aWlrN0pRRm5obCtFV0sza0RWRDBSZFp1QzBBVXRXcis2MG4xNGVVWHpXdzMx?=
 =?utf-8?B?RHg1TUYzM1J0a3R4YWRjTTdFWThjdmhNcmk4NWRnUytYMkt5clNJQzA2dmlF?=
 =?utf-8?B?QnhJVDlLYXpGUWpudmRKYnQ2T0psTXFiTWk3SnJqTDZHUXEwSEZTUU1jYmNn?=
 =?utf-8?B?T2dCWVh0TVI5c3M0RkRpLzJIYTl2Y01HZTM1SVZZakMzQlYzdCtENmZzZzRU?=
 =?utf-8?B?TTFrdDgwTkRwdTd2eTVzaVU3Q0d4aFRHL25RbytOaHdzN1F4WmtwUitzdnVw?=
 =?utf-8?B?cXFKVnlvYjV5MkVuNENxdVlPakJ5MVFkVDBnajVOeXJwUVEyZnN3Q0JlZHpp?=
 =?utf-8?B?am53dHV2akhPdXJuYmFMRXlZWWFta0FJTHg0ZHBqcXBjR2xlOXZ6Uk9wSDB2?=
 =?utf-8?B?c1duZ2lBbGYzMHhhNlVjeU0rd1hMLzZ4NjV6US9JK3FwKzcyaXlidzFtMnFk?=
 =?utf-8?B?WVJwWUdJbG1RQmVLMFJmeDlhcGdkbG1ERndFNWJlR0VaNWxuOXo0ZGs1L2hR?=
 =?utf-8?B?SlZFZXJSTDZJNThEcDZZNHJqVXE5bXc4a094U2FMbnJ2R3ZWYlNhdy9LbWlx?=
 =?utf-8?B?SVZMMStjNUdSK3l1V0hobmg3WWdXNGtoblE5OWZ5RnhLcGx0RC92R3J2aVNR?=
 =?utf-8?Q?UtKYbq4PnO0e//R3kg?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8251be13-a0b1-4851-17d1-08df5601ca8a
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:36:20.6471
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pxoGIZrMapLdoaEejX+rbG0AmFvIiSrMfydbDO8dGiI9Rdko5m7SZ7p4CvyxQ5pj8qgPaJBhlekJAofeOvSPQg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB8473

++ linux-pci and Bjorn (PCI) and Thomas Kock (TLP)

On 12/8/26 23:31, Yogesh Gaur wrote:
> The MTL, ARL, LNL, NVL and WCL PMC drivers put driverless devices
> (GNA, IPU, NPU/VPU) in D3hot only at init and on resume. A runtime
> resume, for example writing "on" to power/control as TLP does on AC
> power, brings them back to D0, and the PCI core does not lower the power
> state of unbound devices on suspend. The next s2idle cycle then misses
> PC10 and S0ix (Ubuntu LP 2173730 on MTL).
> 
> Each patch calls the platform's D3 fixup from the suspend callback too.
> 
> Yogesh Gaur (5):
>    platform/x86/intel/pmc/mtl: Put devices in D3 during suspend
>    platform/x86/intel/pmc/arl: Put devices in D3 during suspend
>    platform/x86/intel/pmc/lnl: Put devices in D3 during suspend
>    platform/x86/intel/pmc/nvl: Put the NPU in D3 during suspend
>    platform/x86/intel/pmc/wcl: Put the NPU in D3 during suspend
> 
>   drivers/platform/x86/intel/pmc/arl.c | 24 ++++++++++++++++++++++--
>   drivers/platform/x86/intel/pmc/lnl.c | 12 +++++++++++-
>   drivers/platform/x86/intel/pmc/mtl.c | 12 +++++++++++-
>   drivers/platform/x86/intel/pmc/nvl.c | 14 ++++++++++++--
>   drivers/platform/x86/intel/pmc/wcl.c | 12 +++++++++++-
>   5 files changed, 67 insertions(+), 7 deletions(-)
> 
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

Isn't this a workaround for userspace making a bad decision?  If 
userspace sets sets to D0 that's basically "user intent" of device being 
in D0.  I genuinely don't understand why userspace would change an 
unbound device to D0 on AC.  It's just going to raise power consumption 
of the hardware and furthermore "lead" to problems like this.

---

But ignore that for a moment, why doesn't PCI core clean this up?  I 
would think it makese sense even for unbound devices in D0 to go to D3 
during the suspend sequence.

I don't think it should be the responsibility of individual drivers to 
do it.
