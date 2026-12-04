Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796407843;
	b=RbW9TCJAz50Ig0Kgi/NO701D9WyzY7GUGfyva91iLL7MssN3SCMZGgW6qJb261ZuhfOx
	 Pwo9ZBJ9/o7x3v3i7k7/nuQCdXNOdjfwrQW6TEwEzxtVCb3Yvxkat07SZnqtnH2zkDAEp
	 F4NJgUKUdc8z2iiD5ej7+DTRPpZFh6kIHdKNMSqTGRwPmYlT+Vji3jj8D/B4WFzpL7mxa
	 s6liVl4ZOQxLcxUXvaWu/gBekVuD8ApVaUEMmQ6pYYhjh4HEDq/IEIq60Le0qNNxst3OE
	 VemBkCwLA5qGOGuUg6MUOSBJ7/XpTquPv/Foz2VTEydGkX7TbxfziQ118PTxR3jsWiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407843;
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
	bh=idYcofPUJbnx0HhhCP6KXVhHFTGPOdUJpq7UFj7mPb0=;
	b=NmhZiTzjEjuxPQowJ/K3MdQiY1Qw57//LOdaWXdoTPgp5dHq11dCm3l5vRpL35Bc7DGp
	 dN9EacSX69NVhafSwHkSWt4lXb7fcEVD7Jc2uVme+cfeViqjvdeYHNdiIBI2CXj/KgaE/
	 Bw59IfdrIqe1Pl7cMzFtyA8zIgCfEz3d4vuDdmA3DzdrwTnL0iP/v7pmw81ew0EEmzv4y
	 0qCqz/apHWrZf/QJONjylOSvg21WKbjlPYTPYdS4W2B9Mc5Rg6Nm/x+XdzGNqCalNf1qK
	 9XqhxZ0/FCPIkrV0O7b+tLTf7sho/GAWjxKXIhVPi2d2AKHGTWeNLtNd1hL7Ms+7Mqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bYA9JYNt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7502606AEAF;
	Fri,  4 Dec 2026 18:10:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7502606AEAF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bYA9JYNt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796407843; x=1827943843;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=idYcofPUJbnx0HhhCP6KXVhHFTGPOdUJpq7UFj7mPb0=;
  b=bYA9JYNtxw+EaFjQLbToTV1Qb/w2JiX6iSRbIkIKtkMkc5d9Ibyyh0Ty
   /cyNmNtX77lBvY/Gp0XpJBEqJWFGXI9mIvNUMsOeirudeP7S3vKiR0sSZ
   tPAXvUwaaJhThgERwADaHAWOqhexmdOMjI1sJg1nJ8+P7pKuvfmaPNvZ6
   FE3CR2QdNJqyvFwtaCofaEuQ6UyFf06gdq/BFoXJbFq6hGD8WpfK4RvfN
   PDY0R6gEMax5woUkeGUEa/wueb+2/mf93+WCC7nn2bQWPe6EsqmaweErZ
   tObSgX6igmpIzUDdWIt0Ty8i4TmfjIRDjAjY4Hog0y0ggGorEZXVTu3pC
   A==;
X-CSE-ConnectionGUID: UEiBLlL4TkCEu/zm27aXFw==
X-CSE-MsgGUID: fjVZJfjQTUmR+QXcqKiARQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5398052"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5398052"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:10:42 -0800
X-CSE-ConnectionGUID: asXu2S7nRYanBwTS8Id+vg==
X-CSE-MsgGUID: o6Eg/g30QKisQDrTxBhMrg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14430368"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:10:42 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 10:10:41 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 10:10:41 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.30) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 10:10:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ia3ddEiCWIIr6Apx5E5lMpQtXUWi4Pq/ewozveTPZtYri6wZsisbKRC7nDxY+tea9fDYAH6Ch+EDwIEJhP6bUpaPaQVwtcWTIZqU6OmuoIgscAwyxiJ8TQ7uYojUu8GfEtc3Bjk/EAAvD0TvhLL0Z0KZbp5eOQk4hpVhUPWXKpYtAaOPuJJKvoZUJZqmhXgVhljHZDliEpj+32gg1UtN7bBdGIqW6Z1MbOcK1PjIaFwIj1kxpom+cMR81Q9KrO1siONamM9D5Hq+jNh9ErLWV7FBbeH11QeskLJNh3lNqOd/jjWGazfneVUpAjdiLyUZvFU8/VqDy8cMwR3uwvAtnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=idYcofPUJbnx0HhhCP6KXVhHFTGPOdUJpq7UFj7mPb0=;
 b=sbbo6kED7K2V+2nZEtxUPNhi+L1rr4U+SzxtyQ70nLWQK7gRM/X5ukqOr7NgAMA9usP/q8klOj2UAChAou7BiJzcJ+HQzHcCrer2Or/qxqhG6LIFEjTO61lgJcw282GvOjT2D5Fa1q69zcF8kSU815y01ZnaAnQT8tEp2dmZJM5cab+Sr3dg6NplwZMcNrbEISTqHvc6LccMoUKRvRXVzDzsqtU4fyb6CEKcqDCYyHW3XdOIqFHvC8ys07A8Io8LrDW2C2NWZBQXpD21Gf6ntmkYbhMJiSbjYQyvtbCiC92XTz7rb1Kht+eRO1C0DqnxrWPzjcg0iwy7wnY/TS1Keg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by DSWPR11MB9737.namprd11.prod.outlook.com
 (2603:10b6:8:354::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 18:10:37 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 18:10:37 +0000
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
Thread-Index: AQHdg8MmpaHSvNikhE22H4I8bdt/HLdNLf4A
Date: Fri, 4 Dec 2026 18:10:37 +0000
Message-ID: <ac8a2fc285baeff816d2bd72aa4eeb84e6103a54.camel@intel.com>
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
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|DSWPR11MB9737:EE_
x-ms-office365-filtering-correlation-id: 04754535-04b3-4356-7a92-08df5231e62f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|18002099003|22082099003|38070700021|56012099006|261022075727099003|261026121527099003|261021135927099003|261102123227099003|10067099003|261026140227099003|261021121427099003|261022105027099003|261028144727099003|11063799006|5023799004|6133799003|3023799007;
x-microsoft-antispam-message-info: NCw8Cm0H/btWgOyQdUpVgYgcLlr7rXkQc77Eegwd5GLIvOOcTJxVQWpW6lL8ejiXdidXPLbgwDZiBuY/1JhyZhg1XMx78dnb3ttXWfMDlzPfRFJb2zc0SalTzWgiK9gsmwrett/RvQYtciIa+ZDcW0TKhJDfS4Oayo5Xc/9lAmL6OjdAQYDqfzJmVLw5R8m8hMfDzH41v/MkaDWlKn56Pjb5li6+52uAH4bA1e6pq38Vx1oTw6owuPZrxj3zOHJ+ooRrtK9j0IKUb/jcrPgsbBZrLNbcicaMj8WEkPtRmwc8mwKzsu7kOV2/bE/GLZdah2nCWXw2z+7btJNXde4Y4jQUa9Jt+UIQ7MOmNlQYiQ1dnPvmqHxLu45UnUQLAQ2i5v3RvWHYKDkJRRJ30JAKk+KMV37S6v351fJz/KMuOtfv9E14/UXqvJlAHzr0VsAVaX+pZYt7TO3bFXRyRynrfc7JSr4MMkuZROI+bEL76DF7ESuAC66bPDFZG2zu9BpqWEPPZXz6UGyMxeH2jslKHSsHZ3Tx0ryST/Ps1nqPlP06emdEEwEYOe8e29COpX7sGWCUn/YW5VLAmxN9Qp7dmJ05+ag7t6qfMcGTn/dAKL43T9G7gt91WuSoGixgriLDQx0qYtTt7gtE5uM6UBBEPMMLuLLx8Mzp8PmrYx0Cfe0OjOBF5qjTsPi0PgQUXAIr4eZMu8qqmThKPJu88BKBXcjCcEDkZZaczZUjU4nVK0A=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(18002099003)(22082099003)(38070700021)(56012099006)(261022075727099003)(261026121527099003)(261021135927099003)(261102123227099003)(10067099003)(261026140227099003)(261021121427099003)(261022105027099003)(261028144727099003)(11063799006)(5023799004)(6133799003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VTVyOGNlZ3ArZk5zaDZJYzdqQ2pEejU0MHFoQ2dHSndHWSt2b3k3QU5OSjZK?=
 =?utf-8?B?R3FiSjAvUGphVjZ3TExhWHJESUZBK2hHWFhobDNZbVZacys4ZW42VWdnVDN4?=
 =?utf-8?B?bDB1ZmRZa3pWMlplcXJZNmhsYW14Wlh2WXM2enZmaFltQ3RuM0hIZXAzYStF?=
 =?utf-8?B?UFFUSC9uZDZpb1d1eWRmVDhYTnFjT3lYaXhpbGRIQzRYRUliYjhaMDl4YUg2?=
 =?utf-8?B?TVI1S2E2aXJ1d2FUZndxek5DTHVnK1EzbWI1T3JpU3kyVjQ0NDEwUnhycDJB?=
 =?utf-8?B?bFVQRmJUblFtQ3J0dVZ5RTQvK2YxSDdWditxZHZaUmtNMVNxZ2N3VFYwbW9B?=
 =?utf-8?B?WE12WGZjSFdMNFZteDRkaEFvU3BERkRUa3JEVmFPWFk4em9WeHdrMVlacG5E?=
 =?utf-8?B?VDRjOWlJM1FJMlg2K0ZMdzFkeXp0bHZoUlVCL1JYYTNDQk5TblFoRDJMMUVn?=
 =?utf-8?B?ckJYTFUrT1dLZTdzdkgyVUNCL05kMUIvY2VxcjdsalVsdXBoWDNoUzhaOW1o?=
 =?utf-8?B?ODdEeTZ6RDE3TE5tK0RJdlY4c2lUU29kYm5ESXFFcTBhaGQ4UHI3VlpVS1p2?=
 =?utf-8?B?RExlRVQrTDhXZy9FKzNaQ3UxSXNoVDNJY2w4S2xQeUxFdlBHQ1pHd09raFkz?=
 =?utf-8?B?ODJpc1dpdG55MCtvWVRsU3ByMHMzbHdQdVkwanlxaUgyd3Q1ajdCVUVFU3pE?=
 =?utf-8?B?US9kSjBCeW5lNzA1eUJSeWpxaFNPL1dQRVVscVhyazhyWnI1aEdHWG1zL2NL?=
 =?utf-8?B?c0dqWlBBTDR1WEV4VXNwdExiRjd5S3FwU3JIazltOVNZR3hlbE5nRmZSbkhR?=
 =?utf-8?B?TDQySVB2NTZ4dlllVW96ZXAvZTY2T0M2ZldYdnFkcW5WbVBtMi9acDZiVWph?=
 =?utf-8?B?VVczK1hSNjVJZW1sY3I1LzlwYWd4RFRlYVFNUTBPMTM0Rno5SXp3NmNGblht?=
 =?utf-8?B?bHNLMVM0WEk3NStWU3pSeFNFVHAzdGpYM0tYWm83NHNiVndkQ1l0TFlSeUc5?=
 =?utf-8?B?V2FmWmVPcDUxQklGS0FmSUF1TGVCTUhwalBrMlM2UXNOM1pmK2JjdVFjS2Nu?=
 =?utf-8?B?K2RqYUFZelQzRm5GM05aNWtvcTMxN0djOFY5dHRMSlliYzBkRXFIWjdHUXR5?=
 =?utf-8?B?bEtZeWZ4YUtGOWxQZklPVXk3MDlxVHdWWTlYWGdzRnowMXpmYmpyZjQ2Vlpv?=
 =?utf-8?B?dDBHUUdHcWpUWk9ZR3lMTCtQYi93WHN3RFI3Z3hSQkhIejNZMkYwR3FkK2Vm?=
 =?utf-8?B?SFRFdFMxVG5SbEVzUXhDdytkMDY2VkdQbVJzVUtIQnpUZmZkMWFOMk8yd0t0?=
 =?utf-8?B?ckFXbk0zeUkrQVdnSnhMeTY2cTM4QzMra0tGYzBDQVZpdjFJYUhoRDFTcFVm?=
 =?utf-8?B?YWk0TE9BazBacEc5bVh2WGtnRXZTS3VBR0dDRDJZdjFDMlhQNjczcFhiVjha?=
 =?utf-8?B?SzFMVWQ3YlB1YVhLM0pxZGh3NmVTYTBPT2lLK3NNTDIrd1Uwbk1zSWRDSHJS?=
 =?utf-8?B?ZmFWNnllMGE3dTRmYVRkT0RENDE0M0k2N2NXWnVRU1cxSEkveER4YkJZOU1M?=
 =?utf-8?B?TlQ5WGtnajdkSjBhNm10VUZ0eEgzTHVOQ1UvTjFnWS9yb3laQlFkcFE5YjZ0?=
 =?utf-8?B?d1ZwdDlvQU1BQzBZMDdhOTVMbEdXUUZsZVF5UTdhNk0ySG1NK3lyK1JUZ1ZS?=
 =?utf-8?B?ZmQzekdUZEUyVTFjVHFkVkg1N2djdnlTRlpnME8xTDd6d3pSakkxMmx2eEZs?=
 =?utf-8?B?MjdISGxNcDZ5b0dHeUdHY0EwdzhBWG52MVNGb2ltOEtuSGtPMXZOWlFaYjBC?=
 =?utf-8?B?ai9PQkwzT2dlbTZac2NrOTd4dFBjcFUvUVNFbExxZFc1Y3ovTlZXaEFPdDdB?=
 =?utf-8?B?eVJ5ZDNuSWJHamQxUGlUWWhMRlJySFI4QkpBUWFFVG1CcFBOM292VDJpSVl3?=
 =?utf-8?B?c2JnU1dFN3RNZ1dyWit1ZGxwYTdjVVY4ZUx2dk1zWEhxd1BJMGU3ajV6V28v?=
 =?utf-8?B?L1U5ZDdIVStwUHZ0MjVVV2pmWklxT2o5VGxtU1l6QURJQ21zd3BRWmhCQWh2?=
 =?utf-8?B?UzF1Qi9kVTc2NzhSazY5d0FTK2NzYkpwMmR1V1FnSGdUL1NDeGdZUC9Hb1Zz?=
 =?utf-8?B?bnhDOE1idlBTS2lEK0pPUVNYMU9DVHpTc3BqSFdxS0VQNlUyUEVYT3pudU9m?=
 =?utf-8?B?VzVMRHVwWGt1d0IreFppNXE4OEJiK2VhVWdjNkRxMEpOV0MvdnpBdmxENmQ3?=
 =?utf-8?B?RVRMTHRESU11QVpQRTg3UXN2VnF5ek1DTnBxV3RPYi9iZzFJVEh3ci9tdC9x?=
 =?utf-8?B?N3VlajVnZWo3bDB3YzZRSG9zT0E1NUhZcGNZL1AwaUtGZ3FqV1pJYVZRTkMr?=
 =?utf-8?Q?Z47auMbT7Y8kVmPk=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <286230AE7EDAA243A797AB6E2AA8F7B2@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: Tlr3zor4N+a6h/7pa7waKsuhX7M++eVvvFgi2iV92HEkmgZgIv/S1/ZTmgglwtL+LDpDsvitR8BSgF8rcgza/JSiwYV53odlg4pwIzop07HJAibu0Vx17o45r8NesUm3ROXa+05ZtYA1PBgtB5EMyke3WAFO2K33/2JOXzUI8zsXdAlRH2BQDDxLK17SSfwM+UmyoedqLhsWaFj/t7o2AYWHhuzLn3/4DpF9Cmxuc2anQE0awgTXIkcvfGseDZfblG83xpDqxyDfJKgcKQzG307nhkV14xqBfMDgxXPn4xvy5IOuZuai7uP5DY4pS8VoquQtlugn2gJksbbG/gVtGw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 04754535-04b3-4356-7a92-08df5231e62f
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 18:10:37.8220
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2v1R3Q6wAZIn1DH1+DE2F2YL0nd3K5Z6yBXKkP6mxTMz6cu4rhc2TgS+22XNRrfweMGHw2x8GQrBh74Jn7dlpEgeo+gM4sXf70QGtAiOQIQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR11MB9737
X-OriginatorOrg: intel.com

T24gRnJpLCAyMDI2LTEyLTA0IGF0IDE1OjMyICswODAwLCBYdSBZaWx1biB3cm90ZToNCg0KSSB3
YXMgaW5pdGlhbGx5IHByZXR0eSBleGNpdGVkIGFib3V0IHRoaXMsIGZvciB0aGUgcmVhc29uIG9m
IGdldHRpbmcgdG8gc2tpcA0KYWRkaW5nIEtWTSBzdXBwb3J0IGZvciBlYWNoIG5ldyB0eXBlIG9m
IGRhdGEgdGhhdCBuZWVkcyB0byBiZSBzaHVmZmxlZCB0bw0KdXNlcnNwYWNlLiBCdXQgSSd2ZSBz
dGFydGVkIHRvIHdvbmRlciBpZiBpdCBhY3R1YWxseSBtYWtlcyBzZW5zZSBvbmNlIHlvdSBhcHBs
eQ0KaXQgdG8gdGhlIHNwZWNpZmljIGNhc2VzLg0KDQo+IFNvbWUgaWRlYXM6DQo+ID09PT09PT09
PT0NCj4gLSBPcHRpb24gMToNCj4gDQo+IMKgLSBBbiBsaWdodHdlaWdodCB2aXJ0aW8tbW1pbyBs
aWtlIGRldmljZSwgZW51bWVyYXRlZCBieSBBQ1BJIG9yIERldmljZSB0cmVlLg0KPiDCoMKgIEl0
IHN1cHBvcnRzIGFsbCAiZ3Vlc3QgcmVxdWVzdHMiIHRoYXQgR0hDSS9HSENCIG5vdyBoYXM6IEVh
Y2ggdkNQVSBjYW4NCj4gaXNzdWUNCj4gwqDCoCBndWVzdCByZXF1ZXN0cyBpbiBwYXJhbGxlbCB2
aWEgaXRzIHNoYXJlZCBwYWdlLg0KPiDCoC0gQ29uY2VybnM6DQo+IMKgwqAgLSBUaGUgZGVmaW5p
dGlvbiBvZiB0aGUgZGV2aWNlIGlzIHZhZ3VlLCB0aGUgYXJjaGl0ZWN0dXJlcyBkZWNpZGVzIHdo
aWNoDQo+IMKgwqDCoMKgIHJlcXVlc3RzIGdvIHRocm91Z2ggaXQuIE5vIGNsZWFyIGRlZmluaXRp
b24uDQo+IMKgwqAgLSBUbyBtaW1pYyB0aGUgbmF0dXJlIG9mIHZtY2FsbHMgd2hpY2ggZXhlY3V0
ZXMgb24gcGVyIHZDUFUgYmFzaXMuIEENCj4gwqDCoMKgwqAgZGV2aWNlIHNob3VsZCBoYXZlIHBl
ciB2Q1BVIGludGVyZmFjZXMsIHNlZW1zIHdlaXJkLg0KDQpUaGUgbmljZSB0aGluZyBhYm91dCB0
aGlzIGlzIHdlIGNvdWxkIHB1dCBhbGwgZnV0dXJlIEdIQ0kgY2FsbHMgdGhhdCBnbyB0bw0KdXNl
cnNwYWNlIGluIGl0IHRvby4gSG93ZXZlciwgd2hhdCBnb2VzIHRvIHVzZXJzcGFjZSBhbmQgd2hh
dCBpcyBoYW5kbGVkIHdpdGhpbg0KS1ZNIGlzIGEgS1ZNIHNwZWNpZmljIGRldGFpbC4gV2hlcmUg
YXMgR0hDSSBpcyBzdXBwb3NlZCB0byBiZSBhIGNyb3NzLVZNTQ0KaW50ZXJmYWNlLg0KDQo+IA0K
PiAtIE9wdGlvbiAyOg0KPiANCj4gwqAtIE5hcnJvdyB0aGUgc2NvcGUgdG8gVHJ1c3RlZC1JL08u
IEEgdmlydHVhbCBQQ0llIGNhcGFiaWxpdHkgKGEgRFZTRUMpIGZvcg0KPiDCoMKgIFRESVNQIGNh
cGFibGUgZGV2aWNlcyB3aGljaCBmb3J3YXJkcyB0aGUgVERJU1Agc3RhdGUgdHJhbnNpdGlvbi9h
dHRlc3RhdGlvbg0KPiDCoMKgIHJlcXVlc3QgdG8gdGhlIHVzZXJzcGFjZSBWTU0vZmlybXdhcmUs
IHNvIHRoZSBzY29wZSBvZiBjYXJyaWVkIHJlcXVlc3RzIGFyZQ0KPiDCoMKgIG5hdHVyYWxseSBh
ZmZpbmVkIHRvIHRoZSBkZXZpY2UNCj4gwqAtIE9uZSBQQ0kgY29uZmlnIHJlZ2lzdGVyIHJlY2Vp
dmVzIGEgc2hhcmVkIGNvbW11bmljYXRpb24gcGFnZSAoR1BBKS4NCj4gwqAtIEFub3RoZXIgY29u
ZmlnIHJlZ2lzdGVyIGZvciB0aGUgZG9vcmJlbGwuDQo+IMKgIC3CoCBDb25jZXJuczoNCj4gwqDC
oMKgwqDCoCAtIE5vIHN1cHBvcnQgdG8gb3RoZXIgZmVhdHVyZXMgbGlrZSBUU00gcmVwb3J0LiBL
ZWVwIG9uIHVzaW5nIHZtY2FsbCBvcg0KPiDCoMKgwqDCoCBtYWtlIGEgZGVkaWNhdGVkIE1NSU8g
ZGV2aWNlIGZvciBpdD8NCg0KRm9yIG9wdGlvbiAyLCB0aGVuIHRoaXMgZG9lc24ndCBiZWNvbWUg
YSBnZW5lcmljIEdIQ0kgbWVjaGFuaXNtIGZvciB0aGUgZnV0dXJlLg0KDQoNCkJ1dCBvbiB0aGUg
cG9pbnQgb2Ygd2hhdCB0byBkbyBhYm91dCB0cnVzdGVkIElPIEdIQ0kgY2FsbHMuIFRvZGF5IHNv
bWUgR0hDSQ0KY2FsbHMgYXJlIGhhbmRsZWQgYnkgdGhlIGtlcm5lbCBhbmQgc29tZSBhcmUgbW9y
cGhlZCBpbnRvIEtWTSBleGl0cy4gRWl0aGVyIHRvDQpleGlzdGluZyBleGl0cyBvciBuZXcgVERY
IHNwZWNpZmljIG9uZXMuDQoNClRoZSBURFggVERDTSBHSENJIGNhbGxzIGNsb3NlbHkgbWlycm9y
IHRoZSBzdGFuZGFyZCBURElTUCBvcGVyYXRpb25zLiBJSVVDIFNOUA0KaGFzIGEgc3BlY2lhbCBl
eGl0IHR5cGUsIHdpdGggYSBzaGFyZWQgR1BBLiBUaGVyZSBpcyBhIGNsZWFyIHRleHQgaGVhZGVy
IGluIHRoZQ0KcGF5bG9hZCBpbnZvbHZlZCBpbiB0aGVzZSBWTSBleGl0cywgd2hpY2ggYWxzbyBt
aXJyb3JzIHRoZSBzdGFuZGFyZCBURElTUA0Kb3BlcmF0aW9ucy4NCg0KV2UgZXhwZWN0IHRoZXNl
IHdpbGwgbmVlZCB0byBiZSBwYXNzZWQgdG8gdXNlcnNwYWNlIHRvbz8gU28gYXQgbGVhc3Qgb24g
dGhlIFNOUA0Kc2lkZSwgdGhlc2Ugd2lsbCBlaXRoZXIgbmVlZCB0byBnbyBvdXQgd2l0aCBvbmUg
YmlnIEtWTSBleGl0IHR5cGUsIG9yIG1vcnBoZWQNCmludG8gNy04IGluZGl2aWR1YWwgZXhpdHMu
IFNpbmNlIHRoZSBzcGVjaWZpYyBURElTUCBvcGVyYXRpb24gaXMgZW1iZWRkZWQgaW4gdGhlDQpk
YXRhIGluIHRoZSBzaGFyZWQgbWVtb3J5LCBpdCBwcm9iYWJseSBlbmRzIHVwIGxvb2tpbmcgbGlr
ZSBvbmUgYmlnIGV4aXQuDQoNClNvIHdlIG1pZ2h0IGhhdmUgdGhlIGNhc2Ugd2hlcmUgS1ZNIGhh
cyBhbiBleGl0IHR5cGUgZm9yIHRoaXMgYWxyZWFkeS4gVGhlDQptYXRjaGluZyBTTlAgYW5kIFRE
WCBjYWxscyBjb3VsZCBiZSBudWRnZWQgdG8gbWF0Y2gsIGFuZCB1c2UgdGhlIHNhbWUgZXhpdCB0
eXBlDQpvciByb3V0aW5nIHRoYXQgU05QIGVuZHMgdXAgbmVlZGluZyB0byBhZGQuIChJIHRoaW5r
IHRoZSBmb3JtYXRzIGFyZSBwcmV0dHkNCmNsb3NlIGFscmVhZHk/KSBUaGVuIHRoZXkgc2hhcmUg
c29tZXRoaW5nIGxpa2UgYSBLVk1fRVhJVF9USU8uDQoNCkJ1dCB0aGlzIHdvdWxkIGxlYXZlIHRo
ZSBnZW5lcmljIHByb2JsZW0gc3RpbGwgb3Blbi4NCg0K
