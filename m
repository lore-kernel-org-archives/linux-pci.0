Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797626620;
	b=m3DAKE6s/Mz/tI224rqTf3BHoMi16gZB5qkc+Wl4lSEB8G9kKPGNoQXaNS5uvn13CHPo
	 5B+m+CBeX9LfQc3Ykge/j4hqI61KsQyhEgs9KeD2PVBBpMeB+5Lw0Pw2SwHANfYEGAfo2
	 PJyGoY7tWY1JS2ePOvr9pwxAVqxee/xxZLGTcQSrjq4oa79M+HHSDoB9fxXr82uUjIa9s
	 x62sLkXgE1asZ+l/7bbloDaYWrlK+jg+v10Mu8Txrhn1Vhq0uSfX8Xxfut0n5pk/U3yFP
	 8oPqrLWrvzQcO7Eq8ztQAWaWar7R6Y9RStEK5k+Od7YHWk0wmGcqb8QamYS2mrme7nA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626620;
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
	bh=6bxjRUBo5OYI+a61Da8EZ1tLflxd3TsQQZ+e+OAwjug=;
	b=w0JlQ+8esbyNBTwNxBe+5YQaXZW2Nu4nWuUsI7fNEAVH5s04/LTcsUg6rlls84Aoe3XI
	 +54hSTUfRlfvfe/b/P6/xVI2ESkiax2qH+oendPD87SjtmPolHRjjxcr6wZAVv6hy0UsP
	 HEHTkdeZ3RGE0HzNyoaK7ZHJjVm+nbvy5lm/NgKP02BrMl0vKdTcZLIvi70TIy4G59dAs
	 B6hHnSPwJE7hsBT33xM8IKMy5gWjulB/a/q4eVwb++DKbFqMNvf8f5neQrEZnaN0t6uw/
	 UfMCXDGJ6gj7dOWYqVceskENozSS/WxAtl8uq0NK1IpGFSrPKz1WA9bDrEgbke5BNrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SwJMO31A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.51
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011051.outbound.protection.outlook.com [40.93.194.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E451D606A32D;
	Fri, 18 Dec 2026 20:43:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E451D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SwJMO31A
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RZK2om7cPaLR3+3LGmwE8i/91puo5AIuuYwopn0oXV0k0YhKlux8sVGu5XPaEzy5lvaP+f9DAD2GGMcjDC8OTsUgSQPC9MimSsKhTsXCcfz53G8L49Za+GsQI8XqA1Y/Z5k/XUlNIOnVzc4pmsAn/wqmeXBUszWsgqtRBq19t+gPfPpScd6UJnX30a0G6JoZgzYADsXa5ny9yodR6JhDcUB/psPJpi9bz5pLBBnlgEM8x63wU2hb+CfgvP0i5G8al5KHvmAORR4As+RWiGqbHDccHZt4vOP9apjSLFE4tSFB0UjZMgg94PuWI6VMLbmDSObE5sKjTLhCMOxMgBzRFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6bxjRUBo5OYI+a61Da8EZ1tLflxd3TsQQZ+e+OAwjug=;
 b=vHaUPeeBqlV/dwvJ8SzMvi0hVcNdSomEnJsZg7vwIfOWhQ+y2joNO+ssqVZjJP64rNO/zo8F0xXV9ZI91E3+tly5mp17pMErh8jRKIT4bKa9jKIyAYB+CEhEcShl/OjGU+QpXrujYonkFd8U2UYFORMKUQ37f3lEp1+MRvEg2L+nrApH0oe1geMHOkqYTu4GIMulQYeJOnJFgmTXu2nc4kWKe7Bc+Wq5UBILJ06ILUsPsR/XWhMrze/r2JHFhpGTtzSn24o7/08kk8JhOUK/HYXwmMtl0/er1w7AH+8j2i+T1/JEHJ10iS7VvE8goa62Y1K1OkaXma9XZWWQXpSD4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6bxjRUBo5OYI+a61Da8EZ1tLflxd3TsQQZ+e+OAwjug=;
 b=SwJMO31AQ3wAZC7ogRP3m/Q3UxQK9WKkQ2LRgW0OabvbHpsENXlyU8864C6JbdQ+bLnjp8gdPd8J//YcQm20nShLHklBHtIdht7VC6lQZtq6jOXKmdTPARywhRoPj17yLKaoneeE21lf8p62aHMnq9ifxw7FbS8OGqczLoWreEU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CH0PR12MB5387.namprd12.prod.outlook.com (2603:10b6:610:d6::17)
 by CY8PR12MB8338.namprd12.prod.outlook.com (2603:10b6:930:7b::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 20:43:35 +0000
Received: from CH0PR12MB5387.namprd12.prod.outlook.com
 ([fe80::caa2:e846:62b3:33d9]) by CH0PR12MB5387.namprd12.prod.outlook.com
 ([fe80::caa2:e846:62b3:33d9%5]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 20:43:35 +0000
Message-ID: <ba2258b1-4bc8-4bd5-b3e0-61cb7457a5e8@amd.com>
Date: Fri, 18 Dec 2026 12:43:32 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] PCI: Allow quirks to extend the link-up wait after
 reset
To: Priyank Rathod <rathodpriyank@google.com>,
 Brett Creeley <brett.creeley@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Yishai Hadas <yishaih@nvidia.com>,
 Shameer Kolothum <skolothumtho@nvidia.com>, Kevin Tian
 <kevin.tian@intel.com>, Alex Williamson <alex@shazbot.org>,
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
 Lukas Wunner <lukas@wunner.de>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>, Eric Joyner <eric.joyner@amd.com>,
 "Nikhil P. Rao" <nikhil.rao@amd.com>, netdev@vger.kernel.org,
 kvm@vger.kernel.org
References: <20261217-b4-pci-link-up-timeout-v2-0-4a120cfcc83f@amd.com>
 <20261217-b4-pci-link-up-timeout-v2-2-4a120cfcc83f@amd.com>
 <20261218182748.2253381-1-rathodpriyank@google.com>
Content-Language: en-US
From: "Creeley, Brett" <bcreeley@amd.com>
In-Reply-To: <20261218182748.2253381-1-rathodpriyank@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4P222CA0021.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:303:114::26) To CH0PR12MB5387.namprd12.prod.outlook.com
 (2603:10b6:610:d6::17)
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
X-MS-TrafficTypeDiagnostic: CH0PR12MB5387:EE_|CY8PR12MB8338:EE_
X-MS-Office365-Filtering-Correlation-Id: 95ca7285-d152-4790-da4e-08df5d479617
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|18002099003|22082099003|10067099003|261009223027099003|261021123027099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	Gl1Zi7kUGFD/c3WaM51EZ0b68jYVY5ksaCJMmO+vcmQcr3nSihKkjAu1PtBW0tAgk6NRJwOpPKq5TTroM8InpmMJ6Xj4F05/1/6fTnO0qAweVBwtk4+iIBcbEFUHKS9vuf3BTuLu2G8ZXD3oeuXklNcB9X3FwFiP4no+kl9Kqu+2dCR1NvmIlP+9FGfaFkZ79M7P+kYQEuSRKWPOpPglfXuS+c7afXenIj+zpB4LSHASutOjZz5kZIRLKrymF0fhAg/DDsV0wdm9XHimX5gF4oM8FE9Xk2rkUzd7Mrq2icC+TMGtc6+AibCJ0sSvriQ8BruSVwoG3Sn1ZGS2xp2GKb4wJMuFWSt7RrJEESs9gYh+WKncCdhbeRbDf1QL8/jzZ2x2gRPGqs2XlF2+Yp5tANRUO7Chpl0m6QpHC8XXnurt8F/BTgpOKO+vzKKaQKrvEQek+nYDIG/vVhvbeJDjSMR3+dPk7gMMNtNUuq3BA9XKYUB1V8Hym3H8oRoWzDxtNzza1VeOFmGj9Ru/4PCiyOgxD8utXYSSIXgpFfvGAhvpWmSlg4xM5ni3yeWf/N49lKkQgzNslw8AIdZERX2ZTI4UVt8heananhBdRgNSxavP+wpdWvV0J71K1X9sL7Snpll9g819aDu8POraH/ZIHIPDqKrW4AHDIEkPUsQcRiA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR12MB5387.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021123027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?a3dXYVJJN09PdWExU2tuNmZRcmtlaFZ0RURqV1NFZE50SXc3U1BsTS9hNDNJ?=
 =?utf-8?B?WThxVzVnTzdva3QxUXpmRklKNDBGLzV0M0JVYTljTytsRDc4RGt1Q3BSM1ZG?=
 =?utf-8?B?blhmYUdRc0dLZTlJY0sralkwQXV4RjlmMHF1RHJBL3JoMWdXSXR0ZjAzWlpy?=
 =?utf-8?B?NzVIWE5DSU1hU0JzckVxSjF6MTBIVHdTd1NXVXlxbmFmOXY5ajQxRWxFdXYv?=
 =?utf-8?B?NlJlL0ZBdmw3c2JYOFdVKzZTTGdycnZHMW56SXdacTFQZG12RzhZY3R6OE5y?=
 =?utf-8?B?V3c4dllTTlE1bTdNUmt6WUFrMEpqRkVaVWt4Nnc2RzRqcjYzaGFSdXpGZTNj?=
 =?utf-8?B?eGxZemcyQ2ZGRlJ5THBKSEZIajRBZXNHMXBJUVpuK2JneWhGczA1UUZvTVhy?=
 =?utf-8?B?c1Foc29ISGNNMWFKR09ySnpqVUhRU1RMQUJWSFNiQ3RZMnhua0ZIZ2hOVVBZ?=
 =?utf-8?B?L29hQUh2dHB5eU8zR1NSRVNtUTRwbDZ3L2E4bGJpekJHQ1EwTnBHOVBLZWps?=
 =?utf-8?B?ZVk1L21VcC9jcFByTHZHWkFrYVNLK0FkdTBRZmc5OC8yeTIwdTFqcGtWdVV0?=
 =?utf-8?B?bm91c29GZXFYR0NEQW4vMUdJT1ErcFFwbjliTGRIUjhEbnJJazkvcTRPamVD?=
 =?utf-8?B?NHFseVBKVXdYUTRCRGo5TWlUeGNvM0JhRXJjejFrMU50SzV4aTRSRm1DcTVU?=
 =?utf-8?B?bUtxOW83YUtscUFZcVdMOEh2VnpZenFWaW9IbGpZVjVpYklGd1g0RTBsNWd6?=
 =?utf-8?B?ZEErK3FtVE5MZE5RVEVxRWVzSzQ3aFM5MEQ1WmxzYnJmVXFPNEl6d2cwc0R5?=
 =?utf-8?B?d0tqczVWcFNzMXpaNk52aDNsb1oyeXJmVUNId2tEUW9RVzBGamt0UkgwTnU5?=
 =?utf-8?B?THFyUm11RlBGZ0Q1bEZiaE5rWURYRTkzTFJENEJmWmtIMU5DblRkb0lQUXhM?=
 =?utf-8?B?VXBrL3NtalM2REZPbis1T0g5dDhSWTIzVWYvbWxJbGZudXdXYkMzRytjMkdz?=
 =?utf-8?B?Q0s3ZitjTEVZYTYzbkNKd2dsd0wxeURVNnpLNExmbXQ2VnRZbHdBc20vQjdJ?=
 =?utf-8?B?TXV1Q1BIQ0I1ZDdMWDBjV3UyUWFJK1hHUjRTb0s4alh1cWhja3lxRTFmTmtH?=
 =?utf-8?B?UG4vemptamQ2Q0pieUR2ckZTRVVQY3FtTGxmaEZvNTFhSU9BQU84TmNiK002?=
 =?utf-8?B?aURrQTNObUNaMkZhZWpBd282dndrdWFZWXlHUlNJNzhsVUNuTktRdk85ckE4?=
 =?utf-8?B?VU1JTjRyWHhITk1Id0J5dkZ4YVU0M3NzZUVtbEtzMWJzY2ZhZGJYbjFNQjJz?=
 =?utf-8?B?ekVKTnlQTVhqaFl6bC9oYUNjRERvMzZRaDlxejFOR25Kc2FqTjdUNmFYRW1p?=
 =?utf-8?B?RC9mRU9TaWN3WGdSMzRxRFMyU1oveFRUWnUxWmZ4dTNLclJ0TUY1cW5DOXY5?=
 =?utf-8?B?aTY2NXA2dkNtOFJsTkF6ZTV4cDlOUU9WTFkza01YTndQcENYOWVCQWExZTBs?=
 =?utf-8?B?bXJ1bUJmdjJ0ZkJEb0M4Zzk3UmNHZG1qQ3JmUVQyTmw2cTNHTndpUUZpN211?=
 =?utf-8?B?M0E2Q3F6ZGxiOHhrMlhnTUR1eGJwbjdIMGhwNjg5dDdqYXN4UWtoRnZrb0JI?=
 =?utf-8?B?OG5wZG9IWVM4VUJJRlVlRlpEWmdVQUF0RW82cVJsV2tzb2NWVWhncjZ1aGhM?=
 =?utf-8?B?cGhHSG9XMmtXZGg2QnA3eWQxQ1lXNWdkYktTWW9nYTAyYXNQeGE4MHlITGkx?=
 =?utf-8?B?QjN1TXROUUVvTjMvRmEvN0FHUHZ0YW9pdVBobFpKeHlkdWlLZTRSZ25YZGpn?=
 =?utf-8?B?Z2oxWVI1VXR5UmJVc0JrVWVoSDlZM2xuQXRwNEh6dU1VcXdZaU5zcXIrTG9Q?=
 =?utf-8?B?SVBoRldrSkh6ZHFTV3pSWkRrVzFHbk1PbDNQR0xSZEtYenJteUo5dEg4aEJl?=
 =?utf-8?B?R1NoemxscHBvajlUZDZDU1dtbndZQVpXVDZYaU9OeWJsc1FwS1htWGNmUnVa?=
 =?utf-8?B?VlpCeTh2aHpzMVZkdWkvcDZKNnFWaHlMUVlFa2pHNHlOV1llWkE2VU8rVENI?=
 =?utf-8?B?TU1YRG5WTVdBWk5oSWV4V2diTG1NeXBvQUx1RmxyVGd5L0FreEIxZERwakN2?=
 =?utf-8?B?azV4QkxCbHFHUm9lODR3Q3Y5YnBVa05Sc1Z4dDc3MCs5RUJSWDN6eFl6alVr?=
 =?utf-8?B?NEdxT1FwU3NRVmw0K3FQcnVva2NvMncxbnRkdlU1cHN3SXNHMDdnc0VrY0R0?=
 =?utf-8?B?RXZ6WFcwcmFvbjl0TTdBdEMyM2VyWGE4dXZwSmgwNzZrSmRWalErc1hXMmpT?=
 =?utf-8?Q?z54Ldr2GDfTWh64beZ?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 95ca7285-d152-4790-da4e-08df5d479617
X-MS-Exchange-CrossTenant-AuthSource: CH0PR12MB5387.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 20:43:35.4385
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: E7bkpnlxkr1Fwe3H/8vBY8Ht9XIERADpDf/mfN5Ccw+OGp5FFBZljfOEzDjTI82VfhWdiG+9K2S5Eh/jfP2+Kg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8338



On 12/18/2026 10:27 AM, Priyank Rathod wrote:
> [You don't often get email from rathodpriyank@google.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> Caution: This message originated from an External Source. Use proper caution when opening attachments, clicking links, or responding.
>
>
> Hey Brett,
>
> A few things I noticed in patch 2/3:
>
> 1. Checking `active && !use_lt && pdev->link_up_delay` directly inside
>     pcie_wait_for_link_status() also affects pcie_retrain_link(pdev, false)
>     (for instance via pcie_set_target_speed(..., false) in
>     pcie_failed_link_retrain()), stretching normal retrain timeouts from
>     1s to 20s per call (40-60s across clamp/restore). Keeping this scoped
>     to the post-reset link wait path (pcie_wait_for_link_delay()) avoids
>     that.
>
> 2. In pci_bridge_wait_for_secondary_bus(), the early `if (!delay) return 0;`
>     after pci_bus_max_d3cold_delay() will bypass pcie_wait_for_link_delay()
>     (and link_up_delay) completely if a child device sets d3cold_delay to 0
>     (e.g. via ACPI _DSM). Also, on timeout the pci_info() message still
>     prints `delay` (d3cold_delay) rather than the actual link-up timeout.
>
> 3. Since pcie_wait_for_link_status() is already being touched, it doesn't
>     check PCI_POSSIBLE_ERROR(lnksta) — if the Downstream Port itself
>     reads 0xffff, PCI_EXP_LNKSTA_DLLLA is set and `active && !use_lt`
>     will immediately return 0.

I need to take another pass. I made significant changes to the first 
version and I don't think it's the right direction. I will post a v3 
after the new year.

Thanks for the feedback,

Brett
>
> Thanks,
> Priyank

