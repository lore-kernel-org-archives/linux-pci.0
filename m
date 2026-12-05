Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796458569;
	b=tkA1pQJHmwsDLfDGcsdK3+Ce/ExumSIyqBRPqjtTkx+zFSWWQrXg8Ce5vNjIE+tB5hrD
	 WAd04LeQLvE9tWMR47rQPS6jmYTfVMLJuxI1GdjJykrmtc2vLIlBxfP/dj81f1v8s/ZEP
	 MRZL0YzRQyI1Jqw5DDasyvMIOPZPEJz+Q4hqifKXG7kkaAMGiv+70evPEX5tAi0oZ1UIN
	 pJNY/PU/xHOV+PT7KTXCC5iyHnLAxJvxIu1/UpqBmVKW2yTWONdZdlzf/ON0bm18NBSht
	 TtrW4EjaVQFkcRGCnuWOg9vyVJ6/nyPFpCLIfycs/hyLhPx8tWNgtj8GEfqpZ+rdUEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458569;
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
	bh=l5HWrWHx5ZgqQCOoN4uw3KnzesmwHsPQr3BBHmJpA20=;
	b=LPWRINJUCt0qPMJE5nhyUi3PLQGGg+UzHNu4ctqh6Nd3D6htu1wwbUoW3YGAlLw0E9lv
	 yt1qYlJByWydDBCjlmXgCL1PYf3pXOP87N+0Dew0L93VjuFg6qJGtGHsotOzbV5o7gRko
	 SNV6jHmOfz7+Lq45UdP4OCuKtFwS2KoWRfe3U123QimMiynpjEZN+sXqhb8Kd2V5vmEr9
	 6Rs2HKavyjmZyqfJupEmSnw9y86wfrdxCxRyhRyW6xvKZTmb7rtPvbUdAe6p2w114EOHx
	 +DDYqXAfnxyaSDwitEB2Gcp3ilexp15Ko373DETqhau445VYKB5qXV+KfbLwTU0xYhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KxJgT7Id;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.60
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012060.outbound.protection.outlook.com [40.107.209.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3603B606A322;
	Sat,  5 Dec 2026 08:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3603B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KxJgT7Id
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SyJzGlkGLiLBMbkzmaTFsvqL55oNH17SI34f56vo+fNXMiY6R9vA5QvbH2QRS+dd+kOMPcsz95J/WxN8AVziCJaXg7x42L4BsJh9TAmhvIePZ/Rc1kipzH6OYU3qbjoqJzxGKcQy65gd8InmqwCkH/AxBuTJOCqOVf/Ge4t6hj6zKYJbJ/Jj5vBMXzYtNkl39RvNEfcFiC7Sk7DtL4/TPosDyZU3maW0asKUFxMobf/FeT+nGfM47jvPLqOficl/oXqUFqSKV6rfg96cf4q9FZhQvd9u3ZOmJpfSXfxFDXNTFI0Bcz1XZMg3mAm6NIra3SWMZ0pJMhPLg0PpzNKPAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l5HWrWHx5ZgqQCOoN4uw3KnzesmwHsPQr3BBHmJpA20=;
 b=yzFFh+/EAHMpeLJSjKUJfIuXYBk5QZGpzdk9aehyt1QQ+TOFMyiW9SEm0+bMMDespfrd+L0KrlKGehkbmtOWeN8M+0zrY5Ir1DtDwZDlkxZPHs+0zYyzr9K3QkKnBNoXpJs+ocVeXOp6JbtMyWI9plZlJC7LjVOgrUhuTP/3PmJAEjyZzzQQHNrq6aPos4PHWaAPAS/dGqJ+/LIg1RgM04fEWt5/90ak4gpdgAPTMNqTINF8XWjYvgrf4ukg58l0TB0dgyGvAlBEmrws7qqpj80LT+HCyHdDId5FoQRFdtzy5tohDL6Fa1ZWjTaiNudASRT8PDFOUsPjdvIyPZ2l9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l5HWrWHx5ZgqQCOoN4uw3KnzesmwHsPQr3BBHmJpA20=;
 b=KxJgT7IdN+nuz2cD8Wza7/RSwr1CqLr2LyRTh5F9OVpC96MD6hqJjpOjCxddvslsdiGb6pegr16HW9fkYeVtSApls3IackpaNsdjpqOA8sxM4EwKbJLDuruCzIhGS2OUB8Uo9n270bg4JXvt7mAZxJyfKFuGAtR1WY2eBUuMsIM7X5AoUnDZmxbH9mulfWsfc9hD3tAGjRi8o2Ega2mbsw/t5mFLwSA+oGwWko0dWoi0SS45WXWpljGLmaIOtdN/gCqi1Gt0pKWW6KuFNZUF6XF5CT9a5E1jIDin0427m6/jKtnxkbFM9Hi9N1Rd5pqhaWyaYSB9dYwYQ5SmI2sUwA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LY0PR12MB727857.namprd12.prod.outlook.com
 (2603:10b6:408:3ba::5) by SJ0PR12MB6782.namprd12.prod.outlook.com
 (2603:10b6:a03:44d::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 08:16:05 +0000
Received: from LY0PR12MB727857.namprd12.prod.outlook.com
 ([fe80::843e:82cd:41ca:f522]) by LY0PR12MB727857.namprd12.prod.outlook.com
 ([fe80::843e:82cd:41ca:f522%5]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 08:16:05 +0000
Message-ID: <2bfb196e-2d5c-4bd4-8e9c-e062aad40303@nvidia.com>
Date: Sat, 5 Dec 2026 00:16:01 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v17 17/19] PCI/CXL: Restore CXL state after CXL bus reset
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
 <20261105185917.2667656-18-smadhavan@nvidia.com>
 <937131df-ac6e-4503-b495-27664a9421de@intel.com>
Content-Language: en-US
From: Srirangan Madhavan <smadhavan@nvidia.com>
In-Reply-To: <937131df-ac6e-4503-b495-27664a9421de@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-MS-Office365-Filtering-Correlation-Id: 049605c7-8c3f-4396-5d63-08df52a80246
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|22082099003|18002099003|921020|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261009223027099003|11063799006|5023799004|4143699003;
X-Microsoft-Antispam-Message-Info:
	uFfd9/WzX4+QyBYT+sNTr7nYm2+4d70ohOcMU6WFJyet5zRUvnBD2BcAZogA73Cxnqkh8ycrQ3/Eye0mwqn6ZbmHmFKjjwLQReOsMUmpr1QaFRfdOiusjudwruE7Xd+gOGtQJhpQwg6Obq/O9VUN9aSxkOHEkPy4zmY3rA5ielnoCZ2U3A3l62KcsyX3Z//TWy/nuXLX43ZHEBYbek/HwdwjWGqo2UxSRiVQcUr4xEoKFZFoKjrLPmQzpOt4muqymivrA7OxZEjmnoc4SO3SFxK07tIbt01roHncCBFjp5cfYf6XFWZN70I3atgNkpKE2mXGfatA+pSN3uaSgt+sNG9IEBYAX1VBoykYM6CWCqD1vt8AYIgFZpbPYKwkx0rAWHRS1poE9l16lQc6O7uw7qoasp4RU1ecsf1kh/AmFnzxXdUJq7FgKCniz3bUJ+N+ZPjVKnWErF9C1/pgra3nz2Y9rvw7n5bLdrMWkwXRXY0ARFBWId3A1ye2Ne4/WloSYhQ0mAM4/NFMtAPvnI/VeYbGc1IDUku5io/xtCFIPZOxOuqsbB4hTQvBI+6XIdhMIkXeuNyQUj9cN2vElwNXbMS9dxU2s2MoWsbK9hAbE3AC+0m9XYhhubOWEfdvzmQ2CwzLcAUcNyBDx3bUTCo+/BCLkuHbTA+BBQ/CL7NKmskGFFHoJPkmzLuDA2ov7IEWwI5YiRkMKLbIPXR1BBRYmg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LY0PR12MB727857.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261009223027099003)(11063799006)(5023799004)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RWZmT3dzVnNKRFhMMnpCRHdxY3p6bm9LeUtITlgrUi9MSlhsMGxlUHp2Z284?=
 =?utf-8?B?a0JoSWI1SFVadEpKblNqbXMzazFvb3N3Tmt1V2JJVHFjeHVIWFBuUzQzNEFD?=
 =?utf-8?B?Q3hTU0J6Y0RBdXpaUlIxVUNkNFBXZjJQT2xQMFlyZHNFbW1GNG9mbGVpZEtn?=
 =?utf-8?B?Ty9tWXRrWUdpUUg4cmJ1dml3NndKanN5Y0s3TXk2NnNZVVZCRVl6TlEyZnFj?=
 =?utf-8?B?ZUQ4eS9WV2x3TzVUaHZrRjhxdWVXN1pLb0RSR1dIOXFadGQ5aWgrblhLVm5X?=
 =?utf-8?B?eTBQMktWWFZ3WWo3UEpyeHVqbm1Bb0xIQVBsN3ZSelFVUGkwNjZWZXpjVDJG?=
 =?utf-8?B?VElBMEpvMW9jNThKRndYVnBFRDI1WEVLZldsTGZHMU1OUW15OXJkRk1WRW5F?=
 =?utf-8?B?NGhUWnRENUlkbFZQbjBJNUhlSDNtNFdGcjUxVUk2U05tRmZTUjVnb0xmMGxK?=
 =?utf-8?B?cnVsWWdBalZxajI4bTR2U3U0YnZPWGZpTTlQOTFWb0drekJvQVNYc3B1REM3?=
 =?utf-8?B?ZEdVakVsTVVQejB0VWJWMFFBQ3RBbE5tM21yVjRLLzlTOXN4NzBqRVM0WFFr?=
 =?utf-8?B?SzFDMzFMTGhITG1NVUZjOTF6cFVzUTVzN2ttblVLNUZ5aS9vUTlGK2JIaTJV?=
 =?utf-8?B?QmhoNzYrWVFpVEJ5eDFCVDF1bS9QN040ZGhxa083enc4am56M0dRV29ROFFZ?=
 =?utf-8?B?Q2w1ZTVXY2RwWFJ3djhyUG1IUEhOWVBnalRvNG1MTm91Z2VDUjRLa3lFZVM5?=
 =?utf-8?B?cGNMWnIxYndHaHFyNkc3VWhlSFVlWGJQL3FmZTlXdjZJY0FaSGxoVjBIakwy?=
 =?utf-8?B?M29RVU5oSnNGcENubzQwQm5nQ2YyMGFiaDRDY3hXTFVkN3pKa256UmdsRFZR?=
 =?utf-8?B?WE9jc3laa2U4c0NzaFRqcWJHMUpzUnRzNklRVUFNODlzalJjaVkyWWxrMTQ1?=
 =?utf-8?B?TDhSbGRmTE8xQXM1K0dVcS9HTGlTS2IvQml6UjRUOWxydVBpMWlkcndZenpF?=
 =?utf-8?B?U05DeEpFMkxmOXpFNE5jejJlODJOR0FsdHpDU0lFN0E4MWY3aXh1VU9GbUNO?=
 =?utf-8?B?cE9oMnlxZlZ3ZEpnS0pJbGkra28vMkRDeElWSWE3M1VSNmh3Nno2Q0tWZnU3?=
 =?utf-8?B?eVlKcmhGNVVTQWxFNjBRb3YrMzdYZGxRRFhjV20wYWE3UUlyWFc1RVFoVkFh?=
 =?utf-8?B?aUprL2NBRkt1YldEUkZDa3lsRFhQNUl1MlVFMFJoY0RjUUMwSEtDTkdmQ3hX?=
 =?utf-8?B?RkJ2aENFczlJaWM2d1kzNHF3ZCsxckNRWjJtb3VvaE4veW1wWUlZUFdnb3Rw?=
 =?utf-8?B?UHRYV1EyeUN1SUpvWTF5QlBqUTJIQUkvSkJOMVlzWGlWWjVJZFZwb3MzZTk2?=
 =?utf-8?B?Wm1WNlZ3T0Y1Tm1WekxSVi90UlZaME8yRm9mUk9Jc3hLZnVya3c1aTVvbWhZ?=
 =?utf-8?B?SlRIalRTRTFwNVd6OEpGdExSeFdDRmdwa2RKUEt0bURUVDFKYnpSUzdUS2Rs?=
 =?utf-8?B?VXZDaC9DMGRNYjVFVmlvSXdpVWxCRXU5M1F3R2xUU0Z6djFYRHowMHFad1dJ?=
 =?utf-8?B?bkp5eGl0dWpHZnZ6Z0pFeG1qZ3pDd2dQcjczQVBEN2ZIM21CakhRSS9SSXpF?=
 =?utf-8?B?MmJQT3puWE9IZUdTdW04eHh2TmR3NU1Ka1R2UkhXYUdkY253b1BBVXpqZkhC?=
 =?utf-8?B?bEUvSU95MWhSZGJrVXc2V21uWHY5MzNWTTY4cVNGZlpUYmhaN0NFNndjem9u?=
 =?utf-8?B?T3ZGM3NpTEpQQVBITUhHQiswVHhCRDRhOHRZTGdrWERSRGEwRjVxS1FXd0Z5?=
 =?utf-8?B?L0VWU1piQStzTXV6VXVBL296UmhCdGFJSzNWa3N2c2VmNzJ1RUExSjRIeU92?=
 =?utf-8?B?NEw0WnFEMXBUU3loMC9ZZGZoYllFRldVNDEwcUtGbW56V3Fvb3V4RS9vTmhI?=
 =?utf-8?B?eWRYMEIyNklKaFFyWGVLVHQ3NkN5TE1IbjdySHpuUHhGZ3NrdlpmS21vcUg0?=
 =?utf-8?B?RlhlVU5QMndBbHVSc2RPeXJUWEVpYlZxUEc3OXRZUDVYblRrQlJocUh4eXA4?=
 =?utf-8?B?NHIxQk4xQy96SXVrdUprUGNtZjhvOUxqMHBGb3VMRCtEYU85bjBwZzdYUEZm?=
 =?utf-8?B?TkIrWDF3aGxHTVcyaVNjSkMzRXEzMkZ1bXdiR1hoOE9QMDlpZUpQU1NpNm80?=
 =?utf-8?B?TzBQcXdyZHZYTEJLY3BPa2Q2Qk1CenpMUXVvMFlXTjNqRmJ1VVl6MElYdXRi?=
 =?utf-8?B?S0ovNy9NcHN1ekJBTDNSVUhQL0VpUE9DZUc3cy9IdDltREdDaGFtZDkrcmsr?=
 =?utf-8?B?MzhRa2lNUHF0YzkwYlFWMzJacUk1U3JyS0kwTHpJQWNSa3UyR1diUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 049605c7-8c3f-4396-5d63-08df52a80246
X-MS-Exchange-CrossTenant-AuthSource: LY0PR12MB727857.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 08:16:05.7006
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 76ZXEBd64YAtFePpLLNC2WAtD3wceRDM+DVfmrExQW/wjXsTPH9DVGMXPa3VFcpGyzKgaGiu7lXWtgw0fRrjEw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6782

On 11/13/26 9:37 AM, Dave Jiang wrote:
> I think this function is a dead function for the series. By the end, nothing calls it.
> 
> DJ

In v18 cxl_hdm_cache_copy_decoders() is called again:
the shared restore window uses it to refresh the decoders from the cache,
so both CXL Reset and CXL bus reset restore the decoders as the CXL core
last left them, including a region torn down during the reset.

https://lore.kernel.org/linux-cxl/20261205041453.3946529-1-smadhavan@nvidia.com/

-- 
Regards,
Srirangan
