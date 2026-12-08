Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796693418;
	b=EWydnn700MOlxA6ACHZUV4XkdeXsmc+MFYvK2Z0/woEpWEJYHmBNl2WmC0i7XXjyPWrP
	 FSyAd9k9Nlfbqwbeh5m32YJpvehZfTvlozVydmNLs962ErF1AVIiKoVCvEWKYAHeI1nEC
	 gLSYDjbg4CCVFfb+2UWAuebqshIAnLPsWAGxFLDatG8X4sYIQg3EYEjD3HlklVVJ0Bd/k
	 LEwgeN48ggNlr6wZnCNIf8Iw6hpBuIJdAHKLxsM1gY8DeONKJNOzbZyYpLg79w+hrVg3u
	 vX7c3dJoS2s/ID0Taa23JEhbVAVIyfRVphDu1vo6EVHNi+dyXynni6ic5hCZNEXzFJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693418;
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
	bh=s52A8P278MaLiuP3u8OXHQq28KXxe6XJDPOPBR1b3gY=;
	b=ED4/Kjx8i/5OAjUhi8IwADxdHkHUmv9hu6mes035l4AnbwH73SjBiblGmG4BqPENP6JC
	 MD0TfmJoA1jr1Dqqboggx7xZo0I/j02eijJ5LCQaChPfDqFnrsfz/DIagFSx6mu7lqouN
	 8tQKWenSPRViP3Q76BMnSm+E/O2om4ZC0qlBBX/7LavGu1qJMhAWDEun0tn2jRCfb/Oah
	 dRX668orpG+oLGmj7olpmKmR1u9SSmJ7u46AJTKaUnR1jOIjz7ZisQUSm3CLjgGR0AeNg
	 7iEJYVtMJyS06xOswOXEHlUGjf7GLko5WwKGDVX82eWut7Ywl+xIwZw6uFnP2Zibs5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QuQJJC0W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F11606A33C;
	Tue,  8 Dec 2026 01:30:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05F11606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QuQJJC0W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796693418; x=1828229418;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=s52A8P278MaLiuP3u8OXHQq28KXxe6XJDPOPBR1b3gY=;
  b=QuQJJC0WblpRh+fj3speRxzqn760QspJ3S7VAlhI5NReXoRfpK2iW1SQ
   8c56sOTm6n20ELABpb4JVPLARgeCWV+jLyVDex2wb13mE8gqunWYj8++S
   xgpekPods0y59AafOO/hBIu9KN34lqzc6I1G6mSYM87x5tpEiBbT23Wu6
   PaIrs16k0iUuAEYsiImwcECQY+OSIqmfkbKDsIeOTWOHZI/u2fYWKCxs9
   10yeRzUszTD74WKE/B51OikHiHo7RWkP/ntfFivZaZ4prwvNr5wYduI7F
   UnnFyBngnMiAO5kW6aKXGiGcX5gKYCS2jv1/I1MlmWXqYBQFD0ql2LMtF
   g==;
X-CSE-ConnectionGUID: HY2GPtMJTKmOdk8bQSTEEQ==
X-CSE-MsgGUID: SVExMpQQRjuT4NFBudkkeA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="379899"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="379899"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 17:30:17 -0800
X-CSE-ConnectionGUID: b3jq1rMIT0StClfd+y86DQ==
X-CSE-MsgGUID: f3jrrK1jQOaWsb7Mr9Xj8Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15368351"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 17:30:18 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 17:30:16 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 17:30:16 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.32) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 17:30:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OSpTeAaANwZ88d2zVpT/jd4cAWKV778rSi2Hq/VafXQNSAxH2V5QCh2gEdZz4AJgS/BWlix8fo9MhY0UvEkLz50DKFbPaEDW/aGqJMvfN9TnwpH06zHjDmfHmRq7PHNJ/abtCJU5J60GsD3AVoBFLb90XuGVyQl2RRe0jvm0qXrMMAOAq8RrrYYbB1XkB8dMw+EdRhWOhTZMW9TIon48gSu/6Z1aHaT1We+dNDK69ylMNc9OUi9bEJFneYa1ME45mHqmGChijlAEJL0kmOg1+UUP+0OeIBKS+lwcgWuMbAb+N7QmJcjcSt2rpGgpw+c2KE51gR+T7SJLpVyFJpmC0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s52A8P278MaLiuP3u8OXHQq28KXxe6XJDPOPBR1b3gY=;
 b=A9uC3GNuShe8VXtYlyA0bw+ieL0urVCfihofZPZQdb+teoX2ZUD0dFm/1kLqmxbMtGBV17/2RU7c1/92MP/0FDGm9eNxRD7OEaSgjID4glIKkxSIOJ2IYAhLnMpmq8ORECoTCEIPkfY8D0v/XCbKXqajlkN96VVpWEDj4UpU1S+iSTthy+Eikt69p76D1I+/T5BRrrzBQy3ow945uxM25oNfHONYFf5u1ldHn0TL6ACl+KiuCgw1hnmjZQ+FUth9oOEPZNOiyut74QrMXU1uev7jKf9JscPtXfL4DYyyzJy/VFushWzO1hT/60VeBLwxVPkvBEnR+vaJugicwi4YIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by DS7PR11MB6269.namprd11.prod.outlook.com
 (2603:10b6:8:97::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 01:30:12 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 01:30:12 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "Tian, Kevin" <kevin.tian@intel.com>, "jgg@nvidia.com" <jgg@nvidia.com>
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
Subject: Re: [RFC] CoCo: Use MMIO-based protocols (instead of vmcalls) for
 guest-host talk
Thread-Topic: [RFC] CoCo: Use MMIO-based protocols (instead of vmcalls) for
 guest-host talk
Thread-Index: AQHdg8MmpaHSvNikhE22H4I8bdt/HLdNLf4AgAAJqQCAAEb+AIADua6AgAEne4A=
Date: Tue, 8 Dec 2026 01:30:12 +0000
Message-ID: <bf62f66326d41e7298545aedbfbaf0b4354c939d.camel@intel.com>
References: <axJscptf4J1BxIF7@yilunxu-OptiPlex-7050>
	 <ac8a2fc285baeff816d2bd72aa4eeb84e6103a54.camel@intel.com>
	 <20261204184510.GG1691862@nvidia.com>
	 <616f16b56951162d789f20e23b6780e19e609f59.camel@intel.com>
	 <CO1PR11MB48358BA477E2ABC76613645F8C572@CO1PR11MB4835.namprd11.prod.outlook.com>
In-Reply-To: <CO1PR11MB48358BA477E2ABC76613645F8C572@CO1PR11MB4835.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|DS7PR11MB6269:EE_
x-ms-office365-filtering-correlation-id: e5b21c58-4206-41b1-1f24-08df54cace26
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|11063799006|4143699003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|10067099003|38070700021;
x-microsoft-antispam-message-info: YuXl64Wbs4QzKwT1yglqC7YBbUWu9qfk6CVDh9+w4vGbpKDOWUH3iINTWZNW5QpAvwGnUfV7LhayJJG5zKacpbOEVN4V4RQpfOw29bmnY4BqpzzQb5jDpSgLo3YYJ6UKQKMt24pXF4fvs7b2sem0SH9s8m4c/p/3yU07ik3XYlUsZDmLh0Wo16hl3VNbwHZFNt0YVWMuMPpbeNXYUV9TzcmgcsaPe5KGubdlaslnaiW3iGM6jiEkhzoDvNG4hN6orOQs7Gub57C3zBNebgE6L+E6D9B9LLTiaCA3w3ZbMOzAxTIXmFvFSryTrrReHeJiKSToketRDWcFguMW6fIsUaADWrc8S0jCoNFypPQQ2joLeSRF4qrNPVo2sx3pAOkg0TbSmWg70dvdl241HORjyN22d0ctH3yohnCOb1ASTyfUvmhn4x5l4DdyzzLKUmJjWmSvr/gbIb6NyCypDPxbxlcKp6QjOUGWAdXRjTuDcE3j3vuZ95rivVfJgVjrkewhkrnXXHogieciBQTvsR78wc/qtUV7ec4CAHHsrzTim70E8VKDpJpHbr8KZHlk12nyOYcBGsGZNyuWluAmguMpNcIPY5fgpQauMLSeRned5m41hJqv8wvBtI1ji9oThy0DsXY7Bd6I5kEK5Ni/slZi2D9eSGvB8GkjpWYwdHv7Ytt8uO0ClsRC+/tvB30xRXDz1KqfK6cl2u1JghezhZfF8aP2aMusGl7PepNzGAo36OU=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Qkh2R2lST2hKbVRTSHZZNVFNN0RPOGQveUZ1RklDR3Rzb0ZsRmFqS1k1MW5I?=
 =?utf-8?B?cGhMeWVNZ0V2V0pQNHFzY3p4NTFESDZxbjVhV01BcnhvZVRmUGI5UThVNzBB?=
 =?utf-8?B?RjM1UkhOUTZMWTZLZ2tUaWNneEZjOXBHbmQyQ09HeTMzQytnZUxPOERMc05V?=
 =?utf-8?B?VUpxS29MbXg0Q0Y5aWhuNFMyKzhaTktxTWhPanlzc1dCeDdFN3ExcjhPQnlk?=
 =?utf-8?B?bkE2NzdiVEt3R25tNjB1Y1BVVktGSUNmOTFBL3J2L3lhYVJKclJWaGxXeG9u?=
 =?utf-8?B?RVBFNGhUQjBCZmo0aVpJUUdKeTVyQjM1ZlNMQ3FoTVBWWmtteFQ5NEpvVXRh?=
 =?utf-8?B?SGRtc2tmTE5BN0Q0NmthWU8vSmRraW56U0xRNEc3RGpwK1EwNmZ6a2NmSVFn?=
 =?utf-8?B?b0g0UnBhV3hmRzc2dCtpMzFTVWFNT3BONW9VUHZCcExwMGVrMy9LTG5rK3lZ?=
 =?utf-8?B?d09XeUtVT3BHd242emR5NjJpZVREeWh0L0QyUGlHbFViYzgrZXdYUVhVTDgx?=
 =?utf-8?B?bWFSalFIdmJrRXFiTmFLak5PM203RTFVRFJ6QmxIcjFnWlFIMmN3NmNUYUVp?=
 =?utf-8?B?WFRyWjYxem5mV0w4T3hSa293TzJQL1lIaUVvTXdUZVIzd2xuUmV0Q2xkZVVt?=
 =?utf-8?B?bVExSEdDeHhFQUlaZ2JTYkxydWNhRlp5bkh2dGNNeDQ0ODAvWUdFTkU2WTN2?=
 =?utf-8?B?aE13WTkwYXB6YUhQU2V2VnQrR3grOUVPZEFuUytpSzd0cnl3Z2pPSk83dnl6?=
 =?utf-8?B?cmsrdUV0THduRTlwNjVRM0VFQjdEczV4N2xabnpLUEtRM0xBY3NKN0I3VWg4?=
 =?utf-8?B?WHdzTWthdjkzcUxrdnB3c3RQWVlzdmIzaWFoNk1QSG10RWVBRGR1eDRZRnh0?=
 =?utf-8?B?QTV4ZCtCbHJ2RTliVXNZWGcyYXBvd1lKaG1KMStkeDlOZm9wWVdVSm5yZm9i?=
 =?utf-8?B?SGd3UVBRZStQZ25jd1dxRXJISVdEb3dlRGhQQ29uOVFWNVNuSFZzNGwrYktM?=
 =?utf-8?B?alczVU1xOFlua0wvR0pSYVVNZmVnSVlnamRzQVpzbytIY2VRYllaNGhhUFJu?=
 =?utf-8?B?d0FXeTc2SmFBZzBJbzk5K3pBZHBPRDRLNjFQNEl5S2xYUTk0L0dvL04xTVp6?=
 =?utf-8?B?ZGxlM0hqV1B1bzEySXlhSHNvNS94WWFtY0RGTVVPWUF4T1VGdEpRSUNUVWgy?=
 =?utf-8?B?d1dKQ25YTnVmaWVrSmkwYzZ4TEdKckIwRDBmc2dQaEtLS3ZDdktvT3JqdEx3?=
 =?utf-8?B?cVlIWE5Kem5Kd0M3WTFYUDg2RmhwQ2V4NU5QemdKUGZCMXFYdmpNV2N3VE9k?=
 =?utf-8?B?QzhQc0pycE9zQk04dXhobkNRcEdrV1Rmb0VoTk50aktaTzM5QjN0SitpWUY4?=
 =?utf-8?B?cXJzUzRpZ3FGZ01pUVBIcnRGM2hTaWtteTE2NDk0TlNSSDIvK3NnQ2VER1NB?=
 =?utf-8?B?OW5pNTl4aTB4bk1hcFhMK1dFMW5Za3RhVGVWd1BjeitQZm5pcy9xdkYrQk8v?=
 =?utf-8?B?MXFSMi9OYTlITnNTbTF4WEkwWllnaGQrMHFGMHEvd3FtWWNKR3VFbHVMaWt1?=
 =?utf-8?B?R0ZpZFBqSWV5MHUrYVlBZ21HS0NtdHJiMituYk51UW1IR3h3TERjNTdyQzhl?=
 =?utf-8?B?Q1QyNDRBby9RYTBTSW1xeVRBOXoxbEd1NDdRMVFUa3dhRm5BMXhrbUJKNmZt?=
 =?utf-8?B?Vzd3NG55ZTNEcTBtZW5YM2JHdXVPbkJuT2JldHNqb2dNaklJZnBHR2F6N0N3?=
 =?utf-8?B?Y0NqaEZkZHNNL3BBRStKL2VkTTRCVGhJcGhHeDV1dDIvbmxTQUhKMHViZkUr?=
 =?utf-8?B?UVdoRlJOUkpiMHJYRmtBb0h6eVd5MWREdys0U2pQU3pzcnlxOG1yQnJ0d295?=
 =?utf-8?B?azZreWhnaHMxam9teldYdzl4NFBUSWFnb21odEg3ZVFMdmVKMm5FZld4YVBv?=
 =?utf-8?B?NkRhL1pNRnhCZzNHMnZXQ0JCSUpGSUs0clRKU2NLRE1JaVZwUkgvMkNINVhB?=
 =?utf-8?B?ZEd4eXdHK3BTYlUvMnZRa3NvYlJjT3JGV2hEUThRZCtZMWdTcVBpUnRTY2ZR?=
 =?utf-8?B?Z1BTSXlNZHMrS3lmMUlTN2hlbG5LRzZQUWNDa0xweFd1V25vanBHSUZZcmww?=
 =?utf-8?B?SkJiOXkwZE5PTHNDMXlQcnBrMEZBWUZOV2NFZ0N0elI4b0FwaFBFOVc5LzZl?=
 =?utf-8?B?WFc2VG1yN1ViUnRXZ2NUdFJOZngyWFdxOE1xTFZkNFcyeXR2MlFtaHc2WmRQ?=
 =?utf-8?B?UEhOaFBsa3ZwS3UxVXYxbXlSNlRCc3FSUW5qVWx1NHNTWlVDQWlFNUFibThu?=
 =?utf-8?B?R0lkZ1VjdlVNYnhyZUVibHIyZld6WGh5VzJTczZSSnc3bWs0V1Y3bzlUOFpL?=
 =?utf-8?Q?DNgCne0c/Ubl/iVw=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <D745B2DABA92A54581430D258013C5B5@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: Gpt0UIAXIagqdhOQIvAQGql4dbYDmQBeQvqmH9ZY05WljAt12UBj8ToQkoXdbrPP3Jgt2lmLPG6z5T4AtgVXa3BZ5o4IUQESx9RVKw/lzykAgrb+runC4+D2jIIX1+Vg5RN/ka/Aqbw0ckRds2YGgWbGRkU8v/PXYKcOB0bsFuqOTmFETfk50xRenv91WoYCVj/ttt4qAarKHr0OG312OB+JVcqmoRWmalN3QbFPzyncsO+QzMwg1VkFXzpsoLFGRvsA7YOlVUVIHLPx57uyhjeImpz6U8KwaOhctbJGLJkdG0kyDjTypJYFwsqyQ4GH2MVYMHGCgSivWw5XlABfWA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e5b21c58-4206-41b1-1f24-08df54cace26
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 01:30:12.7688
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 06kbU1PUpWIZbe3WMBFbPGKclNHPineoEU9hCMEs6P6tyiQevdIyhdbbVsgEU4CRdkhhJIAHvbV90+6FLV2YmkjMNPoJu3rNDwwy7npj7Ss=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB6269
X-OriginatorOrg: intel.com

T24gTW9uLCAyMDI2LTEyLTA3IGF0IDA3OjUyICswMDAwLCBUaWFuLCBLZXZpbiB3cm90ZToNCj4g
PiBXZSBhcmUgbG9va2luZyBhdCB0aGlzIGZyb20gdGhlIHBlcnNwZWN0aXZlIHRoYXQgdGhlcmUg
Y2FuIHN0aWxsIGJlIHRpbWUgdG8NCj4gPiB0d2VhayBURFgncyBHSENJIGludGVyZmFjZSB0byBt
YWtlIGl0IGVhc2llciBmb3IgS1ZNLiBJZiBLVk0gaXMgdG8NCj4gPiBldmVudHVhbGx5DQo+ID4g
c2VydmUgdGhlc2UgY2FsbHMsIHdlIG5lZWQgdG8gZ2V0IGFncmVlbWVudCBiZWZvcmUgdGhlIGd1
ZXN0IGNhbiBiZSBjYWxsZWQNCj4gPiBkb25lLg0KPiA+IFNlYW4gcmFpc2VkIHNvbWUgaXNzdWVz
IGFyb3VuZCB0aGUgZGlyZWN0aW9uIG9mIHRoZSBHSENJLiBTbyB3ZSBuZWVkIHRvIGdldA0KPiA+
IHNvbWV0aGluZyB0aGF0IHdpbGwgYmUgYWNjZXB0ZWQgZXZlbnR1YWxseS4NCj4gDQo+IEknbSBu
b3Qgc3VyZSB0aGF0IGhhdmluZyBLVk0gc2lnbi11cCBHSENJIGNhbiBnYXRlIHRoZSBndWVzdCBz
aWRlIGNoYW5nZXMuDQo+IFdoYXQgYWJvdXQgaHlwZXItdiBjb21pbmcgZmlyc3QgdG8gYWRkIHRo
ZSBHSENJIHN1cHBvcnQgaW5zaWRlIGd1ZXN0PyBJcyBpdA0KPiByZWFzb25hYmxlIHRvIGJsb2Nr
IHRoYXQgYXR0ZW1wdCBqdXN0IGJlY2F1c2UgS1ZNIGhhc24ndCBzZXR0bGVkIHRvIHNlcnZlIGl0
Pw0KDQpNeSB1bmRlcnN0YW5kaW5nIHdhcyB0aGF0Og0KMS4gSXQgd2FzIHBvc3NpYmxlIHNvbWUg
b2YgdGhlIE1NSU8gaWRlYXMgZ2V0dGluZyBmbG9hdGVkIGNvdWxkIGJlIGFkb3B0ZWQgYnkgYXQN
CmxlYXN0IHNvbWUgb2YgdGhlIFZNTXMuIFdlIGFjdHVhbGx5IGhhdmUgY2hhbmdlZCB0aGUgR0hD
SSBiZWZvcmUgaW4gc21hbGxlcg0Kd2F5cywgd2hpY2ggaW52b2x2ZWQgc29tZSBjb29yZGluYXRp
b24gd2l0aCBvdGhlciBWTU1zLiBCdXQgYmVmb3JlIHdlIGV2ZW4gZ2V0DQp0byB0aGF0IHBvaW50
LCB3ZSBuZWVkIHRvIGRlY2lkZSB0aGF0IHdlIGV2ZW4gd2FudCBhIGNoYW5nZS4NCjIuIFNlYW4g
d291bGQgbm90IGFncmVlIHRvIHN1cHBvcnQgVERYIGFyY2ggaW4gS1ZNIHRoYXQgd2Fzbid0IHJl
dmlld2VkIHdpdGggaGltDQp1bnRpbCBhZnRlciBpdCB3YXMgZml4ZWQgYW5kIGhhcmQgdG8gY2hh
bmdlLg0KDQpBcyBZaWx1biBkZXNjcmliZWQgaW4gdGhlIHBvc3QsIHRoaXMgY2FtZSB1cCBhdCBL
Vk0gZm9ydW0uIEJ1dCBvbiBmdXJ0aGVyDQphbmFseXNpcywgSSdtIGxlc3Mgc3VyZSB3ZSBzaG91
bGQgY2hhbmdlIGFueXRoaW5nLg0KDQo+IA0KPiBTb21laG93IEkgYWdyZWUgd2l0aCBKYXNvbiB0
aGF0IHRoaXMgc2hvdWxkIGhhdmUgaGFwcGVuZWQgd2F5IGVhcmxpZXIgYXMNCj4gYSBpbmR1c3Ry
eSBlZmZvcnQuLi4NCg0KT2gsIEknbSBub3QgZGlzYWdyZWVpbmcgd2l0aCB0aGF0Lg0K
