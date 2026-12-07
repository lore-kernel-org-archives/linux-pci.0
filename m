Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796629141;
	b=VsmFJODiAMr6FqT5YSMK25BhRe/W2LVjjcfJisS9CRl5FWkYFsSiIlbrqpAwLdfKBGRD
	 4ETwuAx8r/bcNzzK59XGF0VeKYpu4xqhF4n9HgxpYVELZDXhnXBBtWX1iReu8Ux/Z38bG
	 D6j6wWUr4TpuEZ6decdXur8Wooyx8K7jmbJ2jroDYTvdxr6VNAfhPuiOIrR3vNd0VSz5v
	 ovtRqoy2y+W+YuyfVhgSIMIgEMbr563qFv+yQqmnkBKeEDdgD733Hy0vaaiPUusd6qgVq
	 Uxf6gyinvOuOiaU61zqwIuVZK+SXFi0/Ofv5QvT+czgaVY0KZBxP5qhbfq9L0L1lIVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629141;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=JXhbnutCtYwIbpZhuLqGh0M8uYLPLciRnLhfhzYmhbw=;
	b=WgwMxeCOdLnQNw62BWhq6hFe20xF46Vm7sT9XDr4yR4R/1Ko+N96XvfOE3KRxBixaFMr
	 C2WJ3Y7PYRPbj9mBwpDPIzCvWzAAA6WXvsk9PAgZQr52JtVkzr9TFg3YFuqfmY+LhLLs3
	 2eti3zcP1k9SBlN0BcNm6aI6bm8aCbIQN3CgX+FvPzuWxUbmMSMuCKnFY8LAs3iuo4MSu
	 Ef3aW+BKr8VjMBXliN7W9xoGzzBAnubJP10vExwEwVmxOmM9QRyx2/gj4INWLIkvf+H5w
	 Om/uwF/Z8cu78Eyg1yIGyJi0wEzOSeh+YjDCYXioPIR6caJW3UG3zfQp5SIFITGNcDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="ISt14/qs";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE8C606A31D;
	Mon,  7 Dec 2026 07:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CE8C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ISt14/qs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796629141; x=1828165141;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=JXhbnutCtYwIbpZhuLqGh0M8uYLPLciRnLhfhzYmhbw=;
  b=ISt14/qsjNzUHdUNEItUk4JCE8YfVHHjnflS457r7CW3NjSZA+elaIai
   3dbzdH+u5L5XGLqbbQU28A/pcyKTC1L/ebbCdstLIvX8U7tgaZM3GnDyN
   23wlP4/R8FPW4O0jzmXlrKXHKKMfXFoZZDYbxzlFLTGxCXyyZHZFAux4+
   jImD6ujptTavNVCFTrVpAe9Iwi1offXw48RCfGoWbT1MtfZmboqWSwjXb
   uHayHYzScR3YnwZZx8hMPHf1DjY+TCsCtbJqHnZvNWQ4LDOVXrBoT2RDQ
   uW0fy5T0lk2xVH6PUKu54Y1tx7E5kLeqiCPZOJhK6IuiFQ699s2/iv/BZ
   w==;
X-CSE-ConnectionGUID: jWlc0y6fRAifvwcLbHYxVQ==
X-CSE-MsgGUID: PjdZ6b/uTyGkv8ufc8usDA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5509092"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5509092"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 23:38:54 -0800
X-CSE-ConnectionGUID: SWlYgr+xRra70i889XKfHQ==
X-CSE-MsgGUID: FDi8r8DXQo+ti0G/AJDupA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14442730"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 23:38:53 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 23:38:52 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 6 Dec 2026 23:38:52 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.3) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 23:38:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gY6qXToof4qbUYFUoqO6GFsUiRG682rlX99MplfMTnEhenZgHQQiHoQQoLdQ0P/TJTXcKAfyo1JjJaIX4TwlWdDMEkLB2QgA9jaUd924t1O3QRZwr3RVBPBN4CNi0NvidgMTAscFp1W+L4PrDz8qgDIGqHIw3kKCwSKoZNGzuokuHRZ7AOvbqvJnoA981j8W4lXPVLNohDz4Ejkj2+VZOq1nIO8+mQjgpw70c9x4peajdfMal5lSRYEQCqn+AobE1DORG3Cq1bpQ8qZIs738cg+oAqk9nFm4h/x8gArtSb0iKKsqViuBpNgqI3OjyKrijhirfNPVBOYJGlPB8uYFzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JXhbnutCtYwIbpZhuLqGh0M8uYLPLciRnLhfhzYmhbw=;
 b=Bl2OOPcnLiU3ZhErnGgOzbCbSsO2byV/ostvId8FrRc7OFoufhT0ZCvjnQdnelwgWDWsEmkFW0AL3Pt/THZt/a3Od4So45la+ldODsx1fFVEJSydOYpEv/t5W5uVNmGnoUu2DvsobtgXIXpZ/3yJVkO1eJPZ98mhl+QaeuFNYVHARaMp8h1o1xx4BgWwL9yUmTcCIXf+jprxSuOtGXioT4Sa9DwTD0Fi26xR0idyJh/Im8WVbdWxtey/hA3KcxGw6QDvnzlJzrayfSdGZxZMK6kcJsQZ2WqvSNZ/pvctKpFIcmdqXKN8hnvqjq/JR4+2TtVNQULXwNR3+zhJYB0y8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by SA3PR11MB7461.namprd11.prod.outlook.com (2603:10b6:806:319::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 07:38:44 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 07:38:43 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>, "kvm@vger.kernel.org"
	<kvm@vger.kernel.org>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, "yilun.xu@linux.intel.com"
	<yilun.xu@linux.intel.com>
CC: "Li, Xiaoyao" <xiaoyao.li@intel.com>, "Yao, Jiewen"
	<jiewen.yao@intel.com>, "Reshetova, Elena" <elena.reshetova@intel.com>,
	"kas@kernel.org" <kas@kernel.org>, "seanjc@google.com" <seanjc@google.com>,
	"Xu, Yilun" <yilun.xu@intel.com>, "pbonzini@redhat.com"
	<pbonzini@redhat.com>, "jgg@nvidia.com" <jgg@nvidia.com>,
	"aneesh.kumar@kernel.org" <aneesh.kumar@kernel.org>, "Fang, Peter"
	<peter.fang@intel.com>, "Duan, Zhenzhong" <zhenzhong.duan@intel.com>, "Gao,
 Chao" <chao.gao@intel.com>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>, "aik@amd.com" <aik@amd.com>, "x86@kernel.org"
	<x86@kernel.org>
Subject: RE: [RFC] CoCo: Use MMIO-based protocols (instead of vmcalls) for
 guest-host talk
Thread-Topic: [RFC] CoCo: Use MMIO-based protocols (instead of vmcalls) for
 guest-host talk
Thread-Index: AQHdg8Mnn0qtS2F8zUipIQAiYvNpdLdNLgCAgAQEWDA=
Date: Mon, 7 Dec 2026 07:38:43 +0000
Message-ID: <CO1PR11MB4835925ACBDA84AE646D0F068C572@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <axJscptf4J1BxIF7@yilunxu-OptiPlex-7050>
 <ac8a2fc285baeff816d2bd72aa4eeb84e6103a54.camel@intel.com>
In-Reply-To: <ac8a2fc285baeff816d2bd72aa4eeb84e6103a54.camel@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|SA3PR11MB7461:EE_
x-ms-office365-filtering-correlation-id: 303d1aee-0fb3-47a2-fcb7-08df54351eb7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|22082099003|18002099003|38070700021|10067099003|56012099006|261028144727099003|261102123227099003|261021135927099003|261022105027099003|261021121427099003|261026140227099003|4143699003|11063799006|6133799003|3023799007;
x-microsoft-antispam-message-info: ibBcQPzScKoAkm/ZEI/5KgzoPPNRjgxhXJkFjtzTO07hmQi22CYqkzlVxpYr6G2yaZr2owWSXNXu9sBnX3/+COPH8/e0AMg4/8Ny1SAR9MkHniLfSOz6iyPuAyQkORheh5x4a1l0m0C3R/VQMyXIlb82RcnvgPuFzOs1z3VReGNP8OEeqFSJaoJWaeQRxbqpKH4VzmyXLeaOibUsL84R7YoSoVe5yW8M4vYByxLtnvQVe00L9eiNXN2GBwx35LIVLtYWIi379VUupel9CFBQoBIY0R3ikprCN1Q3AVT2CwKNbdKj6s+co3BohhSclDCcJSkv60DjT/Sumir0NU7pbSNy3kqGMPCF2839jJJAWGsSoymQhWKVkRNC/562OA1lQfbDNoTVmz41gmMPyhP6Bq4OQkKmsgMwECTh6GgFKFHPs5rVorLeMXh1ezhboocu0Ut1AW9KS4KCkQNvkpAGqHcA5k3k7aM7bmJZ0nnEOqJpsyP0vtXrNSuBZqSuC0CNkGffQnqakM9abrtV7/GZD6m3buzaMI3q77uOwSlJFDoAFyhJ0yLPvvUCvwYD7UZQRMRb5rkg2a1EsWcldAU05MX4K6/KfzYiWKraaBxZQaW9Vv33EOfWCBbABXK7tvNpHdPpxvqdRVU1u5Pzcz+xANKqMp960fG8fAk8RKsGJyUiZ8ZSTI6kCfuWqKXEd5RzUozeCAMas/Kv1BrWZV69OkYn3Gan5uyOVHF+G9U0fTs=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021135927099003)(261022105027099003)(261021121427099003)(261026140227099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?V3hlU2JPaW00Z05yaHdQVGFxamk1M3VKSEs3dUhKMC9PbXhLRHNxSDlrdDVO?=
 =?utf-8?B?OVhQZzk4OWhDeFVZRzNLYnBIQVVtQkhadGluNmI5SjBYZUFCK0J6NWhHdzdi?=
 =?utf-8?B?QzNlMTlwandOeWg1MVVaKzdKMnlyZnJnTnl2ckNERDIwZmFTalBGajlZQkZ1?=
 =?utf-8?B?Si9reEYrS0hUODdGSzF2NUhoSVY0b3AwRmZHS3M2SHZCZUtGYnRHR3BqaU5k?=
 =?utf-8?B?Ym5jZS9oZ1ZxQmNmclZmbksyaW4yN3RpUGh1QjhENk5LQWVLazRaYzZkMGI0?=
 =?utf-8?B?SnNqOVFFNUwyTy9FdGk2R0pobWc4MVFlbElIeXlMbnduZS9ENTcybWxrNHM4?=
 =?utf-8?B?cUNjTUptTjh5K1kzb2xkaEJTc0lIbW13MXBaUExNSlRveU9WQ1hqd1NGL1ZT?=
 =?utf-8?B?bUdIWm95V2FGa1Q1bVdETlhtLzU2RkJuVXYrWTNZQU1oWkNESFBNbkhSWGRL?=
 =?utf-8?B?WHF4ZEU1RW9NTG1iRWZwL3paUlhnaE9YR0ZxRldXYkVSdFhudGRuaENaNjRv?=
 =?utf-8?B?OEkzQWdwcHQ4TGcrMHZBYzdkM2JjdkFuYy8vTnlQamtlUTQ2SVFCcjhjNU5H?=
 =?utf-8?B?VGEyR0xuQW9McUI2T2NTSWt5UmhZMG9tSU5zSlpCbWhWbG1FZTZXcjJtVDhW?=
 =?utf-8?B?Y0xyTnFUN2JqZy82bnNobE1WYVZPMU55b3RXc0JzZzE2WVcvZHlHRXF6aWVY?=
 =?utf-8?B?WnNiajQ2cEk4RmZSSndqcG1Yd3NGV3FtRFVNTENraWVHM2pLTXNNcE5jSDhQ?=
 =?utf-8?B?SWEzeHJDeWVqbkdHaXlXQ2ROT21Wb2xKamVPcG1UNVc2eUFnaVp0aVNDdUJh?=
 =?utf-8?B?RG5FMkw2elFnK3ByZkJMQ3gxTzg1dndLSWlTRUxMUmIyd2lzYUZvaFdVNnRV?=
 =?utf-8?B?MkhDWjlydzE5MXVmT3hINE1NQzBWWmx4YXBkTXRhanRzcXFrcGR0TWl5MCtG?=
 =?utf-8?B?czZMNG5sSVNlL01aNUQ3bDFiOHphWnhPZHIySmhnck1PL2FCZkNFTXIyazdV?=
 =?utf-8?B?SElPdFpaeWd2bUpwczdxcHAyUDYycmYxZG0vSXBoWXl4eGpsSG85ZHhGV3lS?=
 =?utf-8?B?N0R6Vk5nUE5GRUZ1L25ScDlzemNHeVN4Y2Uvbjc0c05XSUllcENVd05PQjNV?=
 =?utf-8?B?SFlob0FPYTRBbzlURTFDUWMzcVZucy9rME5sS1pPZ0g5dDBXMngra1JXY3RD?=
 =?utf-8?B?TVBMOHVHVHdYNG5MZmI3b0hpcjJtNVQ0bEZSYVkweCtnVWYzMUFvek4yMjNm?=
 =?utf-8?B?ZVNlM1oxdG4rNllHekcyd3dhTFNHZkhUOEJuKzF4dDJkanh6UnFkYmV1cTMv?=
 =?utf-8?B?Z3lPUWRvQXUvMFJ5OUJONXhwTDNCOFI2YWtFYkZGWGt2NHhrNTE2c2xmc2FM?=
 =?utf-8?B?RmplRjJSNERac3dBNkM4TEkzVE13Wlg0Q2c3cTE2ellnT1NPWStrZUdPek9V?=
 =?utf-8?B?QnVueExlWkEyWUV0N1ZFMjZEb05ldlM1WDI2Y01BZ0UvTUpNS3NrNmdtQWFE?=
 =?utf-8?B?MHE4aDFCOUdKd0RFeXU4cDAxMkRmZWJRNStUTTlIVFF0MDlyMXNmZWFmZytQ?=
 =?utf-8?B?eTRUNkt5bzdHV1VUK1hYSFJKV1VJWjNTM0IwRDBEQnBMWkJ3U3VsYkcvbzRr?=
 =?utf-8?B?M0RMcVBsbDh3eGRTeklzNFZkWmxucFpoaHZzSnNETUYzdXpJMnFycEhhWDlt?=
 =?utf-8?B?L1hTcUFjK1huTnl3WkJpcUl3MzNRT09VYXVoTVF1TmFxUGFNS0N5RDcvc1FO?=
 =?utf-8?B?N2JGeWlwNGZxcmsvZTB1cmlxOXdqa2UyZ2JaamhibWJXWFo1NkVDRDlDZ3hE?=
 =?utf-8?B?VHFkVjJQU2xEZTdXYmVHT3BJNzBwenFUekMyN1hBTVF0STlJWHNES1ZyZGJR?=
 =?utf-8?B?M2d5aEw3S1dyeEJWb3B2K1Y2WWdsTkZmbWZEeTVURDlIb0s0N01nSHNCQXMy?=
 =?utf-8?B?VzcrNDJvNFlwckh1SXNKZUdaOWRacmFzOUJNR2pSMEVwQUp0d0VqbHFxWHNG?=
 =?utf-8?B?UURab29UMmsxSWp0UFoyTDIvaStBV1o0T2d4RkVZS0dNMGhOcGdFek00d2Jx?=
 =?utf-8?B?Q1d3NlJTbWozTlV4MTAxa3BvRG53eTV1ZEpmb3ZWTGFWUWwxb3hBcEFjeklT?=
 =?utf-8?B?NnJDMFE1Q1p3S1hLdUZhUEcxaFg4UWZrZjJSRXI4QUp2RWJYVmFjWlFvbGcz?=
 =?utf-8?B?YVJmbkJ5di9FMGJHZjdEMmdTL1hSQWVuUE8xRmJGQktPcXU1enRnNUZYVGkw?=
 =?utf-8?B?WU1iVmVIb21HT0krblVuUU1oeGc5Wmp4Q0VVNllvQU1NcmlRU0VxdGZWVCtX?=
 =?utf-8?Q?T8HxGpH/v9A1V3IKwt?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: eIWpSFNBJ88w/yPUUlXFrr/VIWUBmYMiihDg8DiInmM9H8N62TyrYg8IE+A98J1ijiV82hINpaTz+dQqahossTta/tS52GuvyJ2vNoP36FNhtfX+px9nKhW8eKUCPE0bzuHR2BheNgbpBAdZXhTyTi03n7xSLzRR0BoNi7XJvOjrkUcYRfEeesu4rluiLD74ryb9umDq0N5ChwK5A3FToIgnxhrbL7OKtAHXhO0B/ZNPeQHbg5IHa+GKTqr5M/eH4NIm0lPqoSj0wx0zEOor6uNOYB7OgNsyL5PJpYfKUz8P2MyRa5MV4TdCo1w9Q+LAKzqov1cSEEfV8JvfJ3jTlA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 303d1aee-0fb3-47a2-fcb7-08df54351eb7
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 07:38:43.5157
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: frrAZ7C2ZuUV2rf38ZJ0V+9YHUZRdN0CFbf2NJfCIL4dk+4W597z/kwfhVmzi5hkcWgG0yYrJO/ImCb92Vc6kA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB7461
X-OriginatorOrg: intel.com

PiBGcm9tOiBFZGdlY29tYmUsIFJpY2sgUCA8cmljay5wLmVkZ2Vjb21iZUBpbnRlbC5jb20+DQo+
IFNlbnQ6IFNhdHVyZGF5LCBEZWNlbWJlciA1LCAyMDI2IDI6MTEgQU0NCj4gDQo+IE9uIEZyaSwg
MjAyNi0xMi0wNCBhdCAxNTozMiArMDgwMCwgWHUgWWlsdW4gd3JvdGU6DQo+IA0KPiBJIHdhcyBp
bml0aWFsbHkgcHJldHR5IGV4Y2l0ZWQgYWJvdXQgdGhpcywgZm9yIHRoZSByZWFzb24gb2YgZ2V0
dGluZyB0byBza2lwDQo+IGFkZGluZyBLVk0gc3VwcG9ydCBmb3IgZWFjaCBuZXcgdHlwZSBvZiBk
YXRhIHRoYXQgbmVlZHMgdG8gYmUgc2h1ZmZsZWQgdG8NCj4gdXNlcnNwYWNlLiBCdXQgSSd2ZSBz
dGFydGVkIHRvIHdvbmRlciBpZiBpdCBhY3R1YWxseSBtYWtlcyBzZW5zZSBvbmNlIHlvdQ0KPiBh
cHBseQ0KPiBpdCB0byB0aGUgc3BlY2lmaWMgY2FzZXMuDQo+IA0KPiA+IFNvbWUgaWRlYXM6DQo+
ID4gPT09PT09PT09PQ0KPiA+IC0gT3B0aW9uIDE6DQo+ID4NCj4gPiDCoC0gQW4gbGlnaHR3ZWln
aHQgdmlydGlvLW1taW8gbGlrZSBkZXZpY2UsIGVudW1lcmF0ZWQgYnkgQUNQSSBvciBEZXZpY2Ug
dHJlZS4NCj4gPiDCoMKgIEl0IHN1cHBvcnRzIGFsbCAiZ3Vlc3QgcmVxdWVzdHMiIHRoYXQgR0hD
SS9HSENCIG5vdyBoYXM6IEVhY2ggdkNQVSBjYW4NCj4gPiBpc3N1ZQ0KPiA+IMKgwqAgZ3Vlc3Qg
cmVxdWVzdHMgaW4gcGFyYWxsZWwgdmlhIGl0cyBzaGFyZWQgcGFnZS4NCj4gPiDCoC0gQ29uY2Vy
bnM6DQo+ID4gwqDCoCAtIFRoZSBkZWZpbml0aW9uIG9mIHRoZSBkZXZpY2UgaXMgdmFndWUsIHRo
ZSBhcmNoaXRlY3R1cmVzIGRlY2lkZXMgd2hpY2gNCj4gPiDCoMKgwqDCoCByZXF1ZXN0cyBnbyB0
aHJvdWdoIGl0LiBObyBjbGVhciBkZWZpbml0aW9uLg0KPiA+IMKgwqAgLSBUbyBtaW1pYyB0aGUg
bmF0dXJlIG9mIHZtY2FsbHMgd2hpY2ggZXhlY3V0ZXMgb24gcGVyIHZDUFUgYmFzaXMuIEENCj4g
PiDCoMKgwqDCoCBkZXZpY2Ugc2hvdWxkIGhhdmUgcGVyIHZDUFUgaW50ZXJmYWNlcywgc2VlbXMg
d2VpcmQuDQoNCmlzIHRoZXJlIGFuIGV4YW1wbGUgdGhhdCBhIHZjcHUtc2NvcGVkIHJlcXVlc3Qg
d291bGRuJ3Qgd2FudCBLVk0gdG8gaGFuZGxlDQpleHBsaWNpdGx5PyByZWFkaW5nIHRoaXMgSSBm
ZWVsIFNlYW4ncyBjb25jZXJuIGlzIG1vcmUgb24gcGxhdGZvcm0gc2lkZSB3aGljaA0KaXMgbm90
IHZpcnR1YWxpemVkIGJ5IEtWTS4gDQoNCj4gDQo+IFRoZSBuaWNlIHRoaW5nIGFib3V0IHRoaXMg
aXMgd2UgY291bGQgcHV0IGFsbCBmdXR1cmUgR0hDSSBjYWxscyB0aGF0IGdvIHRvDQo+IHVzZXJz
cGFjZSBpbiBpdCB0b28uIEhvd2V2ZXIsIHdoYXQgZ29lcyB0byB1c2Vyc3BhY2UgYW5kIHdoYXQg
aXMgaGFuZGxlZA0KPiB3aXRoaW4NCj4gS1ZNIGlzIGEgS1ZNIHNwZWNpZmljIGRldGFpbC4gV2hl
cmUgYXMgR0hDSSBpcyBzdXBwb3NlZCB0byBiZSBhIGNyb3NzLVZNTQ0KPiBpbnRlcmZhY2UuDQo+
IA0KDQp5ZWFoIHRoYXQgaXMgYSBtYWluIHByb2JsZW0uIEknbSBub3Qgc3VyZSBhYm91dCBhIGNs
ZWFyIGJvdW5kYXJ5IGRlZmluaW5nIHdoYXQNCm9wZXJhdGlvbnMgc2hvdWxkIGJlIGluY2x1ZGVk
IGluIHRoaXMgbmV3IGludGVyZmFjZS4gSWYgdG9vIGdlbmVyaWMsIHdoeSB3b3VsZA0KaXQgbm90
IGludm9sdmUgdG8gYmUgYW5vdGhlciB2aXJ0aW8tdnNvY2s/IElmIHRvbyBzcGVjaWZpYywgaXMg
aXQgb25seSBhIEtWTSBkcml2ZW4NCmRlZmluaXRpb24gc28gb3RoZXIgaHlwZXJ2aXNvcnMgaGF2
ZSB0byBjaG9vc2UgR0hDSSBldGMuIG9yIGludmVudCBhbm90aGVyDQptbWlvLWJhc2VkIHByb3Rv
Y29sPw0K
