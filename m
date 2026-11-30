Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043669;
	b=iOb90G5BAFVIvE63KtzVaHGkOdWefQgWGJXeMRVsYSEpzMcb0ySIA1UUPfoAYcKfCynP
	 cBf0jcUq4gN2n5gRvih/im6ytPkmEU0xz7YLA3ecZa3PuC76kNUL4nI6Dd+rczGjzN3YS
	 V5saFmkZUz4RxACbf3LVGzavc0UQXK8Vg6Z/5xsMFpCKBB/kLFYOn8oSbLLNiQlira+ni
	 knneVyxFlSGp/ln1CArr1mvUGO5rkRZAuxj8bbxzMes/RFWyuIbxWx0aF66+sKVMdeiPE
	 c0maxZHvGUghd3/B3ZzZ5b087DV6aHSlsyWrv+4Tzgw8q/wkYfXlMa5bKqzPi50DjPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043669;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=K5VHE37TBjidnaAMk2rYh9nH2apSUkfuM3sKjtORS94=;
	b=nsQRanKcv7fTCsZhZNgXl8d1DzimXbzEfN0hlziex25oWQoHAxfXUBmeiCQsAviOA14U
	 y1w9niIqFb8j0gq9zPq+1YqVPjKktAvQAjwUzoWIn6T1fbDkbx6xL94H+kFiD5WiKGIHL
	 MvQTCkco64uv09tleY4na4me0R62ZwMplshZ5E6C9X20gyxjy/Zw0NcJJ4Z6ITVHQWJkw
	 Iuz13FhzABbMOiK89nqUs6ykSW5BI2cuy/uK2nWyT5BNWQTPvWaZqR1SKifeXp2aLb7QY
	 dP7ZskOdMlfAIErMwQ/qDmImiRMQ70ealh8dg5GS6F3AArhVYYDwUwL6DMv55yX1t+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WtO8TLRV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9EDE606A31C;
	Mon, 30 Nov 2026 13:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9EDE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WtO8TLRV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796043669; x=1827579669;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=K5VHE37TBjidnaAMk2rYh9nH2apSUkfuM3sKjtORS94=;
  b=WtO8TLRVaZfD1dqCbcxstt/pKi6mfdxIFpzfiP4SsIbhmJaTNUxcf+Np
   UU4+Ep8LnKR66x8sBx207B9njkQeEMmRidoiSBKWlfPYiqxDMvDAvG+vR
   u+bBown2yhMRD12ezu4KjsvyI8VpdRWv09MElXPOE2bFWWCeebgRw35LW
   35FFJN5A7sSJzPctUvW5xVV+scskqvk7qp3t2QD8PgjsLs6b7T4LLQcYx
   o9vLP9ui3Dg1L2m4AMOffqLWs8JIRtFpz4jUhBG+xtHEoJqoO7RgDYi/2
   kqDy47Qz+JP3EchsYn6UAxMAZUmHrNrT69JhZCvQUnjoGD0PE70/4WXCH
   g==;
X-CSE-ConnectionGUID: DJZ83qBiQc+jAtOQyyMKgA==
X-CSE-MsgGUID: UauV5r+BQ+aarbBojvTSvA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4763306"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4763306"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 05:00:40 -0800
X-CSE-ConnectionGUID: 0aCNdHHIRRq8GVuGvSLqoA==
X-CSE-MsgGUID: YKoWnjCdTjeESgFxjo+WcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="14616071"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 05:00:39 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 05:00:38 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 05:00:38 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.67) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 05:00:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HE9NSg9E9FFd29V2b+TJHbsHBwwfwR/wm3N8cL7hhNPfBcU0L9rW/GcOBQc1pfxQq6/7e4Y35vWQ1rsmgQXVpznJNxQ6o6k586B+rztwpiUq4MW/YZvIWqToMNl3Ynf+wWCGOo53uc5ACwkCZExHRE+pU+BlX5RjIiexmhWMlDqcG6fR44BXQg21TMTqiNk4RLz2xLo018joGYmDS/s2mYR5rDZFux8GemQ9xYCgYtKk1oJeuMKjSijTLLCVvNVFRs1MYfqQ5EXBVwFeGnQEjhWazqE0nwMHeI+ufBVo+0oiOWZiXBqryi82rQgKz1d0s0InxxgJiVp+0r23Tn0hHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K5VHE37TBjidnaAMk2rYh9nH2apSUkfuM3sKjtORS94=;
 b=JyK2sB9UIMmFN6WZebQDUwGKOpdmwKMk/85DFGZnvpuBOBdH/PPHMQvniTF2+lbfArmkSw62HI6Umj6OtSBajFmS/mYsnhOIhpy/SjZF7ODtyAyi7KWhtDQEPsfVLNVAT20oTQwismkg3odyUiYksNElspyYVmOpmK5pYNlVVQF+mrSN2eDKKSD6YkHHJdGsGg7ntUu1VN2aDLuPCOsiPtdP9VW1+feFaRylE+i2HpZzuPtm6EFwk3r+OHF54JDNy+j/791VcGwt5Q6ssqtcgaVrpsRdtMVJMZ3KrZ4UmTmWltbyDVKHb6fRQ3mmprWdpZuRcOYnWD3izvWsdlT8eg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB8380.namprd11.prod.outlook.com (2603:10b6:208:485::21)
 by LY0PR11MB139054.namprd11.prod.outlook.com (2603:10b6:404:21c::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 13:00:36 +0000
Received: from IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d]) by IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 13:00:36 +0000
Date: Mon, 30 Nov 2026 21:00:26 +0800
From: Chao Gao <chao.gao@intel.com>
To: Xu Yilun <yilun.xu@linux.intel.com>
CC: <linux-pci@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<x86@kernel.org>, <linux-coco@lists.linux.dev>, <kvm@vger.kernel.org>,
	<rick.p.edgecombe@intel.com>, <kevin.tian@intel.com>, <yilun.xu@intel.com>,
	<chao.p.peng@intel.com>, <baolu.lu@linux.intel.com>, Bjorn Helgaas
	<bhelgaas@google.com>, Kiryl Shutsemau <kas@kernel.org>, Dave Hansen
	<dave.hansen@linux.intel.com>
Subject: Re: [RFC PATCH 5/7] coco/tdx-host: Configure an IDE stream
Message-ID: <aw1zai_20MOlZ9fl@intel.com>
References: <20261116111037.3478844-1-chao.gao@intel.com>
 <20261116111037.3478844-6-chao.gao@intel.com>
 <awrUV1hbcekti2ym@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awrUV1hbcekti2ym@yilunxu-OptiPlex-7050>
X-ClientProxiedBy: SI3PR03CA0001.apcprd03.prod.outlook.com
 (2603:1096:4:297::16) To IA0PR11MB8380.namprd11.prod.outlook.com
 (2603:10b6:208:485::21)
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB8380:EE_|LY0PR11MB139054:EE_
X-MS-Office365-Filtering-Correlation-Id: 46e0a53c-bc1c-4c41-afc4-08df4ee1ed22
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261102123227099003|261022105027099003|261009223027099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: IAa67tWGVCb+hxlO0pDW46SDl9mrks6h8li9VAiaEmHjpEJ25xKuHKOfgEaseJkWAWewCZTN8WOrsubz6cD0wYGCkYWlutukv2B1MqnQBpwNEzfCUxONqqKm2DdT/yylqduG/KQ7nk+K5NC52YRg2tmfftyXyGrOHncCIya0sQ9+yuOQOG6SWOX2PskxvDIpxBFLKRqZraOemGppMYX2UV7aqRpY1NQ7k2psnWmvlmcnuu4hPkEAc80TcmGPquYE6vwViaC43sBhPYKV1Hhw06Ap9lhkbVDYXMHixntNeFQCWxNTd2CapI+j0+4UW4WaHizqhBXJl+QjcvUkqmLSd8XT60KU3seg1cpDOEQ6ie+JqEBdMSQsFEklqzkJP7YhC9JTn/64Dg/PSQrT9xwoLvshHMyjoy87fotXWx1ilOmm2V9AjxShy3w6lymmlqgOIstKuNhKzfHj/aZc5VM0M5kflBDW8/Du262Ht9aAOicH1GBEExE5kWDGO8bGMU0/rTrl0jeajSbIsCSpUfYSvAcE9tn3bptgscjx+A8r1ECfEAg8UzRtu5kM5ovReJ6AzV/LKdXimTPVdVhtE2itD0BZHFgDr6GieCBpn3LwsXc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8380.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261102123227099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+0IyvRAiTT+MB2+npu0bniFTFN2pJC25zoK/w34wHmtsPPvZ0OC2lcZVUU/N?=
 =?us-ascii?Q?uaFlgSzfjWWhGu37CNyhiiCzA6avHAfmNJ8DLV5+YO6xx4QyEoIg+JkksBvb?=
 =?us-ascii?Q?qmWUzNuSkY95gIOzi0tLLN+beuCcTDicARzigXjI9m4es/8LwCXewA+/I2RQ?=
 =?us-ascii?Q?/HrUUpVZftxw7+cO/K3iXIzuDpXYnkA/p7MtJ8kqvRdeve+UAoKG6Flph9uO?=
 =?us-ascii?Q?x9oDP6KOw9wq242SwmrBiy84rE9qZ8pJNdD7xQeKSyq/CQch4F+9/XWL0Srz?=
 =?us-ascii?Q?mRfg3kqI1zHgb51YAqauORaiWK2OfkSnessoBiP3DjkbSw17P9x8XzqWZd48?=
 =?us-ascii?Q?1OJpL7FGQxFd8AeEGXuP0y1CD1/nbJAi7u8xgu+9l5G2GzYc4DEm4Yzn9g/w?=
 =?us-ascii?Q?xlccRqUVW6IayyMQjXREyWj2q3WFnTp0kIruBOcuEWxo6mycJgt8vChZKwjM?=
 =?us-ascii?Q?X9fwFf0cQvgktrmSrV+jGQYXZYjGTfJWld9s0hrxkYZOihiX2nqN/zHD4LPA?=
 =?us-ascii?Q?vD1BoHm1yqF9L9pdslir+p6l8L58VPJ2tiQX0UrMWeIDx4mGbRiseNNeNbJV?=
 =?us-ascii?Q?rXTSUJ6aZKATyupgPBDINvQqQTzFIG+1dDSNEvjwk+wfR0npEdsu4yW37CiW?=
 =?us-ascii?Q?11vTMT6Hc9U5disRmlq/IuL65gg/wcajfoshzmYndUX6nqJr4N1mlYd9ov9W?=
 =?us-ascii?Q?7YYtKcapHhtC7iWJ28k0d0dsXvsMD5EcHrY0/EhmMrr4uu45GV+32L5xR1Au?=
 =?us-ascii?Q?O+7GdawT1ThFW3t1On96NKzUJDMV01fgjBPRkpJ0b4Za6rlK8p8w6SjfKYYA?=
 =?us-ascii?Q?U0DtsUnKRBe63E7UMsQgAjvtT3FaaMLLpCOam1eywjJOSXjsoJ0TDnh7x00A?=
 =?us-ascii?Q?3rAV5x1XZziCWnEqtPJYRKvQSWALDOkUjLjowMUN8P+m/ENVAQ4ZVjv+InGa?=
 =?us-ascii?Q?wltMYgUjXOqc+/uAsb7o7UCBIO1qbRaetAl+deDss1VeK6v3ztPNI9dms8W2?=
 =?us-ascii?Q?N1pwavZAZeM0eGo5gFG+EsxRyc/1UQWhsuH844fJoc0bDfcX/VLTHjRXgD0s?=
 =?us-ascii?Q?ZiwLySF9S7NA6dOpvZnGAhwBTUnCpmVgpXbefnG+dnxxAun/rzVwrnQsPVl0?=
 =?us-ascii?Q?bRFuremCRMehc/ai2HEi+2/PJU7DWVRLbZnbi78AGOgSmTw31vhrJ0x9N54G?=
 =?us-ascii?Q?Bzwf0UiLqE/8SWFe4TSeSXPB8wkI69X4elTWYUt1xcRB/QqslEN//2rZ3SFZ?=
 =?us-ascii?Q?tY5Cs8wz7rXfXFADTm14iWnSpcF1sGETAGjoedYuhkM1zxdX/iW4XjSyLKW2?=
 =?us-ascii?Q?7RtuQcBXNCvlN+ukRF3uN6ERcKv3LYUJPNNlKGf90yHs9133bO+t9zIjK0PB?=
 =?us-ascii?Q?a2XHrXbSTtFvt4hH9q6UHJmz/gmlGyea42DvS1XBq/OxGxioCLG9DiAoMagc?=
 =?us-ascii?Q?HdURjV2Q3kehWXn2yPqeacOPOHGKKvLmFXnEyllfKpHnPbNj5omToGeLTj8F?=
 =?us-ascii?Q?vA5BeRg2/YjTgv2HbU6QB1OEBYGZ6ujCRAeLi+DIV+CB9lJMrIowx3x+L26B?=
 =?us-ascii?Q?w1r/AUo5Yb2E4pyr5szKnwMeROAcqJnuRJEol1AzrOSjuzVLIaWS9dfX/SUJ?=
 =?us-ascii?Q?PzbJa8c014kD2lFPsjKQuEkN7CA+qRJCcrGfR2I4WBSX3cC6QGqjuY7ejKmi?=
 =?us-ascii?Q?YsaF5XBUpKeivhszGQFUWHJ583rr6n9/VjDHcH8PQirN+vtRIsew04puXwUz?=
 =?us-ascii?Q?g4MGDfWmow=3D=3D?=
X-Exchange-RoutingPolicyChecked: Y7zbsRYJD4jJM1gVdifHtOjMznTYoQK+/FVN2hqc7GDec+046OUk8kgPGvprXUHTYiYNIhK27bSbhZtYPh0PSaboM3JGFrZF2fQaPIuxQh9uEiHFWNyDq9le+28XpYTnY3jnXiTcc+RU6vTQqaGjekptLyCCzE+OoNrC+5YfnNspcdYua5F2XQQ0yaG6+CoYdK8O6deuJQLXLg5QVcO5Llq0yLJgHt3ONhgL5qfnOBkCemgKjYbRUC3wzdynXMJfPtQcdO/stHsUZbqFE5tmcekJb7UMlnctRVtqCuJxnmVGpcOCwzHWXrnFdjmsHZ81hc/7++5utxGqAb+cNaezlw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 46e0a53c-bc1c-4c41-afc4-08df4ee1ed22
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8380.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:00:36.4550
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CHeZYn7xVNAhar2d33ycJ3meVeTjPQY6N/13i7l4VEfyv+WQy1R07M7QlirWkc2Fxae6uFQ7wUXjJkUUFUQARg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR11MB139054
X-OriginatorOrg: intel.com

On Sat, Nov 28, 2026 at 09:17:11PM +0800, Xu Yilun wrote:
>> +	/* Configure IDE capability for RP & get stream_id */
>> +	ret = tdx_ide_stream_create(tlink, ide);
>> +	if (ret)
>> +		goto out_pci_ide_stream_free;
>> +
>> +	ide->stream_id = tlink->stream_id;
>
>Nits:
>
>Maybe we don't save stream_id in tlink, it can later be accessed by
>tlink->ide->stream_id.
>
>And the function could be like:
>
>	ret = tdx_ide_stream_create(tlink, ide, &stream_id);
>
>which aligns better with the comment "get stream_id".

Looks good to me. Caching the stream_id in tlink needs a justification,
and I don't see a good one.

As I said in [1], I plan to drop func_id as well, because it can be
derived from the pci_dev at runtime.

[1]: https://lore.kernel.org/all/awzkWJ3aM6buVQm1@intel.com/
