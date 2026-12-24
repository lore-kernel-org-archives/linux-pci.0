Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798080099;
	b=Vjdm72cyoarvOtgdooKFSvZaI8DvsZ8m0lDu5iw35Nc6o6oI9ApG0vYa/26OcsQ4zmhm
	 lAaK5fIK9seo1xvf0n4Y+ZxL8SPAxwQ9djCwhRyx/XU+PtW+p5o3AOqVTLEoG6ev0H+Fi
	 POQB3oWX2hMVxE/6bim0um/sgVh8iHAFQvAyUX8Gl57XNZ1R3nnDJ+Ec8gncEgs9hyn45
	 MZk/SCTSVANcrnlL37b0G6eW5Y+gHqekM3FZFnwetrz+J2OXFRBPpK279fZe1vBhvgz/e
	 OsXGRdSq2deZh3hNCY6Vu54oNt5f3RLj5S7Gesz1Rszg+lhMEBqEpMVk+IJOGBaYLbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080099;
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
	bh=/89ywD1E04VxuCszau7B/lhXbSFoPbgsv0SLV/m6ahA=;
	b=4Q00i6jHgepUvrfraDOS7tRtDLOBk7k/N8YHv/80CGwoVBs2Wym5GH0xp/ob0cLt3GGF
	 L77W1p5SbRqylS2BhBEeeaESpX4gTM3iFgZMoTnpOq6jDd1NJyYhOq3C2L2X04zew7648
	 HIUvpr/2d9roWZNni9aqnMz22ZPbhWC5uIVSZ1XGeCUYI2wYMIt07eyQSSnzwJYJfXRTX
	 i3ls8BSljmhrgvE5pVRBkYqknG9sQbnhpCsCZ+PcuQ7GI6T+hltnkOlNJkA1UzfsKL2X8
	 m91fnI+a35MdtRPPRUj+msv9SdPIY9kgqnz2gqj+fKtR918RGKLMYUSmvIiH2er8msQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IiN1JOmi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.35
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010035.outbound.protection.outlook.com [52.101.61.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B28DB606A31A;
	Thu, 24 Dec 2026 02:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B28DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IiN1JOmi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O1xZzGiufWjyGOtXFae1FACNA4gTdOHqKhSPZpvR1ONhAUexaxIhgv6v5T7Tm/40IAGE3SHKh9JX1JvUQQnkdBZvjKS6AgcpncdPTjvh51bl9qkAwlSqjgNkfTHn7A3n0QZWOVxFmMAxY0DTo57o5n/KFEdmDjM63+2wIysVfQldEBD4GISd0RNYiolvx6SXtxtQvsYy4IcCZVTkoMmUjmrNE4YCHeLBHQEXeXGkVThDef6MQekW8LEupRRlJcMObLico/eVp0cKkMAfJP9zveOuxKTMtPwnBhHRdqLdVf6gh0mDNpjLdzSZ0FRwvWeEvMIecWXH0sa5zI84roVgmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/89ywD1E04VxuCszau7B/lhXbSFoPbgsv0SLV/m6ahA=;
 b=R6Dw5AqoH8Nl+qXfIxIliREs7nHiamGftZygtwpdaO6fHgL4iXbJxq+ExodXBZ2mO2hSukNSxZkI7hfUjKVaZC5c0NjZcysbHnetgcnLvYXhlZrmG9nwAbeP8yvh7tC+2FRKgZbPUHyVirRod4kFY7Gr6jvfLkkOZxZ80YXINi06X1nGqmQQ4kL4ykogRIHd/1E5ABTsV8B4eUnRtlg65Kg2LA/cqpT97hcMng+R0rooF0YadnW+iFCkjtyQN+76lDHtgpRjFBzMt1C6sCAN3U4pgrpvwGahtl7Sp5l3eKY//7peJGEjELZWGe1azrKQOA7JbQL8FSJYoXf87Kr8jg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/89ywD1E04VxuCszau7B/lhXbSFoPbgsv0SLV/m6ahA=;
 b=IiN1JOmiLxKEYt50TQNUqCJVIbl1wCW4pDjf/W/wr9PNBAxKg4EarNpex/GiiLn09oc18sZS9jQJRyG79ebZ2PzAR9ujCQEbAjFxTXt035Y0AzBpaCniX+W6klAQX7XqmKCDqAhiavSau/Z9bznAyuLosAOy5VZeWSTZQydGXhA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by DM4PR12MB5868.namprd12.prod.outlook.com
 (2603:10b6:8:67::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 02:41:35 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 02:41:35 +0000
Message-ID: <85ec21de-0f06-4170-806e-cfd8c556b0ef@amd.com>
Date: Thu, 24 Dec 2026 13:41:27 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC] CoCo: Use MMIO-based protocols (instead of vmcalls) for
 guest-host talk
To: Xu Yilun <yilun.xu@linux.intel.com>, "Tian, Kevin" <kevin.tian@intel.com>
Cc: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
 "linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
 "Li, Xiaoyao" <xiaoyao.li@intel.com>, "Yao, Jiewen" <jiewen.yao@intel.com>,
 "Reshetova, Elena" <elena.reshetova@intel.com>,
 "kas@kernel.org" <kas@kernel.org>, "seanjc@google.com" <seanjc@google.com>,
 "Xu, Yilun" <yilun.xu@intel.com>, "pbonzini@redhat.com"
 <pbonzini@redhat.com>, "jgg@nvidia.com" <jgg@nvidia.com>,
 "aneesh.kumar@kernel.org" <aneesh.kumar@kernel.org>,
 "Fang, Peter" <peter.fang@intel.com>,
 "Duan, Zhenzhong" <zhenzhong.duan@intel.com>, "Gao, Chao"
 <chao.gao@intel.com>, "linux-pci@vger.kernel.org"
 <linux-pci@vger.kernel.org>, "x86@kernel.org" <x86@kernel.org>
References: <axJscptf4J1BxIF7@yilunxu-OptiPlex-7050>
 <9bcbfbf77489cfc06976decf7abf8d12f592ae57.camel@intel.com>
 <CO1PR11MB4835CF246F3958A6B5AE7A1E8C532@CO1PR11MB4835.namprd11.prod.outlook.com>
 <axv0NUofjLHxR8Bj@yilunxu-OptiPlex-7050>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <axv0NUofjLHxR8Bj@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5P282CA0045.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:206::12) To SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10)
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|DM4PR12MB5868:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c48f18a-1614-4c2a-c4c9-08df61676d15
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261021135927099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261009223027099003|261028144727099003|261102123227099003|6133799003|4143699003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	69jxLIbQSAppd7jHoMYZQpWaHxz3kP0z/EN+UzqBMc1mfcLGOZ1IlamsPD7dAWPkU9xGhvZEcwxnZ1wq4u8aI6N8p9Z4odf+eTLVv50Z8/s4nOY+iwHYxo6zm7gDj5CqJgf88//O3tMgOz8PruhfiedYqWi+sMb7LZXt8A+QwLvSVQO8XlRk2PNdMyvYE2oT3WD1n87aeexSgJ9fDlJ0QuvCes4HRT0rku1vi4sr3MEKnd9tocV3FOz1ktYECan2Ms3if+jb7ofPBd+aZzRjeZdljRv6i1flGLPOZAS1dtFnLw/qOHtbJbUr6DO9wRYBsDl9FJ6ZHMiNGfo91v/Z++E4C8EQXaWwsJS6q+HukBtckbejGLqyx6ztujSOSDdzSYRJQ+iFRl7bP27V06F+Jo58g5yyyczXELHOAKfk/lpobvFQ20d4LpJujehjk5qhfIb5FSbr3dUMBEIym2d6iAlYLnHEJ/iCdrNMPBL7z3nqIytB0f1ufTpH5xT2sbKdI/6Mi2GnbyxpehjghHWHyh0WzBeMewr49kLyOlBu6RLYjPCDCUF00goKpoIUHWQ9J2q7e5TLd4I2Ymt7+KEkoh1N2H0CQyx240rQEK+miYLUOJmyZzU8OJ2h8MGQs/Mp
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261021135927099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261028144727099003)(261102123227099003)(6133799003)(4143699003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cGVFTldXb2NFa2lCK0dJNlVBQUF0V1ZQSHE0LzRGMFhhcFJTa0oycHJFcTl4?=
 =?utf-8?B?aGljaFFvTFpNQVVSUXFTaTJtaExlaFdYOE5adjhyVmRqQUlnaVM2Z1NxOUgy?=
 =?utf-8?B?cWNhd0xUY1lUenp5WGh6UUlYME9ueE1zVUswblJoK3l5MHpZcTZtMzl3YU5X?=
 =?utf-8?B?d09JUzFleCtvVmNvRnRYZGZsd1lKU2xuSXVoQ0JaK2I2ak5JTWtlSzNxUUpD?=
 =?utf-8?B?YjZaQjU5WThGa2xnU3Frek83M0lVQ2FGWHlvYXBoWXNPcXJ4Z082cUZjcmV6?=
 =?utf-8?B?eHFadGpadDZ6UnhVZnp2RjFiUk9oL0N6Ty9RYklMWVhkR2ZTR2ZDak4xKzA0?=
 =?utf-8?B?YW5NSjBIcldOSWR2OTFBdmtVcU5KOGZzS0c3ekhxRHNVajc1WmZyWWtDR005?=
 =?utf-8?B?WHZsNEpiL3ZuY0p6MjBMeitHT0t4Um5QTXJybUwxVktxbEUzeDhWZDZFc0Zo?=
 =?utf-8?B?R3dQUDJnSXgwRkVOL3R4bVlJMWV4K2ZzdS93QU5HeFN4a2lCb29FYWp3cmtT?=
 =?utf-8?B?OTBNN0JIbWQwaHpXVWFaTll6MFNqbjI5dHc4R1d5cllHUTJhRnVLeElWRUtt?=
 =?utf-8?B?WVp1L0tMbmlCWVQrdVVRdlR6aldSUWM4MGRCRFV2cm1Vdk94OTFTYlBoa0E2?=
 =?utf-8?B?N1RhVDBkckRBNW9rWlBrdmRHTnNubWNtVUxtR3ZWanFsUTVBWXlRSFJYZUJm?=
 =?utf-8?B?czZPQm1oN09Fbm1ya1RDeEFDTU1xb0lVYlpVSzcwSlBTTGdhdGo3TzREZmdj?=
 =?utf-8?B?VzlucUxrT1JadURkbTNtcG9xWm9kSUZvamVlUGJKVjZsekdBYi9RRUZ0aTZ0?=
 =?utf-8?B?T2NBUWFXbmVEaGRJZ3RoblkwUmY5RUk5VmttdHN2b1hEUTNmVE5LYmxRV1RE?=
 =?utf-8?B?QUUvZVhZYXRhOVl1WDNSY05LdXkrV2JIOFZLSHVZL2pqNUdlQk9mbUMxbGQz?=
 =?utf-8?B?OVpqdmFINkpyRmNKZ2QwaFVZRlFaMzd5aXpkY0FEWi9HU2lPUkNiOENiaWZz?=
 =?utf-8?B?cWgwSG5hakF3WjA0aUZnaUFGVUkvVUhwTGJUK0xnWXg5R2tBakdWaGorQUpR?=
 =?utf-8?B?aU52RGJuWjN0dEVnVUlYSWZyTmNOU0dsK1pidTl1emJLdHkvdm5SSDhOQ3R6?=
 =?utf-8?B?eTZTbExodWNVYmprUDM1S3gydkIzeEFSdVZBR1IwUU8zdFhFNFgzOFZRV2J1?=
 =?utf-8?B?RlgwdEkzSVRFWEh1blUxRytrWUZqMURTZ3R6anhtSmJ1Y28rWnluRGFrRFRo?=
 =?utf-8?B?aUtVbDlSTW9ERU1hVnRNempIbUhEeFZ0U050Zk11TUlZc09zRzc4Rk9nNHJV?=
 =?utf-8?B?V3lxaVNBazFNRmpESjg1TFJla1JSdkw3MmV2TE1XOVJPdm1MSmVSbE44SDVZ?=
 =?utf-8?B?WE15OEpqMnBVS0ZkUjhsYVdybFkyaXovUlgwR0FCWWlWWFFKZWUvQWhUNjBh?=
 =?utf-8?B?cXNVcGV0L21NRW8vOTg0aHJ1Rkg4dVo2N2lLOXliUUhPLzlCaDdEUndGRXpM?=
 =?utf-8?B?d2RaeTBXRzExMUJHYi9aRThPOElycVVXdnNvc2laQ2NMOUR6RURrSG41aGll?=
 =?utf-8?B?eks5T1BsVmk1cFNKZmpqTVB4US96MHZyajk3VG9FMmZoZGZ0Y0xXU3l2TDFv?=
 =?utf-8?B?Q3NwNUxEdmRKK1hvR0huTU41dUpDdnczL3NlakI5bnR6bTJ5eTlsUmwra2h6?=
 =?utf-8?B?emVSZ3VtbG9JZ01TbG5tNjUvK2trL3FOWTZ6UThsL0FsazREcFA0b3lMQ3ho?=
 =?utf-8?B?VGVocHZpcmtKNHFFN1FFZlRNMTBFb2h4dEdDOUM1RnJ3R0xUMzc3QmI1Z0ta?=
 =?utf-8?B?MnpsUDUyVXhKc1VSS25MUVhOcEJqR2l4VDJEb0ttU2hmQzJ6R0F1eUMxOWF1?=
 =?utf-8?B?bUc0OUZ6VHo1MHVnOHQ5YXgwd3lncHc1ZVNUTjdCWjFDR05TMmxJRzB3eGF3?=
 =?utf-8?B?aXU3eTlISHJwSm1wVzhNajdaOVE3OXZZOWpPWkYzWTlIWnBoUUxHUFVLS2kw?=
 =?utf-8?B?SGZuT25wMVhDdCtZRmJHSS9TYmFENmZ5Mi9tV0MrdENUUDdpYllqaC93NGRE?=
 =?utf-8?B?QWlGZWI5QWlNSzd3elU3Q1N4eEEzU2UrSUM1Sno1eDJHQ0tHOEpQMlM1UkhB?=
 =?utf-8?B?THJPL0ZhS3EzYWZUbHZ0Z3Y2d2NmTmdpT2lNcE95Ym1SV3RIbFhYalZXb0Rs?=
 =?utf-8?B?UFVoUUpxdHZLdUxscXZYcFQ3bHJ2Y2VuSXpVcEgyNVBNZG9wQ1FLdXAydXlN?=
 =?utf-8?B?NmdEd3RhQk16UDhRSkVLSWZmcFlrSGVVczl0MnFzcTR4bDUwSEY1Q3VhRjhH?=
 =?utf-8?B?VnB0V1JTQlhxWDJMY3hxTXppRjhHcm5YNWFtZmJuekdaMklnT1h3QT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c48f18a-1614-4c2a-c4c9-08df61676d15
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 02:41:35.0660
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: um47X3gotRwCnstj6GIGjxpZN310nFQb38TAliorJrCpS6diGLrlSkfmrtF2PPm1Xf/3+PtLYN50BGdWAnXXFQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5868

On 12/12/26 00:01, Xu Yilun wrote:
> On Fri, Dec 11, 2026 at 02:33:33AM +0000, Tian, Kevin wrote:
>>> From: Edgecombe, Rick P <rick.p.edgecombe@intel.com>
>>> Sent: Thursday, December 10, 2026 1:46 AM
>>>
>>> On Fri, 2026-12-04 at 15:32 +0800, Xu Yilun wrote:
>>>> Hi all,
>>>>
>>>> This is to discuss the use of MMIO-based protocols for generic guest-host
>>>> communication, e.g., getting a TSM report, delivering TDISP requests...
>>>>
>>>> Note this is not formal proposals that have been agreed internally, just
>>>> to start the conversation and gather feedback.
>>>
>>> We briefly discussed this thread at PUCK. I suggested that we investigated
>>> this
>>> and I was surprised but didn't see an advantage. Sean said he was "resigned".
>>> So
>>> I think we can close this if we all agree on this thread.
>>>
>>> But one lingering doubt I have is, should we expect the SNP exits to be like we
>>> expect? If there is going to be some SNP userspace exit already we can share,
>>> changing to MMIO may be worse. And given that it is mostly GPA based
>>> already
>>> there is not much left to tweak. But I wonder if we could get some idea from
>>> the
>>> SNP folks what they expect.
>>>
>>> What do you all think?
>>
>> [1] says SNP defines two exit reasons in current implementation:
>>
>> "
>> 1) TDI operation: the host executes on the guest behalf:
>> - TDI bind/unbind to/from the SNP VM in the PSP;
>> - TDI start/stop which translates to TDISP interface start/stop.
>>
>> 2) TIO guest request for an encrypted communication channel between
>> the SNP VM and the PSP, it follows the existing Extended Guest Request
>> pattern to read device evidence:
>> - get TDI status;
>> - validate MMIO ranges (a variant of the PVALIDATE instruction for
>>    MMIO RMPs);
>> - configure sDTE (a secure IOMMU descriptor).
>> "
>>
>> I'm not sure why the two have to been separated. 1) has exact same match
>> to TDX as it's all about the tdisp state machine. some of 2) e.g. get TDI status
>> is general too.
>>
>> Not sure whether any specific trick in 2) prevents it from sharing with TDX
>> (plus some vendor extended ops)
>>
>> [1] https://lore.kernel.org/all/20260916115159.1938195-15-aik@amd.com/
> 
> Previously there are already SVM_VMGEXIT_GUEST_REQUEST &
> SVM_VMGEXIT_EXT_GUEST_REQUEST, but most of the commands of these kinds
> are directly passed to firmware driver, no generic GUEST_REQUEST KVM
> exit ABI.

I am pretty sure SVM_VMGEXIT_EXT_GUEST_REQUEST will end up exiting to QEMU too to handle the certificates/etc.

> Only the tsm report request (SNP_MSG_REPORT_REQ) has a dedicated exit
> ABI:
> 
>    /* KVM_EXIT_SNP_REQ_CERTS */
>    struct kvm_exit_snp_req_certs {
> 	__u64 gpa;
> 	__u64 npages;
> 	__u64 ret;
>    };
> 
> [2] shows SNP TIO is trying to add a new ABI to shuttle vmgexit to
> userspace. Note this is not on recent public mail list yet, may not be
> the finally intent.

but it is.

> TIO_OP_BIND/UNBIND/RUN/STOP implements the TDISP state transition,

These are handled by the HV (which will go to the PSP to execute them).

> TIO_REQ_XXX_/CERTS/MEAS/REPORT implements the evidence collection.
> These are the common needs for Trusted I/O.

These are supposed to go straight to the PSP. The evidence things are attached on the return path to mimic the existing behavior of SVM_VMGEXIT_EXT_GUEST_REQUEST. I could move the evidence to the TIO_OP_BIND but TDI_INFO (the one with all the digests) is a TIO Guest Request and I want to keep the digests and the evidence together.


> TDISP state transition ABIs have no shared data pages to exchange.
> Evidence collection has data pages.

Right. What you see now is the result of evolution :) At the beginning there was no tio_op and bind/unbind/start/stop were implicitly attached to the guest requests which did not work well.

> I think if we want a unified passthrough mechanism same as MMIO, we
> should not have so many exit reasons/op_code/types/flags. We should
> embed all these bifurcations in data pages.

Data pages are for the evidence only, I may just add another exit code just for that.

How many exits do you want here? Happy to move towards generalization. Thanks,

> 
> 
> struct kvm_user_vmgexit {
> #define KVM_USER_VMGEXIT_TIO_REQ	4
> #define KVM_USER_VMGEXIT_TIO_OP	5
> 	__u32 type; /* KVM_USER_VMGEXIT_* type */
> 	union {
> 		struct {
> 			__u32 guest_rid;	/* in */
> 			__u16 ret;		/* out */
> #define KVM_USER_VMGEXIT_TIO_REQ_FLAG_PARAM_STATE	BIT(0)
> #define KVM_USER_VMGEXIT_TIO_REQ_FLAG_PARAM_CERTS	BIT(1)
> #define KVM_USER_VMGEXIT_TIO_REQ_FLAG_PARAM_MEAS	BIT(2)
> #define KVM_USER_VMGEXIT_TIO_REQ_FLAG_PARAM_REPORT	BIT(3)
> #define KVM_USER_VMGEXIT_TIO_REQ_FLAG_MMIO_VALIDATE	BIT(4)
> #define KVM_USER_VMGEXIT_TIO_REQ_FLAG_MMIO_CONFIG	BIT(5)
> #define KVM_USER_VMGEXIT_TIO_REQ_FLAG_SDTE_VALIDATE	BIT(6)
> 			__u8  flags;		/* in */
> 			__u8  tdi_status;	/* out */
> 			__u64 data_gpa;		/* in */
> 			__u64 data_npages;	/* in/out */
> 			__u64 req_spa;		/* in */
> 			__u64 rsp_spa;		/* in */
> 			__u64 gpa;		/* MMIO or vTOM */
> 			__s32 fw_err;		/* out */
> 		} tio_req;
> 
> #define KVM_USER_SVM_VMGEXIT_SEV_TIO_OP_BIND	0
> #define KVM_USER_SVM_VMGEXIT_SEV_TIO_OP_UNBIND	1
> #define KVM_USER_SVM_VMGEXIT_SEV_TIO_OP_RUN	2
> #define KVM_USER_SVM_VMGEXIT_SEV_TIO_OP_STOP	3
> 		struct {
> 			__u32 guest_rid;	/* in */
> 			__u8 op;		/* in: SEV_TIO_OP_ */
> 			__u8 reserved[3];
> 			__s32 fw_err;		/* out */
> 			__s32 reserved2;
> 			__u64 fw_tdi_id;	/* out */
> 		} tio_op;
> 	};
> } __packed;
> 
> [2] https://github.com/AMDESE/linux-kvm/commit/07fb82367304fdfa438171aa18fc33bcc1d04d1b
> 

-- 
Alexey

