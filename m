Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797427241;
	b=pqiN5txB/5JUzERD0eV+G6i7BTx8Wr25s7Gbi2R9jIcbnMuyw7KuFvcpHdTQbCiy+kPP
	 /xxGvVMaitBL5KtrWxIp8DIPKxqCELxVNyZfTEpeL0gJQL9rAM5wBtI3CxOtEqjw/zW6y
	 Qz6OwpcSV8rHInX7EvkE/37oLom3C1dAxq72M06wv80XgVq2JGi3z9KwTBD5U0SObwaIP
	 56CM1OWUBQ4ysE348pfXH6mGdWWRyO5A8DXkKj4buPonwlN8IqSi7Qf+if9Nnqjbqdy2a
	 vktb6Jk9EkdgaxdYNc3Msb24tK1RIfBg1dTQ5CnzAaGjEvTgoGTeXVt8dDDLECKzkxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427241;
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
	bh=V1K9DuG4vOOWoHkJ4qQ7f2A80pfLYWBA5lxD1BvcTFs=;
	b=CZ7QlVyF6PYmJNzTVk1ladDF7k57EuH6quJhVmzhO7hZb1FRqgDEcS0JD6+nYTrE2rCh
	 W1Gy3xXs1NOxY8k1jGNnabaY0hxqT0KViSodgkVo/2euQTiewaIhXkenl6Rhau1fdMMBv
	 jE5yfgFCMiHZLrRxnQNoMXwq6jcw547SMhSLIfk7VnBuqQwsqWqr3xAMgkXVYBeOYq6Nw
	 mGgOuwSqG1g2rTE+gS3T7imikdZT5RKHfBm5PW3vwY168NkGZeRVw574spqrvbpCwHvrf
	 n9nNjo8qJVdydXUf7mVclGqkFOtqQhIz9ouKn7e6vhAk04fGsfbBsGEyOhqSsiuMIrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hddsdus6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA14B606A320;
	Wed, 16 Dec 2026 13:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA14B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hddsdus6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797427241; x=1828963241;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=V1K9DuG4vOOWoHkJ4qQ7f2A80pfLYWBA5lxD1BvcTFs=;
  b=Hddsdus6dxaMkvwk1YqYD9GYLrSh7fg2loBnNa9pfRkbuk99eEceZ8My
   My0Rvl7QxoSIpL/ZOw67C1SLuJc+1lSCCql9VOtVeWFJgziVBE4fIgfxf
   CrX0WKNYWM4HN4/DBGEgiBF6HqnqrCXllaDHFOMv8hJIC98Ez8LMNc+Gg
   KGSnD0gwTVIZbodFasl1PV/QGDSnkZ/vDvVJ60nXxeCfx8aEFH1d8JAob
   Cde3pedXgb4/rKKZBKcxPcfmBcaQgcshr1qYDo7siikn25NiXh+CX/8s/
   Hr/8CQGp0OIrfk4V7KCKviBIn/XYcHNJfAqCeWtB2Kh5sM+w6kniR4HXa
   A==;
X-CSE-ConnectionGUID: j2ZVff0yQha/fQg8LqYdtQ==
X-CSE-MsgGUID: MAZeVePSQLy86LA7UseLiQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6388358"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6388358"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 05:19:05 -0800
X-CSE-ConnectionGUID: s5CDiFxuSN+QthmsUJOzBQ==
X-CSE-MsgGUID: aJPEOwJDREqb/wIEvpvi0A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17586390"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 05:19:03 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 05:19:02 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 05:19:02 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.61) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 05:19:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t22C8hRr3P/Bxp6sZfVom4jkd54bh98distH0Q8zue4NLvz2nbNP/MBlV4mm027Hm5/qk2Y4yez7m2+n/WgdoZPlCPSeZcam9qj8lnVAqU9mtQyQKn/sn9Ux+BQba0Ko4mk4Swji9ndheoH335jqmutP/gwWPE2ByliYyQyA4BpUNnSylsHVaCOUzNHDnUbOZG5fsqgmRJvx06mQ7UBymjjYtS9PgHkBi3kRF4zDBqCWN7NI7/OfmOP63A9COWbErTxfgcHsL9rK4ZN9XwIk7p2cYs/9goBGX6Juxd0SE7sCkJ3Nk02pHpel1DFKWYDZ7uO7ruBWi7dsGWDoyRRbdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V1K9DuG4vOOWoHkJ4qQ7f2A80pfLYWBA5lxD1BvcTFs=;
 b=sGLCO2yjTZn7ppFazxlKPF6pp2d7ILjiTQCkx6KM0tDpPkeEX4RDZVUNVdvgLbiT9yWplWRsfbFZQQkBGRVsOrMPaBQiitsicgsGHJ+vlMg2C2Ez9fXCSBYfqXxvjipYqqE1lx6K8ynOyWtU+j1UMFdX2+0dV63klVWWiu0bOjLASFRmQop8UmFZYb90it+qOcgknpxQcQ21iMW9DwW4Gtg6+Mwm1whUvsHUZh2zopc8IhU1HZjyEorTzFuHh+ynyQEVL50mYUIURbHkmJwnJKp8r3bnc5hYLQjh8Ku45LfmrD6rxeOU9rEX25+qe3h1gVDCnhe4krXZye+N6MPxhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from PH0PR11MB5902.namprd11.prod.outlook.com (2603:10b6:510:14d::19)
 by PH7PR11MB7552.namprd11.prod.outlook.com (2603:10b6:510:26a::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 16 Dec
 2026 13:18:57 +0000
Received: from PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37]) by PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37%5]) with mapi id 15.21.0709.005; Wed, 16 Dec 2026
 13:18:53 +0000
From: "Jagielski, Jedrzej" <jedrzej.jagielski@intel.com>
To: "gaohan@iscas.ac.cn" <gaohan@iscas.ac.cn>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, "Chao
 Wei" <chao.wei@sophgo.com>, Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, "Brian
 Masney" <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?utf-8?B?S3J6eXN6dG9mIFdpbGN6ecWEc2tp?= <kwilczynski@kernel.org>,
	"Manivannan Sadhasivam" <mani@kernel.org>, Bjorn Helgaas
	<bhelgaas@google.com>, "Paul Walmsley" <pjw@kernel.org>, Palmer Dabbelt
	<palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti
	<alex@ghiti.fr>, Richard Cochran <richardcochran@gmail.com>
CC: Chen Wang <unicorn_wang@outlook.com>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "sophgo@lists.linux.dev"
	<sophgo@lists.linux.dev>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-clk@vger.kernel.org"
	<linux-clk@vger.kernel.org>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>, "linux-riscv@lists.infradead.org"
	<linux-riscv@lists.infradead.org>, Icenowy Zheng <uwu@icenowy.me>, Yao Zi
	<me@ziyao.cc>, Han Gao <rabenda.cn@gmail.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>
Subject: RE: [PATCH 04/12] clk: sophgo: sg2042: Watch the input divider for
 rate changes
Thread-Topic: [PATCH 04/12] clk: sophgo: sg2042: Watch the input divider for
 rate changes
Thread-Index: AQHdjVvqlyTFbzRmVEClIN65r/BO+rdfpROg
Date: Wed, 16 Dec 2026 13:18:53 +0000
Message-ID: <PH0PR11MB5902E90A8C92BCCB91B92FAFF05E2@PH0PR11MB5902.namprd11.prod.outlook.com>
References: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
 <20261216-sg2042-pisces-v1-4-f0466c2bda53@iscas.ac.cn>
In-Reply-To: <20261216-sg2042-pisces-v1-4-f0466c2bda53@iscas.ac.cn>
Accept-Language: pl-PL, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5902:EE_|PH7PR11MB7552:EE_
x-ms-office365-filtering-correlation-id: 42be7afd-dff1-4dc6-0a83-08df5b772202
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|376014|7416014|366016|1800799024|4143699003|11063799006|6133799003|921020|38070700021|22082099003|18002099003|56012099006|261026140227099003|261102123227099003|261021121427099003|261021135927099003|261022105027099003|261026121527099003|261028144727099003|10067099003;
x-microsoft-antispam-message-info: FBE5UowP/m70PyV9Gz9lw9rlbZCIj5gOLzSJc5ZU4ypwL1mMQZxbXvcc+tGkF63+sjIi0/MUhKwyaJgmaH51mfjWb29SgN9wfpllgmpIfirXSSHItcglrSxWkvtfj4+A0KxcH4G2IdhXxDwNvDyLuPYOcJ7WL5pP3Ep0TE8w/IpbodlOwZMxW/F+fD01pxeerfRFDIQ8eeFQ4/jgY8yudS8OA0TadJaD8cOmasR5gZq1rxMo/xfYDMfrkyzlct44Wy/CL5si9R73caiDduZAVPxzkgSDjlA3w0zikszh8Z+DbHmkWYMRB56jhV3z4a6tMzQfX0KxrKElmTvhbdrO+q0/+8ZutT/65WlFIe+zGf42zw+HaMPqyxKpx65yKR8iYgMgQlQXPzzudczrtsJEhJHYSqhfkKHf294y0uQjLlcJ5DEsDxpSxNyZUTmJqQtj3ZhrrAPNyT//cvZVxLEc/yuTcNcQBmeRlJJRA64X2SJmYgPPNYbN+bumNcTEsVCRo6EDG3OVt6mM8PuBSRjM+lft5pdLtZg5pPnFFf0ieIP1qkgP8s4yLvuLZSeRAeJOQ97M+hy6PTJRh/EU4F1kCim7OeCkK/hUJKujb/N5iL6cogth85Pa1C3zyzo27WL9hg/QBtXZqwINu4IRzjNoSpZPJa9UCteBcXUcfttrG6walaGX/KZc8GaSVS62uBa3OQB0U5PuOwfghowSmhBItDNyi5Eg2psGve5Yy5wJ+OHifH5+iVvvm8ACcBVNcm0m
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB5902.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(366016)(1800799024)(4143699003)(11063799006)(6133799003)(921020)(38070700021)(22082099003)(18002099003)(56012099006)(261026140227099003)(261102123227099003)(261021121427099003)(261021135927099003)(261022105027099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?eWRGeHdVYjViMGVWeFdkV3FWY3dKQTEzdUs3TnZQVFJKOGRhOEwvZmJyd1dM?=
 =?utf-8?B?d2pnelBVTHBydWZhN3FwSFhhSDZIQjUrUDZ0MUpnb1RPVDlUMFJySDM4MWgy?=
 =?utf-8?B?eWNtSmw3c0p5L0dBRG8wRWpSVlNXUEV0VWxPb1RGVVAwTHJwdU9EemF6SXph?=
 =?utf-8?B?aGkvbCt4RWtLOEpPdDJtSThZd1A4a1FjMC9SSGtWbzhmSGRaZ3FuZDMrY2Vo?=
 =?utf-8?B?WEwveHNnQUpMZGlWNlRXd1RvV1NwNGl2K0NtNXFHdE16R1o4amNNK3owUlpM?=
 =?utf-8?B?MEwvSDlYcWFaenpxSC94RTB5a3ptOFZZRDh3YzRFMk1wUXpRMHpUQWVpUTQ5?=
 =?utf-8?B?cDlrS25EZkZSRnNkdlB6eUNZTmJYK1ZreWpGN055ZEVjb0FKelpJeTNYUVAx?=
 =?utf-8?B?RGdUMU1Kb3lFQURPRU9qeUhyZ09kbnp2TnZWcWtZNTZqeE9wU0NCbkM1YjZK?=
 =?utf-8?B?a3V5TzdjR2FQeEU2MkhVVXBJOGdkdmFxczdYYVlSZ0NEMnMwSVFNOGRMVlhx?=
 =?utf-8?B?NzIxS0V3R3JBUW5UYzZ2aDFjZzZVR05TVDJGS3drVUd2NFZwMW56cERMR2Js?=
 =?utf-8?B?em1XYnluZWtBMXNLQlFqdWloMEsrZW96OFB2cVhObFdmYmZ3UENxeU1iZUM0?=
 =?utf-8?B?WU5FTzZ4QVlYR25SN255N3ZvL1pQRG1DK0s0MkVQc2UvYzh1cHZBSzMrZzNh?=
 =?utf-8?B?Vk1INkwzak9uNzZmWG1CK1BvKzNzazMzNTdtcTV0UWpsWktoZkV5dk00bGJ6?=
 =?utf-8?B?akp6OE1YaG0zZ1J3YnFJMU1oY2VNeVplOGpwbFZ2WEZCOEdybG9tbWJPQ2dF?=
 =?utf-8?B?NkNIUkd1eHdCeWJ1K1F4ditIU3NFamRlWEQ3UUxVVU9yMXp5WkhUQ2FRUFFN?=
 =?utf-8?B?M0dqcUlKMHMxbU0vWEs3WWVYeEpYSGRYd2NiemZ5YjZtL0N5MzVDZHdIODNI?=
 =?utf-8?B?NjZBQUFVaU5Eai94VUIvM29ZUTI3RE4wOTRRd0RUUEplNWFxL05jd1VCTzdL?=
 =?utf-8?B?V0pHSDg1L3NNT3FBZk0zNGxVMkYxZ1JmbmlRRmgxQnA2MlQ2YnJROEhCQ1po?=
 =?utf-8?B?ZHNRcURRandlazBRbHF2bStrb2FjSytnQTIzbi9TVFIvSnZjbkxHalBxWTEv?=
 =?utf-8?B?YlJZcHhKUUxMajUwL2JCdzZRZHJNQ1VsaHdKbldpWkwwYmtmYTgvMTdXelFC?=
 =?utf-8?B?VllPcWhqU3Rqd1RJMFBOaVZ6SjY4YmpVanZybTl1Rm1TbzJ3cFpndmovZlh1?=
 =?utf-8?B?ajRMa2FOV1VDUTUyNEFBN3BTclpKNUZCb2ZxdmFRbFI0QVQ5OFBleE5XQTlD?=
 =?utf-8?B?RUF3Zm1OZzk5OUVDRXQrd0I5aU1QWjM5RnFHalFCT0JudUR6YzVOK1d3cVNl?=
 =?utf-8?B?RUtGSlo3dVZLenZlWW9PK0tGZmhDOUxqalllSlR0cTBRclo4Q2t3cDRvaGZL?=
 =?utf-8?B?Z3A5bGkwNmxMWHNzLzlTOCswVG9taFpsOUVMd25HVzdvRW5vOUVvTTZPQzI1?=
 =?utf-8?B?Q2R0eXExcXU4SElsY2JpVGpJR2t0SmNhcXJLNGVOaFUxRHlZUW1raXZJVVkz?=
 =?utf-8?B?Y0tYQVdNRm0vbHdaczFZWWlDRktxNGcvS2RhU293ZXhHRUxJSk84R3c5WHlN?=
 =?utf-8?B?Si9tbjB4dGZaN0ZFZGkxOVRlMVhKS0hQMWxGZG4vK1l3bG1FM1hDYUFYS3RC?=
 =?utf-8?B?eW1jK3lINWJOY0g4NVNZZjZDZjc3a2VNSjhjdENNenkvN1AvNEhzK3E0Ymg3?=
 =?utf-8?B?NDBCRi9vRSt1TkpqMmhmTzdVUk8rVGJia2NVSXcyZUtpZHJrRUFxTFRmMFhH?=
 =?utf-8?B?d3VUMk1xSC9VQmNVYnRZZmphdmFGTVlwdjRBY0R4MkZpejllVHFoeE00Z2NN?=
 =?utf-8?B?QVZIdkd2NUNodXlFSnRjSjh1R0I2dHE4ZU1jdHdra0VBWG5xbmYvQ1gyUUFu?=
 =?utf-8?B?RklhaW9rKzlhd010M2xueXRhWk92ZWp5djE1VWYwNnBSb0tlRFVqUlhweHFQ?=
 =?utf-8?B?aFdoOXA2Qjl0djc5Z1JpSW5EUzk2NU80aDYyTnM5YkFhOWJ6a1pGZ3NzWTRy?=
 =?utf-8?B?WWwwRWRjVlBheFBpVURoWWdOVnNLeHFCVTZ0dXprV3dXbG1EN2NiWEQydzN3?=
 =?utf-8?B?a1ZjdGpwZmdtSE5DOVVtS3lSUjJtOXllbzQ5RFFiNWFiR0tOWmNLRit6NFh1?=
 =?utf-8?B?SE5iaFQwNTA3d0hKMVNVbVc4ekZaeEwyR3dhRjcyd0FCeFhqNjgvR0MyMHI4?=
 =?utf-8?B?M3l0MGFoT1FjZHZKcFUwQ1BzRmQ1MzR6aHI1cXlNU1V2VEdwS3VxOWc1cmNz?=
 =?utf-8?B?azFxc1JxYUx1VlRSNUUyQmorV2ttYXZqb0lmTzQ2d3YvaUVkb1oyQT09?=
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
X-Exchange-RoutingPolicyChecked: fPHRKN43PTZSquHwxg5Gls9jONQ0jbbQCPTnD5UwwSqH57dvJqZwtqDRpSpcZx1ZdTxFYlm41t3JifGqOK4hSjjzQGMQJVh7mtC+EyKcNKOokCwky/OnraZ7nsNwH7fyMKNWUXC3SD4o5RYfkQfEnAoazSNhm1ab4MrQipWqbv+ifi/IUad+X3Zn+eEbnX0nVhEz+AUbw4y2D/ZGZdg4ngR37N9RzeSsARNiwOl87V4yL2nuDspOGJgbjs+Ad+Xoc68EVbNF06kX0QdIKeNqDk3xi6SHjAXY+e9PnT2ipg0lyz5HwxrtjXMpuv/SakDhW7a/QSwfJ9h+oC9ZcEJG9g==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5902.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 42be7afd-dff1-4dc6-0a83-08df5b772202
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 13:18:53.8780
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: jl4P0iHSh2k4BuaSCE/i1ZHXlT/AI+cO/LiWboiiDfZv5eOIGV2viuRICHYC2+HqASAYH7gGEmT4dSGOgqbtzFuGrSbSNRln2n1swP+TDGA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB7552
X-OriginatorOrg: intel.com

DQpGcm9tOiBIYW4gR2FvIHZpYSBCNCBSZWxheSA8ZGV2bnVsbCtnYW9oYW4uaXNjYXMuYWMuY25A
a2VybmVsLm9yZz4gDQpTZW50OiBXZWRuZXNkYXksIERlY2VtYmVyIDE2LCAyMDI2IDE6NDYgUE0N
Cg0KPkZyb206IEhhbiBHYW8gPGdhb2hhbkBpc2Nhcy5hYy5jbj4NCj4NCj5BIHJhdGUgbm90aWZp
ZXIgb24gdGhlIG11eCBhbHNvIHJ1bnMgd2hlbiB0aGUgY2FsbGVyIGNoYW5nZXMgaXRzDQo+cGFy
ZW50LiBSZXN0b3JpbmcgdGhlIHByZXZpb3VzIGlucHV0IHRoZW4gdW5kb2VzIHRoZSByZXF1ZXN0
ZWQgc3dpdGNoLg0KPg0KPldhdGNoIHRoZSBtYWluIFBMTCBkaXZpZGVyIGluc3RlYWQuIFN3aXRj
aCB0byB0aGUgZml4ZWQgaW5wdXQgd2hpbGUNCj50aGUgZGl2aWRlciByYXRlIGNoYW5nZXMgYW5k
IHJlc3RvcmUgdGhlIGlucHV0IG9uIGNvbXBsZXRpb24gb3IgYWJvcnQNCj5vbmx5IGlmIHRoaXMg
bm90aWZpZXIgc3dpdGNoZWQgaXQuIFBhc3MgQ0xLX01VWF9SRUFEX09OTFkgdG8gdGhlIG11eA0K
PmhlbHBlciBmb3IgdGhlIHR3byByZWFkLW9ubHkgbXV4ZXMuDQo+DQo+Rml4ZXM6IDQ4Y2Y3ZTAx
Mzg2ZSAoImNsazogc29waGdvOiBBZGQgU0cyMDQyIGNsb2NrIGRyaXZlciIpDQo+U2lnbmVkLW9m
Zi1ieTogSGFuIEdhbyA8Z2FvaGFuQGlzY2FzLmFjLmNuPg0KDQpIaSwNCg0KYXNzdW1pbmcgdGhl
IHNlcmllcyBnb2VzIHRvIG5ldC1uZXh0LCBzaG91bGRuJ3QgdGhpcyBvbmUgYmUgZXhjbHVkZWQN
CmFuZCBnbyBkaXJlY3RseSB0byBuZXQ/DQoNCldvdWxkIGJlIGFsc28gbmljZSB0byBhZGQgdGFy
Z2V0IHRyZWUgdGFnIHRvIHRpdGxlDQoNCg==
