Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796457741;
	b=5GVt3sdqXOfypDY0pznlu7/LbQwZkYsSgMMXsLwOQzrDtm3lWSLIHup/n3QRra+/yRI5
	 b+ajtMzB+nWwWvn3prZRS+wOEa6HLsDM3uSn5yUUThUhQhb5rA3vP11f7NRxxuXuXvKgU
	 HilJkWmVFsTgm6jtxxZLMwbNqLW6c+WkHynmIMfVQTyLAxhrCNYyfyNtd7OruIUkmUnnt
	 KQfegX1Pe3cTWe292+RapqkClD2Dg8F3xtsvboYdP3ccQJEXCHySVrfUbzAK/hmaEHv9v
	 fjauhm+qv5a0NDSIcy9eu8T4XrHp72bjXeicTiifieaKmibDLTqr84523Zv/M69nvLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796457741;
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
	bh=KKHhcFywc9xOOh1mPu4Jklmes1qvXcrai7cUAq1wMaU=;
	b=rP90/QYQSafJfCeBKSlLC7jh6dDGlF2RWw5jhXrrKOqI1AtPgIsBIQxyYTul6TcyQ/9V
	 Qfc6I1GKNvx2xlQM+AI5ucaMmiY4KcOhkYlaPrfvnKYFp1bG9QgNkCmKPpahZ85aR4v4z
	 oHJwdvhIPLIliu8VIc16sA4E7eEyoHSATZC0YZ6DtlUjuXlkASSBV5wtwAiiYyMl/CZs/
	 lTYoNpXEzuba1h1QKTzWeeNQm+QLo3HofKHJ+EgZIFbuCsnBXGFjUzYe8JBKJfd7/Fuui
	 MrOAHjhuYdRqM9CfxlgGH4VaPdmg5PpweLbgjmhza0KS7q7VovvfDrzO3izxQHYIxPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=h5kKveGK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.3
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013003.outbound.protection.outlook.com [40.93.196.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0AD3606A322;
	Sat,  5 Dec 2026 08:02:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0AD3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=h5kKveGK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bqEbySWWk4TZkB/bloO6qKDJOhLXbRcg1CDrxlwCO2p17Ikz7jpCxdoxq+H8mn3pJQ+o7yiZgq774h2AZaVHnNCx5yVknepzcFKKVXKX4r5062IeL94vxByoKyiN2aXMSq1WB1AEdCJ4+Qv+iUy4KS/z7NlWeSrfnoDyyM6mSeojsnBlBnk0dQFHchw9o69NT11JniAFxma3p33bw+Y1Z/VLs0o3vpiZtyS862avCfuc/MyDxs+zZM8Fe//T8l+TTao6whmWofftrrQcCPIFKA6VNNuOyAbNMKKkKUtAMRjZOjIT2WnIrKMDIHSPZBwSUV7mb3vP0zlDpNHoFLa+iA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KKHhcFywc9xOOh1mPu4Jklmes1qvXcrai7cUAq1wMaU=;
 b=GfIP2M2nAYBg0pVutVxu8VFoEiR2PM14tTNuqxZKG9/mHivhBlJ5IOwwZaaL6aunzag+2ydurzuOebZ9g6g6LzPej71uiSy7pN+Yy+NSf0ie9rQfUs3GQRcWjctyj1z+QWj699KG/TXSdlbM7LMPXSZNeVXCA/HcAb6h4iQABXDdHCf3h499pMNZ4JLT6pQFK0ITNZMvxM00hQLd0Kwcio+nw3mGAGuax5R6nhQeP/RbZpCNxCou5kycusPKZZP4UHBLGr9yFjBJfTcowatvjJeOB/qA5ozt0wDxY5CwcGIxJzH5iTjwR9qpXwpVN8Rg6oO0pBTV5LHOkAsoV2hb9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KKHhcFywc9xOOh1mPu4Jklmes1qvXcrai7cUAq1wMaU=;
 b=h5kKveGKbjSN1QdPTxebjTIzugT+OtJITrhG0AqysR70HqA2IhxY8tNJhQ2DLjEOdhfYIu6IPmcaLELfPJo80qTGQPYNT3AF2lY1eMVaJAZhODklMX+VlSMcZt41t6ZPfP2QJ12eGhsXo7uRLPl+s7cIJg5xkWDABsmLC/uscvzQZfw/3mj6kijOH7al22PQwbI+5XRSmlKXwd8RY097YD9IsmXN2G3ou6pHbaMTLjJx4+9kx60mpFaG6XpXTK+p53vp4B6S3RtwT+6BBAyj5lwBNIH066sFrKEpJkX8NheTZEOMHH5OEHHwjFv0Ein0/b8Aby9GzA4aa68X0f0pjw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LY0PR12MB727857.namprd12.prod.outlook.com
 (2603:10b6:408:3ba::5) by MW3PR12MB4363.namprd12.prod.outlook.com
 (2603:10b6:303:56::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 08:02:16 +0000
Received: from LY0PR12MB727857.namprd12.prod.outlook.com
 ([fe80::843e:82cd:41ca:f522]) by LY0PR12MB727857.namprd12.prod.outlook.com
 ([fe80::843e:82cd:41ca:f522%5]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 08:02:16 +0000
Message-ID: <d3490786-8b7d-4cfa-8efd-c07872cff9bb@nvidia.com>
Date: Sat, 5 Dec 2026 00:02:11 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v17 00/19] PCI/CXL: Add CXL reset support for Type 2
 devices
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
 <5616c825-454e-4eba-9352-b06d98dc123a@intel.com>
 <b35bcc93-9fb0-4fa2-a432-857eaa4dd31b@nvidia.com>
 <1a3738ce-38f7-43a8-9cb3-66de6fca2e0f@intel.com>
Content-Language: en-US
From: Srirangan Madhavan <smadhavan@nvidia.com>
In-Reply-To: <1a3738ce-38f7-43a8-9cb3-66de6fca2e0f@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR13CA0042.namprd13.prod.outlook.com
 (2603:10b6:a03:2c2::17) To LY0PR12MB727857.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LY0PR12MB727857:EE_|MW3PR12MB4363:EE_
X-MS-Office365-Filtering-Correlation-Id: eeb6df2f-d813-4210-4e3d-08df52a613ae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|7416014|366016|18002099003|22082099003|921020|4143699003|11063799006|56012099006|261022105027099003|261022075727099003|261009223027099003|261028144727099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	qaQOdrhsqr5mAs/bAtEBZK32G2oTx3vo9Doj6w0dre83tXU920IhU0Qcib8v3OEm7aP65G1Hm1Z5/M1joYvjoJ6wLnhb/7xCakJsjP1/ovkfwz4DKQrhLH07N4jeSBilnudFoj/44hrE9JBkcwZwWHioHxHFKgdyaessvi4kse7EAYXDVVs3b+yuMd3410gcB6oFEDHpcnjk17KKxNzIWEoOwFmA5VMpYvRsy+BmRwAhkl5aB5JadPTjwLdibL/0vERi1ahsNVFjrvF+xH4/BfFpmGZ7UVq+qHsWjoqQDLepj4lb9yLbu7ZcJXhQuW9sPqxOCRslFcTZTanS7HOwihGhEyV0aWQZBTv/NyyBW/QMLWN/f0OMi3lTEOoF+1cQnexP9eJz09T2qpbAE4wb7WQHVyeSc9WpGCmvlYMti8y7d6XVRrTC3jzPlh5oDFxEhwEwxH4Gt2Lj9rM3i1CHrYSgAql6ydQju5H9nNItuJjgFTswKIvcr9hRF7RSqnl9gT37/hkYgQ/fTzzXSZbwZ+TRQCFoS3dIEeKMRxezxYkHiZzFL7TUc0B+KV3M4lCPs/bihBomy+g2w28MHr4bHfqEBRq+w9EEHIzSf22XQupHRnS9N6eMb17YDQ6XAZuKf1/vAcdz+GouDMXslUGH7udT+d9rd6eiw9/6EeHWwuBGZWxrKpt/MbTUFigGk/mEyIAD+qug1OvYOBAj8M5bCA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LY0PR12MB727857.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(18002099003)(22082099003)(921020)(4143699003)(11063799006)(56012099006)(261022105027099003)(261022075727099003)(261009223027099003)(261028144727099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?M3Q4TmtJamU2VWhxdlVGek81a1daS2lzRUh1b2orSGhEOTAzSFFJYmZQYzdW?=
 =?utf-8?B?VlNhMUxFc3Q2WDJpeXI4NUh5Q09YaHFocGdhNXVCYXpnS1BUT3BjeWdhZlNo?=
 =?utf-8?B?UmVuSEZvNjZ5cStHanVkT0dlUWo4QjQ5bXJEQWZDd0xsUnN0b2JyQ1RDaHBm?=
 =?utf-8?B?MktFcGg4TjVEam1aVWNvS21aMmN2cVRZcldKTWQrS0h4RW9kSDR6QWZUdzBy?=
 =?utf-8?B?S3NTaUlVb1oyN0svQnFjNklrWjdxeDVjYms5MmdZS3dTSGpRUS9GaForZitJ?=
 =?utf-8?B?SG1YZE5GME1SS3dLUXo0Z0ZmVkxKcVh2MVVtMUJKVjVxajhBNzZOUUxQNGNZ?=
 =?utf-8?B?WTZNSU5vbHJSNmV6Ukg0N3VUNDdqN2NIb3RxTlZjV00waDdZWkpXcUFWeEJY?=
 =?utf-8?B?cWIwRFFvRnZOYWRzUmZubzBPMlFVM2ZhdGJtLytjd3BxajdhcHJDdXBydENp?=
 =?utf-8?B?U21xVG1HKy9ZbHZXelJnckpEMUVTbGEvUXVhcWFjeW1wdnByWDRneTV1bTBT?=
 =?utf-8?B?RTBZd1l1aGQvN1Vlbk1ENFZkWFdLSU1hYXFPN0loQmJLRnFWSjY1R01zVkQr?=
 =?utf-8?B?VFBIMDE5ZGx6ZXNQWHFZSDNlTk1IYlJFZWE0SjhtVDhRckxxME5zRVN6WStR?=
 =?utf-8?B?ZU9OWHJoYzBOMkNiYk5YM2hqTGR0elJyMDdYcUd5c09Bc0t0UXdYMEEzeGVO?=
 =?utf-8?B?MzFFVElrWEhnVTBiWUFYV3IvTGRYZTR0UmRhOUtzeG5Ib1RVMVVoWGVjRFh2?=
 =?utf-8?B?T1pkV1Iydk1mUXdGdVloZzZnL3NvZHhkaE9ZSENndlp4dlFISjd3UG1kSStS?=
 =?utf-8?B?UXF2MXJ2OTEwaW5ldHhPZC9uVmRibE1xd1Jmd0dtQmpucis0OWd4a0E3cmRY?=
 =?utf-8?B?THh3ajRVZ2tNZ0lZNDRUckVYbjlNSHFKTCs5b21JY1ZQbEF2NjdTZ2RVWXRy?=
 =?utf-8?B?NW5HU0w5Rnd3aHVKOG5vaXB1V0YycTNwVTdrQ3RDYU40ZlkvU05HN0o3TUpq?=
 =?utf-8?B?ZDJOeWw4aVNPZWNBS2M1UUdyWFBmQUZMZGxBUFVOOVBqbzJ3amVoTS8ybTBN?=
 =?utf-8?B?UzFKSjFkOFhRWnBZdkpGZ1QzcHdmSnlLTEZZWmxuSkRRZ2hsS0pGVFNqTThB?=
 =?utf-8?B?Rjlwd3RHb2s2cyttS3Jzbzg4dEk2VzhsTmJ0VHI1c1lLLzJJRzRtaG1YR1Q4?=
 =?utf-8?B?RzdqdUxMQ2VNK2poY3N4QnE4RWxDK1h5L1RXTWgzZ1BJMUc4SkxjZlFLV2xL?=
 =?utf-8?B?K1didU11bWRVdTdrS1FDUlBSR01OejJSMGJRSEY5VU9LOGt1aUtubnM1VkVQ?=
 =?utf-8?B?S2Q3NXZFZTFzQnpwREhWTWpEdnJ6SDNsbElkcS9GVXl0TFBHcVFmcXF3VFp0?=
 =?utf-8?B?U0lJUE9GK2c3cEo0UzVJb3hEV3BEUlcyRFpyY2NCVUdNekVlWnJYVkJ0SlZa?=
 =?utf-8?B?QmdBYitFY1A3SkhsVHVnNDVMWjJFd0FPcE9YRkR1L2RyZFYvT2FucDdzc09r?=
 =?utf-8?B?T3dzdW5XQVk1bG9tcU8veTFTOWZWa0V2OE5sRkhCOC9rUEp3ak5kYnlCQkVK?=
 =?utf-8?B?NTc2YVZQdVBnU1JmdklwaTFaRzc4VHpZUVhzMmt2NzNHc0lVbVZZSXMwdVE0?=
 =?utf-8?B?azVFS2VaLys5bytUWWNiam1rMzVWY3VmYVN5Nzc3c1dWbHE5TDdGWUo2cGts?=
 =?utf-8?B?dHBTcXFhT1ZHU215RTlQUkJZektSZmFFcXBtY2w4TXpsTm5MWm9VRjRBMTlV?=
 =?utf-8?B?YS84QW1mbkJtM29FWVp2R3h1TVlaSE5FWlk1eFBqaGZNWjlheXp4YjJOUExv?=
 =?utf-8?B?dzM0a3lXMnN4Mnlpa255TnQ2VlRxZHdpRURUODV3QWdaS2RjQ0ZUMHMrQ3pZ?=
 =?utf-8?B?VkczYXZaS3pQVmNOeXoyVzVLMU9BQWFWNkwxa3h3WUgrUDdUZndUSWhPclE0?=
 =?utf-8?B?UDFFeFpLVG5rTzB5TFF3NGpCeHlQTDR6YnM2NFNkczZhYTFnK2lSbVYzMjh0?=
 =?utf-8?B?cWErVTFFN1dvZW9iNW5Lb0tKWWc3WWtVL3F5a0ZLZnNhRDJ1RnBkbXBoMUxr?=
 =?utf-8?B?NG9FVTZEQXNQbVdiakx6K1Q0U1cwOHRaOFlxZ3dPSW5lSkVrOFdRWmRJSlhn?=
 =?utf-8?B?bzF2azh4RGxFMXZZM2NSMjQ2Uy91VUJQN3VtcTMvSDJZbmJ4RFA2NDM2N1Bo?=
 =?utf-8?B?bU9CTkJ1bGw5dFkrbmh4elVhMWF6Tzg5ckxud0lnWkNETkdxQ1o3eklNWERJ?=
 =?utf-8?B?Kzh6cUZjQ09KRGVZUXovd0xjVVpXcWdWTDJ2eUFPanFTaFB1eHJFcjMrNEc4?=
 =?utf-8?B?VVNyM1ZwQnFkcytkZk4yRTBvQXloNjR6M25LRFM4enJkbmNLcE9qQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eeb6df2f-d813-4210-4e3d-08df52a613ae
X-MS-Exchange-CrossTenant-AuthSource: LY0PR12MB727857.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 08:02:15.9065
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MFEab/POE84v5HcmaaLvdPifSxFK/W3itwJIGVzS/tXEQcpCSFsXR/S23MKVtCB191LaZPRpGLl2eaiJnSHJgQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4363

On 11/20/26 3:28 PM, Dave Jiang wrote:
>> With this,
>>   - If a region gets torn down mid-reset, the cache is already refreshed
>>     (cxl_hdm_cache_refresh_decoder()), so restore just re-reads it with
>>     cxl_hdm_cache_copy_decoders(). Patch 17 had that call, and patch 18
>>     dropped it when I moved the lock into prepare.
>>   - A new commit mid-reset gets -EBUSY. Regions committed before the reset
>>     shouldn't be able to come online, since the exclusive
>>     request_mem_region() makes the kmem and pmem claims fail, as far as I
>>     can tell.
> 
> I think the direction looks good.
Hi Dave,

v18 is out. It follows the plan with two changes, both adding a
short window rather than holding the lock longer:

- reset_pending is cleared after the second host cache flush instead of
   in the restore window, so no decoder of the device commits before that
   flush is done.
- A new window sets regs_offline right before the reset starts, so a
   region teardown during the reset only updates the software state and
   the cache and doesn't touch the registers of a device in reset.

https://lore.kernel.org/linux-cxl/20261205041453.3946529-1-smadhavan@nvidia.com/

Please let me know if this works. Thank you.

-- 
Regards,
Srirangan
