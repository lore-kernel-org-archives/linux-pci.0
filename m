Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.88
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796650770;
	b=bKfyabEWP3Ckg1Dyk6HKmJBPQasu7G8cWioER6PAMOCiTaA9qGKxSyu30FrUH4Big4An
	 IJ1BddhWiV5IMTVxZbeVAEK6MGajUd+obmnG4M5wTM/iyZDcrTOgpdIsKr4Xa9kyYki8M
	 088GojWAuAW66No/F3GN0Dt1RQ39beHyqHOmDNnfzWfOMIJUFkyjvLMQD8yZH2y08pjJQ
	 5lypQpuS/3y2QzybHsn4BZWrH4sILl0OX9Ak5gxpI7BafrQOZ+LVIVuCqMyUJqD18PwMh
	 EDlgB57SeedsFfKaxZuB1kVdDsFPRa26Y8snD4A6ghafjxL2EzM/PYkL/IFNw2pLx6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650770;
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
	bh=mEyY+UipJ3qwvpnwX/7Ie/a6WiKIqpbUe1KUUyLMi68=;
	b=sCpXJME6aEqPEr1amNdkRnVS/uNhYOmCeGKfkZDv08Sjg38TnIfDw+XDVdoXtcz9hdPg
	 ysspmQNmTXBsjeLSVfAGC3mLdEuRNrF8ZsT9LmWQjeGDVYfonkB+BoyV54D9QgAEvJQsF
	 DhWay7UrDSIz1nr9dQwXkjbQzGY89Bmm40Ru3bGQ+zU9TC3JzfbiEPNX6yi/VWfHoR7cg
	 18k/U1SdZ+/iP7JJeThMPt4HLWIGZ6f41DCaoqLmI59SBmxJ/x9iN2YFqFPjV9hmvDAdq
	 DaJIBAHkcY+yA4HUjJeSZkm3g7P75jlp4bPXHDwPgfB8Ne9bnaYFzMcToTCYMlVsLag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=SjEPDEkr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.88
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11021088.outbound.protection.outlook.com [52.101.125.88])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A34606A333;
	Mon,  7 Dec 2026 13:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1A34606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=SjEPDEkr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e1GrCeIPm4VyPSSq1IOSD8jQPi4F4W0YbQdyISW4Rrn/svKpSt10abV8Pp4H4nc4/pcqtKhubFtGBl8zRQ6iElKHM4AbON3DiaV+aVCSqcH9Lm9reVhMhoffTXL8kW0ykgixrK6QfBuGZUBkfU0z6ib2a0bQQeEzlbzLpHAFiEdzdU6wpP266YEGI/uKjaJz4MeeLV1dRzH/13agRxdUxM8UfMUllul+pw6KlQUClSV3twrYcluvyoeO01Z+wyB/OvYUmspTBxeOT83fjhWNO23zmeiOcMOrUlR92Lzcd9XRnGfbqAWnhto9keXYQVWzk4PFWwO+uxx9VjGieoX4Tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mEyY+UipJ3qwvpnwX/7Ie/a6WiKIqpbUe1KUUyLMi68=;
 b=QleY8WnzmjSsPn9Q/qWe8lzu2AXDSSe0OGrF2L9T/eFDeKrDsjhqB4XtuSlEcuGrVnQwZGTj3dIedeLKmjRab6B5LDW7WK6gfbV6PgOmiA9gNLWYKCiiBuaMy6dmVK8TzScQF4DGbwwFMlShoRJFh4MOHRCMXMJP4y9CnYMoSdA5WrH0L1uAAztCXOFh4EMGoQ23WUF8zFS/F0zDbj7gMtmurzT1AjU1jlTOpY+jomivTITegnH+gp0OeiyomGHXzCSIePCv90poD493JAiPfxH67QTYOIOjwkNa3BRXBDtcDTvOnZMXSvkolavCt+e/mG39yhH2iYwYii7EuDD3/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mEyY+UipJ3qwvpnwX/7Ie/a6WiKIqpbUe1KUUyLMi68=;
 b=SjEPDEkrnsIZJ/dLmvsFJnzI9VMCCEgmsx/8Sw5DpdfPeV2jlsTqlZRc+TbCPgxhJVMywatvdvmPzTsv9MfsDBe39IQiGsKKmcGBqjOXYZwoDXOUpoODeIIdTxu8xIe2rmyFP4ggEnvQy3tvrcXY9YbTQenE8upcd3kytDhzzAM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by OS9P286MB5818.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:3cf::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 13:39:25 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:39:25 +0000
Date: Mon, 7 Dec 2026 22:39:23 +0900
From: Koichiro Den <den@valinux.co.jp>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, Shawn Lin <Shawn.lin@rock-chips.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, Jingoo Han <jingoohan1@gmail.com>, 
	Qiang Yu <qiang.yu@oss.qualcomm.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Frank Li <Frank.Li@nxp.com>, Niklas Cassel <cassel@kernel.org>, 
	Wilfred Mallawa <wilfred.mallawa@wdc.com>, Serge Semin <fancer.lancer@gmail.com>, linux-pci@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 00/17] PCI: rcar-gen4: Recover from link down and
 route Root Port interrupts
Message-ID: <axazKhC9lYV5VUeI@z790sl>
References: <20261127031145.2521228-1-den@valinux.co.jp>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127031145.2521228-1-den@valinux.co.jp>
X-ClientProxiedBy: TYWPR01CA0038.jpnprd01.prod.outlook.com
 (2603:1096:400:17f::8) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: TY7P286MB6866:EE_|OS9P286MB5818:EE_
X-MS-Office365-Filtering-Correlation-Id: a433194f-d923-4bd8-b511-08df54678237
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|7416014|1800799024|10070799003|5023799004|6133799003|261009223027099003|261021121427099003|261021123027099003|18002099003|22082099003|261102130727099003|56012099006|261102123227099003|261026135527099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	nBICLm0TVeKu155oCJlDlS9o30ZRoFeEi9n82gocmqYaDijC2Wgw1VOL6y6kNXoLzmCo8OQgF33WfQD20X5MAUcb+ygDNyMetihy1Ahk1QFVdzwmAIrFmFXkF9IkYczkPmK5uSzyG53yl49tAviaZ8tMciK9ovllP8Ux7gD9K4iWZw2ZN2SlWYg4WSOby+QTIt3TDzTdjBMKo08qDcRqdgnFHoziCMAh5tP2/52iDfdDIA8FHe5HiTBIdSCWltdKiJkm5JftxaK3aRr4/AH8ivPeZ0QRn11LsltUe2mv8EIXZXqU7Z2eKYeqjx9ror25QL3EQ4ZsWFiZG3S8hpL2qVSLi8Z8+6yW2LhN/tSHKu9pQHSxvX1slvPYuTBIYOvsIHVqhpZs0BPIJjNw4YuOBctIU8LDd4kPYp/CGIhRkvaE41UtMShMF3NEHK875HFJuz4/ipim9jYVzkGgpmetsECnxIdDK6k/fmB/X5cCs2VtzSlf3uJ24cnQHzwOYXPVUVVYaBpKO4fla2tbGUUAEzVrAxJsDJFwsOpPhUU9btV4hbnxItXukp3ukM6K3DY4FCf3A/9oV+i4WwADOeeZ/hd1X/18zlvQwzHkCChAqUu8Tw/eDWhrLyYs4CdIx5UT
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(10070799003)(5023799004)(6133799003)(261009223027099003)(261021121427099003)(261021123027099003)(18002099003)(22082099003)(261102130727099003)(56012099006)(261102123227099003)(261026135527099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?D98I9yGnOyxmjDxnZFpeBqynFVk9Yqc1561MmAAg3RKizV0ScMOzpMess9B4?=
 =?us-ascii?Q?uC+Pzpe1x9nGgCQG3xTPCv9P4fJ0rmSr9KrMnWkTDMFgvD9pDQOiVGK2gFTj?=
 =?us-ascii?Q?jGUup608/bGvRR/5OCrA8FhaDzLoHKxPREiNlUqioDhwMEHWvWc3FaUnS3Cu?=
 =?us-ascii?Q?p6V7T3vVAznWQ0xOhRy+b07BxA9hJFqsMDLLO3fNTVWLC9ZUp1zFUcrFSBcS?=
 =?us-ascii?Q?FtZdkb6cmHXuYrnXHdt4lRSdsTA1Ig9o9f9HskClsm4NiS7ayRmW/5Iz1o1g?=
 =?us-ascii?Q?GRbosAaSFS6ir9Q7Wl4+of1CPQdgUrwUP9qTyfX+2X9S4w8RbEY4Fwqy3aPZ?=
 =?us-ascii?Q?f4rQ/aNc990r0JUAhx2BUGq3Rp6S/Cz7pRpOVi0k8PauQsAHDH+xWZaCQgZ6?=
 =?us-ascii?Q?hKmkoUZCXh7Pa8VzVZNv4Zspca4IL0S86OIwOgRcdngV3bWD8I4GBNJeN/Ok?=
 =?us-ascii?Q?Q5BFSgfHC4ugWsSwXqYgnYCnPWpT55cLkHC2yjiDjNFglBzI0Xb3GZO4ZWq9?=
 =?us-ascii?Q?R8mLYxcSWGa2xfSYGIiKdp3EFHxrdb4LJ+kpmJHPXtFWbjxcyiLXAX44c0Ww?=
 =?us-ascii?Q?KWy4FkJmXdHD707XK6EK076eSqdvJQS/Tz7uAh+WZVZSucnOkcZYa23GugCp?=
 =?us-ascii?Q?IxIb4koTPdJbmsMv0E2WRhGhnUk9/K2BPdq83feafTJ6RXc09Ai5Aomq0zhj?=
 =?us-ascii?Q?L4g+zAH5ogMG8be9Ehcp8rUf41W8jch9Kfyx4pl0bY9S0oemkT8yXERaCoah?=
 =?us-ascii?Q?wmze+tm9xl6+Iu/ilLE8VFv9iC8l2tHnB9IA+pZjYUIretOOKefQAVMlHJgv?=
 =?us-ascii?Q?+TIeMXoWDDH4g5IF/oFslXV0sLwYKvtRMTl44Yd6nOIEMnr8PH6b0H4RMen7?=
 =?us-ascii?Q?+hVkvW8ABzNMuRtwG9Bw3ftwIOAwfHKpBZjvhrwU74r1aZy0ZdHUnbhe11ZU?=
 =?us-ascii?Q?Xt9WVNtO9AmHLtOUBCCprY+LpZQjuuZIRQNi8rVc+V5QlIgUO0W89jCx8Gow?=
 =?us-ascii?Q?Bwwy0MDdc1NLiT+FRaswntZ/sY9L/ZMkTpojuJ+IXyblgUiSpp5E4/cD89tz?=
 =?us-ascii?Q?corlsFmhFFOCfCoXMQCsuub9fEBer0f/N9lIXKUPy0G5jieJfibANDWALoa+?=
 =?us-ascii?Q?slijjXKMKbAS9KNuy4f4H4+4Eg6KJ0ArXcWAB86me7EvQq02Z+sAUfKvURm/?=
 =?us-ascii?Q?h8g87zDNuoveB6PMx/4F6RI0O2O8YLR15ECBmIUibn7aAv0gteRE+LchI/Lg?=
 =?us-ascii?Q?KX/d2108IZ3vMN8UY8v5/54zSPaCkEj4EaNS40W7GKn2f5syuFVoSSX29hCw?=
 =?us-ascii?Q?yTunXqCpc3W5HMVrPewZRT3ip+crRXKWXVmk+y2qDOF/gM77f2wNMPhM6P94?=
 =?us-ascii?Q?ACGnYXWG1aJcaXzA8A3bBM1MINGws3syo1YCrxk4zC7lajPSC5OBE5bADwW7?=
 =?us-ascii?Q?AtairbuVx+WaD9efm/3F2MaOHY65BjN453q9H0IbwqsnoJQI8S5J8VnDKL7p?=
 =?us-ascii?Q?geuyWRvcl3G7vVxCYpA/fKNARpqpADI48hhtToYK1kCn5V5vqO+V6kthSIlz?=
 =?us-ascii?Q?plw7R0xT17ZfakNOkXv6tq0uTOwpd5YV2jnx2IPt6BtKw/6BG3raRVREdB+N?=
 =?us-ascii?Q?t2AHdBFNflvj5OwRVUpEzKc6YAEbrHc5h6Yx2GvJeV//vf8tJNpieNKAHvsA?=
 =?us-ascii?Q?sZUyvsJK2DVbXPqppMZpOPmGnUOfNz7l7jdus3mU5TRCQBmnvO0UXX2lXHR0?=
 =?us-ascii?Q?A/1E2COGs5zipPR7PWLaLGK68Hr9rXWNONF2wB+bYk+K/pzmTlL0?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: a433194f-d923-4bd8-b511-08df54678237
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:39:25.4628
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6fvvVbZmCh4a4AUPpcGd1jLZWEUDykgh6Eym+OMdlA5KDSnbjdlZRVymrCSKzpLJiBjUwo6W4wTtt4N+CizLTw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB5818

On Fri, Nov 27, 2026 at 12:11:28PM +0900, Koichiro Den wrote:
> Hi,
> 
> This series improves error handling in the pcie-rcar-gen4 driver, which
> supports PCIe controllers in R-Car Gen4 SoCs and the PCIe4 controller
> in R-Car Gen5 SoCs. It fixes unexpected link-down handling so the host
> doesn't hang, and wires up missing Root Port interrupts (AER, PME,
> bandwidth notifications) so port services actually work. I retested on
> an R-Car S4 Spider (r8a779f0). With v2, Marek tested the link state
> fix on R-Car V4H and ran the bandwidth notification and Root Port AER
> tests on a Retronix Sparrow Hawk.
> 
> A few hardware quirks made this tricky:
> 
> 1. PCIEINTSTS0 link-up bits don't track the actual link state. The
>    driver never noticed when the link dropped and kept trying config
>    accesses on the dead link. Patch 3 combines the APP link-up event
>    check from Figure 104.5 with the PORT_LINK_DEBUG1 live link check,
>    which patch 2 factors out of the DWC core. Startup clears the APP
>    latches before enabling LTSSM, and the DWC core polls the combined
>    condition on the RC side.
> 
> 2. On S4, a DBI access immediately after an unexpected link down can
>    hang the host. Commit 0056d29f8c1b ("PCI: rcar-gen4: Assure reset
>    occurs before DBI access") describes an SError on V4H after reset
>    deassertion, but whether the S4 hang shares the same underlying cause
>    has not been verified.
> 
>    Adding a delay before the DBI access avoided the hang in my tests,
>    but that alone would not provide link-down recovery. Also, the reset
>    request shares intreq_pcim_sub with iMSI-RX, while AER arrives on
>    another IRQ. Delaying AER dispatch alone would therefore leave the
>    MSI handler exposed, and both paths would still need coordination
>    with the controller reset.
> 
>    The driver handles the reset request itself and schedules
>    pci_host_handle_link_down(), as the rockchip and qcom drivers do.
>    This also provides recovery with older DTs that have no "aer"
>    interrupt, without relying on AER to initiate it. The reset callback
>    shares the reset sequence used at probe, including the reset-status
>    readback and delay added by 0056d29f8c1b.
> 
>    This covers the interrupt paths that fire on link down. Port service
>    threads or work already queued or running at that point are not
>    stopped.
> 
> 3. Root Port interrupts only trigger APP status bits on platform IRQs.
>    The controller appears to lack SII2MSI, so Root Port MSIs never reach
>    the GIC ITS. The Root Port's INTx is routed to intreq_pcim_sub as
>    well, which the driver holds, so port services can't request it
>    either. This series works around it by hiding Root Port MSI caps
>    across the board and emulating INTx using a virtual IRQ domain, fed
>    by the "aer" IRQ and intreq_pcim_sub.
> 
> Patch 1 is only loosely related: it adds Renesas to the RAS DES VSEC
> list so the DWC debugfs error injection works on R-Car. I used it to
> test the Root Port AER path (see below) and included it here for that
> reason. Happy to send it separately if preferred.
> 
> Note: backward compatibility with older DTs is kept. Without the "aer"
>       interrupt, only Root Port AER remains unavailable. See the testing
>       section below.
> 
> (Re)based on pci controller/dwc-rcar-gen4 at:
> 2fcb7513361b ("dt-bindings: PCI: rcar-gen4-pci-host: Replace sft_ce IRQ with AER IRQ on R-Car Gen5")

With 294623423f6f and 68b0b7f5b928 from Krishna's shutdown series [1]
having landed in controller/dwc, patches 10 and 12 no longer apply cleanly.

I'll rebase this series onto pci/next, which also has 2fcb7513361b,
and send v7 in a few days if no objections.

[1] https://lore.kernel.org/r/20261126-shutdown-v10-0-fed60d9687f2@oss.qualcomm.com/

Best regards,
Koichiro Den

> 
> 
> Proposed merge plan
> -------------------
> 
> Here's what I have in mind (thanks for the correction, Geert!):
> 
> To Mani:
> 
>   I'd expect patches 1-14 to go through the PCI tree.
> 
> To Geert:
> 
>   Once patch 4 is accepted in pci/next, I'd like to ask you to
>   take patches 15-17 together.
> 
> 
> v6 re-tested on R-Car S4
> ------------------------
> 
> Setup: R-Car S4 Spider (RC) linked to another S4 Spider running the
>        pci-epf-test endpoint. pci_endpoint_test is bound on the RC side.
> 
>   1. Link down / recovery. On the EP side, toggle the endpoint controller
>      off and on. The short pause keeps the endpoint away long enough for
>      the RC to notice, but brings it back within the reset window so
>      recovery can succeed. Adopted the test approach from [1]. Make sure
>      that the unused function 0000:01:00.1 was removed on the RC before
>      testing.
> 
>      # cd /sys/kernel/config/pci_ep
>      # echo 0 > controllers/e65d0000.pcie-ep/start
>      # sleep 0.1
>      # echo 1 > controllers/e65d0000.pcie-ep/start
> 
>      Expected on the RC dmesg:
>        pcieport 0000:00:00.0: Recovering Root Port due to Link Down
>        pcieport 0000:00:00.0: Root Port has been reset
>        pcieport 0000:00:00.0: AER: device recovery successful
> 
>      and the "msi" (intreq_pcim_sub) interrupt count going up in
>      /proc/interrupts. Without this series nothing shows up here: the
>      link comes back on its own once the endpoint returns, but the RC
>      never notices the outage and the endpoint is left unconfigured
>      (see 4). Config accesses issued while the link is down hang the
>      host.
> 
>      [1] https://lore.kernel.org/r/abFMa6DCGGLUHddA@fedora/
> 
>   2. Bandwidth notification. On the RC, retrain the link:
> 
>      # setpci -s 00:00.0 CAP_EXP+0x10.w=0x0c23
> 
>      Expected:
>      - the virtual Root Port IRQ (rcar-gen4-rp in /proc/interrupts,
>        shared by PCIe PME, aerdrv and PCIe bwctrl) fires once
>      - bwctrl clears LnkSta.LBMS
>        (setpci -s 00:00.0 CAP_EXP+0x12.w reads 0x2024 again).
> 
>      Before the series LnkSta read 0xe024 afterwards, LBMS and LABS
>      stuck.
> 
>      This test does not generate a PME. The PME service shares the
>      virtual IRQ, but its path was not exercised separately.
> 
>   3. Root Port AER. On the RC, inject an LCRC error with the DWC debugfs
>      (patch 1) and issue one config read so a TLP actually goes out:
> 
>      # cd /sys/kernel/debug/dwc_pcie_e65d0000.pcie/rasdes_err_inj
>      # echo 1 > rx_lcrc            # error detected by the Root Port
>      # setpci -s 01:00.0 VENDOR_ID.w
>      # echo 1 > tx_lcrc            # error detected by the endpoint,
>      # setpci -s 01:00.0 VENDOR_ID.w    # reported back with ERR_COR
> 
>      Expected on the RC dmesg, respectively:
>       pcieport 0000:00:00.0: PCIe Bus Error: severity=Correctable
>       pcieport 0000:00:00.0:   [ 6] BadTLP | Receiver | Data Link Layer
> 
>       pcieport 0000:00:00.0: AER: Correctable Error message received from 0000:01:00.0
>       pci-endpoint-test 0000:01:00.0: PCIe Bus Error: severity=Correctable
>       pci-endpoint-test 0000:01:00.0:   [ 6] BadTLP | Receiver | Data Link Layer
> 
>      plus the virtual Root Port IRQ count and aer_rootport_total_err_cor
>      going up by one each time. The link stays up throughout, the DLL
>      retry recovers the TLP. Before the series nothing is reported.
> 
>   4. Regression check. Run pci_endpoint_test after step 1. PASS/FAIL/SKIP
>      counts match a run without step 1.
> 
> Configurations:
> 
>   a. Without this series**
>   b. GIC ITS, DT with the new "aer" interrupt (this series)
>   c. GIC ITS, DT without "aer" (b43aa6a6ebe8 ("arm64: dts: renesas:
>      r8a779f0: Add GICv3 ITS and update PCIe nodes") or later)
>   d. iMSI-RX, DT without msi-parent, msi-map or "aer"
> 
> Result:
>              recovery   bwctrl       RP AER    pcitest
>   ---------------------------------------------------------
>   a.           none         no         no      all FAIL
>   b.            ok          ok         ok      no change
>   c.            ok          ok         n/a*    no change
>   d.            ok          ok         n/a*    no change
> 
>   *  Root Port AER needs the "aer" interrupt; without it the behaviour is
>      unchanged from before the series.
>   ** I retested b-d for v6. Row a is from an earlier run with only
>      patch 1 applied for debugfs error injection. Nothing restored the
>      endpoint after the toggle, so all pci_endpoint_test cases failed.
> 
> Best regards,
> Koichiro
> ---
> Changes in v6:
>   - Rebase onto controller/dwc-rcar-gen4 and adapt patch 10 to the
>     DWC MSI renames. (Shawn, Geert)
>   - Adjust patch 4 for the final shape of Marek's patch:
>     https://lore.kernel.org/r/20261026224447.606715-1-marek.vasut+renesas@mailbox.org/
>   - Correct the DTS merge dependency in this cover letter. (Geert)
>   - Add Reviewed-by tags from Marek (patch 4) and Geert (patches 15-17).
> 
> Changes in v5:
>   - Drop no_rp_msi patch; handle it in R-Car host setup instead. (Shawn)
>   - Use scoped_guard() in the MSI setup error path. (Marek)
>   - Collect R-b tags from Marek, Shawn and Rob.
> 
> Changes in v4:
>   - Rebase onto next-20261014 with Marek's Gen5 AER binding fix.
>     Only patch 4 needed changes.
> 
> Changes in v3:
>   - Rebase onto next-20261002 with Marek's PM ops v5 applied first.
>   - Keep parent IRQs registered across suspend/resume to fix the
>     unbalanced enable Geert reported. Request them in probe with
>     IRQF_NO_AUTOEN and enable/disable them in .init()/.deinit().
>   - Use a freezable workqueue for recovery and reject suspend while
>     reinitialization is pending. Re-arm Root Port events only after
>     resume has set up the link.
>   - Factor out the PORT_LINK_DEBUG1 check (patch 2) and reuse it in
>     patch 3. (Marek)
>   - Replace .reinit() with .configure, folding v2 patch 8 into patch 9.
>     Drop the reset mutex and rely on PCI core serialization. (Marek)
>   - Free the MSI domain after host .deinit(), so the driver can stop
>     its parent IRQ first (patch 10). This closes the known gap in v2.
>   - Reset the controller if recovery finds no Root Port, so a successful
>     reset can restore interrupt delivery.
>   - Drop the raw lock around virtual IRQ dispatch. Preserve MSI-form
>     latches in irq_ack() while the IRQ is in progress or disabled,
>     avoiding lost notifications without nesting port service locks.
>   - Add patch 7's Fixes tag, clarify SoC generations, separate guard()
>     from goto-based cleanup, and simplify IRQ return statements.
>     (Marek, Sashiko)
>   - Add the V4H and V4M DTS patches 17 and 18. (Marek)
>   - Collect Reviewed-by (Marek, Krzysztof) and Tested-by (Marek) tags.
>     Drop Marek's Reviewed-by from the reworked patches 12 and 14.
> 
> Changes in v2:
>   - Rebased onto next-20260925, including Marek's R-Car X5H support.
>   - Keep .link_up() and require both the APP link-up events and the
>     PORT_DEBUG1 live link check. Clear the APP latches before enabling
>     LTSSM and reuse the DWC core's polling on the RC side. (Marek)
>   - Let the R-Car driver own intreq_pcim_sub in all configurations (new
>     patch 10) and check the reset request from its own handler instead
>     of hooking into the DWC chained handler. Replace the pre_msi_irq host
>     op from v1 with an export of dw_handle_msi_irq() (patch 4). (Marek)
>   - Keep the reset_control_status() check before asserting the power
>     reset. (Marek)
>   - Separate controller reinitialization from .init()/.deinit() and split
>     out preparatory changes.
>   - Use bool flags instead of a state bitmask. (Marek)
>   - Keep Root Port AER notifications masked until .post_init, after
>     enumeration. In v1, they could be enabled during port-service probing.
>   - Keep APP interrupt sources masked if the Root Port reset callback
>     fails, regardless of the reset trigger.
>   - Hold a reference on the Root Port in the link-down recovery work.
>   - Clear only the MSI-form Root Port latches through PCIEINTSTS0CLR;
>     the INTx bits are reserved there.
>   - Serialize dispatches to the virtual Root Port IRQ from its two
>     parent interrupts.
>   - Collected Marek's Reviewed-by on patches 1, 3 and 15.
> 
> v5: https://lore.kernel.org/r/20261020031049.969895-1-den@valinux.co.jp/
> v4: https://lore.kernel.org/r/20261015033103.3076869-1-den@valinux.co.jp/
> v3: https://lore.kernel.org/r/20261006084638.3821710-1-den@valinux.co.jp/
> v2: https://lore.kernel.org/r/20260928165230.3397664-1-den@valinux.co.jp/
> v1: https://lore.kernel.org/r/20260918032038.2216471-1-den@valinux.co.jp/
> 
> 
> Koichiro Den (17):
>   PCI: dwc: Add Renesas to the RAS DES VSEC list
>   PCI: dwc: Factor out the PORT_LINK_DEBUG1 link-up check
>   PCI: rcar-gen4: Check live link status in link_up()
>   dt-bindings: PCI: rcar-gen4: Add optional "aer" interrupt for R-Car
>     Gen4 SoCs
>   PCI: dwc: Export dw_handle_msi_irq()
>   PCI: rcar-gen4: Move deinitialization helpers before SoC
>     initialization
>   PCI: rcar-gen4: Assert resets when Gen5 SoC PHY initialization fails
>   PCI: rcar-gen4: Separate hardware setup from resource acquisition
>   PCI: rcar-gen4: Add Root Port reset support
>   PCI: dwc: Free the MSI domain after the host .deinit() callback
>   PCI: rcar-gen4: Take over the iMSI-RX interrupt
>   PCI: rcar-gen4: Recover the Root Port on link down
>   PCI: rcar-gen4: Route Root Port AER to a virtual Root Port IRQ
>   PCI: rcar-gen4: Route Root Port PME and bandwidth notifications
>   arm64: dts: renesas: r8a779f0: Describe the PCIe AER interrupts
>   arm64: dts: renesas: r8a779g0: Describe the PCIe AER interrupts
>   arm64: dts: renesas: r8a779h0: Describe the PCIe AER interrupt
> 
>  .../bindings/pci/rcar-gen4-pci-host.yaml      |  16 +-
>  arch/arm64/boot/dts/renesas/r8a779f0.dtsi     |  10 +-
>  arch/arm64/boot/dts/renesas/r8a779g0.dtsi     |  10 +-
>  arch/arm64/boot/dts/renesas/r8a779h0.dtsi     |   5 +-
>  .../pci/controller/dwc/pcie-designware-host.c |  32 +-
>  drivers/pci/controller/dwc/pcie-designware.c  |  15 +-
>  drivers/pci/controller/dwc/pcie-designware.h  |   1 +
>  drivers/pci/controller/dwc/pcie-rcar-gen4.c   | 725 ++++++++++++++++--
>  include/linux/pcie-dwc.h                      |   2 +
>  9 files changed, 723 insertions(+), 93 deletions(-)
> 
> 
> base-commit: 2fcb7513361b449384ef87200f9e1a20fc9053d4
> -- 
> 2.54.0
> 
