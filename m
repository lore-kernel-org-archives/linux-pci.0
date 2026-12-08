Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796699882;
	b=v+FdquKTRm+8IrcQ2gk+RxiVIYR8u5MJRDLy7eMtdhgMBgNJZsu/UYpGZ7tZfNBtfo/V
	 9kAdGzRQ/ZDjfY7GiYbhAUS6lvmNahdIEpDlkBd/1qJUXc1DSfx4AFMdWsvB5AfIcCJvA
	 gHIRIw9WJSvGgUZ4XDVB6XiDOX9bgxP6Rwdiw+UfXaMD5n9uk1s1TAp8lLeJKzeQBdsM2
	 /1Liggutf/BRRkJYLfH2Jhf+4QhU35No/twh2rMmKOpS+sqtUi6Df4Igq6wEZQgw1kp67
	 lt3n9Sb95HFrHaSk1BrmKmqi4ezH9dP4uvLl8F93waAp1BdCqbVfLX/9c94SLqHfqRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796699882;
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
	bh=OQMKeKZ6OkzJKteRNJQnwfyf0BL56q+Zj0bBspgIij4=;
	b=AsqhRDjF9lP2kWZ2ku9Rg7ShdyO219dYE18f7qeceEs/EyQICh9gSJYH2h6p+NGBamyl
	 8f6+CO1EiJ7352hZfgZ6GkS6YT9D8Emut4A7zMmjJiVM3FKMWHIfwDrk9J7VCwz0aSZxp
	 sa6QOXCw1cSYlasMcA/ZenTv3qhP2kxrEThfwPuPsSYCIe8zwoR/7A9nIEOhdGwOCFPpq
	 7X7JS8Id8kCAmFjHIePyWyawJobWlqVd5OzxDCq3gmjDyDIU7zN3BgTzsK//22gn1I7/T
	 sIbXV52rzx3Vu9agiprbKLYTUsfc915PtciziiFZsbAKRRaDOKxXTvkULvndgqFWA+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ndVt4Ggs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49814606A334;
	Tue,  8 Dec 2026 03:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49814606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ndVt4Ggs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796699881; x=1828235881;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=OQMKeKZ6OkzJKteRNJQnwfyf0BL56q+Zj0bBspgIij4=;
  b=ndVt4GgsH7JnQMccAuuWugYibxjX5CCbOjXppESeZR99goAtmf+HTCKg
   h0GISt/o/MebOy69hZV1yeyH6IplIb0u2UYxv+fJORyCZd1mpcKCD2D+2
   wszDSxzAJXgIwN/uk27NAXhk9wVftAYXRnSWuyesU/fFP81CyJzt5ySb9
   b/8cXyLD4oo4rQlvfQSPDUH6N9Qd6b17T3KdlVowMb2p/KaLzdyHPkdnu
   heyhziq2tiUBdCMCfTQMtceXVxRDVWEDZqBK7L6o23xebcbo8iqYGoRir
   O/ZK632R0QP7T0n0gifWBSgCg/GPGHXwM4Z30Ttkaa1sFmKmn87cuF28G
   A==;
X-CSE-ConnectionGUID: uD75dB/lRK+THspfoJ4QYA==
X-CSE-MsgGUID: FLNOgWCuT4qvveHqSdztzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="58157"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="58157"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 19:18:00 -0800
X-CSE-ConnectionGUID: kwowWPHbTPuqke9m6vRfNQ==
X-CSE-MsgGUID: 8h86N5zZQCeGppe9Yps8hw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16834815"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 19:18:00 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 19:17:59 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 19:17:59 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.67) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 19:17:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qcDBLlxP7a8tcCjf21/Axx3ZLr4tOryl6Hkmzk/Iv0z/6qQz1MLM0Cv4Q68c3yH8z+5EZo/kE95dIYI4mfZPL0PU2abXQe4YO+8tpUvnLEQSHBtYLXq5E3a0ZlB43f3MKTN9wziYkcfhZ9sPQLwVeK3GXAjE2QyN5vl7AlFDei0CczAfbTgrUKs0VXK2u9wGxBUa1joObq35oHVSn8QBL8NYYsN4PW9n1eLSe32izuB5RjpdfHNq4o5ZLQZzimHzKIuMI3mn5BQfC5dZdi717otLFvwij7CmoqQRlLqcgWF9AlgMPHDN/RYr1tAbXNuz9IIqmc40N4hTThZoKrZLhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OQMKeKZ6OkzJKteRNJQnwfyf0BL56q+Zj0bBspgIij4=;
 b=s9r4+MLOrs/Kg0XlrEHDZqwu/qs5MuBcNFDBJ3QcyVTNcqK5dSxFikJ4RBdrlbD6u8rIio8l6xY8JxtNpIlJyOyfQ3gSiRgmrDHz882qqSoit4Xlo3w45S0p81lQPZf6QNPqHigjm4fuBuWGD6wHOWR9zzVnPBfXLPGwtn5IdU+BuCdnT9+xHL2huqV7eayXEL7FVDNgoy4HsMSZG7x/WpvWTwId6uqexOiIRJ3nuFTBEC9oUgrqQ09F1uOyvVMokJOaAm4YYbvOvP52I+5HbfexYpJBGQtc9zLonFDETdxaMynqXw/a0Gc3XNqUV+JVgphbE5UaP5ovQUnYZaG3mg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by DM4PR11MB7279.namprd11.prod.outlook.com (2603:10b6:8:109::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 03:17:41 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Tue, 8 Dec 2026
 03:17:40 +0000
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
	<chao.gao@intel.com>, "aik@amd.com" <aik@amd.com>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"yilun.xu@linux.intel.com" <yilun.xu@linux.intel.com>, "Duan, Zhenzhong"
	<zhenzhong.duan@intel.com>, "x86@kernel.org" <x86@kernel.org>
Subject: RE: [RFC] CoCo: Use MMIO-based protocols (instead of vmcalls) for
 guest-host talk
Thread-Topic: [RFC] CoCo: Use MMIO-based protocols (instead of vmcalls) for
 guest-host talk
Thread-Index: AQHdg8Mnn0qtS2F8zUipIQAiYvNpdLdNLgCAgAAJpwCAAEcAgIADtdIQgAErVwCAAB3sYA==
Date: Tue, 8 Dec 2026 03:17:40 +0000
Message-ID: <CO1PR11MB483502EBF2556969AB2D0BD38C562@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <axJscptf4J1BxIF7@yilunxu-OptiPlex-7050>
	 <ac8a2fc285baeff816d2bd72aa4eeb84e6103a54.camel@intel.com>
	 <20261204184510.GG1691862@nvidia.com>
	 <616f16b56951162d789f20e23b6780e19e609f59.camel@intel.com>
	 <CO1PR11MB48358BA477E2ABC76613645F8C572@CO1PR11MB4835.namprd11.prod.outlook.com>
 <bf62f66326d41e7298545aedbfbaf0b4354c939d.camel@intel.com>
In-Reply-To: <bf62f66326d41e7298545aedbfbaf0b4354c939d.camel@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|DM4PR11MB7279:EE_
x-ms-office365-filtering-correlation-id: 7e78f6fb-b278-4194-f9f6-08df54d9d158
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|22082099003|18002099003|38070700021|10067099003|261021121427099003|56012099006|261022105027099003|261026121527099003|261022075727099003|261102123227099003|261028144727099003|261026140227099003|11063799006|4143699003;
x-microsoft-antispam-message-info: aNOmAOOPOPlBjjlJP2F253DbFhBNTfeYIfMg/JplgUtSswVRSliXc8Uopkx0ulAx/7EYzTGsco7MMEIKM/UB6DFyKiwyIaxHuB60Wqk+NB48u0WTOLhLiLV6DBckRp77r9MtyFKFQ/0lNjWuTf81wTQmYGnNzIcPxn+kfsFnP46xmMKj6vn9t+hJ9gKydTkcYpys7swKs0dbEqVj/COyQXShP2yHLgI5KAIbDvsic5WnluCKshl2/nvCyPQqBYPvKqjyY8KTGUzhUW5M5EPCPrE5l7rP7e/eSNsBB5e0qjw5INGqa/8bO664jC2T1Rc7MOSJV8omxpeMGqWC++DEjee5XUH+zX1J2157Qv82hnlHzuV6VqyLl6+prKWz39THMkTtA0TqgyqiCgt047thxpz/pFbKnrQXOh0Xl3umkXjgpjD2hH5kt5AgDPk4oKv7B6wpI0KW3eyaVw+7bS4RUQcgWK437UO4Tyd0mKahho7NBECq1Z7bq0omnjQoGQkCh3Inx/5VD2v0G4F8FmQ1VdVG1m7zh+YsuYmDb/oCuKMFcSgGxucnriTFKdi2MLL1zHk7tIkjZ6Qz2mEfrzJvaBSTZs+nmvK3n29xlXUmgoiM9q17lizhMQdWyQVOdyBlISr/sF6z4RHP+oBY4wiSSnCC94BJQE64UkR1oM17M1594M/YcnsiepCmtiP1sN1gGQtGwhkMR/M+yNgr5u0i+ZgZPsr3eodGOsXAnvJDPPI=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(56012099006)(261022105027099003)(261026121527099003)(261022075727099003)(261102123227099003)(261028144727099003)(261026140227099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?eXJWVW4xdGpoNjE3djZnazF5QUhnN0dWRC92dThtbGlFV20vRUp3RGtTMlZF?=
 =?utf-8?B?bHJkVnNoUWhPSkgxV0djaWNsRjRUeU1CckZRMVRyMFZ3R0tFK3VTbUZuVmE4?=
 =?utf-8?B?b0QvaE5SWVVrcXJBVGdibzhlNWlmQUtCTHJ6cUJDRkh3YTZBQ0t0UHpOcnZw?=
 =?utf-8?B?SWdVSkZvSFF2QmQySFlleGgrVXg1alk1U01WcmhzSmVvcFRXODZFU2sxcUs5?=
 =?utf-8?B?WDVSQ1NmMjVoRTZLbDl5NW93Yjk1bjg0SnZjN3FBK0kzc3dKVnFyQ0Q2dGZQ?=
 =?utf-8?B?Q24vQnZBVDl3Rk5WcXRZZFprdE1teXo1VXFqVFpldUZHM3lvR3VyTXZXdXNW?=
 =?utf-8?B?YXFFeUtyT0EyRG9xSE1Vb0FtOXNVRkE4NmNIOTNPN0ZLV2RtZUtrbW5NUU1p?=
 =?utf-8?B?TVN6OWNiNHJIOXBWVHd0RS9oWTlraHo2OHQvK1NNTVl5NXowTkQ5cVJwTkRk?=
 =?utf-8?B?S3JOSWJVbjJYc25uMzlkWkc4dWVyc2lnVkF1VDJOOWVMVTIvaitCUjA3MHpq?=
 =?utf-8?B?RmxNYnQ1OUxnWmFpS1JXRDVoemt5RzM5SG1ERTQxVFlDVVZtSkd4NjNKem8z?=
 =?utf-8?B?eFAxbG1TMnJlNi8wY3VTV3NNSldTMlQ5c0ZFdnJ0aU4yT3RXTVowK1pzd3lm?=
 =?utf-8?B?OTJlMlNKUnVGdlZXamhyM0ZXeUkyU1JZRzRRYUkxYVhiU2t3TkdwaE5ld2FJ?=
 =?utf-8?B?RFhvcUE3c1dtUXhrK2hORTg3OHJFaW1QS2hFK04vYjFyaHFFbk04eHhOZUc5?=
 =?utf-8?B?SThwcU9ubW1hSzQwRWZ1WlY0T1Z1N1FUdTRmbyt5WXJ1TVFrcVo2L2dtelNI?=
 =?utf-8?B?dHlVMjRJT3g3UGx2Z3R6eHU1VlVsbWFoOVMxK1UwWGdjLzFXbWZLeE55TDND?=
 =?utf-8?B?cU5NZUNxOXhRZFEyWEs5RjJZd0RZUGtFaGtHclhCMXNLek5mRXU1VHRNQkc1?=
 =?utf-8?B?d0graUt2RUFFTW5SRWpKMTJCaVY2bGc1cWY4NjVJdTNVR0Z2YTZnWUpqMXVy?=
 =?utf-8?B?VU5aU0trem1SZ1FFMGRjUlFxOHFVSVBrcDRBbnF4T0piQk9keEdCbzJPR1BZ?=
 =?utf-8?B?VGVTR3NHMGw4bk1TcDZWTUdwUWl5dkZyNGZiQUt6QnpDZWxWb3RJMXYxK3Mz?=
 =?utf-8?B?cFNtN2VCQUpTT2dBR0cyZHRpMmp5UUUxUmRJU0VBUFFhTmMwZ295d2RSL24x?=
 =?utf-8?B?c1Y0dnp3ZmFxd1FEUng0ZzFUc3F2QWYralBtM2NZYzluY0t5Y2ZDQzNSRVU1?=
 =?utf-8?B?a21Temh4cnFHdDBmOXlueHN1Q0dsVHBYNUE2V2V0VWh5ZDgzTUV4OU9NVURF?=
 =?utf-8?B?RkU4Y2diNHMrcGxVYUgzb2Y3bU1WeW5PUm90OUFhUzNPR3E3MXdsbjM5QVRB?=
 =?utf-8?B?Yk1UQVdTbG02eWRhVGxEbnBoTnFDSFBVcmJzNzZiZHV0VXJDSCsxVlJnYXlZ?=
 =?utf-8?B?K2c3SHZJTWgwUHZXVy9PbTMrUkczVGxzQWt0RWlGV3RtSnQwVVpwSitXaEZE?=
 =?utf-8?B?Mks2NXpGNC9iS3ZMMHlEQndLVDdNMldIWjRIQzN6MFFMWnp4MHFtNFF3Wkoy?=
 =?utf-8?B?OEFpVGdoSjhNeHg4Uk1kQ3ROeWxjRy9DSG9YNUEwQi9PNWN5b1ZMY3J0U2VU?=
 =?utf-8?B?RmtpOEprR29nUjNVZWRZUFZLdjR1ZG9XR0pWU3ZhVFJvUmpxSE9jN2RKSm03?=
 =?utf-8?B?c0tNUEIvQ0RZQ3N5MTNzWDg4SmR3U1hteHdoRzZoU3pmem5IUnRKQ0JBK2FX?=
 =?utf-8?B?QVBVaG1vQXlyaXNWWW9wbU5KWkkwZWREaFliRHN4c09vamZISTlMTkl0U3VN?=
 =?utf-8?B?U0trWjZ6cFl4SUpFMFpFN2M1RGx0WGNQZHh1TFhrQ2lONWFMMXYyNjRhTFcx?=
 =?utf-8?B?Q0RNOFJlL1lpNkFKaTNQM1FvK29OT2FWSHdoRVd6TTBWUUM4L25LTzdmQi8x?=
 =?utf-8?B?ejIxR2xydWN3c003RE51eDNtWGpvL0ljWndVNEZZVWlVei8vWCtVMHptRlJD?=
 =?utf-8?B?KzVZU09keG9UZ050aHRWUmx3Mk9NQXdKTVA3elpUY2ppZjVNZ0RMdkxtWEd1?=
 =?utf-8?B?cGF4ckFiQnZFeWZkUFdpMDlVMnJKS1JsUGtkNjlnSExBdy85RDg2dDNqVkc3?=
 =?utf-8?B?NGtYVkpaRE5RU2dNZFkwMDA1WnJMQlBGT2xRYkFyWXA5NEdsQStTS1JKaUht?=
 =?utf-8?B?cnhYYXZtUVBHTk1LSk5NRHI5azAwRlhUa0c4YU1rWlJBLzlPVTdHWkxBYm1U?=
 =?utf-8?B?RUFWRXVjNEs1dWtMSVozVzJPS29Iazg3azIxSDJ1cm1MYVZNQ3gwdkR5R1h2?=
 =?utf-8?B?dWhxZk9vcjUwcUtUQnh2cmd3ZFhPS25BYXdQQzczeFNmYnFXWjBwdz09?=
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
X-Exchange-RoutingPolicyChecked: fLS0AjZq7ZgurvNc12eBCGpyfeZhlA/P1itYhXN4SZP4lptY787Tg6fXGw8m8LjklO1sxEOLGOpZkSQamvkhPyD8Dwid/zeqH//zRxd+VwY4VEosh6FKiSuTlt2x/Gewak1ckg9XRFZJcVqxe3apRqMKDyt59bz4rQRhdsJ8t2LYBEqdzFRgoHkRNKu9X+l/6zeYgtUQprLiLvlQL1xS85A78SYp5EH9LtrvMQ8Lb0JboxjlPkFSAa9kGj4Myq3hrjJ+r4F1HnQnTRdLeKKy8W48JXgct7QG1BSQi+fxXDx03aKoixOQkRorgDYAdWx4eWKVsYYVtyRIPD7n5iW3yQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e78f6fb-b278-4194-f9f6-08df54d9d158
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 03:17:40.6328
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4Lp0LMpjahEfGRM3SgA/uAJlOqWc4eQHJsnJYdeTqZVl7p14cyi5XFagZS1s+Q8p7vu8i/TEYsVVjRzPEpRYKg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB7279
X-OriginatorOrg: intel.com

PiBGcm9tOiBFZGdlY29tYmUsIFJpY2sgUCA8cmljay5wLmVkZ2Vjb21iZUBpbnRlbC5jb20+DQo+
IFNlbnQ6IFR1ZXNkYXksIERlY2VtYmVyIDgsIDIwMjYgOTozMCBBTQ0KPiANCj4gT24gTW9uLCAy
MDI2LTEyLTA3IGF0IDA3OjUyICswMDAwLCBUaWFuLCBLZXZpbiB3cm90ZToNCj4gPiA+IFdlIGFy
ZSBsb29raW5nIGF0IHRoaXMgZnJvbSB0aGUgcGVyc3BlY3RpdmUgdGhhdCB0aGVyZSBjYW4gc3Rp
bGwgYmUgdGltZSB0bw0KPiA+ID4gdHdlYWsgVERYJ3MgR0hDSSBpbnRlcmZhY2UgdG8gbWFrZSBp
dCBlYXNpZXIgZm9yIEtWTS4gSWYgS1ZNIGlzIHRvDQo+ID4gPiBldmVudHVhbGx5DQo+ID4gPiBz
ZXJ2ZSB0aGVzZSBjYWxscywgd2UgbmVlZCB0byBnZXQgYWdyZWVtZW50IGJlZm9yZSB0aGUgZ3Vl
c3QgY2FuIGJlDQo+IGNhbGxlZA0KPiA+ID4gZG9uZS4NCj4gPiA+IFNlYW4gcmFpc2VkIHNvbWUg
aXNzdWVzIGFyb3VuZCB0aGUgZGlyZWN0aW9uIG9mIHRoZSBHSENJLiBTbyB3ZSBuZWVkIHRvDQo+
IGdldA0KPiA+ID4gc29tZXRoaW5nIHRoYXQgd2lsbCBiZSBhY2NlcHRlZCBldmVudHVhbGx5Lg0K
PiA+DQo+ID4gSSdtIG5vdCBzdXJlIHRoYXQgaGF2aW5nIEtWTSBzaWduLXVwIEdIQ0kgY2FuIGdh
dGUgdGhlIGd1ZXN0IHNpZGUgY2hhbmdlcy4NCj4gPiBXaGF0IGFib3V0IGh5cGVyLXYgY29taW5n
IGZpcnN0IHRvIGFkZCB0aGUgR0hDSSBzdXBwb3J0IGluc2lkZSBndWVzdD8gSXMgaXQNCj4gPiBy
ZWFzb25hYmxlIHRvIGJsb2NrIHRoYXQgYXR0ZW1wdCBqdXN0IGJlY2F1c2UgS1ZNIGhhc24ndCBz
ZXR0bGVkIHRvIHNlcnZlDQo+IGl0Pw0KPiANCj4gTXkgdW5kZXJzdGFuZGluZyB3YXMgdGhhdDoN
Cj4gMS4gSXQgd2FzIHBvc3NpYmxlIHNvbWUgb2YgdGhlIE1NSU8gaWRlYXMgZ2V0dGluZyBmbG9h
dGVkIGNvdWxkIGJlIGFkb3B0ZWQNCj4gYnkgYXQNCj4gbGVhc3Qgc29tZSBvZiB0aGUgVk1Ncy4g
V2UgYWN0dWFsbHkgaGF2ZSBjaGFuZ2VkIHRoZSBHSENJIGJlZm9yZSBpbg0KPiBzbWFsbGVyDQo+
IHdheXMsIHdoaWNoIGludm9sdmVkIHNvbWUgY29vcmRpbmF0aW9uIHdpdGggb3RoZXIgVk1Ncy4g
QnV0IGJlZm9yZSB3ZQ0KPiBldmVuIGdldA0KPiB0byB0aGF0IHBvaW50LCB3ZSBuZWVkIHRvIGRl
Y2lkZSB0aGF0IHdlIGV2ZW4gd2FudCBhIGNoYW5nZS4NCj4gMi4gU2VhbiB3b3VsZCBub3QgYWdy
ZWUgdG8gc3VwcG9ydCBURFggYXJjaCBpbiBLVk0gdGhhdCB3YXNuJ3QgcmV2aWV3ZWQNCj4gd2l0
aCBoaW0NCj4gdW50aWwgYWZ0ZXIgaXQgd2FzIGZpeGVkIGFuZCBoYXJkIHRvIGNoYW5nZS4NCg0K
KzENCg0KPiANCj4gQXMgWWlsdW4gZGVzY3JpYmVkIGluIHRoZSBwb3N0LCB0aGlzIGNhbWUgdXAg
YXQgS1ZNIGZvcnVtLiBCdXQgb24gZnVydGhlcg0KPiBhbmFseXNpcywgSSdtIGxlc3Mgc3VyZSB3
ZSBzaG91bGQgY2hhbmdlIGFueXRoaW5nLg0KPiANCj4gPg0KPiA+IFNvbWVob3cgSSBhZ3JlZSB3
aXRoIEphc29uIHRoYXQgdGhpcyBzaG91bGQgaGF2ZSBoYXBwZW5lZCB3YXkgZWFybGllciBhcw0K
PiA+IGEgaW5kdXN0cnkgZWZmb3J0Li4uDQo+IA0KPiBPaCwgSSdtIG5vdCBkaXNhZ3JlZWluZyB3
aXRoIHRoYXQuDQo=
