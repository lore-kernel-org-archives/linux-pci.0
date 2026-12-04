Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796425164;
	b=z/UBOXCTVXFwS/Z7GQgm1azPRmVcb2dZi7Dc+wXFtACNhqNNNXUQofFYH2fcUoJ+xcEy
	 iSnSwUcuTAVtXxKhWMvqE9g0+K7THVhBXq7GitxbA3psT7s0CSPfaqwHs/6uREHkRqusT
	 Wp/4biusuYW8Ef8krkmdC2YQpiysH1vbPyYvs9Nww+6pFi3FmjkZf0g7S8N4t+u6IjahA
	 347S069JiFlD5as+J7XrLjJD4pyovdiIh0vieO7tMk58FT857PWTHwLt287IqeOFMUfAk
	 74Tn+wxMF7lGHMN/W2aSbyplEz4pj3RZ4pOjmiwVN1CmjsB4+dEHj2dTja6ad2+OuUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425164;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:user-agent:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=AgRHB57mmIwmxtNcwXDbw2qatJwb75pEopLVVv2QukU=;
	b=cGZ6giSJ3USSD4NDZhSnvSoTTA9JdA0XIU9pRGbu5SnfyPrSPFdub/8QWvHoLI+NsMjb
	 C0AUkhKq3WaPwbyeP0h+K3KJAIi3Us4PdtvgUpuklu5bNkSP/a1SUU55wdM8lBhvTZW7N
	 T1jncFUy/q17Xd+CUcHJmhev7HBgUIf2DYkMwq4iJGNrTLj+emosvQYj3LVpTCzDJ4Cd/
	 pChAurrZXgxTir7TvYEu8LBHpk9GHl2ygkgNNdaXaUgCCpQDVB1+Ae0OUBVEsB8uXfd1F
	 7sj5gM2O0JhbS/mk+HnCKqeWI8K2C+YHiTp4FFXIWdv3uxgifNQ1IS4n4BVtU/gM9lA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=doNiOvFw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8C8606A322;
	Fri,  4 Dec 2026 22:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C8C8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=doNiOvFw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796425164; x=1827961164;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=AgRHB57mmIwmxtNcwXDbw2qatJwb75pEopLVVv2QukU=;
  b=doNiOvFww+xTAAvTacRhUhIutRezNfBciJ1oDrEpgZE+xnjPcuz2u5bA
   0d2E7b/wsfnmTK1Z9vpDsaTgm4npfXTRJZ5RpAcbZwPiTgjgPBdOfhhcK
   G3SO9uyLbfCXR/8+sW4G9o+yz8HuW2bnsM8LzXiQfaMJXqJw0fYWYXmVj
   KGt4hAx0n1TshAOc9ndbeQXWgI43CZrSA9Pdi4YCXwkM80Ipx0EvqNKHI
   MFJLR5hBfHVLWHOyqG/leXaTLDMl1B2hGyqXbulXcH6nSYnSUvjWo8HFM
   vTZ+CLcesPI78daxBJUvxzZ+Egm4812hMp3+8zOo0321WXGj8oBLwkQrs
   g==;
X-CSE-ConnectionGUID: uwzX4vajRGW1YhXfHUIY3w==
X-CSE-MsgGUID: f+bzU9AARUiXYpDe1G0TUw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5340830"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5340830"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 14:59:24 -0800
X-CSE-ConnectionGUID: 2dAtO/DGTayXBozx5m93Rg==
X-CSE-MsgGUID: EwcL025mTlOzxeauSJr/fw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14213437"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 14:59:23 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 14:59:22 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 14:59:22 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.70) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 14:59:22 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YWeH/aTWYJLASWelhhkUqx6mzeU34BgRYXse6F7770DOscZCOAh2kIcuEOIxToVMQYdeMGxAH5oDDecCS8j+NJ8ghy/yUOIHz80rOg/1KMYpUuh9EIhlrb6/otMKCAe6AkAnPfWuVs6S/mnpd1KoBG4m5AKd6IHU8ycP2sqckJ/Q6ERF0me2cWkrSZepxSxN1pPmd1wc8oLpJP69YQLGIXIDzyWvi0BtkSw9ZI84QW0nARxfBTSNnHKMiIBsUHMK+NiryXNmhHaNHOtiPWWLjrJSnI6R7YSHgZ44twaxM8bddqXtzNyrFAnqlKfpcLMhfuf6G61I5NkYRYNrs4tD+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AgRHB57mmIwmxtNcwXDbw2qatJwb75pEopLVVv2QukU=;
 b=tAnclFNDF/2gK1u49ERYlE3PL1unOcQM49qdjP/cVKfaTTE6PtOiU8eNSwlrvEJy4/ITc3XhWU/RSt/OIPM5XetCAmfhvl3snCOIed3DC0HBpNKW1Xtsa6W8o0xfkK/iG+QQgbbONO5yc7T1qhA8AsPA9TF9xkc5X/FE8vKds7Q1bAjc9XQ6NVlrNF0l9ch1l9+xTPY9hUQaWqll+mKbvPCqZYT7corEjLW4RonwMYdxGu6TiqUfA1FETsziVpOJCzIVTyafG0BYuFkmu3/pG66rfu+sdUVJWOxcF8M/4wsGVDkVDVdL8JNdpfrzOlUTTA91lRxQE08u+iThVMIv+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by DS0PR11MB8231.namprd11.prod.outlook.com
 (2603:10b6:8:15c::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 22:59:18 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 22:59:17 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "jgg@nvidia.com" <jgg@nvidia.com>
CC: "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, "Li, Xiaoyao" <xiaoyao.li@intel.com>, "Yao,
 Jiewen" <jiewen.yao@intel.com>, "Reshetova, Elena"
	<elena.reshetova@intel.com>, "kas@kernel.org" <kas@kernel.org>,
	"seanjc@google.com" <seanjc@google.com>, "Xu, Yilun" <yilun.xu@intel.com>,
	"pbonzini@redhat.com" <pbonzini@redhat.com>, "Tian, Kevin"
	<kevin.tian@intel.com>, "aneesh.kumar@kernel.org" <aneesh.kumar@kernel.org>,
	"Fang, Peter" <peter.fang@intel.com>, "Gao, Chao" <chao.gao@intel.com>,
	"Duan, Zhenzhong" <zhenzhong.duan@intel.com>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>, "yilun.xu@linux.intel.com"
	<yilun.xu@linux.intel.com>, "aik@amd.com" <aik@amd.com>, "x86@kernel.org"
	<x86@kernel.org>
Subject: Re: [RFC] CoCo: Use MMIO-based protocols (instead of vmcalls) for
 guest-host talk
Thread-Topic: [RFC] CoCo: Use MMIO-based protocols (instead of vmcalls) for
 guest-host talk
Thread-Index: AQHdg8MmpaHSvNikhE22H4I8bdt/HLdNLf4AgAAJqQCAAEb+AA==
Date: Fri, 4 Dec 2026 22:59:17 +0000
Message-ID: <616f16b56951162d789f20e23b6780e19e609f59.camel@intel.com>
References: <axJscptf4J1BxIF7@yilunxu-OptiPlex-7050>
	 <ac8a2fc285baeff816d2bd72aa4eeb84e6103a54.camel@intel.com>
	 <20261204184510.GG1691862@nvidia.com>
In-Reply-To: <20261204184510.GG1691862@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|DS0PR11MB8231:EE_
x-ms-office365-filtering-correlation-id: 65e664b5-c9ea-4620-d143-08df525a39c0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|7416014|11063799006|4143699003|6133799003|18002099003|38070700021|56012099006|261102123227099003|10067099003|261026140227099003|261022105027099003|261022075727099003|261026121527099003|261028144727099003|261021121427099003|22082099003;
x-microsoft-antispam-message-info: /bFECsEIV0VMUj5gv3ZYKtIvEFX9fkPDi5kYo0J66lEM/X0OWmfM1Rds7JY/Gqo6VM181hoGYz8nKb0FPO7qxmam+wT8EpI/PKfLrfH0iC9LpEGDGsxOslleU9jUp952HkAdEbTwyme8w9took2UPZzXKQtjkiVwFNAlxqOxrKN2y3jlgRuj9KCF2Vc2YUaVxlFbhFgoC/x9Oatpi/R62m5EEpC3FLsZoSQv/74DeUDwqqhiDtoUK59FaeRSY0KGA32ERzXYXcGCJDxeXMUImSxyLeWmmkWHD11dwra3R8dHhghLb1j3c1hakJhdFn5qLOmC92Hw1BbPTRh+SB6y+o/zRTh6Ko5rdIHvdQuduu50fX4RfAsbph/kOm6dQfH2l3CeZn0ZdvEYlp20j8yUB2Jzb1vxev6BMTOCpcywNK+ykcF7LVbFVwBjfOjiUPTm7Qv3pTdJJihDIO5ycJVy1zybbBO+/b1hW73tqhG4K4+icMe+9h5koZd/wOjWFg7dAm99kx6ZoWrCtjNsOHbhi0lOHMH0Ik6LhLlXBS7QfxJT7uocxYuYfVFcR/PzKf9IV4PNWrl5jelj4PBhJM57m6AVgR7Lm5c2ZkykradV8vn/hewUaMKH/l3kodG2Ixs2Z4H1cAGg/lGOfUeC18QqARPpByIo+BwqYsBC1hLZd74KnrnhpSVzCC/wyOrj30Ky7DgocqlSSGdNzpj1DUUsYsDFf/hU3EEOWlXTlLiNEg8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(7416014)(11063799006)(4143699003)(6133799003)(18002099003)(38070700021)(56012099006)(261102123227099003)(10067099003)(261026140227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261028144727099003)(261021121427099003)(22082099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MHNHaFdsaFJMaUtuTldBdlZ0TlRHdnJ4V0ZJT05NMysrSDdjSDJLQjJtdWZp?=
 =?utf-8?B?NTlPYk5vYndxYXBoZHpJRHA5bWdtSGxGdlNkTmJTRUkrZy9CRVIvNVlkSzFQ?=
 =?utf-8?B?VjdnZEZHWHBrNFBsSHpvbFJkK1EwNDJXQzVRNGwxZDd6dDh0ZS9KV0hvVWc0?=
 =?utf-8?B?YlV1YzVHdzk2Y2VhdkhRNEM0cW10MDFwM0ZBSVlKNWcwaGRwV3dGcW0rTkhm?=
 =?utf-8?B?TEVkbDVxbW9JS1VYT3JkckxVdHFYUHNmaEU4dFdBa201TW9YRVhSUmNnMGhQ?=
 =?utf-8?B?SG5zUHNpWGxRb1hNRFV2RGJodTF4MW1CaWYwRk5EMTl6UDU0RGtjTzdNQzFB?=
 =?utf-8?B?OERObzYvU21ZY0NjNzVkVGFlWFA2RWkzTHoxSGFOR1B6WkNpNC9uaXZCQVZN?=
 =?utf-8?B?QWRTZVI3bW5pOG9hdkJCckFMbFhZbkhsMmljb2RqTGFFZWRqNEI4MFdwMXJJ?=
 =?utf-8?B?VURDNXVFc2E2VlkvaW9HUGY2YjJjTWhLU2JKNEk5SmpwQ3F1UnBGUEpESDVv?=
 =?utf-8?B?bjNwb3BLWDBPNXE4eDJGWDkwSzRQUnhRN295S2pNeUtuQ3dRZ1FZMFIvQnFa?=
 =?utf-8?B?MG5Cb3VCTVRhY0xUSHh4ZzQzRFlOV2VuWjZqNERjMlF0Y2dRWGswSHN2Z3Ey?=
 =?utf-8?B?UHcrVDFDb2w4dWxqWW8yMks4TGJaOGd3QlRudzNSdjhrNkppRENlK3NlbTh6?=
 =?utf-8?B?UlM5RURwamFYQ2lQSGM0bldzdEo4ZTh5V0lmQWkwWVJhdnc3OURCaHB0dUl2?=
 =?utf-8?B?NTZTQ2NjOUs5Rkx1d0lJeVlKc3RMWUZYcmtPL1hBSURYVExMMXdCcmxFTitS?=
 =?utf-8?B?NFZtVUlibDJmOWlDajVITW1uVmloS3FOelFyMGdGeXR6a3ZIci9IQ2lwb2h6?=
 =?utf-8?B?YmpRekZuUlBLMXJZRWkrNXlDQVptNDkvUUQ5ZHVaMGhrRW1TbkQ4Zmh0bkdV?=
 =?utf-8?B?cVMzS21MdVBoK1hWNWs3MDhaZ1lQbHJzbU9mS3pUdUhFdXZaU1MxYzhiaWgw?=
 =?utf-8?B?cDVOZS81TXdWY21zdUFOcUJua09VUk5teloxQm9qQzFua0l0RHQrd0drajdo?=
 =?utf-8?B?SHJHRytoR0JUQlZoVzFRajIwclBoNW1SUE5Dd2lRMDZEVlBVNFZBR3p3RTQ0?=
 =?utf-8?B?OVNSVnZYVlBZUU5nRDUzS3JFaXdBOVpyNGdzOTduQndNRk96VGtneWp4eWUx?=
 =?utf-8?B?ZDRkTE5Rc05INHFlRmpIS2FvVXVjTWlTZERDcTUrcm1naGM0UzY4emlVOHZq?=
 =?utf-8?B?MU1ld1NxaFI4L2hObkFUNzRFUUR0OFdUNDN4SW41MDhGVjdNQUxPOG0wd2Zw?=
 =?utf-8?B?MmdHanRpak51SWMzQmVYK1U3cTgwWGdJUWNzdVZKM0c1RWlFQ2FLYUZnNTJr?=
 =?utf-8?B?NmVHMWF3SGJXN054cnl3MlRmaVIrWUtvZ1lvQmVZOGw3VGcyT1NNcWkwYlps?=
 =?utf-8?B?Y01OSXdpYjU5SDlxeTFxOThZZFpENlMvR0hZRDk2TTJ5bm1IZVpjZTRNWG12?=
 =?utf-8?B?ajRQcElXUEJ4d0FqSmkySjE5bFRVZkhFMmgrRW91UkNNYVlqV0JjV3BWd3J5?=
 =?utf-8?B?Z0lvNzlQbGZ4bUZSZ3lEK2ZOcTNvK04zMkFJRWN1bU5La29sTklBeW82WEQv?=
 =?utf-8?B?ZjRHNG12YWhFZzByYVRHWVJsNU9OZDM4dU0vc0cxZkFZMWNHVFZXQ2NsVkpJ?=
 =?utf-8?B?RUUzdnZ2REdvZzBlMTVQWnIyZlFaTzVWdVNwNjlvaU5KWlNlWlJXeGJwa08w?=
 =?utf-8?B?K3p3YTRaQldiWkw4R21VdlZxcDcrR0Q4dXVvRmlXaTR3UEhNNEY4WWU1WVg0?=
 =?utf-8?B?bnN2K3RYSnhsbFdMcm4yUmVFT3NLQnpqaVhmZUpSK3VITG9pWENsMFdpcE9r?=
 =?utf-8?B?bTBOK3l2RENVeXRsaTBBM1N0bGVXNTU4RDNyc2hENTA3Z21JUUhmRlkrTE5y?=
 =?utf-8?B?emNLUjQ2YXJqNm1lanVQTkZNUXFkeTB0WUtlK29QRHJ3b2RGWU5pK01qd2ZK?=
 =?utf-8?B?VjJsVzc4a2JPbjdCUDc5UnVBbmJpWnZkMFJVdHdrT01uUUhJaTRpWkJFb0w4?=
 =?utf-8?B?SnJ1QUVuSGRITk52dkgxWFl3ZTBDdWZrOWp6V241WnUyN1poY0kybDBFdjZW?=
 =?utf-8?B?QXVoc3g0SEk2cDJnTThJZUszdDgvd1lHMWRlUmJLdjhMNVNwbTdqeVVwRUNX?=
 =?utf-8?B?L3lsSmJURUZmL3UyQVZhcFJkUExyZEFuRnQwcTl5U3hkTC9kTXhzemRhY2ZZ?=
 =?utf-8?B?WTVyUnIvOUdzcWJnazh0VmtqdzlYMFhoRWJGZ05WbHBOVEZYMzEyWkl3cDNL?=
 =?utf-8?B?ZDM4VTNqeGZLdUtIbk0wRjVWTGd6OGZ1ZThqMndrcGZhT2twNExTbUZtTVhm?=
 =?utf-8?Q?LYqq7sKxnliNrqck=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <D3CEBE1319C63F4082D39F789A8B46AE@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: KLEHlXIu52Df/+PcdXjnWKVBbAO1FMwOzKl+hZvkMP5w1XVWfY2YnomeZ3pIZGFBFQRx13ztiJMf9DK5MsNVq1winy1Kuvfz9ZdMe+Q6g42R9r+Dj5Hs2aSJ9y4pDiyUW6B56hrwUibB6gJlHGY2d7CihTgy+NsaEGge2p2tPdy2577GGXCekg2QyryLT2gCgjFiPi0HfRo3CVS08DsTGyMSwCeTeEFf3YvNX+pmUjsHZQjzUp5KV9YkHaGv0uOIwati2xLnllPdQrfg9tBGPAs/xlALmrYB+9MdA3xs5auEFsl08GNQOvmQDULU7PifcpmmgSX23TP7sjQWDqSzyg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 65e664b5-c9ea-4620-d143-08df525a39c0
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 22:59:17.9218
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: R5DVhY/IXvXLe3tgOEzRcdIdDkQQ/XvwjE7zskXNnV/byCTld4iifrcxflMkeJy3IpiHSYpFW4ksuKZXhmloGa0179MgS+aA6Z7FwEno45I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB8231
X-OriginatorOrg: intel.com

T24gRnJpLCAyMDI2LTEyLTA0IGF0IDE0OjQ1IC0wNDAwLCBKYXNvbiBHdW50aG9ycGUgd3JvdGU6
DQo+IE9uIEZyaSwgRGVjIDA0LCAyMDI2IGF0IDA2OjEwOjM3UE0gKzAwMDAsIEVkZ2Vjb21iZSwg
UmljayBQIHdyb3RlOg0KPiANCj4gPiBXZSBleHBlY3QgdGhlc2Ugd2lsbCBuZWVkIHRvIGJlIHBh
c3NlZCB0byB1c2Vyc3BhY2UgdG9vPyBTbyBhdCBsZWFzdCBvbiB0aGUgU05QDQo+ID4gc2lkZSwg
dGhlc2Ugd2lsbCBlaXRoZXIgbmVlZCB0byBnbyBvdXQgd2l0aCBvbmUgYmlnIEtWTSBleGl0IHR5
cGUsIG9yIG1vcnBoZWQNCj4gPiBpbnRvIDctOCBpbmRpdmlkdWFsIGV4aXRzLiBTaW5jZSB0aGUg
c3BlY2lmaWMgVERJU1Agb3BlcmF0aW9uIGlzIGVtYmVkZGVkIGluIHRoZQ0KPiA+IGRhdGEgaW4g
dGhlIHNoYXJlZCBtZW1vcnksIGl0IHByb2JhYmx5IGVuZHMgdXAgbG9va2luZyBsaWtlIG9uZSBi
aWcNCj4gPiBleGl0Lg0KPiANCj4gWWVhaCwgYWxsIHRoZSBHSENJIG1lY2hhbmlzbXMgcmVsYXRl
ZCB0byB0ZGlzcCBzaG91bGQgZ28gb3V0IHRvDQo+IHVzZXJzcGFjZSwgdGhlIFZNTSBoYXMgdG8g
cmVsYXkgdGhlbSBiYWNrIGludG8gdGhlIGtlcm5lbCBvbiBhDQo+IGRpZmZlcmVudCB1QVBJIHRo
YXQgaXMgdGllZCB0byB0aGUgdmRldmljZS4NCj4gDQo+IEtWTSBkb2Vzbid0IGhhdmUgZW5vdWdo
IGluZm9ybWF0aW9uIHRvIGZvcndhcmQgdGhlc2Ugb24gaXRzIG93biBhbmQgd2UNCj4gZG9uJ3Qg
d2FudCB0byB0ZWFjaCBrdm0gYWJvdXQgdGhlIHZmaW8gZGV2aWNlcywgb3IgaG93IHRoZSBWTU0g
aGFzDQo+IGxheWVkIG91dCB0aGUgdlBDSSBidXMgYW5kIHNvIG9uLg0KPiANCj4gSSBmZWVsIGxp
a2UgZXZlcnlvbmUgaGFzIGFscmVhZHkgc2V0IHRoZWlyIGd1ZXN0IHNpZGUgc3BlY2lmaWNhdGlv
bnMsDQo+IHNvIGl0IGlzIHVubGlrZWx5IGF0IHRoaXMgcG9pbnQgd2UgY2FuIGp1c3Qgc2F5IHdl
IGRvbid0IHN1cHBvcnQgdGhvc2UNCj4gaW4gYSBMaW51eCBoeXBlcnZpc29yLiBTbyBhIG5ldyBt
ZXRob2QgaXMganVzdCBnb2luZyB0byBiZSBhZGRlZCBhbG9uZw0KPiBzaWRlIHRoZSBvbGQgb25l
cyB3aXRob3V0IG1ha2luZyB0aGluZ3MgaW4gYWdncmVnYXRlIHNpbXBsZXIuDQo+IA0KPiBUaGUg
dGltZSBmb3Igc3RhbmRhcmRzIHdhcyBhZ2VzIGFnbyB3aGVuIGFsbCBjb3VsZCBoYXZlIGdvdCB0
b2dldGhlcg0KPiBhbmQgbWFkZSBhIEd1ZXN0L1ZNTSBtZXNzYWdlIGNoYW5uZWwgd2l0aCBzb21l
IHN0YW5kYXJkIG1lc3NhZ2VzIG9uIGl0DQo+IGZvciBldmVyeSBpbXBsZW1lbnRhdGlvbi4gVGhh
dCB3b3VsZCBoYXZlIGJlZW4gdHJlbWVuZG91c2x5IGhlbHBmdWwgdG8NCj4gdGhlIGluZHVzdHJ5
IGFuZCBncmVhdGx5IHNwZWQgdXAgdXBzdHJlYW1pbmcgYWxsIG9mIHRoaXMuDQoNCldlIGFyZSBs
b29raW5nIGF0IHRoaXMgZnJvbSB0aGUgcGVyc3BlY3RpdmUgdGhhdCB0aGVyZSBjYW4gc3RpbGwg
YmUgdGltZSB0bw0KdHdlYWsgVERYJ3MgR0hDSSBpbnRlcmZhY2UgdG8gbWFrZSBpdCBlYXNpZXIg
Zm9yIEtWTS4gSWYgS1ZNIGlzIHRvIGV2ZW50dWFsbHkNCnNlcnZlIHRoZXNlIGNhbGxzLCB3ZSBu
ZWVkIHRvIGdldCBhZ3JlZW1lbnQgYmVmb3JlIHRoZSBndWVzdCBjYW4gYmUgY2FsbGVkIGRvbmUu
DQpTZWFuIHJhaXNlZCBzb21lIGlzc3VlcyBhcm91bmQgdGhlIGRpcmVjdGlvbiBvZiB0aGUgR0hD
SS4gU28gd2UgbmVlZCB0byBnZXQNCnNvbWV0aGluZyB0aGF0IHdpbGwgYmUgYWNjZXB0ZWQgZXZl
bnR1YWxseS4NCg==
