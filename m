Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887803;
	b=tVYmm3p1pwt+F9USFkwheYTvFdhyTJ+Rg2uYCy+B/M5PP5vvdvrC9mxGa+T3vv+QOAKs
	 jjTuzg7S+H/vXbxfckW/2bYD9Y0TWaLpsZW3XWhFADyn8t0glvYEsDSqdyYTlFhips3xL
	 +kb6Z2eh2cDGErt6OQAs4xh7SMjUXFfk9NcuXubgzkRl/l71ttnZpnXsyx1DKma+5BbM2
	 DyCWU9mKhIUXBxXGkNFOs0WGJ0h3VSvQb7kDWArRP9ZDB5mIsBPJbhIgyxnhtkkUQMW2l
	 CGsEj+x7deDzIga3qSoWlyXwYYTeLrcO8Nc0CbS4QDJSnxPuUDKXeklLoav2wrrUAOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887803;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=zKUod6tswehvRUJa7eUJuhvsuXvq9vSTDN/SaacKYNA=;
	b=C20HS4IB6BiU3Gi/nBe1kmsBYEJ28dLTsLR+btPVXfJf4rToi3ec4z2JMTp0qzowfqsy
	 AKLkVSaoG/rX//0wfNgFWtVmxmMaxrfE5328JRuszHwGplIZZ4KZ9vGBZOJZLcwBpggIq
	 HiInmpN1yrWauEqQLAPFVCV19U/i+V1cRtHbGjW60fKOi/YY1Jp3FzBYYK7pxVczHc29y
	 vyxW10bW5122Cgfzn6qD8n4Hvw2vkU8i+itzUPUeuSjaS6Dh7SiceFhMnBzKEmUQ0JTDh
	 KmUdNHqEOTVsvxO0Ex6fVY/gQ4Fm/+YbCr8wmI3JG0SterBbVrAoy0HaGtODKDVENfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=o7Z3YGT2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.135
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11021135.outbound.protection.outlook.com [40.107.74.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CED6606A323;
	Thu, 10 Dec 2026 07:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CED6606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=o7Z3YGT2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lB+Nc9pBAkLbwprn4hwWnTrcpbSMupXJHYO/PTRghZie4/osjmS/hROt6PSk/ykR8+h2mQWOGRCkRyaYsAVIrekYamPa2c/sYZ09fOA6eGCVN+3YEcQN5s6fT3komykAyP/ryuM7c/PXHCHDbaU3pGgf/X0tpDOr3L19jin4FW8Z1YwFuRGtNwQ0cS06zIymsUp3dekT42O4zNa80zmcdH4MkgnjtKJymR/ggK6LHf/4mO3dmjoxuklndZvFpWIq4gJe0KxszhvBwxjqKyvbiBpZ4GQ8M4ZRrzMT5Ofgze6MjMtbyTLeTLLUhmddVe0GJgt9Zk/ZiMGvKkboDRdkAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zKUod6tswehvRUJa7eUJuhvsuXvq9vSTDN/SaacKYNA=;
 b=xuEpnk0L18r6a8/AB6jDsUaroxVXBUbk5uCRCvVgAUoP5TnwxisA6UX+KsA93GBYspT1uxznWHK1GSLs45Dp4mJCIbjomeb/bZQTth1UiwU+hzb99vdkV1+J5y+hGTJd0JhegG8Omr4njqL4Q9ZKA6E3bdl2lOCDpvf6V0dkKPSBMy/dgx7mcgIODPNkKYnr2NxB7i9ltkB2h/vZLA+cvopg346jAjBZa4xq/nhhAG6esgNLT3u2PCY7jH//uuqjDw+82JGi7v2C6447hGEpVz2iSkfKyatGW/gEejXzww92ePZw4jTeLuIzirYkQa1ZcB8hHdIxASifWsFPY3DOlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zKUod6tswehvRUJa7eUJuhvsuXvq9vSTDN/SaacKYNA=;
 b=o7Z3YGT2LnOCGHqngT+pSG8Svsp9yNiGFnJPDhilukAoLJBjx07sGRJO6PknETvbAECKrug735bPmeA7ZSL1OnX76Y/HVOLNr6LOSEgpx8gjCfVN4lTvJiDljCKZrUIMATPTf8L8t2YHww43ePqfUifv+OwLFH97PK+JE1/f9BQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TYCP286MB2146.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:158::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 07:29:58 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 07:29:57 +0000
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
Subject: [PATCH v7 00/17] PCI: rcar-gen4: Recover from link down and route Root Port interrupts
Date: Thu, 10 Dec 2026 16:29:34 +0900
Message-ID: <20261210072951.3662349-1-den@valinux.co.jp>
X-Mailer: git-send-email 2.54.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4P301CA0106.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:37b::17) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: 9abebf74-0a1a-4c78-73b0-08df568f646e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|10070799003|1800799024|7416014|376014|23010399003|6133799003|18002099003|921020|261022075727099003|260925021311599003|260925022911599003|10067099003|260925021911599003|56012099006|261022105027099003|261026140227099003|261026121527099003|261021123027099003|261028144727099003|261102130727099003|261009223027099003|261021121427099003|261102123227099003|261026135527099003;
X-Microsoft-Antispam-Message-Info:
	sfw7Y0sALXUFnf8t8dxF6tasgGtC1g3lE09fkAkyrBhtppXBmlLzk+GEoTG1s40TRkd7IvoPFC+g9v+tnF6ukD0OyxEtIQzV7Hp/QCfegZi/OB8gr+6/+hSb5fHsGYZ41oLEROsu5kbQ6x//wEbAtlgaqDuOKg6s/k8L7oU8LQCbGLUNRSc+pXPjbUbSFWPJmcZwwW3i6pEINQmZrXS4RAweLw9ZyR6WeWC8C7mXHG5KsdMfU4vjdqQRIx2HBPmtSjg6VD+8gEqk9vqsvhQsXzrKfoP7nyTOhrm/2D5b3nmfGj2hT6sb8GD+paei+WMjiweHStCnneV4hhdDFUsM6zCoCzhrkn7zh8JRFORRfiyaXvBBHcVYDKPwNqDP/PdRuUgve0tJk69bDicFvcWO3nxr4aF+y6hOv5zWLrPYAsAVggaXiN8BE+Arbgxf/hP3b3W2WuU2OI811PKtGc2QJZNc3JJ2hCb9G8R4Y71lXXR14on3ZnhKAU3vxlriHp5NcG7wAEIr2164B1VzxSc7CKzOQ2aCYtJ8MdaadApnK3xhb2h2KU+AlH8P+w4IdpjvCN5ksasbyCcCkQyFIcgT0+4Lr/9xPKx8TjMmjZSHXrrdVe5barbLsqZ/lSzBI/B1IeWX7GOODbTGybIKWeqAuiEBk1V8dQvjxZ1aClTDq+g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(10070799003)(1800799024)(7416014)(376014)(23010399003)(6133799003)(18002099003)(921020)(261022075727099003)(260925021311599003)(260925022911599003)(10067099003)(260925021911599003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261021123027099003)(261028144727099003)(261102130727099003)(261009223027099003)(261021121427099003)(261102123227099003)(261026135527099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/dC98w3VNkmNTM0kyATt+v6bM3Szx8HEA7vaJZjvnN4u75c4A592eDfndsQK?=
 =?us-ascii?Q?QD6dvE4Z8vuVek5uezYADkbiZ1Nvd3vAuveMsvmyfMKejm9VwbSVeWgpk8P2?=
 =?us-ascii?Q?SKjh9HqIMiYq9fOXcxpJhWo8wTiFWPjf++dMuq68mHyaFqDpvMFscPzIgnkE?=
 =?us-ascii?Q?wKb3UF2QcTm5H/up4upwQTiUtcnAnmtWbeSqO6BMdph9ZuhKH9RH0rZBWiC/?=
 =?us-ascii?Q?fnga+ynF0DGgOQGGiN5cbCMz8EPj+xbn10cwvlVw5UPTwm28rktLa+Meywed?=
 =?us-ascii?Q?8uMLa4A3h2gnZ7baAhxi5S5jvWo/DVz4sgMFrgdB5IFgZcvd1lcKfPTX+gye?=
 =?us-ascii?Q?N5h2xiBDjWn3GoGOjVYlo8NJRjCCpVauf9Y3lvnN9Qux4obmMlXQz5SYabNy?=
 =?us-ascii?Q?HJtpi/JjjzW+4veRI5DkLu3dt0r5oVcM5qI4N/vg0bzvY/K4uymjMcaBngvp?=
 =?us-ascii?Q?yrWB2tal71tdMHjgPYGYiE2aHcAXM2TiNFmdkBdYK/FqIKDaeR7w7WNI8aQX?=
 =?us-ascii?Q?PMtI7OXwUv4rdj0V25n87U/1IKKx+mtsXC9zQ+ubftnwQkpA2OhTT9raHxSo?=
 =?us-ascii?Q?YiJ2DjdddESj+Sy0S+j1z9iZbRCDplTtGOJZWxM5gbgfsPLJADKySXmG0A7Y?=
 =?us-ascii?Q?VuMkXZ/oyRPX5XSJUz4goINCrt79ewK51VP/0Igjg3P1qUoep40J/bgpOz6e?=
 =?us-ascii?Q?OSkiLgmHVDwWYc+aFB0XbezWdj8g2gTYVn3ZkUDRsKBFbzh6L2Gri8jbtr4L?=
 =?us-ascii?Q?+Dlg4urQbcEl0dgrbqP/woHRFTqB6SsRHhi55HSTI5WIh0Y3YPC4lVoR7XyE?=
 =?us-ascii?Q?IdefSl1crlzNfrV/uly4KxQCfKInU85+vMWy6sRU414qcwRx6CxC0zlgFBwD?=
 =?us-ascii?Q?H5auGskiqZyxrsBoXpLIbdOAlyVsEMymoSSt8IwALervPC2kxSzqrBFtTG1G?=
 =?us-ascii?Q?7tB8M2vquLE2NYZU/SN0w5EGbdlkU0uH5jgRa9uFqM6ZAK4ZPrDziUtfb1Hf?=
 =?us-ascii?Q?0DnIa75pEilxTIGp5BerB4EfNu83Yx+CGTlJ/kAPhtjLHasyMppp+mkJtB+A?=
 =?us-ascii?Q?qXnCa3WdqPhqZsPiZp8Tdw+jKvW1KtHPsiMkDaIYgfl24I0a4h+LL2zZ1O6N?=
 =?us-ascii?Q?A0+3e7wLy7+i0FienjJAcebgWMEyx6t/0rI7+12efNOkJhNuF9pD9OTBoc7K?=
 =?us-ascii?Q?20aja4Byh8LU8yqYQf5imcPnVzuu61kuoVBRcveOAs3hNHDDSP204ZDsjco9?=
 =?us-ascii?Q?D6Tpk1YBgqNRYqX3/5HrZqS2/3U684F5KB8zNFubMPwayA9TY889MBKNGpFx?=
 =?us-ascii?Q?wEB6twRrPMUgFgwe3+dbaeQwXsnulASICcOxFk0OkOCJyEeDs3Pxyxg380+U?=
 =?us-ascii?Q?IMXRy8vdNPLSzmvS/xoUEwbdR3VgQCAMl/FBdktpxsHheuf6PE2BWRZ7Bmod?=
 =?us-ascii?Q?20LjlvDxc6OcLUc5G1GEjEfrgjOxqgN96CVrNbyIEq+SiU8ruoSZ5+CbjXmi?=
 =?us-ascii?Q?DWO08rSu8riSMnskAnH6foWWWZlSKFA/84db2PrqAcf3qcVOBfsXMqPrNf4f?=
 =?us-ascii?Q?Ok4Ux+GCFg9w4idtd4feEEvtmQBFNJE7BJculKSybwfnsWfoJJiOJyouPnZR?=
 =?us-ascii?Q?Md/vcwp1oXo5PkRApvOMdMESrJssM1luH2IaFMinAgyWeA0QtQ88m2ZndTeB?=
 =?us-ascii?Q?1uOXx9ytyvKXVvpcq249CxX7Sff0KiWC+nOuG0SDZHmAm36H2URKL7SvMO95?=
 =?us-ascii?Q?pHjDtkfyfQBky6dOzSYq9/6F4vlxw91t3OTLSyaxzRZRSQpwUiBn?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 9abebf74-0a1a-4c78-73b0-08df568f646e
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:29:57.7321
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tM3o/gkwhbWeTi9qfNIly9uqQLak5nkpr454Ym/HtbeqKeChxeaIRhmTEv+erkS5itv1g1QKKa2XMTblUQMXFw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB2146

Hi,

This series improves error handling in the pcie-rcar-gen4 driver, which
supports PCIe controllers in R-Car Gen4 SoCs and the PCIe4 controller
in R-Car Gen5 SoCs. It fixes unexpected link-down handling so the host
doesn't hang, and wires up missing Root Port interrupts (AER, PME,
bandwidth notifications) so port services actually work.

v7 is functionally unchanged from v6 but just the small context
adjustment for the latest pci/next, where Krishna's shutdown series:
https://lore.kernel.org/r/20261126-shutdown-v10-0-fed60d9687f2@oss.qualcomm.com/
recently landed. Just in case, I re-tested v7 on an R-Car S4 Spider with
GIC ITS and the "aer" interrupt in DT (configuration b in the v6
cover letter).

Applies cleanly to pci/next.

As to the merge plan, here's what I have in mind:
  - Patches 1-14 to go the pci tree, and
  - once patch 4 lands in pci/next, ask Geert to take patches 15-17.

Thank you for all the reviews.

Best regards,
Koichiro
---
Changes in v7:
  - Rebase onto pci/next. Context adjustments needed, but no functional
    changes.

Changes in v6:
  - Rebase onto controller/dwc-rcar-gen4 and adapt patch 10 to the
    DWC MSI renames. (Shawn, Geert)
  - Adjust patch 4 for the final shape of Marek's patch:
    https://lore.kernel.org/r/20261026224447.606715-1-marek.vasut+renesas@mailbox.org/
  - Correct the DTS merge dependency in this cover letter. (Geert)
  - Add Reviewed-by tags from Marek (patch 4) and Geert (patches 15-17).

Changes in v5:
  - Drop no_rp_msi patch; handle it in R-Car host setup instead. (Shawn)
  - Use scoped_guard() in the MSI setup error path. (Marek)
  - Collect R-b tags from Marek, Shawn and Rob.

Changes in v4:
  - Rebase onto next-20261014 with Marek's Gen5 AER binding fix.
    Only patch 4 needed changes.

Changes in v3:
  - Rebase onto next-20261002 with Marek's PM ops v5 applied first.
  - Keep parent IRQs registered across suspend/resume to fix the
    unbalanced enable Geert reported. Request them in probe with
    IRQF_NO_AUTOEN and enable/disable them in .init()/.deinit().
  - Use a freezable workqueue for recovery and reject suspend while
    reinitialization is pending. Re-arm Root Port events only after
    resume has set up the link.
  - Factor out the PORT_LINK_DEBUG1 check (patch 2) and reuse it in
    patch 3. (Marek)
  - Replace .reinit() with .configure, folding v2 patch 8 into patch 9.
    Drop the reset mutex and rely on PCI core serialization. (Marek)
  - Free the MSI domain after host .deinit(), so the driver can stop
    its parent IRQ first (patch 10). This closes the known gap in v2.
  - Reset the controller if recovery finds no Root Port, so a successful
    reset can restore interrupt delivery.
  - Drop the raw lock around virtual IRQ dispatch. Preserve MSI-form
    latches in irq_ack() while the IRQ is in progress or disabled,
    avoiding lost notifications without nesting port service locks.
  - Add patch 7's Fixes tag, clarify SoC generations, separate guard()
    from goto-based cleanup, and simplify IRQ return statements.
    (Marek, Sashiko)
  - Add the V4H and V4M DTS patches 17 and 18. (Marek)
  - Collect Reviewed-by (Marek, Krzysztof) and Tested-by (Marek) tags.
    Drop Marek's Reviewed-by from the reworked patches 12 and 14.

Changes in v2:
  - Rebased onto next-20260925, including Marek's R-Car X5H support.
  - Keep .link_up() and require both the APP link-up events and the
    PORT_DEBUG1 live link check. Clear the APP latches before enabling
    LTSSM and reuse the DWC core's polling on the RC side. (Marek)
  - Let the R-Car driver own intreq_pcim_sub in all configurations (new
    patch 10) and check the reset request from its own handler instead
    of hooking into the DWC chained handler. Replace the pre_msi_irq host
    op from v1 with an export of dw_handle_msi_irq() (patch 4). (Marek)
  - Keep the reset_control_status() check before asserting the power
    reset. (Marek)
  - Separate controller reinitialization from .init()/.deinit() and split
    out preparatory changes.
  - Use bool flags instead of a state bitmask. (Marek)
  - Keep Root Port AER notifications masked until .post_init, after
    enumeration. In v1, they could be enabled during port-service probing.
  - Keep APP interrupt sources masked if the Root Port reset callback
    fails, regardless of the reset trigger.
  - Hold a reference on the Root Port in the link-down recovery work.
  - Clear only the MSI-form Root Port latches through PCIEINTSTS0CLR;
    the INTx bits are reserved there.
  - Serialize dispatches to the virtual Root Port IRQ from its two
    parent interrupts.
  - Collected Marek's Reviewed-by on patches 1, 3 and 15.

v6: https://lore.kernel.org/r/20261127031145.2521228-1-den@valinux.co.jp/
v5: https://lore.kernel.org/r/20261020031049.969895-1-den@valinux.co.jp/
v4: https://lore.kernel.org/r/20261015033103.3076869-1-den@valinux.co.jp/
v3: https://lore.kernel.org/r/20261006084638.3821710-1-den@valinux.co.jp/
v2: https://lore.kernel.org/r/20260928165230.3397664-1-den@valinux.co.jp/
v1: https://lore.kernel.org/r/20260918032038.2216471-1-den@valinux.co.jp/


Koichiro Den (17):
  PCI: dwc: Add Renesas to the RAS DES VSEC list
  PCI: dwc: Factor out the PORT_LINK_DEBUG1 link-up check
  PCI: rcar-gen4: Check live link status in link_up()
  dt-bindings: PCI: rcar-gen4: Add optional "aer" interrupt for R-Car
    Gen4 SoCs
  PCI: dwc: Export dw_handle_msi_irq()
  PCI: rcar-gen4: Move deinitialization helpers before SoC
    initialization
  PCI: rcar-gen4: Assert resets when Gen5 SoC PHY initialization fails
  PCI: rcar-gen4: Separate hardware setup from resource acquisition
  PCI: rcar-gen4: Add Root Port reset support
  PCI: dwc: Free the MSI domain after the host .deinit() callback
  PCI: rcar-gen4: Take over the iMSI-RX interrupt
  PCI: rcar-gen4: Recover the Root Port on link down
  PCI: rcar-gen4: Route Root Port AER to a virtual Root Port IRQ
  PCI: rcar-gen4: Route Root Port PME and bandwidth notifications
  arm64: dts: renesas: r8a779f0: Describe the PCIe AER interrupts
  arm64: dts: renesas: r8a779g0: Describe the PCIe AER interrupts
  arm64: dts: renesas: r8a779h0: Describe the PCIe AER interrupt

 .../bindings/pci/rcar-gen4-pci-host.yaml      |  16 +-
 arch/arm64/boot/dts/renesas/r8a779f0.dtsi     |  10 +-
 arch/arm64/boot/dts/renesas/r8a779g0.dtsi     |  10 +-
 arch/arm64/boot/dts/renesas/r8a779h0.dtsi     |   5 +-
 .../pci/controller/dwc/pcie-designware-host.c |  29 +-
 drivers/pci/controller/dwc/pcie-designware.c  |  15 +-
 drivers/pci/controller/dwc/pcie-designware.h  |   1 +
 drivers/pci/controller/dwc/pcie-rcar-gen4.c   | 725 ++++++++++++++++--
 include/linux/pcie-dwc.h                      |   2 +
 9 files changed, 719 insertions(+), 94 deletions(-)


base-commit: 96609a399e2d77626bd3c995a6d2dd3287031910
-- 
2.54.0

