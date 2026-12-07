Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796629964;
	b=iMOCdm4KfNb5tLBUXXfMZf1h8dt5jOiPTuRHHN+EPTYMas8IOm+ulOGnPwzS7vc7bFFJ
	 cToA0keKxIu1h7Z1Zt1vEXQFJPYsp1Q3EZxzYPCrGCFVMHd/+zPvBm1HzfqaAWyYjURhz
	 wQm5GWmKn37Po7i911l081b3nJTN9sgfa6PrOHdNVakYIUm1qtNosvNVOWeoCHBRjxlU8
	 xN8uAN6krFtOfQxOI0LRiCPcQJy6GyOlk03nabrP6mMsfBjkvWX1FQ+dcotVSef40yMZy
	 na00ErKyXPJTZqgyNqTmwi+gXkyKxu6GigML0HCSXIYO0UOkScD86Yq19JA9RKOaIqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629964;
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
	bh=zjrmKll5rMoUIhorTb2g7wmvYyav7grfaCj1RF0gj6Q=;
	b=4kGM8RuVMCLBToB9Lbxe9Gq8IDBupYBy6XEwis/M7TWFdb4lXRUIXXkUnK1TA7zNK8H2
	 tAMlhs3/wgg30E748bxQ27FkZrpRj1DtJ6pcuVT3BpgANw1JaSxEJyjEyPNhMNatCdiSA
	 pR4R7INr4Y6yyXlIAf1jHARW4McilvVV8Dwbxhb3+jozgpvElLcKDoQ0P5Qf9x2uU9bVO
	 J9KQEu2xqNEktTCuukbduF5IPCBAjxjdlQtmTB0+1jHRa8duoVjdKS+psrG3YzHIAgBCY
	 jy8UPogeggOFZd33cdL+bj7QNPdmQR4b2tv0IZBtuZDs2cz0RaaDBBmtAX4FFpr3a9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ijixNjrt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8992F606A32D;
	Mon,  7 Dec 2026 07:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8992F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ijixNjrt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796629964; x=1828165964;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=zjrmKll5rMoUIhorTb2g7wmvYyav7grfaCj1RF0gj6Q=;
  b=ijixNjrtDJD7r3A/83rSZLS75BE4LZ9q9tO+hfoX2UiJYedVw0hm/wGf
   TIWEvQH+sdq11uZHy44JfLfK6MArXrUMvKRxDsiAr0OchG8N1T+/puh+s
   tH+IU8p7zEe28z2MHkAdStn4Ascy8J2amorZa4D9fYjbV0/Jqcx5U/K5R
   ZhFCAFF6fFvvQAWVwiywmvHZ+Ipz0QQgpxwpWDLeYA3+3sxz7QxOWASGF
   lDmBsYpRYVF3LtPq2WsuvYqUA+45oNO9tO1XQgc+l3KbGdBX3XRWyNxCh
   LCW+fFynCzrlA4h9274owWqXoDxFYPZ2rO2thB1fL2LQgHOnK4L8FnGMH
   A==;
X-CSE-ConnectionGUID: S5WUqb3pTACLkDvrapBDhg==
X-CSE-MsgGUID: DpakMqh4Tmm5OrY9zlz1pw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5544108"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5544108"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 23:52:44 -0800
X-CSE-ConnectionGUID: lbm4xY54QxOEZNoZbXQaSQ==
X-CSE-MsgGUID: zaO5ljH0RFqKbj03RIc8Vw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14971721"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 23:52:43 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 23:52:42 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 6 Dec 2026 23:52:42 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.65) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 23:52:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RaNDpRpddk7k8pw8GOwKvwMWKyZ57zyAjtxn9+Lf309MioTCyieq5o1flfuTDpO1P4Yd8DHtqapBHr6nhwOp7vPWInPV0Gt8tyuTGcLHj0AN3UrABYe/Wf0peT2+9ZZmAr1w6OSPrnk/WC3PVDWnMDTnipclS4WPva2p13oWaOroKGvgC8I9oWfBmUg4JxgUY1I6s51Bb9+XhVzUb2FczdOO7m9e+TmH8uWw67XdgE7KjjL+gdT4ZiPdsaCSHb7eWeYJsWYfVOQSWBlnOaAhJ/YnIgte9rlIFJC0KFbMFODQwCWHBimunP1UVuNL4/Sfwq98leufCLaOlutLgNd0fQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zjrmKll5rMoUIhorTb2g7wmvYyav7grfaCj1RF0gj6Q=;
 b=r/63N9XjKQ4Yt3XIky+MD1RJ3bK/L8lk5GEBIL0c3viXqd/4EQ+0SoCMYRC5mS7u3mxMXqpAq8Hs8LGqo1MAjDCcSVFrByfGf1NEM/pIbnXvHeljCbVhpON/lpNcnIpiuu53JM8TmvKYACaqi5EdVUlPp8d+BUoW5RtDjk+xsan/Pz+mi1q/conKTt/sUq/n3TZzGY/aMiLAXDXy+bz/WJJMff88TtJYWBkuGengoDmDFHaVyy/owk9SN1Tl9PsnEgDeSg+lTC/m4dd+sLBARYu1EcyNHWStlWQ/AXuP6PyHPoTxrfnnnwJ6I1uAMOagdMXhOwZ4EGOqMC2lOEcJpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by SJ0PR11MB5792.namprd11.prod.outlook.com (2603:10b6:a03:425::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 07:52:38 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 07:52:37 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>, "jgg@nvidia.com"
	<jgg@nvidia.com>
CC: "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, "Li, Xiaoyao" <xiaoyao.li@intel.com>, "Yao,
 Jiewen" <jiewen.yao@intel.com>, "Reshetova, Elena"
	<elena.reshetova@intel.com>, "kas@kernel.org" <kas@kernel.org>,
	"seanjc@google.com" <seanjc@google.com>, "Xu, Yilun" <yilun.xu@intel.com>,
	"pbonzini@redhat.com" <pbonzini@redhat.com>, "aneesh.kumar@kernel.org"
	<aneesh.kumar@kernel.org>, "Fang, Peter" <peter.fang@intel.com>, "Gao, Chao"
	<chao.gao@intel.com>, "Duan, Zhenzhong" <zhenzhong.duan@intel.com>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"yilun.xu@linux.intel.com" <yilun.xu@linux.intel.com>, "aik@amd.com"
	<aik@amd.com>, "x86@kernel.org" <x86@kernel.org>
Subject: RE: [RFC] CoCo: Use MMIO-based protocols (instead of vmcalls) for
 guest-host talk
Thread-Topic: [RFC] CoCo: Use MMIO-based protocols (instead of vmcalls) for
 guest-host talk
Thread-Index: AQHdg8Mnn0qtS2F8zUipIQAiYvNpdLdNLgCAgAAJpwCAAEcAgIADtdIQ
Date: Mon, 7 Dec 2026 07:52:37 +0000
Message-ID: <CO1PR11MB48358BA477E2ABC76613645F8C572@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <axJscptf4J1BxIF7@yilunxu-OptiPlex-7050>
	 <ac8a2fc285baeff816d2bd72aa4eeb84e6103a54.camel@intel.com>
	 <20261204184510.GG1691862@nvidia.com>
 <616f16b56951162d789f20e23b6780e19e609f59.camel@intel.com>
In-Reply-To: <616f16b56951162d789f20e23b6780e19e609f59.camel@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|SJ0PR11MB5792:EE_
x-ms-office365-filtering-correlation-id: 399a7c2f-ab8b-4e7e-4483-08df54370fbc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|11063799006|4143699003|6133799003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info: XVpIIFar7jkeocbbLNgzC4HcSdGVYwCIpZQQDV3qzvLUx9kGtUOL4PszkybrHAFjIhksGPAGc2z1w2LAP4vRSnuOz7sAmWHTbacphz9zbJVN9zzHBeJsvImm0w9kNXKTPZTwfeLorXQCJPMBuL2VDxh9RV2U1rauY6neA6K9a8ZOMyo7VymA8fwjBB2MBfqd7Hzofp4TA8J9s91Cb6pzguMz4oa4rFnBddPTUpfbglrnYcQ/O8nV0H+LXv1OYa3DvmjaqsQwG5TR846Hml2pDQJNgsQTA6A4KkOeTgRVuelEvm+7vnYVqQnzuNxm0831LmWbejc38nawyZWGf0cKvmBfr48nK8bYIVSAWAeLViuEsCJ0e5hhdXGUDHkqgqaMCJlyeFM9OhREpSWc3D9jHJzdUXG0wbGjWqOj5+MuECS4nVFWvnxrGnwCpsECjQCO/Ezw7FPGCKHiOKnnfr1XIVrxPN+r1IMrN8EZj/R3aL0Wn2uBHdfUtOvZxpzzNdnDlRePjqfT7Re9nyVt2FkyZbhripcHdRias2pAFHlOFm6Nwcz0y+D7OauEQXw/1EcSEpnMrW9SlD4kPdHKXvwOSjuL1NBgjk6N8joml6zMb1yAFdkSg0t+z9lqM7NXsT4T57QpJs65Z4ZDxCzp1Z/+ESy8j/svHU6mBUIBum6Til1T6OVx/11mfNRUVTesZ+p38CJXiS+obT49C4tYYCP0xBls+JxMJd/T4lM8UJ8khbs=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?K2psNFhleWZCUWpnZDhmYzJTNnVCQlZzUGlncHM0UUk1S0tkOHZwVGcxakN6?=
 =?utf-8?B?RlhjOUZML2hnNFhEcVA0bzFFMS9rMVVaVlZBMkwzYlpjdGFEdDhXSkI0QjZO?=
 =?utf-8?B?ekxJVWhXSHJNaWtWVkRTczJtTlAxVTEvVkpUVjBmL1RmYnBZSHlMR1IvSGRC?=
 =?utf-8?B?dW5GY2dmdHQ1S1hIRy9SN1NaZE4zend3ZGt0by8ySWtnTnloQkRxQWxXY3dM?=
 =?utf-8?B?RGplVlJwSGhEYmZQWFhkRTRTVFVJWGhmWUx5SFdKSDV2L29uNE9DMDdZM293?=
 =?utf-8?B?eGluRFNvQnV1a3VvbE1nWXJDMVh0eS9nUFdVVHVuVmhzaE1Wb0VNTnN1TlFH?=
 =?utf-8?B?MEtNVjBMK0NPQ3gvUUtoR0p5L1pPa01ORitIWXk5K2tvZkFzY1lQZlZ1QmN0?=
 =?utf-8?B?eHcxZmM4OUhEWkovK0NwelMvdkFDa2g3ZW9xWElZY3ZRbzJIbFFJeENteGR0?=
 =?utf-8?B?SU4vQ0N4cDZnaEtCajNMUzVUcHFYN2RGVXluelp6aDRhdllyMElrdWtZNUdE?=
 =?utf-8?B?Ni9tWVV1czhHc0J4Qks5YlZtM0hWdklYcCtNdm5JUVVmM2MwUi9XTmRDV3J5?=
 =?utf-8?B?VlJhNGM4OGNjSDZCUWZWK1V6ajFWWUQ2SGlPLzdsQTNhK25qd25NQURUN0lX?=
 =?utf-8?B?bUFEQVBJcUdYaW5XcTNuWHZlNFQ3MEVLbmZwNnVYV3JtZVQrZFNBM1c0OTh1?=
 =?utf-8?B?WmhJeHFXbktpYU15RDY4S2NMUHNETUw0MURpbXlXVDNEZ21LYlordUlud0py?=
 =?utf-8?B?eXBQcWJYbnFxUkhORyt6bEowdi96OTF6Z0Y0aU9UUTlMUlFsUXExcEpxNXM5?=
 =?utf-8?B?TkxzVnlsKzBGTWdjdFpCVzd5d2xiZ09SaVN1dU5MTkxBeEdUV1BuUXFwMzJU?=
 =?utf-8?B?U2N4S0IxbklHRFlOQVN5OHNJRno1Z0JWS1duQWtRV0dTOTcraDBEb3lWVXc0?=
 =?utf-8?B?VUk2azJIWlV0VCtqU21qSnZydjgxam9HRUxUaGx2ZGZFL0t6dXFHWXVyamJJ?=
 =?utf-8?B?Q05VbkNGaUh2QWNDdG5FZmtoVWlVZitRdlNvcDJZQi9DZUZtVXo4QU1LY1l3?=
 =?utf-8?B?bkRFcFRJalhsa2RkYWcxU2FoU05RNm1obDBLc1JBM2tMY0pnN2RVN3dDMTVV?=
 =?utf-8?B?VjY4QXc3SVJXclhkRFExRmZ4a1ArUnpYcGJOdjZKcVlnd1M3TXU5RmpuR040?=
 =?utf-8?B?bG5sdHErRzBySHdONkxIQ3FLMXNLOFhpSmh2ZTBNQUNmWXJIV2IrMlpJT2tD?=
 =?utf-8?B?SXVJRENWNjNNSVVLNWEzWHlmK0xQdFZQTmNYZWd6MVNHREZGRWp3WHNwS3U2?=
 =?utf-8?B?Zm1OeW8rU1NWSHBQNHhzaHIzMWxmWnFlZ0RrcDMzUmtRZXE5d2hzM0pZQUxD?=
 =?utf-8?B?UE1BVEJtT3UxNzl1dEZxUzFvL0c5T25WeEJtdlNqQjNiNjc5Z3g5cHlneEMz?=
 =?utf-8?B?TThpWmRmaldKM2grK2U5UXR5RUp1Y2hMcmx5emRyRmlCdzU2bUVrUU16a3pv?=
 =?utf-8?B?RUw5a3VKMyt3aW05Vi9PNXE3blcxR3V1MlhubjgremNldUlvM2dwWFZ3UTJx?=
 =?utf-8?B?dDBwc1dCVmQzblZINmpwL3BZOEJyNnhkRmx5dlIyTyt0WHVKR0U0MWJKQk9T?=
 =?utf-8?B?Rzd2c1ZsV0szcE8zd3MwVm40UEFteVBiS0xVckZRTTkxSWtvQk8vSU1MYXE4?=
 =?utf-8?B?TytsenpJejBmR1o2UmcrSU5TeStkVnlacXZ3QVptWUpDZUkraC9hamRMMjBD?=
 =?utf-8?B?QnJtc1VNbjNHaVQ1QjlRWHVmUDBvcUZMLzl6d2pGRzhidjBLUFdpT3ZlOEJh?=
 =?utf-8?B?c05oTm1DL0NHcC9uMmkxWGtBWWxpUkhHc2tJdWgxcDBMVk1qUVFSZ1B3YXRq?=
 =?utf-8?B?NTR1M2NVY2FkMHhDVC9sc0E0ZjQzRGIvRlVJK216eFVPT0xsTk54NDdrZnBS?=
 =?utf-8?B?d2tmR3lNRzBDdXR2emh4N2loU2tLZUE0bkErRlVzMVhEb0cxcmhOOTQrZHh6?=
 =?utf-8?B?QWh6ektrbm80disyQ0VTT0dFSzFxN3RTaTJ2Q1Y0WHJVbTFnKzFZaGtWbjBZ?=
 =?utf-8?B?RWxiRW1TTGsxblZBdkJiNWZoWFVjSitUTnBCQ3pCWm5VWEh5OE1RVkdrRnVu?=
 =?utf-8?B?a3JWMlF1MGVlUHY1QVVTWWhQanJyczQxMGhOSU9VUHR0b3NpUTZRVjBoV2Zt?=
 =?utf-8?B?cERZZStsVUtXUElWZVFzVTNyMUlveVg4clB5TWVaaFRxdkRPanJCNGtudzEw?=
 =?utf-8?B?ZVQrUDlXMVVIdk1VeXd0VWdDRUVLaUxWYTFsZ0YyajNoRENZcXRqV0NSTjcv?=
 =?utf-8?Q?ZJcm7nRl+9NtV7qH1A?=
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
X-Exchange-RoutingPolicyChecked: F2n0XvYGmHK88d35H40ZGh4x32dE/iHXgUfIT1B1LhxyOVFX6HCRQcr/mGAp0flleryVVSV9xVhbdSrcbcgFNjKmkWA9jw/X3Us/IRk2DpdveaPoOW5DN+4FxQoolS7i7h6fmlPTeODxbqo02zHC4yBX57CEldLeD9hSpxpi9w8wZWbYIBmYf9si9st9xYi8CRjWk5D6z/K8wHWUW6m7LDnnojAqKn4dze3OuHf9MCqqBXLSL8N7ydDJwTh1JtWcYtJBJY9XbNgOz+G9yaKmcsOQHbgpOzuh/EnSLqvE8u1oScKRfw5IqTYDNDdgw9sphugvdtdlIG+ttfFxSOEEHg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 399a7c2f-ab8b-4e7e-4483-08df54370fbc
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 07:52:37.3579
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8H8kwa9AadLDj9Gl+SGGZRWAiqJrOMK+jBYgDVyASsE057m5Zs6QzBDU+5Y9davM31BG4S76Smesf9vW1sTIEw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5792
X-OriginatorOrg: intel.com

PiBGcm9tOiBFZGdlY29tYmUsIFJpY2sgUCA8cmljay5wLmVkZ2Vjb21iZUBpbnRlbC5jb20+DQo+
IFNlbnQ6IFNhdHVyZGF5LCBEZWNlbWJlciA1LCAyMDI2IDY6NTkgQU0NCj4gDQo+IE9uIEZyaSwg
MjAyNi0xMi0wNCBhdCAxNDo0NSAtMDQwMCwgSmFzb24gR3VudGhvcnBlIHdyb3RlOg0KPiA+IE9u
IEZyaSwgRGVjIDA0LCAyMDI2IGF0IDA2OjEwOjM3UE0gKzAwMDAsIEVkZ2Vjb21iZSwgUmljayBQ
IHdyb3RlOg0KPiA+DQo+ID4gPiBXZSBleHBlY3QgdGhlc2Ugd2lsbCBuZWVkIHRvIGJlIHBhc3Nl
ZCB0byB1c2Vyc3BhY2UgdG9vPyBTbyBhdCBsZWFzdCBvbg0KPiB0aGUgU05QDQo+ID4gPiBzaWRl
LCB0aGVzZSB3aWxsIGVpdGhlciBuZWVkIHRvIGdvIG91dCB3aXRoIG9uZSBiaWcgS1ZNIGV4aXQg
dHlwZSwgb3INCj4gbW9ycGhlZA0KPiA+ID4gaW50byA3LTggaW5kaXZpZHVhbCBleGl0cy4gU2lu
Y2UgdGhlIHNwZWNpZmljIFRESVNQIG9wZXJhdGlvbiBpcyBlbWJlZGRlZCBpbg0KPiB0aGUNCj4g
PiA+IGRhdGEgaW4gdGhlIHNoYXJlZCBtZW1vcnksIGl0IHByb2JhYmx5IGVuZHMgdXAgbG9va2lu
ZyBsaWtlIG9uZSBiaWcNCj4gPiA+IGV4aXQuDQo+ID4NCj4gPiBZZWFoLCBhbGwgdGhlIEdIQ0kg
bWVjaGFuaXNtcyByZWxhdGVkIHRvIHRkaXNwIHNob3VsZCBnbyBvdXQgdG8NCj4gPiB1c2Vyc3Bh
Y2UsIHRoZSBWTU0gaGFzIHRvIHJlbGF5IHRoZW0gYmFjayBpbnRvIHRoZSBrZXJuZWwgb24gYQ0K
PiA+IGRpZmZlcmVudCB1QVBJIHRoYXQgaXMgdGllZCB0byB0aGUgdmRldmljZS4NCj4gPg0KPiA+
IEtWTSBkb2Vzbid0IGhhdmUgZW5vdWdoIGluZm9ybWF0aW9uIHRvIGZvcndhcmQgdGhlc2Ugb24g
aXRzIG93biBhbmQgd2UNCj4gPiBkb24ndCB3YW50IHRvIHRlYWNoIGt2bSBhYm91dCB0aGUgdmZp
byBkZXZpY2VzLCBvciBob3cgdGhlIFZNTSBoYXMNCj4gPiBsYXllZCBvdXQgdGhlIHZQQ0kgYnVz
IGFuZCBzbyBvbi4NCj4gPg0KPiA+IEkgZmVlbCBsaWtlIGV2ZXJ5b25lIGhhcyBhbHJlYWR5IHNl
dCB0aGVpciBndWVzdCBzaWRlIHNwZWNpZmljYXRpb25zLA0KPiA+IHNvIGl0IGlzIHVubGlrZWx5
IGF0IHRoaXMgcG9pbnQgd2UgY2FuIGp1c3Qgc2F5IHdlIGRvbid0IHN1cHBvcnQgdGhvc2UNCj4g
PiBpbiBhIExpbnV4IGh5cGVydmlzb3IuIFNvIGEgbmV3IG1ldGhvZCBpcyBqdXN0IGdvaW5nIHRv
IGJlIGFkZGVkIGFsb25nDQo+ID4gc2lkZSB0aGUgb2xkIG9uZXMgd2l0aG91dCBtYWtpbmcgdGhp
bmdzIGluIGFnZ3JlZ2F0ZSBzaW1wbGVyLg0KPiA+DQo+ID4gVGhlIHRpbWUgZm9yIHN0YW5kYXJk
cyB3YXMgYWdlcyBhZ28gd2hlbiBhbGwgY291bGQgaGF2ZSBnb3QgdG9nZXRoZXINCj4gPiBhbmQg
bWFkZSBhIEd1ZXN0L1ZNTSBtZXNzYWdlIGNoYW5uZWwgd2l0aCBzb21lIHN0YW5kYXJkIG1lc3Nh
Z2VzDQo+IG9uIGl0DQo+ID4gZm9yIGV2ZXJ5IGltcGxlbWVudGF0aW9uLiBUaGF0IHdvdWxkIGhh
dmUgYmVlbiB0cmVtZW5kb3VzbHkgaGVscGZ1bCB0bw0KPiA+IHRoZSBpbmR1c3RyeSBhbmQgZ3Jl
YXRseSBzcGVkIHVwIHVwc3RyZWFtaW5nIGFsbCBvZiB0aGlzLg0KPiANCj4gV2UgYXJlIGxvb2tp
bmcgYXQgdGhpcyBmcm9tIHRoZSBwZXJzcGVjdGl2ZSB0aGF0IHRoZXJlIGNhbiBzdGlsbCBiZSB0
aW1lIHRvDQo+IHR3ZWFrIFREWCdzIEdIQ0kgaW50ZXJmYWNlIHRvIG1ha2UgaXQgZWFzaWVyIGZv
ciBLVk0uIElmIEtWTSBpcyB0byBldmVudHVhbGx5DQo+IHNlcnZlIHRoZXNlIGNhbGxzLCB3ZSBu
ZWVkIHRvIGdldCBhZ3JlZW1lbnQgYmVmb3JlIHRoZSBndWVzdCBjYW4gYmUgY2FsbGVkDQo+IGRv
bmUuDQo+IFNlYW4gcmFpc2VkIHNvbWUgaXNzdWVzIGFyb3VuZCB0aGUgZGlyZWN0aW9uIG9mIHRo
ZSBHSENJLiBTbyB3ZSBuZWVkIHRvIGdldA0KPiBzb21ldGhpbmcgdGhhdCB3aWxsIGJlIGFjY2Vw
dGVkIGV2ZW50dWFsbHkuDQoNCkknbSBub3Qgc3VyZSB0aGF0IGhhdmluZyBLVk0gc2lnbi11cCBH
SENJIGNhbiBnYXRlIHRoZSBndWVzdCBzaWRlIGNoYW5nZXMuDQpXaGF0IGFib3V0IGh5cGVyLXYg
Y29taW5nIGZpcnN0IHRvIGFkZCB0aGUgR0hDSSBzdXBwb3J0IGluc2lkZSBndWVzdD8gSXMgaXQN
CnJlYXNvbmFibGUgdG8gYmxvY2sgdGhhdCBhdHRlbXB0IGp1c3QgYmVjYXVzZSBLVk0gaGFzbid0
IHNldHRsZWQgdG8gc2VydmUgaXQ/DQoNClNvbWVob3cgSSBhZ3JlZSB3aXRoIEphc29uIHRoYXQg
dGhpcyBzaG91bGQgaGF2ZSBoYXBwZW5lZCB3YXkgZWFybGllciBhcw0KYSBpbmR1c3RyeSBlZmZv
cnQuLi4NCg==
