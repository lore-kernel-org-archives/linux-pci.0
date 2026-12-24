Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798074860;
	b=nNJ/lW8ieEOncJbIbxztNoDSvwfTqc2lPu9saYbwthUSc+Y1Gn1osspGgc7n0gSYTZTF
	 dXQl40WjgZTeuvrcTd71ULZMv5fWjuuKeq5Sy5AiPyCVk5F3gyPf3mqFRWiL35tySxBYh
	 vE/MQymsKlrUrhzG4kZSpRek6W2NnGFU8VDo2tJPt8B/0OamdgF9JIeuCiEGf9UxxWQ1B
	 60eGEUDg/aO0QClvni6Nsi2FHR3boQZH4KfsH60Y+sRvpukCMHBuzudV8d2B68OFym76k
	 VgQAKgTwtjJ5w8Zm7+EWBCUuGi3OvbryzShkkJTOonuOknUrRZMAEPofTdkv5nuWkQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074860;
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
	bh=eFrZHigiI8Ok4VDe2bZSxzP9JsS8fgu7k73a7Mvns6M=;
	b=bjif5dbdUxQvDQVcR7dYf0od2QNY7cXyCabCHLvtZZYzIbuyrPscC7Om1BlIb0GIJ4oT
	 VX5yAeINu3KPQ9SWpxt0D9jnq9QN1BNfO8bFVj9VcHFtdTktHAdly3P6tsgSknWMhcpMh
	 s4vL7//km74F3kQhv0qmhChLo4L9hgtO1gIC+Sm20MCbpo706IKNIlLT0DiMyjEvGwC4M
	 gW+sI15w+jjOAYP/dNtTDdeZEsfoJZeenNOSc2aHoMGoAliPeNEUpwX4GmEJUDFhjIFVR
	 IZhuLI+xe7VU/qYn20n4VR5N4qa3cGVbFxSmSo+kWsXkYngjLbB0BSWLwsjCUoJyLEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XRRlGdGD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.64
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013064.outbound.protection.outlook.com [40.93.201.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31449606A31A;
	Thu, 24 Dec 2026 01:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31449606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XRRlGdGD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f1MLzcWGdRLb6pQ4aHk1QXcKrHfWlpHsfszjJVecCWkrfER45MdZxelLTIQ2WWmk5SbEr4kxtl6seV8GG3HxLnFZ/UYEXjTaWbTlp7KneTINo/9NeQjPlR1gb71Fxinuj4wofJPqqC8rktGGq2xkzurSUgRBPVLxO48tJPx9DArmdsligiWfAmRcss5d9BPIJ07NDqYvBErMP8s93JXqzBbyUF2V10Fp8ZL/eZecnMBSwDUPcAyMUYr7gp7olymfMqROgWYU8ZOV48ck4el8tRwwSPe9QouAsW5uzfKb3ei8lDF90UCpN5B4OKkduM5V17teJKzf5T6gY1a1oIDO8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eFrZHigiI8Ok4VDe2bZSxzP9JsS8fgu7k73a7Mvns6M=;
 b=ODSJTng0vVjoH7zs+++w9B0J0MHNK7UW3pU6j7NZGWPtnHcWxAT4cXOL7zu0SvStDtyPf6z5rCHgJwYaQWbIgaDkPTPt99pM9xVAslem7mNwoDdLse5VIZgkytZRPkWnJPCoK/npXoT5LODbYMDvbFl9l/SBFvwg9YMNA6+9TSsgYLB9NhgZnelXtXxqAtDjGBfom7vt0lJGSTh8W8p9WSzWOwSc3sQ2k0R3O46u+S173YjNUYrvHcSf2fUowA21gOWyrS7k7G3GhIKGkRxD9XXnh8ginG9NjZghc2xDgLpGQDckHJOq3hgmTX+5Vvsnh6bOxKnvHpVaCHAvdAw2lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eFrZHigiI8Ok4VDe2bZSxzP9JsS8fgu7k73a7Mvns6M=;
 b=XRRlGdGDSdgGXTY+dWImzImRDPcf4Xi17FaZAujzakfRgh/kHwpaUP3/kYD5zxYX64OTCQt7vRTm4+Jk2WZogOGjJDgRitJCm8JYw+Cw6yHAUz1qn0mVqa6SWMxLGKGkwVu/oTmpIelo+/IBxwpO972qVNT6M9LS7myCBhBrTA8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by DS7PR12MB5789.namprd12.prod.outlook.com
 (2603:10b6:8:74::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Thu, 24 Dec
 2026 01:14:14 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 01:14:14 +0000
Message-ID: <5f8b8b81-92d5-49c9-bb4d-6f782ef075fc@amd.com>
Date: Thu, 24 Dec 2026 12:14:04 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC] CoCo: Use MMIO-based protocols (instead of vmcalls) for
 guest-host talk
To: "Tian, Kevin" <kevin.tian@intel.com>,
 "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
 "linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
 "yilun.xu@linux.intel.com" <yilun.xu@linux.intel.com>
Cc: "Li, Xiaoyao" <xiaoyao.li@intel.com>, "Yao, Jiewen"
 <jiewen.yao@intel.com>, "Reshetova, Elena" <elena.reshetova@intel.com>,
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
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <CO1PR11MB4835CF246F3958A6B5AE7A1E8C532@CO1PR11MB4835.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY6PR01CA0110.ausprd01.prod.outlook.com
 (2603:10c6:10:1b8::15) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|DS7PR12MB5789:EE_
X-MS-Office365-Filtering-Correlation-Id: 91be60b2-d83c-4024-9fe1-08df615b3977
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|7416014|6133799003|18002099003|22082099003|10067099003|3023799007|261021121427099003|261021123027099003|261021135927099003|261028144727099003|261102123227099003|261026121527099003|261022105027099003|261026140227099003|261022075727099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	kioPZU/Dx2JMeA6j9MVri1UcI0D24i0heYw2hmJBAWQ3lmm/h9U/RyvbUet1e3ozBmKrWxt6keoE6UepdOQZgUQnGAqLbzhB8SYc6I23rsE38dm34CCyGavHz/lLksbNAlcHMV584VQOOiCAkPGLR6NeXMzu/EbXAQEZ2rX9oZxMhf/0NQ5VCgW1PzNIeOBpnRIKDHT2OIYmLoMccZsuDv8QYXjb1ho0MX2le+zaog90ELpmGfBicFN8kRpJaiCWl1ahSoRdhj0GogQXDMALgm7hVY9oJVwkC4fIfMwnnAs0rcNzWvSj8Xy4kTIVLAzj66phj522sxd5XTj9JqZM9jqBXUTj/+irOQePt8k8IORLcKVQ4GCu6LdRGmjJ88kFgkaK1MrYWHByQ7gscgdFzDMxrCvQZJMi8/o2u1t9kJ1Ghnje1VYQZ93w+YicMtty4PjcAMKmdqTjXhtxedQLh6WuKhikArBa8CM+IMbRkv6ZQHz35FTKOPAA/KC/dQzlaLbfQNLj1PXgC+ZgPmwER7qMt9NDqqf6NaOCrDtcZb6iyFCAmibGuRcY0samlwhP4sZYkVvcEPv/0rabhFEHjwdV73B3DFZ+tzmyg/A3DYMWEWZHpLwWrgQx8yYelb1e
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(7416014)(6133799003)(18002099003)(22082099003)(10067099003)(3023799007)(261021121427099003)(261021123027099003)(261021135927099003)(261028144727099003)(261102123227099003)(261026121527099003)(261022105027099003)(261026140227099003)(261022075727099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TVU1SXNIM0VGVGhxV0hzaWkrTWVsdjZTZEpLSXZtc2FaKzZKN2FlcWJ5T09x?=
 =?utf-8?B?R3hxemdoODN5dHVuaWFTdWwzcGdVTTMzNEU2eWp6UlRtcWl4ZHNudWc5dDBn?=
 =?utf-8?B?Sk8yb1pPVUhJTUVSdkpTR2YvYkhyOVcxK1F5Y3lDZ3MrcmNYQ3RkdlFHQkpJ?=
 =?utf-8?B?Z09IUU5wNWVUdVVZSml1ekVDY3pHTlBnV3V5MmhaejRwejBqZ21DU0w0YzMz?=
 =?utf-8?B?VXhrRHFrbWlWYkE4QzQydDdicHRLTndTRVN3VzBPNTUxKzJlbzNqblliTGhs?=
 =?utf-8?B?RjVOUlZSQjBZVStNT3YwOWpGMGlFRVhlbGI5MWNTMUZkNmlBMFlOb1g5QTNl?=
 =?utf-8?B?WDFmZlZTbnphb0dkTmdVNzZnNmJjKzZyOEhIOEJlVU5TVmNtQ0RodllpY3pw?=
 =?utf-8?B?S0V6NGZ3K3Z5cTdlT05vcDArQVJwZzZ6a3dxUVovOGhTNW1EcXVHdkc4M2pZ?=
 =?utf-8?B?VkVsdXBTanY1V2FodjBUNkhxRFg0dEEvaGN5UTE3Q002U3NSN3NuVnhWcC8r?=
 =?utf-8?B?WEVKS1dSbmxQVjk5VTVYMnQxVTZSOXpaTXJtNkw1UUU2UmN6UXhqVXlwckJv?=
 =?utf-8?B?NkFzRmZDYXg3S0FjajZlN1dZZVA0V1hTTzhBNllCbnB0TDhOU1EweW9NSGdO?=
 =?utf-8?B?aFNSUFpTbzN3aG5BZG5jYitrU083MXhkR1p3dkFsUlk3cHJlLzZ1NW1TNElx?=
 =?utf-8?B?VnZYYzhIMldyMmxnL2hKbm1iVFlPZ29rRnJLU2R4RVlaWEdzR0E5dzVIdVpS?=
 =?utf-8?B?SWdzYlNkWWJIcCtuM1dZbUFic0NPaXpZeU1MT1o1SFRFdU5YZ2tEcm0xWjkr?=
 =?utf-8?B?QWNJaStYTUFSOHVuTnR5ZER0Q21VWSszOTl1eWE5UWFBamdyZTJWR3hyL0ly?=
 =?utf-8?B?akUwN2QxZC9pZmZBNERCeVVDRkUyb2wrOVoxSXRTQ0R2UDlkeFV4RGxoSk5p?=
 =?utf-8?B?RjRFTEFCN0tndXY4ZDdiSXFkMXRsZzN6cWh0aGZLNkpBVTg1bGVmRndiVWpC?=
 =?utf-8?B?eTJjc3NMOTd2QWFya3VEc0h1SWY0MlYvMmpZQVk4ZFVGTVdyMTRHekN6UGwy?=
 =?utf-8?B?Mk56MS9tMDRvRVNXbFhmaHdEWVhUVnBVdTZjL0ZwWUYybzlBekxlb1YzVkxX?=
 =?utf-8?B?ZlF2M0lqY2h1OW92My92OU5lS1dkdHFMWHZGM0hkY1JodWI5WEJpdFFrZlFX?=
 =?utf-8?B?VDJXaGg1UE9DNHNKckMvTmhpTU5GMVFEZjRrR295TmlvTDFaS0hqN2pZejBK?=
 =?utf-8?B?c2lDWnBSSlR5bU0razQ0UEc1TWZ1ejBVWndFN2hZaVhvbmhEU1JNUkVFYWlJ?=
 =?utf-8?B?TXYzRVZUQS9EcHp3V014ZG4zeHZJUjVvODQ4UEFTb0RKL3B2czM1UnFoVHhj?=
 =?utf-8?B?UGp2MmE3dlErVDVoU0JpUHE0Q25nanYrdkx2eXhzckFLVXBsOEJFTDdEN3Uw?=
 =?utf-8?B?TTQxaHJVNS9GOEZJaHlCekk3VThSYVVZVDc1b2g2akNrSU0yeS8wQnZrTG9E?=
 =?utf-8?B?cXBpd01QYm1RQjJ5ckNXMUo0SUZzdCtud2ZuT3JlRklsYlJ5RTFMdllvZndl?=
 =?utf-8?B?Q2I2TlhhUkcxb0FKQXBoeGZyVnhkSWlORG44OUtjRjRWN2gyb040U2h5VG9x?=
 =?utf-8?B?OXY0dHVtYVgzd3cxQXJUR01zdDEvWCtQUXpxOUZyVWUramVyRFUvVlNNMUlm?=
 =?utf-8?B?Q05TQy9mUUxUcTc1eW1SbzNrR0tqUTVRYkk3Sno5NGtyTnYvdDI5UEpTT3NI?=
 =?utf-8?B?UkN2VkJGdVhGbVFEWlJRcmFZcHlRd0F1b2lXbGRneGIyaitYQ3FCYS9BdFNk?=
 =?utf-8?B?TUFmODFEZnZOL2hPSmlCdURuSjcwUU5HMTdOZURKNGt6TWJiZDI0RjNUdHZX?=
 =?utf-8?B?Szc5SFlLb0FJdE5MWlI2MDhCd29BYkZ5VjZ6WkE5NG4rekpWajlzR0lTdlZD?=
 =?utf-8?B?Y2ZLalhsUzBsRithT1ZDbDYvcTM2ZGFaWVNaUmRtRkxKbmJoNzJKNC8vWTNP?=
 =?utf-8?B?VWtNb1VlNTlLdWx6dGZNbXJvRzJlVU44NGtiQVZQTllDYldISmtUOUYrS2JB?=
 =?utf-8?B?Rm9mVmpuQnVjdktzVWppMGc3NVREeW1YNGhaam85a3RUUGcwZjh3SjlFQlhu?=
 =?utf-8?B?THJKV29TUEpJaXVkd3NuaWcyVUhia1RMU1BxZElqMHczdXR6bWUyeXhBS0la?=
 =?utf-8?B?QzJwODRGbUVnaVVuQlJVQzZnUmJISzNSUEVjZkg1UFl6aDQ1R01UQndHcTFE?=
 =?utf-8?B?QW5JRkVCSmZHL2lRQ2FQMnVmb1RBekdFd1NHcndLeENMSEpiU3dJU3hzdGFu?=
 =?utf-8?Q?5FYgMu6pNcTPGyuV0u?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 91be60b2-d83c-4024-9fe1-08df615b3977
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 01:14:14.4961
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aWwElp2I0sU0qyJwh5kREl98xROceeAePtZyDjc0DVecupxURF00ciyQNKoftkNHX766S5OFlPZaYoiw5s0+zQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5789

On 11/12/26 13:33, Tian, Kevin wrote:
>> From: Edgecombe, Rick P <rick.p.edgecombe@intel.com>
>> Sent: Thursday, December 10, 2026 1:46 AM
>>
>> On Fri, 2026-12-04 at 15:32 +0800, Xu Yilun wrote:
>>> Hi all,
>>>
>>> This is to discuss the use of MMIO-based protocols for generic guest-host
>>> communication, e.g., getting a TSM report, delivering TDISP requests...
>>>
>>> Note this is not formal proposals that have been agreed internally, just
>>> to start the conversation and gather feedback.
>>
>> We briefly discussed this thread at PUCK. I suggested that we investigated
>> this
>> and I was surprised but didn't see an advantage. Sean said he was "resigned".
>> So
>> I think we can close this if we all agree on this thread.
>>
>> But one lingering doubt I have is, should we expect the SNP exits to be like we
>> expect? If there is going to be some SNP userspace exit already we can share,
>> changing to MMIO may be worse. And given that it is mostly GPA based
>> already
>> there is not much left to tweak. But I wonder if we could get some idea from
>> the
>> SNP folks what they expect.
>>
>> What do you all think?
> 
> [1] says SNP defines two exit reasons in current implementation:
> 
> "
> 1) TDI operation: the host executes on the guest behalf:
> - TDI bind/unbind to/from the SNP VM in the PSP;
> - TDI start/stop which translates to TDISP interface start/stop.
> 
> 2) TIO guest request for an encrypted communication channel between
> the SNP VM and the PSP, it follows the existing Extended Guest Request
> pattern to read device evidence:
> - get TDI status;
> - validate MMIO ranges (a variant of the PVALIDATE instruction for
>    MMIO RMPs);
> - configure sDTE (a secure IOMMU descriptor).
> "
> 
> I'm not sure why the two have to been separated. 1) has exact same match
> to TDX as it's all about the tdisp state machine. some of 2) e.g. get TDI status
> is general too.

(just found it)

The separation is such that the HV has to do 1) properly in order to make 2) work at all.
And we do not want to put too many things into 2) unless we really have to so it is bare minimum which leaves some freedom to other OSes GHCB implementations and helps keeping the PSP smaller.

What is the proposed alternative? All in 2)?

Thanks,


> Not sure whether any specific trick in 2) prevents it from sharing with TDX
> (plus some vendor extended ops)
> 
> [1] https://lore.kernel.org/all/20260916115159.1938195-15-aik@amd.com/

-- 
Alexey

