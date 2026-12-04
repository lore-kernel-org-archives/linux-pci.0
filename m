Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796353543;
	b=eYqlNL+V/lPp5gebVqeol/G5VVIP00PZ6liyoC/dqMCENZZ2/jCk9SW4xPR88feVFkrf
	 SN94CAbnJ1vl1kWo95S0VfTMnZM+6X/jowJ+aFx+F2ySQUUipURqKl3G57LIeiKlE7q0a
	 VU2Nsv6Sd6DJCfJasF9QwfpbB1swGma5QHRLtdsBCleAtMC4a5al1mkDSB71IeXK7nn4J
	 7tmrUL7cvXu3g+cT6jJMuMDweYWExtAxv9/R2UqFfR+q/8GtYgzaCSISD+2VbZy6kH+R3
	 MY+uV5k92HDIcGGc0m2cIzJlvBRzGX0iJJmzk6sjYvdI03OrNjJoWfN5yJdHwVxIKUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353543;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=XrGgc1nH01elhnnIi5Wpbhf0YW8c3mk9Xgc7CGjNZAQ=;
	b=GI8weXHoVvGt+IbfLFzA8FYvn+sz/uoRMgNT0HYrqhXyvukO8KctPLHjzEB3c/to+dqi
	 I6MCPAPGPNfubbgGuvzHufEGTZbANujmR2/hjLIdR5g02tqo/UwOxhwVhvDlwQO2FKRvR
	 I61FobzE4jcj62oj6gE7gNiE0wH9Z9i8KmnopCBd1FzeqmjaaZ1xEbHrWOp231ODMnqZE
	 i1Yh6F2mJ6SYp0dH0ukFJj22SgMZF1vGwUc1Agix4pDqRrhqxOHtHZAU/sSCedN8Ew/Sa
	 7ePhXI2Re6ND+u2tw2f6r6LdjdT8OQ7EPlLVnKnsFW0bxyhz788pQw47y8z0J753cZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AzUgKTJ7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.26
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010026.outbound.protection.outlook.com [52.101.201.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC7C606A332;
	Fri,  4 Dec 2026 03:05:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEC7C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AzUgKTJ7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mivRM8dgGFVMmqwnxH29Q37Noc5OSlo4QMq83b74fnUfXL4LOvw6Gya/iKdNdffGgbevmeK5D0QZLWQmhhFsNsXcahg/EunJ2KPDkKbn+yPudIFR+3Pg3RFHG9q9GfEL91Ae1UJJO34FCvxgm83f4hwUehZ+L51y/qgFr+1NKSlyDRYcku+lawkcig9TEw7lmEP0TBb/3ZNmlODx50PRU9zw8hEyv03E+iz7ryD0QTmqd0cBC/AiRjJPaRixK0AbUe0NqnP8FgOt3a/NSqDimY7yMwVrCQF/5kx0zZwv+PiPJ2TzXQ4gOeWl9gjGqz9X3v2tRoSf2Y86e5qiJw6YHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XrGgc1nH01elhnnIi5Wpbhf0YW8c3mk9Xgc7CGjNZAQ=;
 b=p1KCtFAkIv7zZ52aJvOOg7x5CfCzWR9juJQSjtrrSIFuh3s/p5ShBeqgH7H9+M/21JEVI78H8NrfUukf33XwjyJj9KoXq+IiGO7BI5SoDwZns6kXn22W5ZnrvnKBZsB8R96IGB07EIYm3/Al6juVVG575BCNNlDd43HZyViJG1YjWA2P3H9KS8LoT8U6wMpeQ0roXiMIpTs9eqK5lVliXD7O9saktiZ0dcG0MEYMX8PDOFRRnzj75fPU99Y/wru0No89Z1lxmuaxymN1sJFXG5KBmNro4pWeJzdXeJPTnQOtjj6XVNJPn77FwsbsNcYOjH+uHqwapq0mD77VaFzOKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XrGgc1nH01elhnnIi5Wpbhf0YW8c3mk9Xgc7CGjNZAQ=;
 b=AzUgKTJ7+Q5TcS2oGUEMU6J7k/PU45js1VDUlyElGdhy3zAp81gKSQz/OjEl58xsLMgGzeDwLC6TYY2BcLQL1BctAsHvH9swc5RQhOVaccLLb0HpjkjL4Z/IBYPxO/t0CJTwcEO6brBt9BeIMIQpyS7Y8TLRvAunezgl3TQUqCQpVw4bZ5F7ykQYuyYe8yAjuEH9wDBDhiFvK+u4q4VN755vv9pxoElV+iJP5JEoQB1CCDeT/rW0/OIYm6TLm2sYWpnifuRaZMGAtkkFgGG1SFJ0hMEUh25e23IiEsI8jRALegxjEyngwoBViX/tveuM+qJWA/wHx+L5doX3GyQSKQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by MW6PR12MB7070.namprd12.prod.outlook.com (2603:10b6:303:238::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 03:05:40 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.012; Fri, 4 Dec 2026
 03:05:40 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Fri, 04 Dec 2026 12:05:13 +0900
Subject: [PATCH v2 1/5] PCI/pwrctrl: Enable pwrctrl for devices powered by
 a power domain
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-b4-t264-igpu-pci-v2-1-e36cd85f4778@nvidia.com>
References: <20261204-b4-t264-igpu-pci-v2-0-e36cd85f4778@nvidia.com>
In-Reply-To: <20261204-b4-t264-igpu-pci-v2-0-e36cd85f4778@nvidia.com>
To: Bartosz Golaszewski <brgl@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Rob Herring <robh@kernel.org>, Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-tegra@vger.kernel.org, devicetree@vger.kernel.org, 
 Mikko Perttunen <mperttunen@nvidia.com>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev
X-ClientProxiedBy: TYCPR01CA0180.jpnprd01.prod.outlook.com
 (2603:1096:400:2b2::20) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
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
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|MW6PR12MB7070:EE_
X-MS-Office365-Filtering-Correlation-Id: de6ce2d6-55cf-46a1-3621-08df51b37a0b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|10070799003|1800799024|366016|376014|7416014|11063799006|261009223027099003|921020|22082099003|18002099003|261026140227099003|56012099006|261021123027099003|10067099003|261022105027099003|261102130727099003|261102123227099003|261028144727099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	DtU/iU6zRyksNw0tTqgSlcKU0alogtXGKGgQ/GwowkVGwuvY1O3JGzsUlriv9vIsNHlexOSVKN60ExtqhVDnURqd3jirQ2iBmYvzIzBkxKR3H+UsTBEv5JB3x2Du8eeqd5UmOUoiSnxm2HUiqLec7rNpb8FzP/XRF7UdSpKRQ8Pr11u5KxtMU5DDy6znkas5re/4jiwI11CGOqdI0fnjJx6AGiFGhL2OqntpOfxLfqGbobfDD041sBQIAmlVqocAAqqc08MoRYibB2Yma+VZvSoo8tL8VqWIAssHp8SDtNpuVVYCtRKtiDl27sfnLekGQCOa+11QTFIncx4IHKKwattgUGf1GLiwi4gFYApAXDczNPKOMLus3J91zJZ3VbO0saAzL3Gnl0PrPZuT9ngTV5MXMcITtbaN9BCBdDoGANp6nWhmgck/wFxwnj7aGLHuFTWbSFwKhsCEYCmftuKGiWp7SV4vVIrQDcJPOWDICIdHeu5fr8bOGhwaINQvvJuBYbiOuwK6FAPgpjhwT75vJuiFHY5MddeQ5uRZv3hQ6dey9lcBIAI7QonYq+zbvWha0nglP9P7RtFHLNHQbidgGcWwHWbugLeeSrBhVgk+q87VATDLUjtVLS9jKXNpASHg+iliEG7bjPWn3T6Ws3iBSB+vgc1dMb58Tc0VtpOur5h40fdx5nohAE1ukbQ/cBACKc+9u3enIJ/3cx42Aiy2RQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR12MB9161.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(10070799003)(1800799024)(366016)(376014)(7416014)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(261026140227099003)(56012099006)(261021123027099003)(10067099003)(261022105027099003)(261102130727099003)(261102123227099003)(261028144727099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?djJZNzBkMlM3VDB4VGlHRkErYnIzU2c5QTVoc2RSSDdHeTNZN3puS3Zwdnlq?=
 =?utf-8?B?VlNhYktGeElFTGhFdGRNejJtaGxwcGp3dlk5RHNLLzIvSjdBQ2tSTTR0MGFE?=
 =?utf-8?B?bUdRd0owSng0TnY2V1dwbjJjZElubmhFcHZNYy82Rjh0WElpRXRweDQyZnJS?=
 =?utf-8?B?dnRqUnVZTTdyYlhtNlNIRDJCaEpOVWllTm9rVnc2N0R6Uk5kanBubTd1a3ZS?=
 =?utf-8?B?QXg2d2psM1daRHE5M2MvL2hjR2ZFWGJrcGltN09RUkpyNm0za3pxV29wRlls?=
 =?utf-8?B?Y0RjaTd1RHBCN1J6bkd5NTRQeWM3ZGpsL0k1WHBYaFU2NkJJaTRMK24xemV0?=
 =?utf-8?B?QzIvQTFGVzJmMHBPMnM1UkJFK0hqckVBbGdZamp1VDYzdHUzZHFPR0MxMnF2?=
 =?utf-8?B?VGZvcFJveWZvQnVXTWEwYW9QdlVzalBzQjFhOXNrQ0dmbzJlZlZ0TnJBdlhW?=
 =?utf-8?B?ZElYbGtYcmxJdHdBeXJjUWMyd2dJb29reWYrVlF4WEJHQU5SWDFmaGt6aVQ1?=
 =?utf-8?B?YXI3bVE4ZXlEdkk1VDcyRGNWSHpCcE5hb2owY0ZKLytMK0ZuU0V2QWRBZjNY?=
 =?utf-8?B?ODBuKzFzcDdqVUQ5WTQ5dkhndE9mTzc2bTVuTmU3bWxzSFRFVWgzdFc1YUhC?=
 =?utf-8?B?NG8yVHFnM1ZKTS9YcTNndDY5aUtkN0dwbWxTdnBneTV3ems1clBYYjA4c1pk?=
 =?utf-8?B?OWE1L3F1MWZEbkhNbXRiOHdwL2hRUUJTcVUvTFdnOUxqTTdINStHa3RxY1Vu?=
 =?utf-8?B?WHJPbVVDRjVoSUV6dDAxanIwdnlsMk9LMTdhYlV4MlRCVHM3YmF6S1pJWjNJ?=
 =?utf-8?B?SG1uaU9TMGVsbmlzYXZETnpBeE9XLy94eFY5THRkOFZMYmJqcjJGa2U4NG03?=
 =?utf-8?B?cTNDWlFkeFZSbzZ6MEl5ZkJkU1JqUG9UMEM5QmtkNE9WY3lHUDFUQk0wbitQ?=
 =?utf-8?B?VjJXc3lJM2JPekVmSTVWMllOMGRuN25kNlZ0aXZJekMzOFN5NFNydXYrdW5n?=
 =?utf-8?B?TUxWNG1ET1FPSWpBN21PQUpINE5Ha3JZS044Qmo1VTViQjRlL3ZENVVFVWlh?=
 =?utf-8?B?OHllaUlVdUpSMWw1eVVEMEZUZlhDOXVJVmNjVnRUUkpyM3VXNkVjNzJrbVFq?=
 =?utf-8?B?dnNWc2pUZkpWVVFJTjFldVJCK1BiTjIxdUJCeFFObDk1WkI4cW9IQ00vbWp2?=
 =?utf-8?B?ODJsWWVsdVZnWVJwVW5aZVdzdDIxM1JkT21nOXByMVdxS0xZTHY2eURreTN0?=
 =?utf-8?B?aEp6NC9jWVc1VWh5M0QydkloanJxUkk2OGY2bmoxaXM2VDRoejl6SXpUTXRP?=
 =?utf-8?B?N2EvT2lvbkpOb3lUKzZPb2ZBT25jVGtxZytIS2Y4a2V4MjFJTm5teDJTMHEw?=
 =?utf-8?B?bU1naUh6K3NiOVVCS25PZzZXWGh6TWo5VUpjUjRKL1o1SUhrTVdZdVRPbXFk?=
 =?utf-8?B?Ri81RHJNZVhKOFF4ZzFjMjFLSG45bGJYdWdaaVp5aERINmVkeEY4WDJpTFF4?=
 =?utf-8?B?QTdoQnFpYzZYS2VzMU50c3ZFamY5UEVLNHJQY2JtcFZKdHhvdUZ3MlV0bHhs?=
 =?utf-8?B?M1p4RVJCMXp2S2JTVy8zLzdtUHViU1NhT3I3anNRbkt5emU0cVI0bU0zSEt3?=
 =?utf-8?B?MzdpL2wrcExpMFhEYXJ4TVpSbi92MUhUbE5lTU9KWDh2bUxFZFFJMGtDakl5?=
 =?utf-8?B?bzFkRUZwMGRIRWlPdVdQMCtkZGttQlIwZkRNeWdjc29neHByUUI4Z1hTcHVF?=
 =?utf-8?B?L1h5bDdzQ3RCU3NZZ3ZiOWhiaTUwQVovOG0ya1NNbjY5WllEc1NnZmlWMEND?=
 =?utf-8?B?MWQvRWVGY2lTMVI3SmswbkRDVGI0YmJQcUpmRmd5NWNQRGdXcjVKQVBNcGZ4?=
 =?utf-8?B?cVl2b0UvbWhRd05UVG5UZjJNNUI4VXhoVktiYVQ1a29Gd09YdEhxeFMrM0V6?=
 =?utf-8?B?NkpUSk9rai8yMjdoN3lYNEhmb1JVSFVWeUs1NkQyVEdwUmlhMXJGSGJ5SVZ1?=
 =?utf-8?B?T2YyUUtnODlWL25CaElYMWVMazhWc1RETDFLZ3FuR2NSZ1lSRWJmNksvWnZC?=
 =?utf-8?B?WDkreUkvc3VJQU9kN0xiNXo5eCtjZjErcXdxWXk2VktHamZwYnFGczNsWDlY?=
 =?utf-8?B?WTR3T2J5MjEzSHY0UjU0NmdDMHIybFF4QlZtUmppd2hFWkxzSEdKdFArVFJn?=
 =?utf-8?B?ZVpEQ1pPQmR5aTZNLzBManpBUE04UmV4RmlMTUdIMEVEc0RGRVA1dHRhSVdU?=
 =?utf-8?B?TCs5VWJKcEVBN1c5VHdWS2c3V2NSQkF2Sks1TGJqOHdkcGxidXpMMk45THll?=
 =?utf-8?B?dGhWaHEvM3JTdE1qRE05MUE0dVNhdGNKM3B1ZXJYSVZ1aFhKRE85OGppaE9v?=
 =?utf-8?Q?NzaMTmIB3LJtnYflFWZ/Z4F5tHAZ2nFitmGcRCRVi01Tj?=
X-MS-Exchange-AntiSpam-MessageData-1: tiglBVFOy2UT+g==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: de6ce2d6-55cf-46a1-3621-08df51b37a0b
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 03:05:39.9940
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MZEZKwAocpDA90cf+pQ6tVgdkk7METLoBGoH21aPv0QauuaDYcJPQ2w8uPKmOTQSIvfmkS7W4GTAaDTChx2l5A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB7070

Update pci_pwrctrl_is_required to return true for devices that require a
power domain specified by the power-domains property, such as the
integrated GPU on Tegra264.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 drivers/pci/pwrctrl/core.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/pwrctrl/core.c b/drivers/pci/pwrctrl/core.c
index 0e2387cf4657..437507699beb 100644
--- a/drivers/pci/pwrctrl/core.c
+++ b/drivers/pci/pwrctrl/core.c
@@ -146,8 +146,8 @@ EXPORT_SYMBOL_GPL(devm_pci_pwrctrl_device_set_ready);
  * 1. Presence of compatible property with "pci" prefix to match against the
  *    pwrctrl driver (AND)
  * 2. At least one of the power supplies defined in the devicetree node of the
- *    device (OR) in the remote endpoint parent node to indicate pwrctrl
- *    requirement.
+ *    device (OR) in the remote endpoint parent node (OR) a power-domains
+ *    property in the device node to indicate pwrctrl requirement.
  */
 static bool pci_pwrctrl_is_required(struct device_node *np)
 {
@@ -165,6 +165,9 @@ static bool pci_pwrctrl_is_required(struct device_node *np)
 	if (of_pci_supply_present(np))
 		return true;
 
+	if (of_property_present(np, "power-domains"))
+		return true;
+
 	if (of_graph_is_present(np)) {
 		for_each_endpoint_of_node(np, endpoint) {
 			struct device_node *remote __free(device_node) =

-- 
2.56.1

