Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796715003;
	b=w+U68u5fPzoBY0HB2sYnj67yCuQYREq+On3RmGvT1yeUyoSQcNCustierEINNlOfHb0O
	 6ZViXS9O01cuo1KfVobeDLBERzyuqmLW14Wc2z83TZCV0qHL38Y6UQZ4fmtUKoLzdwKvu
	 YXs98w47eQBXy+8hd9t4oe3KY0/2cd0v2SKCZRBpKHMsEwBCwujuYHtzOD6Eew5tJnKgV
	 Fyr9RSkNOrS/Aa/W4X1APYSSIqLugIOZCYnd73PWmbE9HxxqmQkrtLMv4w40XEgPU6f8m
	 WtJxC078OdFcJIzgAxa8/O0YxOUaEwdUs7kqwabqaQ6tu+40iXSsmY/TVguuhIow/MQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715003;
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
	bh=xS35qoP7RzPE2nVKq2QbmzE1Pi6Kj4AbTUAXCfllvNI=;
	b=PLQMQycWwpl1fwdBcsfJSK33PmiFM4zShkuPWk9Ptj7YSQJjOn0gRmA4lXbD+VaMuwmV
	 QRAglvvp/oWW+ctFhBTtrSSILFAlB+rlfFqPCNRAhIo7xl8Mv4+oorV/VVOXtYfa1A86O
	 FCJluObh5Q+v9tvkJxLZVC4QmFPhWcAeQXEjqa/B3GITcAG1uSdNyFqqLpspu6/odnzoO
	 UD+O0usBGXAhE8OqTzPrIwAsv1shli+70fEDwuW5bxOybHcirUaCXRW6aI+ySx2gOEFkg
	 UUcMhSuFoNq+09w3SY6u1Wl5CV7fJxaP/nWFVOsI8/i97dVeO74pKMg/44GSzo1kLFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZbVOntqp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.29
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012029.outbound.protection.outlook.com [40.107.209.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28631606A31D;
	Tue,  8 Dec 2026 07:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28631606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZbVOntqp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=viFava/zYGRKedVPMq3Tx7LXu/NpzKzeONPk8CPojBa+YbxES36qf64LNvl/pdismvJ36gEMVuVv7FVu7ZX2Ei+V17bP/5Qe+JEp77Q91enZbaaxE3nHi7XNnuCx8jg61HIFSzxR1llJ53ovdBUP1RQiclj/GwP8V4rsB0qn3BHjPQ25qO8LG6gKDQXH4BgCu4fkhH9KpS4nBxv8p2yvuZ6o2G8LgXh8dM5zXUUPIF9R+S4b0U1KFtpIog/HNPAMdBz76NcY7YtzOSlP4laz5jwqBSotEMQ2h59HOwfd7/onP6E7oTaLkhwO6PPMKv5WnKkkH7I0EdfrbI1PIZv50A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xS35qoP7RzPE2nVKq2QbmzE1Pi6Kj4AbTUAXCfllvNI=;
 b=pqFE0rg4wCRmSCXOLBBCFbibN28Z5HNeye2Te8dCbvEApEgRHk4470RpWKrLdwUvAi9g13byn6afR5rz9Pv3rG5Opat1FEPByr2dXzOj/6kdt61N1bqajstEgqN+H+UWaf2RCJFCVkF2SQqQ6FfL3MOeuyufLc1OQX2MOlXRZ5HHP7KpqjRv9ylv/42iJ3m/9cnSSJ2Z7yC8Gry668R9mMvA8cX5GQjTo6MuP0TLHb8Z6Fon6IWvjVeHKcs7tbPGhXyhaSraSOiZrWvtVPPJRN7xj6TXp8L0b5vlXSu3gNLJa7UAxKChmzuUALWPQxerKUIiltu5Otz9myP5uqAr8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xS35qoP7RzPE2nVKq2QbmzE1Pi6Kj4AbTUAXCfllvNI=;
 b=ZbVOntqpJCSMhr+5Axe98a0CQV0r2pV52SQGmBU1/e0lA0o+S1/Rj27j8YSPpbW006NS/67p7LA0za9TPPscRVfAojyBvJcyGmkaW+CUQv9aSg064hDlEILUriiyGv8hMcnDLSwcT6+vS3+UHk9QMX+AgPLfA00pslp45x3ssEj/2l8XfilYB+HZ0cM5yvsOhr8sb5nnMgtI/sdYkEqMOc+i5WarnyRi1noz52AErPJDyv/E/yVDgctN0+3vEP2DWvzECDqAQCC3CBG/MEHH62/h7nErYP3dJ4w8iTS479fv+kvFSHEpkGhmYNX6ckhiOGCW81nJhz+ziR1Yi5EDYA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by EAYPR12MB183417.namprd12.prod.outlook.com
 (2603:10b6:303:2f8::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 07:29:59 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 07:29:58 +0000
Date: Tue, 8 Dec 2026 15:29:52 +0800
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
Subject: Re: [PATCH v18 12/19] PCI/CXL: Add CXL Device Reset sequencing
Message-ID: <axevpMExVMCeqRS5@MWDK4CY14F>
References: <20261205041453.3946529-1-smadhavan@nvidia.com>
 <20261205041453.3946529-13-smadhavan@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205041453.3946529-13-smadhavan@nvidia.com>
X-ClientProxiedBy: SG2P153CA0011.APCP153.PROD.OUTLOOK.COM (2603:1096::21) To
 LV2PR12MB903269.namprd12.prod.outlook.com (2603:10b6:408:40f::22)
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
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|EAYPR12MB183417:EE_
X-MS-Office365-Filtering-Correlation-Id: bf7f6380-c631-474e-bc7d-08df54fd102e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261009223027099003|11063799006|5023799004|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	0msfnC3WgbnYZNgcpvorctI4DBLETvarCeHXodquJiJYBSCfApdEz6jP49y+2SUL/BxZVOBdAioMMGf10O9+C//3dvOcnZQdpcYqmAhzvBSsH1AmX/Fis9BSwqjZyJSrI4+lf5/OOOs+bonm6pQLl7YXyCwmCKYJZpF+c0BTEX8S4/UlfRd5rVs0tNTvMD+7Qx6xoBmTXeU8A2xzCXhdunPeaceGP/7SnFuWnR/G4B1S+5QFsb9J+LReruI3TNrrtWvuoWkCfXkgXb6CBtGHraHgPHqE6Xh/DVJsqCzWMZ+CFL5kzFCfG96HSjmHuMrbzTt3H6BOGS/lVacc6NGzggnrvfL8xRfrOiPpg+0+7zePRaFLtdMn7bxWSC9wDlsh155ldmCVhoUzU25bkWJT82VqVROYop2NXJ/+tCg35dvNZt7cqeZZkmfl9s7BJQmakZbTZ4q4sL96cKvzF1AaeMqppoGjzALitfGQDozU+kIGyb0NpobpME0rzks9kp8YD0EZhCK7w0USybyqrL0c1tqBlo3L3HE/Y2blX++AAocyJ6lHeeZgqcIfb5g/Pk3DMbAfQX16F9h6GsfbTmeecZKgXkizenIqJHsYDgliWHn2hR94O4YBuj9tquMBTAD4EI9t6JEZ8dLxB8kNEp21iya/YIl2ubRUbWcXWLwjsuI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006)(5023799004)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?JBzObx0Q8HX6K7pn/Rr+ezNAd+DsI9YHUfUXI7f6iwVOnU3Zp5J1Nlx/CGZd?=
 =?us-ascii?Q?jhR+Xzuadj0BGdzt+FDHxa9gY+U1vfbietc1AtEH6S+ekgIH0UI1gLlr7+wt?=
 =?us-ascii?Q?hpdhbgGd4sXt8zy9+cXe1/pTrd8JrnbFNXUm3mGCufK97z6Xj1SVl7Mi8bIF?=
 =?us-ascii?Q?xWLf0CTIkDKqSHiHqR6J0m2JuJBKDM6OE0UA6oguDdj6bAuwxRtAVTkgtay+?=
 =?us-ascii?Q?KpHeFA4iib953w2w4orph+Tq1YLU2Xlh89l+ACYChzDSYfMcVCU/TK/J+LF5?=
 =?us-ascii?Q?4aexNNoxqjmcXqtYWTnkmnfCrj7CRW8b6aO2G/EkjhiZzoMH4Vb0YdycWq0r?=
 =?us-ascii?Q?fXA/b6LZh8AsJm3igG/GjCBnY5K6EnFfQOh7P7Mc7bAmv6pu8isd3kK0wHIq?=
 =?us-ascii?Q?w1ye1uvfdrMqihhDewOWLENE/gT5NmKr0ZycIk/Gl8aj+x4oVSGx+M4webDn?=
 =?us-ascii?Q?2hQT6KltQfYQOTzQHlmyVeohUg/qg/Mbig1mYHRweg2zBVoamvIlX+9EuSSa?=
 =?us-ascii?Q?6NlqSlB/eL2O+iaiIVB3WRBQepw3K147BHhsG0KAGpW/ohu3chbhGKnOC3ms?=
 =?us-ascii?Q?zOwN90Eeq9etpsV9cB8C4+KCpsXtPbG5qk6IU0LSBbm4U4+Fpe511dFk+B1h?=
 =?us-ascii?Q?RapCfCS0J1L7m9CS9+ixWdPcviehGlhirGVJXWqjEWAQxDcbOVMwrpdM7ZEs?=
 =?us-ascii?Q?J/cVtnjfAIpxoi/gnUgxyAfi8beq784+qxZRgNwmDfilhPaXojrFnHCOOls1?=
 =?us-ascii?Q?FMDzFnOXrxBv18fQ40KTzER97xieNsPh115KhfXBGvraAiMaqJAZZnHu/WRw?=
 =?us-ascii?Q?LHBt8dTvmJ6FUCSLKr9mvYurun8hi178EqCt4KWAbZ6eNnHFChT9s2+evEe1?=
 =?us-ascii?Q?TmYcscHnCnoaF8l74++OvycDPMLPLZQ0hUNRoXiToOOIQLmE224ZF/WXajV6?=
 =?us-ascii?Q?ZOu2OpiPlzY5jqJoOL+KQBs593FNLu2tiAXJ7afzk+msPMOwT6GxPA5m3dwh?=
 =?us-ascii?Q?rSAt5ftfcYEuZRplfrRVmQlPu7cC2EDpIMU84jLBfL4esqh4ibJibUvtAFH5?=
 =?us-ascii?Q?MzF9mUlQtlnABnIVdZbKK7j4tkKeOZLbs1wdbVByG+D4fCIyjSxhz5FV0ZNt?=
 =?us-ascii?Q?VlxpsOfcUQDanYPwFlpgjoe4F9Nw+6RwGHhd6uvMndc67yoJ6ikeJFTGUl/h?=
 =?us-ascii?Q?SAubLM4A+8bUO2Qbe/jlrJFTKyMlBiQlwtvdD3ykd4Cpmr1PLr0XhLJF0dav?=
 =?us-ascii?Q?UTmFgjAv2CZIvu8MPIOXFT/7jIYjxHqXNpjhwDQUHFbt0tc3GN1UJE6bsPr0?=
 =?us-ascii?Q?B/ZkDxPlUcwJhblx7dG0PKghpwgV3EvdNYZpCQdGDR35NdvFZdfPylM7AwLZ?=
 =?us-ascii?Q?j5R5PWGbdSVKozjK1wNOr94jksbKnURskhk4gxZ9+QFjUf1wejbHLgMq/nFe?=
 =?us-ascii?Q?ngXpiPgR97HO/43p9v5wlbgXb6vM051kWm6xjt0ZWoDhRZezz3uiBc5o+0v2?=
 =?us-ascii?Q?+bFPW8yeRHXfZH3Bqn7EV88VA5fY5JIz8w2zxEZfR/uIdA4PY6TmXGA17c54?=
 =?us-ascii?Q?Oo7FyW8s39IB83psQH1AZAvi76OMkqrxSzEjwqKdUxJgc22P9+4Xk+bpMomO?=
 =?us-ascii?Q?gkpz1HTIBmSwkMyd3WqejftNK56me6vnhJJjn6cXknY+cHTcdsJpxH1OmxEO?=
 =?us-ascii?Q?I/1584q+dUNQWMFtd6EGQlb2cfb4N0d6yZ62W1LdfZL0AYlxMUh8hZ2vJ/GI?=
 =?us-ascii?Q?StOIma34Gg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bf7f6380-c631-474e-bc7d-08df54fd102e
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 07:29:58.6486
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DFdOPrW0DdHi4CpC3f8jnfirByiSbSOX4MWo8TfDmSXBZGYojW9XNvU76YR65zdyfhOcn7ubsJWtI3Wwe3Lnsw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR12MB183417

On Sat, Dec 05, 2026 at 04:14:46AM +0800, Srirangan Madhavan wrote:
> Implement CXL Device Reset for eligible Type 2 devices: disable CXL.cache,
> perform supported writeback, drain transactions, prepare the IOMMU,
> initiate reset with Memory Clear enabled, and wait for completion.
> 
> Observe the 100 ms post-reset quiet period before polling Status2, and
> treat an all-ones read as not ready. Wait for the timeout the device
> advertises, up to 100 seconds, and access only Status2 until reset
> completion, error or expiry, as CXL 4.0 section 9.7.3 requires. Control2
> cleanup runs only afterwards. Treat Control2 command bits as
> transient state, restore cache policy on exit, preserve the primary error,
> and abort when IOMMU preparation fails.
> 
> Reuse Device DVSEC discovery from cache initialization and keep the
> reset entry point declaration private to PCI core.
> 
> Signed-off-by: Srirangan Madhavan <smadhavan@nvidia.com>
> 
> ---
> Changes in v18:
> - Reword the reset wait message to "Waiting for CXL reset to complete" and
>   log an error when the wait times out (Li Ming)
>   https://lore.kernel.org/linux-cxl/568d7c66-eb67-4369-8b15-5ee923471881@zohomail.com/
> - Use cxl_pci_read_config_word() for the Control, Control2 and Status2
>   reads that reject an all-ones value, instead of open-coding the check
>   (Li Ming)
> 
> Reference branch: https://git.kernel.org/pub/scm/linux/kernel/git/djiang/linux.git/commit/?id=04f8f84816d724f8b47f4d47a77916ac37c63a49
> ---
>  drivers/pci/cxl.c             | 241 +++++++++++++++++++++++++++++++++-
>  drivers/pci/pci.h             |   5 +
>  include/uapi/linux/pci_regs.h |  12 ++
>  3 files changed, 257 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/pci/cxl.c b/drivers/pci/cxl.c
> index 56119e3fd03a..4d6cfabab2c0 100644
> --- a/drivers/pci/cxl.c
> +++ b/drivers/pci/cxl.c
> @@ -3,13 +3,17 @@
>  /*
>   * CXL reset support in the PCI core. Cache the HDM decoder state of a CXL
>   * memory device at enumeration, so it can be restored after a reset without
> - * a CXL driver. HDM register formats and programming live in drivers/cxl.
> + * a CXL driver, and implement CXL Device Reset. HDM register formats and
> + * programming live in drivers/cxl.
>   */
>  #include <linux/bitfield.h>
>  #include <linux/cleanup.h>
> +#include <linux/delay.h>
>  #include <linux/errno.h>
>  #include <linux/io.h>
>  #include <linux/ioport.h>
> +#include <linux/iommu.h>
> +#include <linux/jiffies.h>
>  #include <linux/kernel.h>
>  #include <linux/pci.h>
>  #include <linux/slab.h>
> @@ -224,3 +228,238 @@ void pci_cxl_hdm_cache_release(struct pci_dev *pdev)
>  {
>  	cxl_hdm_cache_release(&pdev->hdm);
>  }
> +
> +/*
> + * CXL r4.0 sec 9.7.2 defines the reset completion timeout encodings.
> + * Sec 9.7.3 leaves config-space access behavior undefined for 100 ms after
> + * initiating CXL Reset, then limits software to CXL Status2 access until
> + * reset completion, timeout, or error. Wait for the full advertised timeout
> + * so that Control2 is not accessed while the device may still be resetting.
> + */
> +#define CXL_RESET_RRS_WAIT_MS 100
> +#define CXL_RESET_STATUS_POLL_MS 20
> +static const u32 cxl_reset_timeout_ms[] = {
> +	10, 100, 1000, 10000, 100000,
> +};
> +
> +/*
> + * CXL 4.0 section 9.6 permits using the device cache size to determine
> + * a timeout. Use a conservative fixed estimate of 100 ms.
> + */
> +#define CXL_CACHE_WBI_TIMEOUT_US 100000

Hi Srirangan,

How did you derive 100ms is conservative ?
CXL r4.0 9.6 "Cache Management" says SW may use the cache size in DVSEC
CXL Capability2 register to compute the itmeout.
Maybe we can derive the number from Cache Size Unit and Cache Size ?

> +#define CXL_CACHE_WBI_POLL_US 100
> +
> +#define CXL_RESET_CTRL2_CMD_MASK \
> +	(PCI_DVSEC_CXL_INIT_CACHE_WBI | PCI_DVSEC_CXL_INIT_CXL_RST)
> +
> +static int cxl_reset_update_ctrl2(struct pci_dev *pdev, int dvsec,
> +				  u16 set, u16 clear)
> +{
> +	u16 ctrl2;
> +	int rc;
> +
> +	rc = cxl_pci_read_config_word(pdev, dvsec + PCI_DVSEC_CXL_CTRL2, &ctrl2);
> +	if (rc)
> +		return rc;
> +
> +	/*
> +	 * INIT_CACHE_WBI and INIT_CXL_RST are commands. Do not replay a command
> +	 * that remains set in the value read back while updating persistent
> +	 * Control2 state.
> +	 */
> +	ctrl2 &= ~CXL_RESET_CTRL2_CMD_MASK;
> +	ctrl2 &= ~clear;
> +	ctrl2 |= set;
> +
> +	rc = pci_write_config_word(pdev, dvsec + PCI_DVSEC_CXL_CTRL2, ctrl2);
> +	if (rc)
> +		return pcibios_err_to_errno(rc);
> +
> +	return 0;
> +}
> +
> +static int cxl_reset_wait_cache_wbi(struct pci_dev *pdev, int dvsec)
> +{
> +	unsigned long deadline;
> +	u16 status2;
> +	int rc;
> +
> +	rc = cxl_reset_update_ctrl2(pdev, dvsec,
> +				    PCI_DVSEC_CXL_INIT_CACHE_WBI, 0);
> +	if (rc)
> +		return rc;
> +
> +	deadline = jiffies + usecs_to_jiffies(CXL_CACHE_WBI_TIMEOUT_US);
> +	while (time_before(jiffies, deadline)) {
> +		usleep_range(CXL_CACHE_WBI_POLL_US,
> +			     CXL_CACHE_WBI_POLL_US * 2);
> +
> +		rc = cxl_pci_read_config_word(pdev,
> +					      dvsec + PCI_DVSEC_CXL_STATUS2,
> +					      &status2);
> +		if (rc)
> +			return rc;
> +		if (status2 & PCI_DVSEC_CXL_CACHE_INV)
> +			return 0;
> +	}
> +
> +	pci_warn(pdev, "timed out waiting for CXL cache writeback and invalidate\n");
> +	return -ETIMEDOUT;
> +}

CXL r4.0 9.7 "CXL Reset" says the SW writeback is optional, but in commit message
I see you want to make it refuse the case as cxl_bus already does right?

Might want to cite the spec and write down the reason why to do so ?

Best regards,
Richard Cheng.


> +
> +static int cxl_reset_disable_cache(struct pci_dev *pdev, int dvsec, u16 cap)
> +{
> +	int rc;
> +
> +	rc = cxl_reset_update_ctrl2(pdev, dvsec,
> +				    PCI_DVSEC_CXL_DISABLE_CACHING, 0);
> +	if (rc || !(cap & PCI_DVSEC_CXL_CACHE_WBI_CAPABLE))
> +		return rc;
> +
> +	return cxl_reset_wait_cache_wbi(pdev, dvsec);
> +}
> +
> +static int cxl_reset_restore_cache_policy(struct pci_dev *pdev, int dvsec,
> +					  u16 saved_ctrl2)
> +{
> +	int rc;
> +
> +	rc = cxl_reset_update_ctrl2(pdev, dvsec,
> +				    saved_ctrl2 & PCI_DVSEC_CXL_DISABLE_CACHING,
> +				    PCI_DVSEC_CXL_DISABLE_CACHING);
> +	if (rc)
> +		pci_err(pdev, "failed to restore CXL cache policy: %d\n", rc);
> +
> +	return rc;
> +}
> +
> +static int cxl_reset_wait_done(struct pci_dev *pdev, int dvsec, u16 cap)
> +{
> +	unsigned long deadline;
> +	u32 timeout_ms;
> +	u16 status2;
> +	int idx, rc;
> +
> +	idx = FIELD_GET(PCI_DVSEC_CXL_RST_TIMEOUT, cap);
> +	if (idx >= ARRAY_SIZE(cxl_reset_timeout_ms)) {
> +		idx = ARRAY_SIZE(cxl_reset_timeout_ms) - 1;
> +		pci_warn(pdev,
> +			 "unknown CXL reset timeout encoding; using %u ms\n",
> +			 cxl_reset_timeout_ms[idx]);
> +	}
> +
> +	/* Allow one retry after the mandatory 100 ms quiet period. */
> +	timeout_ms = max_t(u32, cxl_reset_timeout_ms[idx],
> +			   CXL_RESET_RRS_WAIT_MS + CXL_RESET_STATUS_POLL_MS);
> +	pci_info(pdev, "Waiting for CXL reset to complete (max wait: %u ms)\n",
> +		 timeout_ms);
> +	msleep(CXL_RESET_RRS_WAIT_MS);
> +	deadline = jiffies + msecs_to_jiffies(timeout_ms -
> +					      CXL_RESET_RRS_WAIT_MS);
> +
> +	for (;;) {
> +		rc = pci_read_config_word(pdev, dvsec + PCI_DVSEC_CXL_STATUS2,
> +					  &status2);
> +		if (rc)
> +			return pcibios_err_to_errno(rc);
> +		if (status2 != U16_MAX) {
> +			if (status2 & PCI_DVSEC_CXL_RST_ERR)
> +				return -EIO;
> +			if (status2 & PCI_DVSEC_CXL_RST_DONE)
> +				return 0;
> +		}
> +
> +		if (time_after_eq(jiffies, deadline)) {
> +			pci_err(pdev, "timed out waiting for CXL reset to complete\n");
> +			return -ETIMEDOUT;
> +		}
> +
> +		msleep(CXL_RESET_STATUS_POLL_MS);
> +	}
> +}
> +
> +static int cxl_clear_memory(struct pci_dev *pdev, int dvsec, bool initiate)
> +{
> +	if (initiate)
> +		return cxl_reset_update_ctrl2(pdev, dvsec,
> +					      PCI_DVSEC_CXL_INIT_CXL_RST |
> +					      PCI_DVSEC_CXL_RST_MEM_CLR_EN,
> +					      0);
> +
> +	return cxl_reset_update_ctrl2(pdev, dvsec, 0,
> +				      PCI_DVSEC_CXL_RST_MEM_CLR_EN);
> +}
> +
> +static int __cxl_reset_execute(struct pci_dev *pdev, int dvsec, u16 cap)
> +{
> +	int rc, rc2;
> +
> +	if (!pci_wait_for_pending_transaction(pdev)) {
> +		pci_err(pdev, "timed out waiting for pending transactions\n");
> +		return -ETIMEDOUT;
> +	}
> +
> +	rc = pci_dev_reset_iommu_prepare(pdev);
> +	if (rc) {
> +		pci_err(pdev, "failed to stop IOMMU for CXL reset: %d\n", rc);
> +		return rc;
> +	}
> +
> +	rc = cxl_clear_memory(pdev, dvsec, true);
> +	if (!rc)
> +		rc = cxl_reset_wait_done(pdev, dvsec, cap);
> +
> +	/* Always clear Memory Clear; successful cleanup must not hide reset failure. */
> +	rc2 = cxl_clear_memory(pdev, dvsec, false);
> +	if (rc2)
> +		pci_err(pdev, "failed to clear CXL Reset Memory Clear: %d\n", rc2);
> +	rc = rc ?: rc2;
> +
> +	pci_dev_reset_iommu_done(pdev);
> +	return rc;
> +}
> +
> +static int cxl_reset_execute(struct pci_dev *pdev, int dvsec, u16 cap)
> +{
> +	u16 saved_ctrl2;
> +	int rc, rc2;
> +
> +	rc = cxl_pci_read_config_word(pdev, dvsec + PCI_DVSEC_CXL_CTRL2,
> +				      &saved_ctrl2);
> +	if (rc)
> +		return rc;
> +
> +	rc = cxl_reset_disable_cache(pdev, dvsec, cap);
> +	if (!rc)
> +		rc = __cxl_reset_execute(pdev, dvsec, cap);
> +	/* Restore cache policy after any attempt to disable caching. */
> +	rc2 = cxl_reset_restore_cache_policy(pdev, dvsec, saved_ctrl2);
> +	return rc ?: rc2;
> +}
> +
> +int cxl_reset_function(struct pci_dev *pdev, bool probe)
> +{
> +	u16 dvsec, cap, ctrl;
> +	int rc;
> +
> +	rc = cxl_pci_device_dvsec(pdev, &dvsec, &cap);
> +	if (rc)
> +		return rc;
> +	if (!(cap & PCI_DVSEC_CXL_CACHE_CAPABLE) ||
> +	    !(cap & PCI_DVSEC_CXL_MEM_CAPABLE) ||
> +	    !(cap & PCI_DVSEC_CXL_RST_CAPABLE) ||
> +	    !(cap & PCI_DVSEC_CXL_RST_MEM_CLR_CAPABLE))
> +		return -ENOTTY;
> +
> +	rc = cxl_pci_read_config_word(pdev, dvsec + PCI_DVSEC_CXL_CTRL, &ctrl);
> +	if (rc)
> +		return rc;
> +	if (!(ctrl & PCI_DVSEC_CXL_CACHE_ENABLE) ||
> +	    !(ctrl & PCI_DVSEC_CXL_MEM_ENABLE))
> +		return -ENOTTY;
> +
> +	if (probe)
> +		return 0;
> +
> +	return cxl_reset_execute(pdev, dvsec, cap);
> +}
> diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
> index ea5126e86f4a..5bfa77fd1d37 100644
> --- a/drivers/pci/pci.h
> +++ b/drivers/pci/pci.h
> @@ -739,9 +739,14 @@ static inline void pci_doe_disconnected(struct pci_dev *pdev) { }
>  #ifdef CONFIG_CXL_RESET
>  void pci_cxl_hdm_cache_init(struct pci_dev *pdev);
>  void pci_cxl_hdm_cache_release(struct pci_dev *pdev);
> +int cxl_reset_function(struct pci_dev *pdev, bool probe);
>  #else
>  static inline void pci_cxl_hdm_cache_init(struct pci_dev *pdev) { }
>  static inline void pci_cxl_hdm_cache_release(struct pci_dev *pdev) { }
> +static inline int cxl_reset_function(struct pci_dev *pdev, bool probe)
> +{
> +	return -ENOTTY;
> +}
>  #endif
>  
>  #ifdef CONFIG_PCI_NPEM
> diff --git a/include/uapi/linux/pci_regs.h b/include/uapi/linux/pci_regs.h
> index ca3e77b72d87..7224857c7b30 100644
> --- a/include/uapi/linux/pci_regs.h
> +++ b/include/uapi/linux/pci_regs.h
> @@ -1352,10 +1352,22 @@
>  #define   PCI_DVSEC_CXL_CACHE_CAPABLE			_BITUL(0)
>  #define   PCI_DVSEC_CXL_MEM_CAPABLE			_BITUL(2)
>  #define   PCI_DVSEC_CXL_HDM_COUNT			__GENMASK(5, 4)
> +#define   PCI_DVSEC_CXL_CACHE_WBI_CAPABLE		_BITUL(6)
>  #define   PCI_DVSEC_CXL_RST_CAPABLE			_BITUL(7)
> +#define   PCI_DVSEC_CXL_RST_TIMEOUT			__GENMASK(10, 8)
>  #define   PCI_DVSEC_CXL_RST_MEM_CLR_CAPABLE		_BITUL(11)
>  #define  PCI_DVSEC_CXL_CTRL				0xC
> +#define   PCI_DVSEC_CXL_CACHE_ENABLE			_BITUL(0)
>  #define   PCI_DVSEC_CXL_MEM_ENABLE			_BITUL(2)
> +#define  PCI_DVSEC_CXL_CTRL2				0x10
> +#define   PCI_DVSEC_CXL_DISABLE_CACHING			_BITUL(0)
> +#define   PCI_DVSEC_CXL_INIT_CACHE_WBI			_BITUL(1)
> +#define   PCI_DVSEC_CXL_INIT_CXL_RST			_BITUL(2)
> +#define   PCI_DVSEC_CXL_RST_MEM_CLR_EN			_BITUL(3)
> +#define  PCI_DVSEC_CXL_STATUS2				0x12
> +#define   PCI_DVSEC_CXL_CACHE_INV			_BITUL(0)
> +#define   PCI_DVSEC_CXL_RST_DONE			_BITUL(1)
> +#define   PCI_DVSEC_CXL_RST_ERR				_BITUL(2)
>  #define  PCI_DVSEC_CXL_RANGE_SIZE_HIGH(i)		(0x18 + (i * 0x10))
>  #define  PCI_DVSEC_CXL_RANGE_SIZE_LOW(i)		(0x1C + (i * 0x10))
>  #define   PCI_DVSEC_CXL_MEM_INFO_VALID			_BITUL(0)
> -- 
> 2.43.0
> 
