Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796614600;
	b=O88+Vl8vDaC9GdgUk0qKLcESKU3eSUWYgjE874sVt90E9dUTCUOzq0qPnmqissbgqBUq
	 o23nl2zD3taGJBfA++mSSBajjxzjMk5pOh/3yDVih4g3ZbHYp1KXyejJMM6/r/HY0WMN/
	 t7/ZqQcg0ZwCz/LPbSlyNHhtlvRYHXI3S8EIwehbdOZk+mXxKXMnrsHSERrGBaE9u1iED
	 lZk0nxS6cUjw+DmgsdEO25Sqe4e5DLm2KNEZHYy+Gx/HCYS72nJsmmXdC/XHHwMTdaa5m
	 5dgnsAoDwnpQ3wPz3kpt4sTEGsfNRqV22GxYanmpuuacxBoulf5PAWzOJEUASEzDTig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614600;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=sjpnoSWoYMElY8LJnCnXLqlBUB3VYTpRL/ubP3/Yth8=;
	b=qalhfcGluklQm20lnMaLYYQc1aHA4rcwnKujX7lBWnTZWG3ujJw4My4PYcgDT3qEV30S
	 NdMSGLLQIMCGOCuZ8cExPcBAHaNasc9RbAoLtVWeJbXr6pQE8SkOyxmgwLM5Ysj9jx8Il
	 cskjgdPBl0rbrrhoaT4ET2zwm4IenTuxGQ0DOLL9xRiNrFzJnqTN3X4V5v+nsVakPgY+G
	 K87Pto7oXyNyJHxMAWRwZ3a6Pv4/U456Kk1AjDo0EO/SwvqmnYrS4uB84mpQ+jqI6dNIR
	 LhR86m7PjVnAVaM5rmGBg+DeDyGP91V+hD5sv7f9QBEv4NAdbsTzFAiyZ9mwBO9dnKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nokia.com;
	spf=fail smtp.mailfrom=nokia.com;
	dkim=pass header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b="AL8/U4VB";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.20
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010020.outbound.protection.outlook.com [52.101.193.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24DE8606A330;
	Mon,  7 Dec 2026 03:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24DE8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nokia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nokia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=AL8/U4VB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J+RxtaT2T5pg5tU2H2ctv3jpD+qhsIWZCO7i6m8Wyk14I18DeWZfDTjumpx1y8EbKlOgHz2WehwGC62cYoD7X2CyjVHEYuTQr5XXl5CtEf0fug2QzD6Ax60vUDS9ZE+/7q29Yks1toWvMfBCQT4nZVPorIGrI9TPU0WAK8zTCpJWyN6JQ3zOT9wAhUG/FNMYpuyadAUY1ZQ3dDzv2CNv3L8VBDWFH3FUih1DrNtGNK3g6GHVd/TFXHdrkLGVQNmAKpEqkkFs4NjyRtMMuECzV0h0ahKnPx4KYM5HHzVLL0gSXlgCtreKeuvCv5+ta35kqQhB0ah/+L89SdL+b2GMbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sjpnoSWoYMElY8LJnCnXLqlBUB3VYTpRL/ubP3/Yth8=;
 b=MSDGoX7/80ICYWAUxIk6LS9j3HoJFVD1bhEZdR5O1J3pBvqQn3+WXVX2+ECAtmtj1OkKOTtU3bpncIVCVO8I5/zY53C14YWFjCqUHOsj54OExeKtsnsrBCvkAxW3gghO9v7NcqaE7fWLqWghiLc5seZg8DtiSr8akvlGtENj8+1AtylkYoz7IduX4YY6XLRIoKjogHgCWZh+QBk2VQYX7vnqzkgNyEvfV6Y4/zLJjqFK68kVJjDnXGzWHv4plVDgBCDr01ME64LbpIMIHG8HZ+DFnVpY0qf3rlDtze152QCKNm9Jpn5LQTHtsGKGBkdvkUbIBjtQ4EHunkXtAnmjOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia.com; dmarc=pass action=none header.from=nokia.com;
 dkim=pass header.d=nokia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sjpnoSWoYMElY8LJnCnXLqlBUB3VYTpRL/ubP3/Yth8=;
 b=AL8/U4VBhxQvALL6eqbyiH/c2L5Z++tevox7+w96vvNg0RTxf/X7fHhoeQHjIC9jPRIgyOxJyYTZaV2ruNTpJyatja42odR4ih+WVZifd9R1sJ9FKnpFgdIQmQyl52tlo8B17zDyQ4dzL9F9KDvxlrCettH27y9wndOrY5d93+msER6tcOtqEXQat72qFMcr0kIxHiImoVOqZWhgzZWs1iyaDP0HWD8GHiTGkqC9do0NYduimnsIrpNgQmt8+BNaNJnSOS1UlSUYbpRyox7rXYzTfnk7SS4Fn59rOq9crMQcM/b0NQa+4F6gm1LG+RuIJlYYrbh+h4fJhYqIpwb5ug==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nokia.com;
Received: from BN0PR08MB6951.namprd08.prod.outlook.com (2603:10b6:408:128::14)
 by BL4PR08MB990053.namprd08.prod.outlook.com (2603:10b6:207:302::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 03:36:36 +0000
Received: from BN0PR08MB6951.namprd08.prod.outlook.com
 ([fe80::4dd1:e1e:56b0:b178]) by BN0PR08MB6951.namprd08.prod.outlook.com
 ([fe80::4dd1:e1e:56b0:b178%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 03:36:36 +0000
From: Anthony Pighin <anthony.pighin@nokia.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Mario Limonciello <mario.limonciello@amd.com>,
	Mario Limonciello <superm1@kernel.org>,
	Yazen Ghannam <yazen.ghannam@amd.com>,
	David Laight <david.laight.linux@gmail.com>,
	stable@vger.kernel.org,
	Lukas Wunner <lukas@wunner.de>,
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
Subject: Re: [PATCH v3 1/2] x86/PCI: Work around AMD erratum #1146 on Family 17h root ports
Date: Sun,  6 Dec 2026 22:36:33 -0500
Message-ID: <20261207033633.330924-1-anthony.pighin@nokia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205232144.GA1152559@bhelgaas>
References: <20261203145647.707695-1-anthony.pighin@nokia.com> <20261203145647.707695-2-anthony.pighin@nokia.com> <20261205232144.GA1152559@bhelgaas>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CH0PR03CA0271.namprd03.prod.outlook.com
 (2603:10b6:610:e6::6) To BN0PR08MB6951.namprd08.prod.outlook.com
 (2603:10b6:408:128::14)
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
X-MS-TrafficTypeDiagnostic: BN0PR08MB6951:EE_|BL4PR08MB990053:EE_
X-MS-Office365-Filtering-Correlation-Id: fd9204f6-b2fe-4689-3421-08df54134bd3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261021135927099003;
X-Microsoft-Antispam-Message-Info:
	hG5/YxCPufUb/9OEn6N9teZd99i+8QMVnsQXPVeNPHdMZja4mZ0epwEC5ndW4emWWTorAcvQzjYqvkMdKXbP0PCt1rVWmOkiAYUkLUsOsoyo9EZmEVsFdONiuaUVrmA1wbiXx7WyyK/Q0eZ1z+Y69RWaiFWEj6z3j6VRPaf3v2W+aHevgZT0rUY8eWm2UlfQdyEKfBi/CWeIWffIcunSv5rl/ZrDmJrykvNWLJnomLQ4f7poKIA0FO1THGmRSWxWIejAM4br2Ja+L3VKhlELthzNlP68sz5Dy1QotDKVxp+Wzr7i67CpVDwc0U9dUYXoafkJwW5DW44WY9zZAaJQ1nULEhbzSJNGcoN07UlnkknLA+zsJswlwclsTIbn5bbaP5RUXTePYBzu20o8695D/z9AV/LelWFzua5lJi18EWaswx6CxXOrKruaFCWi1G3LaWwXZXgf0IDdYiU6eJer603MQKsSObrcl4uBbxp8GOmdUOMDZKyKGp6LQrpW3jO6UrgIe7yqqJqYTIqvcPZhFI3LmZUuCpSZdxXrHbRsUUx6TDh79Kk7OSWNEvlvNwLo9ifzozfOFYaoUKutytn+cQ1690/Fm1qkW4vJEpc2lZMKXv2NpsSu2bvFb3s84G7li0olgzkwJ9A2Yxsy/svO5lHK2msFTYTMR+l0d2vNeHs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN0PR08MB6951.namprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021135927099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?dWRdP07qM9jHYYIZuSUPe4hHfZ8tYPM6CJ7yJogNOpitm7qzWKcV4AE/EjlF?=
 =?us-ascii?Q?cv2WSC21Rxp7BRkm7162WkECXiWW5nOFqLE9GZx+Q6Ngz+fCnPrtx3WMxSsr?=
 =?us-ascii?Q?yCzC2Sp5SL9zlK3HiquscFboMHlnphVopn2Zl3Jwqn1a27k4izIJAkBud829?=
 =?us-ascii?Q?4csVRTWOz+uVXkIoZzQQAHS1hCqZA/XdbbrgId7FYmM5BycD6gQGDzY+xino?=
 =?us-ascii?Q?fmGnUnKyPezu34Ee8ZV6krXEdhSmMTHZEtRXPaOKXTACmOe24DL9ubkBa5GE?=
 =?us-ascii?Q?BxEr0EKGcgLxMoPEXM8UTp3DMtLioSVmmmzs49tgmM6CObnC97VrbA3/R5e+?=
 =?us-ascii?Q?l+FuOAQNvCcLFwPySPffaRucUvrNKtXd4BBKhsMvZZ5idSIuu+8C7O6Eq9Vh?=
 =?us-ascii?Q?ZCcVkieoaWewI73V7pCHaailFQ0zSGmNIxsTuK8Ih85JJRD4rkMZFSWdQsBI?=
 =?us-ascii?Q?gTMevewN93yRr1qNDjlizuAtgBvyBPGDwPVGzeV5VuuFx3ooSsmGj/DGSWix?=
 =?us-ascii?Q?6uTB6szdcicNXS7lTaP/BJtKajmf1JWGydAfDDC7ZstcxU6F2PyUHcfpRaSq?=
 =?us-ascii?Q?+YGEkJI85aRuHeSVBNt+tmZ5A3b+kpxle4vEfDAAe7I/F9VLrSSrxJ/2sDoV?=
 =?us-ascii?Q?cokRSyQfLVDEVRNiZLW5ObSrsfnE13hsImroj8+iGv1Zv2/zMRSGujmD4rJ/?=
 =?us-ascii?Q?wGz/RSwH0TQ+Et5WH+5XCS76Dl/9g6vGXI06T0zo4Qu/kg1LlGO3bnn5ZBEk?=
 =?us-ascii?Q?VA8uea7+eEA/ZWqLt2qkJerjESlatjJmprJt10ygYRECLEUOPsXv//lg4avD?=
 =?us-ascii?Q?cnXmvHmVdOd7OoqVtL0MXG3VF1vv42IVoEgu5hW8IYyI5YDBtCG1z7+vbv7v?=
 =?us-ascii?Q?pTDD1D4KSLuRoPE0CaiWhvIs8MGxpzqvBC5EbKQv9irrMTwRriqtJ46CTLTP?=
 =?us-ascii?Q?SQ2H58CpzUGYG0gC8EvahVWcUEIf5o0GwVWWWJPfIzwtWq9T4uviGQBZvhie?=
 =?us-ascii?Q?A5fME8hC+DRt3LzJ5ZC/EoRQRebH0C2eTq3yVw2zng0/K5wlsFkIkUL3BDn0?=
 =?us-ascii?Q?YG+opl17kXQr5SXgrjof2X5D/unImMG0FleRD1H3wmG1KrSsiaWalirjyE3x?=
 =?us-ascii?Q?cm+k3grjDxw/T0xZAWLqDzXRVIby6SuJJ4Mp04OjqKCwLKfpvWXvj/wboWnA?=
 =?us-ascii?Q?Ib51V0/0KPWrydvkQLRme4bx7qgIOkIwJBSFc52KPTxvgn80/PBZqHegJVZS?=
 =?us-ascii?Q?E4Ji8G9K/ox+ibwrPD8AGhOBbV4MU+8qJq0ZhiiZ1RSR+/v68UbYdXGYup7y?=
 =?us-ascii?Q?2n0VaeOazTjqM+McT287kYR9mjaiKd1LvnY4pdgJoMnIwvI8aJCX1ZosyRxg?=
 =?us-ascii?Q?tN1mw3Tk935R9ljg2QdAUA1Fxwdo3rJGBt+N3PEE+tzkjuYeGiVy1lUyX+YO?=
 =?us-ascii?Q?yw6BA2S6i9NQVKmMuRqm5DZamXqO2FPOrMdxw5jc5cKoo31/Qapqnigs4DeY?=
 =?us-ascii?Q?Av1y6asrU1WMNyeTsLmVLsmiobbL6gdY0oHrCMX8p8JEyfpzn0wDZp57qhP2?=
 =?us-ascii?Q?gpDX57uFTN/PdHpUp0dCufqnicmX2rBunBkPhZETc6VVfWeYHZEYn3Hz+Vbf?=
 =?us-ascii?Q?hOCH72qubtNLmMzq1RGTbjGbYjIxFKpuwc4t+Eg94y2nk+IQpW/pTLxI/tKk?=
 =?us-ascii?Q?OUhz/bsyAKUetIp9zivkkZfT1xdzqluWnUg5vQ+EU795E85qN8eNgm9plQBN?=
 =?us-ascii?Q?fxCueL5fSRqbTImGeDq+QxJVTsG5hrs=3D?=
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fd9204f6-b2fe-4689-3421-08df54134bd3
X-MS-Exchange-CrossTenant-AuthSource: BN0PR08MB6951.namprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 03:36:36.6365
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V0PNXAJh/+1mNj90XPAIy76eGEX+9bM3SJDq9ih9m4c6l9YHIQZD7D7x9sNaAVRqCsbPzO+Q/yEUZPfbr9rxOd2m/DHX6oAsZ+2KBbPVCAk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR08MB990053

On Sat, Dec 05, 2026 at 05:21:44PM -0600, Bjorn Helgaas wrote:
> On Thu, Dec 03, 2026 at 09:56:46AM -0500, Anthony Pighin wrote:
> > SysError register in the DPC Extended Capability has inverted enable
> > bits, so its zero reset value enables System Error reporting of RP PIO
> > errors on every root port, and the processor may mishandle such a System
> > Error.
>
> By "processor may mishandle", I guess you mean Linux doesn't have the
> code required to recover from it?  Or is there another erratum in how
> the CPU itself executes whatever the SysError causes?

Sorry, I wasn't clear. It is the processor. The erratum says:

  The DPC Extended Capability RP PIO SysError [...] register incorrectly
  inverts the sense of its enable bits, so that a bit value of 0b
  enables the function and a bit value of 1b disables the function. In
  addition, when enabled an RP PIO System Error may not be handled
  correctly by the processor resulting in unpredictable system behavior.

My system hard hangs until the hardware watchdog resets it. A BERT
record is left for the next boot, and the I/O hub controller's sticky
SYNCFLOOD_STATUS register is left set.

> I guess this config read would be to a device *below* the root port?
> It should be perfectly fine to do config accesses to a root port even
> if the link is down.

Yes. I'll fix the wording.

> Maybe this is a clue that the DPC state saved across suspend *should*
> include this register?  And also the mask and severity registers, as
> pci_save_aer_state() does?

That's an interesting idea. I hadn't considered it, but it does seem to
make for a clearer approach (as you mention below).

> We never write PCI_EXP_DPC_RP_PIO_SYSERROR anywhere else, so I guess
> we currently run with the default value or whatever firmware put
> there?

Yes. On my system, all root ports read back zero, so firmware does not
apply the workaround. I can't guarantee that other firmware doesn't, but
even then the quirk would simply reapply it. I suppose I could skip the
quirk if the bits are already set, and that would also remove the
misleading log.

> This quirk will disable SysError generation on RP PIO errors
> regardless of whether CONFIG_PCIE_DPC is set, and regardless of
> whether firmware has granted DPC ownership to the OS.
>
> Is that what we want?  If not, I think checking dev->dpc_cap would do
> this only if CONFIG_PCIE_DPC is set and the OS owns DPC.

Good question. I think we should respect ownership. I'll look at how
dev->dpc_cap gets set, since I haven't looked at that in detail before.

> I think sashiko is right that we should read/modify/write to preserve
> the RsvdP bits in the register.

Will do.

> It would also be nice to complain only once at boot-time instead of
> every resume.  If we save/restore the register across suspend, that
> should take care of that part and remove the need for the
> DECLARE_PCI_FIXUP_RESUME_EARLY(), right?

Correct. I'll wait for consensus on the DPC save/restore before changing
that.

Anthony
