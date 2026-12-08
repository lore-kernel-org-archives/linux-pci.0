Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796713616;
	b=llpM7k5KUORpe/j8trf8cEgRSgeIs7+A3KcsINcfsgOkZ++yy9wZkFK3yzMyfXHX4MWI
	 XYckygW0MsdScjxJlZMxhJOVHNvmvObMNQu4WIVgXSCJuOSmk5+UU2I0ytXPEyGmKXL2M
	 zQqhr6hI60JdCtBXyDKhFIbtuNnAKHnmNMYUB5HCA+Sn57Y9PJotC2j+NTZnZ/RHlWoT1
	 9Z5/5cArfIlHhwesiHVoj5oykrRDfdWqHGM4ga8CEwzfxXpKy2ClnTQi1vZeg3GTA8Z7p
	 GlVFG+aeKUHGmTubdnDJkm/NEesEq7ELc5u7jxnZVm5a8nfK2dWA4+h4bQJjdP1KfxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713616;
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
	bh=CUSnCv6lXaEcK6IFvDjaVj5LsVO7EJQEVDGlKgjuK5M=;
	b=cir0Znjl6rXVmaCZ/Fww/gGNDfE4eM5qfhlOqKalf62Vx3bzCi8Or6Iilg4x3ZK0Vobs
	 4d7tWvZxkw8IeYN7qbs1aM7KckS8/uvYgZvAyOkE12AUJQijSe4Rlcj1y4PI3J44PCdQS
	 l8Fo0XQya1H1m/Q9WuTil5W3C+T8zI6l09NNBXcOdzJc4XxE6jd6VNGIPd86FVl6o+n4K
	 Y32z3FmoHfaL/+PLf/I3bfKHmQhe1+HArio7v2gjqaZVftyvQHysN/49k1d8fE6vuZl8G
	 iDESH/sIr98g94SAw9zOJzuHU1IitUdW1fKKNZK7HaLNQCWCDPE2VEOGwVXbV/fUdWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="hP+ni/nL";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.66
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012066.outbound.protection.outlook.com [52.101.48.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD96606A31D;
	Tue,  8 Dec 2026 07:06:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD96606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hP+ni/nL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M2Tx97pKe1wc80DENF65+Df4kp4qY3ipiQ2NWBL94hSyo0o7qf0s33ingIzB/rtjK+kMM6hUdCaZyVYmKfvdNR/simUHOQMmo6vBU/lQ5u+hNYZqkd+HZaYZwhhwVA05A65xTr9Rcaq+sy5qGU9FS2cit9I7SUPU5XsprmiEspEy8jERYsNr/oo30/JBs1dcYyjcSSS63HBUpTX/F5IKjhKUrVsTH3h+lo3Vs+V8VqyHvcZw1mSgVAWQIZ95sDI7vzPnAJHCsKU63kFCp3FUG5tjdGihQ2+L2I4VXZdCamrwQ7+inEFjT0RSzs4gG7lh/TeoWQvU1eY3ToX/DCX8jQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CUSnCv6lXaEcK6IFvDjaVj5LsVO7EJQEVDGlKgjuK5M=;
 b=m/fnizPlZawBDfck4fMxuXIuLyRxsohkQp3YJivhT1EQ+syZ3IjPR8LftfPQ40I+OHQjdOHsPuk523Qx8s5ZYOi+xjjN7HKVd7nHbf0ghUlpHxoIYMl3Nu6Cc4JnOm9eNxvpwJ3EH+q9GACE8+Kvb67orWvPyTXgwvzx49JP3HiPq7wQgK1QODUjevGIMkIzmBcvcsVL3J9OyMAkhbYT3cyqnui8lA0+NlnYqexpwC/X4QozM1JwmKwuqpL98wOq9L7RxmOoeOTI1dOzT/gorQsefrNgZREfbVJYY1KqGkMhYjRyBRqIsFYD6QCncu5+Nm1rl8KXrzK6Qkelzaoaaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CUSnCv6lXaEcK6IFvDjaVj5LsVO7EJQEVDGlKgjuK5M=;
 b=hP+ni/nL8MDyvn2BwxY7ujo9DSfbDX0bHEncsRdvr9nxjGxyDabu0R2pWoY5kSsT5KaA/wk84yy5ESAq6hNtmDeCbFBQnmEYJiwFiiOlw9YSRSHrddhhdNaMq5wIkFYvMuOdhiePEOAIKlngXaZFGwetq8IAq4xmq/klO28RBEo2Ghaj0WjFUljqCodCCMrNh4i6tKs26Dm2lOqoLeJEqGvk5qk/39MIem1EL2YoZeFBO2saO1FkbTmCng7fgZt5uqnJeB8gwGoMRtcZqhXcHWZh2MEjiOGhj5FDFOEbPWd7iyjpmOe8p0c0ie0US4zqQTH+pqh6HTjti/kXNBfkNQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by LV0PR12MB659346.namprd12.prod.outlook.com
 (2603:10b6:408:608::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 8 Dec
 2026 07:06:52 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 07:06:52 +0000
Date: Tue, 8 Dec 2026 15:06:46 +0800
From: Richard Cheng <icheng@nvidia.com>
To: Srirangan Madhavan <smadhavan@nvidia.com>
Cc: Alison Schofield <alison.schofield@intel.com>, 
	Bjorn Helgaas <bhelgaas@google.com>, Dave Jiang <dave.jiang@intel.com>, 
	Davidlohr Bueso <dave@stgolabs.net>, Ira Weiny <iweiny@kernel.org>, 
	Jonathan Cameron <jic23@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, 
	linux-cxl@vger.kernel.org, linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Li Ming <ming.li@zohomail.com>, Joshua Machauer <machaujo@amazon.de>, 
	Alex Williamson <alex.williamson@redhat.com>, vsethi@nvidia.com, alwilliamson@nvidia.com, 
	Sai Yashwanth Reddy Kancherla <skancherla@nvidia.com>, Vishal Aslot <vaslot@nvidia.com>, 
	Manish Honap <mhonap@nvidia.com>, Jiandi An <jan@nvidia.com>, linux-tegra@vger.kernel.org, 
	Alejandro Lucero Palau <alejandro.lucero-palau@amd.com>
Subject: Re: [PATCH v18 15/19] PCI/CXL: Restore CXL state after PCI reset
Message-ID: <axenUC9iR1MYFemh@MWDK4CY14F>
References: <20261205041453.3946529-1-smadhavan@nvidia.com>
 <20261205041453.3946529-16-smadhavan@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205041453.3946529-16-smadhavan@nvidia.com>
X-ClientProxiedBy: TP0P295CA0009.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:2::19) To LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22)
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
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|LV0PR12MB659346:EE_
X-MS-Office365-Filtering-Correlation-Id: 658a8efe-ceac-4b69-24f9-08df54f9d590
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|1800799024|23010399003|4143699003|11063799006|5023799004|6133799003|18002099003|261009223027099003|3023799007|13003099007|261021121427099003|56012099006|261026140227099003|261102130727099003|261028144727099003|261022105027099003|261102123227099003|261022075727099003|261022113327099003|10067099003|261026121527099003|261021123027099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	y0vNWhV6r/SaG70C884Zk8bYuPt3RzD0G+L9AuEk+1Ybww1c+rkBQLW4ygx52RHaC7Bd8K3PfXaXSmG+nJEyIWEL7vHVG8nkgED8NkkA2d7iN33dcXNbLetxudnDpM+WK9/Xtu6hdaECPzYfaa+0kDw2T4nEA2jpxPPf8d+S2ig7xLbKuE6AT00TwtRllMPa28XKl5Jp0BTtFwJZ/DNL4rHhrYJnTVs5Qir+uHOIKykHRFLlzNQCt/2FOCYwhjFiO7tYjZO0aMPsdoy67JTmZT66rNDGP8AlicUgMsiXqSb2NBwC0bCUCN725CdJWIifdp2VCjd+hXQ/rLnWQ92kbZhkxRCuKLfwIBqbT1szzi/N6W5p34glAMIznloa9M867ptm6pq6LWRQrO/5JLdJjOF9Bkonhzdql1+GejjZwZNpSIvOGcTAI+8AWLm+ZUHQgfFHSEJSgeo6TwzwNxNv2LOExMvotL7TeLcl3aOdOScxmxoPcXt/oM6xw9f0jA7rKXLA7aeEZxoCep1x0LjM1F7Z4g1XPd4NV9NCjTTSD/OfwuWINhZYU5Uzuvs1rg/5FImZ35rByGh3dU9sSXVCVHiCWFfw90vfoY+t1nc1lOHKk0eE8YVer88l3lH+snP0zfEVTRKh55Cqp8NnBzY3i+Zcbz25evO7viXt6MT4bI4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(1800799024)(23010399003)(4143699003)(11063799006)(5023799004)(6133799003)(18002099003)(261009223027099003)(3023799007)(13003099007)(261021121427099003)(56012099006)(261026140227099003)(261102130727099003)(261028144727099003)(261022105027099003)(261102123227099003)(261022075727099003)(261022113327099003)(10067099003)(261026121527099003)(261021123027099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hRj+6HBEVeL4UpKC6aHTP8fg/RGQftbjuJTS8kKSdFcj3E1LJflsu84fzpfN?=
 =?us-ascii?Q?zbvy6U3upaxIQbQJr3+SsULznIERpBkGSu4Axwj0C0hehM6o7H4OGb5cmVrz?=
 =?us-ascii?Q?2i1H30JkbJ3kfOZvpR5eFmzxGb4uRufDMSfrIYFIZFyy6RikfL+MGXIdG7q2?=
 =?us-ascii?Q?qfK5RO6CqKLJnrn1ty0ciyQAXh/y3mQgMXHJAI4XX3GHC5lJ4/Q/bJTkCsg1?=
 =?us-ascii?Q?5u9iQ6wCyJIhglMsAJTmcJBdeH0abrInlA8A55PTgC3JnMdjnDXuu/WXYyob?=
 =?us-ascii?Q?0N6fpy1WCxjGssBtAgqPiEgPrJ5lVRw7orDf7fR3RTRYB9KMzSBPKQRQyy5I?=
 =?us-ascii?Q?KiPYbNC022oR2g5I39VUi284sGgS+hhUaukzm3DgAUlnfJGxhrCsXLu54GJ5?=
 =?us-ascii?Q?VTfkfr1mnq6zS6PhvrZgxMtrI/qwTMT6sek54Mkjev+crswV3vyiXUSJolJ8?=
 =?us-ascii?Q?AI0ymDF7U1SCtz47+q3nCr4VShXwHItrZkBpZZWLzYa8b/0pBKUFCLwKox+T?=
 =?us-ascii?Q?AnjNR0eEzcpTkg13z4NM3WkvIV+mbUXRX3QOnUmihYOF6xM9hZPk6B6Bv38r?=
 =?us-ascii?Q?Kb2gCR6hL3EvrObtAl4VYTuDsFmtTaB0qiLTgUs+saCPlB24CDMD1ZvMjber?=
 =?us-ascii?Q?Tc3AV9DEHLDoyyvlZOkZZQbWxEjb/DQyx7tL0d6ql0zcNWqLqrc4ig1kDjAv?=
 =?us-ascii?Q?OGN0LZKxsMvq4UOxW9LSKDSHfpVKE8BuBjOeqi8Tj8VYE2wO6nfuQyI7FqzE?=
 =?us-ascii?Q?j1beO3muonCuDP4zz7BPJuoKXrFbsYzjQtjfJbzS9gDsjQfjggOGzQy956+y?=
 =?us-ascii?Q?wsteIRMiIqfHVuaH3BjTC4kOtbGHuWR8j0cjafQFG1n2pxxrlf9DUFL4D+7s?=
 =?us-ascii?Q?MIPqff+e8XIb6Ek2w2SRgOrZttEQW0gs6fpJfEX64hfZdQNF01lzDdhEKqq1?=
 =?us-ascii?Q?l703TWZrvBeUIHgsQEbzyq62C9Ty4G3HD0S7O6SpohXHNjFR3KSqJqB+XHza?=
 =?us-ascii?Q?68IkyqojhQCYfgwfhAEvyiYmvecGkGWhoq2IZwVrh7I/dQFmkO/3EcgWjc6B?=
 =?us-ascii?Q?YM9JO+w3eNw324Y9VMwCB3TVsE4dKbCbNHH6yyYVKCa0HlkvC1X+oWJnrFsS?=
 =?us-ascii?Q?tYWn7T6O0PeSLA1pfDfnXlI74nz60JeslFoe+5oTzWZkXFkrv4HDMEXB+k/t?=
 =?us-ascii?Q?6jgu11d8Qzk+h3olTbaebndyVpsdDJknrFFcwQcv1AZZ8K/QN87WAT1jszel?=
 =?us-ascii?Q?yRibTJL0MpmHOft12oOMlQY0SNMrBq6O4DgCmsOgydG/5kSwQHT2OWPYzKPk?=
 =?us-ascii?Q?i2iFNepxQkkJuGXmGSVlPcgizdUY/LeqYkOnQHBETIaW6tdJaZYXBeM0Ip4g?=
 =?us-ascii?Q?48ljjaGw4oqRK0nKntEhl+ylu5NYcwZ6bfdKv3xmuTMnhMQo5ZymVhdrXlWs?=
 =?us-ascii?Q?haO+nkXrsADe0O9TYUwQxMNA4Z+HGuwjoIiB5Hzxx5cA4fkoSyPZmmDOO+MM?=
 =?us-ascii?Q?nlhCOaKtgD74qzYnd/OsIPFG1wc4R85k0czteJS1NR3HFgWgxZjBz8KY/rzq?=
 =?us-ascii?Q?diOYvygjikuK0wJUPpG6VsgoQErYZjizfgWNhGenr9q2BoOfn9M6jIdCnEvB?=
 =?us-ascii?Q?yveLcONoNnlMCYMMCByj6OM0mVl8IN27CkU9D23c2uB6eoOkoMyBU3QUD53G?=
 =?us-ascii?Q?nGS7/0ft390gWgwAXej2oujcgGoi4V4CF052BeIg7jYl7dfFyuwZtfw/PXAe?=
 =?us-ascii?Q?P1VJWpR3hA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 658a8efe-ceac-4b69-24f9-08df54f9d590
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 07:06:51.9340
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4gvTtHVYWXdDEiTIk9BTqKxdZN0C5whPG4jMgOxGdm7u4VNNTC08wI3fOTPPn0BaWOurIsh3PYxLKZ7ylPQUVg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB659346

On Sat, Dec 05, 2026 at 04:14:49AM +0800, Srirangan Madhavan wrote:
> Restore the PCI configuration needed for HDM access, followed by cached
> HDM decoder and CXL Device DVSEC state. Set Lock On Commit before
> recommitting a cleared locked decoder; leave surviving locked state
> unchanged.
> 
> Stop at the first restoration failure and preserve a disabled PCI command
> snapshot. Keep IOMMU exclusion active through restoration and post-reset
> cache invalidation.
> 
> Program the decoders from built-in CXL code that takes only a mapped
> register block, and keep PCI state handling in drivers/pci/cxl.c.
> 
> The restore helper structure and diagnostics follow Dave Jiang's
> reference implementation on his cxl-type2-reset branch.
>

Hi Srirangan,

Can you put the reference link here ?
 
> Signed-off-by: Srirangan Madhavan <smadhavan@nvidia.com>
> 
> ---
> Changes in v18:
> - Restore the state in a short region-lock window of its own,
>   cxl_reset_hdm_restore(), now that the lock is no longer held across
>   the reset, and let a region teardown write the registers again there
>   (Dave)
>   https://lore.kernel.org/linux-cxl/5616c825-454e-4eba-9352-b06d98dc123a@intel.com/
> - Follow the bus reset rules when a CXL Reset fails: save the disabled
>   state if the cache policy cannot be restored after an aborted reset,
>   and keep caching off after a reset that was started and failed
>   (Sashiko)
>   https://sashiko.dev/#/patchset/20261105185917.2667656-1-smadhavan@nvidia.com?part=15
>   https://sashiko.dev/#/patchset/20261105185917.2667656-1-smadhavan@nvidia.com?part=18
> - Restore the DVSEC Control with CXL.cache off and turn it on only after
>   the host caches are flushed and the cache policy is restored, so the
>   device does not cache again before the flush (Sashiko)
>   https://sashiko.dev/#/patchset/20261105185917.2667656-1-smadhavan@nvidia.com?part=18
> 
> Reference branch: https://git.kernel.org/pub/scm/linux/kernel/git/djiang/linux.git/commit/?id=81fff5893a3140361cac625b09ada798afb92e03
> ---
>  drivers/cxl/core/core.h     |   2 +-
>  drivers/cxl/core/hdm.c      |   2 +-
>  drivers/cxl/core/hdm_regs.c | 177 +++++++++++++++++++++++--
>  drivers/pci/cxl.c           | 249 ++++++++++++++++++++++++++++++++++--
>  include/cxl/hdm.h           |   2 +
>  5 files changed, 403 insertions(+), 29 deletions(-)
> 
> diff --git a/drivers/cxl/core/core.h b/drivers/cxl/core/core.h
> index 715097894144..7aaa4e305a4b 100644
> --- a/drivers/cxl/core/core.h
> +++ b/drivers/cxl/core/core.h
> @@ -145,7 +145,7 @@ void cxl_commit_start_endpoint(const struct cxl_endpoint_decoder_settings *setti
>  			       void __iomem *hdm);
>  void cxl_commit_start_switch(const struct cxl_decoder_config *config,
>  			     u64 targets, void __iomem *hdm);
> -int cxld_await_commit(void __iomem *hdm, int id);
> +int cxld_await_commit(void __iomem *hdm, int id, bool committed);
>  
>  int cxl_hdm_unpack_decoder(struct cxl_decoder_config *config, int id,
>  			   u32 ctrl, u64 base, u64 size);
> diff --git a/drivers/cxl/core/hdm.c b/drivers/cxl/core/hdm.c
> index ebc9995eec1b..15ad06c6b5c5 100644
> --- a/drivers/cxl/core/hdm.c
> +++ b/drivers/cxl/core/hdm.c
> @@ -874,7 +874,7 @@ static int cxl_decoder_commit(struct cxl_decoder *cxld)
>  	scoped_guard(rwsem_read, &cxl_rwsem.dpa)
>  		setup_hw_decoder(cxld, hdm);
>  
> -	rc = cxld_await_commit(hdm, cxld->config.id);
> +	rc = cxld_await_commit(hdm, cxld->config.id, true);
>  	if (rc) {
>  		dev_dbg(&port->dev, "%s: error %d committing decoder\n",
>  			dev_name(&cxld->dev), rc);
> diff --git a/drivers/cxl/core/hdm_regs.c b/drivers/cxl/core/hdm_regs.c
> index cc99ae83d1cd..358e2ba7495d 100644
> --- a/drivers/cxl/core/hdm_regs.c
> +++ b/drivers/cxl/core/hdm_regs.c
> @@ -52,7 +52,7 @@ static void cxld_set_type(const struct cxl_decoder_config *config, u32 *ctrl)
>   * clock skew and other marginal behavior
>   */
>  #define COMMIT_TIMEOUT_MS 20
> -int cxld_await_commit(void __iomem *hdm, int id)
> +int cxld_await_commit(void __iomem *hdm, int id, bool committed)
>  {
>  	u32 ctrl;
>  	int i;
> @@ -64,7 +64,7 @@ int cxld_await_commit(void __iomem *hdm, int id)
>  			writel(ctrl, hdm + CXL_HDM_DECODER0_CTRL_OFFSET(id));
>  			return -EIO;
>  		}
> -		if (FIELD_GET(CXL_HDM_DECODER0_CTRL_COMMITTED, ctrl))
> +		if (!!(ctrl & CXL_HDM_DECODER0_CTRL_COMMITTED) == committed)
>  			return 0;
>  		fsleep(1000);
>  	}
> @@ -92,8 +92,12 @@ static u32 cxl_hdm_write_range(void __iomem *hdm,
>  	return ctrl;
>  }
>  
> -void cxl_commit_start_endpoint(const struct cxl_endpoint_decoder_settings *settings,
> -			       void __iomem *hdm)
> +/*
> + * Program every endpoint decoder register except Commit and Lock On Commit.
> + * Return the control value to write; Commit is not set in it.
> + */
> +static u32 cxl_hdm_program_endpoint(const struct cxl_endpoint_decoder_settings *settings,
> +				    void __iomem *hdm)
>  {
>  	int id = settings->config.id;
>  	u32 ctrl;
> @@ -101,7 +105,17 @@ void cxl_commit_start_endpoint(const struct cxl_endpoint_decoder_settings *setti
>  	ctrl = cxl_hdm_write_range(hdm, &settings->config);
>  	writel(upper_32_bits(settings->skip), hdm + CXL_HDM_DECODER0_SKIP_HIGH(id));
>  	writel(lower_32_bits(settings->skip), hdm + CXL_HDM_DECODER0_SKIP_LOW(id));
> -	writel(ctrl, hdm + CXL_HDM_DECODER0_CTRL_OFFSET(id));
> +
> +	return ctrl & ~CXL_HDM_DECODER0_CTRL_COMMIT;
> +}
> +
> +void cxl_commit_start_endpoint(const struct cxl_endpoint_decoder_settings *settings,
> +			       void __iomem *hdm)
> +{
> +	u32 ctrl = cxl_hdm_program_endpoint(settings, hdm);
> +
> +	writel(ctrl | CXL_HDM_DECODER0_CTRL_COMMIT,
> +	       hdm + CXL_HDM_DECODER0_CTRL_OFFSET(settings->config.id));
>  }
>  EXPORT_SYMBOL_FOR_MODULES(cxl_commit_start_endpoint, "cxl_core");
>  
> @@ -220,8 +234,7 @@ int cxl_hdm_decoder_count_mapped(struct device *dev, void __iomem *hdm,
>  }
>  
>  /* Read one endpoint decoder; a disabled decoder keeps only its id. */
> -static int cxl_hdm_read_decoder_settings(struct device *dev,
> -					 struct cxl_endpoint_decoder_settings *settings,
> +static int cxl_hdm_read_decoder_settings(struct cxl_endpoint_decoder_settings *settings,
>  					 void __iomem *hdm, int id)
>  {
>  	u64 lo, hi;
> @@ -230,12 +243,8 @@ static int cxl_hdm_read_decoder_settings(struct device *dev,
>  
>  	ctrl = readl(hdm + CXL_HDM_DECODER0_CTRL_OFFSET(id));
>  	rc = cxl_hdm_read_decoder(&settings->config, hdm, id, ctrl);
> -	if (rc) {
> -		dev_err(dev,
> -			"CXL HDM decoder %d has invalid configuration: %d\n",
> -			id, rc);
> +	if (rc)
>  		return rc;
> -	}
>  
>  	if (!(settings->config.flags & CXL_DECODER_F_ENABLE)) {
>  		*settings = (struct cxl_endpoint_decoder_settings) {
> @@ -273,10 +282,13 @@ int cxl_hdm_read_state(struct device *dev, void __iomem *hdm,
>  		return -ENODEV;
>  
>  	for (int i = 0; i < info->decoder_count; i++) {
> -		rc = cxl_hdm_read_decoder_settings(dev, &info->settings[i],
> +		rc = cxl_hdm_read_decoder_settings(&info->settings[i],
>  						   hdm, i);
> -		if (rc)
> +		if (rc) {
> +			dev_err(dev, "CXL HDM decoder %d has invalid configuration: %d\n",
> +				i, rc);
>  			return rc;
> +		}
>  	}
>  
>  	/*
> @@ -292,3 +304,140 @@ int cxl_hdm_read_state(struct device *dev, void __iomem *hdm,
>  
>  	return 0;
>  }
> +
> +static int cxl_hdm_decoder_uncommit(void __iomem *hdm, int id, bool *retained)
> +{
> +	u32 ctrl;
> +
> +	*retained = false;
> +	ctrl = readl(hdm + CXL_HDM_DECODER0_CTRL_OFFSET(id));
> +	if (ctrl == U32_MAX)
> +		return -EIO;
> +	if (ctrl & CXL_HDM_DECODER0_CTRL_COMMIT_ERROR)
> +		return -EIO;
> +
> +	if (ctrl & CXL_HDM_DECODER0_CTRL_LOCK) {
> +		if (ctrl & CXL_HDM_DECODER0_CTRL_COMMITTED) {
> +			*retained = true;
> +			return 0;
> +		}
> +
> +		return -EIO;
> +	}
> +
> +	if (!(ctrl & CXL_HDM_DECODER0_CTRL_COMMITTED))
> +		return 0;
> +
> +	ctrl &= ~CXL_HDM_DECODER0_CTRL_COMMIT;
> +	writel(ctrl, hdm + CXL_HDM_DECODER0_CTRL_OFFSET(id));
> +
> +	return cxld_await_commit(hdm, id, false);
> +}
> +
> +static bool
> +cxl_hdm_decoder_settings_match(const struct cxl_endpoint_decoder_settings *saved,
> +			       const struct cxl_endpoint_decoder_settings *active)
> +{
> +	const struct cxl_decoder_config *a = &saved->config;
> +	const struct cxl_decoder_config *b = &active->config;
> +
> +	return a->id == b->id &&
> +	       a->hpa_range.start == b->hpa_range.start &&
> +	       a->hpa_range.end == b->hpa_range.end &&
> +	       a->interleave_ways == b->interleave_ways &&
> +	       a->interleave_granularity == b->interleave_granularity &&
> +	       a->target_type == b->target_type &&
> +	       (a->flags & CXL_DECODER_F_RESET_MASK) ==
> +		(b->flags & CXL_DECODER_F_RESET_MASK) &&
> +	       saved->skip == active->skip;
> +}
> +
> +static int
> +cxl_hdm_restore_decoder(void __iomem *hdm,
> +			const struct cxl_endpoint_decoder_settings *settings)
> +{
> +	const struct cxl_decoder_config *config = &settings->config;
> +	bool retained;
> +	u32 ctrl;
> +	int rc;
> +
> +	rc = cxl_hdm_decoder_uncommit(hdm, config->id, &retained);
> +	if (rc)
> +		return rc;
> +
> +	if (retained) {
> +		struct cxl_endpoint_decoder_settings active;
> +
> +		rc = cxl_hdm_read_decoder_settings(&active, hdm, config->id);
> +		if (rc)
> +			return rc;
> +		if (!cxl_hdm_decoder_settings_match(settings, &active))
> +			return -EIO;
> +		return 0;
> +	}
> +
> +	if (!(config->flags & CXL_DECODER_F_ENABLE))
> +		return 0;
> +
> +	/*
> +	 * Configure every decoder register, then set Lock On Commit, then set
> +	 * Commit, as CXL describes. Setting Lock On Commit before the base and
> +	 * size are written can make a device drop those writes.
> +	 */
> +	ctrl = cxl_hdm_program_endpoint(settings, hdm);
> +	writel(ctrl, hdm + CXL_HDM_DECODER0_CTRL_OFFSET(config->id));

Few problems, "as CXL describes" , can you state clearly where the spec section
mention about this.

Looks like you access the value of control register after the reset ?

cxl_decoder_config has no field for BI, UIO or Interleave Set Positition.
From CXL r4.0 Section "CXL HDM Decoder n Control Register" you can see there're
more, nothing puts them back here.

Though we haven't let kernel program BI itself yet (soon will be, after Davidlore's serie),
but if FW setup these bit before boot, they can be wrong after the cxl reset.



> +	if (config->flags & CXL_DECODER_F_LOCK) {
> +		ctrl |= CXL_HDM_DECODER0_CTRL_LOCK;
> +		writel(ctrl, hdm + CXL_HDM_DECODER0_CTRL_OFFSET(config->id));
> +	}
> +	writel(ctrl | CXL_HDM_DECODER0_CTRL_COMMIT,
> +	       hdm + CXL_HDM_DECODER0_CTRL_OFFSET(config->id));
> +	rc = cxld_await_commit(hdm, config->id, true);
> +	if (rc)
> +		return rc;
> +
> +	if (!(config->flags & CXL_DECODER_F_LOCK))
> +		return 0;
> +
> +	ctrl = readl(hdm + CXL_HDM_DECODER0_CTRL_OFFSET(config->id));
> +	if (ctrl == U32_MAX || !(ctrl & CXL_HDM_DECODER0_CTRL_LOCK))
> +		return -EIO;
> +
> +	return 0;
> +}
> +
> +/**
> + * cxl_hdm_restore_state() - reprogram endpoint HDM decoders from a snapshot
> + * @hdm: mapped HDM decoder capability
> + * @snapshot: state from cxl_hdm_cache_snapshot()
> + *
> + * Restore global control, then recommit each enabled decoder in order. Leave
> + * a locked decoder that kept its programming across the reset unchanged,
> + * after checking that it still matches @snapshot.
> + *
> + * Return: 0 on success, or the first failure.
> + */
> +int cxl_hdm_restore_state(void __iomem *hdm,
> +			  const struct cxl_hdm_info *snapshot)
> +{
> +	int count;
> +	int rc;
> +
> +	count = cxl_hdm_decoder_count(readl(hdm + CXL_HDM_DECODER_CAP_OFFSET));
> +	if (count != snapshot->decoder_count)
> +		return -ENXIO;
> +
> +	/* Restore global HDM control before committing individual decoders. */
> +	writel(snapshot->global_ctrl, hdm + CXL_HDM_DECODER_CTRL_OFFSET);
> +
> +	for (int i = 0; i < snapshot->decoder_count; i++) {
> +		rc = cxl_hdm_restore_decoder(hdm, &snapshot->settings[i]);
> +		if (rc)
> +			return rc;
> +	}
> +
> +	/* Flush posted HDM writes before restoring protocol enables. */
> +	readl(hdm + CXL_HDM_DECODER_CTRL_OFFSET);
> +
> +	return 0;
> +}
> diff --git a/drivers/pci/cxl.c b/drivers/pci/cxl.c
> index 0c60f6d7bb4f..1053aa2f6607 100644
> --- a/drivers/pci/cxl.c
> +++ b/drivers/pci/cxl.c
> @@ -1,9 +1,9 @@
>  // SPDX-License-Identifier: GPL-2.0-only
>  /* Copyright (c) 2026 NVIDIA Corporation & Affiliates */
>  /*
> - * CXL reset support in the PCI core. Cache the HDM decoder state of a CXL
> - * memory device at enumeration, so it can be restored after a reset without
> - * a CXL driver, and implement CXL Device Reset. HDM register formats and
> + * CXL reset support in the PCI core: cache the HDM decoder state of a CXL
> + * memory device at enumeration, implement CXL Device Reset, and restore the
> + * cached state afterwards without a CXL driver. HDM register formats and
>   * programming live in drivers/cxl.
>   */
>  #include <linux/bitfield.h>
> @@ -16,6 +16,7 @@
>  #include <linux/jiffies.h>
>  #include <linux/kernel.h>
>  #include <linux/memregion.h>
> +#include <linux/overflow.h>
>  #include <linux/pci.h>
>  #include <linux/slab.h>
>  
> @@ -237,6 +238,183 @@ void pci_cxl_hdm_cache_release(struct pci_dev *pdev)
>  	cxl_hdm_cache_release(&pdev->hdm);
>  }
>  
> +static void __iomem *cxl_pci_hdm_ioremap_current(struct pci_dev *pdev,
> +						 int bar,
> +						 resource_size_t offset,
> +						 resource_size_t size)
> +{
> +	struct resource *res;
> +	resource_size_t hdm_start;
> +	void __iomem *hdm;
> +
> +	if (bar < 0 || bar >= PCI_STD_NUM_BARS || !size)
> +		return IOMEM_ERR_PTR(-EINVAL);
> +	if (!cxl_pci_bar_assigned(pdev, bar))
> +		return IOMEM_ERR_PTR(-ENODEV);
> +
> +	res = &pdev->resource[bar];
> +	if (offset > resource_size(res) || size > resource_size(res) - offset)
> +		return IOMEM_ERR_PTR(-ENODEV);
> +	if (check_add_overflow(res->start, offset, &hdm_start))
> +		return IOMEM_ERR_PTR(-EOVERFLOW);
> +
> +	hdm = ioremap(hdm_start, size);
> +	if (!hdm) {
> +		pci_err(pdev, "failed to remap CXL HDM decoder registers\n");
> +		return IOMEM_ERR_PTR(-ENOMEM);
> +	}
> +
> +	return hdm;
> +}
> +
> +static void cxl_restore_pci_state_for_hdm_restore(struct pci_dev *pdev,
> +						  u16 *command)
> +{
> +	u32 saved_config = pdev->saved_config_space[PCI_COMMAND / 4];
> +	u32 restore_config;
> +
> +	device_lock_assert(&pdev->dev);
> +	*command = saved_config & 0xffff;
> +
> +	/*
> +	 * Restore BARs and the related PCI state needed to reach HDM MMIO.
> +	 * Temporarily alter the saved command value so that
> +	 * pci_restore_state() enables MSE but cannot enable BME or INTx before
> +	 * CXL state restoration completes. Preserve the original saved value
> +	 * for the outer PCI reset path.
> +	 */
> +	restore_config = saved_config | PCI_COMMAND_MEMORY |
> +			 PCI_COMMAND_INTX_DISABLE;
> +	restore_config &= ~PCI_COMMAND_MASTER;
> +
> +	pdev->saved_config_space[PCI_COMMAND / 4] = restore_config;
> +	pci_restore_state(pdev);
> +	pdev->saved_config_space[PCI_COMMAND / 4] = saved_config;
> +}
> +
> +static int cxl_restore_dvsec_ctrl(struct pci_dev *pdev,
> +				  const struct cxl_hdm_info *snapshot)

It writes aback DVSEC CXL Control only, once patch 17 use it for cxl_bus,
more state is lost.

I notice in the previous version they're already lost, can you provide the
reason to do so ?


> +{
> +	int rc;
> +
> +	if (!snapshot->dvsec_ctrl_valid) {
> +		pci_err(pdev, "CXL DVSEC control snapshot is invalid\n");
> +		return -ENXIO;
> +	}
> +
> +	/* Leave CXL.cache off until the host caches are flushed. */
> +	rc = pci_write_config_word(pdev, snapshot->dvsec + PCI_DVSEC_CXL_CTRL,
> +				   snapshot->dvsec_ctrl &
> +				   ~PCI_DVSEC_CXL_CACHE_ENABLE);
> +	if (rc) {
> +		rc = pcibios_err_to_errno(rc);
> +		pci_err(pdev, "failed to restore CXL DVSEC control: %d\n", rc);
> +	}
> +
> +	return rc;
> +}
> +
> +/* Turn CXL.cache back on after the host caches are flushed. */
> +static int cxl_reset_enable_cache(struct pci_dev *pdev,
> +				  const struct cxl_hdm_info *snapshot)
> +{
> +	int rc;
> +
> +	if (!(snapshot->dvsec_ctrl & PCI_DVSEC_CXL_CACHE_ENABLE))
> +		return 0;
> +
> +	rc = pci_write_config_word(pdev, snapshot->dvsec + PCI_DVSEC_CXL_CTRL,
> +				   snapshot->dvsec_ctrl);
> +	if (rc) {
> +		rc = pcibios_err_to_errno(rc);
> +		pci_err(pdev, "failed to enable CXL.cache after reset: %d\n", rc);
> +	}
> +
> +	return rc;
> +}
> +
> +static int cxl_restore_state(struct pci_dev *pdev,
> +			     const struct cxl_hdm_info *snapshot)

CXL r4.0 Section "DVSEC CXL Range 1 Size Low" says Memory_Active must be
set within Memory_Active_Timeout of reset deassertion when Mem_HwInit_Mode=1.

Here the reset returns success and the range is handed  back without the wait,
a device with a long Memory_Active_Timeout can be used before its memory is
ready.

Best regards,
Richard Cheng.

> +{
> +	void __iomem *hdm;
> +	int rc;
> +
> +	hdm = cxl_pci_hdm_ioremap_current(pdev, snapshot->hdm_bar,
> +					  snapshot->hdm_offset,
> +					  snapshot->hdm_size);
> +	if (IS_ERR(hdm)) {
> +		pci_err(pdev, "failed to map CXL HDM state for restore: %ld\n",
> +			PTR_ERR(hdm));
> +		return PTR_ERR(hdm);
> +	}
> +
> +	rc = cxl_hdm_restore_state(hdm, snapshot);
> +	iounmap(hdm);
> +	if (rc) {
> +		pci_err(pdev, "failed to restore CXL HDM state: %d\n", rc);
> +		return rc;
> +	}
> +
> +	return cxl_restore_dvsec_ctrl(pdev, snapshot);
> +}
> +
> +static void cxl_reset_save_disabled_state(struct pci_dev *pdev)
> +{
> +	u32 *saved_command = &pdev->saved_config_space[PCI_COMMAND / 4];
> +	int rc;
> +
> +	rc = pci_write_config_word(pdev, PCI_COMMAND, PCI_COMMAND_INTX_DISABLE);
> +	if (rc)
> +		pci_err(pdev,
> +			"failed to disable device after CXL reset failure: %d\n",
> +			pcibios_err_to_errno(rc));
> +
> +	/* Preserve the pre-reset snapshot if PCI state has not been restored. */
> +	if (!pdev->state_saved) {
> +		rc = pci_save_state(pdev);
> +		if (rc)
> +			pci_err(pdev,
> +				"failed to save disabled state after CXL reset failure: %d\n",
> +				rc);
> +	}
> +
> +	/* Ensure the outer PCI restore cannot re-enable MSE or BME. */
> +	*saved_command &= GENMASK(31, 16);
> +	*saved_command |= PCI_COMMAND_INTX_DISABLE;
> +}
> +
> +static int cxl_reset_save_restored_state(struct pci_dev *pdev, u16 command)
> +{
> +	int rc;
> +
> +	rc = pci_write_config_word(pdev, PCI_COMMAND, command);
> +	if (rc) {
> +		rc = pcibios_err_to_errno(rc);
> +		pci_err(pdev, "failed to restore PCI command state: %d\n", rc);
> +		cxl_reset_save_disabled_state(pdev);
> +		return rc;
> +	}
> +
> +	rc = pci_save_state(pdev);
> +	if (rc) {
> +		pci_err(pdev, "failed to save restored state after CXL reset: %d\n",
> +			rc);
> +		cxl_reset_save_disabled_state(pdev);
> +	}
> +
> +	return rc;
> +}
> +
> +/* Caller holds the region lock and keeps device traffic isolated. */
> +static int pci_cxl_restore_state(struct pci_dev *pdev,
> +			  const struct cxl_hdm_info *snapshot, u16 *command)
> +	__must_hold(cxl_region_quiesce)
> +{
> +	device_lock_assert(&pdev->dev);
> +	cxl_restore_pci_state_for_hdm_restore(pdev, command);
> +	return cxl_restore_state(pdev, snapshot);
> +}
> +
>  /*
>   * Prepare window. Hold the region lock only long enough to capture the HDM
>   * state, reserve its ranges and mark the device as resetting. The caller does
> @@ -300,6 +478,25 @@ static struct cxl_hdm_info *cxl_reset_hdm_prepare(struct pci_dev *pdev,
>  	return ERR_PTR(rc);
>  }
>  
> +/*
> + * Restore window. Take the region lock again to write the HDM state back. The
> + * pending mark stays set: the caller does the host cache flush without the
> + * lock and then calls cxl_reset_hdm_unmark().
> + */
> +static int cxl_reset_hdm_restore(struct pci_dev *pdev,
> +				 struct cxl_hdm_info *snapshot, u16 *command)
> +{
> +	int rc;
> +
> +	cxl_region_quiesce_lock();
> +	rc = pci_cxl_restore_state(pdev, snapshot, command);
> +	/* The registers are usable again; later teardowns write them. */
> +	cxl_hdm_cache_set_regs_offline(pdev, false);
> +	cxl_region_quiesce_unlock();
> +
> +	return rc;
> +}
> +
>  /*
>   * Offline window. Called right before the device is reset, so that a decoder
>   * teardown from here on does not access the registers of a device in reset. A
> @@ -501,7 +698,9 @@ static int cxl_clear_memory(struct pci_dev *pdev, int dvsec, bool initiate)
>  }
>  
>  static int __cxl_reset_execute(struct pci_dev *pdev, int dvsec, u16 cap,
> -			      struct cxl_hdm_quiesce *q)
> +			      struct cxl_hdm_info *snapshot,
> +			      struct cxl_hdm_quiesce *q,
> +			      u16 *command, bool *attempted)
>  {
>  	int rc, rc2;
>  
> @@ -518,6 +717,7 @@ static int __cxl_reset_execute(struct pci_dev *pdev, int dvsec, u16 cap,
>  		return rc;
>  	}
>  
> +	*attempted = true;
>  	cxl_reset_regs_offline(pdev);
>  	rc = cxl_clear_memory(pdev, dvsec, true);
>  	if (!rc)
> @@ -529,27 +729,37 @@ static int __cxl_reset_execute(struct pci_dev *pdev, int dvsec, u16 cap,
>  		pci_err(pdev, "failed to clear CXL Reset Memory Clear: %d\n", rc2);
>  	rc = rc ?: rc2;
>  
> +	/* Restore window; skipped after a failed reset. */
> +	if (!rc)
> +		rc = cxl_reset_hdm_restore(pdev, snapshot, command);
> +
>  	rc2 = cxl_hdm_quiesce_flush(q);
>  	if (rc2)
>  		pci_err(pdev, "failed to invalidate CPU cache after CXL reset: %d\n", rc2);
>  	rc = rc ?: rc2;
>  	cxl_reset_hdm_unmark(pdev);
> +	if (rc)
> +		cxl_reset_save_disabled_state(pdev);
>  
>  	pci_dev_reset_iommu_done(pdev);
>  	return rc;
>  }
>  
>  /*
> - * Three short region-lock windows surround the reset: cxl_reset_hdm_prepare()
> + * Four short region-lock windows surround the reset: cxl_reset_hdm_prepare()
>   * captures the state and reserves the ranges, cxl_reset_regs_offline() keeps
> - * region teardown off the registers just before the reset starts, and
> - * cxl_reset_hdm_unmark() lets decoders commit again after the host flush.
> - * The wait for Memory Clear, up to 100 s, and the flush run without the lock.
> + * region teardown off the registers just before the reset starts,
> + * cxl_reset_hdm_restore() restores the state, and cxl_reset_hdm_unmark() lets
> + * decoders commit again after the host flush. The wait for Memory Clear, up
> + * to 100 s, and the flush run without the lock.
>   */
>  static int cxl_reset_execute(struct pci_dev *pdev, int dvsec, u16 cap)
>  {
>  	struct cxl_pci_cache cache = {};
> -	int rc, rc2;
> +	bool attempted = false;
> +	bool keep_caching_off;
> +	int rc, rc2 = 0;
> +	u16 command;
>  
>  	struct cxl_hdm_info *snapshot __free(kfree) =
>  		cxl_reset_hdm_prepare(pdev, dvsec, cap, &cache);
> @@ -558,7 +768,8 @@ static int cxl_reset_execute(struct pci_dev *pdev, int dvsec, u16 cap)
>  
>  	rc = cxl_reset_cache_prepare(pdev, dvsec, cap, &cache);
>  	if (!rc) {
> -		rc = __cxl_reset_execute(pdev, dvsec, cap, &cache.quiesce);
> +		rc = __cxl_reset_execute(pdev, dvsec, cap, snapshot,
> +					 &cache.quiesce, &command, &attempted);
>  	} else {
>  		/* Nothing was reset: clear the mark and drop the reservation. */
>  		cxl_reset_hdm_unmark(pdev);
> @@ -568,10 +779,22 @@ static int cxl_reset_execute(struct pci_dev *pdev, int dvsec, u16 cap)
>  			return rc;
>  		}
>  	}
> -	/* Restore cache policy after any attempt to disable caching. */
> -	rc2 = cxl_reset_restore_cache_policy(pdev, dvsec, cache.saved_ctrl2);
> +	keep_caching_off = attempted && rc;
> +	if (cache.cache_disabled && !keep_caching_off) {
> +		rc2 = cxl_reset_restore_cache_policy(pdev, dvsec, cache.saved_ctrl2);
> +		if (!rc2 && attempted)
> +			rc2 = cxl_reset_enable_cache(pdev, snapshot);
> +		if (rc2)
> +			cxl_reset_save_disabled_state(pdev);
> +	}
>  	cxl_hdm_quiesce_destroy(&cache.quiesce);
> -	return rc ?: rc2;
> +
> +	if (rc)
> +		return rc;
> +	if (rc2)
> +		return rc2;
> +
> +	return cxl_reset_save_restored_state(pdev, command);
>  }
>  
>  int cxl_reset_function(struct pci_dev *pdev, bool probe)
> diff --git a/include/cxl/hdm.h b/include/cxl/hdm.h
> index eac5600d2849..a7e342bf645e 100644
> --- a/include/cxl/hdm.h
> +++ b/include/cxl/hdm.h
> @@ -60,6 +60,8 @@ int cxl_hdm_decoder_count_mapped(struct device *dev, void __iomem *hdm,
>  				 resource_size_t size);
>  int cxl_hdm_read_state(struct device *dev, void __iomem *hdm,
>  		       struct cxl_hdm_info *info);
> +int cxl_hdm_restore_state(void __iomem *hdm,
> +			  const struct cxl_hdm_info *snapshot);
>  void cxl_hdm_cache_set_dvsec_ctrl(struct pci_dev *pdev, u16 ctrl);
>  void cxl_hdm_cache_set_global_ctrl(struct pci_dev *pdev, u32 ctrl);
>  void cxl_hdm_cache_refresh_decoder(struct pci_dev *pdev, void __iomem *hdm,
> -- 
> 2.43.0
> 
