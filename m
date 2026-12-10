Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.104
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887814;
	b=PK3yWmJ7b5gEHEudTaJpZFcoX/LaLUuKHHdjUDM+XQ43T5OS8l3GsQx2ModRVyYmFsqo
	 TXkbRDLA5jsQzhH+IuA42oH5ELPS5dnDmiLJ6f4C6jYc1JwG4K2tYnnSBLdfAkZOFPZOH
	 8JM+b/LJ71JyG2LG31WNGPoZV7jc4n6G7JIhvuesxtmsc/ulHl1JgCxJTijDpyzE+E4nc
	 g9sbhGczgcjNY9ZfDHdAP2D4BJKI8G84YS+2/afUt5J2C3aqYJm57apQgJyli6ZD2XnqB
	 wdeNFdafK2jTYiPw0T1AtLAwcyEYXkpBav2Xp3Vzn0UFm64CvT2j19D6ClXBcmlcY4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887814;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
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
	bh=QyaSXVx5+T3Hqr/wl5yb/87EDid+Tmi2AdljA//6Ps0=;
	b=5nMoqtATgmVH0Fw707i7qquzZlZ1qY2EY/YNwb9ZZKotFBEMkOxM3qP5XRDI+GjajIn7
	 ghRtoK0oLw7IwHkHvbrfxqvBAaq+vSQ4ko14EQ4EQYOUkH4sqZ30UollNO8/QvNhz/4Am
	 +V7qVVSkqaoP02TEXHu4bP/V7TzreViD5y1uy3Lm5aRocuQjfzoVTgl96Zb7Nc+n3GnL5
	 99wZaa66NGjMeHcRKcpl80vVt+CSRWRMRjgeAMXbLX/m4uSsOhpbuvsX7Gvmmcbsq3qyH
	 jVfY0dddkj24Sg2TuoY5N5r4BSEuuVIyGs8a5dcCTZ9FsypHPsXX8NTAWxiKwgZ7HHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=GeqOVIYd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.104
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11021104.outbound.protection.outlook.com [52.101.125.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C69660A262A;
	Thu, 10 Dec 2026 07:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C69660A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=GeqOVIYd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CA3WDE4QjHDNjlSMQqJp3GcWe3OIC/9qVYyjR4x4olhYGERaseEJDNzo6qkHg587W0heoczh6IU8tnKHuHcdc8Dg+lOK0bAu3dkBUJxhPuKLyLzBd5/DFYOoyaYTZ7ZbuNnUlRNV2HpvqT6jikExDPsxbmjQw4MHJs0KDV9u4lrycIgelwwZmxnx0bJLSfQVWLxOl7A/hWGn5mPm/j9wJN2Fh3sbEWzRJykiFXYt/4uRpr5/jcoyQUSfl3QwXTABLBx+ezRSH1QLwhbE05asHju0L+xvL6kspk6Kuu2Z4QGP1T8GZdO6KRjeHMAyDC6VTc8CNQUZrlTlXlZDwRHM/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QyaSXVx5+T3Hqr/wl5yb/87EDid+Tmi2AdljA//6Ps0=;
 b=EWos4ePrMO7ovvmzYhMc78m4W/qWgNbQmi0pu0KO1KEaRx4Z5E01S1hd7sX0WwT2cZrZ1Lw9HYsCbWeQPEXwGOAyGRU7RI3rXLR/0N12WPrX05a6WrUQOMfHhItlTiJ+68AageEQja+kP/FBYRDPpZtvtBGFLFXcSex9++C7oF6DvKXEX2PGe49kGPxrwq22OLgyG4SX3aJ/GS1+hcJY8fV7LWLyz79fVaJzh0xt+uTSAtaiFTm38bT85pEuqoBij/fhgegjSXR+dTH+hGCw5RXBFYQKNSzbAxVZqvppB+yf7cBhfNQn5Uw9V9TNN3j3iwfS4+BHtCDxbUO/+tHItg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QyaSXVx5+T3Hqr/wl5yb/87EDid+Tmi2AdljA//6Ps0=;
 b=GeqOVIYdPTKO1ZdJZRpmqMITwnxTekue+e8HLVc6qPC7NOaaXGIa/tGdcWqqOVtTRWKP3ZLuoWpT0s+g9ZyVWsiuMoDBk4VL7GsFFdeloW/B7M0Oo7wSXLoDjJVRBT0b5I3hGbkReGXUQEs9mzEFL+4SR3k9UF25suHp9MRryqE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TYCP286MB2146.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:158::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 07:30:11 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 07:30:11 +0000
From: Koichiro Den <den@valinux.co.jp>
To: Manivannan Sadhasivam <mani@kernel.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	Shawn Lin <Shawn.lin@rock-chips.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>,
	Jingoo Han <jingoohan1@gmail.com>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Niklas Cassel <cassel@kernel.org>,
	Wilfred Mallawa <wilfred.mallawa@wdc.com>,
	Serge Semin <fancer.lancer@gmail.com>,
	linux-pci@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 12/17] PCI: rcar-gen4: Recover the Root Port on link down
Date: Thu, 10 Dec 2026 16:29:46 +0900
Message-ID: <20261210072951.3662349-13-den@valinux.co.jp>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210072951.3662349-1-den@valinux.co.jp>
References: <20261210072951.3662349-1-den@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY6PR01CA0022.jpnprd01.prod.outlook.com
 (2603:1096:405:3bb::18) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: TY7P286MB6866:EE_|TYCP286MB2146:EE_
X-MS-Office365-Filtering-Correlation-Id: 7177a8c8-9ecb-4270-567a-08df568f6c1a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|10070799003|1800799024|7416014|376014|23010399003|6133799003|22082099003|18002099003|921020|261022075727099003|10067099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261021123027099003|261028144727099003|261009223027099003|261021121427099003|261102123227099003|261026135527099003;
X-Microsoft-Antispam-Message-Info:
	/JYetWr/2w3pkIEjkFVRuSnJlJCiBmwZQHaDOlb29uVf0Y4f16e4bxfV+E7cRKhgF8kFG172KcE5rS7FPemiylwfOtGp9Ta0YGa43NaxC+YRLj2JnNZGqo1YfrFWVLWyDk2e6hajTYWiuIco4S7cNpK7OhWHraRpCJhbbK3yvSY3vsSHp0gmXMyfjIIeDbwRAsgoVVA74BeVRV/H3qOuWerIG8zpHfHNPVFr68wFfFayEYs4B2/nlAmqZDcOnAySTchyFwEFC3LR0eYljG2QsCYUuyzMJoZ4eSGJIqQsUQzzLDSdcO5yEiCAeiTFzZ9HSWbDY9+Uw5DH5qQh1aCPeaQBHkCVLKalGE9PzSncRTktQEukoJcFzau74Ty5GdvBvffHbETqx+3DeLy+NYUlIkSJg4iPXyZeEXMluboiVbeEHzaGYtcjUSQkA+M8hy885jiueLeXS1N/ezm31naI7X+1ETgElsVdoJ2mnJwiUnD/wI1Ntpqw5++L/0m0P+Xo+6Sh/BxSYxfntivJmVwqKKrq74zMD/NsnTY228jgWM7HXKGG3YtcoITLlEPyVQgVe0encFISQHY4QeZM1jr5hr0HjCcvmIb6Y3ZPvLxXULN1ycx+9d7nTNk2vEihTewd2cFmNbcnLUibPNzjkGG+NVcN0QBK7qk369hBxdbe8AA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(10070799003)(1800799024)(7416014)(376014)(23010399003)(6133799003)(22082099003)(18002099003)(921020)(261022075727099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261021123027099003)(261028144727099003)(261009223027099003)(261021121427099003)(261102123227099003)(261026135527099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?C4dLItNCBsdFO2sYTFBI1UZ67Fu5R6r5pFnKEKX0dTB93j2p1iV+jS6Gc5r3?=
 =?us-ascii?Q?RhqPyer7Awqa9kcLiW7F92pgzrulsfwEQFDnv9pdq193oVObHMnO3Ll6F0iZ?=
 =?us-ascii?Q?8Mp97KlaOpgJZn4vtYekKtrmO8K3CoITe3csZcYnM/iM+UCQj94PuW88ZFWn?=
 =?us-ascii?Q?NjVH+KjiUcDdVzae4mehYMwfNg/yEBBn+0st7jBrEU9o5KpZ+O1CR/DN7cpo?=
 =?us-ascii?Q?oVrsai9m5otHJfq+GhK5tjTmPqkAIogPQF8O55qh+mu3ouA+9QNCNcrQUnjl?=
 =?us-ascii?Q?q091BCudFXSGmtHVD7G6+vPeeE1umQFSXJorcLRN99R433ruQG0RIY5wtSDy?=
 =?us-ascii?Q?wByk0hW+Z+Ez61m6W53ozxtdSj+Hi1qB0a2LqKF/yNIVH65EBvitSLT44scA?=
 =?us-ascii?Q?gGroK9H4/zx5B6HZQMo8HKMwNK5qwW37kRoerQOflHq2HCANziqX/lm6G1Sn?=
 =?us-ascii?Q?l8CBj2nfVXLgfInPNBD/WdkLvgEfk1eFUuHSRy6G+DJ4x68MyPFLA3I9I8V+?=
 =?us-ascii?Q?zbB3wNvfrlovdDdWuLD5NGbK2Zbo/m6aI9MzVKEHe4yxBm8cZ5lmGq/y4XXD?=
 =?us-ascii?Q?kaZ/UUmcO9UHlwFPBmRJ2M1JcLi+7MijleztzcKg9PgRZSvNYAtlNPjn7X4g?=
 =?us-ascii?Q?Ox4oX6PYV9qA2AW81x/af9LGI0Jn9Lhk5ojodCFztRSdcvj2vaXj/vWr3dmG?=
 =?us-ascii?Q?EdiS1NOa6cG5tahV9yV3GDR7V4ZkYQdP2rt7QR3AOsAtWPOTUH9ZX/qDzvG6?=
 =?us-ascii?Q?vjVB/dKYGk1kACeEk+j115Ku1Th2XwSrGobAZpPcrc0B7wrnZM8TH9Wu4w2u?=
 =?us-ascii?Q?U6IZ0CT6IFT+G7Q2ho4x1214gBb6Npi2XNmQ+eAKAwuJ18M93iBpPxP+UygY?=
 =?us-ascii?Q?efZvxYKkvKdK7JMiMvKFYz0Nia1VwZiw5jNLHH1xDv4vNK9mxG28vbZvMR2K?=
 =?us-ascii?Q?p2d+K9Ln9lZp+ubP8zqbTDuOVWHowin6BZH//WiLgcWhSnMG/DKQFpOpvxD7?=
 =?us-ascii?Q?3i86YwBZ7Q4VMSX8e1oVksZ4548OZuN1Utq2QGy6azG6tgpBHFvw+ZV+gIFb?=
 =?us-ascii?Q?NUDndlgrnZ+QO8dW3tGA6LkeWIn4EtjXn1/WJyqOk34+GHn+9OP4A6dxX3zo?=
 =?us-ascii?Q?08pTJ+oL3G38uZ4qHDwVgouAL9f2OS7bNpk1g68CphkaaOo84s6y5tNCguk3?=
 =?us-ascii?Q?0JriQJcsdn1eoBmFGnyE75eTjSGvSETas1EpFZjrym6LGtww0PAvpKYoZyS+?=
 =?us-ascii?Q?SMZQTufPQkEAnQC/tFCoUqkew9sQa5txG44kvaRAmcnA/yDxCqvDJmPlXMHd?=
 =?us-ascii?Q?S3je8pEaKTRRkdzzBJGAxQLdPaqcdTcYpSzjLvbTYQmYbEBwkjD3YEJqJJgO?=
 =?us-ascii?Q?SPi3eCJFNvjqQ5071W9jK3zxGW3nkTMEjy/RcH1mGQ/0J+ti9Gw49VpuK1pS?=
 =?us-ascii?Q?9yC+ZdBPBgOxoRbwCLSgrBzmMTiy2n17/LP1JPEoIBXXe7pia54X+weWJR6T?=
 =?us-ascii?Q?tuepbKor5qfCHtaiCvV9ypEPSzkuLNz7wypxtU8IJuf4Cv1FhaDJKTbL5MET?=
 =?us-ascii?Q?LDnyKwDHr9lhNV5wv5lTnJ+lLyIFwtl569diS+XZbxzRy6R/lNEK3xN2ySk8?=
 =?us-ascii?Q?eaKtmB55skPAyZwc2rFEszYpcV+86dlqjujEwE6+8R6jOi+xhzzrzIp5sPHm?=
 =?us-ascii?Q?DEYhzxv8ylhXFFdDOmDA3rjjNsUjRS+4Q8PHIrcAOK10vqCMxzDJdHYSaiTx?=
 =?us-ascii?Q?1YmtbXpGM2jg7bNF8v9CCG6aMzLDKiDFEDvvi8g6ulcFiTXoeTX/?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 7177a8c8-9ecb-4270-567a-08df568f6c1a
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:30:10.5173
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: d/afEpr+HI0rE4gIszmNGUGbHgWBx3O+rB7V3bQvAlbfFthqB/2/cdxrILxbV4+4rDdzOhJJvnBI7wBDVgbZWA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB2146

On R-Car, the controller's reset requests (smlh_req_rst_not,
link_req_rst_not) arrive on intreq_pcim_sub, the interrupt the MSIs are
demultiplexed from, so DBI is read as soon as the link goes down. On
R-Car S4 that is a hazard: DBI accesses issued within a few hundred
microseconds of an unexpected link down do not complete and hang the
host. In testing, the first Root Port config read after powering off
the link partner hung unless delayed by ~300 us.

Check the APP reset status in the interrupt handler before DBI is
touched. When a reset request is latched, flag the controller as
needing reinitialization, which masks the sources, ack the request and
schedule recovery work. The work calls pci_host_handle_link_down() on
the Root Port, which runs the AER-style recovery and resets the
controller through reset_root_port(), holding a reference on the port.
If the Root Port is absent when the work runs, reset the controller
directly so that successful reinitialization can restore interrupt
delivery. Hold the rescan lock across the absence check and reset.
The APP reset-status check also reports a recovery already pending,
whether started by another interrupt or left over from a failed reset,
so the handler issues no further DBI accesses until a reset succeeds.

Arm detection after initial PCI enumeration, so recovery does not
interrupt device discovery or resource assignment. Only unmasked status
bits are handled and pending latches are cleared when the sources are
re-enabled, so requests recorded during probe or the reset itself do
not trigger another recovery. Teardown only disarms the detection: MSI
delivery has to keep working while devices are removed.

Run recovery on a freezable workqueue to keep it outside device
suspend/resume. Reject suspend while a reset request is pending,
including one latched after the parent IRQs were suspended.
dw_pcie_suspend_noirq() would otherwise access DBI, and the queued
recovery can run once the system thaws. Disarm Root Port events during
suspend and re-arm them in .post_init() after resume has set up the
link, so taking the link down for suspend does not start recovery.

Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Signed-off-by: Koichiro Den <den@valinux.co.jp>
---
Changes in v7:
  - Adjust context for the base tree, that now includes 68b0b7f5b928,
    by passing false to dw_pcie_suspend_noirq() to preserve the existing
    L2 policy for suspend.

v6: https://lore.kernel.org/r/20261127031145.2521228-13-den@valinux.co.jp/

 drivers/pci/controller/dwc/pcie-rcar-gen4.c | 127 ++++++++++++++++++++
 1 file changed, 127 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-rcar-gen4.c b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
index 78ad454083d0..c8523664ed69 100644
--- a/drivers/pci/controller/dwc/pcie-rcar-gen4.c
+++ b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
@@ -25,6 +25,7 @@
 #include <linux/reset.h>
 
 #include "../../pci.h"
+#include "../pci-host-common.h"
 #include "pcie-designware.h"
 
 /* Renesas-specific */
@@ -40,9 +41,18 @@
 #define MSICAP0_MMESCAP_MASK	GENMASK(19, 17)
 #define MSICAP0_MSIE		BIT(16)
 
+/* PCIe Reset Status */
+#define PCIERSTSTS		0x0020
+#define SMLH_REQ_RST_NOT	BIT(2)
+#define LINK_REQ_RST_NOT	BIT(1)
+#define LINK_DOWN_RESET_MASK	(SMLH_REQ_RST_NOT | LINK_REQ_RST_NOT)
+
 /* PCIe Interrupt Status 0 */
 #define PCIEINTSTS0		0x0084
 
+/* PCIe Reset Status Enable */
+#define PCIERSTSTSEN		0x0300
+
 /* PCIe Interrupt Status 0 Enable */
 #define PCIEINTSTS0EN		0x0310
 #define MSI_CTRL_INT		BIT(26)
@@ -53,6 +63,9 @@
 #define PCIEDMAINTSTSEN		0x0314
 #define PCIEDMAINTSTSEN_INIT	GENMASK(15, 0)
 
+/* PCIe Reset Status Clear */
+#define PCIERSTSTSCLR		0x0330
+
 /* PCIe Interrupt Status 0 Clear */
 #define PCIEINTSTS0CLR		0x0340
 
@@ -117,6 +130,9 @@ struct rcar_gen4_pcie {
 	const struct rcar_gen4_pcie_drvdata *drvdata;
 	/* intreq_pcim_sub ("msi"): iMSI-RX and other controller notifications */
 	int msi_irq;
+	struct work_struct link_down_work;
+	/* Allow Root Port event handling after enumeration and until teardown. */
+	bool rp_events_armed;
 	/*
 	 * The controller needs reinitializing; the APP interrupt sources
 	 * stay masked until a reset succeeds.
@@ -543,15 +559,35 @@ static int rcar_gen4_pcie_host_msi_addr(struct dw_pcie_rp *pp, u32 *msi_addr)
 static void rcar_gen4_pcie_app_irq_sync_locked(struct rcar_gen4_pcie *rcar)
 {
 	struct dw_pcie_rp *pp = &rcar->dw.pp;
+	bool rp_events = rcar->rp_events_armed && !rcar->reinit_pending;
 	u32 val;
 
 	lockdep_assert_held(&rcar->app_lock);
 
 	val = readl(rcar->base + PCIEINTSTS0EN);
 	val &= ~MSI_CTRL_INT;
+	/*
+	 * Note that rcar->rp_events_armed is not checked here because device
+	 * removal may still need iMSI-RX interrupts after Root Port events have
+	 * been disarmed.
+	 */
 	if (!rcar->reinit_pending && pp->use_imsi_rx && pci_msi_enabled())
 		val |= MSI_CTRL_INT;
 	writel(val, rcar->base + PCIEINTSTS0EN);
+
+	val = readl(rcar->base + PCIERSTSTSEN);
+	if (rp_events) {
+		/*
+		 * Clear latches recorded while the sources were masked, so
+		 * stale requests do not fire as soon as they are re-enabled.
+		 */
+		if (!(val & LINK_DOWN_RESET_MASK))
+			writel(LINK_DOWN_RESET_MASK, rcar->base + PCIERSTSTSCLR);
+		val |= LINK_DOWN_RESET_MASK;
+	} else {
+		val &= ~LINK_DOWN_RESET_MASK;
+	}
+	writel(val, rcar->base + PCIERSTSTSEN);
 }
 
 static void rcar_gen4_pcie_app_irq_sync(struct rcar_gen4_pcie *rcar)
@@ -615,6 +651,50 @@ static int rcar_gen4_pcie_host_msi_init(struct dw_pcie_rp *pp)
 	return ret;
 }
 
+/*
+ * Consume a latched reset request and start recovery. Returns true if DBI
+ * must be left alone: a request was just consumed or recovery is pending.
+ */
+static bool rcar_gen4_pcie_handle_link_down(struct rcar_gen4_pcie *rcar)
+{
+	u32 status;
+
+	guard(raw_spinlock_irqsave)(&rcar->app_lock);
+
+	status = readl(rcar->base + PCIERSTSTS) &
+		 readl(rcar->base + PCIERSTSTSEN) & LINK_DOWN_RESET_MASK;
+	if (status) {
+		/* The sources are only enabled while armed with no reinit pending. */
+		rcar->reinit_pending = true;
+		rcar_gen4_pcie_app_irq_sync_locked(rcar);
+		writel(status, rcar->base + PCIERSTSTSCLR);
+		/* Keep recovery outside device suspend/resume. */
+		queue_work(system_freezable_wq, &rcar->link_down_work);
+	}
+
+	return rcar->reinit_pending;
+}
+
+static void rcar_gen4_pcie_link_down_work(struct work_struct *work)
+{
+	struct rcar_gen4_pcie *rcar =
+		container_of(work, struct rcar_gen4_pcie, link_down_work);
+	struct pci_host_bridge *bridge = rcar->dw.pp.bridge;
+	struct pci_dev *port;
+
+	/* Serialize the absence check and controller reset against rescans. */
+	pci_lock_rescan_remove();
+	port = pci_get_slot(bridge->bus, PCI_DEVFN(0, 0));
+	if (!port)
+		bridge->reset_root_port(bridge, NULL);
+	pci_unlock_rescan_remove();
+
+	if (port) {
+		pci_host_handle_link_down(port);
+		pci_dev_put(port);
+	}
+}
+
 /*
  * intreq_pcim_sub carries the iMSI-RX interrupt along with other controller
  * notifications, so the driver owns it instead of the DesignWare core (see
@@ -625,6 +705,10 @@ static irqreturn_t rcar_gen4_pcie_msi_irq_handler(int irq, void *data)
 	struct rcar_gen4_pcie *rcar = data;
 	u32 status;
 
+	/* Check reset requests before MSI handling, which accesses DBI. */
+	if (rcar_gen4_pcie_handle_link_down(rcar))
+		return IRQ_HANDLED;
+
 	status = readl(rcar->base + PCIEINTSTS0) &
 		 readl(rcar->base + PCIEINTSTS0EN);
 	if (!(status & MSI_CTRL_INT))
@@ -663,6 +747,28 @@ static int rcar_gen4_pcie_msi_irq_init(struct rcar_gen4_pcie *rcar)
 	return 0;
 }
 
+/* Keep link-down recovery out of initial PCI enumeration. */
+static void rcar_gen4_pcie_rp_events_arm(struct dw_pcie_rp *pp)
+{
+	struct dw_pcie *dw = to_dw_pcie_from_pp(pp);
+	struct rcar_gen4_pcie *rcar = to_rcar_gen4_pcie(dw);
+
+	guard(raw_spinlock_irqsave)(&rcar->app_lock);
+	rcar->rp_events_armed = true;
+	rcar_gen4_pcie_app_irq_sync_locked(rcar);
+}
+
+static void rcar_gen4_pcie_rp_events_disarm(struct rcar_gen4_pcie *rcar)
+{
+	scoped_guard(raw_spinlock_irqsave, &rcar->app_lock) {
+		rcar->rp_events_armed = false;
+		rcar_gen4_pcie_app_irq_sync_locked(rcar);
+	}
+
+	/* Handlers queue the work under app_lock, so none can follow this. */
+	cancel_work_sync(&rcar->link_down_work);
+}
+
 static int rcar_gen4_pcie_enable_device(struct pci_host_bridge *bridge,
 					struct pci_dev *dev)
 {
@@ -870,6 +976,9 @@ static void rcar_gen4_pcie_host_deinit(struct dw_pcie_rp *pp)
 	struct dw_pcie *dw = to_dw_pcie_from_pp(pp);
 	struct rcar_gen4_pcie *rcar = to_rcar_gen4_pcie(dw);
 
+	/* Re-arm Root Port events in .post_init, after link setup. */
+	rcar_gen4_pcie_rp_events_disarm(rcar);
+
 	/* Stop the handler before asserting reset and disabling the clocks. */
 	rcar_gen4_pcie_quiesce_irqs(rcar);
 
@@ -880,6 +989,7 @@ static void rcar_gen4_pcie_host_deinit(struct dw_pcie_rp *pp)
 static const struct dw_pcie_host_ops rcar_gen4_pcie_host_ops = {
 	.init = rcar_gen4_pcie_host_init,
 	.deinit = rcar_gen4_pcie_host_deinit,
+	.post_init = rcar_gen4_pcie_rp_events_arm,
 };
 
 static int rcar_gen4_add_dw_pcie_rp(struct rcar_gen4_pcie *rcar)
@@ -891,6 +1001,7 @@ static int rcar_gen4_add_dw_pcie_rp(struct rcar_gen4_pcie *rcar)
 		return -ENODEV;
 
 	raw_spin_lock_init(&rcar->app_lock);
+	INIT_WORK(&rcar->link_down_work, rcar_gen4_pcie_link_down_work);
 
 	ret = rcar_gen4_pcie_msi_irq_init(rcar);
 	if (ret)
@@ -912,6 +1023,8 @@ static int rcar_gen4_add_dw_pcie_rp(struct rcar_gen4_pcie *rcar)
 
 static void rcar_gen4_remove_dw_pcie_rp(struct rcar_gen4_pcie *rcar)
 {
+	/* Cancel recovery work before removing the PCI bus */
+	rcar_gen4_pcie_rp_events_disarm(rcar);
 	dw_pcie_host_deinit(&rcar->dw.pp);
 }
 
@@ -1309,6 +1422,20 @@ static int rcar_gen4_pcie_suspend_noirq(struct device *dev)
 	if (rcar->drvdata->mode != DW_PCIE_RC_TYPE)
 		return 0;
 
+	if (rcar->dw.suspended)
+		return 0;
+
+	/*
+	 * Recovery work queued after the workqueues were frozen cannot run
+	 * until thaw. Abort suspend so it runs then, instead of touching DBI
+	 * here. This also catches requests latched after the parent IRQs were
+	 * suspended.
+	 */
+	if (rcar_gen4_pcie_handle_link_down(rcar)) {
+		dev_warn(dev, "Controller needs reinitializing, aborting suspend\n");
+		return -EBUSY;
+	}
+
 	return dw_pcie_suspend_noirq(&rcar->dw, false);
 }
 
-- 
2.54.0

