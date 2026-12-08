Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796690829;
	b=cjviY+eahvE3cO7uJCXk/y+4TeR1ahZc+aADEP4H56hE9CjrxeOR3wEufVEjSscXPePC
	 KImmmDqaxU07aRDPSDwNb1YjGnMRxPsDKxhXCzhoMsYpeOgcPHjoSkcqVmestDtm7fQ94
	 lDGIkNd3TlmwgavqqpTU+dw23o4/89yo4u/y/COK73aZW+tXFGxc0Y067vadBfz8KCMhT
	 apaffq3da7TCP2VO6HLsHqIJh3su9vvNbXM1S3TZ4HZ0drhve9mZG+wyMqSZwa8ODAyXo
	 rO9ChuY0cdgtxlbyq8DYoguZJm/oO9UsawAxlrLc5ap6HUoYEA5djKRjhR44tO+zpLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690829;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=LIRK02oMPgGwp2BJE5cXXziJwHSCjY8VnpWYml7eFwo=;
	b=EqM4BEjE90rBAaUXh8W+ht8DdD+cYFc+k4EMDFbWZES3fVNb5cSD9wbCiyfivLeDGDTO
	 fglPDqtcif/PBD9toZLkhv7huuH+gmSMGGiZ2J82ijKYqR6qDJOAPO9ytTqMzyeRMW30z
	 0+CVLd1IM4LHkSZHHYIbblHyiwK1jLhBw0UzkPLmrdU23oCL0fN8AmnnFjGU9X++intpr
	 AWk+G6P6H0ehp6n2OiSUpNUxljbm7llgwbHM/mlrGNU6bJLHovZWDJXI0XmB8N/kZ68qu
	 NGjPauzFT5Iyb+Kt/0uZk38YasDpSjqPTq/zpzJTVWvZssbCW68y9STUCQkJFHv6cyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JtnYXiSg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.16
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010016.outbound.protection.outlook.com [52.101.56.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B35EA606A339;
	Tue,  8 Dec 2026 00:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B35EA606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JtnYXiSg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TxUiowpbzJJkNpRoE+V079gWK5WLa9RURIObp1XMGJX7kdPzWhjh5yxWDEKmIolYyaoRz8iP4q/5KTE2/GUq5AqRoySGij3DzqZIs8J/0dqBC6CMZfxfr7t7N0veF9WnG2fjqjoJzdXX2HnU+Aswffllr7VWoO4f226/byfM5wkKRBmZPvmOJjiAuzlwIDvDYtlKM/6hh462H8Y3Bko7CJPYdSo+GWEyd3yfWfVJ31XkKPy/SF2LUG9HXPcCjGKwyTN7GY1l1KVl0zIk7lzi01LSc6VqerIofqGIl0Qh0Ynn1wFnGOr2h4Sp90bkOeZswBINoBKQgwMulmtr8mkFIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LIRK02oMPgGwp2BJE5cXXziJwHSCjY8VnpWYml7eFwo=;
 b=Gk5MQkyD9kPBRbXZAP8kG7GNmpxcnu2l3C3rW7xBLX2umPR4Ve4Icjsn2QHGNLMmjDKbCokqc3bbJpcc9MIEFVC8mNtK9u3FiZN5lwY+lp+k/GRw9x6PyqNfAquyeeoQ6RSDUCLEuQxUOfxD72KmsrgOYaQSMgGxiiElT2rIHIzLBryOjw2nd0ZQ3Fmjiv8EJ4onsob+mTNsxIBL2WTpn+F4gO4Bo1Ebe1yXEFndaM8RVcyW6NOqC5/Z3NtGCR12/p3UDfskslTBHDt2nccCEJP7xOB6O8L0EX50YMLFCqMpw7TC7OzPLRLTuewNtjzy19gotE2knyboBGyzYKPAjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LIRK02oMPgGwp2BJE5cXXziJwHSCjY8VnpWYml7eFwo=;
 b=JtnYXiSgmUR77I/HRdc5vyiY6SnVbeJcq0ENUAING7YTbyC2dZG3dfK8UOQrFH9nbSAVVSBVNQaZk00LFzl2/idOW0QZwKD6o/KXxs90uc69WfPOBsxNUJtDMGUm1gQoR4zpr+H3ey95YE2mppsgj50I5sKOX6Zi3tc5tgHdtRKv5rU+6BjZjfkIoOa6aDwWZz73LluejQVjhFa8uuouRFnNHoprkA1i+4LK2CGWmlvRODoKNrRg5L6mXw7NUJxP4eaWJ51wAL4hxK/g6QFQy3fhwt6s0aGJWkBAUJUum08IhvWl5kzccarNdMM14yzuizWrvz7YKryA3bl1W4yWbg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by CH3PR12MB8512.namprd12.prod.outlook.com
 (2603:10b6:610:158::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 00:47:01 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 00:47:01 +0000
Date: Mon, 7 Dec 2026 20:47:00 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: Xu Yilun <yilun.xu@linux.intel.com>, kvm@vger.kernel.org,
	linux-coco@lists.linux.dev, yilun.xu@intel.com, seanjc@google.com,
	pbonzini@redhat.com, kevin.tian@intel.com,
	rick.p.edgecombe@intel.com, linux-pci@vger.kernel.org,
	kas@kernel.org, aneesh.kumar@kernel.org, x86@kernel.org,
	zhenzhong.duan@intel.com, peter.fang@intel.com, chao.gao@intel.com,
	xiaoyao.li@intel.com, jiewen.yao@intel.com,
	elena.reshetova@intel.com
Subject: Re: [RFC] CoCo: Use MMIO-based protocols (instead of vmcalls) for
 guest-host talk
Message-ID: <20261208004700.GA139675@nvidia.com>
References: <axJscptf4J1BxIF7@yilunxu-OptiPlex-7050>
 <9d8ad324-7119-4f11-8199-b6cc99650432@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9d8ad324-7119-4f11-8199-b6cc99650432@amd.com>
X-ClientProxiedBy: YT4PR01CA0458.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:d6::11) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|CH3PR12MB8512:EE_
X-MS-Office365-Filtering-Correlation-Id: d7513fb7-0ce6-424f-02bd-08df54c4c597
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|7416014|376014|1800799024|18002099003|22082099003|10067099003|56012099006|261026121527099003|261022075727099003|261021121427099003|261021135927099003|261102123227099003|4143699003|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info:
	sM2cupAlngDaudjUqH6koGJNtcjXWE1qqD+ivKmzZbs97Yg6CqbU3H7/hv1y/opCnmGhNSLx1ZOfI8uo8Fq6pqkPuNaEl5oZrZhtpQrY0MI2wu3oVMAnNLrvZg0fItztu94Mo74JfxupoLANoXA1H2rGwFYTUjjD8VO606uzroI5kAN1QvyiiCTuUWQPkKexeyFoQOKdoi7PzlcQ2GSS8td+P3unbgMp1zprlZJLmT6bOcXNRA4oPGCZKJQdXtQK79q5CinNF0O3MaXqYFO4r5YUq4YLc1HTNYrFNNquHfx3IhwI28QF1xjBxQciTK9y+s+V9rLkFA/Sx2O2ARoUkKOlra7dYX1NyVnxJ5UQKDWgSFPYl7b95WQcnn+vQ4u+Yf/u/fffcnUlELrNMm8OEbim89puYiEoPKnyZeJQBTbtElyfWoSyX/fl+m3yKIXxMvzbvrDvGqir3UGkQ34Ytp6zcTW0+yJsGSsFTfUrx2QCNkGOfQS3pcPaWH6YZxfI+vNCHrMyUGIIXmsXUQJ7YaUZKnWrxbft3nJhS2t29mHC9/3nfFCzhfNAwYMN3HSxeZEPlQpLNOWKx/gWOyJ1hGw8L4BZaTPV6K/GdWhiET/Zq9i3yNFZtkmtWZOJBzQKnUvD3FX2rTOxnSh4/CBeXX4mTFZqLq/JMaRBP7ngSaU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261022075727099003)(261021121427099003)(261021135927099003)(261102123227099003)(4143699003)(11063799006)(5023799004)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?697iMWfwgHL0rZZw03lSa78pTxlRF3vxfMGJ1rw6pXT2fXlHrT+FvwiNSd/p?=
 =?us-ascii?Q?3FjGi6jgEi3GpFwrFByXr+GuT4WFg4+Rn2Gw+Sfp03PxYbIjIc70DhbLIFXz?=
 =?us-ascii?Q?VeyR0TlaNJWPH4Im7xXaMYeuElsr+LWLCBaP/CReMb9sIS5OJj7wquN3XorA?=
 =?us-ascii?Q?n2VV4a5Xl/mFV+IDv+nPMeT/ix+GsjxNA/gaw+v3fx9J6JYr0TsxtUKxd2Qn?=
 =?us-ascii?Q?aquauTgPTT0B/Am/CITU8Lbp18YZmtyTSA0Q0Eef2zPasON5P2bZPXUKspbE?=
 =?us-ascii?Q?I94Z3zAndMRiUaQPZ1r2Trbl9osSPYP4OP511vB0bQP5OwCDZ2OC+ELhtQBg?=
 =?us-ascii?Q?6Xzoi5ps4eP+Rr7Q9QbaTrKQaUf62LWF5+Ms8pO3oImbyG80fivOCQQB70Zp?=
 =?us-ascii?Q?Lj5Iu8NWZYZ3JKJiJE72MpJ529zSxJedWCfr8XKEIs/HFT/2qO06IJjTwAei?=
 =?us-ascii?Q?Lu95/AM+23tZfl/wVQKtEk0rW6NM812suRkiy4b12uxAD9Ak+6Fn3EbKRZUM?=
 =?us-ascii?Q?lY9tBAywVhzk3tzg/4tpwspcbEZn7inhWuTVP5e7EpIeQGtgqBBo3Di5LfJ9?=
 =?us-ascii?Q?JSJzC1oQk6+00aS7mTSnHMmNYY+atMBcI48F/G7hnvnq7b8wcSz/Iujvr9/H?=
 =?us-ascii?Q?E9c6bgIe8V0fgRGqTdhkLsxdzO7Yz+NPQplTmr957aNZvL+55sjeAQI5LcJz?=
 =?us-ascii?Q?m0F9Qiwq3OGoVUdtGudBb7Kxmfyr+SRgDeyV3IH6Gm64Eq0QQLAGjDIh90Wh?=
 =?us-ascii?Q?YXqyhrXFRCckNqUGoReRHw+E/7d6uH44MD717dxXHKu/jVp6SlXsvZ/ucTgJ?=
 =?us-ascii?Q?lz1J/RFDd1u2HJa+TkK5Yeo/3v6TAKGQNZrypY0H3IJs7VHCYLJ7m+uIGm0I?=
 =?us-ascii?Q?bz58x79oLzxOfoJAMv/8rr86KPmfMKSTqBVWQKlCxBFuxVPf5aNG0ZwqZwXd?=
 =?us-ascii?Q?xl4k7gomydIKIIrjy6/w0Kz7BEvNcDo2RCT0JiGFPmElTn8HbXMIoQ3UD9ed?=
 =?us-ascii?Q?KVLbYYpGkQHqH4NYND0Xc8EQK3RtpsIhJQwBBOlSMM3fg41tqbDR5u7QlZNO?=
 =?us-ascii?Q?ArHBcaYvXrqRvrR/fLqg4vz9D8vPEAVKYo8yX7V8i1dy+dWyVg1g0J33v9Ge?=
 =?us-ascii?Q?Sc+BWLIjO0TxOb4qxEr5CM4BkthKN0mXC0oHFE+KAoeX9kMCDnLyt/H7KZDS?=
 =?us-ascii?Q?TH2/iDm9wmThqQExPG+zEedg9awFPtOufZeTl2RKjlBc7Es2hP1z1JVnKDTD?=
 =?us-ascii?Q?wrpI/XjbCfXLOiwtwtQHg0fkS2poDS8BEZc8mYHiGIHvVeeeS9IvvjV3wb+d?=
 =?us-ascii?Q?jHZ+SGcMOBKLeW1TQx4RJVI2NPFZzXnZE1U0PrEy+wjkjByPykIWxO9NHfsW?=
 =?us-ascii?Q?CL41NfwjL7O8ubxgHkaqWWdtEVYthdJBFru5QRMUI/dw7b4S3nqPAvr83J5h?=
 =?us-ascii?Q?2B2zw5zLYArIDNfJfkl9scVTo0zi25YYO0K4bQ4KM+lfOiydGhDM2yVmDNzt?=
 =?us-ascii?Q?4MqgYQszKfMpv9NpoI5ksumu8oUgbu5eMrqdOV31upejMbAgQv72wc3i/x4y?=
 =?us-ascii?Q?oYsCXGkEaBggq67Ol4xa5p4IPAZf8psKfE8bTnr8wloDH9hZRwzMONTaST2h?=
 =?us-ascii?Q?qYlhmKNO2wNl+RrHIO5NgSXi9RHeHFFKNHgfr+iRkcBOklxsB9i1XNgbDqm7?=
 =?us-ascii?Q?9nC6xYtAlLuHjK8SrDMv0yvuSTBhtT3/7sfcl1ZbmGthyBAl?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d7513fb7-0ce6-424f-02bd-08df54c4c597
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 00:47:01.6166
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xE7D5TivVmnErmC6bTKqVmYHmBflwoWadNo9AZhCrvs2cNONM2z6Y1Pbs1XBhd7A
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8512

On Tue, Dec 08, 2026 at 11:34:27AM +1100, Alexey Kardashevskiy wrote:

> > - Option 2:
> > 
> >   - Narrow the scope to Trusted-I/O. A virtual PCIe capability (a DVSEC) for
> >     TDISP capable devices which forwards the TDISP state transition/attestation
> >     request to the userspace VMM/firmware, so the scope of carried requests are
> >     naturally affined to the device
> >   - One PCI config register receives a shared communication page (GPA).
> >   - Another config register for the doorbell.
> >    -  Concerns:
> >        - No support to other features like TSM report. Keep on using vmcall or
> >       make a dedicated MMIO device for it?
> 
> This will need to be standardized in the PCIe spec to not clash with
> upcoming capabilities though. May be QEMU could simulate some DOE
> objects...

Having qemu insert things into the config space is difficult. We have
this issue with PASID and it was never really solved satisfactorily.

I don't recommend doing something like this.

Jason
