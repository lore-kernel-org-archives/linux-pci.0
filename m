Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.98
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796037297;
	b=xokSdfcih76BF8n6vGlTloqGvCbjKCPKFxJaWqu6YY57627vKDFxy2X6dZs9I0fgG87G
	 JTp1y2mOD6MS2//iSCsv+2jRRuHukIFfF61X554/8VEDzmnBYrePFkS3PxJFsPWzgru33
	 4Y8KlQCp/L6l2oz0NWvLg6sxJdwNPrwoq5EYs80nQGgczCUR+YH4P8XYLJSa/7KOArPLs
	 nN/YQO4rOG7+F1UNhIICzKxW3djB9qSqIJ3GGyAH4wWvPPc4B2ZZxJJzw4eum2MaYb6V3
	 uM7Ji0wy3HG8+tu+bKYi8VJ+YFtvI6yI+ZDNsZIjvrQKkJEPcryi5A7ahFX0e5dTZww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037297;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=/lE3IEhEAU+Lb2gro9JL/JoI1M61IYuPYLuu9q3T5gM=;
	b=f/NPPItEkCQ+EcrJrpCgx+vOP0i/6WsNpL2k2a5t+4nQ5hGIpkfPnhJME0vjlHAb1J2T
	 pYd9mVmF0wMqVM8VB+xJOc2xajeZ5prv0f0smsK/2EPetDbiDUL9mpiPvsrci72BAL2oR
	 QQuHB+v0vEOerfWlTYYx85nDglKiNTPTln9I0NBTornquJ1K7+AIGlbXrs5FgeMIX6aJz
	 hjo9khLYAfx55Gc4QTmVVszLxN22GNGu6MgeHwSeaTd7ZAc4P6oGvUKEg+vUSLnPwcu1p
	 KvlrqOI4/01yoQYWccxVZlu6OWt/io6yXFw23e57GsOrlhSAi3MpIsj0b7zBKbUuNvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=sONaLthJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.98
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11021098.outbound.protection.outlook.com [52.101.125.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E97606A320;
	Mon, 30 Nov 2026 11:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50E97606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=sONaLthJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XwpAgE7u/zisf9vjCBKzKz3pHuQfKnn/9+06sziwr2SJExomSm/rTfiIDZSO88wm5uUFfAkHaXA4cCfkHSCK34lxQUDladZ4fAgsnd5D2vOJxKQt2HI6nQiE8xsaoM+0OnZJD0mifl6uEQQO7gvdBP4KVCXUtTGePh7uaeOnCPXLaiy7a5T5A5WmqrjZzDSbwnwSqFiUwh/tcIHRxqbAxdFc3jCVc2oRPB/iUdWTfLpK6ELjGFjvl9LO2cDrRha+4y0wZ5SCnZJaRiR+C/QZmRM0CpVh8K2S7MT43frTzj19hEKysueatQ38Jm+L6cwVdfSmE2upZ4CxqNcemWYNBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/lE3IEhEAU+Lb2gro9JL/JoI1M61IYuPYLuu9q3T5gM=;
 b=bopOz4mNhcGA1dHV7P0XjOSDigy4zgeZOIUo1N8Q88O0bRXZDaZPYgy0dHIEJbYlHdFhiZwF8kPxi/EVpOmqaX1FZyH8/hgJfwYDCYGcrlpHeTS4hRR1Jc48g6s/aBM9+Y+zdAQZfcijMiUw2iw3BNXVYexyELuf4LuHigIxOXnmTSmk+EakAUinte8y+90vt7agnwpoLBbmg1O6ENPLVPqKe3GbSAQCMtvvg2eJzoeTRq9jNlk5yfZb8yP/gANtJofpxZalPQTshqmFpycjtNnEtWqwJiK6qpsFMag9WlUCkyhK0ROCLD+CPbveMnfvGVJy8vq+OmVWV8q7YXG7NQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/lE3IEhEAU+Lb2gro9JL/JoI1M61IYuPYLuu9q3T5gM=;
 b=sONaLthJp1juBCjvNvNMReEC1xFwiR3DsT0VfnYpqGcb09qmmYduegu4/RSBNY1jS2wCLckeBVpv/6RlrNDHDVGuCW3TYQ/F1Zx3H7yzTvPpgicNXTDEgxn2YeyMrNhs1fzz584ePtNb+j53IKsb2GIy9jmDscDZ7tCiVbGUrfc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TY3P286MB2999.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:318::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 11:14:52 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 11:14:52 +0000
Date: Mon, 30 Nov 2026 20:14:50 +0900
From: Koichiro Den <den@valinux.co.jp>
To: Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: linux-pci@vger.kernel.org, 
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
	linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH] PCI: rcar-gen4: Use maximum link width from driver data
Message-ID: <aw1U2PGV_BPVb_j1@z790sl>
References: <20261129154412.278616-1-marek.vasut+renesas@mailbox.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261129154412.278616-1-marek.vasut+renesas@mailbox.org>
X-ClientProxiedBy: TY6P301CA0016.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:3bf::12) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: TY7P286MB6866:EE_|TY3P286MB2999:EE_
X-MS-Office365-Filtering-Correlation-Id: 978a5ac7-a3dc-4459-adff-08df4ed3279e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|10070799003|7416014|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022115727099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|18002099003|22082099003|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info:
	n7xuaJr4kJmb9OFU5IVNtsOiUXSCnyUj4wvOCBCwt15fcDalCzB/O2z1HGwGbT9Qf9+VKxjUDnn+m8CGkxQc9q4pE2xokbnx7VQg0ZP7CFmXcs6YWr+O+ihkwXZ5XVvtTCoJYfbHmyqaBER9aTiPYrkCvyILXAG4upvwN1i6VFhf5IuQJxR8xiPY2TdwyP+ld1/VZGPh0mP8n26WMnFmD7MFk4l2bi3qqGTHdNw91M3/ISzFV39HeSRVaNjvR65b7Ie1FN7s3d20640dM4wXa/25dFwrj53fxjRuKViDL7eXmtFFDLDsrPd+YF2pAvx6Q03ouDNJ0FPQ4ZFUvC9WxWA3bsGyMjAD4mmh8J4sAIHwDBH9c/k6ub4I7f/br6+XYMrevQtHudH+lecEQ/wGfREBQSV6i6x5XytwyMUIXHlV/0UcH0Yw17zc7y1zoMcrMEwbZWXdEukst0d+slBRa4OIoAbvA2zExM2rVeXlb/AKMHfyQ/PcAZ3B0t0/KomQeWQ2YIcRXAJT/Wh0AVEufslNFvw89Jz8Xxwf0ObYPIPBzIBwGgLya58lJpuayGfOxvvw8ADtQtCbh1B4ce+tclwCT6Sm0bmohlfoyPYgjv4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022115727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(5023799004)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NWVsQ3VaV2tyWXhqbWMwWG9uODZYWHBKUkNGOE02U2d4bnRMYzVEcXg2MVN0?=
 =?utf-8?B?SjYvMkNCYjFaSXRaMCtUK0wzZU1CQjBtdkVFZlpRdU9nSXU4akpaS05Gclp3?=
 =?utf-8?B?QmtjMHM0bFEwbVZjazNVM1diWjJzb0VtR1A5SmZOaSttNlU1TTJScytFNnE5?=
 =?utf-8?B?Z1EzK1ZkRFRZRDFBaFdOM1N3VUFSUDdvN1ZSZkRrcUpVYmtnRllJQytycVhp?=
 =?utf-8?B?TjRnMmhFblI1cFVsbUEyMVlydG1RcEJFZERiVnJ5UE40Q0ZXTnlWeWtVT3VU?=
 =?utf-8?B?My93RkFjUHFRaXRqVFViSU4zaFY4b0dKbnBSMTRLcUl6eTh3Z0lXZ2xuY1lo?=
 =?utf-8?B?L1EweElidGgwM1lzSGFseXErL25UNzdiQWcwQmlaM0JqaERYWm4zUnRYcFBi?=
 =?utf-8?B?TXJoQmNLeE1POW01anZVVjZjNm5KcGphZHFsWFRuMEZ1b0F3YkRGci93Ukxs?=
 =?utf-8?B?MWl5U3NjbThPKzQzcjBwQWhtZ29qNVhJOVhwUTR0ekRrYkUranFWWUJ4a3I3?=
 =?utf-8?B?aEU1Wk9jOHFhWHc0Z1J0WGcvMjdhUHFvWEVDWUlXRVRXTkFmTC9qVnUvNHdy?=
 =?utf-8?B?YXhmMjBXMklvOFFGSnFxNHYxaUdhay96SHZxT3pHUDgrcElodm9PR3ByOHRm?=
 =?utf-8?B?VHd1TkV0NzI3SDlJcWU4ejVCTTUrb1pZaVdmV1ppN1IyN0tlaEwyQXBOWThN?=
 =?utf-8?B?TGZ4UmpkWmpYYWpJM2Fpd3c3bExmT0dWb25LUWRveGp0dkJqUkhhbXVDcUsw?=
 =?utf-8?B?UEh4T0F6c0s0a1QwRUtqdXBRTVlkZ1hVbUVURGRsOTFxaHlrS2hUbkhMMVNX?=
 =?utf-8?B?VXZjaG4zdzVTK1J0UmxGZDZGYlBFSzlNRTBHZW1CbmNNRWw2SkRHTGhPT1FJ?=
 =?utf-8?B?YUY0MytvVlRYWjdPYnpDRHdXajhad0RLY0FtTkxTQThHUGw3aTFSYWtET3dM?=
 =?utf-8?B?L1RGN3YwU0hST25TZjZHUjY3VzA1Qmx6WGYyb0g4aUViQ28vKzZkUVpCekFN?=
 =?utf-8?B?ZFhMWHFuK2J5VEdFbTRYKzhlMTdyQVF6QndEOVhQV1RQR2NZaXY4MlUvNmg1?=
 =?utf-8?B?YWY0YkR1UnpIbWI0aGt3RnpGM1pnMXhGRnV4UlcycjNESUZBM1ZUY0VrTHEv?=
 =?utf-8?B?cWtOc09lOVBhYkNpekFxUFBVQXlEaThZd2hMVjhzVUpSZ2ZTMHVjZUdSbDM1?=
 =?utf-8?B?aEN6eklRMEw1QndxRDgzcUpSR2d6SlpVRWFaOHFPWDJNSjQyODA3OU9zZWxl?=
 =?utf-8?B?WVVLaVpXaHY1WVVXVUNRajZFYmdLYnFtK0pCVUZJY3NycDJpaGNENFE1RFh4?=
 =?utf-8?B?RG9qaFNGUXA2N3VVMnRwMWZWT3ZBbWFYUDdrbVpFQit1MUhKK29WVW9DdjJq?=
 =?utf-8?B?NVBYdVU3ak14TjYvc1c0ZldXMG1KT2FGQlYvU0NWK2pXTXY3bHpvdnRhMUVJ?=
 =?utf-8?B?bWl1Nk0rY2RCL25YTEpxTlk5T3F6Umx0RUFtcVEveGl1K2hPbzJqd1FwZTFy?=
 =?utf-8?B?QzZtNTVzRXMvM3VmYWFIMG1FdVVSTDlYa1B2c1pHem9DRUV5T3BFemw1M3dE?=
 =?utf-8?B?cEZxcDRjMXFTZDN0MytWWFlPVUhOM1MwWmxTMHBNR3hnZjdtVGc0ajNEQjRP?=
 =?utf-8?B?MVRWYmtodlhPb3FqZ2VOZnRObUs1eUdmd0Z1YTUxT25ScjFjcHRwcHNaaFdk?=
 =?utf-8?B?RnZmQkNNQ0tiaTBHMGFUMVdtTzBlR2J0V1ZEV3ZiaC9mbHdwRFM5eUlNczlP?=
 =?utf-8?B?alhnd3lFT0Z3eXlpbEcyMFVCR3dwcjZQYlJobFI0S0M5ZEF3eUM4NlZ0NDZZ?=
 =?utf-8?B?T0hGYTJqcy81Ykg0MGFpb0xsV0trbGF0elZEL0FiZTdrUGpQYnJya3A5MDhp?=
 =?utf-8?B?U3luNUFKQVgzSUl4MlBsK1ZRS3ZLMW8xRUd0VzBoSE1BWXhSYmtsKzBaZE9I?=
 =?utf-8?B?emJVY1pOa3BiU0NOcDNWM1UxSUhtbUVtRmNMWnJNelYyeWlWOXNSVFFOREk5?=
 =?utf-8?B?THlVYnEvL3hBSUwyWmNET04xVVJicTFIM2RRMzFxMHdPNENNUllNMkYvVlRD?=
 =?utf-8?B?OW9zWWpFK2dQTHlmSW4wZWJZdnhFbVlqZnl0bGs1QW1ZZEtJMzFrLzd0TkVP?=
 =?utf-8?B?MEFWYUNPTXRXMHVPSmx5d0NoaWZkcGplRVpGWU00bWk5N0dyb1ZWSTNlL20v?=
 =?utf-8?B?aExZTThyQWVVTXErdytzZ0Z0bGEySHE3WGJXby9xZVRLbWI2dytZZlZXUU9s?=
 =?utf-8?B?aUc3NGRIOHIyYjcvdU95WU0xRThodTRsVERSZGR2YjVRNXdIdmlKYmZUQ1Fh?=
 =?utf-8?B?RjZiRml1VzdwV21maVR4L1lZVmtaOHRvQTBLTUtCdWdPZml1YmdlOWpjMzFY?=
 =?utf-8?Q?LbmEmM3/wipeeA3z3cYU6/S+Tmk3dN5n7Ssjh?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 978a5ac7-a3dc-4459-adff-08df4ed3279e
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 11:14:52.1107
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Lx5BDxJaHFaeDzvy4dP+iHHOkEKshTBwvT7KaW7zbqkbDIgnCd9dTIoVmnG6Q4HpnD7HdmQlUahE+qApubCU7Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY3P286MB2999

On Sun, Nov 29, 2026 at 04:43:58PM +0100, Marek Vasut wrote:
> Stop hard-coding comparison with a magic number, instead use maximum
> link width from newly introduced .max_link_width driver data field.
> Note that it is not possible to invoke dw_pcie_link_get_max_link_width()
> to read out the maximum link width out of the controller registers,
> because the controller is not yet initialized enough for that to pass
> in rcar_gen4_pcie_common_init(), therefore the driver data approach.
> No functional change.
> 
> Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
> ---
> Cc: "Krzysztof Wilczyński" <kwilczynski@kernel.org>
> Cc: Bjorn Helgaas <bhelgaas@google.com>
> Cc: Geert Uytterhoeven <geert+renesas@glider.be>
> Cc: Koichiro Den <den@valinux.co.jp>
> Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>
> Cc: Magnus Damm <magnus.damm@gmail.com>
> Cc: Manivannan Sadhasivam <mani@kernel.org>
> Cc: Rob Herring <robh@kernel.org>
> Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
> Cc: linux-pci@vger.kernel.org
> Cc: linux-renesas-soc@vger.kernel.org
> ---
> DEPENDS: https://lore.kernel.org/linux-pci/20261129154135.277882-1-marek.vasut+renesas@mailbox.org/
>          patch ordering dependency, not functional dependency
> ---
>  drivers/pci/controller/dwc/pcie-rcar-gen4.c | 12 +++++++++---
>  1 file changed, 9 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/pci/controller/dwc/pcie-rcar-gen4.c b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
> index 758f60b68a61a..a2b7bf03fba4b 100644
> --- a/drivers/pci/controller/dwc/pcie-rcar-gen4.c
> +++ b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
> @@ -99,6 +99,7 @@ struct rcar_gen4_pcie_drvdata {
>  	int (*ltssm_control)(struct rcar_gen4_pcie *rcar, bool enable);
>  	int (*speed_control)(struct rcar_gen4_pcie *rcar);
>  	enum dw_pcie_device_mode mode;
> +	unsigned int max_link_width;
>  	bool mrrs_256b_limit;
>  	bool sris_mode;
>  };
> @@ -263,7 +264,7 @@ static int rcar_gen4_pcie_common_init(struct rcar_gen4_pcie *rcar)
>  		goto err_unprepare;
>  	}
>  
> -	if (dw->num_lanes < 4)
> +	if (dw->num_lanes < rcar->drvdata->max_link_width)
>  		val |= BIFUR_MOD_SET_ON;

I just noticed that bits[1:0] of PCIEMSR0 are reserved on X5H, per 90.2.2 of the
X5H UM (both for 1.0 and 2.0), which says "These bits are read as 0. The write
value must be 0."

X5H has used rcar_gen4_pcie_common_init() since 3283c4db6009, so it looks like
we already write 1 to bit 0 when dw->num_lanes < 4. This patch would do that
for x4 too. If my concern is valid, perhaps we should skip setting
BIFUR_MOD_SET_ON on X5H in some way, perhaps as a prereq fix for this patch?
Please correct me if I'm missing something.

Best regards,
Koichiro Den

>  
>  	if (rcar->drvdata->sris_mode)
> @@ -311,7 +312,7 @@ static int rcar_gen4_v4h_v4m_pcie_init(struct rcar_gen4_pcie *rcar)
>  	/* R-Car V4H and V4M specific additional initialization. */
>  	val = dw_pcie_readl_dbi(dw, PORT_LANE_SKEW);
>  	val &= ~PORT_LANE_SKEW_INSERT_MASK;
> -	if (dw->num_lanes < 4)
> +	if (dw->num_lanes < rcar->drvdata->max_link_width)
>  		val |= BIT(6);
>  	dw_pcie_writel_dbi(dw, PORT_LANE_SKEW, val);
>  
> @@ -342,7 +343,7 @@ static int rcar_gen5_pcie_init(struct rcar_gen4_pcie *rcar)
>  
>  	val = dw_pcie_readl_dbi(dw, PORT_LANE_SKEW);
>  	val &= ~PORT_LANE_SKEW_INSERT_MASK;
> -	if (dw->num_lanes < 8)
> +	if (dw->num_lanes < rcar->drvdata->max_link_width)
>  		val |= BIT(6);
>  	dw_pcie_writel_dbi(dw, PORT_LANE_SKEW, val);
>  
> @@ -1142,6 +1143,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_r8a779f0_pcie = {
>  	.ltssm_control = r8a779f0_pcie_ltssm_control,
>  	.speed_control = rcar_gen4_pcie_speed_control,
>  	.mode = DW_PCIE_RC_TYPE,
> +	.max_link_width = 4,
>  	.mrrs_256b_limit = true,
>  };
>  
> @@ -1151,6 +1153,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_r8a779f0_pcie_ep = {
>  	.ltssm_control = r8a779f0_pcie_ltssm_control,
>  	.speed_control = rcar_gen4_pcie_speed_control,
>  	.mode = DW_PCIE_EP_TYPE,
> +	.max_link_width = 4,
>  	.mrrs_256b_limit = true,
>  };
>  
> @@ -1161,6 +1164,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen4_pcie = {
>  	.speed_control = rcar_gen4_pcie_speed_control,
>  	.mode = DW_PCIE_RC_TYPE,
>  	.mrrs_256b_limit = true,
> +	.max_link_width = 4,
>  	.sris_mode = true,
>  };
>  
> @@ -1171,6 +1175,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen4_pcie_ep = {
>  	.speed_control = rcar_gen4_pcie_speed_control,
>  	.mode = DW_PCIE_EP_TYPE,
>  	.mrrs_256b_limit = true,
> +	.max_link_width = 4,
>  	.sris_mode = true,
>  };
>  
> @@ -1180,6 +1185,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen5_pcie = {
>  	.ltssm_control = rcar_gen5_pcie_ltssm_control,
>  	.speed_control = rcar_gen5_pcie_speed_control,
>  	.mode = DW_PCIE_RC_TYPE,
> +	.max_link_width = 8,
>  	.sris_mode = true,
>  };
>  
> -- 
> 2.53.0
> 
