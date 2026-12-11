Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796956420;
	b=RzD00o5PBb+8AZFxlLqSzWJzV1Xu9DYvoYM2/HIMkPRRnWeW6LWs87/R1Z1atXR29CeT
	 oiR2dJZWfHYUtMfYzwR2UlU8zxbVI04L+TgpuhVkV0BS88rW6zKdzWMl0pjMPeHmDB7Cl
	 inw1tn6W6dflDh/iaDQdjpowz5i1nwvX8k89zzhNQaUHSK7vt6YFSuloiUMBGVAOUygyJ
	 USALSQqcjqgcbnOi9cKE/z6Jy7uyy+kv0Ff8ls6/kEWYdxUoWEntYfpcjZaA0piK1AQQy
	 RlsoxyWaa75GOBhEGpbEnH7yuzbQbaYnY2Cvlz1iWNx+Vep8l40NgpRjT3OjZtpHxug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956420;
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
	bh=WDE1z11anbo0spe54hnN768GzI40y1fDR1XwODsS16w=;
	b=I7jT2bEiGSHrGQdFwd2wDR6+XKV3OK1m43+fYT/C82phZ/NfOP4WNi9mBJFwctFeKOrX
	 sewpf24PqJ3WO5203EUxonzqeRn+vuZ5ilCzSS1tQRMD++jY8RvbG8dFhkfugrbse749I
	 bhbYbHv9sU5sWQU3o6Qlf/J2PNbooy2O1UmGz68s5ep9pGPB+WGu5BpMsfvj6x5mgAQn6
	 Cvec6oO3O8bWn/735UACsydgkiEyquCjZIjFHpKCCmTD46QKJBFYs2ooNvpI3oAE7kmij
	 0t89R8qzgmgRx99TN26w5J3EGIiV63dLMWRihV2PxnAWTVgKTldE1acNFHN5kcrKkDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JF7S+T0C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3227606A31A;
	Fri, 11 Dec 2026 02:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3227606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JF7S+T0C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796956420; x=1828492420;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=WDE1z11anbo0spe54hnN768GzI40y1fDR1XwODsS16w=;
  b=JF7S+T0CRZOyEMOKRcw4XHR0uEr/qCsb5jIjX1ysWX5+OYzaODkGtTNq
   IsmhDL5a6Kwmxievmozz1y2xTNak2DhrbZOgEUjyI4VYf78dReSea1bBJ
   z9vGffl19E7wGlngr4lLPPFXp/JngExonVPoBwpPAHwDXeHxotCoV1EmO
   gQ++cBFbFCEA9iNv9vicdjEUcCiSQ4RouXztiudCCZXcSjpk3JZ9LE9lc
   c0azDMpc0nx4wmuMmigKNbZhvKEt1ZL7jUtHw5VF6p5xaT6EMObCwm0QC
   d1xJF1r6ja5kPBt0X/FqmqItKGQ0q6K/1bdhOtXFHT8wIsDT46cqwUnJZ
   Q==;
X-CSE-ConnectionGUID: xVjflhZITxKLlO/TwqmTCQ==
X-CSE-MsgGUID: o6XgXiMBSuCQZhSvKQRv/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5851737"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5851737"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 18:33:40 -0800
X-CSE-ConnectionGUID: Ck+5pN6YQv2pkXa/4HUS0w==
X-CSE-MsgGUID: tvvWPlo+QgW4c4lXsl3X5A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17395241"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 18:33:39 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 18:33:38 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 18:33:38 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.53) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 18:33:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B5n2oBueT7VmTz8aPF7m79EKGUTUzjepknHbLLiZhB8s/Z2oLLtmXsYCUAJNJCGnEFXvKOqgaTrnm3BBAzLJ00qJRIxHHrFtdu7098lupTHKnzs9DjACgfQtPAyz9UnN7qLlzPFZXMXvP8oJNgzgFdMksmpF5L8KYBde3UNT0DZcr9cqGio0X1kLzDbnX9xd/21l71l4Zkg24mhy/NHc9ZZ9/nfQ9T2foCespCZhpOySzFyC50J3j4SaF1lsFMfsLZgXoTaQA02RyDf2KjrOP6BrS2iEhpOp5V+2S33xMXjc4vu6iHkCtspuRj9A2XJNDhr9ysFgQki9pQSPEV96gA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WDE1z11anbo0spe54hnN768GzI40y1fDR1XwODsS16w=;
 b=nG+oa8HaLSDG3qGLbp0HxMebBmsMdxS1z1W/3i9DxolIBQh8RBWj1JicXThulD7FjU3orOVr17UmyjZOB/8iaNS46iXrv55KvPsuKlJZxQXxULrMFoL/vlhDPYC1iGwVnn7Ys/JJK/WOEgiE/vxELncjPx16bTO4i5Enx+JZJIfZRFdJ0+etiQzg3L9Dq+UqolQyUfENWueXrhd6iHdqffK1ZAqG/jgYavpIcmV2nV9/DkJB5s1BNqHUPU3kpHlq97E4QvzAsYd5JHaCrbD8zaB02daJQu2m3eFJMdJJyd9A3bKOLYRFWbCuKjmvGlm9eD6ghb5fgf4L/ycYsLpMIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by DM4PR11MB6261.namprd11.prod.outlook.com (2603:10b6:8:a8::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 02:33:33 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Fri, 11 Dec 2026
 02:33:33 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>, "kvm@vger.kernel.org"
	<kvm@vger.kernel.org>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, "yilun.xu@linux.intel.com"
	<yilun.xu@linux.intel.com>, Alexey Kardashevskiy <aik@amd.com>
CC: "Li, Xiaoyao" <xiaoyao.li@intel.com>, "Yao, Jiewen"
	<jiewen.yao@intel.com>, "Reshetova, Elena" <elena.reshetova@intel.com>,
	"kas@kernel.org" <kas@kernel.org>, "seanjc@google.com" <seanjc@google.com>,
	"Xu, Yilun" <yilun.xu@intel.com>, "pbonzini@redhat.com"
	<pbonzini@redhat.com>, "jgg@nvidia.com" <jgg@nvidia.com>,
	"aneesh.kumar@kernel.org" <aneesh.kumar@kernel.org>, "Fang, Peter"
	<peter.fang@intel.com>, "Duan, Zhenzhong" <zhenzhong.duan@intel.com>, "Gao,
 Chao" <chao.gao@intel.com>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>, "aik@amd.com" <aik@amd.com>, "x86@kernel.org"
	<x86@kernel.org>
Subject: RE: [RFC] CoCo: Use MMIO-based protocols (instead of vmcalls) for
 guest-host talk
Thread-Topic: [RFC] CoCo: Use MMIO-based protocols (instead of vmcalls) for
 guest-host talk
Thread-Index: AQHdg8Mnn0qtS2F8zUipIQAiYvNpdLdVAuYAgAIgkcA=
Date: Fri, 11 Dec 2026 02:33:33 +0000
Message-ID: <CO1PR11MB4835CF246F3958A6B5AE7A1E8C532@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <axJscptf4J1BxIF7@yilunxu-OptiPlex-7050>
 <9bcbfbf77489cfc06976decf7abf8d12f592ae57.camel@intel.com>
In-Reply-To: <9bcbfbf77489cfc06976decf7abf8d12f592ae57.camel@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|DM4PR11MB6261:EE_
x-ms-office365-filtering-correlation-id: 447f595d-ee85-44f5-dfde-08df572f26bc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|376014|7416014|1800799024|366016|10067099003|38070700021|261021123027099003|56012099006|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261102123227099003|261021135927099003|261026121527099003|261021121427099003|18002099003|22082099003|4143699003|11063799006|6133799003|3023799007;
x-microsoft-antispam-message-info: 1L34SrQiYX+eNqwxvAzRO749xKp0qW287lcOLR42fSrDAFrGepxgk2zI8mZHzvwzXc/X0brAh2nOcCfGVo4jk+KqsVSuSvhMZSJupa4j78JffQYZrOTzKqViRaXYIIV8Pn+4lWeLUB/iXG06ZKw1Zi5Nsz4Ga4qDDdHWLYnDlhluWllLTCprTCjX5jx1nd085XahV3PkNpBHclAzY8B/Fsw1HDXTBfSCbMVmOdKWsiDDd7kAFmCybMd/xEJleA0ZZwVDbD9rzKfw33hYZTIqn2j03fxYy+DdKcp2Gqf4dUZSnyeTrlIKl3iBw2ylFwtrTpZ0ul3QILzM6q4WT6uoLVgUp9H0hC+kAXx/oXlBTu2cwSHjHbcB5kP0ThP/u6zp6VAWheDthH9y9FsGmL6w6M7xNDZBhPzdxGCn2pCzgZzv7LFrKGGvVdlQ2L17ClAqS9XMbWiLB8Sj2bkTrRkeO+WI606PmaPmjOXJsv+SFBnPmz+6QoFbco6PGw1yw/FQ9gU8oU+DAb975Lj6Hx0iKeagF4wc9wEDyxz30Arv7btPvOEWZb8Xt5ZTPhtqX1wiupfCspmWA5igQhJxD+BJNXFuDWlwOgNa0s4wh0lFDUSz2BLC96Bs+2oN0K1Xq9ZtdfdeHy5V4hKtgsks5WlWeq9O+sExED11gCdj3oNld2k=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(1800799024)(366016)(10067099003)(38070700021)(261021123027099003)(56012099006)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261102123227099003)(261021135927099003)(261026121527099003)(261021121427099003)(18002099003)(22082099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?tO5Oi7HXWh5vyMJaHqpllMq80PAasVlKH2v5KOge4w+S/Q+uTY7QTM+SjPll?=
 =?us-ascii?Q?qeJdebkavJzXKNGZMEFwM7B0yC4Mag11AMSYbABPWo4lH+xuxFdquuQjc9Dk?=
 =?us-ascii?Q?kRscmiHlHBp2PEtgqUaadc3kR+sgs+MXsDtjt/u62BBMzXlP8T8Tmw2cClXX?=
 =?us-ascii?Q?wxJsb1Q1CdOtLTFPR0shdq7P6dAl5nR8ry7k1FtclsjyIC18fxMQo/XtYz4o?=
 =?us-ascii?Q?gczrZeRlT9IfJ6/6yp8atjCeh6eVbnAvciFETTa1cJ3cFhYx/0xDpmYtKXU8?=
 =?us-ascii?Q?sTpGNAL6gYvVcwS5hIMxwIqy0ra0qI2LEmIA2O912i3LJSaNTi45JtypYaEV?=
 =?us-ascii?Q?31FfDMviipft7PwOTOtZXT5Owt5RtoCYT2GVuidTxty5srTtFkTBBVP9KjUi?=
 =?us-ascii?Q?bviQ9reXzGQHgfJR3FbhWCRlmwlphUlxEWu7hjVhJJKCBCSUdqiaCaEXVsxB?=
 =?us-ascii?Q?eg6Ndbpsj1O/uoOgURckbob8e5hvbKExNoZqqf0sY3/gd0/Rl5y6MbsyR9PO?=
 =?us-ascii?Q?m2X3yb3GBZUb9fhjwPUtV+YUhd81382G3TF+tyGEfPfrG4TRqvXNKF2GquXC?=
 =?us-ascii?Q?3lGXqID8RI4+W4cxgmzxBylMcX8xGLaV99MArAcY0oLkyxOmDC85TYMkC+u7?=
 =?us-ascii?Q?sg1x2dHaTDRerRed7eSMzfkrX7B4WzbOv1r4C7Tyf62iMXCGumkwEhIlqlIw?=
 =?us-ascii?Q?OFLEK7MTfD2QvSgEoIVygG3zJLkrmwvtPN5/pdXVov5HauV8xhZ89NSpVTH6?=
 =?us-ascii?Q?BlMtAqQj3GVpGajd2nlu2XS0It3V9aDHkCnwOOtKatnp8x8YVUmfowaoObeD?=
 =?us-ascii?Q?NR0+1RtZZMUpH3AKPj6zhOSqd2lyIrTp2GPyGyoAv90jhR1XlomFGBuJFq05?=
 =?us-ascii?Q?kaCLWM1bmUTtmSHKdy3AmcMk6VQa5yAdSbHH5c8xTt2ow3hV2lBFhUJ+FNlI?=
 =?us-ascii?Q?zxkKZzUnAsTesdR+hcir3KGypbxt5FLfr2plA/VA1Di4oFSdYuox9C8KHxSp?=
 =?us-ascii?Q?GgAbTEIcWQpkekgwxe1Ud+oQCLWVUxTOuhlvM4TaXskqjYF1EhyfOg2nsWME?=
 =?us-ascii?Q?OiwOb+8/HJb0MFq99XTK4TNC5loNW9esTA4dWOANO8VTEsS8qRhZm8wYvHAa?=
 =?us-ascii?Q?83MvELYoX7uKELdtTnUU3DEMy1VwyPG55SO9+ow0upalOpuOp6YIY6x9UEZd?=
 =?us-ascii?Q?ZdoK+5vRfWG8ahtiVLjurKOYXLWUuecn2SPzb+QPoo1mwgDV8IPKHsgtISvH?=
 =?us-ascii?Q?1E7d5ORylkEyDSyaWwUPWH//DYp0+UBdJf/1ZhKo4b9xkNjM5adRmpWQTCmz?=
 =?us-ascii?Q?1kKBkQkofuHZX+y+PW58uU3SETJO87oWGrnmQ01xHXEYqE2SQK8Wb9gyMdhA?=
 =?us-ascii?Q?57wFku9PcU2CWni0nUM7s2YD2QFrJWrZ7YW21qWMtAurNJFsVKWyPygO9t7Q?=
 =?us-ascii?Q?p14AwxzXkrjGEoaAtKCW2leB9V6J5YhpV/Z11LGkwFkppUYcC7T8fnaZ5sWA?=
 =?us-ascii?Q?VBX4CwlRZudQCURTjIiidyOzvKC490sMluB83bHAsTdFRs9+S6oKIAeaNKEr?=
 =?us-ascii?Q?4V1U+Rx7mqU3q1Q7KV5ctuw8bne/nbrnPhq4GIJfxUQ0WScdkSHdjQi7rv3L?=
 =?us-ascii?Q?7oub21lQL2ccsbvm5mlLCQXMAo5wClZkateLHWVRqt73WULnMVGaaticUP0J?=
 =?us-ascii?Q?6heR42UMi3pA582R3Y2omHBeA4etukFSsHGZDTBEjPIH+AOs5b76O+/us5gM?=
 =?us-ascii?Q?zkgzS3U0xQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: X/mAKiP8O1rqC08QkDGyPyjgjqkqK+NKi9oQ4rbuYR+DIHLdzawlpo8H0zfXmiYndATujQyF4awOAqWoqqQYJHsqs1YeujxKALltIYY4+Un7eoWgxMrt5Fa25WobnvyORuLbc2F6p5pqqHM3zH2GXQuB4qjSJcfAGDhnR7rGxj4Wcha2II96SUr0TqitaeKe6T3qA4bTqjWm0XttjZ5rJ0n4RA+rl5C8kAt5gTy1fyxn2xQl9oQr2/AO6iyqMGnytxqPEWgzFhjhP4yMr4QcYggavajoZVObUXmOU7jI1sXM5iVkCocQ/poBFLUNRgpaznhrTZFuY8HhJcIuxIIK2Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 447f595d-ee85-44f5-dfde-08df572f26bc
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 02:33:33.4411
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: nSZtwSgVQnqt8DuilblIK4hNw0fTbEvFe2WX3hN0p9MM4Mf2vxOkBZXCxbh3bqq8+Lt9TwAWVM8X6GDH5fSgFQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6261
X-OriginatorOrg: intel.com

> From: Edgecombe, Rick P <rick.p.edgecombe@intel.com>
> Sent: Thursday, December 10, 2026 1:46 AM
>=20
> On Fri, 2026-12-04 at 15:32 +0800, Xu Yilun wrote:
> > Hi all,
> >
> > This is to discuss the use of MMIO-based protocols for generic guest-ho=
st
> > communication, e.g., getting a TSM report, delivering TDISP requests...
> >
> > Note this is not formal proposals that have been agreed internally, jus=
t
> > to start the conversation and gather feedback.
>=20
> We briefly discussed this thread at PUCK. I suggested that we investigate=
d
> this
> and I was surprised but didn't see an advantage. Sean said he was "resign=
ed".
> So
> I think we can close this if we all agree on this thread.
>=20
> But one lingering doubt I have is, should we expect the SNP exits to be l=
ike we
> expect? If there is going to be some SNP userspace exit already we can sh=
are,
> changing to MMIO may be worse. And given that it is mostly GPA based
> already
> there is not much left to tweak. But I wonder if we could get some idea f=
rom
> the
> SNP folks what they expect.
>=20
> What do you all think?

[1] says SNP defines two exit reasons in current implementation:

"
1) TDI operation: the host executes on the guest behalf:
- TDI bind/unbind to/from the SNP VM in the PSP;
- TDI start/stop which translates to TDISP interface start/stop.

2) TIO guest request for an encrypted communication channel between
the SNP VM and the PSP, it follows the existing Extended Guest Request
pattern to read device evidence:
- get TDI status;
- validate MMIO ranges (a variant of the PVALIDATE instruction for
  MMIO RMPs);
- configure sDTE (a secure IOMMU descriptor).
"

I'm not sure why the two have to been separated. 1) has exact same match
to TDX as it's all about the tdisp state machine. some of 2) e.g. get TDI s=
tatus
is general too.

Not sure whether any specific trick in 2) prevents it from sharing with TDX
(plus some vendor extended ops)

[1] https://lore.kernel.org/all/20260916115159.1938195-15-aik@amd.com/
