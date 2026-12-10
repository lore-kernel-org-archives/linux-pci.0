Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887806;
	b=yjIwVfeyNsXlrwzTIL6R5kqcmt6wAr+gftLhbC1YvQHR+HoufbS45uvA2NAlvmRdSu4k
	 kRmfD5YrZ0SjCU6thQAqAO9cApPypSgoYneu7cu+Ngyrv7k+VCRW8Me0XeC59OSQlLgnk
	 cpqiyEf7jR/xHwLqx4QJVCZ6btV5uARDB3v7gRRslIgCxt/XfvyL/wNa1nOuIHRKh75rn
	 HlrahIpxk0/9E1h4XO4lBorJC4qNWRCxN9DU7uVYez9rUT8FJV4NpYEw/HCKI8RrzoJbs
	 y1mMw6jMUqHbCOxEP5jy1txnEEbICBCTPnX4IUcsXzUfYF2G9p9um6kVad2mbDnYDzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887806;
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
	bh=ELyTROjcx8TStPr0lEUYoOPuOSIqa266tJskfOaR6Z8=;
	b=vHPyJSsRv3jczCx07R9xWUhwra6glT527ASu4HTCHGpWye8ikta3AgoUze3ijvv+pNFI
	 xe5MU7FCRaTjG8vighZk53/kJpwGKNpzL3tTRICMCQdfGrxJcr1YuSSqRgWVB3iWsuFQS
	 Fec4fTI50xTgWmCG2enOBkPqCNmozLhhWALGYirxe7FfDXAV8Vc3XkrALs3pbYgU8ETRh
	 AFmBzIQCXRy6slAvcaR1iyRdZi58fP4a1NToIFyeg+hVeSXvcLzUU2ZHO0gTQ/L7LrO+a
	 3VZ2G+/LDXxFHO1mow4kbSxcuIe/W70gU1V3cfKeC4XcckVeRfq7iHtxlAiKnnpKNfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b="lm/fnIFF";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.135
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11021135.outbound.protection.outlook.com [40.107.74.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC969606A68A;
	Thu, 10 Dec 2026 07:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC969606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=lm/fnIFF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cLubU67u/N+h1+4VcWhyaFm7+9hYmq/LPeepyZPpH+gRj8jKWmgu8fdEs0edZph3mk1sf2a3UwjYYIuCDUz5prvAv7fClOCNJUVhiSQBqu+LWYPHA+WlQFuln8rsE9B0O9Guokn7kAFxqpV9M0dvnTUkpw7Nwj7dTcWh8eJfVh/E/jWbbKQiQ/mPe4pLr0KnVK7FFBO0M13j2un/NH/+6YNK2+xFm0Wef0cZ9yBS6n1c8EyPX45TqwAakm+Ib75PvC1WwPFI2sDphD3kTpJL51XIhqrv+a0n1h9fUdVnDNLZvP1+quACj8/e7bzDWXy3ZE3DmNu3ss9UqZhJhrOdfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ELyTROjcx8TStPr0lEUYoOPuOSIqa266tJskfOaR6Z8=;
 b=sGtD60uXc5X9VD10E62VoSUZIFDMlOIlQutQCd4H1CQxS7mbcICDWTzvuQsVordqIWh8NSgVYCyeGESBnlHiLRXsyjpB5gQuWruXojTwk+Aceqdg+stxtQQgS0+o+7coU3cwBGDI626bgvepiBCu7/kreWpipEKDdP9cu5VnG104CxDoMwtxq72YJ3b4pKmKBykVIqb0GsTErYdHG7QvCkQzAt27cX3fgTUlODgKWE4ArrOxR+iSBkBYiLgTnOMRHzTc4ZZi1u0N+Gje7j6Ns8UEW3ctzjh0LxPb2T1H4YVX7jlDGJLMOiZ6tXCCp40dONGPUXVmLLTA5/UC9789hQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ELyTROjcx8TStPr0lEUYoOPuOSIqa266tJskfOaR6Z8=;
 b=lm/fnIFFwufoRXmGdATmwQfMKY1uuUGLKr7xOXW/K6qQJZBDy3QomF69ktcwejdzv6ieZQ3iYsoyEkfujFuJvOxL61JjKG/CMMOxrHI1xPzCv+KPLTPjAin1kzbZxwXg5n8Fru8oDdfQAyXsyptfYt2Del249LrEpChXGmqWoNM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TYCP286MB2146.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:158::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 07:30:02 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 07:30:02 +0000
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
Subject: [PATCH v7 04/17] dt-bindings: PCI: rcar-gen4: Add optional "aer" interrupt for R-Car Gen4 SoCs
Date: Thu, 10 Dec 2026 16:29:38 +0900
Message-ID: <20261210072951.3662349-5-den@valinux.co.jp>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210072951.3662349-1-den@valinux.co.jp>
References: <20261210072951.3662349-1-den@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0120.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:29c::20) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: 087c9a5e-e636-4623-3ee9-08df568f6742
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|10070799003|1800799024|7416014|376014|23010399003|22082099003|18002099003|921020|10067099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261021123027099003|261028144727099003|261009223027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	rqsehRI3eLPRFuLv1Z0IDQUftHIbuqq14QhhQjbhNHPVqC7zdniSx0bAmGJffdeHUZR0AVeG8CfnZ2jFZFRSku1eOBByWu/eNhMg8oal/7M5XCO8t2ta178K/PL+Fztq2St3AAOzTiX76dAB8d+bpjD02b2eBVrbdGJSQSpQNkSgv6mhr1fZPbpGTdaeHspq4fU27SHfRx+dp6fvcnLyHMBgOuTYpweTzMLBacVne+tpM2NOaQeSGRSNBfewmsFNt/SKXaR+zsItC3LD0RRlfFcZzgwhAGW7WrhL0w16plq10HiznDDKi9Jr/j/AIimwYzV8MraGOa0o8VdAMiSyM8UNeJANYbWvahx+a7Hm2GwLZvU/pTCEm+BwL4x8uQUGOSwILVxlhCs6lEkaGDQvWLSQjbqbyE4vG8t9OWPJsk3OGd7+eYf4GooLm3+EyLv6aiR6elDznXUqJ/5/V76ZIs6fAdnmA2IqTjb+Lsjnmzly7/RtMKvsuiQuWxxVZJpxF26Sb0USme9ptFS+0HiMMbMVlYqZZE8Qmgr8igLqbr/x2WgsPky+1hlMLyu28Z9Dyi2WSkyqE+wmwd9OEIrDHlhRdU1B/Zf2IOm8/Hv88z3aGCoHWHI6DCCq2taNS2CV6xwOU+ByhO+615cMBPVgtN8osj48etJpIJPWzb0aBNtf3X60Xi5ANT0XdVFroqYrgZtthtaV0cyRTwEForkgAQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(10070799003)(1800799024)(7416014)(376014)(23010399003)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261021123027099003)(261028144727099003)(261009223027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?uzDjy3JSjEq/OF33OEFcsleoABmrqBg5Ffpj9VcKWjsStzce5x08dYz2Y/1L?=
 =?us-ascii?Q?X0rsviY6ESO+I6JKVGQ/mZmAZ0RNMtpQmTnCDZ2oUSesKZJKOHaFFx0o58Ft?=
 =?us-ascii?Q?A/jNMbzDNtUn34IBS+Vj40Z4IFUDTRmxnvy3mqMxNzxZ+aX4JL9txSDGxrPA?=
 =?us-ascii?Q?CzaROQBLpn6pQEwSNj69UGk9WFtqfAZr53BgB1/0RBcsznillaq64hBukJaC?=
 =?us-ascii?Q?K373JWrGyVaMzLIRVVaPqen0ngPK/znLPA2TMX6FaWH0PkZfn7qL/ZXQW44Z?=
 =?us-ascii?Q?ZTspEGqLqg42vUZrLE8ERp6xuYvTeEORUM81vNMM2vrIFbyT2/sWqg3LNWlz?=
 =?us-ascii?Q?z51kOcEG0x5lkBr1DN5PEUJMCu7iEZXc2b4tsQ2tZkofVXa+6c08krFnVFuB?=
 =?us-ascii?Q?TbGkms6y0+3xwYOasU4KseKJGq2eTf8W0Pi0y4N1/xRkjeLn/QdMSypupywS?=
 =?us-ascii?Q?mO7UYvHqImjyh8PARx7cqyHn03fH6o9POzQLTpaULIOVj2kJXK2yvh2wO1QT?=
 =?us-ascii?Q?vKuEc4c0ZxmLvSMPAfMH6kff3/GyWcwRPKTWzWU8virlSvkRgaDRk9yJxDAT?=
 =?us-ascii?Q?3fvjtFQVJA/yoLlv4X0EOP4whFUgY4RnG+73Gb2KMK0OUAfzfsJW6+nE6xm8?=
 =?us-ascii?Q?b3jL3GdmCh+PIbZi0InVEl2cIBorhnf/Wz4fXsXccKgCuBpUeZoJkfZJt1iH?=
 =?us-ascii?Q?M3bkrR3eZTJmCvNm/pJ/jlCX7jDaF3ooTUd2AXyaobvIr4C4T0rhCv9DCm1j?=
 =?us-ascii?Q?J2oj7A9kSeJmjcB577h5Wcydw1ds72By/zEvE9Xcadjw+F45ySFcrLS4QCFK?=
 =?us-ascii?Q?iIloTzZ4tpb/WRApO1jTy1M+lUo41qTsA19cE4e/UBVg7pJRTtBjVzAsYM//?=
 =?us-ascii?Q?LMLfVd7oQnLfdZTNW72/Gl3odjyWumDXp+dNSPHxPAzkaqm33aQG8HsoLzQl?=
 =?us-ascii?Q?7KGxJX+10xthmx8XFWJXJe7qwxxAe3omST1bctA1lSRZpaG4QsrehTs+XJjs?=
 =?us-ascii?Q?o1QxdcxqQip/I1RTma8OpFZYoEeRDhauLSQggvDCKjVk/d5JEEjX+ezBb1qj?=
 =?us-ascii?Q?6GEP6y80/i4X/tXN3KOZZMQAqcwfVqlvItJ1zFuJxT4k7c6dlGDJ54zZAWv2?=
 =?us-ascii?Q?hi1OtFhbczI7yQrhRXMlHZcoeD/2H5H6ktY0fHjX8ro/p1sbb8P6erOrHyP8?=
 =?us-ascii?Q?2oUSiQxHckvi/R9MICCVxWUUO/CMlsPSBGyEkbDyc+IZoCpIRj7m+YvycTxo?=
 =?us-ascii?Q?EUHTsk6CyLCrLLeNr9gkklaNKpx0m3w7hZqER3e8d/X9dT/ceBkI4yHJBOMd?=
 =?us-ascii?Q?pC5Flj0HNyisj8ay4KFF4bDKKJR7QEkBjBnln8vmo4+6EGTukrTAnO/1JHdU?=
 =?us-ascii?Q?CCjlx8eeY3IjJrdt6W3cyNlvWrK8Wi7BU+Wuv6jcjSRzc+vMsFtUUbU+WQj2?=
 =?us-ascii?Q?VfhuuDQuFRevXGNp/zCXScQfVnPSOkAxBGoecmHKvbrJ8lPXUi6XDTiiXPCi?=
 =?us-ascii?Q?HtSvVDB9sPQt7QwhKBXfdQlDkMiolb8ctZIDerexvGVOz2QrGeMjTyGN+KjX?=
 =?us-ascii?Q?4zXnfwCAPgOlhBE0aQWualQziAJSe25Tg92++zklWZGFljYExGSbtPkLMnED?=
 =?us-ascii?Q?hfqsxAChnD+j3schQEbBJib9xqO7xxHvPpHhLE8D8lVBY0PVjU6oKOgO6ZMf?=
 =?us-ascii?Q?ZDoNT2G18o70ZBYaQw9aCFnzmh0Bs8dBQnZ6/iNfiy4cThjmW0RAgXVLgRAs?=
 =?us-ascii?Q?txe0h1wiwriHl3OKxvPoBlpzYaWtpdMp//0SprpbeHp0kYtVY6+F?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 087c9a5e-e636-4623-3ee9-08df568f6742
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:30:02.3375
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OKGWFBvkaz/9I4FbstDK5ojuz+jvhJD6IcpzISHT5rIWoGNFP9YZNlNV9aQ14/Yjo0sQnKYUAfeWHKXd5oDGhw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB2146

The intreq_pcim_lperr interrupt carries Root Port AER notifications,
separately from the integrated MSI receiver interrupt. Describe it with
the "aer" name so the controller driver can use it for Root Port error
reporting.

Keep the fifth interrupt optional on R-Car Gen4 SoCs so existing device
trees remain valid. Extend the example accordingly.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Signed-off-by: Koichiro Den <den@valinux.co.jp>
---
Changes in v7:
  - None.

 .../bindings/pci/rcar-gen4-pci-host.yaml         | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/pci/rcar-gen4-pci-host.yaml b/Documentation/devicetree/bindings/pci/rcar-gen4-pci-host.yaml
index a79780185d11..3b2cd6854b1e 100644
--- a/Documentation/devicetree/bindings/pci/rcar-gen4-pci-host.yaml
+++ b/Documentation/devicetree/bindings/pci/rcar-gen4-pci-host.yaml
@@ -26,10 +26,12 @@ properties:
           - const: renesas,rcar-gen5-pcie4 # R-Car Gen5 PCIe4
 
   interrupts:
-    maxItems: 4
+    minItems: 4
+    maxItems: 5
 
   interrupt-names:
-    maxItems: 4
+    minItems: 4
+    maxItems: 5
 
   clocks:
     maxItems: 2
@@ -96,11 +98,13 @@ allOf:
             - const: config
 
         interrupt-names:
+          minItems: 4
           items:
             - const: msi
             - const: dma
             - const: sft_ce
             - const: app
+            - const: aer
   - if:
       properties:
         compatible:
@@ -120,6 +124,9 @@ allOf:
             - const: app
             - const: config
 
+        interrupts:
+          maxItems: 4
+
         interrupt-names:
           items:
             - const: msi
@@ -149,8 +156,9 @@ examples:
             interrupts = <GIC_SPI 416 IRQ_TYPE_LEVEL_HIGH>,
                          <GIC_SPI 417 IRQ_TYPE_LEVEL_HIGH>,
                          <GIC_SPI 418 IRQ_TYPE_LEVEL_HIGH>,
-                         <GIC_SPI 422 IRQ_TYPE_LEVEL_HIGH>;
-            interrupt-names = "msi", "dma", "sft_ce", "app";
+                         <GIC_SPI 422 IRQ_TYPE_LEVEL_HIGH>,
+                         <GIC_SPI 421 IRQ_TYPE_LEVEL_HIGH>;
+            interrupt-names = "msi", "dma", "sft_ce", "app", "aer";
             clocks = <&cpg CPG_MOD 624>, <&pcie0_clkref>;
             clock-names = "core", "ref";
             power-domains = <&sysc R8A779F0_PD_ALWAYS_ON>;
-- 
2.54.0

