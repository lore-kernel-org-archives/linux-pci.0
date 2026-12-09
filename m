Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838395;
	b=piTxPCd7oBJ6ziHO4Sfl9BH9Z5hRqF/tDaNdswjSqKyLbn2UQayHxgdHhb0hns9hQbBR
	 pGS4q3HKPtT8s4OJGKQNeHyVpvvNfVyNfiGW4TyC00OstSJxOyQkVLh7wfnt2op22CUqd
	 cpHL5Kdgbu8BFF1n58iBKf29zVbCuKiNOX4MQJr05kvJqBpt2qyfsJWXtzOKrM5OpGNBw
	 6NoC5iDFafrnA4VigJZQ8SDZty5E0U1cOUKhLcKdpAmtd4iorl4uIHiKX5xlokcSwleeh
	 T4VZZ8l6HOENEsI5Xvl9CUY/+fptSfGFOrxllOenq+eRgHAmKkM5f9XcjaULFT9CakA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838395;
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
	bh=HEt/CH89hLRfb4NB9cXKXeWuu0RMMFKXk/X69myJE5w=;
	b=1J8c+zOYqcN+kWUttSNZau5e7ocwblBUguwF/F0X5zPLtO5KC4K+HZqGN0uhO40rzbjg
	 IFXUq+SrFW2nrokm3r2wzzo4Cgoi8/xsjIHO6VvcU49xRHh0lU+sOeJFavu6XCAPguGoN
	 CZ+2RU+U7M4j3bsM6cjd8YQ7mkkKNuFEEQyAedMHtIXar8ld1Ah8A+PZzCSmx+nWONI7K
	 RyyT9DK512H6+hIbgQlAfjPxjPYQU3wlhRrEC/7i5dXoAz8wLwBCEbYACxVxTKrplJ6rb
	 /rdhlwcl+aMXVw2midGvBvK9xpvV2yH7zUozP6dyt5pjxmIccpJ95RkafmF5XIIaA4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="U/F56H0W";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B51C5606A334;
	Wed,  9 Dec 2026 17:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B51C5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U/F56H0W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796838395; x=1828374395;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=HEt/CH89hLRfb4NB9cXKXeWuu0RMMFKXk/X69myJE5w=;
  b=U/F56H0Wev6ZDHqMU9CVgZvQL8IV/PLLjWLb2FSPdK+oTzYdScMWgYVW
   pfk2WIQZmEwzp6/9TpIJQCWNk0PimslYaiscfiOhXObIi4VM9z+6q5RDS
   Xv5r9mjBOFPtLLBRYeb1CfqYGSbsGpOykmX8kA6Ode0VKiXKMD8momhWN
   t8up72/2K/P2an+JrOsqF/Y31S4Xfb467zFK5HR4WgejvyvIukNx518Em
   4x0I63X2fQy35ptIkYwY84UVvv2VhjIsRzpb/jT1xfS3UIzCNabPskOBk
   ArzeFKeOQu6Mz0rJ2o8fWG15zdmoO8ko6/cBg9OjzODHoqT+cKm7hTRRG
   w==;
X-CSE-ConnectionGUID: PAE1lPI1SP2ZaDK73VAxpg==
X-CSE-MsgGUID: sHQNqJr1STmy25Ehn7hEow==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5737016"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5737016"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 09:46:35 -0800
X-CSE-ConnectionGUID: oer71EYfTXK9nP2pM0wWYg==
X-CSE-MsgGUID: G8VPn295RhGj5XOq5lvjqA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15230972"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 09:46:34 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 09:46:33 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 09:46:33 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.55) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 09:46:33 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NMp03zdSRnNcyGVZOtdPDUS/WpxdskMO6VVRwnuAvTEA5QMKlZjV+AWiHwOmIYhtaRWKa7D/z/OVhrHOEpN2ovJCdjwP6rBW3erVpQasZCXu65D4t75mAuKiuKt1oi74aWk8q1umPDCjsRrKePlcIgW1C/Wkkm3SeApABpGAgECvAawYFWPQV3eQ3mkVCla9ZSDiej3hsZNublbjr9BYgcxhBSo0GUMihG0sNL2Aomz3IY08KVLCcuF7Lk0XcfR0JTrp53TysX7qND2FVWJLUbBBB9slyUQwL0IQisvX3O7A5bGbFMpYSLBBB5xmMgB2GL+PMeldcb6fkYR4+KF95Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HEt/CH89hLRfb4NB9cXKXeWuu0RMMFKXk/X69myJE5w=;
 b=V+R/MjnCY6uGUx0iYCTsH0CLAvJclyQtPWSDC0nLG4bq6cyDI9xRvht3QS5UE4Pnn+Xt9dXG8i4ncCwu6PNrViUZtQiyIgtumhJ5DsOsENzCN7Le0uu77dGvwvQifD8UV8LjZl2aqQ8+qT1JZvSsqSWtca729I1p6NX9nWXjOrzAEljeLFc3F2aGPqSfOoL6ZGxVkHdedySLKB1bI2S/FYMwXOPg+uI8DzkCYGlAT/qGIDseDT2WapRw+xbHW3cmjuuLEeKabdkTT0w03QeyxFlZpso4j43qxx24XLSVtWuAXYtvxFwXnvoFyacpUL2SEvLDBvsuInc2ikV7wEFnTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by IA3PR11MB8965.namprd11.prod.outlook.com
 (2603:10b6:208:582::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Wed, 9 Dec 2026
 17:46:27 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 17:46:27 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, "yilun.xu@linux.intel.com"
	<yilun.xu@linux.intel.com>
CC: "Li, Xiaoyao" <xiaoyao.li@intel.com>, "Yao, Jiewen"
	<jiewen.yao@intel.com>, "Reshetova, Elena" <elena.reshetova@intel.com>,
	"kas@kernel.org" <kas@kernel.org>, "seanjc@google.com" <seanjc@google.com>,
	"Xu, Yilun" <yilun.xu@intel.com>, "pbonzini@redhat.com"
	<pbonzini@redhat.com>, "Tian, Kevin" <kevin.tian@intel.com>, "jgg@nvidia.com"
	<jgg@nvidia.com>, "aneesh.kumar@kernel.org" <aneesh.kumar@kernel.org>, "Fang,
 Peter" <peter.fang@intel.com>, "Duan, Zhenzhong" <zhenzhong.duan@intel.com>,
	"Gao, Chao" <chao.gao@intel.com>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>, "aik@amd.com" <aik@amd.com>, "x86@kernel.org"
	<x86@kernel.org>
Subject: Re: [RFC] CoCo: Use MMIO-based protocols (instead of vmcalls) for
 guest-host talk
Thread-Topic: [RFC] CoCo: Use MMIO-based protocols (instead of vmcalls) for
 guest-host talk
Thread-Index: AQHdg8MmpaHSvNikhE22H4I8bdt/HLdVAuWA
Date: Wed, 9 Dec 2026 17:46:26 +0000
Message-ID: <9bcbfbf77489cfc06976decf7abf8d12f592ae57.camel@intel.com>
References: <axJscptf4J1BxIF7@yilunxu-OptiPlex-7050>
In-Reply-To: <axJscptf4J1BxIF7@yilunxu-OptiPlex-7050>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.52.3-0ubuntu1.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|IA3PR11MB8965:EE_
x-ms-office365-filtering-correlation-id: 905e0c33-5d8d-4a06-c011-08df561c597c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|7416014|376014|1800799024|366016|261022105027099003|22082099003|18002099003|3023799007|261021121427099003|261026140227099003|261028144727099003|261021123027099003|11063799006|261102123227099003|261021135927099003|10067099003|261026121527099003|56012099006|38070700021;
x-microsoft-antispam-message-info: THKitjNCCwA7B5Mj+eKOPN4Wm/zO/FL0wyWFyW5G45E8T7WGrr487lDG2g+MSeSZImPW9dCNpR/rLRIkZg9yfGgsftSeDePpgKYeibF+vBSsJzI6ebO8ZXtIj0he9s2zEIMVz3uSoTkpetHzFMqcBSJr+BgwWmXuSNWwx+suQIjHk5mEfxqnyZ5Pm8Dh0xCsKyGB/6gEySI8lE7SCHborLv4U/P5byiuarPCv9go8+SKoO/+GugyiBi3epMtNG4BW50JDK87hZpkDb7xhGaFin0jT9MFodSD1yzD2C8Wom2F6WFwOb31GtBPxD45u1UB8aTXKKatYuzy2batkDolGuMzxASMIN7NVmXvxLLQaCfuFZxpMjSvGzrtEUz6uNddxS1ZTu2yqy0hf3N9n3PAhutQNccpXftJayA3Hfn8Hn+wbnFO9wUyQdGOKYdA6y5w8Zs1U7nGNoJ8vedbzmdAgsHRUaLTDIkugediqap+Jr5dIImAlFNhGXkYIFoB7mPN1fnYVOFSMUfZ2AkyMyS4T1+yKZ2nGZCvqbm2v0AbDGCMd/zGQboUHelTcAspMVoRuKCNqDpAUo565GLtk1ugxwO39xnjahv8PCoAYzAsR5QnMtQioCfPnhHw6SWWBXP4Ezaies4ywp7wqCuBl+R360VkptFKsEiN/mW3Sk6A3xWOBBLBHBmc5ynade8JBCVXxvUcXVZwHxE1AuZyHXAxn21nbe1e1hgLT4dgoK0Gafg=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(1800799024)(366016)(261022105027099003)(22082099003)(18002099003)(3023799007)(261021121427099003)(261026140227099003)(261028144727099003)(261021123027099003)(11063799006)(261102123227099003)(261021135927099003)(10067099003)(261026121527099003)(56012099006)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZFFWQkh2UWV3aU83anlUYS9jbzJPWHc5LzVVY0c3eGJjZnV5VDlyR1JnQTNO?=
 =?utf-8?B?cDJxTkJ6bVF0N2c5aHVmNm0wMjczOGRBU3lpTFRPYTA0YSs3elhNemZjbnY1?=
 =?utf-8?B?cnpEODZlK1hrSXhjY0s4aHB0NGNaRjZwY09tRTFmMk84bVlqd0RUVTI2cExN?=
 =?utf-8?B?cGM1Qm5zWFNHYURlejdVbExTSTRxeTEvWVpsUFJOc3lpSU1RR3I4YzVzRkp6?=
 =?utf-8?B?dzd6S0lFVld1eU5xZmVCNkNuc3U0aHFSK1FOdkszVlI4ZXdDMWx4clhlWUhx?=
 =?utf-8?B?MjhwbStuNHVMdUtJODM1aldTeVphdVJPbGNZM3ozbjVaZlAraDJYZmZXdC83?=
 =?utf-8?B?Uk40c3Rxc3N1OGJEdmpvSDN0SEJVMWhnUE15eUhoaUttZGhoOTBXS0E0MStM?=
 =?utf-8?B?bHpCTVV3QjRWb0Y5d3pLTmU1RUtFOUN6OExnY0xHekFNVGRlMWRxL3B0eFF1?=
 =?utf-8?B?WFZvRXdHbFpkblJYbm5ydjBUZDgyaUl5a3FpWFJOemFoRTY2a2VyM0M3VUdU?=
 =?utf-8?B?TDkyK2oxM2diMGhLaGtsc0Rqek8xdFNaZVJoUEJvNS9kZ1JCV2xKMHNNaDFH?=
 =?utf-8?B?eExSTFBTUU1QVm9PcUx6Uld5MVU0aUEvUG1PaXBXaTh2ZnBCTFpVM29UT1Bk?=
 =?utf-8?B?Q0ZFdGFGcmhpSUtxNzVVVGdHMUJ6RHczVlByRGNZamVvajI5VHkwZmZHRkZN?=
 =?utf-8?B?R1FRSzlTbHd3cmlaNkQ5YUU2Nld6MCs3ZEJGZkI5TkVJNlVQbjBFdTlLQ2V1?=
 =?utf-8?B?a2Myd29UMDZRYSthY1k5THNBQ3dFZXFKY2tlZlBsTmxncXlRNUFZRDJWbE9R?=
 =?utf-8?B?UnRPZHF3ZTdpWmF3djBPeGJHTVNpL09jbmsvL0VzOWpyWml5RWdMNzVGK2xP?=
 =?utf-8?B?Mjk0YXQrd25aQXFCaUxZMnA5SE5Td256VmIzRmVhcXo0dGpXVEZWQ1Jkbi9K?=
 =?utf-8?B?dG1QVjBDTWdQMHFleFJGT3B2QmdSV0JFcW8ydmxvZUNQa1VScDhLc1BBcE9u?=
 =?utf-8?B?MHQ3b1RVZnJINXZYUTUxSmcxRVIrZGFmaEJCNzAyMlZDNUtaQkpVTCtyclNO?=
 =?utf-8?B?eXEyaG5NQi9xK0IrWFV0ai83Z1ZLYXJUTzl1RzlNeHZYVHZvOFRNbUx5WG9U?=
 =?utf-8?B?NUJEa1p5WmhzbXhQejRac0hjKzhzWHp4aG1OR0NLZFB3K1pZM2pjNjhaMVNa?=
 =?utf-8?B?ZEx3ZFBTTmJSSTZQSHR0YjZDOWp2L041MUFETWV0UmxLWGVhSnZ2dWkvS255?=
 =?utf-8?B?VnRybUcvUmZlaFBENktCeHRQdm9oKzFaRFpLT1p6bkdVUmdZakpBU0ZPdE9r?=
 =?utf-8?B?OEM5RUdPaDBraCtDaUZpNUkrb1JHeGNhekhJbHozZm5Ca2dvWDZ6Y3VlVmxv?=
 =?utf-8?B?eXpEMzZ5Y0x6QmdSU0NOckNMQjBEUUluWGp0RmZha0U4dUZ3VE04OTgzamI2?=
 =?utf-8?B?bmNUa0t3T1dWKzVlK3ZFMTl6eStDb1RxQkt4Z214YlE2cUkrMnVRWHQzcHZa?=
 =?utf-8?B?V3hhU2dWbm01ckRtWVVSRHhZTTZ3T0ZOZWp4TVJxU0t1Rjk0U1d6cWx1WEp1?=
 =?utf-8?B?MElwbE90NXhFcS9RN2xJOGlMS25RYjlaelJkNUtGWUdSYmlORlRuWklNdlJC?=
 =?utf-8?B?YStDa3ovcXA3cHVzZS9WRUYvWGRNTUYrcTRzU0t5Zmp2QXptUnVYZHArSlVV?=
 =?utf-8?B?UkhUWjZaWjQvSXZFampNZTArOEYxT3Nncm5xc2d0NElyejJIOGVLNmhma2tI?=
 =?utf-8?B?T3lEOUtWRi9zU09EdkI2KzFFYzV1RUVXYzNMclBqMnQ4ZU1xdWNPVGlGc2JZ?=
 =?utf-8?B?T1gvRmc2dytOMTJsUmowa29HaDBhZ21zREw0d0ZNTldrMml2WmQ0R0ozRVFP?=
 =?utf-8?B?c2lWWHdod0hXN0xqYnl3ZXVpazI4QXAxeEZ0SFZ4emd4K3NuZmNhdjVEOHUw?=
 =?utf-8?B?OE9kbUdobmhoNnpmRjZ3RzJaTmdSemZDVlgxNHYxaDBGMWNFQjFuQjVNM0RL?=
 =?utf-8?B?d2FYc0dPVHJNU0hOeHFIbVpUM2hFcVBsWFFDMW1nNEZQMmVmNUV0NzBvdzM4?=
 =?utf-8?B?eWgveFVCdEF3Z2QwREdVWXN4VlBlZXM2NzNOdmFDZmVZbUE1eFJjRXhzcGh1?=
 =?utf-8?B?YkhQcWcvKzBMVklqZXo2QTlUT2prbWhmSGg3ZWdNdnVJRnNKa2lldzd6MXRU?=
 =?utf-8?B?aFlTQWwvK2IrMXNnWWZJL0R5Unk2QW9aakhKQ1EybkNCY2N6Rk83RGRxM2Ir?=
 =?utf-8?B?Q01oaFRnenB3NE0vQ3hOcHFQdnA3NFpFOWJPaUlKVm83dVlGY25IdERGZ0Fq?=
 =?utf-8?B?WHYxV0V0VUVKc0U2LzdHc3pyUU5aanFYVXZGc3RkUW4wT1hQU3lXNXFEbm4y?=
 =?utf-8?Q?AyOK50aw6p9aFs5g=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <0EC74581509A3B41A109B3C8B2A985FF@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: JDpSHDOzWBi7QZr3l7+PQKFrEmELbhPah92EnpYvGEJGt3pUDGdFJ5N6L1ASXml6Xa5liIJh0lkslNbgY1V8639ucOoA+EXEvo80NJKRTu324kUTQUw5XS51QgZERKoKbzw9BXcgt7VZUng5FcoszveSu/YsRlnhHBsar2kH+LmlQF7sHIHbkFJCTBXUSwRTeHav8o+VuHW99Me5MzvafrRdx0pIm+mpU8YOczI1i6hjm6wjCv/3c4gMO51rFPKg5WWz8TZVCgCuyeYIzBc19rbxRPLoUCY1I244FDOeRrfZNLb/SXEuL9nGne/L3pGzuj77/kkVK9HbVYX9Is8pQA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 905e0c33-5d8d-4a06-c011-08df561c597c
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 17:46:27.0073
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: fKMEUBNuSlXmGUUqvBJujeqOaejTg+WEKoMMzrm+SVOx11pf9U9GjiGOZaqLwJ5bzwsw6h3Ev1wLzgn61hBZtbA9cPU29SGNmu9sYTv72dc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB8965
X-OriginatorOrg: intel.com

T24gRnJpLCAyMDI2LTEyLTA0IGF0IDE1OjMyICswODAwLCBYdSBZaWx1biB3cm90ZToNCj4gSGkg
YWxsLA0KPiANCj4gVGhpcyBpcyB0byBkaXNjdXNzIHRoZSB1c2Ugb2YgTU1JTy1iYXNlZCBwcm90
b2NvbHMgZm9yIGdlbmVyaWMgZ3Vlc3QtaG9zdA0KPiBjb21tdW5pY2F0aW9uLCBlLmcuLCBnZXR0
aW5nIGEgVFNNIHJlcG9ydCwgZGVsaXZlcmluZyBURElTUCByZXF1ZXN0cy4uLg0KPiANCj4gTm90
ZSB0aGlzIGlzIG5vdCBmb3JtYWwgcHJvcG9zYWxzIHRoYXQgaGF2ZSBiZWVuIGFncmVlZCBpbnRl
cm5hbGx5LCBqdXN0DQo+IHRvIHN0YXJ0IHRoZSBjb252ZXJzYXRpb24gYW5kIGdhdGhlciBmZWVk
YmFjay4NCg0KV2UgYnJpZWZseSBkaXNjdXNzZWQgdGhpcyB0aHJlYWQgYXQgUFVDSy4gSSBzdWdn
ZXN0ZWQgdGhhdCB3ZSBpbnZlc3RpZ2F0ZWQgdGhpcw0KYW5kIEkgd2FzIHN1cnByaXNlZCBidXQg
ZGlkbid0IHNlZSBhbiBhZHZhbnRhZ2UuIFNlYW4gc2FpZCBoZSB3YXMgInJlc2lnbmVkIi4gU28N
CkkgdGhpbmsgd2UgY2FuIGNsb3NlIHRoaXMgaWYgd2UgYWxsIGFncmVlIG9uIHRoaXMgdGhyZWFk
Lg0KDQpCdXQgb25lIGxpbmdlcmluZyBkb3VidCBJIGhhdmUgaXMsIHNob3VsZCB3ZSBleHBlY3Qg
dGhlIFNOUCBleGl0cyB0byBiZSBsaWtlIHdlDQpleHBlY3Q/IElmIHRoZXJlIGlzIGdvaW5nIHRv
IGJlIHNvbWUgU05QIHVzZXJzcGFjZSBleGl0IGFscmVhZHkgd2UgY2FuIHNoYXJlLA0KY2hhbmdp
bmcgdG8gTU1JTyBtYXkgYmUgd29yc2UuIEFuZCBnaXZlbiB0aGF0IGl0IGlzIG1vc3RseSBHUEEg
YmFzZWQgYWxyZWFkeQ0KdGhlcmUgaXMgbm90IG11Y2ggbGVmdCB0byB0d2Vhay4gQnV0IEkgd29u
ZGVyIGlmIHdlIGNvdWxkIGdldCBzb21lIGlkZWEgZnJvbSB0aGUNClNOUCBmb2xrcyB3aGF0IHRo
ZXkgZXhwZWN0Lg0KDQpXaGF0IGRvIHlvdSBhbGwgdGhpbms/DQo=
