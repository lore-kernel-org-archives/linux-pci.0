Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797517679;
	b=bc55kNix20Q9lkNiFxysslZvS0djKGiy5vjt/K5APEOUt4hTD2+BZbsuLVLFRDgtoJYI
	 5/vUalKd+zIHqKAuJibLHF0qYRZIfxYL+pmZ6BZYEpxc5c2/KiBq8lhEAehqIgT7vniOV
	 RxhSTUwUg6oFD2F7mVqt0NBQpxA7r0SV0i2NUCeGvSp4/WwNf9FN4clWfrNUDimuJC4wZ
	 7zgPOVYuIGn8pyoewEwPMYn8U+V4RNh7w4t4aM7z3xN3NAOL8lpxVP0JmUIalIEZdeBOG
	 FLiwfDMRlPkVJipYMuWSHCq5MteWcSDKPjGS2n6yNRqz21xc8r+mO7k4Qw4yLAGjVXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517679;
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
	bh=wiDb4nzslivRO+DNnbfKLdW8L61D8ttRIVsqhvboxRE=;
	b=0TzSfDtlR7p9aDTVdO001SozN7eLomEryL0c8z9YddqNvQOip7uoHCREGxxJd/e+lkx+
	 4ScSBqXE97NXoEaFqaImeAdpnKr3heVsCl7TOlGxrdDD3I8qVpRlOVEp4B02Z6R6aaNFo
	 xxY4Kz+mtLq2EWhkkwZgvcSVMl6hnM0SRWhT0k/ZNG3DHFQgYO/7SuJGTkluHzUuD+7az
	 ScgL5zK/XJ3rLIs1OB9P9YNJQ5ScTEIL/oUzzrfm0V49Xcpe9edjQIs0gnIwBaOttbXzK
	 D8E6OaEOz1fzJWZn3nvuAMECLmACrD/i+N0NOay9DB71zEoxv/XqMJSL5i6ZaA9trYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="G8fG8/wW";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF9F2606A32E
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 14:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF9F2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G8fG8/wW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797517679; x=1829053679;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=wiDb4nzslivRO+DNnbfKLdW8L61D8ttRIVsqhvboxRE=;
  b=G8fG8/wW2sOI+z7x6s3FNRn5gRD/tcIYtvCoyZlfes82quUt2NwdquBC
   EHz0uQ10yxctXcQyOdAiqNpj/9HrHiTwflPfqIIn1A8X0R4hqqXjM63s6
   Lozdi3Qq9u867R/GDjA/mJEHIcV1NnTWH2LcJB2H7eoCqIdl+qVxopRNz
   kMeo2ExlmfofnXU0yIemf96mPyxsICC8MTKH70qeqnfI70WR/ZK5yjeiw
   U9u5skvHmx5Y9zpn2IN3qLqigHBlNa666zlbkIgqcuLayeTBbkKhLov3i
   BfpDWnyzMDDHbHj42Qzgxh/KwCv7wapGTdrobIDrJSLqxYWtNzlztIfdV
   w==;
X-CSE-ConnectionGUID: e0sau68gSMCJ0BCezNV80A==
X-CSE-MsgGUID: ymlKeUOyR4GKa9kgw0/ukw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="171111"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="171111"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 06:27:57 -0800
X-CSE-ConnectionGUID: NzZpmn4/S6eZnyNJzZLG4w==
X-CSE-MsgGUID: 1SCqfJ4dSJSv9l3tZ+blVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9207959"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 06:27:57 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 06:27:56 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 06:27:56 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.68) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 06:27:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MeyEWpNwF+QZ83WHRN1xblIqZ55kTfaVZkXFk8LriAtxdYGCntcLQepccINstbVrIdyjylIp5aHML6fxdb4Tkvdhh31eD35hTFMUaiORO8WQL120OKFzi1SyjpYoGh4ti4vqk6d0baEK23YS7e4dQ6Q02Pack1+bypFzukzALXCLHTDhNoZIKbNm2qK78Urcjub0XU4HT1jn/KyJm3w2dQVHcOq6H8JCum42PbEBKGQUgJqlufxMwC8zWwkyswSTa6J5Ma4gBgp3Yaf9spEXW/HGuLfg19upcMSWpU8dbyrENMbKUmL8IZ5TkPg+5uFW06Ilevo8WJy5ko+pfrHWoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wiDb4nzslivRO+DNnbfKLdW8L61D8ttRIVsqhvboxRE=;
 b=jwXdTEezPuoG/zqII7r7UepJEQBkujkqOEIg9wU16NByyV6jJUHibCzt9vbFB2nuC+4om2fKQR0XhiuACVebXUP+QUcj0QVT4kPvywYTnFiBZ90looiEAUwOIFxRhTxOQaWUVz7Ch8OlsSs6mBT2FnE7lm+xvO/u+VaQ9R54fyXvp5WrKpGCK6LFw/MOB0UDR266ZRBUdBqZmvVQZjd78oUZzobOjFjoZgvKq7OS+ZmedaM3i/CUJPc+kv79FPEN8nlepnMAlN6sLt+6C6JnSYbeR2fLGp2Hj4O6CLHISuuyptmvr/WoWfmPbap7ZNBJ4gVYJDrd8GF91JdPJSASDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from BN9PR11MB5516.namprd11.prod.outlook.com (2603:10b6:408:105::13)
 by SAWPR11MB9758.namprd11.prod.outlook.com (2603:10b6:806:4c9::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 14:27:54 +0000
Received: from BN9PR11MB5516.namprd11.prod.outlook.com
 ([fe80::f398:99fa:be15:463a]) by BN9PR11MB5516.namprd11.prod.outlook.com
 ([fe80::f398:99fa:be15:463a%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 14:27:54 +0000
From: "Grumbach, Emmanuel" <emmanuel.grumbach@intel.com>
To: "helgaas@kernel.org" <helgaas@kernel.org>
CC: "thierry.reding@kernel.org" <thierry.reding@kernel.org>,
	"mmaddireddy@nvidia.com" <mmaddireddy@nvidia.com>, "Jamet, Michael"
	<michael.jamet@intel.com>, "Korenblit, Miriam Rachel"
	<miriam.rachel.korenblit@intel.com>, "sashiko-reviews@lists.linux.dev"
	<sashiko-reviews@lists.linux.dev>, "lukas@wunner.de" <lukas@wunner.de>,
	"treding@nvidia.com" <treding@nvidia.com>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>
Subject: Re: [PATCH] PCI: Disable NoSnoop and Relaxed ordering for Intel
 wireless BE200
Thread-Topic: [PATCH] PCI: Disable NoSnoop and Relaxed ordering for Intel
 wireless BE200
Thread-Index: AQHdAUruh/HWEZwEC0iMA6tK8iUSn7ZImB0AgAAE6oCAMTTxAIAABOIAgAAe6wCAARjQAIAAHZOAgAhH+4CAAAUPAIAAEYwAgAAGZYCAAAi/gIAAsEyAgAFxSwCAANOCgIAAFZ0AgAAXJoCAAAJLAIABQL+AgAZSnQCAABxpgIAKbjYAgMmHAIA=
Date: Thu, 17 Dec 2026 14:27:54 +0000
Message-ID: <3980d971ea4d6831eabcb5b52e4bbb2669f05a81.camel@intel.com>
References: <20260804173927.GA1845060@bhelgaas>
	 <c191d2f7e3672bc50864696bb53467cfa775c45a.camel@intel.com>
In-Reply-To: <c191d2f7e3672bc50864696bb53467cfa775c45a.camel@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.62.2 (3.62.2-1.fc45) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN9PR11MB5516:EE_|SAWPR11MB9758:EE_
x-ms-office365-filtering-correlation-id: cf69ab2b-9c80-4a84-5700-08df5c49f01d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|261102123227099003|10067099003|6133799003|11063799006|5023799004|4143699003|38070700021|22082099003|18002099003|56012099006|261021123027099003|261028144727099003|261022105027099003|261022075727099003|261021135927099003|261021121427099003|261026140227099003|3023799007|261026121527099003;
x-microsoft-antispam-message-info: tcFvdir2rUw89iKSysV80nbMZBrYfsuicqxOAQvCPGQrdKEyGLR4GME8LRWi+BjDoHiX6wlkSLSwXRn9Gv5Qh7IylWVHIk9PeRzITCHELafoWeOSSkYcsHJpJH/0jdzpytL1GaAlBvIaa2IizfoZdEWpWcAXi7S36gyfaJGNDhgHNzvFN+vB6SwOSVn+6j4N5cjUQsTPx9zUvCU/EbzMjOqhTFKEmoHh4FbCqKnqIOaGxKtLNNNIYl/HeiZ2BZsSDjBUZi/6P5IUjU8rjW3nk+3Ez+w7F+Cu+OgOOwv06Ist01zt/YJfBIedZoxRXX6LudRllHjhNFzfcqcd4ei/afalW1F2BO0HfMlGI3qxtG/H4Nb0Bn9ffunKbWh43601UHSmU2Hlo9MN90aaF08QZ2NPLgS6DYh0KNJR12VRYs0KUzjZDZHwZ5jrM3k6DW/WW7bNliEr3KcqgVieTo8/6lZZ6fPpzH2/uLxOqp5SsVSNfmzt+dDZOrqRxG7hP6uKhMbexh8ExNGaI5tdri00+Qi6qv7caJuJxZldDmC1O1GZfV3ogU4SbiST/bJycTDt/5t+g8hQiqS0gr2a4zNTWz+SwOIiynF1nxa52Zdu8nc4mlf2ewsNaMcXTbI3/a+tJ+D8pxRjq/k3Dvp0Vjhbzw46YHxY5veZ6uBPhd6F07rvyCvfFGHHRSZ2do9Gc9+hkZ+H8QepIsz18kUu414ibTca9cVChVGRRk3XxJ4XpQ8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR11MB5516.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(261102123227099003)(10067099003)(6133799003)(11063799006)(5023799004)(4143699003)(38070700021)(22082099003)(18002099003)(56012099006)(261021123027099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021135927099003)(261021121427099003)(261026140227099003)(3023799007)(261026121527099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RzJSUW10bzZBUitRaDJ0RUE1a3NzRWFwSUt0WFFMWHE0Q3J2QkVvQzJNZHda?=
 =?utf-8?B?SFVYUXpreFZGWlhZVGxmMmZ5OExJM1ptL09PdEk1VXhidHRtLzhZenMzVk1E?=
 =?utf-8?B?b0NGODdHcjZwYThkZU1vYVUzOXp6N3NHckh3b1lrQVhBalJ6RHlCNU9ORjBy?=
 =?utf-8?B?cTJGVDFETHZRMFAxd2ZyQktnanVwNDZhK0twcUVjcG9zMHF6d05DVmRiQWFY?=
 =?utf-8?B?d09ZaWNrV2lhVTV0M0ZiMXdtc3Z2aE0zVW1RdWwzVXgrdjR3YW14dWxHYUZE?=
 =?utf-8?B?c085WWV2ckYzalk3d3F5OWg1UEsyRUF2WXhNNGtQMHMrdkVlT25ldFJHVEF3?=
 =?utf-8?B?QmswSVRaZTZHaVJpSS9WTzQrdGdudy8wZElndzNSV1F0ZGtldnpFbWkzRXpN?=
 =?utf-8?B?VldVN2pMcDFpMmk5dk5veTU4MkNONVdvenZuZ1ZYeXBodVMxUXVnTmpkQXBa?=
 =?utf-8?B?Um1vVllPVDBiQWl6d2M3OVdkdXdZTUhBQjhSY2x4U293RnRjdmJrbmoraGVw?=
 =?utf-8?B?NjZ1Nkt5Yk03K25DWmtnV3V0bmVHdWFDaEE2WU5YVEVDNDNqQnVrOFA2OVE1?=
 =?utf-8?B?cWpQSW05R3hrSlptVjJKa280M09UTkpUbkRwQnFGMk41dHFjTnJyRmUwelA5?=
 =?utf-8?B?UWt1Z05oQis5RUxhRG0rS2w3WmdaUUJBY0QzaW9oOTk2cFJJdTFERWFkSVBH?=
 =?utf-8?B?R055ZjdVTG0xdU9RQ3RRTTRDOGR3Nlpxb3lSWlVUY2NOVVJrVmpOazBOcUV2?=
 =?utf-8?B?aFhLUUlZVGU0bnRaL0VKSFBudDF3Sm9kV2NQcFlHYUFOY0ozc0J1QzlMbXFh?=
 =?utf-8?B?ajlHamxjRlpXb1U3VEpqYkpnZlM5N3hqM2hrOGZ5bkhLazkyM3N3OTJhc1Y3?=
 =?utf-8?B?clpNTmJPMFRWUzVZdjhUMCtFbTlTK3ZRa01rNzZ0MU45cDhBNmZBVjZOUXRu?=
 =?utf-8?B?VlJlU0hyNUZPY2orb0ZFZGNkYkFsWlZ0aTRVSFZKT09TbGZhV3NEeFliTmIw?=
 =?utf-8?B?Y1FuWFAvUmV1TEhFSlhXUlFDT3QxLzRQeGJJQ1I5Q25ObXJ3VEZMREpwaGFT?=
 =?utf-8?B?NWd4SFlNeCs1WE8zbERWZ1o3TUpXVXNvWDZvVmFzemNvZUNSL296RFVNNkVi?=
 =?utf-8?B?NSszclc3ek8rSnlLWThZQjQ4cjZkOEVvUEtHbWJTL3QwKzdDa0plbWRjV2gz?=
 =?utf-8?B?cFJreGtDeWN4aTVncVBpeWpwQTcvblFZYU9pRnNJd1AwOG5vRUwvSy9hMTBu?=
 =?utf-8?B?SDMxcE9JQjJMdXduTTR2bjN6WllmdHRlNzg0NGl2TC8yTWo4QkxITkJLQlVZ?=
 =?utf-8?B?dUVhcnJweWpKNlcxcFF1NitrbmVDcGZwRE53c3lWTW01eVdWbUU2SVlsNDFZ?=
 =?utf-8?B?K0lXVFdUa016cHBZVStsbi8xQ2FUMEZqNnNpTmZFTGFhVmo5WEhhNXU2VUFy?=
 =?utf-8?B?NWN3UkhIUVd4YjRqOTFkZ25qaVJKTkswbE54TkFhZ1VNam1uSFBabXVsZXNl?=
 =?utf-8?B?Wktqd3JBa2JvYmlyVWIzOTJRbnZSK01BS2J0akQ5SHVVV04zWnFEb3prRi8v?=
 =?utf-8?B?dmI0ZFQxaWwvN2tQR0YwSGE1andQbmxkemtGUmwycU9PakZNT1FJdDZLRStG?=
 =?utf-8?B?N05sSVZGdVdNOVZlUzdjaUdEanBwYm5STkV4UnEvR0lHbVRsaUVLeGNqMzBx?=
 =?utf-8?B?TWdlRHFmTERDQnBhTmJpc0pDL3FSRmR1Y1FLbXV5SW52QnpyTVY0VXBwcFZ2?=
 =?utf-8?B?eWxjaHlLeHB0QTdUcWsyTE9uU0F4VnZ4NStTMGh6a1VxN29xTjlsZlpEVjFo?=
 =?utf-8?B?eUx2SDJHai9VdDdrOVhsaTd0VkUzZUpxaVBycmxVTldTa09hbzhFME4zM01Q?=
 =?utf-8?B?NlJhYzd1WHRUSlc4WC91dW8yK3ltUW9UMW4xMXFXbmtnbFlNeVBZZmVsdWpp?=
 =?utf-8?B?N3lqUXpqa1dFYm9wa240cTB3K3pUbEMzcDdrbkIvYlpWdVd2T2hZc1A5aGJv?=
 =?utf-8?B?TDZCaEp0UW9pZUpPdFpPTjdaeDBFRzdQM05tRUM3SFd1MXNOeEE3SHRpU2Vy?=
 =?utf-8?B?czNKNitrY1pJMGkrNzFuWnJCVW8rNy9FRHF5RzFvOTFJYWZ2Y1BCZzRRVS9p?=
 =?utf-8?B?aGNhbm8rMGtEMDlQZ0dzWmphTE1OQmpUK2hzZUNyOVhmL3E4V0lSWTdLeFhX?=
 =?utf-8?B?OU5PaGxjdkUxNUhqYlpXOElsZXNMZTFRa2VwTEZLTFdNSHIzVEI1S0VvYmpS?=
 =?utf-8?B?WGprOEUzRk4rekZ6T1FTVTR1ZEdqeHRic0xlRFREWDcwTi9sYVZEdUpyRnFY?=
 =?utf-8?B?Q0xNVnBlQkJMMzAxNTJ6MVVvTjFsUTNQenV2endUdGorZDdGRXJmVzFwamll?=
 =?utf-8?Q?kM5n4BeNbwQYhMv8=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <F181C3F510FB4A4DACFFA32B253F341A@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: MHZ08DumU5RJ0NwxdpSTY5iH+dRjldHQQBX29PfXEagWPNPlArYBvYDlFeOiCP/5IxB1LMyM87tyr2fc7FS2Ub5VKtdHULsdCWhrwsiwunLlTJxBWIfAY0ohHtRzlFC7SNaTEpx82H4WhkbGySxrDuUQimlyo+Hh4YbjvxvWwfRKqSldxJLfEHxAFY7nUKn8PDPTJb0mOIu7remqwUfd/e7mdu3CaMqybrC2QQVMIXoE2YB2eOCT2SAs60PEBGi/Npz7KGKOQqu63iF2k8l/WqV7VU7s3zLbS4BWrn78zKdf1EMA20TLxfYfOuvC2Fn6ypqH4zqXyfJknH+ckTB3Lg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN9PR11MB5516.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cf69ab2b-9c80-4a84-5700-08df5c49f01d
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 14:27:54.0535
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8edVdzep3Y78EkCDnsJtdZu32CQ81fX0qWcAeudf2s/P3cH5nvsRn/1OLXq9lId9N1LZEB9thltnNdadQ4f8t4GutAYTClgLfXwLM8aR1k8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWPR11MB9758
X-OriginatorOrg: intel.com

T24gVHVlLCAyMDI2LTA4LTExIGF0IDExOjU2ICswMzAwLCBHcnVtYmFjaCwgRW1tYW51ZWwgd3Jv
dGU6DQo+IE9uIFR1ZSwgMjAyNi0wOC0wNCBhdCAxMjozOSAtMDUwMCwgQmpvcm4gSGVsZ2FhcyB3
cm90ZToNCj4gPiBPbiBUdWUsIEF1ZyAwNCwgMjAyNiBhdCAwMzo1Nzo1MVBNICswMDAwLCBHcnVt
YmFjaCwgRW1tYW51ZWwgd3JvdGU6DQo+ID4gPiBPbiBGcmksIDIwMjYtMDctMzEgYXQgMTA6MjQg
LTA1MDAsIEJqb3JuIEhlbGdhYXMgd3JvdGU6DQo+ID4gPiA+IE9uIFRodSwgSnVsIDMwLCAyMDI2
IGF0IDA4OjE2OjMzUE0gKzAwMDAsIEdydW1iYWNoLCBFbW1hbnVlbA0KPiA+ID4gPiB3cm90ZToN
Cj4gPiA+ID4gPiBPbiBUaHUsIDIwMjYtMDctMzAgYXQgMTU6MDggLTA1MDAsIEJqb3JuIEhlbGdh
YXMgd3JvdGU6DQo+ID4gPiA+ID4gLi4uDQo+ID4gPiA+IA0KPiA+ID4gPiA+ID4gSSB3b25kZXIg
aWYgdGhlIFBDSSBjb3JlIHNob3VsZCBkaXNhYmxlIFJPIGFuZCBOb1Nub29wIG9uDQo+ID4gPiA+
ID4gPiBSb290DQo+ID4gPiA+ID4gPiBQb3J0cyBhY3Jvc3MgdGhlIGJvYXJkPw0KPiA+ID4gPiA+
ID4gDQo+ID4gPiA+ID4gPiBJIHRoaW5rIHRoaXMgd291bGQgbWFpbmx5IGFmZmVjdCBNTUlPIGFj
Y2Vzc2VzIHBlcmZvcm1lZCBieQ0KPiA+ID4gPiA+ID4gZHJpdmVycywgYW5kIEkgc3VzcGVjdCBk
cml2ZXJzIGV4cGVjdCB0aG9zZSB3cml0ZXMgdG8gYmUNCj4gPiA+ID4gPiA+IHBlcmZvcm1lZCBp
biBvcmRlciwgZS5nLiwgaWYgdGhlIGRyaXZlciB3cml0ZXMgRE1BDQo+ID4gPiA+ID4gPiBkZXNj
cmlwdG9ycw0KPiA+ID4gPiA+ID4gdG8gdGhlIGRldmljZSBmb2xsb3dlZCBieSBhIHdyaXRlIHRv
IGEgZG9vcmJlbGwsIHRob3NlDQo+ID4gPiA+ID4gPiBzaG91bGQNCj4gPiA+ID4gPiA+IHN0YXkg
aW4gb3JkZXIuwqAgSWYgdGhlIFJQIGhhcyBSTyBlbmFibGVkLCB0aG9zZSB3cml0ZXMgbWF5DQo+
ID4gPiA+ID4gPiBiZQ0KPiA+ID4gPiA+ID4gcmVvcmRlcmVkLg0KPiA+ID4gPiA+IA0KPiA+ID4g
PiA+IEFzIGEgZGV2aWNlIHdyaXRlciBJJ2Qgc2F5IHdlJ2QgYmUgcmVxdWlyZWQgdG8gYWRkIGEg
bWVtb3J5DQo+ID4gPiA+ID4gYmFycmllciBpbiB0aGF0IGNhc2UsIGJ1dCB3ZSB1c2Ugd3JpdGVs
IHVzdWFsbHkuwqAgRG9lcyB0aGF0DQo+ID4gPiA+ID4gaW5jbHVkZSBhIHdyaXRlIHZzIHdyaXRl
IG9yZGVyaW5nPyBIbS4uLg0KPiA+ID4gPiANCj4gPiA+ID4gTm90IGJlaW5nIGFuIG9yZGVyaW5n
IGV4cGVydCwgSSdtIG5vdCBzdXJlIEkgY2FuIG1ha2UgYQ0KPiA+ID4gPiBjb252aW5jaW5nDQo+
ID4gPiA+IGFyZ3VtZW50IGZvciB3aGV0aGVyIFJPIHNob3VsZCBiZSBlbmFibGVkIG9yIGRpc2Fi
bGVkIGZvciBSb290DQo+ID4gPiA+IFBvcnRzLg0KPiA+ID4gPiANCj4gPiA+ID4gTWF5YmUgaXQn
cyBlYXNpZXIgdG8gYXJndWUgdGhhdCB3aGF0ZXZlciB0aGUgUk8gc2V0dGluZyBpcywgaXQNCj4g
PiA+ID4gc2hvdWxkIGJlIHRoZSBzYW1lIGFjcm9zcyBhbGwgcGxhdGZvcm1zIGJlY2F1c2UgZHJp
dmVycw0KPiA+ID4gPiBzaG91bGRuJ3QNCj4gPiA+ID4gaGF2ZSB0byBhZGFwdCB0byBwbGF0Zm9y
bSBkaWZmZXJlbmNlcy4NCj4gPiA+IA0KPiA+ID4gVGhhdCdzIHBsYXlpbmcgc2FmZSwgd2hpY2gg
aXMgbmV2ZXIgYSBiYWQgb3B0aW9uIGlmIHRoZQ0KPiA+ID4gcGVyZm9ybWFuY2UNCj4gPiA+IGhp
dCBpcyBub3Qgc2lnbmlmaWNhbnQsIGJ1dCBJIGNhbid0IHRlbGwgSSBjYW4gY2xhaW0gdGhhdCBo
YXZlDQo+ID4gPiBhbnkNCj4gPiA+IGV4cGVydGlzZSBoZXJlLg0KPiA+IA0KPiA+IEknbSBub3Qg
YSBQQ0llIHByb3RvY29sIGV4cGVydCwgYnV0IGl0J3MgaGFyZCBmb3IgbWUgdG8gc2VlIGhvdyBO
bw0KPiA+IFNub29wIHdvdWxkIGJlIHVzZWZ1bCBmb3Igb3V0Ym91bmQgdHJhbnNhY3Rpb25zIGlu
aXRpYXRlZCBieSB0aGUNCj4gPiBSb290DQo+ID4gUG9ydC4NCj4gPiANCj4gPiBGb3IgaW5ib3Vu
ZCBETUEgdHJhbnNhY3Rpb25zIHdpdGhvdXQgTm8gU25vb3AsIHRoZSBSQyBjYW4gZW5mb3JjZQ0K
PiA+IGNhY2hlIGNvaGVyZW5jeSBieSBzbm9vcGluZyBDUFUgY2FjaGVzIGJlZm9yZSBhY2Nlc3Np
bmcgbWFpbg0KPiA+IG1lbW9yeS4NCj4gPiBJZiBhIGRyaXZlciBrbm93cyB0aGF0IHRoZSBtYWlu
IG1lbW9yeSB0YXJnZXQgaXMgdW5jYWNoZWQgb3INCj4gPiBkb2Vzbid0DQo+ID4gbmVlZCBjb2hl
cmVuY3ksIGl0IGNhbiBzZXQgTm8gU25vb3Agb24gaXRzIGRldmljZSB0byBieXBhc3MgdGhlIENQ
VQ0KPiA+IGNhY2hlIHNub29wLg0KPiA+IA0KPiA+IEJ1dCBmb3Igb3V0Ym91bmQgcmVhZHMgb3Ig
d3JpdGVzIGZyb20gdGhlIFJQLCB0aGUgY29tcGxldGVyIGlzIHRoZQ0KPiA+IFBDSWUgZGV2aWNl
IHRoYXQgY2xhaW1zIHRoZSB0cmFuc2FjdGlvbiBhZGRyZXNzLCBhbmQgSSBkb24ndCB0aGluaw0K
PiA+IGFueQ0KPiA+IG90aGVyIGRldmljZSBvciBzd2l0Y2ggaXMgYWJsZSB0byBzbm9vcCBjYWNo
ZXMgYW5kIGFmZmVjdCB0aGUNCj4gPiByZXNwb25zZS4NCj4gPiANCj4gPiBJIHN1c3BlY3QgdGhl
cmUgKmlzKiBwb3RlbnRpYWwgYmVuZWZpdCBmb3IgUmVsYXhlZCBPcmRlcmluZyBvbg0KPiA+IG91
dGJvdW5kIHRyYW5zYWN0aW9ucywgYnV0IEkgdGhpbmsgZHJpdmVycyB3b3VsZCBuZWVkIHRvIGJl
IGF3YXJlDQo+ID4gb2YNCj4gPiB0aGlzLsKgIE1heWJlIHRoZSBMaW51eCBkcml2ZXIgbW9kZWwg
YWxyZWFkeSBjb21wcmVoZW5kcyB0aGlzLCBhbmQNCj4gPiB3ZQ0KPiA+IHNob3VsZCBlbmFibGUg
Uk8gb24gUlBzLsKgIEVpdGhlciB3YXksIEkgdGhpbmsgd2Ugc2hvdWxkIGNvbmZpZ3VyZQ0KPiA+
IFJPDQo+ID4gZXhwbGljaXRseSBzbyBkcml2ZXJzIGtub3cgd2hhdCB0byBleHBlY3QgYW5kIHRo
ZSBiZWhhdmlvciBkb2Vzbid0DQo+ID4gZGVwZW5kIG9uIHdoYXRldmVyIGZpcm13YXJlIGRpZC4N
Cj4gDQo+IEkgZG9uJ3Qga25vdyB3aGF0IHlvdXIgZGVjaXNpb24gd2lsbCBiZSBpbiB0aGUgZW5k
IGFuZCBJIHVuZGVyc3RhbmQNCj4gdGhhdCB0aGUgZGVjaXNpb24gYWJvdXQgdGhlIHF1aXJrIGlz
IHJlbGF0ZWQuDQo+IEZvciBub3csIEknbGwgdGVsbCB0aGUgcGVvcGxlIHdobyB3YW50IHRvIHVz
ZSBCRTIwMCBvbiBKZXRzb24gdG8gdXNlDQo+IGl0DQo+IGJ1dCBpdCdkIGJlIG5pY2UgdG8gYWxs
b3cgdGhlbSB0byB1c2UgYSB2YW5pbGxhIGtlcm5lbC4NCg0KSSdkIGxvdmUgdG8gcHJvdmlkZSBh
IHNvbHV0aW9uIGZvciBvdXIgdXNlcnMuDQpGb3Igbm93LCB0aGV5IGFyZSBibG9ja2VkLg0KQmpv
cm4sIGNhbiB5b3UgcGxlYXNlIGNvbnNpZGVyIGFwcGx5aW5nIHRoaXMgcXVpcmssIGF0IGxlYXN0
IHVudGlsIGENCmRlY2lzaW9uIGlzIHRha2VuPw0KDQpMZXQgbWUga25vdyB3aGF0IHlvdSB0aGlu
ay4NCkkgY2FuIHJlc2VuZCB0aGUgcGF0Y2ggaWYgbmVlZGVkLg0KDQpUaGFua3MNCg0KPiANCj4g
PiANCj4gPiA+ID4gUm9vdCBQb3J0IHNldHRpbmdzIHBvdGVudGlhbGx5IGFmZmVjdCBzZXZlcmFs
IGVuZHBvaW50cywgYW5kIEkNCj4gPiA+ID4gdGhpbmsgaXQgd291bGQgYmUgaW1wcmFjdGljYWwg
Zm9yIGRyaXZlcnMgdG8gcmVxdWVzdCBSTw0KPiA+ID4gPiBzZXR0aW5ncw0KPiA+ID4gPiB0aGF0
IG1pZ2h0IGNvbmZsaWN0IHdpdGggZWFjaCBvdGhlci4NCj4gPiA+ID4gDQo+ID4gPiA+IERvIHlv
dSBoYXZlIGFueSB2aXNpYmlsaXR5IGludG8gd2hldGhlciBhbmQgaG93IG90aGVyIE9TZXMNCj4g
PiA+ID4gYWN0aXZlbHkgY29uZmlndXJlIFJvb3QgUG9ydCBSTyBhbmQgTm9Tbm9vcCBhY3Jvc3Mg
dGhlIGJvYXJkLA0KPiA+ID4gPiBpbmRlcGVuZGVudCBvZiBpbmRpdmlkdWFsIGRyaXZlcnM/DQo+
ID4gPiANCj4gPiA+IEkgYXNrZWQgaW50ZXJuYWxseSBhbmQgd2UgZG9uJ3QgcmVhbGx5IGtub3cg
d2hhdCBXaW5kb3dzIGRvZXMNCj4gPiA+IHdoZW4NCj4gPiA+IHRoZSBQQ0kgcm9vdCBwb3J0IGhh
cyB0aG9zZSBiaXRzIHNldHMuIFdlIG1vc3RseSB0ZXN0IHdpdGggSW50ZWwNCj4gPiA+IC8NCj4g
PiA+IEFNRCBzeXN0ZW1zIGFuZCB0aG9zZSBzeXN0ZW1zIGhhdmUgdGhvc2UgYml0cyBjbGVhci4N
Cj4gPiA+IA0KPiA+ID4gQlRXIC0gY2FuIHlvdSBwbGVhc2UgcG9pbnQgdG8gdGhlIHJlbGV2YW50
IHBhcmFncmFwaCBpbiB0aGUgUENJDQo+ID4gPiBzcGVjDQo+ID4gPiB0aGF0IHN0YXRlcyBSZWxh
eGVkT3JkZXIgYW5kIE5vU25vb3Agc2hvdWxkIGJlIHNldCBieSBkZWZhdWx0IG9uDQo+ID4gPiB0
aGUNCj4gPiA+IFJQPw0KPiA+IA0KPiA+IFRoaXMgaXMgaW4gUENJZSByNy4wLCBzZWMgNy41LjMu
NDoNCj4gPiANCj4gPiDCoCBFbmFibGUgUmVsYXhlZCBPcmRlcmluZyAtIElmIHRoaXMgYml0IGlz
IFNldCwgdGhlIEZ1bmN0aW9uIGlzDQo+ID4gwqAgcGVybWl0dGVkIHRvIHNldCB0aGUgUmVsYXhl
ZCBPcmRlcmluZyBiaXQgaW4gdGhlIEF0dHJpYnV0ZXMgZmllbGQNCj4gPiBvZg0KPiA+IMKgIHRy
YW5zYWN0aW9ucyBpdCBpbml0aWF0ZXMgdGhhdCBkbyBub3QgcmVxdWlyZSBzdHJvbmcgd3JpdGUN
Cj4gPiBvcmRlcmluZw0KPiA+IMKgIChzZWUgwqcgU2VjdGlvbiAyLjIuNi40IGFuZCDCpyBTZWN0
aW9uIDIuNCkuDQo+ID4gDQo+ID4gwqAgQSBGdW5jdGlvbiBpcyBwZXJtaXR0ZWQgdG8gaGFyZHdp
cmUgdGhpcyBiaXQgdG8gMGIgaWYgaXQgbmV2ZXINCj4gPiBzZXRzDQo+ID4gwqAgdGhlIFJlbGF4
ZWQgT3JkZXJpbmcgYXR0cmlidXRlIGluIHRyYW5zYWN0aW9ucyBpdCBpbml0aWF0ZXMgYXMgYQ0K
PiA+IMKgIFJlcXVlc3Rlci4NCj4gPiANCj4gPiDCoCBXaGVuIG5vdCBoYXJkd2lyZWQgdG8gMGIs
IHRoZSBkZWZhdWx0IHZhbHVlIG9mIHRoaXMgYml0IGlzIDFiLg0KPiA+IA0KPiA+IA0KPiA+IMKg
IEVuYWJsZSBObyBTbm9vcCAtIElmIHRoaXMgYml0IGlzIFNldCwgdGhlIEZ1bmN0aW9uIGlzIHBl
cm1pdHRlZA0KPiA+IHRvDQo+ID4gwqAgU2V0IHRoZSBObyBTbm9vcCBiaXQgaW4gdGhlIFJlcXVl
c3RlciBBdHRyaWJ1dGVzIG9mIHRyYW5zYWN0aW9ucw0KPiA+IGl0DQo+ID4gwqAgaW5pdGlhdGVz
IHRoYXQgZG8gbm90IHJlcXVpcmUgaGFyZHdhcmUgZW5mb3JjZWQgY2FjaGUgY29oZXJlbmN5DQo+
ID4gKHNlZQ0KPiA+IMKgIMKnIFNlY3Rpb24gMi4yLjYuNSkuIE5vdGUgdGhhdCBzZXR0aW5nIHRo
aXMgYml0IHRvIDFiIHNob3VsZCBub3QNCj4gPiDCoCBjYXVzZSBhIEZ1bmN0aW9uIHRvIFNldCB0
aGUgTm8gU25vb3AgYXR0cmlidXRlIG9uIGFsbA0KPiA+IHRyYW5zYWN0aW9ucw0KPiA+IMKgIHRo
YXQgaXQgaW5pdGlhdGVzLiBFdmVuIHdoZW4gdGhpcyBiaXQgaXMgU2V0LCBhIEZ1bmN0aW9uIGlz
IG9ubHkNCj4gPiDCoCBwZXJtaXR0ZWQgdG8gU2V0IHRoZSBObyBTbm9vcCBhdHRyaWJ1dGUgb24g
YSB0cmFuc2FjdGlvbiB3aGVuIGl0DQo+ID4gY2FuDQo+ID4gwqAgZ3VhcmFudGVlIHRoYXQgdGhl
IGFkZHJlc3Mgb2YgdGhlIHRyYW5zYWN0aW9uIGlzIG5vdCBzdG9yZWQgaW4NCj4gPiBhbnkNCj4g
PiDCoCBjYWNoZSBpbiB0aGUgc3lzdGVtLg0KPiA+IA0KPiA+IMKgIFRoaXMgYml0IGlzIHBlcm1p
dHRlZCB0byBiZSBoYXJkd2lyZWQgdG8gMGIgaWYgYSBGdW5jdGlvbiB3b3VsZA0KPiA+IMKgIG5l
dmVyIFNldCB0aGUgTm8gU25vb3AgYXR0cmlidXRlIGluIHRyYW5zYWN0aW9ucyBpdCBpbml0aWF0
ZXMuDQo+ID4gDQo+ID4gwqAgRGVmYXVsdCB2YWx1ZSBvZiB0aGlzIGJpdCBpcyAxYi4NCj4gDQo+
IFRoYW5rIHlvdS4NCg==
