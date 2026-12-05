Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796458528;
	b=0QvtM9gpGt47ODmn1B9PE0if1WErwCkYsAsJgHO8ff25vjTpJtQBnJmtHNLvEvaHln5q
	 +/3/pCTMlVCYmK8SrZ6eTgpnJOWRMdIXhP++MCIxn7/8gKJtIXyt+sDVGVSwo/rUrebPe
	 aiTOMcHtByAsOKjcC2r12N7VMG3O/DZzN0IxyKu6M2VVnbjqDQahtebHubjgmpK4+4SfV
	 dUWbg60SzX4CgQHFQb++nKS2AizW6ZDRgWQZfpnqN6PGxm/tDXAFQJFI6DPMrOaTxVdRM
	 e+/NZPWQ+TBFeArFYFSQh9FOaysjl/Y3GFzE/qAD9d/9YvLCgmQ8HKBBJJNdGkN7HFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458528;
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
	bh=WPNNd4VrfNs7D3V+XE9luXkFKW9IWbR5nyctnFqlW5w=;
	b=YytL5vu7riDb0XrCF9lo1ViUAWDHbJdfBXNvsc/skIoBVgF84xDLE0Nc1yQ3HTLzqePX
	 Vf11El5cVoc5M8VSNpI8MG2+7ytlv9dQVbfC9VRhRPitN/IriJqC7qIREOCGVxeto/VTD
	 B4FALVOtiZSIZ9maZgITwRA88aumNi1fXRXr0yU5YI/+y54VNAN2VKbNA91URmlX6mYge
	 JC59ddOUevnHUXOgOZZTWYBXwBoCJTNRt+VfSCW4eB1TEa0HMpnd2DZQ5bHL3ELgrY/ui
	 GZ41GFkCkjbgEKMKo7cPQA03t2ANzQuMzfAjjQNkE5bnyCFX3o01V/AQZsEq5XahYyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Z9U8l5VL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.46
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011046.outbound.protection.outlook.com [40.93.194.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09970606A322;
	Sat,  5 Dec 2026 08:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09970606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Z9U8l5VL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tPw81fdAt93OKF1H5ELJvq2jFtS0VeG7zLbbTliPS6dzV3pd6zFUbZWIYQUuNAkZiPMDNihsWaIAi5RXuXUFKx5peOPuSfrOvgCs4ovT1q1maLF/qVE633nSIi6IPVmKKgqRRzD1EJO0n4Hb62Fc1euN9+bWzoK1t2lI+2Ehb/45hiQllp4sll10FyGOOX5wYayO08AdmaO/+mOnkUJmH1pVFU2KJStSM4KoqU47YZl+hZSKIqpaESeu2u29/RBlGem6YCEPXDMOPjjCQ85cDdKF9akua9JeTCsB8jyBYkF75UUjavk3bypda/LEIwN/mCh3nwn+AOwucsr5ZjGlPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WPNNd4VrfNs7D3V+XE9luXkFKW9IWbR5nyctnFqlW5w=;
 b=qJqQnD6439j24TFCKnDxvUKJkv/9eEreT5XK4s1cYFL2ndst3lREu/y2kfQFPzQIKsYfIKeNL0Hm1PKGkfxmeG0sI6N+5vurn9K9pl0jkVFuJ0gESLiQ+dM6kFt4C8VmerTw6JoKk98mKOOr4dHRTVdJ+4LALhAuFdx0HrMmzJtYZReOa43rxAW5gSVKciWku5Q4v49+AgFcMpqejRMCaU96aAdGoP+o0ttF3fjgBZejYdL5hDyOGwb+HhFzKVijfqavq/7O6t1EGG67zlbSjAg85g31oAanIItrd5WkNC6b9qB6JxOvcTy1Yhx34c35HHw+N5AiR5TPNhHBhtryBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WPNNd4VrfNs7D3V+XE9luXkFKW9IWbR5nyctnFqlW5w=;
 b=Z9U8l5VLuHp/ospy765nvE2KxK6vvN95MTOVl6DHwxyAmRKn4VcUp8xHxvrbqx4Qd7dA21UTdd+9WUOSykomYkvJ6i/D5/iMXlg6hchcgEWBdA1T4qJDHn6hLDTBqLNTfA1tVuZEuNkWm1ufiqdrLl/laqp4E1qlDkQ4GuGsKdy/krQXT/XqNQwSQyKVJOLx1A4eiMooVC9VuH2qXK1kNEMXkS4JXBY2cZButaiuM42CiA7j0m/KQx+bWUA1AjW0CJhm0X+tzD0xxb0/mT0T3Xqca86b0kQwTizcfwpuKpeiZrASXHDrPHS7IJXQLSsONTWh+kNZvdQ7Cy3bFA6d5A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LY0PR12MB727857.namprd12.prod.outlook.com
 (2603:10b6:408:3ba::5) by SJ0PR12MB6782.namprd12.prod.outlook.com
 (2603:10b6:a03:44d::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 08:15:21 +0000
Received: from LY0PR12MB727857.namprd12.prod.outlook.com
 ([fe80::843e:82cd:41ca:f522]) by LY0PR12MB727857.namprd12.prod.outlook.com
 ([fe80::843e:82cd:41ca:f522%5]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 08:15:21 +0000
Message-ID: <db71ce19-8f3c-4622-902e-d2a14ddbc1a9@nvidia.com>
Date: Sat, 5 Dec 2026 00:15:18 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v17 10/19] cxl: Build register block helpers into the
 kernel
To: Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Bjorn Helgaas <bhelgaas@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Ira Weiny <iweiny@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
 Vishal Verma <vishal.l.verma@intel.com>, linux-cxl@vger.kernel.org,
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: Li Ming <ming.li@zohomail.com>, Joshua Machauer <machaujo@amazon.de>,
 Alex Williamson <alex.williamson@redhat.com>, vsethi@nvidia.com,
 alwilliamson@nvidia.com,
 Sai Yashwanth Reddy Kancherla <skancherla@nvidia.com>,
 Vishal Aslot <vaslot@nvidia.com>, Manish Honap <mhonap@nvidia.com>,
 Jiandi An <jan@nvidia.com>, Richard Cheng <icheng@nvidia.com>,
 linux-tegra@vger.kernel.org
References: <20261105185917.2667656-1-smadhavan@nvidia.com>
 <20261105185917.2667656-11-smadhavan@nvidia.com>
 <8f06ddfa-1c8d-4421-a830-8429b9e5ee88@intel.com>
Content-Language: en-US
From: Srirangan Madhavan <smadhavan@nvidia.com>
In-Reply-To: <8f06ddfa-1c8d-4421-a830-8429b9e5ee88@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ2P221CA0009.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:a03:5db::13) To LY0PR12MB727857.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: c60f896b-b3cf-4d7d-5e4d-08df52a7e814
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|22082099003|18002099003|921020|10067099003|56012099006|261102130727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	LyygpgEPcuEX5MhuAcaxbVuaOD9voJ5wI8YRckKLoYrCr47LnTdL76IWaXkWWaDjzgLx736+4jIjobxD9pmMwNpQBrVMJue+r2HfJ2/jpUrBqRa5T4EyRUFvFgTlB+hS9vAmA0e2ulNNW50Y8j0eel3bChkq9Ro6bN4D4bQftYcz7DgjabfhFPL3O3P3tm3xyc0mBpiGYjWt5SmSDp8Ey7OwY98h8ZcV80nAvFk+uEvk0WHX5JW0lBYVu46/jq3fbs63trbvtGHTW827hVsXPj/rK9CKFxU6fQaCouAOGnhJbr8Ary/qHlan6XJoUcg/OEDXXFRN1ieVKZJULxoNInps2Oclq9j3uaRhqhaUZkfIVJ0hGd248f75ZCbxPhar0jnbomnEKBqsoEcxSvNevgcmXe94qvuisneMkaT1c7/Rj7Lxmia2l+cpVSSQLRt8rwDQMKpVut8kQ0uGd7ufxpQvNE1rUKE9SX6OG0sJqy0OyG8kZ4nKmsWVRqL1qipgN+2Xk3uS/+SWT2iSpjhrJRb1R70zQfq3x3RXCatb/mbWTL3j4PVV/3aUDsNDo0PvNu409e4jLTbPvEhQbNoZPkPzWZwTL84G8LNukmbIdimTP3c66MF2BqUwBuHIzQEor2Cr1iDpQRNJJp9nR0DhlXAYz3WaobusXsywDrP5iUHG51u5DsyDiP/NwpG2Cmx8cAPgFIJl/2mpZrOwCx3ZEw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LY0PR12MB727857.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261102130727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VFpvdnBueTFnNFdGTkhDSTVjN2Z2dWxKQjNnVEtQeU9GdkYwN1h4RWJqZFlB?=
 =?utf-8?B?MC9yK2FGOWNyRlB3QW5TaW9JWjJ6Y0k4RXVTaStEZVJyNnRFQnhOU0QyT0hU?=
 =?utf-8?B?Nk4vc2FRanRKcDNxcGltcGNyMFRSNlJxajhYNGxndjRlSEdkUTFZbmlBcGRr?=
 =?utf-8?B?Y210d2JnVEhkZjVQRmhZbHliNXJkMjE0S2hTMU9IZUg4YTJzRjdxMTgwMkpJ?=
 =?utf-8?B?dzcwL2M3dGxBK0szZEp2UC9aN2xxV1F3SHVYZGs3KzhkWGhYZHo4b2drLzFI?=
 =?utf-8?B?VGFwUEg0QXl3U1I0MlFIUEtNYk10NVV3dFFkaUNYK3RXcmx1ME4xNFRzRk1o?=
 =?utf-8?B?UmQ4eGpMMU8vRTl0OW9yQ01hZTk5ei9VN2JxaktwcWRFS1lrMDNjR2hhNDdP?=
 =?utf-8?B?dFhibVRvdmtyTWwyM0dJN3BibEVEL3FlSFBWYzVDRE9icG5FYldxOGVUUmRY?=
 =?utf-8?B?VzdueDNVT2RnaHB1R1J4bzdKVFdCOFl0YnloKzNpaVFiek1ON3F3S01XdHBj?=
 =?utf-8?B?dFNpVmVhSExBMUcxbGFLMmVIaEJkNDRrLzFINzdlRlVYbklPcWJOd2dkdGFK?=
 =?utf-8?B?YXVGeWRXR3Y5VkNMYi9wSERUemZnL3BsSk9OK3UrVEJ4WmhmU1NhN2pFQXBm?=
 =?utf-8?B?aWlzWVhVS1NkSWYwTzJ4UkxhUFlNUkhwa0NBQk1ZOGFVVnU5OFNxM3hPZUNG?=
 =?utf-8?B?VGYrVEZzY1g1d1o2WU1CZzlHdFBYaW40K3llazZwYXYwMHF4cnJwVXRENFVu?=
 =?utf-8?B?OFBUelMxSmpHQ3RLVjVGM1BaVkhSZmxqUDZhQnhQU3JkWTEwWGpyVVhxYWpu?=
 =?utf-8?B?Q3dJVCthZmJkbmQ1ek9BSm9KK3Q3djJGdkMvYUVhcWUzQWpQQmt6cFk5Z2c1?=
 =?utf-8?B?UVNBMStKamVqVTBsclM0ekV1bW9MdExNNjhRb2NCUTNTdjJUQkFNWWdxeEpM?=
 =?utf-8?B?Szg0OGJPOWRjWFo5WmR2ZW1CYWcwRUhIYUx6eHBrbldpYU1DM2NCelc0Q0Np?=
 =?utf-8?B?MlNmdURiVG5vOG9BWmNmRDE0eWl0SHhrV1pMWnhpejlrNlJBdjNFZkxaMzgr?=
 =?utf-8?B?YjBMclo5cUNWZDROczVldVI2emZrSThCSHpqZzNtaTQ0VE1TdlBBQmRUY3BF?=
 =?utf-8?B?bzhNSDhqNTNFU1NyanBXck1GQ3BDU1NiTDZjcGZST0RweGV1QXZOeGhBc3Ji?=
 =?utf-8?B?Slh4aytTUCtLNHg0eHpqamg1MDBCdXdyZFA0SHJHOFRMbzRLdU5GYTJydzFy?=
 =?utf-8?B?TEE4VkxHaWIwR3lsUjgrNFVYYy9ETE4xZVY3SlcxQUJQNGxzOWlOZG1HclVI?=
 =?utf-8?B?K0I0eDBiQWdhc2lXcFBTOXh3cWpOZERkUXlBaU00cW1rT2N2bS9XMWRPMFZ2?=
 =?utf-8?B?ZzBTYlR0bHJMNjdUY3EvaitubjBBdStWSEZyK1luMEl4SE5nKzhxc1ZXV2xy?=
 =?utf-8?B?VWpyQlcrUnA4VE01QTM0ZWZUQytuTG9lSDZiMldjdHA0QU50WjA0d05CTCtS?=
 =?utf-8?B?VStHOVNPcDdvaG5YbWFZN1FwOGVzbnprV3VTUW5kSE4zRmRJYmN0VUxsL3VB?=
 =?utf-8?B?WFBlcUdwVHlUdnVLNGZVRnJNd0QyOUhyM0VpMkdjcFpYOFlaK0gxYkNkWDFh?=
 =?utf-8?B?Q2xBUVFseUpxbW5BOWlwbkJyYndNbEFyUDFOeU1OYXZGTW92MlFWbXNueGNN?=
 =?utf-8?B?UGY0Y0FBWU9jajg5WU43Q2s3aDhGa05KeXZNNXNMaFNuSW1xS0hsUVVNckVR?=
 =?utf-8?B?c3JPVmRycE9tMkwwMHFnNlBhVzU4N1BYa2pPbW53cTl6ZGpEcy9MckZ6YnFj?=
 =?utf-8?B?MkZVL3FsVkh1cFhPbTdkVGFLNFV2eTMvd1hVQVVJZzJTZmV0RE93VEk2ZERj?=
 =?utf-8?B?NWxwOUxqTlNpbGZKajFxd01MMTBCdm9hK3JBeGhJMnBEQ3lpSDVlOXp5N2xU?=
 =?utf-8?B?eTJxcE9XUkUvUFpBSkFYTTBIdFRNOXlVRjlLSXI3Vklyd3NlWVdzNmZpN0lj?=
 =?utf-8?B?N1Rld0oxMTVPNkgvYm1KdkZlamxMUWN6YTV5bk9ycG9zT01FMnowampObUtz?=
 =?utf-8?B?bTRWYUdHYUpCZ2tCeFExNU9MRlRCV2VRdzNwVTMwVjk5SEVZWXBXSzdSM3RB?=
 =?utf-8?B?WkpMNmt4TVdEN0doaERHTmxEb0JGejhZT1hMTW9sdUxYMnYrN09wbTdzNjdV?=
 =?utf-8?B?c3FUb2NVdlZFQm04bjA2WXM1dGRWTkQwZ3QrcWpIZDBJWlVqcDZVaDZuTW1L?=
 =?utf-8?B?S2VWaE9abEMwaHNwTnJzV3J1dHlMd2IyNjRXWEZnVDQwbTgxTVJBOG9LOHVu?=
 =?utf-8?B?ODNwa0xPU3JGWjhLL09nUDZYcnE0cGptbjlISWFYUFN0SFRuTnI3UT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c60f896b-b3cf-4d7d-5e4d-08df52a7e814
X-MS-Exchange-CrossTenant-AuthSource: LY0PR12MB727857.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 08:15:21.7637
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: A14fW7eoMR8AFbqgWh6giS/W3Y2zhaknJTdJ1dQ0i02RgxZgqBftyfnr+n0eNzg53MLkMIAQHIY/46L1ZAnosg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6782

On 11/13/26 10:02 AM, Dave Jiang wrote:
> This patch does what the first sentence claims, but then a bunch of misc stuff tagged along with it. Please keep commits to one logical change per commit.
> 
> Move the bar and bar_offset changes to when they are needed.
> 
> Move cxl_dvsec_hdm_count_valid() to where it's being used.
> 
> the 'struct pci_dev' forward declare, is this needed?
> 
> Also the exports can use EXPORT_SYMBOL_FOR_MODULES(..., "cxl_core") I think?
> 
> DJ

Hi Dave,

Done in v18. Patch 10 now only builds the register helpers into the
kernel. The BAR/offset fields and cxl_dvsec_hdm_count_valid() moved to
patch 11, where they are first used, and the exports use
EXPORT_SYMBOL_FOR_MODULES(..., "cxl_core").

https://lore.kernel.org/linux-cxl/20261205041453.3946529-1-smadhavan@nvidia.com/

-- 
Regards,
Srirangan
