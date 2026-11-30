Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796057615;
	b=quGMLkSRKnowks7GaLiWP7+3csBGsVG0p5Cisg3R7DWUdeirmi0aDcctHPr9DkOdhdXb
	 MdBnt8j1ydDAXMeTdSMSWsQeTd0yUzylmGfi5eOinV/jCeXai3JE060LI3rHBDgFWpDjl
	 KVcpL064tLhKCJzHbYCVk7ElpUJaolvuiEKxlrIC4mKUyLs+seURNUfBe9gxeta+DbgkM
	 p3ycslr96swccjEQLvWEq5JIvMjhoMLQjTO9c9GJ5JL15Gxhx5LwR/oPZ5d0S0seIBtNw
	 rR0I54BBVJmgRjeKWm8vAhqkCMDivkbl+dnDrCusDWP+svw+GGjB1YmcG4aZzrEaH1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057615;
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
	bh=THxzz6bPT2qM+cj9ze42m5uwtY5zI/HVDbV3eDzfm0w=;
	b=DjJYZy5KB2kb7asuy3ipeQGpObnDYyAfa1gIGEiwJ/8Me86pqtGP7dHXmrsVeVwzQeLo
	 ntPKIiZoeUxyOMagbb9IdGsJcLKWxZBnI+U4IOJfHnPdFJwYZsYf6Hg+r0EN7OR7fCt9X
	 b72FrKv9R20yPRU+Q6geGI4S29Xrg4lw6+fuVrBZMgsAzkQZ3K/CP5A4WwlJZ+G3MBCdl
	 DNJZEGDO4CKfd+PVyAxjkFNV+z8IfWXJFs/WSXRd2XJLEwd/5YpHV4fLPKx5bx4zG+gjj
	 KpujaZLKDYyXHPQ1OHc7USp5vx1KDBJplW78/F/hhSfO4A0jGebdS/v9Wtgth/HcKYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jN70meoC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.57
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011057.outbound.protection.outlook.com [52.101.57.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 482F4606A31C;
	Mon, 30 Nov 2026 16:53:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 482F4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jN70meoC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cRRZoVo1kPGpIWiqjDI8MAlrcsXsrQlazv2LQmTDCZfAKc8rMwYPX3W5x6mVGlP9R4iOCuMVHKWajkMMn6eN++T6pY1h7969run4stQh5J0OSg9VoSW8QpspN3cNLUtt9V4yyRnECvbLRWCPBSkg4d9owJmU5EKdW4i/kM9UW8kWDfugKhAY6IHhwH7QknVo1MlVQ9RSnQLl0yDjQELZ4M/QuKlQQEuMTvR2oshjYsLAHVV5qAko5LhK/ATUvQflLyCv6tU5Tnd/0VqFq/DKIvJxJxYGCb8qKp3ifo6DJxJwdnFDBQKPJOCba+0TYiigZdS2ve1JgWTJPZizOIJ8bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=THxzz6bPT2qM+cj9ze42m5uwtY5zI/HVDbV3eDzfm0w=;
 b=rxCt2nxjtRkGq5V2QGkj9bEBsjOorkWHkloo57e7T+izKCJ2UTC2AkjOhKnS2uWdMbm4b9DeEPwgofwdMxirvNwxvIVMzF/9ShmQM34hAXtF+WlUwNGYdFylwb/oZ5k+RnTd5GTk1cLZM4NCEu3MYhbUE0INjKZbs9arqlsOKh8GXQSP5D2+EVYo76oEBJKTMJDnIEXVxNa4QjzEY9pCpHNmE8a+1/bZQkw5EIIiWpDhL6OzWo198ugMw0e1/R3dp/Oek38N03Gf9kJas5GR61lbJA56ERBilW4EwVTfh+tC/V8h9Lrcc72ZyQq7GTYevjQ2e6VmIiM2ZLHMoQebmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=THxzz6bPT2qM+cj9ze42m5uwtY5zI/HVDbV3eDzfm0w=;
 b=jN70meoC0qezbDN2KE/VJVb9jdX9V4ynx50sEBrD8jWlJ8NEHpDuIib/EiwI2BjQFXNWcV9ew72X9yj7Ge66pTwY53gXeT87AMFB2y1KTu+30YnMSX6Tgi8WMBtCmyVgM0xbkgcUXVEMLbRyv/VLGM68n5rRNpjebK/ARveJ9Qo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CHAPR12MB999249.namprd12.prod.outlook.com
 (2603:10b6:610:300::24) by PH7PR12MB7377.namprd12.prod.outlook.com
 (2603:10b6:510:20c::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 16:53:26 +0000
Received: from CHAPR12MB999249.namprd12.prod.outlook.com
 ([fe80::1cfd:535b:cec6:5077]) by CHAPR12MB999249.namprd12.prod.outlook.com
 ([fe80::1cfd:535b:cec6:5077%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 16:53:25 +0000
Message-ID: <f1e80ccc-42e9-4801-add7-84592b19f887@amd.com>
Date: Mon, 30 Nov 2026 10:53:14 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 03/25] dmaengine: sdxi: Add PCI initialization
To: Jonathan Cameron <jic23@kernel.org>,
 Nathan Lynch via B4 Relay <devnull+nathan.lynch.amd.com@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>, David Rientjes <rientjes@google.com>,
 John.Kariuki@amd.com, Kinsey Ho <kinseyho@google.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 PradeepVineshReddy.Kodamati@amd.com, Shivank Garg <shivankg@amd.com>,
 Stephen Bates <Stephen.Bates@amd.com>, Tycho Andersen <tycho@kernel.org>,
 Wei Huang <wei.huang2@amd.com>, Wei Xu <weixugc@google.com>,
 dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-pci@vger.kernel.org
References: <20261103-sdxi-base-v4-0-3668ccc7aab8@amd.com>
 <20261103-sdxi-base-v4-3-3668ccc7aab8@amd.com>
 <20261125010121.78c33243@jic23-hlaptop>
Content-Language: en-US
From: "Lynch, Nathan" <nathan.lynch@amd.com>
In-Reply-To: <20261125010121.78c33243@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SN7PR04CA0165.namprd04.prod.outlook.com
 (2603:10b6:806:125::20) To CHAPR12MB999249.namprd12.prod.outlook.com
 (2603:10b6:610:300::24)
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999249:EE_|PH7PR12MB7377:EE_
X-MS-Office365-Filtering-Correlation-Id: c622d486-4eb8-4f4b-2d01-08df4f02732b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|261102123227099003|10067099003|56012099006|261026140227099003|261028144727099003|261026121527099003|261022075727099003|261021121427099003|261022105027099003|261102130727099003|261009223027099003|18002099003|22082099003|11063799006|5023799004|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	0V+KSH/YfUYWYmDcv2rJs0KJIz8SLTWB4pgpo+xpfGWCX+PnLRhSKP69MQ05sVXfTEOeGm9VH9IWopOvbgIgxf693gwe9ASu3YeBKlyiakm+plNDdD153Hn/Ak6qgAuqsQbJIHGSTpvAuevtYkBpTgLTTexeYQwaOA8oWpD0P36zVqLmLgFJzYF1cTYuz7AfE64rcqGh+mDHmmh9Y/KxrNcEPNOup5Qj5P69N5kXg3bAaLZZ81IJVU549OXYoHEHVsABRVkST+MShkjC/El0lrfiWIa0iKilwjxR3dxTAiq6vijkQBF5oATT2IJ/YYXHEcfwbL1R91CevZ1Pv9k3DwuGW5eA0vjT70+T2UfF0eQ/QpqmFU9bNniIBWWhtQEYnS02YdTJOhr7mB8r+/9j/PKQay8OA5G2EZaMvH0bBt/jivlvnlIrPGTZNshp93ghX4BYkv5y4wrfZBzIcqGNCm1hnBJXm3izD6Nc41dSVxm7aW3I7oSEI8mVwwoe3dSiRCZBrr0Qk7d73/MsImc8gWRZJa8sf/KMQn3eatg9uH1oIe+B1nbX5deAOcJtW0nv4XjwH3BH5kJVqLHceOf3rpLioLXn0Y3Asj9aB6Q3NS5Cxrux+J5qCR0qXJXyM5xsNS/Wugf2ag515PHzMuQVxSmx6rKXvY8zFB3+3xEToHU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999249.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(261102123227099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261022075727099003)(261021121427099003)(261022105027099003)(261102130727099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(5023799004)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?emZDOVpKK3hYaVZieG5uWHZhU3hCY1lJdVdqK0VJWUJwaW1LdVVKSU9nOHg4?=
 =?utf-8?B?SjYyVXJ0NXZhbWNKNFE5c0NJSXJUa1NmaDVYUUgvaVdCTUNwZVdYU1ZIdmpi?=
 =?utf-8?B?T2ZSNm5xUm5kVUtuelFIL2k5Y2ZQTk9waTFjMWE3b3cvUXBycEtJZUpHWUVS?=
 =?utf-8?B?d3hEOElQR0ttNTc3WTFJY3YzYm8rMDRaRTQ0dFBYWHgyYWtKVkV2eTg4UU51?=
 =?utf-8?B?K283OGNLOFVVZlBOa1ExaUFIQXVzeGxQNTUvaDMyYUNwczd0THZ1NkZOUmFK?=
 =?utf-8?B?Yk5NZDJ0eFBRaTVQbXpiNkVlL2x5K3hLcWJyUW9Ra1ZmQ1dVVjJkR3FVWDA0?=
 =?utf-8?B?TzlPVVI2QlhDeXpzYUlPZ1RHa0JiWmRyOVhmckQvNXpSVXY0RVczSHdSZlBL?=
 =?utf-8?B?VWF1ZEJmd25QdG00MEJDTTRRZFh0c3FkaDMvb1VKdmd6dEJOMHQ4WHFVOVFj?=
 =?utf-8?B?ZzlyaFpYS0NLZDZRMUxqdHZaQ2UyTFhyMEZ3UEtGSmk1RHlCQmFDcUFqVmhV?=
 =?utf-8?B?dFJUekpaV2ppYXlCQ3dPMnNUeGZmekdJSVM3aE8yUm9aVlRrUGJqWTlFUWhL?=
 =?utf-8?B?cU1laTRwT3hqblp1Y084c1RLcXlXc1AwY2dMTTR2QytCQjg2UkY2bGdsK01K?=
 =?utf-8?B?L2dWZ2dxQzVKcC9vQjhRQi9ua2ZINjhRYjIzTFJnaUUzTDJZeG85UG5iZlZO?=
 =?utf-8?B?QjhPVENrT2RKOEtpR3ZVN3NoaEM5V0NZc29PaEV5enFvbjVJdzNIOVZRV0sw?=
 =?utf-8?B?eGJzRWFkaEZxWmcvYUE4ZVJFOXJuL1l4OEhILzVGS3Fuc3MraUx0Snp4a1ox?=
 =?utf-8?B?dUc0V2E1Tld6K0RGZlVtYlFKQjROR1plazVKMlFWOUY1Tm9NV2wvWEdzR3F3?=
 =?utf-8?B?ejNPeDdLdHA2cWhnZUZVZGFEeGZRc3JLTEpZeDhOcTBpcE1CejcvSDhqM21H?=
 =?utf-8?B?S2J5WmFBcHl2QVNnWjlkUDJtRGwxaklXR2VUM3hST00zT2ZmbklHbjhlSncy?=
 =?utf-8?B?M0FONzNac2RURVZ4Qy9rWUY2SFo3T3ROOHB5VDA4enhndEovTEE4NGVMOXNX?=
 =?utf-8?B?eFhaWnNsNExQMkVMUkJDV3RXWDhBZGM4RExKeUl4a29tblhRc1Y5MWVaTzl3?=
 =?utf-8?B?ZTNkeUJDU25DbG44ZFRwUnFCLy9TaHcxQkQyQTdMVUVxT2g3N3Yva2VEeTlk?=
 =?utf-8?B?RW1OQmg4NjcybHQzYlpwalkrcDFnMm9mYzlNRmFsVGpFM3F4S01WUDJxRkUz?=
 =?utf-8?B?V0FRV1RkcExpYVA1blVicEV6SWVlOUxiWVd6VnFaTThHd1VpMUVlRHpkTFNN?=
 =?utf-8?B?YzVYbkN6MGllNGVYRE9sOU9SSkRDZFJNOXJvTHhqY0ljYWJWQk5ZekZ1RkNT?=
 =?utf-8?B?ZkI1d0h3SG51dzdiQmJzdFRqMEJaQ2lYSlZFa3Q4dkNyaXJKOVNKNDYyMi8z?=
 =?utf-8?B?UjhyWFRNNFdBeUlNK3lwTHlnUE5GWFd4MHlMOTBOdzlXNWdBaHlqZzQ4V0Vt?=
 =?utf-8?B?L3JWbnpuSEhEdGpiV1VrRHRNUlE3MGVEL1p1YitOTzNvY0p5OFFDNlVEblB0?=
 =?utf-8?B?KzJyT1ErNXVKL25wUVVsYVdtaGJWSW1nWVpNRnhZL0VWcXhPZmUzSjdvTEpT?=
 =?utf-8?B?MGtCUmc3elhsSEdacVBsbmM5NHBvcnZycVpyZi81VCs1YWNoWFlOeDMwaTVJ?=
 =?utf-8?B?MFl3M1Vacmp6eC9FSUNMM0NFRkw2SFV2bkVVSm1vNjJicmNHVmQxRHBGd21q?=
 =?utf-8?B?MFlZc2FRblZ3ekc2YkJJbS9EWkJ4a0x2djJ2clhRU29zdVB3V0hYYVgvSlVw?=
 =?utf-8?B?cmVabFJlNmFYdnJpVGVyS3VEdk9wR1FhNHJZc3I2bU5vcytaTlhTZWtGYjBR?=
 =?utf-8?B?SlFXRWJpRlpjQjlSY2M5OGt4M2VqdzhqQzRXV0xnKzlRcVVaVlBGWVFXcnZM?=
 =?utf-8?B?OHdFaVFKeEJzcURqa3dkbGtOUHNGTFh5L3pWQlpaa2IwcHFNTmRBdUN6dGpH?=
 =?utf-8?B?Ykc3enNHdkJVSHpkSmNkMDhuZXFKcXR4NEtIa0xNMWpvOE5FbUJDRGdCTnNn?=
 =?utf-8?B?RlRQWURDQlVTSU5HM3BTWlEyNURGVmpLb2dPdG43Q3NUNXF4TGxlN01iaGRz?=
 =?utf-8?B?Y0N5WnFCOGptNS9naFFiZloxbnluV3Z2KzYyQVVacFgyWXhlSVNQT0NseFNu?=
 =?utf-8?B?VHJsWTJjRG5PYnlDa0hwMXBocTY5Rm4zZmhBVjRPNXAyalNGYVFMdnk0Y2hM?=
 =?utf-8?B?dW9vUnhDc0VVV2MvM3ZTNllwb3k5dzZYL0ltOFI0U0JxY2ZwZ0ZDSk1KTTVz?=
 =?utf-8?Q?fylFUVX22/La+CMoLc?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c622d486-4eb8-4f4b-2d01-08df4f02732b
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999249.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:53:25.2148
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VF28Dl+uzh6IyB2r896IEc+KFhMFo2yWbJQxn4ol+pTUG7DJmg/rDXhcgGRBLiG9jn5UNhGBXdld4VxUze8jAA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7377

Hi Jonathan,

On 11/24/2026 7:01 PM, Jonathan Cameron wrote:
>> diff --git a/drivers/dma/sdxi/device.c b/drivers/dma/sdxi/device.c
>> new file mode 100644
>> index 000000000000..0974a83bb45c
>> --- /dev/null
>> +++ b/drivers/dma/sdxi/device.c
>> @@ -0,0 +1,33 @@
>> +// SPDX-License-Identifier: GPL-2.0-only
>> +/*
>> + * SDXI hardware device driver
>> + *
>> + * Copyright Advanced Micro Devices, Inc.
>> + */
>> +
>> +#include <linux/device.h>
>> +#include <linux/export.h>
>> +#include <linux/slab.h>
>> +
>> +#include "sdxi.h"
>> +
>> +int sdxi_register(struct device *dev, const struct sdxi_bus_ops *ops)
>> +{
>> +	struct sdxi_dev *sdxi;
>> +
>> +	sdxi = devm_kzalloc(dev, sizeof(*sdxi), GFP_KERNEL);
> 
> Perhaps switch now to devm_kzalloc_obj() and avoid the churn
> if it being updated once applied.  The mass change is there
> in rc3.

Yes, will do.


>> diff --git a/drivers/dma/sdxi/pci.c b/drivers/dma/sdxi/pci.c
>> new file mode 100644
>> index 000000000000..0778cde31f14
>> --- /dev/null
>> +++ b/drivers/dma/sdxi/pci.c
> 
>> +
>> +static const struct sdxi_bus_ops sdxi_pci_ops = {
>> +	.init = sdxi_pci_init,
>> +};
>> +
>> +static int sdxi_pci_probe(struct pci_dev *pdev,
>> +			  const struct pci_device_id *id)
>> +{
>> +	return sdxi_register(&pdev->dev, &sdxi_pci_ops);
> 
> This seems oddly miss balanced. Perhaps it's better to introduce
> an empty sdxi_unregister() ready for when it's needed later?

Fair enough, I can do that.


> 
> 
>> +}
>> +
>> +static void sdxi_pci_remove(struct pci_dev *pdev)
>> +{
>> +	pci_disable_sriov(pdev);
>> +}
> 
>> +
>> +MODULE_IMPORT_NS("SDXI");
>> +MODULE_AUTHOR("Wei Huang");
>> +MODULE_AUTHOR("Nathan Lynch");
>> +MODULE_DESCRIPTION("SDXI PCIe interface driver");
>> +MODULE_LICENSE("GPL");
>> +module_pci_driver(sdxi_driver);
> 
> This is normally placed near the struct pci_driver.  So before all
> the MODULE_ macros. I found a few examples of this style, but that
> one is much more common and makes sense given this is just generating
> boiler plate functions to register etc that structure.

OK.


>> +/**
>> + * struct sdxi_bus_ops - Bus-specific methods for SDXI devices.
>> + */
>> +struct sdxi_bus_ops {
>> +	/**
>> +	 * @init: Map control registers and doorbell region, allocate
>> +	 *        IRQ ranges. Invoked before bus-agnostic SDXI
>> +	 *        function initialization.
> 
> Trivial but comment wrap should be closer to 80 chars.

OK.

