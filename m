Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796400145;
	b=Y0gTfDpKb4ysFw6sz4hoPhdLvbEEz5uUHVSN5ULEiemZliPgL5ZRnJUnA+E18JL31QUA
	 vfPv5x2GBDY2KmJHkWEFZuh3eDhnFM9o/NsJXRtle4fDt/bZWUY2q5HBj/m8TEqCTUmvf
	 GdoiHyGZasmneIYmrJVvSsQ03J3RvzfzmeuoygrPZ+nCUvPYtXSOisKVNQg7vGI5PLUxN
	 jBySoiXEJjoVbwWt6guovYz/+nWnoG0s//4GL0OOc+hCf0oKqtlkXHGUfZY7uTYiiiHsq
	 p8OUmiVhpDspCRtrt7zHsI+PKTR6j2Uc4CFFv7BO101QtcbYWLK+ElyyNT1/yBPiuGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400145;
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
	bh=dmnb6i38UK5L0p8giBG3IPp9U8Nn5M+r/8Iajx0uIQU=;
	b=bRpWavCzEGYDc9vEMm8F1H+ZpyT333nTrFKr3qFrJWpXWNDXxAXn9j2hXZBH8MTETot/
	 2ceXsQAqY2GMI7c+jJxXy4GYP7QkQlwiuuRZdJMsnc+1YeXrEo30ueTqtr0e7Y7KdULh2
	 J/R1K8ZvBaBpAW1PIcdjne2lHwViSYr/aO7pWwkP494rDw6uwMtMuW2q2rzlpalJBhiWZ
	 KGgjqnPROpUCvv3tNJn7d09O8tCujKNscbLWO8K29ajZ4yIeA5LJF+igkfrU8fKQMRduk
	 JzrGmuU4Z5aDY7WLJcSqB23L8/RA6DZ6qCSbVsCNg7zucGE80plmlFXvE1GjDCma11w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bfqoX3jJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.36
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012036.outbound.protection.outlook.com [52.101.48.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF3C4606A33F;
	Fri,  4 Dec 2026 16:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF3C4606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bfqoX3jJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v2Ig6CEvnzGP+Wx6w5qdIPgh7r9+B0nvMv1KsHSx5Hou6Zn0uuWk9fiM+QJojcu4YNIVOtyasUPyn9x9b/kfN59M7CD2QrGvFyWChYIrKTELgrLlG1NQQQSJ8PsvT7ngypRKITPdbljhXafjzklWMlgUDbegT0mBQNqXDYUL9oC6g5Mb81Je2IDsQ+iwiq3TTDjoLotTARf6mwaIDbOGL8Uwg+PXqBpxHw7tHKYttv8ZvDGHzPolC2M97qbLa5SWikIZ2t347gNHa7QnEAuKO5cJ4MWfgZWj+TNT1HUEsJUB1RW1K4sjuZ7Q5fwfGeOOeK2REq6/hjnZ/jZvmYsnLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dmnb6i38UK5L0p8giBG3IPp9U8Nn5M+r/8Iajx0uIQU=;
 b=T6e4yxGOZB1QUOaS97LcR3vf5zDQdbmmChgf2arMUZs3QWZKen5AefSZsliD6erh8/BD/owqsU0W2Vuuj4Rl6CTbMOjHBHQ0nNG9VTONCHZy9+8ZtdRerC/gEDFgQJzjmYU+GLgBJy1fSvWAGbN3P0MTPhvZ9WMWXkz1sJlSpjock+JkKP3XgHXslMQEAPJ7c8UsflGhfInk01xOsPkssbW0IqPSGS2WWQafyAnKQXZmlbLZ93UK3ZvrzYlcC7gE+c4HDn5H1Bn5Ifx4zXqhQj45SrAQncdBhB3RGEF2eh44vVmL/0kMQbHG8u+/6lUG0CqddbD4uGm3IXdYfDLTNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dmnb6i38UK5L0p8giBG3IPp9U8Nn5M+r/8Iajx0uIQU=;
 b=bfqoX3jJtElJKmsI5iUkTFl/tDdxbfFIYCSVLWsN9vMU+KjB9UttoVg6ILanRwcuXDTKkAXojO7TCOBAZ0MKe0ENOLREqVamOIETxahd9kuKXLekkFLeYdxrU8DCkxMgT1eU1p3NFKPCVQ55jDUsCs1UEACwjgCxB5+lFjNwCHI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from EAYPR12MB923140.namprd12.prod.outlook.com
 (2603:10b6:303:2fd::15) by DS0PR12MB999264.namprd12.prod.outlook.com
 (2603:10b6:8:42e::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 16:02:20 +0000
Received: from EAYPR12MB923140.namprd12.prod.outlook.com
 ([fe80::b986:8b81:beda:c167]) by EAYPR12MB923140.namprd12.prod.outlook.com
 ([fe80::b986:8b81:beda:c167%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 16:02:20 +0000
Date: Fri, 4 Dec 2026 11:02:04 -0500
From: Yazen Ghannam <yazen.ghannam@amd.com>
To: Anthony Pighin <anthony.pighin@nokia.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org,
	x86@kernel.org, linux-kernel@vger.kernel.org,
	Mario Limonciello <mario.limonciello@amd.com>,
	David Laight <david.laight.linux@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] x86/PCI: Work around AMD erratum #1146 on Family
 17h root ports
Message-ID: <20261204160204.GA1054818@yaz-khff2.amd.com>
References: <20261203145647.707695-1-anthony.pighin@nokia.com>
 <20261203145647.707695-2-anthony.pighin@nokia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203145647.707695-2-anthony.pighin@nokia.com>
X-ClientProxiedBy: BN9PR03CA0524.namprd03.prod.outlook.com
 (2603:10b6:408:131::19) To EAYPR12MB923140.namprd12.prod.outlook.com
 (2603:10b6:303:2fd::15)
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
X-MS-TrafficTypeDiagnostic: EAYPR12MB923140:EE_|DS0PR12MB999264:EE_
X-MS-Office365-Filtering-Correlation-Id: be774fc9-5f40-4315-33cc-08df521ffa3a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|4143699003|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261021123027099003|261102123227099003|261102124527099003|261022113327099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	s5Hbn2TjbkUUtYpfurMPYcpp+qvVdbf8+HNB27vlFtPwBmv0uKFKne7bk2zV+AoQRUUS685i4Q3jzY0Ra7+JTHdMXuXLGu+ME6eYlBbT7uhvMZAPoBOjFq2ENd7Hjn4eJQ0v1HYaqg3xeqNk+ROESquociKVxy+/Pq0ZsLsTJsGnUxH0q4ivlcCf26zIB+uBR+xbOqzg20pnp3wsli8YGOeBJoNsxkkTTKpCS/NUEgcvqs3uDiE7o6coQjR1pDITfKgaIqRFW/dMh6SCKBU+Pf1t6IUAtStUyLd+nuSYyuZuzVX3UZZzl5EXKJsVhQ1uT5m4V+O2e8/e+N/QUfpjClIZCEak4nde8Xp2nwnTQEwzsOxxt/02lI6fiyQUxwq7MVl6dgyPIle8ihPtKk3rONIkwWru4sbu1fRzhv9F0RLgXDGYc6XAEm+B+06QHH0EU0gWOa+cZQex447dsN9sov5i7zd76lGkELo392IyOtIPfyAW5CF2/E2eI9K3fRBH2cK89XfhD5H6fcKZcPavtjdA3AHrHT09b7U0/+vBER2FvI9A2uk8AlEeMQ94z18+gRPou85LSniXaRL6WzLtDscu37oN71T9hTVsd9emz7k30esLiuXqn0p22hZ8P1h0
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:EAYPR12MB923140.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(4143699003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261102124527099003)(261022113327099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/e9bA/sl1pKNXbpxmuGZkthUuNmJg1qdJs3TkshQsKXEEs0DzBAxtRPqCT3F?=
 =?us-ascii?Q?7mtzfWV50CYqZmSqjWvjsPrYP3i/PXOyI5M1kZUe6IcGR6XoOUJEtxmei6Lg?=
 =?us-ascii?Q?8rXxZ9j5s+EnQVXNTnjrDZ1tyXjTtA5LUyxzPDSwV2Exvv9TaoeECf3Vljop?=
 =?us-ascii?Q?qLNnI7LezPEmA5vuuLa1A9vPtNwxcYzarPR/njNWjQBrlkO2ZfEEcqavrnyu?=
 =?us-ascii?Q?GE4CYbLNEwXi/Al+owFxhDLMacIy+mHzp5ncggpWd/XoKm5eg+ZfdaPhWe/A?=
 =?us-ascii?Q?g+24bRIygW99ZevQkXNI4Z8l1/j9aTo/NlT0eeEtaBJ9T4SwmgfSSGtxe7+P?=
 =?us-ascii?Q?5U/7qfYDcqOGh3vlAP6i+oD1BAUJnWkIEgt3qQvqEAIwTN4DAwkW0qIyVoAN?=
 =?us-ascii?Q?z5DXPZD959gIfAkeb3HBe2JB2PxAttyJEJYntNk8OKYgJZs/Ssqqqh4PuJfz?=
 =?us-ascii?Q?bV4JVMdWUNVmiPT9ANR0LIoOJY3vSHN17Gjq5Bp6jsFxrBybw+FJJio34NoF?=
 =?us-ascii?Q?HfM5ZoTieupK7cdmezP/X1NjD5t2fLPPu+J1hqpxRjUNGkQgnpfYjVmzEJ6s?=
 =?us-ascii?Q?mKv/iwhvd4eyGsf6F6uHMT0zfObX53bXMyBLvvKFxKMj8ClkxwVvq0SytYhB?=
 =?us-ascii?Q?t0CkyFs7Ap9T4FNUnnfz3o2Zd3vgvw/dJbadSN7HzJMc53iG/fPxqNB4yfZ1?=
 =?us-ascii?Q?6VEFBpkrymNY3YY0kpWRH7Y1Sjk5RLxC7yNhLUNmhsTmio6/G/aDQomhS5z/?=
 =?us-ascii?Q?AQ7a55lF5+Oqg0zX7tQYpFR+CHKdPcc96u9mrptMlHOfTgauNF0KeAlsCe8m?=
 =?us-ascii?Q?lHD5yJgZAl6RqexhyWalidkr0IvgApAzDQKFD+nYHgZL33EJBWaMlHtcmIjz?=
 =?us-ascii?Q?nf35Bwk5DZ4HpBmAYvnJ6k3AlDo8KUyQy4X3M/+hIxiTf1YM/0NWWc67p+Y8?=
 =?us-ascii?Q?KBl5TDTrz/L3h/flMlJn+0Z36y+NvpvpoZw+wRTrVD5zceXNFmiv3zxhyph1?=
 =?us-ascii?Q?mrBYPYgfBif94tgKHaZwcryDeqDa5Wk0nEcDpRxjp/gq+wj0lKGXxhr+dWSv?=
 =?us-ascii?Q?1JNFV/uPEQzvzLkNfixZvFL0cvk4pPF0XP3pJLjVkWXIURFeUoX2b5ADi2Wt?=
 =?us-ascii?Q?DEzKYK19n79xys/ih1D9VIKf5A6wLlOVbqN9yfegUGPOrbITqFrV6OsY73Z+?=
 =?us-ascii?Q?7abKwbriqt+rgUQHPUX6M6josP67/w8EnvIFQz54FQkFoBXUV5Pu0OdQtHVx?=
 =?us-ascii?Q?tL2++JG21DQtj1ufcAweHY71nj8yvyTEOlC4Z1ozuCD87D0PBmdp5akBsbj4?=
 =?us-ascii?Q?K359NHTZ5GCcFIZ2eG5DLA9oe9UXObiyugT+qw1HZ08r2NI31SZ0tfgVhTWB?=
 =?us-ascii?Q?43mVlB1Oma7XCfy4YkaCI0DA/LjnzJLFimTZ11vizdVHUhF56Mcg/flvg5Fp?=
 =?us-ascii?Q?H/6ykjSHXVqB3s2gpSqR3Bt1R4yPQm9hrLmiVqv2q4y3aHSNaNj0ryPPtQjM?=
 =?us-ascii?Q?hmcxm4JQXIvP+Lza03eTPUyBVGpg3atxUj8bP/sYwMK5GvbnZpXNdotzZEDW?=
 =?us-ascii?Q?hsXIBJS6fwYnrFTzxYBnzfaGaAjaQ3RyD6QHzvIllOCDynlr+Iu4M6StOi5J?=
 =?us-ascii?Q?q9PkDAx4ik9NCchxDaPQceD1ViFRw0smCijymrqoEZY00/ZyCoh6UDErB6kf?=
 =?us-ascii?Q?3/9oj4SuChb0vtRU5u9eSh/Ct+zIXd275yWfcQIwAv/jPCBI?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: be774fc9-5f40-4315-33cc-08df521ffa3a
X-MS-Exchange-CrossTenant-AuthSource: EAYPR12MB923140.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:02:20.6813
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IWHEWYkwq06TOGLP12nLy1WjO7ecQGZobbTHE/o6maKdO6Umg8bjItnM/ffB4pXBsul/zmzO02ZupGo85ZMdOw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB999264

On Thu, Dec 03, 2026 at 09:56:46AM -0500, Anthony Pighin wrote:
> AMD Family 17h Models 00h-0Fh processors are affected by erratum #1146,
> "PCIe DPC RP PIO Error Reporting May Not Function Correctly". The RP PIO
> SysError register in the DPC Extended Capability has inverted enable
> bits, so its zero reset value enables System Error reporting of RP PIO
> errors on every root port, and the processor may mishandle such a System
> Error. No fix is planned. The documented workaround is to program bits
> [18:0] of the register to 0x7_0707.
> 
> With the register at zero, a config read to a root port whose link is
> down (e.g. after Link Disable or during an endpoint reset) completes
> with an RP PIO error that is escalated even when all RP PIO errors are
> masked. When that coincides with MMIO to an endpoint behind another root

"...even when...masked"

This refers to "RP PIO Mask Register", correct? Can you please share the
value from your system?

I'm trying to reproduce this behavior, and so far the masking prevents
escalation.

So I just want to make sure the commit message is accurate.

> port of the same PCIe controller, the system takes a data fabric sync
> flood and resets. With the workaround, the same reads return all-ones
> and are logged by AER as Advisory Non-Fatal errors.
> 
> Apply the workaround to affected root ports that implement the DPC RP
> Extensions, at enumeration and on resume, since the DPC state saved
> across suspend does not include this register.
> 
> Link: https://docs.amd.com/v/u/en-US/55449-PUB-1.21
> Cc: stable@vger.kernel.org
> Signed-off-by: Anthony Pighin <anthony.pighin@nokia.com>
> ---
>  arch/x86/pci/fixup.c | 24 ++++++++++++++++++++++++
>  1 file changed, 24 insertions(+)
> 
> diff --git a/arch/x86/pci/fixup.c b/arch/x86/pci/fixup.c
> index 795d81c7a4de..d8ea0e5292ae 100644
> --- a/arch/x86/pci/fixup.c
> +++ b/arch/x86/pci/fixup.c
> @@ -1180,3 +1180,27 @@ static void quirk_tuxeo_rp_d3(struct pci_dev *pdev)
>  }
>  DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x1502, quirk_tuxeo_rp_d3);
>  #endif /* CONFIG_SUSPEND */
> +
> +/*
> + * AMD erratum #1146 (Family 17h Models 00h-0Fh Revision Guide 55449). The
> + * DPC RP PIO SysError register has inverted enable bits, so its zero reset
> + * value escalates Root Port PIO errors to a System Error that the processor
> + * may mishandle. Write the documented value to disable the escalation.
> + */

Question for the maintainers: should these details be left to the commit
message rather than code comments?

> +static void quirk_amd_dpc_rp_pio_syserror(struct pci_dev *dev)
> +{
> +	u16 dpc, val;
> +
> +	dpc = pci_find_ext_capability(dev, PCI_EXT_CAP_ID_DPC);
> +	if (!dpc)
> +		return;
> +
> +	pci_read_config_word(dev, dpc + PCI_EXP_DPC_CAP, &val);
> +	if (!(val & PCI_EXP_DPC_CAP_RP_EXT))
> +		return;
> +
> +	pci_write_config_dword(dev, dpc + PCI_EXP_DPC_RP_PIO_SYSERROR, 0x00070707);
> +	pci_info(dev, "AMD erratum #1146: disable DPC RP PIO System Error escalation\n");
> +}
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_AMD, 0x1453, quirk_amd_dpc_rp_pio_syserror);
> +DECLARE_PCI_FIXUP_RESUME_EARLY(PCI_VENDOR_ID_AMD, 0x1453, quirk_amd_dpc_rp_pio_syserror);
> -- 

Otherwise, looks good to me.

Reviewed-by: Yazen Ghannam <yazen.ghannam@amd.com>

Thanks,
Yazen

