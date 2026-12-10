Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887808;
	b=4KJrKhkPc67J9K3qm0DzSwJro/OuzGiH8pgCvAj6RR4gxw8EaqxUV6u8JEeoLa76VuKh
	 cN16s/E0yYBLj9ylLvZZtLoRQ50kQss0CNU9hvyFok6ookGWpjDKWyJ9xrztyVd+jI5FR
	 R866/9jGfUBc/ZG4NwjR2rWxz61BvNxKTmPIMCpvV5GKyoicOBJ9RIyNUAy2RBE/cbd4H
	 y9XRdNcwvMGVCvW9alOxTmr0nqxFwOUCVvXjnvctgRWmGw92/gadReBhBjSVLnr91ngyO
	 dvnmVAR007MJT2JRpn0i/HvH+hIbOwD5jbG2ZVnI4yRRZcxSl6scj16xWtXpjPewGQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887808;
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
	bh=r/G5GdX9F72SfIRrgDlAQPnnzb7JSc8A9BkcEIct84w=;
	b=HDxrTi25T6jXhQzZf1p2aBjWwgVRsxMrOtBtET1yZLVi5ycwtHroz9EgI1OmUx1uerQh
	 neFzJBonmSDvi3UP5lyrVLI8iWh+Wt3nWiWRDfQPqFCpw6UHwjatgayhXUq9aGoX+se4O
	 XKHHbrUmb7/DG6X/oBSRREkJrBNfqZ6aRqewHKqlAxpcAlf0bpR8gf7crl9TvnQJV87VG
	 yf5pM2z3cbuc1BLL7htSWOIkpaGpqcgA9WbneikFG73ZWqM0u1R2my+t4tjRd7TP96XZ7
	 GOmAO17M+gdBzsXsW8kEPXLFxfJ8hK9d1rx/awxg56xPvvaBkAM7U3uqir/hXjX501A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b="VAht/2fu";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.135
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11021135.outbound.protection.outlook.com [40.107.74.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D9F606A695;
	Thu, 10 Dec 2026 07:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D9F606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=VAht/2fu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hKN3iw8bpqeIM5Yo4DMfuf1RjG4Dxiy8D+4bFJRISZCpQwHLO822SnLYrnYpew3rZnjtKq7HFN12IMyFGWUD6Lk398llOdyxzk6hLDjmihMoG0Lfj+HFgSHxUkLa5SLoXFEzFemtu4CXTw7WoPkCKOaR6zCh4jVGUJo2dowOskxQ02ylpc74szVStXcHR7up87OG9jsBHstamXy2ImcNO4pNZGT17OYdBUXz79qRCgYVYOJQ39YxMAw7OeOQz5a+8QsXuVBUPExuyWxWDXJ5KQOj4/ovXphyv/QneAnf8TzTP0q6rEJ+nHjcJa5EM3zPMh0YwhWrSnOgVMMHqmWr/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r/G5GdX9F72SfIRrgDlAQPnnzb7JSc8A9BkcEIct84w=;
 b=XEW/YzvaaOUHczjQjXlcdL7IYJYKoZ+k0reTl4BgP3Iq9OOzlhZHF5W4aAGYdsSk+DYQP6s/DKijTv397CrsJDg7fZtNFZMZ8x6gP0L8YGRjC/YlqEQ1st0Yk0suNgjcaabYwl73V93aUuC+FZ5qBj0edUvmgnzzfkFVXtrJWuV4ECKoNSgfefvoNFC21rjASUMpXuDmF/kY5gmZQlHS2Bqu2ElJsFi1Yk5DqzHdHMFrnSXmyLAcN0oqVYRjMfMNBgMVLjF7cqbLWzwiyVK8HiJFTxX9LjOQ1HUbCszAmS0+NJKn9NjRgevZc8nhWFerlqY9eXYt1mnB9FjeFtQT5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r/G5GdX9F72SfIRrgDlAQPnnzb7JSc8A9BkcEIct84w=;
 b=VAht/2fuupyCPv7czPFpRiFLdKtY+ecruZr7lllKiVe8c1mOEyddd+Yw5YJCdT77sRx7rAIohdZ0tIE9Mnq5Bjnh9sHqgiTEPg4UtdG/mSu3gQZA9vxIF3SHEeh+Enss9WhICA/DWVb6+C0Poa8Kor7x4HzInk3FS5X8nx6dWXw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TYCP286MB2146.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:158::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 07:30:05 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 07:30:05 +0000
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
Subject: [PATCH v7 07/17] PCI: rcar-gen4: Assert resets when Gen5 SoC PHY initialization fails
Date: Thu, 10 Dec 2026 16:29:41 +0900
Message-ID: <20261210072951.3662349-8-den@valinux.co.jp>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210072951.3662349-1-den@valinux.co.jp>
References: <20261210072951.3662349-1-den@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4PR01CA0067.jpnprd01.prod.outlook.com
 (2603:1096:405:370::11) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: a4e0a148-f760-4398-3b9d-08df568f6912
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|10070799003|1800799024|7416014|376014|23010399003|5023799004|6133799003|22082099003|18002099003|921020|10067099003|56012099006|261022105027099003|261026140227099003|261021123027099003|261028144727099003|261009223027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	9OooVwxxQfYFYXj19UWXn4YAn42dzM8sOOyJqwq8DoLbQwXOVHkipNU5NYNalUVDTuSgWHSQl5Zc5fuOWF0UBA4RWhbkjbRXMMxJPE6M037T49rGJKd2iKc3TPEA+NQNZv/LNkZHvRd06iMB7g5TEmo3NrzCsT2PfDSG3Baewh5HMveaRgdMX5M/uGD3xgCmw5a+LiCKryCMmH6GhvwOFs1jIjymt7xbzRkgkhE8X35IzfT5JAFZfT740qTNUelpF8AIO1MHaFTXGWWr4r0K+KJeoFvHrHWkyUa8/SIcuGXdo+Rrbj7LocqWo7MIlofiiUBp27tc+xBEwTvzNwcNRPPxCa17X6jqbRqSRULhON+vYrQQ9Jm2yDtOohwLebvkDNmS461cRZ4a9m7vaMridWD6A5r3gMGJHCjVfKxci96CSDn4FCdgLhXtvU6aLmz7bOZuJR22MMrr9DmFoYG5lmdmJ/Z+7Ktq4Pnua3h3AuBgHnlM7r7yrUX5/nATluidn2Hj6iwePx5cihjsmXmvShpaDbGKxbAhLNZPF3ox+OQ003/SChEWclTG0HcvdHrytXulTQQwp1y/qA8bPczbAxxMCT9vWej/zKfn2oHPUthif+jssWmQf5tMypEO8mBG1zWbdeiNG7YA/kRuAFMAzEc9+qQDFggaAaf/gdFpLGigs+FVsadMesUe9kpAF/XpfMo8YTs8bQe5GolhN3i55g==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(10070799003)(1800799024)(7416014)(376014)(23010399003)(5023799004)(6133799003)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261021123027099003)(261028144727099003)(261009223027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1mR5gxW93AqQFL1b0ZtIpLACHjrEOI8jhaiDCNBdaXXhUfBcS3+nkN8kKgPK?=
 =?us-ascii?Q?crVV/BIiZEyCwTQwp+we0hEc6KPqRTViFn5FIl7k87NxgW001c8gDl7XAdbq?=
 =?us-ascii?Q?DPrNtvef3W6wFJFTJNg+DNPgy9chNm8dX8NHAeafEUKgM6gUoo3/Bg7bi4NY?=
 =?us-ascii?Q?YOfwpiazA/fDsDmWExiZXS7EYTQT6Z7yASvptagq1dVjzySOz8Fu1h9CRy54?=
 =?us-ascii?Q?V1rG07jrzlfgyBJkT7wEfhuDEccMzd7+pH0DhtoE5KSktw2wotHgAk4Dk8/E?=
 =?us-ascii?Q?yiykWC8UJRzwmo0onghtT59jaHIQ2qgDiR7cXzwFhZND57t37WaKy5OYudht?=
 =?us-ascii?Q?lRgM1MOs32ZeelKfXyhHfnQreui80gi8KN8lWE6sL/bXctySTdRutv9eHhLh?=
 =?us-ascii?Q?i9yXAHEedcBu08f5KSKc9cQigOOr2J+FdBz+SFdzcmLlmAiDYAZCKe1f9G2d?=
 =?us-ascii?Q?GBl78nXlUfPxaP6+8d/VY43Ifq5OnXrCVu7i3S0LdRI7qO0bLPGuB5fxmbDP?=
 =?us-ascii?Q?R7Qo6mDYcw770ibAhSh48ArxEnQOVzOGY8jqiA85Hg7/NNpfPd3zy053E2Gi?=
 =?us-ascii?Q?nCzmB3spLQfXoL/J2cRbokp1aSoHc7KyABqDVGOZtJ+rq2yx5EagPwogOOZL?=
 =?us-ascii?Q?ZwKkpqZFoGwsC4z5iY2NF0hAMxDA/4QJQgwDP2HymYGq3EML/nVS5cQwCRUF?=
 =?us-ascii?Q?mQevu0YhzlIM7O4dtOnaG+oZTvXYWlJu2G30kFx5zaJDv0gUS0TmonNHD9Qw?=
 =?us-ascii?Q?SFJrKgXj+1rUpXMqxwBCs/b6pG84M4FMo5QfbD+KKGDw+Ldlh3MiugHfoiww?=
 =?us-ascii?Q?X52jGFCbHazPzJvm17d/OXdSpm94beyHxOoI7O8qsUz2rxLzYKCfFPknMjkA?=
 =?us-ascii?Q?nfVMbBKUxx20N4VCjX56BnCD/QJaGeTYMVRhS0yfgcgOXEKyOkBFUqdG31j2?=
 =?us-ascii?Q?Rj486UTWlTf6pcIBnVsHMS7uO/3nbs/M0hbXSGUo3eC9i5cuuFW1vjvGmLBY?=
 =?us-ascii?Q?mgsw2tjg3kLTp2G1LFY1wCw/C/Cwz4sM11aHYqiKnIWPRS/FoLqPSFV168At?=
 =?us-ascii?Q?sbN0+/t5nPwDAUBi05BXjJYYXGUChkXN/DfOW+k6Y6+XKbPtUAb3iWZyXRa6?=
 =?us-ascii?Q?jfvyDtZE/4eWnV/qBO4kqQOw2VsBgCg8y749eaNigtCNLADUgOJRdqyFzCMH?=
 =?us-ascii?Q?dxfrciXjC2Uh0DxWLvhYvI0n6ojrZOSLzuxkIKYwuT8ZFDf4wpzsn36R3ghx?=
 =?us-ascii?Q?7jGXDXVv7wQAr/ZCalDjcmJ8eUXrCdKU8qTmyuYfWhvWJlw02ew27GtQa66w?=
 =?us-ascii?Q?CaYC7bV8/kiiYXKjkfZvpS6IMLRnxeSSB5isMfqi+Hs8Imjl3xY9TYjO7ckx?=
 =?us-ascii?Q?y/d3sgt2DRCUT2yOl6LHpNY+/KPsZUnOjqKnDvqimfHMAsrMr1oT8cnRK7Px?=
 =?us-ascii?Q?KnALP+Clac0tk8KX7cm9VhUsTlhKyaRgTIPLIJki3QmukMlIPiDniwxL2sWy?=
 =?us-ascii?Q?vnxFs3KP2p8bxfRRvmc9xzO+C5SONQ/qOo4gDzsndauO8xMSF1gUqNUqLJ5y?=
 =?us-ascii?Q?XzMTMEqFuMHh9Z57mzPZNVmNcYzkMi17z0BNYeWB/k/gAjDdIOye4sM9j3Zi?=
 =?us-ascii?Q?FfC/tdJVEOGdRGhRbpyBeZ+BqBbNGVBAmtd8VliUEeM+Ez0rKnIeDysEDnEU?=
 =?us-ascii?Q?dYkriYcvmk99eYt7IWGjBP47c1JLM8Qj9UQjaONzibdkXRQmXFfLF/LrNQYA?=
 =?us-ascii?Q?JdcoS7cbBK28hPxhB7brN29Vi9m+tHvZzphgB4OLa/WpmWOxlIxO?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: a4e0a148-f760-4398-3b9d-08df568f6912
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:30:05.4142
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wtpoP8kL2sNUVVIVCOl8FBa2VXLrkgUfqTz5QO07vo76/CR/X4J/YlXw3hnuKfHQHyRMHohyPlQq9WKYaQBryQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB2146

common_init() enables the clocks and deasserts the power and
Application/Local resets before phy_init(). If phy_init() fails, the
error path only disables the clocks, leaving those resets deasserted.

Assert both resets before disabling the clocks to unwind the completed
common initialization.

Fixes: 3283c4db6009 ("PCI: rcar-gen4: Add support for R-Car X5H PCIe4")
Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Signed-off-by: Koichiro Den <den@valinux.co.jp>
---
Changes in v7:
  - None.

 drivers/pci/controller/dwc/pcie-rcar-gen4.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pcie-rcar-gen4.c b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
index 1e3cc9ef08fb..8f3f2b5b47ff 100644
--- a/drivers/pci/controller/dwc/pcie-rcar-gen4.c
+++ b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
@@ -379,7 +379,7 @@ static int rcar_gen5_pcie_init(struct rcar_gen4_pcie *rcar)
 	return 0;
 
 err_unprepare:
-	clk_bulk_disable_unprepare(DW_PCIE_NUM_CORE_CLKS, dw->core_clks);
+	rcar_gen4_pcie_common_deinit(rcar);
 
 	return ret;
 }
-- 
2.54.0

