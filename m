Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.103
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798047663;
	b=fo9A5mlU5nw35HD8ZnQWqD7jXWwTfprLnZQ4wg+iJiJ1pZRrLPZiq95v5amOVx89e9Qx
	 CYeLX9z7saSfvTWQmvoRaLwrHZZlB3DenWDbvJe1A+wXbnNdHVKK3VfoAHo2hMiiJwclX
	 gqIaphpWdV0JftOixodmigImCrtJ2AOfsproqxpkVjEPWJclPGMUHyrULqSt/JZVpwYzg
	 hDKISrAQ9NvAX+2AS8ovX3p3tYvyUBBKe9BikAoUsaaIbjXXy5QYoNnK+Fy3ZxbjAXozF
	 ZZCRlZBEA2GKyIGBLdO0UyZe+fgBBpbWvQu4s5YToT28Mm4E8SNr+RFN49IT41hFkcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047663;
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
	bh=U7vR+cI6kyWFI2KjFn8/m1BPuPDRkG+i1Jlt80+/Txk=;
	b=rxr4iiAZ4NVKmU4lR+d37NkejxE73WFFRRRpQmELL+0af4xunjkt7KaWHAmde2zAP1Lh
	 RwOPLsGlIox8Vk+Be/z9Bcl9rIdaZwSeCISJeGSUk3Qk08CANMaRY5SmddcrHIz0a2mt5
	 SwcO3a5606ISYVXKETllQh08fCHNaF0noJTYxohb3f5+uxTmgYAg4hENQ8IZgsarTCOrH
	 o1K202H3qlaviQlQRN0E9aG20b8xJ2PypyxfqW+lsoEi6BH7aoqddU5XH6cY+LzERqO7T
	 Qor3z0HaWXpjfZTrk+a4el4SHuj7XVM/aEmG4TtOsuZ9ksV04TVXsK9lvy14yifMVxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=C3uStV9h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.103
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11021103.outbound.protection.outlook.com [40.107.74.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D173E606A31A;
	Wed, 23 Dec 2026 17:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D173E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=C3uStV9h
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V1lUPMNaMlIAGpDo9vYtOpLJJhIvdjlXJe1ZUoKyto9Cgb249AeeuxqhczeXzBjfVZdjFvmHFPurIR8rYcW2DMU/+V3TkVz7oC3t/r3Cd/lXufwbavNn5e94UwPf/W1Km7XTRzVn5/O+D8Y0KAOdNiYX+rhgDC0R64FRlkGqaSeVrP3dW79LwQp/Ug3WEXGrAx29QiKKZhFQxgl8jxDSXRjUbbZZwKjQ983Rzh7gUg2ZmfnD1kHFymuNpgm96g5M6VPG48eyD7S5YnCURdOJ6ZXNZKbUfPQrEILjp1+uxmcmCwrI5ULgaiOTpt0mF3nZ2I+RWvDKfFeeCnUVbBj0AQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U7vR+cI6kyWFI2KjFn8/m1BPuPDRkG+i1Jlt80+/Txk=;
 b=IHfgVcDNEQJdEHUhDtEVLFlOPhBUHy7+xkSayAQ8EeRF0GSfC0dQNoupAjxl7PYBrqN2DLyy8BM/WiSNVJ4J0XPSY/fsfPpXQ1eBMLktPNIuehBMlfrNHj2aV4Ca9Cl2ly7DUcS7DZ+5XCihPUZ2ghl7UpPMbyfObbIQWHT9ZkfH58vfwTudo5cdKZeEU8Ox9elp8PifDPimjuzFUunHDgkcwiGcwAGhKjMwAwRTSgiM20uWjwNbu8q5JBPQAbJ00N+vNNeBCGqWwFwG8enBHDwK7126HhWWNuaeKlc8jOVdAEP6ackpEkqVc2oeylpCQX07rXLiMkNf7b8XeyH2ZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U7vR+cI6kyWFI2KjFn8/m1BPuPDRkG+i1Jlt80+/Txk=;
 b=C3uStV9hAD4Fx3x3vU4IWJqdqV2vPPvn1cRnmI4SQkkvBSY5czT6A75EOGeJenfIwmbzr0jqQu5iZUfMalMS7+bPd+/RoAfp8b+lPDgp8ZUff3sa4usDEAzI+Q6ixYTcfsn8tD9+QbUt5EmwrAo+s4U0BhtjH/3UYVLIWiU0gvg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TY4P286MB6974.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:343::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 17:40:59 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%3]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 17:40:59 +0000
Date: Thu, 24 Dec 2026 02:40:58 +0900
From: Koichiro Den <den@valinux.co.jp>
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	linux-pci@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>, 
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Alex Elder <elder@riscstar.com>, Arnd Bergmann <arnd@arndb.de>, 
	Bjorn Helgaas <bhelgaas@google.com>, Frank Li <Frank.Li@nxp.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Jingoo Han <jingoohan1@gmail.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Magnus Damm <magnus.damm@gmail.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Randolph Lin <randolph@andestech.com>, Rob Herring <robh@kernel.org>, Sherry Sun <sherry.sun@nxp.com>, 
	Siddharth Vadapalli <s-vadapalli@ti.com>, Vidya Sagar <vidyas@nvidia.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Wilfred Mallawa <wilfred.mallawa@wdc.com>, 
	Xincheng Zhang <zhangxincheng@ultrarisc.com>, Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
	linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH 1/2] PCI: dwc: rcar-gen4: Replace pe_rst GPIO PERST with
 GPIO reset aux driver
Message-ID: <aywDS90g-zKpmVJW@z790sl>
References: <20261028172133.20903-1-marek.vasut+renesas@mailbox.org>
 <18b4e960-caa1-48b0-a5aa-f3585274787d@mailbox.org>
 <auNPg8kAs2_O2_9R@ashevche-desk.local>
 <d71a988a-988e-4769-8966-0ca54eb00528@mailbox.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d71a988a-988e-4769-8966-0ca54eb00528@mailbox.org>
X-ClientProxiedBy: TYCP286CA0267.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:455::10) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: TY7P286MB6866:EE_|TY4P286MB6974:EE_
X-MS-Office365-Filtering-Correlation-Id: 2a8fbe4d-6589-4cfd-3ea4-08df611be7f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|10070799003|23010399003|366016|376014|22082099003|18002099003|10067099003|261026121527099003|261009223027099003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	sM+EDt2oks/EVyM1FQyCc22YUXHO7Jcy+f1xyOtkrHFqNSs/S/4ui/v6DYAkyb4Co1jlVAMS3DvzMH//AkF9V01OUEm0Y4emXvE3T80SNIAcv0eG4Rhb0m+nW88GFHK9wnnyM6ScSBWAlEz84o18hXVdufTAfuAsYKUSQefaCshoX1MrfBczRWPmUyg69/xRx91M9Q0sepTMkD9m0C2VgmID/Ocf/hu0m8p0gDbMuv7WnshLCBmrehsqSmoxF1LQeI7cq+caGUFWYL31/2fG4awN2YnZ8GwRtZVh3K8TgR4YNSX63NTQ0+3RQ6EzACFbsKiPyWC8o9kQSO7tHmmvWYJFVRhR9e7RTGb36ihoTLAgkbcO9L/lEscBH2/9USflKQ5+HzwhOiCIk30rPkdCcXbknO8Jg9sNGgTTwU9gyODeEMaU+BOrngHdKtlB95ExDIl03bS2S9AkkTCLy3376t3JbwZGEKg+bKQtF7xrlZrsnKPr+Z3okowqTZUoFd4qAnFvaEDO88N/JyyDfxqc9y7IKiWTpacVP3qdb2okwOsb32cOW3DD5+h2JEuBLyeep4Ee6hP7bYCaAigquPof5g2XlUskqy/+r9ulzRo/A88hzgcpzTmKInl/D5hzJ8xbK/+bxDiVu+eZ4sHFa96en6zZj7TDsa60nrLdSjEO4AA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(10070799003)(23010399003)(366016)(376014)(22082099003)(18002099003)(10067099003)(261026121527099003)(261009223027099003)(56012099006)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?rCMal3IuQDWL5R9PRKo12ScHxRbqtfLnT5wfuknYRKMOnekdiZWqKtV/mTZI?=
 =?us-ascii?Q?TIdIC9Z5sw8fzT30izNLOuT2k/8mRXXoEA6eyYdbv82BQTYPsYBzwUU5ARvv?=
 =?us-ascii?Q?2JbxQz+XhpFl/Zf8nDA23bNdiQiD2Co4l+X1N0ymHLBHoLMkHMVS6CmFkpTp?=
 =?us-ascii?Q?/kQWbs57gdz1FjsSGKVXtXDp7ReK7uZu8veFfvMWN1Hmq7iaDJuev6HiWI/q?=
 =?us-ascii?Q?REO5t4L9PqhTyVCxAInubGtwK/38N+glCD8FwZllhOQyM5bJpaLhyccw6pci?=
 =?us-ascii?Q?aLTNkuIwyEUm9JtnvIQ0eWpMH083nBugmvThyz+ZnRXCllzEqHqqiit2Htd2?=
 =?us-ascii?Q?LyzOimyMd4ldT1fMcbqZ8azBf80b0+3dFOPuzGI2s0sznJ9+Ug5UpmNa6zPY?=
 =?us-ascii?Q?jAzkMys21a3hvMEP5PqU5Ure69bL3b2ErayKcqjb4osJvcWmV0u+l07SED10?=
 =?us-ascii?Q?VPgbV8J4uTVeRLuL+mitwIp/DTxdpzUadwOIkqV1oRkcutXQ7DikfEt3ho//?=
 =?us-ascii?Q?71o1sTKiHGr0Xlz8fT5BYUNOB2YhzInJXENCCkbLFdReNydpd4gxx0VXF1KJ?=
 =?us-ascii?Q?dOFTauA5QopzpHHVjvzdZBXDjfJO9/JxwS2p57tHDDU8gXIDfEQOXlW+bIkM?=
 =?us-ascii?Q?E6v4LSLggvV2TqPpEssGN1hvKziRQQwzjpp4v/yTOVJFqY/Px7a0Fy8EiQT4?=
 =?us-ascii?Q?3P/XaloQ874UNbhELNTKCsur9UdjDZ2c4uIbcWtnPEQ48BTHzF6sxBgj45Bl?=
 =?us-ascii?Q?E+rCCL81AkRpSB9u++4oXDbaQirxoD7VwISBzw5YrxHzIwylJUq3wQ2QJSYF?=
 =?us-ascii?Q?oT2PH0fBwCGPlCJfwFHI4i5bzBIMZ2KnE6nNji1j0AjqACZaHpDPczn6XK2I?=
 =?us-ascii?Q?Cl1z4cMK95DkB7Xc9aj0Y89R7rcI6zEe4OzPxUy3Pqs/Fo0TdqWR8xWGgPWw?=
 =?us-ascii?Q?lsqwEUHkjS/ywF9mYZ+1ZCDiRhQYOD0EtwYnElIO9jLzHQTkbfPbOaZQpTkK?=
 =?us-ascii?Q?GlrbqmyawZNsdnXsX7g1Ngfuuwl6z9Uw2Yti3XWiEqZH3Rs8LdpM52CHRRi/?=
 =?us-ascii?Q?4H233Z6klcwi1U1mXEpsuRY8jw2wZLyZZKBDOiyrhFc1jme9TUj/XHq6JuWm?=
 =?us-ascii?Q?fyO0oaJZ69HeH4sLbvStqWkP30JX818UXtTHr1tSYSKIsdjjE8jFz/I5HtaS?=
 =?us-ascii?Q?0QP0Uz6dWrLiveVklFAK7Qf0C9ircn5Maaa2XYhnI0c7hvZris6eFsLu3cL3?=
 =?us-ascii?Q?Hz2ewHDIzq3tbCvHRY4ApuuYQhiHG10F9J3Y0EgFXswwwohczOW/2PqUjH7g?=
 =?us-ascii?Q?a4iMY2wdLkUBiatlinW1xs3tYdFyZNlV/2aMzxrqt9I03CAyWIM620ampfVL?=
 =?us-ascii?Q?FmSpopkoxXG988x9QSoVwPkqBCdN/+i4+tBD52JtgAwxz0r//NAwYz9Tx4uQ?=
 =?us-ascii?Q?akRq+X79klrcAsFCyuDJ4OiaV+SpJ0k95Nl0KTdG3DzdnB00qROXRwFKs5VR?=
 =?us-ascii?Q?Qjc6AHuvP5i92CH7+N31zT9CAQ5X0hnmxylwnfko1glY9d5ZB/a1r1m0tqPo?=
 =?us-ascii?Q?k0oaf6lP+DzgKge0mLKRhLGmjjTQtOqfAnspwFjtrja0SuupMFKF9OMFnESZ?=
 =?us-ascii?Q?dLXXFOWT6Y4YQraDizU0Zdsx6jWqwAKRwuoDtWkFHlB8k6dRMP1MjtZ/LzOp?=
 =?us-ascii?Q?asnp1dZoEQdsaXqkmwqzGYaVTPLBMFm671JFgqVFY7c8yFP1KXUccPtcJAHG?=
 =?us-ascii?Q?NuUPyi+m+2RDA1gsKvj9Otjzzh2Xw9MDQ7MY4F7OV50+9+w63Xg6?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a8fbe4d-6589-4cfd-3ea4-08df611be7f6
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 17:40:59.5193
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: d66CI+YjW9wCaOMGU8hjWCvBffF176ksHo8I7wK4/iESHVWh5nXAiqoW0QnA2aw7deOzOfSSRyGv77hHbAdS9Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4P286MB6974

On Thu, Oct 29, 2026 at 05:19:35PM +0100, Marek Vasut wrote:
> On 10/29/26 2:52 PM, Andy Shevchenko wrote:
> > On Wed, Oct 28, 2026 at 06:27:36PM +0100, Marek Vasut wrote:
> > > On 10/28/26 6:21 PM, Marek Vasut wrote:
> > 
> > [...]
> > 
> > > Bartosz, alternatively, I wonder if there is any way to request the
> > > reset-gpios as reset controller reset here already. That might be even
> > > cleaner, but I don't think there is anything like
> > > devm_reset_control_bulk_get_optional_exclusive_and_also_request_the_gpio_reset()
> > > or devm_reset_control_get_optional_exclusive_gpio_reset() . Maybe something
> > > like that could be added to the reset subsystem instead ?
> > 
> > It's already there, if I'm not mistaken, one describes reset-gpios in DT,
> > and reset-gpio driver takes care of this.
> That part works fine, but please see the DT snippets in the patch, I have
> both resets/reset-names and reset-gpios DT properties in the same DT node.
> That is why I need this crutch.

Hi Marek,

I just wonder if it would also make sense at this point to move 'reset-gpios' to
the Root Port node in R-Car Gen4 DTs, following 1af156149d9a. With PERST# as the
only reset described in the Root Port node, I think the "crutch" would no longer
be necessary.
We would need to fall back to the host bridge GPIO for old DTs (somewhat similar
to 250eea5c06f5?), but we could still drop dw_pcie::pe_rst in favor of something
like rcar_gen4_pcie::legacy_perst_gpio.
Please correct me if I'm missing something.

Best regards,
Koichiro Den
