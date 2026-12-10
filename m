Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887805;
	b=y5hi0CA1+R6slhMcoaOBhbM66uQaUz7+xKcfKKlHRyELyEgbJiSUNMpMw3qx9I6tcXIO
	 17V8gaJEQpx5KFsT+bnBN+kJuw5T0+byp3gbB8vuOqLLtw9uf81iEBYspKJDDrVNf7Acq
	 Q7ek4jfLTRllctkZUZ3J1Uxwa2X/o9466PvvxEEZ94r6FrlgQFRBvokU4QDJE+676wIe1
	 GOfqQHHNaDjDDqexqv3PIcRzzf/wUNP9NEq8I2J/9m39boKxT1kQnkwCdl830cOr3tJDx
	 hdC+XYCy4B4BqqCaP3JhLzaukiFso6O7TPBxIQY6vcvlvKkrTvSy0YPdQ8VVFMaebTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887805;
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
	bh=XN6M6C+StdludO6q3HsAr0pz5ww6Hm7BV9J0QoRiY5w=;
	b=ugBSt/xMs5Jm4CE3L5utu6GJUWdwA/CN8oF00iiWJqFUriUQwilAB3EsowDN4ccx/Odz
	 HVA0iZXsdIDukQFIHASkhq9vKpQiq9vylgJxHj9nJi+bnX5UcN4rglvJwmpVYGWJkYfhu
	 sHbdmSJLc5AOkm0ilcUPiL1GaiMbFci2RFrRhRndw1NZnIUQ+enUXhsmGcu4ji0ZM4eHn
	 rPABdOO7VWpKTLjwa19RjgNJXBNsnn/+vi15FiCvFD+qAguHb5Q2fOBj2rtpgPtkZdA4l
	 4zApNzCinXxr+8ify+IDfel8kd7TvBl29KmSM0PFJp9R0RtC9yiEkHRSlRZwhb0j1BQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=PzqJpeAR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.135
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11021135.outbound.protection.outlook.com [40.107.74.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 057BC606A331;
	Thu, 10 Dec 2026 07:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 057BC606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=PzqJpeAR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QhNA6BfSn7rQmBKFFPacVwnllOJa/2VZ14Fmd8T7nN3MpeDPbbsYHwCmOTfX9qCWEnnjunvR63Ej/BggGhpeKShS5tTwCaH3GoKzMYuDi9JlaGORsWTkPW396L7bxTrtg9er0o5ZYI+4hTXwm0XCZbSUIJT7DFPrmMD3kyUEPAhA3HF1Q+4FU3eP32PyLmbJ8bsVfDird30Q8r3dZ6nwPxUsLXA67ERrgIYbvHCS04j0xFP5mGeYCYniWyHKg/g7dd0jMXIGX+SmIgsrrBXhCpoRFT+YZ3ejqRsS/zjxMTkuxSuDLqulheiSC/WUYfTWl6clTHjHX6PyCiAdB7Cw5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XN6M6C+StdludO6q3HsAr0pz5ww6Hm7BV9J0QoRiY5w=;
 b=F4gfXLDs+y3phKGudzY53GvIFqhUqBGV2Rk2kMj5pm6/qMahaMztriN536cU0/AUzNIPU9upyuSCn3jLkSSOB2QNC6QGvpgzrinGNLiZizmGL9L37qZuJ6+q+hnG447Vm/blH9HnysNEL09tD640pLK7ZAQYY7UDarm9/x8WWPYxdmCVNgP4OsbLae0ot+6Rw7Bn3IKKJ5k/SSiyuW102OWmXftyVrERpz7dW7oYsZ7cFDEJLUPw9sYtIqP6TFXz7qHwJZ7pNPqOKgtIad+EvebS8ZZU5IULtzmqAw88vhsmJyV/sBQoXcbcra+6f1xNMPznnk1Uk0/lxWVAhdHjIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XN6M6C+StdludO6q3HsAr0pz5ww6Hm7BV9J0QoRiY5w=;
 b=PzqJpeARcpKrUwksAOjfIKIJpgvBMvIM5gFcx51zT2tQ6ZE1bEuXWPUrHWgh6YZsLv5y+Bmgk7HSBJSUkCzXlEMp/0HENdTUoqVS/njeNytL8oe4xsb9D8MHE6HcTTxjlxnIRaoDRTi/0rlDDIq1qrOK3ZPM9cCGatdKtQmkV68=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TYCP286MB2146.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:158::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 07:30:01 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 07:30:01 +0000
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
Subject: [PATCH v7 03/17] PCI: rcar-gen4: Check live link status in link_up()
Date: Thu, 10 Dec 2026 16:29:37 +0900
Message-ID: <20261210072951.3662349-4-den@valinux.co.jp>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210072951.3662349-1-den@valinux.co.jp>
References: <20261210072951.3662349-1-den@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0116.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:29c::8) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: f33846b7-038a-40a5-beaf-08df568f6688
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|10070799003|1800799024|7416014|376014|23010399003|22082099003|18002099003|921020|10067099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261021123027099003|261028144727099003|261009223027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	fDhN2Tm6gpzCXI83cGhvPgBrpuAnV8lpKZAjdnZPlZFy02bwhm9D8r3pfUjSucKcQV8SMYXWuGWN9qblROdrP1f8HS0QM+ubR80RRKBSlNs7p9f3woqSidCtRRWrd89VoSHQB/NOdpU7zdnil1LoHn2tHG8gLaXdWyWyqb6xJKio1hcfQng204Q+bWexJpOorhQPRk13M0MmRVwSaQ7IeM2V8vNSTJSnjNmb+x9cJfbnfqaOe99fAV58sFE79HrziZ6ZdtejLkoaeN2vnuMvEOOCnEIqjaHaaEsy3QodBUKHD53jE9sRhrWR9FmHx65FvSwoen6GC9DP9wwkQyRHE1qFGQH5Tc5YZqaAqVqv3gyKJIo51xStKDFZcnblmri2cLh7GlIurtGv23hDXR04rlQOnvOKAJSdBK5zLFiCVsZHELwJ2OZEYGG0bi8zg9k6aMHpF1ZqvlfJWBpslCrAgcq6pc4sgCQ/9V/P2/7WYuvc/prZUU1GHrgloL8PUPj6aHsKew3aSpAzkVKXq2buiwNm3ZI/CmZLYgGUZJnSd2PqZNwzIdc2RLa0fdGy23mH9KwaXuCA0az5U1NuskpQlNRjxGeT7zbQqeNsJt1gXCJjDSzbW/T3gqmHJm3NIQxHPvsqkCOuVVgFLfFgmfHPTNLmEOt9cv1miOqRcMNGCLawrczG368ggOhUkjb1zn5g6lofIGwKCbxXM6W6av4sqw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(10070799003)(1800799024)(7416014)(376014)(23010399003)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261021123027099003)(261028144727099003)(261009223027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?AoDDreuHXNoW3SiwBr+kRLPyiWhlgF+6ZACjz5jM7fyaNX12YCDkZZVn9JWe?=
 =?us-ascii?Q?b879MAMKTJ/6dw+lWH8mokVvWi33eEDR6MVtkPHUq4Ll8YmYwbU8OljP7hzo?=
 =?us-ascii?Q?XhZRQ2L8Xb6xwddEFyJtmGWYeUqaISJv8FYYhZUoqD2j/IhRY1fis0kgMTfJ?=
 =?us-ascii?Q?uAjDbnGZkZ3KmcK4PE4EAtKRuNsLIxq6eJXcSC3xM7tFG96/LL9cfzj9OfWZ?=
 =?us-ascii?Q?9HsvJFKeA80MHMcJuk8M6e2HdQCHCD2IFU1Dhmp+TlcctrEDS2WX+rq3LvWZ?=
 =?us-ascii?Q?g+gxna7DeS74lpJh4tTzwJ2/JuypYJU/9LQeW38GWZFH8EqyvGv6GcV3W/cZ?=
 =?us-ascii?Q?GUjFvm3qnyVWcu4qr81F7LHKstMhcxfiMEgay/pCCKbbsjvjlNOUmwbJCX10?=
 =?us-ascii?Q?vLbAjQx0RgGcIT5R0SAbg1Yk3x5doWVMKneEhfJOLF22uGXMu9/uXsA6MbqU?=
 =?us-ascii?Q?Y4W1N2NxRDQ9R/Oveyiuo+Pvof+qwXTv6Ntogpx6uHN/vuLBnDaVhT85U5NK?=
 =?us-ascii?Q?gp3/bikHYEdlyABGNJbdrpOxhbA0SETrhEDBSXwlze++aSD/TDSLU3JWKN/f?=
 =?us-ascii?Q?wpatf2R8TqUh92PHZ6cU+QoJhZd/Jh5mPMnrd66pmYAnQnK9A68HI2WlLiPG?=
 =?us-ascii?Q?EyAMR6Kl6+2sea7yx+KAT7v9nF1pdpbbLbQ0kUmRACPF6d5Ms4qk/rCakpm3?=
 =?us-ascii?Q?MnBloga5Sb/lruHEGnHgm6Ka4C8Ar1R/pWel29P3++IQzgEO5Wxv4ImBG22v?=
 =?us-ascii?Q?66Tr1KcGJvz7PgrMZHPC94MUtnjzr3rmyW7a+ESJ7aZ7AOVwPxGAxaqdTN5f?=
 =?us-ascii?Q?zbgQ5dnTjMLiTuXNu8pyigUhdZEWXSZaL2yCTTlClJa+VQwPl+ejYTOTVyGK?=
 =?us-ascii?Q?AFJlAVvBReV24rkXek2q0/KUIPbtbTaf82CJdD5n2xgb8xtoHXI4R1g8DBJl?=
 =?us-ascii?Q?WWsnKgYGZh8AT70soUaKhCk9ibyll6ZsYQsRU0YirWr5Bf5r7Vy0+I/f01ui?=
 =?us-ascii?Q?y5fnV+opS/yVAPhZJyxY/SS5cf/WF/dQxNn20lao5271Vyz1z4e3yH9t7JD6?=
 =?us-ascii?Q?W6WsBdfyebEzG7ZJ+WlPahf2A6BqisASaKEgTwCkQQQg7sYLpUm4nDjFRuvE?=
 =?us-ascii?Q?wCyCc214IYNQtbShoK3Iw7+u/AFbo2rL3/TLfXTQ2UukQNrLe4SsE6wUW1+9?=
 =?us-ascii?Q?WDreexdgOAIbkjScMmU3KxIfXo/NtrLlcXsffJDSj/fEOGn33cFd2l/bAybP?=
 =?us-ascii?Q?HRiTXYL4z0yHqhVcAym1L8RQlrfRPpFQdnRhgZvlj2ej+it7LByY93oSgepV?=
 =?us-ascii?Q?0BK6/r4y7TV7LJt6gxFcpUc0peo25dDdADk1pYmKrCfbG2AOkxN72TnzoXeB?=
 =?us-ascii?Q?O6E86ZwD25qbR+GmRt3bIqnhPSiQAwVDWfguKGsSbgC7yAnTiT2qa9VOrr9Z?=
 =?us-ascii?Q?713Bx1E35Ic/ZpH5zxGOC+a3SbNjdr7UXvKshstK0bsGQl7GeKKCI4WzNiOX?=
 =?us-ascii?Q?FbuPSFPJ27jG34P4TDfB3e6pvkjP0+bBrH27DpmFInjfULBsRwFZEyWbpllI?=
 =?us-ascii?Q?0grbJ/PWn7A3s+b7qgwUlFD6p7oEFOAspK72CeVTJedGeDM5DvOFU5hXol/L?=
 =?us-ascii?Q?F0JHCjGuVUmgcqiZm2OuqzCW2SBABU0YqK75fXxd4JRq9e+9SMUh91dILqv6?=
 =?us-ascii?Q?o1znYhvdJXois5rC1ngrqMiKCTypZRsN+bP4rFImSGmTCBV/gmYL5vrBV19w?=
 =?us-ascii?Q?yUaPj2NrkG95/jnik6Z9VxSSiw15XuwlkdlpL4nAnMlbmoeDicbs?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: f33846b7-038a-40a5-beaf-08df568f6688
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:30:01.2105
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2LQKoJwFxpu9QKUwtEYxAoklrefGWUAKXfR6+XwA86KuBrYcsUlsnLIEUdv05cbe0HBbHpME57xs+LRC4hDk8A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB2146

rcar_gen4_pcie_link_up() checks link state using SMLH_LINK_UP and
RDLH_LINK_UP in PCIEINTSTS0. However, these bits do not reflect the live
link state. On an R-Car S4, after taking down the endpoint, a link-down
interrupt saw PCIEINTSTS0 = 0x20a000c5 with both bits still set. Even
after resetting the controller with the LTSSM back in Polling, they read
0xa000c5, still set.

As a result, dw_pcie_link_up() keeps reporting the link as up after it
has gone down. That defeats the check in dw_pcie_other_conf_map_bus(),
which is supposed to stop config accesses to downstream devices while
the link is down, so such accesses go out on the dead link and stall the
host. It also makes the callback useless for the link-down recovery
added later, which has to wait for the link to actually come back after
resetting the controller.

Keep the APP link-up event check from Figure 104.5 of the R-Car S4
reference manual, but also require PORT_LINK_DEBUG1 to report the link
up and not in training, through dw_pcie_link_up_debug_check(). The
callback then rejects a downed link even if the APP link-up events
remain latched.

Clear the APP latches before enabling LTSSM to discard events from a
previous start, and only read them in .link_up(). RC startup uses
dw_pcie_wait_for_link() to poll the combined condition.

Fixes: 0d0c551011df ("PCI: rcar-gen4: Add R-Car Gen4 PCIe controller support for host mode")
Suggested-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Tested-by: Marek Vasut <marek.vasut+renesas@mailbox.org> # R-Car V4H
Signed-off-by: Koichiro Den <den@valinux.co.jp>
---
Changes in v7:
  - None.

 drivers/pci/controller/dwc/pcie-rcar-gen4.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pcie-rcar-gen4.c b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
index e3807da316c8..1d37b79fed27 100644
--- a/drivers/pci/controller/dwc/pcie-rcar-gen4.c
+++ b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
@@ -53,6 +53,9 @@
 #define PCIEDMAINTSTSEN		0x0314
 #define PCIEDMAINTSTSEN_INIT	GENMASK(15, 0)
 
+/* PCIe Interrupt Status 0 Clear */
+#define PCIEINTSTS0CLR		0x0340
+
 /* Port Logic Registers 89 */
 #define PRTLGC89		0x0b70
 
@@ -120,8 +123,11 @@ static bool rcar_gen4_pcie_link_up(struct dw_pcie *dw)
 
 	val = readl(rcar->base + PCIEINTSTS0);
 	mask = RDLH_LINK_UP | SMLH_LINK_UP;
+	if ((val & mask) != mask)
+		return false;
 
-	return (val & mask) == mask;
+	/* The APP link-up events remain latched after the link goes down. */
+	return dw_pcie_link_up_debug_check(dw);
 }
 
 /*
@@ -208,6 +214,9 @@ static int rcar_gen4_pcie_start_link(struct dw_pcie *dw)
 	struct rcar_gen4_pcie *rcar = to_rcar_gen4_pcie(dw);
 	int ret;
 
+	/* Clear link-up events from the previous start. */
+	writel(RDLH_LINK_UP | SMLH_LINK_UP, rcar->base + PCIEINTSTS0CLR);
+
 	if (rcar->drvdata->ltssm_control) {
 		ret = rcar->drvdata->ltssm_control(rcar, true);
 		if (ret)
-- 
2.54.0

