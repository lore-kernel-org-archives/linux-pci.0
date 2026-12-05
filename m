Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796458621;
	b=p0P51OHM/qzF54lai2z1yGGKC4/DGmEq9nLsMtvdaFBL5E1NOcx3UEmRrUcQ9Td/zJoI
	 Yon8oE064mDIJN2RaRh13Fs0b6AL6HUMgX/jK8b/N0CAhlZ3WvbJBgIQ3/eJmeUbko4nZ
	 4DeHv2gRdP+7bgaxJDesiGEprm8w9xXsAzfluPZwT4DU7I3+oKBiorE2WW6reebM6vCSJ
	 Cxmms64agEYZjH/gGCN4X+VdMoVE8/6MjXIeDfDZTTYMHfhB9y4fA3v80g28NcFv33Ivk
	 TZ73dQV+N2q3Ytcb+3eAFfFDZsDWDzc+FJK0x0hUtv8JJ7UT5DGgT4MRf4O4AJIG7jg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458621;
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
	bh=ZFcKWawEa7Gtz7UGlIopChL81kFYlNZZtotP+WdDhiY=;
	b=3+v/9PcXq97eStKcDtegnyBeinA5qrqypb37rpk7Hved6Lf2llU3uj/SARHAWmWAno+2
	 7pyCTLrbT09koOxKod8lV+of2tXmMifOn9+To+Hp+xmts8eDK4SXqj58aE5nyfzDylNkK
	 iRlwsQAKttLbA+ss//+50uLdA0sK8MMH6uIHRf1ZDrW346rtZoekp1rfMTm4pDrfN+RML
	 O8Z+LAaUunNKWGlO6X6LoHdqFoNABjJoPBI1XANw1bz3cr+Nh/1M9mRJcejEG2fC5zfQL
	 Y4XNoG/qqZ68hZEU7iTsUsvfuYVcp5M/SSnQdTB6vYDvrO3cz/3z/fCuELaHzjIz8fQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uHwS7aAk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.41
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012041.outbound.protection.outlook.com [40.107.209.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C8EB606A322;
	Sat,  5 Dec 2026 08:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C8EB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uHwS7aAk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eXztKziEPJ6tGfaZ8CcCoNN9WvXrFU3ZJ498w/6otLe97A9/9tfvOgq+8pn23AKI7QehFUBm1kNfBU7gIsEiS7BqlU6X4pacztjb9fu+FVnBREaqdpvYN1fGMfqwiiCWuPUaNMAcBOrdtIbu+AoQTEb/9p5H2DMY4hL+Iyr1hZdvfIFnZPgB4MGgPZ+31HEUJhCR12Hq5d/2JnAOLllFWwPeuWS+HWl530wiiZukG53+7xTNOz0D1FPgRP7jF4KJ95a49xAXax5pdJnP3rtaGdfESomZINqc7Ei53TvpJeX3UozqMaQnX/S5ISPputnltVgxIVqneDtBC/KVdMDtFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZFcKWawEa7Gtz7UGlIopChL81kFYlNZZtotP+WdDhiY=;
 b=F9yTghtq1dJSnsDsNYSiNgB+gXJ4MFO+hCdvuB98CBCuB9xu5iEYAgE6zwqQEN0CMSaDyn/1fhDsiVDVlUWM8zxdoXrB+lePd9seW2B0Q603NWZb+dtWG6TNgOdJ4TyR2hTAqYewOPvWImzj6bb4/BHktuFcqit4MATKC0APbYWLuNiok2w8XOwNIWFBmE4ocPdBdfD6Yb5oG1/n/u3wqJvCnQYbhWMrb6/42GJkS/0fUwl/gTdX/gmO3fyqdur7rjVEbp5JKsyC67dqpeJHYk+Wl0GD9Np7AbwgVfKTg30TTZN6CYiNIYxq2ekSWtQRzRLfZTB5u58lIWtkxXbqPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZFcKWawEa7Gtz7UGlIopChL81kFYlNZZtotP+WdDhiY=;
 b=uHwS7aAkMUuS4lb0x7/K2aEO45cw7JOTda8ZUDWEmkfukD6OOm4Ty4F4Hr1XlJUrPgXyACnxIVPS7HgqcyvclElZk1jkkj/9Cv9hQVIkB6A4CTbukhl9UO5T8Ya5XAIQ0tJnP7BnkRsqTdG5vGc4bLJJgxhpEien6G0ZKIjsWaUqPHZz42aB1Uem7yTlThpTOWy7jpFATnaMKBZ7FI9Qbbl1NO4I4vkZ65JP01rSuuoe4ZnbH788wAK2h+gSq3Giat6pEjoS8QR9ys3Jpt8VmClmlCsbHtT2oMNUB2u/mPkx9K7RNPg+l9e0QbkV4G+/Xr2875RR4odIBcfrY+hNUg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LY0PR12MB727857.namprd12.prod.outlook.com
 (2603:10b6:408:3ba::5) by SJ0PR12MB6782.namprd12.prod.outlook.com
 (2603:10b6:a03:44d::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 08:16:57 +0000
Received: from LY0PR12MB727857.namprd12.prod.outlook.com
 ([fe80::843e:82cd:41ca:f522]) by LY0PR12MB727857.namprd12.prod.outlook.com
 ([fe80::843e:82cd:41ca:f522%5]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 08:16:57 +0000
Message-ID: <b7f5c7f0-e81b-4606-bf80-b821553d1106@nvidia.com>
Date: Sat, 5 Dec 2026 00:16:53 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v17 11/19] PCI/CXL: Cache endpoint HDM state during PCI
 enumeration
To: Li Ming <ming.li@zohomail.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Bjorn Helgaas <bhelgaas@google.com>, Dave Jiang <dave.jiang@intel.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Ira Weiny <iweiny@kernel.org>,
 Jonathan Cameron <jic23@kernel.org>, Vishal Verma
 <vishal.l.verma@intel.com>, linux-cxl@vger.kernel.org,
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: Joshua Machauer <machaujo@amazon.de>,
 Alex Williamson <alex.williamson@redhat.com>, vsethi@nvidia.com,
 alwilliamson@nvidia.com,
 Sai Yashwanth Reddy Kancherla <skancherla@nvidia.com>,
 Vishal Aslot <vaslot@nvidia.com>, Manish Honap <mhonap@nvidia.com>,
 Jiandi An <jan@nvidia.com>, Richard Cheng <icheng@nvidia.com>,
 linux-tegra@vger.kernel.org
References: <20261105185917.2667656-1-smadhavan@nvidia.com>
 <20261105185917.2667656-12-smadhavan@nvidia.com>
 <e8084759-ce40-4a74-b47f-cf62080be7d5@zohomail.com>
 <a2226978-8200-41f9-9763-7916b946899b@zohomail.com>
Content-Language: en-US
From: Srirangan Madhavan <smadhavan@nvidia.com>
In-Reply-To: <a2226978-8200-41f9-9763-7916b946899b@zohomail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ2P221CA0004.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:a03:5db::14) To LY0PR12MB727857.namprd12.prod.outlook.com
 (2603:10b6:408:3ba::5)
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
X-MS-TrafficTypeDiagnostic: LY0PR12MB727857:EE_|SJ0PR12MB6782:EE_
X-MS-Office365-Filtering-Correlation-Id: a03a43d9-53f6-4cdf-00d6-08df52a820f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|22082099003|18002099003|921020|10067099003|56012099006|261102123227099003|261026121527099003|261022075727099003|261021121427099003|261009223027099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	00aCB2l2D+HEWQh+jPCtZayA7+w2Hp+/3dRcEe52pBLC5qZBXfkaQtq9eTkkfyMESvw1q2E1+VKqL5s36NKQm2T4qj79ePkeUkhsCocVPsywuESXZ6M3HVrR1KkZncfyKOyhebTLogJyYkNjDq4mv1LP5Nf6J6WRX9CtRSqjdZyUd6qcvywyb9ja7H6s1m8njhZEwTfwDs9ZXrTYHIpU3hDgxlEp/mqJ7cpd3f6wsVM+5ITTfRDO6lCKfRFnE3GZg6DRa5D/iZKIZ0LLmtAzo1lOL+3S4F/v+k/40ttT+9ZDr5IA5UAHIFy65jZlNR1goH38EduT/4/GOy67mpoca0l24g5y5D0A53ruZex/9JRjDpNXD0+FQ079RgnJXbNvi3FcIIWggO6dWlVzuFDH4//m+FhQB3ZM1/+QNLkkLdFnkBpYZrBDCSmz4gHcRh3zcyVLH/zPdy5dO49B+HsU/HbPY2KipH6v6a5XXGYg9ElKIEskekcqKGa0hZHjh4lNXiyTW0LmbfB73pupsn6H8dH5Wbqe0ubhPPXxiz2z3WaGuWHsPmpTOAZLoPWW+BTAxbp8t+QbaG+55QTJnly6/Y1tmVGhu6rjvjD53b6FOWwES1htXj0xOSQ4KfkubYE4fH4h2v0vryLUg6xk448pDAVw4z+fmB/rR28u/kMVkXlk8BCnNZd6puhdZHpe6yXd6TLnN0+KJzASnFdRBy2AXQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LY0PR12MB727857.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261022075727099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MXMzQ0Y3WU9GUHhxbVdCSmtGOWp2RHNsSmNPc3dqQU1lNHBVNE9GQVl0bjdy?=
 =?utf-8?B?Ykw1K1ZieWMwcmZKTytMMkFkQkIvdjRQTmJyRjJLcGQrblQwSy9KNCttNkFu?=
 =?utf-8?B?OGVNbmtpdG9SZ1B1MW5kRnhhUzJsRElzck03OWRnTEp5OGdHYVVwbTNJTzFq?=
 =?utf-8?B?RkF5NDQ1b2tBS1lncGFwaHJadFBkbjBvS2JUejNSamRUQzlRNnJaUjlJVkZE?=
 =?utf-8?B?UjB1OTV5M09oMEJXWnkzVnhGaTVrSlAvL3JXSzBNa1pPampJWUhjR0wyOVg1?=
 =?utf-8?B?NVJHVjFrbm4rcVJxQ1dEUURkZ1JWRWIyTW9kTmRBRWI0cVJNMjRrU3dBR1lw?=
 =?utf-8?B?eEJmeHZRcHgrYWlIZWt3Qzg4NStqU1lBSjR4TGtzNFZlaXVzOFRyclV2eXRq?=
 =?utf-8?B?ek1nVkJjNjNHR1dqeVlNMDA3bGhqTlMyUHlpMmdoL25iVHJUTTM1cy96MWlk?=
 =?utf-8?B?T0dRMkxHS0hvOWk1dEZXSWxWQ2ZtUkpRZHNKN2tXOHlkeXJMOXZIc0Q1QmRr?=
 =?utf-8?B?K3VEcTlOTE1vbmtwRW9XbXM1TU5XOUZRQUlETksrNm9lL055VFFWSmlLYlFn?=
 =?utf-8?B?UXAvYVdXSlJOVnloOU1TYnBKQUpUZi9Gams2TEhwRndjSmhLYVRVbjdqUW0z?=
 =?utf-8?B?OGludkt2Qjc1c1NlVURidzU4QkxHYjhOYy9pUDhmUG9kNUF0eXpRME91L0Fa?=
 =?utf-8?B?ZkQ5N1BCV2tYSU1UVzg3SVM0M1ByNUs3V3lLaHR3ZS9qMGVsU2YrN1ZYUGxx?=
 =?utf-8?B?VU5qTjQxdFFZOFZyL3dyV0VGR3lzb0VjTEhGQko3SXF5OUNUTnE0R25KK2Fl?=
 =?utf-8?B?dUFVNC85OWVTd3cwRGVnc1lKWUM4K3pUM1drR1RnVUFGbzQ0SlM4aXM5UmM1?=
 =?utf-8?B?VVA0K1N5MStoZkFaMXVUbUkwSDBDL1ZvNTE2YkV6Y3JleEFWUnFpSmZDR3Vz?=
 =?utf-8?B?TkREZ2JlUmk4bFY3STU4ZytGK244by9MS0d4QjlXYktXSWNaRVQ1Z3l0M0Rh?=
 =?utf-8?B?cC9idGcwRWQwZkhOZU9mczBtellyQmdzVTBHbVUxeEhpRkhEZzRHcXRwaDU0?=
 =?utf-8?B?NSs1eHZBRnRtZWM1N3lRTmhHa2F6eUlOcEpzcVhkL0lxS2VZWFZDMkIvTlBp?=
 =?utf-8?B?UnFmYldlSE1wTEtnRXF6eHZTaG5pTXZOTEFQV1d3WHEzQXl3UDlCd0o1cTgz?=
 =?utf-8?B?MDNBOWhHMTYxditKNzk2eHJEd25vVllnWGpCKzY3MUVNaVl6REFxV2dCd1Nx?=
 =?utf-8?B?RXU3TFFSZGloYTc4R3Rtay9zVDJid2RhYkdwY0UybitNcmthd2U2UEdFbGhG?=
 =?utf-8?B?bHFxS3lsc0ZCQU9tWkp6amFYaWVxSFk1RkxVR080Nm5NL1RGQWpjUWJYeHZW?=
 =?utf-8?B?V01CSllQUS9CbE1kc3BTcC9SZzIzd2xFaWVLdXV5ZTBoYTNnRGdteGUwSVh3?=
 =?utf-8?B?dS9reXdXL3Awa1gyQ1hrd3Q3WFBoajRDUW9CbmVOYkVVYU1SVy81eXZZdGx5?=
 =?utf-8?B?RUsvRkdyb01mb3J6d3RIaHB5VkFhSGVBdFphcHNXdnFqZlVkYTFjMUxzUG5s?=
 =?utf-8?B?eVgwMEpBZjdPTXdxemcxSENmRmhzNjNYVHcrVzRnQ0ZFODRMSUNYZUFGUjV2?=
 =?utf-8?B?ZUk1WUlSdW5jdTZSRHBzdGdWWjlTMzMwMWxmTmYzYzFXcXJqb1diZjZhUkov?=
 =?utf-8?B?anViODh6eGhxUnpCMmpQaUZsTm1JY1VoKzZEWVJjRmNqeWpnTXdZU2ZMdkhy?=
 =?utf-8?B?T05TODdhc1JyNDkyV3EyeWRSUlNkVjQ0OG9XaGVpSHMrS0dlRkZMZlBLcUMz?=
 =?utf-8?B?SXFWS2lkOFczbkVuczk4SkZnNmVvT2theW1XMFRjVEg3MVBsSkNrZ05sbnMy?=
 =?utf-8?B?S3pzdjdVMDdobVF6NnJhZGFHa01vSmhJUXBFcmU4T1lHVmZ2LzBCbFZWQ3g0?=
 =?utf-8?B?MGNOcWNhTWRTbkFHakJmQ2NxM0dORHhwM2JMakZNbDd2blVYcy8rcmtPZUw2?=
 =?utf-8?B?SjhwWGtjbFgyRzNLZEloTXRzdDZYZEc3VEZwODJCL0QzdVBzb2xJbWthYy8w?=
 =?utf-8?B?c29QeWpUUUg5S1pKKzNWc1NMMWZiY2x2WDc1SDN1MUVINkQyVHZiMXRLUFR6?=
 =?utf-8?B?LzJUZ3JFcnJYMDB5a2gvdEN3NkY1bzB2Nkx2WTZZRGt0NlBaejI4ZW94OXcy?=
 =?utf-8?B?SlpFTHlQWHMzWWRlOW90SnZhdzRabzA2VkVJWGVFaXBXelIzYTZwZzByNkww?=
 =?utf-8?B?eEsrazZwQkgrN0NvcXE5dFhCUWNtZ2I3cCs1alhWSHFOQzlSRGwySVdjaFky?=
 =?utf-8?B?ZVFsR1F2SUM5UlppanN0N2htZHNtaXlWR0xudXFQbVZoMDRuall3UT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a03a43d9-53f6-4cdf-00d6-08df52a820f1
X-MS-Exchange-CrossTenant-AuthSource: LY0PR12MB727857.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 08:16:57.2021
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SFWqv6QPLAbQFYFEf3vI0pXkZQtdUqNJPSjN2XPlYUnrkNPW+B2KVz7kmN6s7U5U7YNf4gosY/FSlUBPKQY9Xw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6782

On 11/10/26 7:54 PM, Li Ming wrote:
>> Is this lock needed? “pdev->hdm->dvsec_ctrl” could be modified
>> concurrently? Seems like it is called during the endpoint port probing.
> 
> I realize that we may need this lock while I was reviewing patch #13.
> The CXL reset operation could be triggered during the endpoint port probing.
> 
> Would you mind moving the code of holding cxl_rwsem.dpa to patch #13? I
> think this could make it easier to review.

Done in v18. Patch 11 no longer takes cxl_rwsem.dpa; the locking
comes in with the reset readers in patch 13. Patch 11 also frees the
cache directly on release and uses your simplified
__cxl_pci_hdm_read_info().

https://lore.kernel.org/linux-cxl/20261205041453.3946529-1-smadhavan@nvidia.com/

-- 
Regards,
Srirangan
