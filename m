Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.80
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223297;
	b=Bbzg6QUy5u7/9GPYD1EkG8zyhQkH6rilVXPE9aieWzrRFa7LYQAU38eoa5VLNWYy/eHa
	 Hn8eo9JPoMW95Z7RqamNxhWrAhIhHUAVvBsvICOE1aLjgwoYIsRiFb1bdCyTL0sdzFM0w
	 NxluzlagLvplzwCUf/uUmRiWaEiKBZsOD3kuqOEo87+A6RucM22jCaIhyI2vkgHUvnKjX
	 YUkcDGVC2GRGV31B/fcHvABEG386xz+EoVZy613STJ2Rvf3bbkdThVH26bJNUn6jRQ+aM
	 5pO6mK7oNLfIXrgUXQHyCiCnMXmReuUGfj92rVKvGCQqIhUSK+ddxUcgisH0NJKo7sg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223297;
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
	bh=E/pfVcjNu08TvU+u8ndqYtfPNQUwBkllAwAdBzUHttQ=;
	b=KWsXjQQDoaTUq3u7tvP7Z1MunZYnle70N4GCoS/kAI8w/2fgvupPUW26OyNtlT9MhkEN
	 1lnor6WLFV25oBzLUF4ZGsUIInsqoKWcj0g/wm6dixRTEhKqiBjEecGRmRIMpbBtLziNT
	 TW++acUQEsNhqnEjBrcEH7acgPmllL0EEClH57GDKLmy/H0plgQoQlDH9pJ5n4ujcs+wf
	 gxDUkErcaMsv+btgnz3W66863jg5Qeak1xqdTuVNjWluQNpVwCu7g1fm3mtNNJ1g4n8d2
	 qQA2p8abyVncEaKYYa6hRWIKTL6YXTptERvAmBqrwpUEME3I8Hc1sWf6m1hpUTm+3jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=q+X24crv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.80
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11020080.outbound.protection.outlook.com [52.101.228.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35752606A32E;
	Wed,  2 Dec 2026 14:54:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35752606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=q+X24crv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oUW5FYhcDznosGoGH4cyln0rvLjwfb0jC0H4Pg60W2z9CB4NQC3w/AO3DndID1hY5wWS9068zQHc5aKLmjMSfaFkPW7ntOGv9hpMgajBJRD8zBllFCkYKhbpZkG+uVovePNqH5lAxfWxImVi5ZEm3myAupy0pu2yrvZV+Y6gC0SIAsnGgT2ILw+ap4QdV42yqdxv1GbzMgDiqy39gIHlOi8bohmeBKn40LpunyP2Lzy/AQ5bmuY9sPi6dkca6iU9XEOkQZ4LyncRXt2svAqXvJhxNfYVrbSfKx5nOruwaD/JSclFsIFEQnNkx2Hc03KNjszR9EszPLCWCTBmZTLbDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E/pfVcjNu08TvU+u8ndqYtfPNQUwBkllAwAdBzUHttQ=;
 b=UEV+qvUwx6bHTLagIt+dLBtpRhEz93HZ1w8yEPYqv2hIohrmP3twiBPFqmrAu3IeN2yllXb75EthsNsARMYn+eDf58x9K5iCXkDCwJjIauFo2T3bA3d2Gs1IUof7Vz5/Mf02RqyQdi7uffdMbyikV+SOPxGlZMCZ+Ic9SDYNDlGSlsm8GbP8dmzyUgUMPg0HFYIwaaNgk/YSb5IlzNSl5WQeEnqNsILrJEloOU91LfHzUfk5MDw5XBDwFu7m3sqqYVbZBr5bl1g8k9bGHdkqQ4nbA4HUrj3RoxuNyv2HvMn14rKIgXvFn3yExoVFz4YEEH535UZ6tX0/K8OQ/RtizQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E/pfVcjNu08TvU+u8ndqYtfPNQUwBkllAwAdBzUHttQ=;
 b=q+X24crvoy2+3sj4p3iqMovedUOsrWWtURa/Jsxp4wOW9nNtiDhQEicNdkciCFA15UsNSUHSBmA6bQAQOcBZlvm5+UCRrwtR7rmFjTtNs69uSZueeOt5wnR1uBGfMNWu0m53tobsf2RFjs6K+pmw52EpJLTG/c6g3v+zc28YWqw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by OSOP286MB3907.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:2ed::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 14:54:53 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 14:54:53 +0000
Date: Wed, 2 Dec 2026 23:54:51 +0900
From: Koichiro Den <den@valinux.co.jp>
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: linux-pci@vger.kernel.org, 
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
	linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH] PCI: rcar-gen4: Set SRIS mode in
 rcar_gen4_pcie_common_init()
Message-ID: <aw_hWjIxZp3WoNhw@z790sl>
References: <20261129154135.277882-1-marek.vasut+renesas@mailbox.org>
 <aw0wuZd7GEyuH6R1@z790sl>
 <acc0d399-cb0f-4dc0-833f-ec64315266aa@mailbox.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <acc0d399-cb0f-4dc0-833f-ec64315266aa@mailbox.org>
X-ClientProxiedBy: TYCP286CA0086.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b3::12) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:325::11)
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
X-MS-TrafficTypeDiagnostic: TY7P286MB6866:EE_|OSOP286MB3907:EE_
X-MS-Office365-Filtering-Correlation-Id: 46ca2cc7-1bcd-4467-d5eb-08df508438d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|10070799003|7416014|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261022115727099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261009223027099003|4143699003|5023799004|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	IziQDvZsKv7iVHmQNLkCQ2pVzIEJEXOvxikFZpmz0Zn3l/CEn4k5iiCnKMc8OkbiPbkcxh93+fgu1AMw/qjtAN5pvdxxWTe0dIT8plx3NHSQzOnU6gCZqZ4eew2IqDric3GPN83RlT6xqk/pTyuzSeji9mu0XGwZ6tRN9TJnfgVZ7mAhh6x0V4eZ2wp1wCYf4ZQ2EQ9Y2V84BiT/IlbO8QViB8H4mMSY7cpFqsEO+/Y6b5+BD/OFhpbUT2TgDfosotCWZ/a64HJ67lQoWymG/iAqfbZyCkDoR45YHMK30sYkFm8qrlufupSlUhnEDQtuvsrZQVMZaFKZb2rlxyccZYCUTWybMEhQeh4SRQ9DbsniFutLFs22aZ9Xr+qV4kOMc4AgJDAmbOofSfrt14S1qR/2c7kgTEFGmB9rqeLuYP93yAgvEFoABLgEa4e8J3EMa89U9xyzt/JrWX5PbO2xbiPyJYpKylVG0cVpxdaDwhMP4hl1qQ0gPZEMBtYasmHUMWan7dkjJri7qSeGVqdMryxzEtZcqtpzOREBLweuQFyeLyG7Ygn5RT0sdTro8auM8R6bGoIZOQsHfjIrSw8VCuCqNYvLEFQlCCF4DsTH8Ifa6jCxZz/c3T6zarpi+fczmsenXoLBnLvPjqVElEJixEdMgFk1rj8oRYdZv8iJDPM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261022115727099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261009223027099003)(4143699003)(5023799004)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?aXzNO84bj/BTRcHZANTrWpEhDmaX090hFL6yqbMdHmAXtt3v06izkn1YkwC1?=
 =?us-ascii?Q?GqBi0JkPp0+lzmpFjz3ppSI0Qg9zprFymg7ZdRMqcem9lMhxncc2DlOnrBZ3?=
 =?us-ascii?Q?kJzwbRk59MWJO+eo6/2OuW/BZF4CKWVbFNFCBY8roEX2ML6yRpAvqZh2IgJx?=
 =?us-ascii?Q?VHPTRawE6cXHa25Va33EmBwhvTzrSCzlXFqL2FcQZeGiKDLCh2C+ksQ7iJR8?=
 =?us-ascii?Q?evNI8+MCR1mZP4Xvh8uIciS1B9TLHY6KirhpLyWTqBK0Z8trEGa7dOHBCnXv?=
 =?us-ascii?Q?jV6F5ZSr1A4YwWiLnyfKoDfpigAW++I4jch9ue07chyxkkEt5K2lUGovBG3d?=
 =?us-ascii?Q?w7AXaht/Rz1EJBWhV29oo6uTjawntLlhhscElC1vd3fdeLURvwO9FbEqdpfB?=
 =?us-ascii?Q?KrxzwreUHFMuN9+6vnc/dvTJ/Fz7yiCQzFVVEw1j3sbfO4GH/NlNtIEwQPPC?=
 =?us-ascii?Q?IK0Sp1AP0Y/2EMp/ECp2JNKoBzxlLrHzPrsL+8WGPIZXaiQl9r5LiZjT6az5?=
 =?us-ascii?Q?Moe75IHPYteRuoxt6nk1JaWtDOV+rFxxntPlTVwCIHdTLlUJ91Khs5XmEqdT?=
 =?us-ascii?Q?DxokFmcWWjaI+E4nQKW55bduM95vff6Q8uz6qb/dZJVWx0+43sMpSpUxH15L?=
 =?us-ascii?Q?laWZSGfLkotAcJyQ9Wb1P+6pGdzIc9K4mR3XqWmMFk74XpibliNR7GvusDRs?=
 =?us-ascii?Q?8zVY/swOqqccXOGpF4FQSEmVH/EamfN7bfqD/L/7VN6Y5Ibl2ENIIMMluoOs?=
 =?us-ascii?Q?Qn7L3I32UqOfijpBUk5vZtr1sbgWIAF8tV0U5lmzBuSpChGPOVFb+5a7yN9D?=
 =?us-ascii?Q?1Ynt/BvJUhgLE0yVK74RVJg8PHH+vPDq05Babt31Eil12NAxbWc8a6mPfnYR?=
 =?us-ascii?Q?e6/ArvRIkfzCZ3OqWAlSBVozzqJe3w3/yc6qolK5F2KMDptJq5AAvcEfpc51?=
 =?us-ascii?Q?8UzfxTio/u3LgZ07iNNKr0VJY7+VWUBkTBMVo+dXXGc6E5XwWO/u54aJPcPm?=
 =?us-ascii?Q?s9NNKkbBry0H+vIb49SVVc5gH9cla2HD1bgitgBOibIct8yQpvXfQlp2ypZj?=
 =?us-ascii?Q?9rsKgjs4EX0AKcgXEyb1CiyxPK3R6xU607q372eRILMLV7Y7jJgZJtT+HzRa?=
 =?us-ascii?Q?9L0SytngPKp33qezj+m67Ui+A48O1w34kG0IQhqRU2W0UK/5GiOC2MR/0gKR?=
 =?us-ascii?Q?kBymmGKj/zavT6c21VGfNuigxKVkZe3BToXL64A5lxcmyYALQ9YuPTQw5vy+?=
 =?us-ascii?Q?B//Zs/xZtr3JMPqug1yxbGsHnh9BMS5DBw6EvGTZc3aI5q19JeiRU+31RIBy?=
 =?us-ascii?Q?ryiJKGaO8p9ROwgwQNWNoq3qgyeYHlV4T4eyZGigRND5oRuVw9yo68xZ9Zbh?=
 =?us-ascii?Q?aE9yHJ0ZUb/zk9vQQggVhudD55XiPhuq9q/e3E7x56GdGG8FVFCmFiyRBJTw?=
 =?us-ascii?Q?1zYZszKZWO7NYlUlPpsID1eA5dCLeTQ3zYtfyfiN4IAtMb3yISnkj9E5+dUT?=
 =?us-ascii?Q?FPwyJU5VAXwln5H7h8k3qY8Nfh7DhBgYzT5OLm4d5CzClDR2Vd0kvQyw4lMj?=
 =?us-ascii?Q?znc3EJG++V0Jk1Bi7altTg09ZLpurDUFkk6VJofIEOxnAS4/umwMYzZOWnhE?=
 =?us-ascii?Q?2I+AfUyzEeiJf3St/S5NKYJCuk/4fPKzkFf4w7/mBF/nOqRH1mKRTuqaOk93?=
 =?us-ascii?Q?Xt967etMLKCyV/+FaKjOEWFkfoBoYXBafjz/kabOL9DPt+U6PqmuQ0CxQOEZ?=
 =?us-ascii?Q?pVu73Sexp62pEt3EBzqoWGoHRH9fMDFnPW8z7m5K9ociirrl8K9n?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 46ca2cc7-1bcd-4467-d5eb-08df508438d5
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:54:53.0121
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: b3PpmYbh0PdPTpaUP/ocy5e180ugTMbF8EgydwoTm4FAMTRsrLaZ5AHlcWg38y2QMoBJoHa1r/KF2JIEkdwmqg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSOP286MB3907

On Wed, Dec 02, 2026 at 04:10:57AM +0100, Marek Vasut wrote:
> On 11/30/26 9:34 AM, Koichiro Den wrote:
> > Hi Marek, thanks for informing me via cc.
> 
> Hello Den-san, gladly, thank you for your good feedback.
> 
> > On Sun, Nov 29, 2026 at 04:40:52PM +0100, Marek Vasut wrote:
> > > Except for R-Car S4 variant of this controller, all other variants of
> > > this PCIe controller set PCIEMSR0 APP_SRIS_MODE bit as part of their
> > > .link_up callback. Simplify this, introduce .sris_mode flag in driver
> >    ^^^^^^^^
> > nit: is this a typo for .ltssm_control?
> 
> This should have been .start_link , which yes, invokes ->ltssm_control .
> 
> > > data and set it for all but R-Car S4 controller, and then set PCIEMSR0
> > > APP_SRIS_MODE bit based on this flag in rcar_gen4_pcie_common_init()
> > > already. Removes one read-modify-write round. No functional change.
> > 
> > For R-Car Gen5 PCIe4, is this really no functional change? If not, would it be
> > better to split the Gen5 change into a separate patch?
> Looking at the input from Niklas, I think this entire patch will be
> superseded by something even better.

Since I believe this was meant as a clean-up, I agree we can wait for the
generic binding to settle. Thanks!

P.S. Just thinking out loud about S4 and Niklas's RFC v2...
As you might remember, I've got two Spiders connected at a remote site, one as
RC and the other as EP. Going by the schematic (around R377/R378 marked "Do not
stuff"), I'd expect each board to use its own REFCLK in the stock configuration.
The link still comes up with the S4 driver effectively following the "Common
REFCLK" branch in Figure 104.5 of the S4 UM. The same figure shows a single
"Separate REFCLK" branch for both SRNS and SRIS. The host can supply REFCLK at
the OcuLink connector (pls see c588e1c9846b for the GPIO control). Since a
different endpoint may use that clock, I'd imagine we'd leave refclk-mode
unspecified in the stock Spider host DTS with the binding as proposed in v2.

Best regards,
Koichiro Den

> 
> -- 
> Best regards,
> Marek Vasut
