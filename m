Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797258037;
	b=Brrys2N8PK/y5ELyWpGJ7kVniAyuWlJ7fJLvpZILgPvPvyxiFsI+6LqMIE0ihrVuz7xt
	 2hKrRkQYtPVWpON953zzGnvhKcDtX1vKqWrId3pKUZWf1DAQ3v8BmfDKLnqboEQha1vH/
	 u8tkevrH5rIoF+OFXOlM9JuwCM+twOX2UZGzGRVr6M9VubGeKDTzWun7VXB1TpKuhLDGm
	 JFi2nudYDalesBfCqobedmPyfUGjPpOBRY7f7BX5w3Vw7bhfJ5d0bFB+kCmxsdbiTUY+R
	 KlnbRfZzTFIo1Lu55o8mGCpEhKvbOmsXsx+qmaBI5h+Xhd4CDK8jQr3wxRlJaQV7beg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258037;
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
	bh=ryhtCXxXCxcpJBwvBaEZJaPxOEkLvoJ+BvQdlaSKodU=;
	b=CL3THlypuyGLhCZ0hiuNHyq1XR+eCQaJbj3ZLI7YIA2Jr4fIlSFS4uslfkcOpl4yhowh
	 VVT09ITajHb0LAUopTQclDwHGQig2LEr9W3yzx0VdaZ5VbgsevwYHVIV5mT6ss2gYe1JL
	 7mlpTM/IkV/qFon2h5/SvnMtnDFU1MD9RGGe8JV9yUgjQF5+dyjcTs/CiTaRAQQ+4fEkA
	 u4mj2R12TC2oamt1l2JstfxUcV8ZBF29Qp2ggABfkSzE+9Kp7dICFUxMCDyA6Y/g6IX6t
	 bQHWaw8snFaxuRe6j5Xj/PCZKQD6KpXT3rh5jbcpLeLVeVn3uGt0UmUDboLHo8mP4hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EHRkWP6z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D58606A31D
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 14:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43D58606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EHRkWP6z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797258038; x=1828794038;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=ryhtCXxXCxcpJBwvBaEZJaPxOEkLvoJ+BvQdlaSKodU=;
  b=EHRkWP6zuouO4lwLmTCQ7SQscOgogYzQ47iogLs8e5ESFpqVwKK76JTS
   SBvOrtrrHMTc1S6bf7qpH+LaYwLsYu3gDoYTJH3It/vTMG7stMGbm97T3
   31YUoVxSLkYm5ODVCtWPfsRZoqOlDH1CoOHQZbIibvSssHMU7X8JH/TPx
   zXglQOcV6bI7OcHdGwJSYkLTM1ZV7R/b2+KJldxQaE295Bar/eAkdLH6p
   ZAT9XCQwc5nYkNUM703dx7pE0THslMzFmI+MmA6vx+KO+hfnwBekO8rZz
   E6c1K3jDmAUxiLS0gZ/ZxdvOb3r3tA24692RizO9JVNHwSYS3JXDNRykt
   Q==;
X-CSE-ConnectionGUID: /hBR6r/US/2kQ46wQelTHw==
X-CSE-MsgGUID: drvAaF+rTqKqSi3tP2WBpw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6162298"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6162298"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:20:37 -0800
X-CSE-ConnectionGUID: Wk0AjfBATISeyrObidSSIg==
X-CSE-MsgGUID: cetbGyiVQZKVkAqYSmha8Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16683369"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:20:36 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:20:35 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 06:20:35 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.50) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:20:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sRrOxWCffL89zaLnQgAruUJd1PcpHX9ACzrai+UFDjX7A5/AYp5UkMRBOQF4I69KJccZAz1nIJCQDTI75zRBCiZviJB5Y8xAOhnqKwiDkRhGB9/uSo/N8CPTjdukJe+1WGd7gbP9ChnWTqcFRUTDqbEH20+R+Vq7rKQrbXlOpZmsufildryQCCxfivd2IRVZ0Sk+voht/0GUkIh6tXiffQ79gdLt2FgEH2RmOR5antAXnoP0ZrBnDjaPsTh18CXfKXbsCIakmxmLCcnviL6CHCwdMcVUmzlQiJqQmIQBOhux+BFFYkHEGAu7wQMf3Wx+lCr5GGgH4UzRQ/5wsUUtbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ryhtCXxXCxcpJBwvBaEZJaPxOEkLvoJ+BvQdlaSKodU=;
 b=HK5pkFdtKCRlmhY+BtO/xvggPQdlP0kSWJwcBlTSMEG7CfcMrUmARBgatJXSZPhW1uNLgWbcUKtFAirwcIBcEs1pGn5Hs+6WM/j1mpHqAcrlp9mXqeK0m1pClGJTnYvx/DEEp4Ro2TAQAFiIcPNBMJ5QyLoX7osqZKc2aFJ2cYcj0ZwOVWfbyqmHJeUMbxwiCg1gQazKPTDs8tSgt2bd+3abaFe+u9P2aFLNNs5Dz6sxQsFT9Ky/ccOlIjXs+v3eMHalmBPmq1gNNGXT0iXnu3w5CvGV5VHXHWz7Ouz3R5dFuTSePRKCLt/FwPV6Xz+RlcvG5l1+QhA4QXkdapKHSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 PH8PR11MB6925.namprd11.prod.outlook.com (2603:10b6:510:227::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 14 Dec 2026 14:20:29 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 14:20:29 +0000
Message-ID: <dbaa9624-1cac-475b-a2b9-7c059c7fe4f0@intel.com>
Date: Mon, 14 Dec 2026 19:50:18 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] PCI/AER: Make pcie_aer_is_native() a static inline helper
To: Bjorn Helgaas <helgaas@kernel.org>
CC: <linux-pci@vger.kernel.org>, <lukas@wunner.de>, <dave.jiang@intel.com>,
	<anshuman.gupta@intel.com>, <aravind.iddamsetty@linux.intel.com>,
	<mattc@purestorage.com>, <sathyanarayanan.kuppuswamy@linux.intel.com>,
	<yurypm@arista.com>, <terry.bowman@amd.com>,
	<intel-xe@lists.freedesktop.org>, <raag.jadav@intel.com>,
	<badal.nilawar@intel.com>, <soham.purkait@intel.com>
References: <20261210174713.GA1745673@bhelgaas>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261210174713.GA1745673@bhelgaas>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0074.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:ad::7) To DS0PR11MB7958.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|PH8PR11MB6925:EE_
X-MS-Office365-Filtering-Correlation-Id: 94998ea7-a674-4c3c-c086-08df59ed679f
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|10067099003|13003099007|261022105027099003|261102130727099003|261102123227099003|261028144727099003|261021123027099003|261021121427099003|261026140227099003|261009223027099003|261026121527099003|260925022911599003|260925021911599003|11063799006|260925021311599003|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: 3Rkf4P6iJt7BaiqyzGFSfA8bMXQFs795yZHpAopVh2UJcqpWn8y+6vSJg+eCmsZVhlePGDZneIw72fWQWn/RNi2X5TWIfh6wtkQ+NxsZdwX44tAlYDI/FNyuPjyoaFDBWZJu8ZvVf2mSdDA7Ix2m2QjbpTuHj6GnFUHOuTy5osMjuz6XOyQOzq4wFbKLbO18tgoIbRhQ5sLFACxwQL5MC7iu/V2Bqdaf3G6p6PxvtfxUcXC9CWQAXfE6bXuTvVNxsJBWa3+WJg6HA14UZ1QvsKQc7eHMb5NmlZjn8gfiDUrBqi1E4ObyxMQC9FrTAaAQySTGYXcWxWpDKvsOYDN4eMcYfX9NzD9hu4YrHhuEOdnNTlaXihvyqMG/kIcQhxmz85jf/m2GyzZyx8HDHwSV0pKDzgr0Ly35UQb6LePgi8TC1aqV9ZNgszm48yapnr812VMC0uGx9rSjmg4KizXQvZCk+bg3G7T9KQxW7yDrtbHc/NtI7d/U6zzDWH3AP60qWS9hb5Me/zmUdQ3q2qfTuueE0Ybp8VrOB7C+aUk0cGMbHxpxMlW5UuyvbL9sVrgjjWUTITlyfuXVAAeQSaW1xHIb50lb3KiYAGiVODhFrWp/oPKehIgCeT8zOiPOle69
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB7958.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(10067099003)(13003099007)(261022105027099003)(261102130727099003)(261102123227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009223027099003)(261026121527099003)(260925022911599003)(260925021911599003)(11063799006)(260925021311599003)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?T2JVSG9oS2EvWE9DWHV2ZFBYM01lUjA1MDRXWCttRUdjSC9sMEt6Zm1uUFJI?=
 =?utf-8?B?MVNLcVRreVFQcDlTWnJJemk4c1JwbEM5VEptVUo5RFNBRWJoYlZHVWZGK0Zt?=
 =?utf-8?B?djBmVk80djVJUkt4dDlkWUFqMWN3OGFRNGl6LzY3SUZSWDRtYjJ4aXdnMTgr?=
 =?utf-8?B?YmFsUVFVUzRrWWZTdEdtWFdEQUxHbVFENU1sUWJ5RkY1U1RxUHoreXRSWG1C?=
 =?utf-8?B?QjBOQy85UkE3MzNkR20rQkMxUjMyYkh0WXV6cjY2UWZXUFJ2MXhDYWlTZXhw?=
 =?utf-8?B?TzdReFBBaEJGTE83WER5YkFrTVhNVEJJWDJwZEE1WGoxWW9wanRyQy9RbGhT?=
 =?utf-8?B?L1FYOGVtZng2ZmxvMXRnUVRQZE1tUm03MGtmcXU5M3VwamJpVzk0NGd5OGxu?=
 =?utf-8?B?MDd2Y2Q2eDVUREtyRmtRTTVUcGp0ZUYwMEVaN2Y3c1A5eThhMXVWVHV3a0Vo?=
 =?utf-8?B?bzF5NmZEa0IrZFJOLzBOclA0Z0VGMExhY2MwRy9sMWFJckFtUFkrWlpnZDdC?=
 =?utf-8?B?bDhMVGVOTUZpS2YzWnpkMGxqejdUM3h6azNNUU1uMTlHcUYzeHhTR3pxS1Yv?=
 =?utf-8?B?MU13cE5hK21HSndQRXB1OW1vdjd3T0R3UVpqaTI1TlI2OVBjVlo5ZDJxcmVl?=
 =?utf-8?B?bE1jTW9iQWRzOTZjZllhRXhGQXl1SlFaZ3QrZWNXcktJVEN1QllGNGhKTloz?=
 =?utf-8?B?QjhlaUhsNTdTMjlqNmJoMmM5bnRDcTM4TlcwVzBJSDZYYWZ5YXlKbStaVVNr?=
 =?utf-8?B?RDZqYUZ1UWhOUWp3a0FpMHJsdFN5RVVpcHAwNnQ0WGFMVUFrcXBIcXRSbTQy?=
 =?utf-8?B?Q0ZkaGF0YTlxMjhWQ01BeVo5RGMvcXJ4bE5CRkM3ZGJnVkJhclB6aXJaTlhQ?=
 =?utf-8?B?R1NkeDZIelRRWk5KbjJ5bGxoeE1TdXZFVnowWEhEM3NBRHh1NnBqU3ptUU9F?=
 =?utf-8?B?RTB4YXN0ZXY1TEtBcGlpRUwwY24zWnJKMERkNkdnY3dwZVU2N09xTlRlZVNJ?=
 =?utf-8?B?a3g3N2FYY3BwK2xnNEVYdWxwOHRRMG1kZUt2S0ZZcmZXcDJ0cTVueGlSSDNm?=
 =?utf-8?B?UVovNDU4UjBEYkhIWUkwUHE1SGVQOS9FWktiVS8rVWZEN0FQYmQ0dVAxdnN3?=
 =?utf-8?B?QzBRdnQvYWVmbTVncCsxREdKUXNESDFRNkdOb1E4dzI2WWdGQXNCSXdDWkZj?=
 =?utf-8?B?dFcwSTBjVXFJN2EvN3VsbzVndDhJYkhOeHEzVzNnR2x5eFhGRlR1OVR6OHkr?=
 =?utf-8?B?cWRtdk9MR3JROUVaSUFnTk1USHA3N3kxRVNYTlVzNkZIWjUydFhLRkFTTDVv?=
 =?utf-8?B?cUwvMjVGcWI5c3JWZ2JCaDV6U0pKcjZmZkQvUVJKQjFkTC94YzNGcnpUT1Ur?=
 =?utf-8?B?b0VaeFZSWHVEb1o4emNUZGdrcm8wdks4YU5ncTA5bVV5QUZXV0c0RmlGekhD?=
 =?utf-8?B?Y3I0TkZRSzdMUXNXbGlGYjdiUi9yYmwyTWRMRmd3N21WRzhrNXMwWUVWU1JE?=
 =?utf-8?B?ZTFRaEZzUUdYYVhEeGUvd01laDl0SloyWVJQc0llR3FLN05VR2ZuSHlaeGxT?=
 =?utf-8?B?eXlWUFpJeGd5eFFQYVkzVTNxOTRoUVAyNVlSbUNSQ3hja3RQN29ZTjIwbWtE?=
 =?utf-8?B?SHE1OFlucDFpVm5CelRwenVNbHNZT0JxL1RIeTd5L1RyNzJRUUFtakQ5Skpy?=
 =?utf-8?B?UDhJQk91aW52RlBGUEVpRk4vb1NMUzkyTURicnRIOUkxM2x5QmNGdGl3aUdy?=
 =?utf-8?B?ZnlkRmJtWmhUamUxeG85OURsWlE0UitCWDgvTHdkOGZrNFlZbnprSW5LeXFP?=
 =?utf-8?B?MFRkSm5OUmp5OUNNeVRDYlF4MkNMMDcrK01Lei9uOVFYREN1UVRWNmQ2dmhE?=
 =?utf-8?B?OW90blQ3ck5ySStzaG4wc3l6TjNrdXlpczBmT1ZteFY1aUlhMTllZU5oK0hx?=
 =?utf-8?B?YThNZTJOT1M1TDRUU3BKRnhraWJkQlpxTms3NDIzRkNoZHZEZlZ0Q3poeDN5?=
 =?utf-8?B?S3d1Vmp0dWc0YnFqTTlJN3E3YURXQlpEc1BKQ0QwQS9vS2t2SDBma1NwR2xG?=
 =?utf-8?B?WFl1NnRDV2lxeitQaWZSUU5IanBxRkhWeFZrL2prVHkwMEVZTlZrSFE1UDNZ?=
 =?utf-8?B?UThSamM4dGVuS1dJUTdNUXpWQzJkaGZsanEvc3NJcEw2Wmhra21CZUZQOE1s?=
 =?utf-8?B?TlJBNmR2OFlPdzdJSFhtZmVvQkxJR3FPNEF0OFl6aGppT3dKY1BTUy95SHNC?=
 =?utf-8?B?OWhpeHR6TUJwc2psblZrZWlaMFd1bWVMSkRtVFNBYTlHN3hIQWVRUnVETWpK?=
 =?utf-8?B?SHBadEsvcGZVbVJITE8ySlNSc2VlQlROWlBCMktZV0dUQjByb0tkdz09?=
X-Exchange-RoutingPolicyChecked: Fs0yMNhrxAwj1IIlHvFkUs6OKSlhR1nKIvwLG/Eb+/RZGeNIUUm9eTHRdPj9VUEbH1dvsuKrEydyDmhiJxbQgP747/eJ2iFexmh2qv5KBtKlsgXH/Ia+lGk4xooQKakdNmKlajtQ5ZliIR/IELeJp+XA9f91cnkmNY2s5Tm24teRu9nsO0sNhf79VJxqvdJPXFQcCtgDuNPT53fw0eQBMWDdSkM1IJOZ47KSFA5FymlIPYxZZueHQVdBU22GmQG+FJahEI8e8n3/EpPa8uJmSWWghF9FKCOy3A43SYWS1NrL8bhnJJqh+9RD0LjP16Y7DdAz2XLBywCzDMZKB6kQhQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 94998ea7-a674-4c3c-c086-08df59ed679f
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:20:29.6164
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xLUOv0GIEeX61pkQI7qxShYCfbBlTQZ6sMdUrTykj0lsOxQO6nIw3DWcUhXfGPvpcUE5YbJGmxOI4EY98Wj99Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6925
X-OriginatorOrg: intel.com


On 10-12-2026 23:17, Bjorn Helgaas wrote:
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
> I'm hesitating here because I think the PCI core should provide
> higher-level interfaces for whatever AER things drivers need, so it's
> not clear to me that drivers should care about this.
>
> This is related to the conversation at
> https://lore.kernel.org/all/36faaa53-159f-4708-94b0-403bd4831898@intel.com/t/#u

Thank you for the review comments.
Sure, will follow the approach suggested in
https://lore.kernel.org/all/36faaa53-159f-4708-94b0-403bd4831898@intel.com/t/#u 
.

>
>> As suggested by Lukas Wunner in [1], move the helper to <linux/aer.h> as a
>> static inline bool function so that any driver can use it without a
>> namespaced export.
>>
>> [1] https://lore.kernel.org/r/6a21637111397810d75679d1ca597766f3bf5605.1790531238.git.lukas@wunner.de/
>> [2] https://lore.kernel.org/intel-xe/20261203174452.1398280-5-soham.purkait@intel.com/
>>
>> Suggested-by: Lukas Wunner <lukas@wunner.de>
>> Signed-off-by: Riana Tauro <riana.tauro@intel.com>
>> ---
>>   drivers/pci/pcie/aer.c |  8 --------
>>   include/linux/aer.h    | 10 ++++++++--
>>   2 files changed, 8 insertions(+), 10 deletions(-)
>>
>> diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
>> index 1973b6eba6b3..28c2abc024e9 100644
>> --- a/drivers/pci/pcie/aer.c
>> +++ b/drivers/pci/pcie/aer.c
>> @@ -259,14 +259,6 @@ void pcie_ecrc_get_policy(char *str)
>>   }
>>   #endif	/* CONFIG_PCIE_ECRC */
>>   
>> -int pcie_aer_is_native(struct pci_dev *dev)
>> -{
>> -	struct pci_host_bridge *host = pci_find_host_bridge(dev->bus);
>> -
>> -	return host->native_aer;
>> -}
>> -EXPORT_SYMBOL_NS_GPL(pcie_aer_is_native, "CXL");
>> -
>>   static int pci_enable_pcie_error_reporting(struct pci_dev *dev)
>>   {
>>   	int rc;
>> diff --git a/include/linux/aer.h b/include/linux/aer.h
>> index 043ee76b6f53..ae9c57706026 100644
>> --- a/include/linux/aer.h
>> +++ b/include/linux/aer.h
>> @@ -9,6 +9,7 @@
>>   #define _AER_H_
>>   
>>   #include <linux/errno.h>
>> +#include <linux/pci.h>
>>   #include <linux/types.h>
>>   
>>   #define AER_NONFATAL			0
>> @@ -62,14 +63,19 @@ struct aer_capability_regs {
>>   
>>   #if defined(CONFIG_PCIEAER)
>>   int pci_aer_clear_nonfatal_status(struct pci_dev *dev);
>> -int pcie_aer_is_native(struct pci_dev *dev);
>> +static inline bool pcie_aer_is_native(struct pci_dev *dev)
>> +{
>> +	struct pci_host_bridge *host = pci_find_host_bridge(dev->bus);
>> +
>> +	return host->native_aer;
>> +}
>>   void pci_aer_unmask_internal_errors(struct pci_dev *dev);
>>   #else
>>   static inline int pci_aer_clear_nonfatal_status(struct pci_dev *dev)
>>   {
>>   	return -EINVAL;
>>   }
>> -static inline int pcie_aer_is_native(struct pci_dev *dev) { return 0; }
>> +static inline bool pcie_aer_is_native(struct pci_dev *dev) { return false; }
>>   static inline void pci_aer_unmask_internal_errors(struct pci_dev *dev) { }
>>   #endif
>>   
>> -- 
>> 2.47.1
>>
