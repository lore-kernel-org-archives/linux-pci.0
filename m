Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796409919;
	b=KXDC9qsN4l3130pBTqJz5+D3h3wdhOvPUXkWELBY8IsJFV1BM9z2xaV945c/OsFFWm+q
	 wNXwF6wkpMWyiQv0n6E+4TDqM3iffmvRIrkQnIb6ruR637U6jC7C0NlT56oeS/hBdcgkD
	 ttRExllFOXIc8Ex3wOJobl0fB+lHTn+ptMkdFDBARbDRr2tolZHY8LFMGf9IrdHkHoitp
	 svLJMI9T2njoTgGMa6fgOBafCQynQI5SeYkRNoVJi8f6y45/2or8ko6Tp6DZl2OjNnTf9
	 xMWYu0s8JK+J8XIyCeiDiuTpCLDCAx9bU+XoLSUDnPSDcI/LhRx1v8Rkt6fvn0ruDIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409919;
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
	bh=zE7L8baF+v7QlVMcHekuGpssCPPzVcU7fBQWmrmXlVg=;
	b=mwkZjiGIE2aUTKtoZ+D+RgtxqlyF5Ga6Mx/VUXptt7tg3WzZfVxDizZjQKDFOsyWvc3s
	 XX3gsc1vTk1NB0//Uoa8BOHb2ylnJOOEO4FrkIKEa7cJG/wbe0xkBo6kWwjYrk5xcqRj0
	 9IndgPZxklQ1BFxCYHbRXhFuYZpUKYDiWsg1ftEmnLi60aDFLb/fQW1KDovu0QG/0FF5t
	 405OmGqgn/yxf5W2lUP+SLLgGBoZB+mAM58RZUpIyUd3wJxYuSYeM/K/N+UX6mdCSQYth
	 ar5QOxvrULcRS36M+ohEgeTeUfKkv8uvISekjkyUJqxxJ2i1WBgCPjVLYDond01g0rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bthquKUQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.61
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010061.outbound.protection.outlook.com [52.101.193.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05FF606A33F;
	Fri,  4 Dec 2026 18:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C05FF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bthquKUQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q0MMnnM91JRDvkzswm0E33+PM+i//QR+8KpY4dOGDn0febswIp1IhbeVYBYa920nP/FSTQPaQvvYIXvsmW/xl708Hs2HN8twaAtwCqvCXHP8XA9pbYBTS3YcN716JTqy0M7eqH14QzAWOkXt8ukyyMbvCrSg4jVyFHuZBLnXa7D9h4WJgVnZ17pNzTo94aJ2lBCPCsWegXRpFh5vVQ71cKxHjFSQ7FRoTtfA3S2PxD6ZflTfAtYg8/bhWMMbFVpN8/Sur5nD2vC4AvlgaXYjwRE99GIJpbUuRXOYWNU0adCEaWuaoJeWtJSU/djminrNiE10xPM9VMsG5z14oRycsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zE7L8baF+v7QlVMcHekuGpssCPPzVcU7fBQWmrmXlVg=;
 b=BcXiSpFky2uAMsfkNdTkZ+5/k9ThABC13/NxeBUoxglMGGkUBKg66IcvpHSYiDrAV5YZ459e9rtq/2Vkav0WyoQ2mzxruRCPXMUtGdbMtieJ3/8W7yo8AJdvO5g6VITZjjMYw/aokYjPc3JwYFnuoR8ZR7KzT6zFnBuV0NQiWyuh0ENKiFoVfim7kHO19gCKl/GUBssBrNrkszdRNAxPcHx5Bv08Co6mbE2z0fSv380a+56PaBRmTP555xcKdKw135kytULTFt7JihPSIk7t5sUOahUYT4ORh669po2McABUFldWc9irdkJiWanfSnAyloE7NgM9dozENOPhlPRaTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zE7L8baF+v7QlVMcHekuGpssCPPzVcU7fBQWmrmXlVg=;
 b=bthquKUQlQV3bwhRq0thrJSzKtclURPuro9FaIH6Y2Y/dSgsfTqnyoYKwVJYps8y+UYiWoRIGeLecJbMSGCrjdpTVevbiVFpbBImt8xxbnCFJMKfCc+wje+ILNVtQN2scVwsOUzwA/JQ/zQWK/wVT+SgaGZthhDlEqG1GL++Ol6HCzMGR0wdCYyd+ZFpRV76JHU6YPSvUc7eCtutj9DDMDnGoChAOy2piQDfkELtFVZQj/0mjRfPxu9QmMKK1lzooqoLdeD4tS3QhwtwiFCAXBe0IrcBtRoFAZDEDL0bxBDW/hm3PnlA7mpH+WZswPoH5BN0JA2/y7SEPzVcoLB2iw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by SJ1PR12MB6172.namprd12.prod.outlook.com
 (2603:10b6:a03:459::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 18:45:12 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 18:45:11 +0000
Date: Fri, 4 Dec 2026 14:45:10 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
Cc: "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	"yilun.xu@linux.intel.com" <yilun.xu@linux.intel.com>,
	"Li, Xiaoyao" <xiaoyao.li@intel.com>,
	"Yao, Jiewen" <jiewen.yao@intel.com>,
	"Reshetova, Elena" <elena.reshetova@intel.com>,
	"kas@kernel.org" <kas@kernel.org>,
	"seanjc@google.com" <seanjc@google.com>,
	"Xu, Yilun" <yilun.xu@intel.com>,
	"pbonzini@redhat.com" <pbonzini@redhat.com>,
	"Tian, Kevin" <kevin.tian@intel.com>,
	"aneesh.kumar@kernel.org" <aneesh.kumar@kernel.org>,
	"Fang, Peter" <peter.fang@intel.com>,
	"Duan, Zhenzhong" <zhenzhong.duan@intel.com>,
	"Gao, Chao" <chao.gao@intel.com>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"aik@amd.com" <aik@amd.com>, "x86@kernel.org" <x86@kernel.org>
Subject: Re: [RFC] CoCo: Use MMIO-based protocols (instead of vmcalls) for
 guest-host talk
Message-ID: <20261204184510.GG1691862@nvidia.com>
References: <axJscptf4J1BxIF7@yilunxu-OptiPlex-7050>
 <ac8a2fc285baeff816d2bd72aa4eeb84e6103a54.camel@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ac8a2fc285baeff816d2bd72aa4eeb84e6103a54.camel@intel.com>
X-ClientProxiedBy: BL1PR13CA0264.namprd13.prod.outlook.com
 (2603:10b6:208:2ba::29) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|SJ1PR12MB6172:EE_
X-MS-Office365-Filtering-Correlation-Id: b37dc166-d154-4ee3-2417-08df5236ba59
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|10067099003|56012099006|261022075727099003|261021121427099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003|18002099003|22082099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	uijpXRn2cYzfN9JJ1O8+XixV9A1TCiNh5o87HGi5W1uWrE0qjGeq/KdqLzvUftWNk5letJ2IOslSATPM1CdkopEAhGOMm/CsB/cyaacWz8oo960NwcxZ4PaKsScsKqRS+SHIj8ot3tMSRTLPV+XwdQ/Vl8yb0CgO+2F6FMPxMaJdz+6TALxpfVpB7SIOHTjdVexmLX7KtDlzl1vCvunCHEGKswOpzvEeqaOKvzdeIFV+gTmtErSsAQGB2ZCqnE13dczmMR8KO+RXpRn7yLlAAyWI/J8UTEWZ7f8rj49qt+RS+P6bR8gdqgd/rDx3aLO+dOMI3fnBXRBRd0zHJBWWiRIyNqEl3xTIWrSqqgbkFC5NS89aDy8QpriD3/gCEWR1PZs6r7KR4lduWVWkFBjZOnVzLB6C9BgQQaLnr4S6cyEdWiqkS1bf1gnMzCAsg9L5epbxWXfF7aj5LjqICPQuE85XC1mKAgXbD4UCo9ZTfc1EM8XrqgyZ0F/TVxPdwGtCHEOvLz6SerVIi3y9aFwjQepI/O9V+hT21VNz905aDCo8nQvAXS8vtBFGR0e05JAR14TkOG6y0gy1VH044eLrlEkjNlIvdhBBq9Tu0q+KhUb5bNYW1hkwVUc/LDs+gJLXF55hONTYemoFjy0OmIJKG/ktu8+sMIgv5OLPqDlhCq0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xS3ELRIqgRborCERy1gJa5revcPI7MOG9TFyqqy1ZHyyBNr/yj+8lOcnp9oM?=
 =?us-ascii?Q?05E5DE2xXvtxnNKalF3vbQkTWtoPtq3wfNetG1CWrJywM/Un8adAP0gKwzy3?=
 =?us-ascii?Q?It+OHZtgH8FKXt9Cv4iWrmBNEUR32U1gwXuhhwpMm4kFpPjq+1iNLNTAsUqh?=
 =?us-ascii?Q?2Vqc9m6d6BufCGjPCoDkuCw+jx6aZn5U6WrN3lK0f/W7SA/N72s7OaZgJCTr?=
 =?us-ascii?Q?3PIMwe4pw9EIW6TCehI+G2opevXuBud+E11BHZtqX+lphJAnqZ0T0mqvB0gk?=
 =?us-ascii?Q?frsoRbAnvPyZMEYj9dmum+iweXHquu/DZidkdj1tuR+b3B44owghQSO+7+Qi?=
 =?us-ascii?Q?Vz0sO/cHR+QIxUePTIM7U7ZFsHF3zP0tecpbLy5cUMU1a8jk09mA8JaO7MmC?=
 =?us-ascii?Q?Ol++KjJjGNUM+xDfuTxiciIL306GaSGrZ3QZIBMVC/jqSEBbol8wT/IljrAK?=
 =?us-ascii?Q?SlvVzgqQX1G3iOIBEnJGF5P67kliPekVBgIcJmXS0xPd0M4NfDor+ZZgL6Tl?=
 =?us-ascii?Q?sBsTdyd4TrpgpaLpPaFF4VwMwohqSBcX/ZJSRRQgbg2Ev3Ft3yHJEcIDceoe?=
 =?us-ascii?Q?2wmed1iFNGz+GoUDfK6Wdx0edaZkNQNnivLviUpT394qTZAQcojB+7sMT0B6?=
 =?us-ascii?Q?h11IEXj+AnFaCUizxgQc9ZvNZlpDt5vzEUp1+4yKjYSk6yhup2fbncE/Q+zz?=
 =?us-ascii?Q?jJ5Zz8VAbcjMVE8V6AjHgNYDw11QmFbwtPLnb7f4JAX5O/yswMAhu3BQS6dL?=
 =?us-ascii?Q?/KaQVMsjBvy0TdbSixNc2XwKQHSNB90Izv3SxIM1cQ1avV1UXn6MYXQJweTz?=
 =?us-ascii?Q?XtucLDMIYoIdBPclL75il2XBMhfrXLBwVX90hP64qN81t2N2z8VwXP6eImgt?=
 =?us-ascii?Q?3CtW0yl90ekwpx5bycmTzJ0qwedKFo8skC9igNX07X5rxtLvY638U47XPh5A?=
 =?us-ascii?Q?HTCqPTJhoRYugr7PcZ8Lwb7IR4hgW5osU999faHcVt9PGn3Bhp60yZB5duZo?=
 =?us-ascii?Q?z/C4vIpNjuWpuGRPn67JAetKO/Zj8XBVaGRt7C6baQaeYYf1OxOoxhvH0dX2?=
 =?us-ascii?Q?AL85UdVO6eOitRc3yZK8MaanO2zVfJAg+EZ+NNxbjBfW+T3p1Btgcur2XrvO?=
 =?us-ascii?Q?vjFuZZTK0/omfWUl8vXb23Gx1DEXpGTYmrKOJJu6jer2Zn/95EudX6bg0Rzk?=
 =?us-ascii?Q?LFwouCtrSdHJGX0CoNYQyu8PymDyTmO1bodWmoIGIZ4+JyYI5fG8hAq8Bwxb?=
 =?us-ascii?Q?JI6qQPf4pyGwHQUMCVJ3w45aIPddV7YtHZvG9sv6Ma2PPg+KmIwvf+rtrPdD?=
 =?us-ascii?Q?QFLzSjsYBgQTolW8+BA230lOM9eQLIElIjJbku3y/y/1obH9RS3IfgSTrIWx?=
 =?us-ascii?Q?lSFQayVO+WoxhRPwz6hbiHj8ld/dog/WB4vCv+w3JiCXEbpIXg5SfIQqvxh4?=
 =?us-ascii?Q?WnUWCPi5lg5gmvB8W5qqzpPkc2Kr2r7GiYVZj8ETx01j61mLkAG6OxOqAmEw?=
 =?us-ascii?Q?5maFN2cTp1fLclcX6pgSUQ9Cpz1mMIgU9HLplyLt5uBbV5TBdixsRHEb74wB?=
 =?us-ascii?Q?IyFfBf/lfS0jNwXRMrqgfMNNFN4vCiszJNYXHRvqC8OxwuDvYY2IYmARErdw?=
 =?us-ascii?Q?dB6laIc+VdXq9BFRkXZoJYLX+MgJtXAUZpHvNk7/sFcfYt9j6PFEgqxUadLY?=
 =?us-ascii?Q?eEwirsM7qGTgwBVUQ9+WG2OUe7/M7gbVqXpgFvAwcp1mfNDZ?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b37dc166-d154-4ee3-2417-08df5236ba59
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:45:11.9011
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vJlEKkVCVqXY2vOkKSa+gu3MMuIQeKdTkeUYU4xaYAhSTQjsovY389dQyxJohWzE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6172

On Fri, Dec 04, 2026 at 06:10:37PM +0000, Edgecombe, Rick P wrote:

> We expect these will need to be passed to userspace too? So at least on the SNP
> side, these will either need to go out with one big KVM exit type, or morphed
> into 7-8 individual exits. Since the specific TDISP operation is embedded in the
> data in the shared memory, it probably ends up looking like one big
> exit.

Yeah, all the GHCI mechanisms related to tdisp should go out to
userspace, the VMM has to relay them back into the kernel on a
different uAPI that is tied to the vdevice.

KVM doesn't have enough information to forward these on its own and we
don't want to teach kvm about the vfio devices, or how the VMM has
layed out the vPCI bus and so on.

I feel like everyone has already set their guest side specifications,
so it is unlikely at this point we can just say we don't support those
in a Linux hypervisor. So a new method is just going to be added along
side the old ones without making things in aggregate simpler.

The time for standards was ages ago when all could have got together
and made a Guest/VMM message channel with some standard messages on it
for every implementation. That would have been tremendously helpful to
the industry and greatly sped up upstreaming all of this.

Oh well.

Jason
