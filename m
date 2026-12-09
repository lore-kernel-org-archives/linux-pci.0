Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796790253;
	b=K0aDOF6jK0BtAclxFLm/Yx70z6pUW/eWsrIUHejxELW52heXWJXXETidJYcGezqH99PV
	 6g2DnTiKRW183vRTxpiMDgtd6vmfGMW3YLq9weTgs75+OMBcuOalFezRUgiDFaHBkEMQq
	 tK9nfMraifOf9cPgafvAx+5I23PrmONRvEovJ+iZJbmwPBsGgFCDQbEBePLX3c1aCf0wx
	 7JunpleabhfrLYdrAoXUEW2opDczqBjvLZ1OnVfMWKo4ipBNF5+f5QYakyWCO1jh/1On8
	 ppZ4ivs1zio10EWYJPrMMO5nekonNxUF/THgwD/gfjHyrHxMN9NWtKeb9vfj0S4vl5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790253;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=ivanSVrFGs5c8Nyn1UoWRzMq4iHS+yyepVJCLSRRTN4=;
	b=UZ0MLD064NYqpftsiFA6nr8EpaSDe7nKEH9qpUvlCdl0Oi1lqyb1W+e/5l3V19jxlKIO
	 KSasAi9y3fTh9XaxuPSqx8LKSyNRI5CeQPdlm8lttvnQjHw0nB6buyAHCqV8GB88hwq6M
	 SCZ18GJ8YVn6OBbNVv9ITmbNRoRs3mSnAvkwum+e/35N12dpC0q7uuUeunR/aLdyUxGZd
	 Db3yECZVioWYsH1vSRQF6FDARZWNg8Zfo4mfkdrX1aBw75S0fvZW3fLj2RZGf2oJlJecJ
	 6yh2ovQqxqwQJ7Qz6RXa2/mZ+hlO6rFZ+/f/VJPPAEWduoNqOFcmS4sTqaP/gke1OuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J+rWYEpI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 534A3606A320
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 04:24:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 534A3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J+rWYEpI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796790254; x=1828326254;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=ivanSVrFGs5c8Nyn1UoWRzMq4iHS+yyepVJCLSRRTN4=;
  b=J+rWYEpIVRg/L7I9WUVYnPEslyvoOm9CtePY/SIU6o7uqPPkmuqZVUed
   99dcwRUOznysRxmTDQgZANnCc6eQoUMHh2kUOSuPg90Pyzqk+EnCu5LWV
   ypvrtr7RHKin5WdTTLvw/GET6iXNrway/jA8pUgQ0lf3GB7pe+Aj8mMMD
   9m/HbImslgMU3L604MSmqdFi8wnyHpnE64zKJO7/6H1+go/0yBzLZowo1
   lK4YPPb8U2N3ezTB7uBGj3yGYPKY1yW0Qys94fO97kw4dFcsbbUt65GCx
   qA4dRXssxPbjygZuqsvAwYapUov38Tx3H9eUagp1Du2VyLqeYW3iAQe+V
   Q==;
X-CSE-ConnectionGUID: YBTVF17UQNmz0TUglyqWTw==
X-CSE-MsgGUID: fgl20MJCRKyiy9DrKujVeg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5666700"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5666700"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 20:24:13 -0800
X-CSE-ConnectionGUID: odfqz17eRzmMgvrR454MbQ==
X-CSE-MsgGUID: OvYXcS08TV+KlDXPXEapsQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15370116"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 20:24:11 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 20:24:10 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 20:24:10 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.34) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 20:24:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GNyferi62wgltvAM+tD+/7S5pNoADLuxZWAqW98QMkceC/SUokZESmTZPCBjKmmnlrOfh24WWFuI+uyN8ioLnAcm4AJbi6MURLKV6A9OwPmgGpDLyp96TkTzQO+/eJs9wnuxrxcL+X2wfguec4UOqW+qOp6z0ErH6InDZaNH2LArAFe0wrocXb/eoDnoLcnoQ4jExEq+C+ZJgqUU7BgHNXlD6/TmMaTIURgfG8H1QO6TPFtxfMhB/cQRsmx8xtzyTlgRbmELVpMJ8FZOmqBnQSXzqA1ttkWjS39H8ICG2hKumKG81E1mMaT+llWBGfnGGx0GcURpSOF+ZcSPhmA6cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ivanSVrFGs5c8Nyn1UoWRzMq4iHS+yyepVJCLSRRTN4=;
 b=fsaVyUn6siJHrbrlfYZ/DmH6yB48PdSqd3YKEMo/kRPFzMkegDXkSbPzS8BXkiuoV4dEV3ApmUfRIEgZJgUmrLWVxOPUJ0USgFIJwTCcJplLM2K/MtHGmeEnkIRnySGA0lPC7IWMyifq5YRF5OrU6yUQ05PAPwga246QDnhQM6Z/09iFgg0BCnaX7kr51qAc9PrycrWywKx6MwZ5sINmehZZKu8jWQs+7lhxvRnaRhGNjfzx16gVQKEdKQMjHOFYuOrawJ4Th3F2TPuGEKCY6pIUhgsorGIuDNrufWF6CgcHZMSfNKz6Mmt7ayxn1FqSaY1qx6TzEy+OHMuAT6QmBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 LVUPR11MB9812.namprd11.prod.outlook.com (2603:10b6:408:39c::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 04:24:00 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 04:24:00 +0000
Message-ID: <e1b8c9e2-46c5-4fa2-97af-669be8204c90@intel.com>
Date: Wed, 9 Dec 2026 09:53:50 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] PCI/AER: Make pcie_aer_is_native() a static inline helper
To: Lukas Wunner <lukas@wunner.de>
CC: <linux-pci@vger.kernel.org>, <helgaas@kernel.org>, <dave.jiang@intel.com>,
	<anshuman.gupta@intel.com>, <aravind.iddamsetty@linux.intel.com>,
	<mattc@purestorage.com>, <sathyanarayanan.kuppuswamy@linux.intel.com>,
	<yurypm@arista.com>, <terry.bowman@amd.com>,
	<intel-xe@lists.freedesktop.org>, <raag.jadav@intel.com>,
	<badal.nilawar@intel.com>, <soham.purkait@intel.com>
References: <20261207053236.250114-2-riana.tauro@intel.com>
 <axhJuHMLe_0HH_1v@wunner.de>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <axhJuHMLe_0HH_1v@wunner.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0104.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1d1::13) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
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
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|LVUPR11MB9812:EE_
X-MS-Office365-Filtering-Correlation-Id: 6a77ff13-458e-4b23-915c-08df55ac3f76
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|4143699003|11063799006|18002099003|22082099003|10067099003|261022105027099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261102130727099003;
X-Microsoft-Antispam-Message-Info: 5L0Fb8YBbevjxDkPfaiI1aiSCWZY7Elqvy5xWoojIEHdYJiygkemGrc+s1ERH58gyZIea/aqO+MjfDWjo+suF/HwWiCbDShmAL9yLTyezsp5UCsJ6cNkgEGVE/Kj2xqQqrBf7aksylv+1v6vEgAegtXDMGIDnua1T1RxL3GfoLbbfX4xFjJEaH1FfX+ne9NMHae8JIwnr5Tx+me7zJz7gZzYHghCA2JySPSYH0SHcScyCB7MkvzuPO9CDwA9a8LwGhM4TRsQuFF2ZC/BoEgje7nuj5dL9Bc2yLQoP7F3saY625lm7OAIsDPa8QAscncajkSRq9DZRikVXtGST+PPqEvA3kC+LAam+DMchZguufH70j0nqjbodt50+jsH3cafy17P3JfVuXN75VXOVES47D2MVFhQ8UANUcpx9NUYgx72cad9e4mKCioTD9w7tcwtPRe/FoJE0GMRCCHTwWYiMmA+LTd/lLP89s3xLV3jCm32ucNL8ThGdytiEzDvtI7304G7Hla7LrWoA7f84dCTJWPjBTCOtNmVh5aAzl1p2yXm3J9U1oEWjHAk4LyVhND9W5CgzfMsJg+DE97bMcedZB2x9Fyc1mWmVyyj/nzPKhJzI4gFy0PL3Cgis6W+gI9P
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB7958.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(4143699003)(11063799006)(18002099003)(22082099003)(10067099003)(261022105027099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261102130727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QkEwYmt1eGxRTEdlWjVFR3pKRmVsRFVuWXFqY2R0N2x3Y3ZrTlc1WXIwb1FU?=
 =?utf-8?B?a25JVkczbXk4aU5VMHlRS2VVWXFOY2RoUHZiSW9iRU45bGxmQjBvMk1UZmh5?=
 =?utf-8?B?d0p6YmhSQTRyUGdwZ1Q3c29wU3QvK0NHdGg2YmEyMzBFaFdxaURYbGhtWkNs?=
 =?utf-8?B?WkFFOXZqdnh5KzBMNURUT3FaM1JqWjIwa2FvTnVNVHVBU3pSWDVKWFV2cHIx?=
 =?utf-8?B?YXVtdGZocmI4dzJ1MmFXRVIvNjFTTFFLODlISGFHbFFhMjE3bzI2NVBoQmgv?=
 =?utf-8?B?SUphQ3FxK2Y1MnUybVRCL3RMc3M5RW5ZQi9yL1F6NDlRQktyeHhLTkE1alEv?=
 =?utf-8?B?SWlUOHNmMXNKNkJrWFpYS1lDeGxKWnE2aGtpT2FRTHBBaWxDMzJsL0Z6NWlB?=
 =?utf-8?B?M2E3UkZPSDhvWFdvUUNzemV6ZUxiaEhrSlRXRW0xdnQyUk04LzR1KzkvR2RM?=
 =?utf-8?B?M1lMbERyNkNsTGJBb0VrSEN2WE1VOG1iRTJuWUdycEltbm9xaDNFdHdwa0Rl?=
 =?utf-8?B?a0F2eVcyS2l1NkJsYmtnMElZUTZvN00yTDRuWlplbFdMbjY2d1dSa2pQdGIr?=
 =?utf-8?B?N2Vwbitra3FDaUJkODN3eVNxdWh1ZXQyK2Y3YjdkZS9Vb0xTeXNkZ1F0cEx2?=
 =?utf-8?B?ZzQ0U210NGZMMktONDBaS3VlYWlEaDJlVStmdDUzQU9BajJteFh5cjVPdHpm?=
 =?utf-8?B?cEtlakJIQyttSGRvN0FqaGVFMGdROEhBUmxLNUo1dUhOUHEraEpsR3crdk9J?=
 =?utf-8?B?U2VJOStkTWdUVU96UkRyQ3JjQUhDcHp6MFVDeGJOSnZldy9xWXZhQitoUU1h?=
 =?utf-8?B?bW1qdzZVU3kxTDd1L0o2UDJPaFNDT3ROeFJGd09XelNoNUpteUx3ZWxzcFNY?=
 =?utf-8?B?Mmo2Sm5KSldTM3FnV2VjZHRYSXlOZFpESnRneGJxSHAwbXJ1eUVMYjlEMVR0?=
 =?utf-8?B?ZHJia2Y1YU5Id0cvSmlkNjJLMFMwakR4ajdYRFVMa1lIaUROYjVTN1E1aHJy?=
 =?utf-8?B?Ly8yLzkyRnRFRGJXVlFoQnA4R29yTGNhdExpajJmUmtQNDM3RlNYVGNmY0d5?=
 =?utf-8?B?NERzbjB6YjFMUDN6emwzS0Frb2VtaDQyRDhrWmFObEtleUNyL2pMZHU5R0NM?=
 =?utf-8?B?OTR3VTJIMVExdTl4eEdGNDVSd1FML0lqL2doLzdrSHlXclJ1MzF2T0pXeWdi?=
 =?utf-8?B?QjZhQlFFMHh4ejgrUWJJOFBrZHBsaWRZb3p5b0tvUEhiNzBITG10b2xQa3Z3?=
 =?utf-8?B?QnREakpMTnI2TEwvMFE0RStFRzBjcVVpM1laZmhXRFNUcUtxMUZlSnlrVng1?=
 =?utf-8?B?NDlRNCtkMXRmV0FZbEYwb29MMENEZThNSnVxNkN4VzBKZ0U0NjVWNGhtMkZO?=
 =?utf-8?B?YkZiUjhTZFd5b3piL1J3ZnZjZHpRQUc4UkVYc2ZjWkNGRzhXNEZzZisyNVlS?=
 =?utf-8?B?NHVPYWg5M0xtMVpOMTFITk45OVlXVDMvc0s1bGNxaElaSEZjSy96bFFPaEZo?=
 =?utf-8?B?Y0lNRXVGRCtkT2xiMFk4Uk84VWpGMzduVzFPNWRHU0dzOEtoMlNSNjVKalRJ?=
 =?utf-8?B?a3Zuc0VxbUJ6ZEhac1RYUmtlYk1PRlpXbnBoUmdtdjhZamMwd0JRekc2UVVm?=
 =?utf-8?B?STNOaVZjdnQrdkVrOFlQeFIySUJEdWcvRDhycEhMSGJsSlY5aldSbHlOT1Bq?=
 =?utf-8?B?Z2FMQXNpZkRMYWRublFtRXdqVzFDWFFBTGV1SVR5TEN3WVF1MWYyL3lhMXpB?=
 =?utf-8?B?cTFZWDNrcHUxYkFyWjlxeWlyaURocjIwdjJKN2U2c2V2NlduVmNzODZmL0sx?=
 =?utf-8?B?dEtIWndJZG1LaFV1NWJQSGpienJKODk1V2JUcGhhblZOSnI5a0ZXNWpWM3dD?=
 =?utf-8?B?VFlVNTUxSDdBZ1Z1eW9GQXJEM2h2OWYxeTR4aURGTzEvM2dGbjdEUkE2UDNz?=
 =?utf-8?B?d2MwVmdZSUlCRUhmUEtyTTRaYzRqZWtTbXdUK3pCeGhCU3IvVEU3MWRvbmsz?=
 =?utf-8?B?dE0wZHhqYmsrKzRNYkMrSXdLdVYvK3JRcDA4U0NFYldLWnp3VS84VGVsakVr?=
 =?utf-8?B?RmY0Zk5xWnpmbVNFUXVIWEtrb1I3ajY0MFU5VlR0MWhKKzFJcXUzLzRxcXI1?=
 =?utf-8?B?amR2U1RQckkwRVVvRkZVb0xVb1h6V0JKRWdhUmswR3cwTHVaQTYzYWhIN0R2?=
 =?utf-8?B?bktuY2VaWkRWaEY4S0VrMndNRnpFd080QnFDSDM4VkxSYmpOSXV4dUx6b1Aw?=
 =?utf-8?B?SWtTL0VockliaFFJYmhyZzJNVWsxd29HNGRiMXZ0c1gzck5tMVdqcGgwNGph?=
 =?utf-8?B?ODJsUDZsU1F1QUY1bC9BUnYzYlpGbWNCcnlvS0JOdVg5cWc1NW9IZz09?=
X-Exchange-RoutingPolicyChecked: fHe3Z5NIsUO/Yt7HNfXj0KJz8ljYmKW+olg5Ni5O7BwMHq99ZoZ34TlleOgp1UZGKayes8bsbkLYysdTucoPBKRcKhgfjqdb2N4KYCyvwIhAG6IImCgnm7Yfdemz9xhko3zcmTdOtb9P1tyxMa5p1tSeL7at3ZQ4lLc56I8cCWD0gdPj8/pJ1AByt3Ex8WQtLqTDyV/I+DNg4HJ1DpSHpKcMkeAM9800aqmf1iZ7v+9rH+ekAwyvXxBUAzmaDLdzh8gLbksBK92R2mcaRmw3fS/syvJbN1q4oFpHkyYhq8zLC3uyk4P52TrrkX1lWafydyshR357/FHUmqxifD918A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a77ff13-458e-4b23-915c-08df55ac3f76
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 04:24:00.0183
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hbpLYQVCGZIfnVpxAfh0vjpHQJxDYjrmnN9148iQIldE8qFYJwIFHUAfqhnVaNVw/lnN4YH1a6qdfzBxShPTOA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVUPR11MB9812
X-OriginatorOrg: intel.com


On 08-12-2026 23:47, Lukas Wunner wrote:
> On Mon, Dec 07, 2026 at 11:02:37AM +0530, Riana Tauro wrote:
>> Commit 49f776724e64 ("PCI/AER: Export pcie_aer_is_native()") exported
>> pcie_aer_is_native() to the "CXL" symbol namespace so that the CXL
>> driver could check whether the operating system owns AER.
>>
>> After the rework in [1], the helper is a trivial wrapper around the
>> native_aer flag of the host bridge. There is now a use case outside of
>> CXL: Xe driver needs to check whether the OS owns AER before programming
>> the AER registers of a device directly [2].  Requiring such drivers to
>> import the CXL symbol namespace for a generic PCI check is not
>> appropriate.
>>
>> As suggested by Lukas Wunner in [1], move the helper to <linux/aer.h> as a
>> static inline bool function so that any driver can use it without a
>> namespaced export.
> Code change itself looks fine to me, but commit message could be
> a little more precise:
>
> It refers to a pending series to explain that the xe driver needs to
> modify AER registers, but more relevant than the pending series is
> upstream commit 7d8c45885481.  So linking to that pending series seems
> confusing.  Also, instead of references in square brackets, just
> add a Link: tag at the bottom of the commit message.
>
> How about something like the below?
>
> -- >8 --
>
> Commit 7d8c45885481 ("drm/xe/xe_ras: Initialize Uncorrectable AER
> Registers") amended the xe driver to unmask Uncorrectable Internal Errors
> in the AER Extended Capability and change their severity.
>
> The driver should only do that if the platform has granted AER control to
> the operating system (PCI Firmware r3.3 sec 4.5.1 table 4-6 bit 3).  But
> the helper to check for AER control, pcie_aer_is_native(), is confined to
> the CXL namespace and thus unusable by the xe driver.
>
> Move the helper to <linux/aer.h> and turn it into a static inline.  This
> is more appropriate than changing its namespace because its size has
> shrunk to a two-liner with commit d1073f5e3fa3 ("PCI/AER: Move AER
> capability check out of pcie_aer_is_native()").
>
> Link: https://lore.kernel.org/r/avs1MPhrZtf7u_uB@wunner.de/
> Suggested-by: Lukas Wunner <lukas@wunner.de>
> Signed-off-by: Riana Tauro <riana.tauro@intel.com>

Thank you for the suggestion. Will use the existing commit and add a 
change there.

Riana

