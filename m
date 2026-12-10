Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.122
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887817;
	b=WfTsm1Ty1/cjbOMMWxgw5Zb15p6sdGV78qTySb5h3ikcdVoMuU/ClJGZJKDgUzOqEKia
	 trXVaO5LsdVnmNMnqNPp5clXsPpvqshpoKWbPvN21WmIYJiY4Wezi6rG7dyymonWk5o5D
	 yAstNbojefQoN+Sd2vSULGxA5z/s7IGoD4jp0eNP/Zq3yLeEbmIoK/r1Gy7TvcaCCt64d
	 Pt7QkvGfXmwlcnxQXPoQY+PLGYoCjNhrZ8KLxepZsff9hPTKZcs062oSokuWq/qSBKzyS
	 FpyXWxUls+VFwkPNwnM1NVAZetPgPzaKQg7VAxS4m0ZeSozefJwRtxJJHZjxxbOMRZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887817;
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
	bh=hNcKNaitcS/uIywbGU81xX49MrIZlO61BwAzktaMJgU=;
	b=mbnX1OnZOy5ODgF9aq1jmwpUKKsQ7Xr2pyCpOnh5/ND97iNTCLA7fusMwgphTjxxzqgC
	 BXSBmU91HU69irN+P105vIIS2kZQSblDtPzue46DEm6EQLz8XDjmcl/WvbcCxQXJS5me8
	 wUEJ1BcrMTCtAUHpTN1ujtSZULvopzv8YzZfh5gcjskE4ZJFtExtDlIwfAVSJDqoZ+0v+
	 J7rmm/BELtDBR6MK7cjzNW7GwQLJbDE79tfIgskwvSIXbd/Uvpl/nnAdIsBM7tZPk1YOB
	 n6vLBue8RiBlE/GpYxSbMVgbTyiwoDCIZOFrnRoSxlmkkUK0RueoEtmT8L1BKlkLd9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=qvYVbEmH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.122
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11021122.outbound.protection.outlook.com [40.107.74.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C0B6606A338;
	Thu, 10 Dec 2026 07:30:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C0B6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=qvYVbEmH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lOfPyk5bLvT64Gucuok2G33p6rZkBtTH2mmCHm9Dh/eKSrn23b3zn05pP02ybgwhpKVYqUDiLszZzLTtg1KCn/uB+H5+9BpEVW/AEdT07ueHDZhd4QB6BnL3oTk/AZokRHcW7/JenUZWuCUAz84yqyH+BHdCqU5vRObymSsmt20352jegU3D/n7E1eorldurFJzsMnLF1bjUXib4fQDj1V1J3F3iAR94ti48vJH+ajtcnWjE9zNGSRC3k84OXng6SUlcTY83f5xHqXEOvzQXYCZ3V3R4YkoFpDXD+38lZUnsb+5u4Phger+lP4YsgQZh/bvq+WBb7GcXvBs9By3HIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hNcKNaitcS/uIywbGU81xX49MrIZlO61BwAzktaMJgU=;
 b=gdQZjf8tkA9a2IglHLxKQ/2RZVh0xT1ASf7SZsCKY/Z1AoEBRUjJ8odyKQJaHBBTqDuMemnNzmbOiUPWrN879de2ozgB9XowklmBA28ihyxp06ZeKk6Qtzboi+hQGtfu1NrI+8a8dkv7M+JjoMFfzfcxWGEJoSFU+zFdDHI/8UFga3MC99QG5cPwjxeE0CSH2YBOTpb73tP7l81XR2OWlo3dmT8M7wqJGIvtAFckakSDAVQ4//QHOaY30GfU0TQbyCtQl8XisMXPS5srJ+CX82c5sSLooi4064Ll76+XbMmdRaXeEOWTMxF+z1dfRMBhiWOded93XsRAKsrFm+eyeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hNcKNaitcS/uIywbGU81xX49MrIZlO61BwAzktaMJgU=;
 b=qvYVbEmH8Ykc1gJuC7mfNU7nqiTQu6qmB/JPk1YNV196eWc3P2lw9YoS5yFbhin+eQMZqZSTo6dlfpxgraMcyFxgBXNOxqo2UF14fLCYuytpdivLDgGynBF27nj8dh9Y6dE04DBn7uD3dcfBMKBzZRQoG3U6HLQ6NXMMAsJOwVc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TYYP286MB1787.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:f9::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 07:30:15 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 07:30:15 +0000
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
Subject: [PATCH v7 17/17] arm64: dts: renesas: r8a779h0: Describe the PCIe AER interrupt
Date: Thu, 10 Dec 2026 16:29:51 +0900
Message-ID: <20261210072951.3662349-18-den@valinux.co.jp>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210072951.3662349-1-den@valinux.co.jp>
References: <20261210072951.3662349-1-den@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4P301CA0033.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:2be::13) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: TY7P286MB6866:EE_|TYYP286MB1787:EE_
X-MS-Office365-Filtering-Correlation-Id: 5a95aa4f-2fb3-4c4c-40e0-08df568f6f18
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|366016|23010399003|376014|7416014|1800799024|56012099006|921020|22082099003|18002099003|10067099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	2BhTixjl537TzH+VLRaYviEaRIhFTg8bY5eSE8xyb9UtuNlafg93QxrBx5ISoD9On2kBPxxojQWnrPEWTUKSz4T3Ml6vQNl7u73TxHHPsaahCSQ+GUvIKa9w03YEynTmuqnEOpTOQnjv0j1GrLDBIefE2K76jH5oVfwl0ply1P1T0rGk8YYuM91P/CUNMB/Z5da2ul03ChBU15fCR/ThcEYp0VbhbFyACdsPZdSRvZaxxeXi8pcl3/elDLEHH+CVFB4DgM+tH64VJlOtQr+hIV8r+BhNi/gZTeIAjotJhDStP8qbl8UzxRDrVTO968A7VTyR50kzkiQd+D5aaQSbH7bJ+eUoPkTAOO51iD9rGL9KD3wRNXy+u+DTZLkwC/IKxmm0VoWKDYE3PskAd8morN3GOJ1wmRWhDyyQJHfR5nvaqoSeoaX82Q/T8Xk+J/onN146tCl1d1jHYrISf4FUIjo2HJuBX+frkzFa35H0lw9ro4lnLnudwiJLGtM8ESz33FPjngsS3WwVDH+sv4JV+j1S0nuG6PT5LhzJhbFBf4c1510O4WOPQ3B/m1DI359ugSkdJ0cJ1gTT0JVoofl04zI4OkBKgnbXjE51mXOmQo0tJxBfHWNMEpZUxvX1EesL51M+5Q3HSZZCEIQgVp4RSpvpDYz9MnlxapNipGZVCLFA6g0fz8UNNWf9ITw+Akwgbluy7Kzmk9ti/SGQPAniDQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(23010399003)(376014)(7416014)(1800799024)(56012099006)(921020)(22082099003)(18002099003)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?H6jSSqam7cBAj0GfnSH0qL1t247h90IE8XjH5bL1wtc5TOr+RzIRYmXstJfj?=
 =?us-ascii?Q?HLQ7QuFj4DdrG+Nk/uGIlesdxH+JXIocX4j+kfhAsBPz1cMHW0KtlAEILT9A?=
 =?us-ascii?Q?2w1XCTRViYNux9egNC3jCmKCDiLXn0XW3aqSqMtuOsW+tfCHWbIfyX/r361x?=
 =?us-ascii?Q?NSDKAfKzD6yewt6WEa/Fnr4E/Dlm/vCPoTtAs5fqpEEp4Jbv08QhZ5VlJeqc?=
 =?us-ascii?Q?lwuOLIxvOic6grVtPBqF04SDGihDixfXLmQaaOkGO/2+yNwLkW21GPPVplmC?=
 =?us-ascii?Q?V+6gaw6Kc2U7smVH0HdW3Dy/vqdhjITmXBxXSRlcrvje4TZwVbrUER9qYpeY?=
 =?us-ascii?Q?uN8ScYvhmHfSV4WbNCg94so5VxiNQNMe1PwLMjfuo8iYRZnka+ynG/gH3A4s?=
 =?us-ascii?Q?n9NEX+2xme34eUm8bQv5ZjbMSG2VLzeqBR8P6Nmr9ipbottNxlHqV2llK58l?=
 =?us-ascii?Q?Iq1z4MezUXHeuNb9s2bYx8vlavFv2HWS+oHmLyKBWoGdbev71bOMvlbjwbrT?=
 =?us-ascii?Q?ptmLr+zwiif4IxqMsRtA9OHOlkXyVfPJQ+8NxmcOq/fp8WE9If6xIAiZS4Vx?=
 =?us-ascii?Q?yBGzcj0vf0isheUAFUzu1RR3jrbpEM9JnBvi73wWrZr+X9zRQhqoMR6XILWW?=
 =?us-ascii?Q?TnQbnrQgedfSvXZyp+bVYGTlUK3mKa9myfTKiOmR6QLne7VJB5EHzpZRyJ05?=
 =?us-ascii?Q?Zp6t3cj3HJFltI8oRrx4r5spFzfysAVHkta45KvxIB4O/YLwWIldgWXMRgOJ?=
 =?us-ascii?Q?reZazKo+4GI+8DwtxXUGfEVp8NjdFUiFpLl5knZneTWpoezfSMa8UlsgP1NA?=
 =?us-ascii?Q?clAxkIvnN/CpK6+iY04SlJzF7pCErffY5VICyhGRarUSNXOZmafD/SXh27va?=
 =?us-ascii?Q?eIhje7THDPUmhJH3pAagCMpj1yaHQ3LBb0hadhsXvVLCpUhnjJlHTrq9VO5K?=
 =?us-ascii?Q?wf9xP7t9FaISO0ApVagtGDtVxqnMrzrTk/GHZTHmFKHNLJOlD5t6dObBKWO8?=
 =?us-ascii?Q?/QL93wrzIMKUR0LCqpaPb94BqM72Pfje8I0wpNWwfxfY99z8ALE/Ms2S+TUg?=
 =?us-ascii?Q?BbP2qiXntLQ5tfnbUSWznbeBxxzyVQx6nhf9Lc10wFbGxnA5y/XmZu/n2tSB?=
 =?us-ascii?Q?7v0aDgaDSO47Ur4Xk2Yu7iCGOwbNvhGZSy44jNqOI31vNzBQccrKFbS8xK0r?=
 =?us-ascii?Q?zKDSz/H7MDItqL6vfC/8mOUFh8/VqA+g1Cm5kjjBkoKoKl2eOsEPyNhqWhn0?=
 =?us-ascii?Q?i149B39jzStJsqA9KxXQUrE4qRE8Sd39JfiN6v2JU6CfzWoaMXA6uMtV2liE?=
 =?us-ascii?Q?e6ZclrBQmrDwiTQLg/t4OGJGRznqiEjdJL4gnsJHlEfZjJIp23PdC26jIfHK?=
 =?us-ascii?Q?qyfKl1b3rQFuf5jlRwO0idKq/X/S+KM/pfNZ2FjP1YtYNLAj6RH7PddxueRR?=
 =?us-ascii?Q?2rW350YAkx7oEf3csi0BbYlGfB1/hAKqREPU83vH1KCCnM8dbEv4suIAW3tZ?=
 =?us-ascii?Q?+riHOX/iBkQdz9Eo7xS5QFG9xm7JdWYfzSjb4hDQacY9GRNRDU9kroEyjRMK?=
 =?us-ascii?Q?lonoplxzYKY+ldJdSDxnP+WJTmuO6usNP2U/iJgq/TJXbw+6sVHl5bPOmEp3?=
 =?us-ascii?Q?iMYngi+1AWYos8jcesPsaxMD12uPkLHbul68nq7/uGL9NNjmEIIwQYtg6l4i?=
 =?us-ascii?Q?BfbJ0cEIsSJ3MBaxixc3puVnTxhr/CiDABa+nWvDBZFr7RyG4np8ZQ6fXd9x?=
 =?us-ascii?Q?uZer9Bsp37zolPbEYIWVzmTpMm7StsaGeTY2tlzo29PzkAZTCpUY?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a95aa4f-2fb3-4c4c-40e0-08df568f6f18
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:30:15.5444
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: n9wQLFnTWVlLfvfPMCT+KOnEIOfHojymv3VywqYN6SAdc+6BgS7ruf2AYNrGVuGNcGHkCfOrIAn7hpJkyZd/LA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYP286MB1787

The PCIe controller reports Root Port AER notifications through SPI 454,
separately from the integrated MSI receiver interrupt. Describe this
interrupt with the "aer" name so the controller driver can use it for
Root Port error reporting.

Append the new interrupt to preserve the existing interrupt indices.

Suggested-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Signed-off-by: Koichiro Den <den@valinux.co.jp>
---
Changes in v7:
  - None.

 arch/arm64/boot/dts/renesas/r8a779h0.dtsi | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/renesas/r8a779h0.dtsi b/arch/arm64/boot/dts/renesas/r8a779h0.dtsi
index 5f9223a0f446..a377aab3c8be 100644
--- a/arch/arm64/boot/dts/renesas/r8a779h0.dtsi
+++ b/arch/arm64/boot/dts/renesas/r8a779h0.dtsi
@@ -683,8 +683,9 @@ pciec0: pcie@e65d0000 {
 			interrupts = <GIC_SPI 449 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 450 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 451 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 455 IRQ_TYPE_LEVEL_HIGH>;
-			interrupt-names = "msi", "dma", "sft_ce", "app";
+				     <GIC_SPI 455 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 454 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "msi", "dma", "sft_ce", "app", "aer";
 			clocks = <&cpg CPG_MOD 624>, <&pcie0_clkref>;
 			clock-names = "core", "ref";
 			power-domains = <&sysc R8A779H0_PD_A2PCIPHY>;
-- 
2.54.0

