Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887808;
	b=IUvqBK8bKEUJX1oDj4HHO+5JulJSISYTL6GEpDzcw8GQNy2mOabBA3i9RIwmyarbhwNy
	 ZcdCT01cpme1XDR9NiklTRpJmPmNdm4HqZkzoTtebmhQasM3pVGY2A1pCiewRvSJ9YcvF
	 DlMiSpFp/4j2xLOnPdd04OrFJ25iEoU3pg9yqxhlJcr4K0Mzj8uNfUqANFpQNsJaL5TNQ
	 tgL4sw4Ef4iVRPM99d++isoB9UV2SjvjmbByxrTByNBq9Da6oP6dVKlUlka8vKFexG1U+
	 0mfEptZlEGWM9Thu/iw9DFtw5aX2q1BzmYbF37hybKfB+ggUjPqt6G7szLg8WDIhKRw==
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
	bh=5zqQK8gNdFY0C7TAO5siwQWOd3ZahVcNSmPXbflcbnQ=;
	b=B8eEHQeV4YDm8n75pH/EOyXBTBQRttLvfFaaY1kl4BvpWi+TX5b8jQZNVWm05quqAQWX
	 086A/1kk0R5En1PD0seFFrbjj9aLRqqYTkyLQXR1N6v5zAiBT5rBrihzZSalx9kYrWe0o
	 gZzp69kvn7o2UVM2E86bvwycTzKg33xqBDZWA8hubB7VL3o18bbmPLsXcPXI/H/BChm2m
	 LRrYBzMLFzntjxTu+j+mu1ii9ESA8/7fbqejij+5HNqJsRPG4uhPKtwU3LOOwCNE8XEyO
	 bcDB0NFC/sSQrggqsVQe0EZmAD5mJAoYvCPEreOrR2/gFFGHIg00cMeq05cgYYscNjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=PTO0Sacv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.135
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11021135.outbound.protection.outlook.com [40.107.74.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A9BF60A2603;
	Thu, 10 Dec 2026 07:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A9BF60A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=PTO0Sacv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E1QmvJldklf6cjLsQO70BQCbWfIP0W6tz4h0eDk0YEi8KSiMEQ3ClwCDdGqglnrxcnzws8bDvS5L9XevF9Pa5a60uJ/iBk97Pr3W0/J0Aj9mGYjAeT58vEXHcpDzZxEVajtPgrUWlmtsnrKe8c6HSoAx4rmfvwM+U9XEfXI3Mwtigf15pv/O6AWI+7MEFJmQKbL0w6xQDh4PLNRY8s18WJwaOjMGFAUWL4RFGTPeDtugzOd6hK+On8S9n/g/fqPXzc5fqp5yXBcBgMGh6Xrxgkw40ktxS9sB618jooQ9jOPAmE3iEWhPP3k3NE/XRcj6vHjhzxnK9AAdsah1lrqHCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5zqQK8gNdFY0C7TAO5siwQWOd3ZahVcNSmPXbflcbnQ=;
 b=kJHW8lKJa0gVOxnnsk6XeZhmU+XMqQUJjgIf3LWNMEYvoSwnn6HHvRcfjNFs/wocw8af4L6KeGbISFM69ie+8apKCSS4IpubECH/WsKqC+2zc/YxUAoyMZgtJb0vca+OWN/w5/xwnJU3Zppfl8Gy8WPey+ueOWOwUBqL/zRxyYyHI9NuMq0v4RYNJeJ8aI7bMoO9xDudPXfMKS+FYHqr+wCnBVPW4tIwDnXn+r+3bzqtgQuyQGBioBebqHFm9KGXD9/ISgRK2kFnaNia62Ox+DuqCV+TAntEzuIPenzjIK+QDtXet3+otM47nGB0aaT25+j3LdNvzIueaTwxVJ1p/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5zqQK8gNdFY0C7TAO5siwQWOd3ZahVcNSmPXbflcbnQ=;
 b=PTO0Sacvzm2ncXh83SC4msdxTYNHMZ3irevTMgDQf5FTjvKbZ7MW6xXV5IMOkE10qX/b0xkyH06+HCQx1fHnLo1WzNKHiB1S2zopzD6XR7ujacU40jeCMj7XXVV+sUeKL3jBXUdOlWQUiptadIgjsfWbLaVpRzyjKme1Do2VW/I=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TYCP286MB2146.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:158::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 07:30:06 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 07:30:06 +0000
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
Subject: [PATCH v7 08/17] PCI: rcar-gen4: Separate hardware setup from resource acquisition
Date: Thu, 10 Dec 2026 16:29:42 +0900
Message-ID: <20261210072951.3662349-9-den@valinux.co.jp>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210072951.3662349-1-den@valinux.co.jp>
References: <20261210072951.3662349-1-den@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0298.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c8::12) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: f238de69-3193-4140-65c6-08df568f69a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|10070799003|1800799024|7416014|376014|23010399003|6133799003|22082099003|18002099003|921020|261022075727099003|10067099003|56012099006|261022105027099003|261026140227099003|261021123027099003|261028144727099003|261009223027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	Qf+84QHe1VwOEcIiZ3LiHNKVu5P7vG0LTPNDsJhs+mfjAR9Ws5JcBYWIoUD+aq+QW2HrelRf4J9iHbzp8xr3DrblpkdD6+zhvDDT/+yXKFzST+GAm1OVW5ko+5UZ9FicJyta8QqIFWoDhPPb6Yv/Pl/9VZbYZdvviinkwBlC3Gtl3x/V4bqar8qDBVoGSi/oKpKiLmfllt7QUfd9CxNgCSpWYNDkYP+m/nnfYiVvHl20r0w9iKlvkAOQATGX2wLuRrVTgjCXajyy39Bu9wdOJQqhTiqwjGaCftf4lF04EGKUisM0hj1Zjc0x70wwgcA29kOGwtdaV/z4EhjnrDSVEtc+Vn0J6rlqJ6dXkHLI74TOR4j9+KOBzPQEVIUtzPeP9gMAXTsmcl0twMYSYcfy/+T78v88rNm5tItUmHPXeHlBz+4l1+0KDFRpS/Mwnkb9t07tK2I7WmZBhh/PjiMnLJQeSFM04IibwBc0O/lN3Q2MHkrC5ljDuYLuqs+TfFNcEG9cqKrh01A5tn5K6DwonMg5KzZdSH80CJzkQQeSUI6ZuVI3I1KANddnImvjcmIt+2HSIzcM+hbhwFhUCXdUvQwYnSODDd8anqocZqNXG9xJKH5O75yd+5KgfxPcdYACEb5RvfHjR6iYTOdKgQBuVH1CrYpTNC4UII8W6SKm8XrjGcQGmyaPvpNxK2YWqvPs+SFriS8F62OopCzY3bDO8w==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(10070799003)(1800799024)(7416014)(376014)(23010399003)(6133799003)(22082099003)(18002099003)(921020)(261022075727099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261021123027099003)(261028144727099003)(261009223027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/CY3DsGvvTWVw8RWYRtKgPi0V8LRZZZoZNVm8/luxEU4GlvSeQxAKkkGCiUE?=
 =?us-ascii?Q?KF0/xonX5G66hBgpSqpPrURFAvLiBoIyc2DHYzFQpmGr6acRq7EQ7/QkgoTu?=
 =?us-ascii?Q?uo4In0a2DZDqJwOL2ATNwoH8wSmMaYtUveRaLnhEK8Fyt8Nn+1XDthYNH069?=
 =?us-ascii?Q?tnX4cTHvRlWaJ2YeqW9woUXnEvwUp+ZG6GKf38aZDh8+nHlv1BbZ+hFgEB8W?=
 =?us-ascii?Q?X7Wn4wlaqnQ+9/wamvsQXse3VkCM6nsA0xxo3DA2//Z2EBc0qicJUTc544rP?=
 =?us-ascii?Q?mY9QduCV0tTWMnkYuswX+4CDOO1ejrnO5+ryoJs9Qt5C9FjiWlLWdC9VXxGQ?=
 =?us-ascii?Q?JeWSfqhffTDoabFMUTbO+lpt4+UZajHsHEpy+VNo5S69xRe5MPlLl8Pf0H5c?=
 =?us-ascii?Q?J6psn0uFMxy8Ih5FAGWT/EUR3NOsy9wD2tfVndlUJ6IjHlWNZ8+15dGezEK0?=
 =?us-ascii?Q?pVav44YP+YbrrFGeIv4kF3rm0AS9++w3imddwAyBndJeic7H6VaDSCJz9TZh?=
 =?us-ascii?Q?yQaCco2X4TtmY1xAHSHvCYKSuu2duckkR7yNeULIwqO7U4Ihy2j56nMBUFqF?=
 =?us-ascii?Q?9JRXxHRh0TbaqMp0RYZVzDMTyl6IZtvJ8/3i56L+kYNURIaAawfapb29+KCA?=
 =?us-ascii?Q?xCFQ9uhYl/ANWZCH+cVpR7vqMxZOikb5VJ8O1LoRk/3GeQy9lg/yxqe31sHy?=
 =?us-ascii?Q?qLucY7pblyh+8SqPuIcrn4ijrUXFaRVUxrh7kVFX852QkFne3Y4VqRUMJgs5?=
 =?us-ascii?Q?ZsNHQGrUUq6Q7L2SFIx74rdPvpC63XaCvw4KKlWlNN+HbvFkS8u2B8U0I5gw?=
 =?us-ascii?Q?y5UShV5CCGKnuO+aAytLoyrgNMziF0VqUsSx7WVL+1JqF5yNXYUcI+COaoNV?=
 =?us-ascii?Q?iah9ucJAwBw6tI9ysKsF6Y1gQUNEKg7dvA3KMjUyJYaPwKcQ4iGO2iOJ6nll?=
 =?us-ascii?Q?yQeFf8ZAg4kfMue3H0mbVWY1HTxCEcga9Y3P2lmw5NuZHZVOgxUhnfv4ZfBX?=
 =?us-ascii?Q?93qvoaRtWoyExWTLo+pxAOlJzzK3c2JftVfgC661YxqV52AjEcooKTDCg++/?=
 =?us-ascii?Q?2w62v6G7rLj0LEtWf8uOUeybnYT6oyBBd7XT2rGmZ3unRDCXL+wgZNPoGEVS?=
 =?us-ascii?Q?TNAaZTlvUu3G9wtsnxir2XI0jvzit/XGREkcM6XDRdte7P6OoX0k2LQKKAuL?=
 =?us-ascii?Q?DPgI59m40h540+3IOcHnA3E4xnanaWD+9Un8fIj4i57F6Dn8mty/lEhBH+3j?=
 =?us-ascii?Q?+2xxzB/ml//2U6lzWdkNvmqWcyokyja1YxG5nWMpEWBlfh7l+ozqht8OR1k1?=
 =?us-ascii?Q?yOrTG3HSGhEG4Gnf5oXMAnwzmawfuTu+3tU/qmETc9aAftBS4vam6zoqYe8u?=
 =?us-ascii?Q?modYm6gt4oS5nTHGiRErYEhI2vn9TqjVl05669+OBD66yEEu9Pcdj6vGQC4Y?=
 =?us-ascii?Q?kDcFWgo4jIDP0KwGSpp871gX7+Fh1+t6Uanff5vKY2mB9aTfRwaldfb5Dxko?=
 =?us-ascii?Q?Zs13xwOBLuhvKJFfCDMYfTJediDJcMe76uimFjrt6rgPtPdZoZZVQ1QfU9pt?=
 =?us-ascii?Q?+KrerCx3A9LdD4PZZdAwldQNeehePRCyGy61ueN1eQ9FCzRLqUqhYZ7UO6E/?=
 =?us-ascii?Q?hXfP4gtFcEP9s3QpqG6gq/EjcKYKxc1FrfhnYUPs/l/TlE3af/KIP9wwmcXe?=
 =?us-ascii?Q?pI5gsXWy9gnMDphC3B4Cl+zATfYCB2EBjSMjFVbDNPMhDuXtvnJ8cBx2aUFj?=
 =?us-ascii?Q?IGyEeMEtxZuUmWZd1Dk8tJrOBwrd1zu3GtAzmySBm4l/wzAl9huR?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: f238de69-3193-4140-65c6-08df568f69a5
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:30:06.4062
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9hkSPFS8ujKVTInma4WHjjzWnjfJQIpdy3PwEQKUYLCVO084c3aXQzAFBp2sUSDAdijy48rfdO4oHEO7Hnio+A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB2146

Factor out the hardware setup needed by Root Port recovery into helpers.
Recovery needs to reset and restore the controller while keeping its
clocks enabled and the R-Car Gen5 SoC PHY initialized.

- From rcar_gen4_pcie_common_init(), extract the power reset and mode
  setup. Leave clock enabling and Application/Local reset control in
  common_init(), so recovery can keep the APP registers accessible.

- From rcar_gen4_v4h_v4m_pcie_init() and rcar_gen5_pcie_init(), extract
  the SoC-specific register setup. This allows recovery to restore those
  settings without taking another clock or PHY initialization reference.

- From rcar_gen4_pcie_host_init(), extract the Root Port register setup
  and PERST# release. Both paths need this host-specific sequence after
  the per-SoC initialization or reset.

No functional changes.

Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Signed-off-by: Koichiro Den <den@valinux.co.jp>
---
Changes in v7:
  - None.

 drivers/pci/controller/dwc/pcie-rcar-gen4.c | 125 ++++++++++++--------
 1 file changed, 77 insertions(+), 48 deletions(-)

diff --git a/drivers/pci/controller/dwc/pcie-rcar-gen4.c b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
index 8f3f2b5b47ff..e910c623549e 100644
--- a/drivers/pci/controller/dwc/pcie-rcar-gen4.c
+++ b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
@@ -234,20 +234,13 @@ static void rcar_gen4_pcie_stop_link(struct dw_pcie *dw)
 		rcar->drvdata->ltssm_control(rcar, false);
 }
 
-static int rcar_gen4_pcie_common_init(struct rcar_gen4_pcie *rcar)
+/* Clocks must be enabled and the Application/Local reset deasserted. */
+static int rcar_gen4_pcie_reset(struct rcar_gen4_pcie *rcar)
 {
 	struct dw_pcie *dw = &rcar->dw;
 	u32 val;
 	int ret;
 
-	ret = clk_bulk_prepare_enable(DW_PCIE_NUM_CORE_CLKS, dw->core_clks);
-	if (ret) {
-		dev_err(dw->dev, "Enabling core clocks failed\n");
-		return ret;
-	}
-
-	reset_control_deassert(dw->core_rsts[DW_PCIE_CORE_RST].rstc);
-
 	if (!reset_control_status(dw->core_rsts[DW_PCIE_PWR_RST].rstc)) {
 		reset_control_assert(dw->core_rsts[DW_PCIE_PWR_RST].rstc);
 		/*
@@ -266,8 +259,7 @@ static int rcar_gen4_pcie_common_init(struct rcar_gen4_pcie *rcar)
 	} else if (rcar->drvdata->mode == DW_PCIE_EP_TYPE) {
 		val |= DEVICE_TYPE_EP;
 	} else {
-		ret = -EINVAL;
-		goto err_unprepare;
+		return -EINVAL;
 	}
 
 	if (dw->num_lanes < 4)
@@ -277,7 +269,7 @@ static int rcar_gen4_pcie_common_init(struct rcar_gen4_pcie *rcar)
 
 	ret = reset_control_deassert(dw->core_rsts[DW_PCIE_PWR_RST].rstc);
 	if (ret)
-		goto err_unprepare;
+		return ret;
 
 	/*
 	 * Assure the reset is latched and the core is ready for DBI access.
@@ -293,6 +285,26 @@ static int rcar_gen4_pcie_common_init(struct rcar_gen4_pcie *rcar)
 	fsleep(1000);
 
 	return 0;
+}
+
+static int rcar_gen4_pcie_common_init(struct rcar_gen4_pcie *rcar)
+{
+	struct dw_pcie *dw = &rcar->dw;
+	int ret;
+
+	ret = clk_bulk_prepare_enable(DW_PCIE_NUM_CORE_CLKS, dw->core_clks);
+	if (ret) {
+		dev_err(dw->dev, "Enabling core clocks failed\n");
+		return ret;
+	}
+
+	reset_control_deassert(dw->core_rsts[DW_PCIE_CORE_RST].rstc);
+
+	ret = rcar_gen4_pcie_reset(rcar);
+	if (ret)
+		goto err_unprepare;
+
+	return 0;
 
 err_unprepare:
 	reset_control_assert(dw->core_rsts[DW_PCIE_CORE_RST].rstc);
@@ -310,16 +322,10 @@ static void rcar_gen4_pcie_common_deinit(struct rcar_gen4_pcie *rcar)
 	clk_bulk_disable_unprepare(DW_PCIE_NUM_CORE_CLKS, dw->core_clks);
 }
 
-static int rcar_gen4_v4h_v4m_pcie_init(struct rcar_gen4_pcie *rcar)
+static void rcar_gen4_v4h_v4m_pcie_configure(struct rcar_gen4_pcie *rcar)
 {
 	struct dw_pcie *dw = &rcar->dw;
 	u32 val;
-	int ret;
-
-	/* R-Car Gen4 common initialization. */
-	ret = rcar_gen4_pcie_common_init(rcar);
-	if (ret)
-		return ret;
 
 	/* R-Car V4H and V4M specific additional initialization. */
 	val = dw_pcie_readl_dbi(dw, PORT_LANE_SKEW);
@@ -331,6 +337,17 @@ static int rcar_gen4_v4h_v4m_pcie_init(struct rcar_gen4_pcie *rcar)
 	val = readl(rcar->base + PCIEPWRMNGCTRL);
 	val |= APP_CLK_REQ_N | APP_CLK_PM_EN;
 	writel(val, rcar->base + PCIEPWRMNGCTRL);
+}
+
+static int rcar_gen4_v4h_v4m_pcie_init(struct rcar_gen4_pcie *rcar)
+{
+	int ret;
+
+	ret = rcar_gen4_pcie_common_init(rcar);
+	if (ret)
+		return ret;
+
+	rcar_gen4_v4h_v4m_pcie_configure(rcar);
 
 	return 0;
 }
@@ -341,22 +358,11 @@ static void rcar_gen5_pcie_deinit(struct rcar_gen4_pcie *rcar)
 	rcar_gen4_pcie_common_deinit(rcar);
 }
 
-static int rcar_gen5_pcie_init(struct rcar_gen4_pcie *rcar)
+static void rcar_gen5_pcie_configure(struct rcar_gen4_pcie *rcar)
 {
 	struct dw_pcie *dw = &rcar->dw;
-	int ret;
 	u32 val;
 
-	/* R-Car Gen4 and Gen5 common initialization. */
-	ret = rcar_gen4_pcie_common_init(rcar);
-	if (ret)
-		return ret;
-
-	/* R-Car Gen5 specific additional initialization. */
-	ret = phy_init(rcar->phy);
-	if (ret)
-		goto err_unprepare;
-
 	dw_pcie_dbi_ro_wr_en(dw);
 
 	val = dw_pcie_readl_dbi(dw, PORT_LANE_SKEW);
@@ -375,13 +381,25 @@ static int rcar_gen5_pcie_init(struct rcar_gen4_pcie *rcar)
 	val |= APP_CLK_REQ_N | APP_CLK_PM_EN |
 	       APP_READY_ENTR_L23 | APP_REQ_ENTR_L1;
 	writel(val, rcar->base + PCIEPWRMNGCTRL);
+}
 
-	return 0;
+static int rcar_gen5_pcie_init(struct rcar_gen4_pcie *rcar)
+{
+	int ret;
 
-err_unprepare:
-	rcar_gen4_pcie_common_deinit(rcar);
+	ret = rcar_gen4_pcie_common_init(rcar);
+	if (ret)
+		return ret;
 
-	return ret;
+	ret = phy_init(rcar->phy);
+	if (ret) {
+		rcar_gen4_pcie_common_deinit(rcar);
+		return ret;
+	}
+
+	rcar_gen5_pcie_configure(rcar);
+
+	return 0;
 }
 
 static int rcar_gen4_pcie_prepare(struct rcar_gen4_pcie *rcar)
@@ -619,21 +637,11 @@ static void rcar_gen4_pcie_host_perst_assert(struct dw_pcie_rp *pp, bool assert)
 }
 
 /* Host mode */
-static int rcar_gen4_pcie_host_init(struct dw_pcie_rp *pp)
+static int rcar_gen4_pcie_host_setup(struct dw_pcie_rp *pp)
 {
 	struct dw_pcie *dw = to_dw_pcie_from_pp(pp);
-	struct rcar_gen4_pcie *rcar = to_rcar_gen4_pcie(dw);
 	int ret;
 
-	if (pp->bridge)
-		pp->bridge->enable_device = rcar_gen4_pcie_enable_device;
-
-	rcar_gen4_pcie_host_perst_assert(pp, true);
-
-	ret = rcar->drvdata->init(rcar);
-	if (ret)
-		return ret;
-
 	/*
 	 * According to the section 3.5.7.2 "RC Mode" in DWC PCIe Dual Mode
 	 * Rev.5.20a and 3.5.6.1 "RC mode" in DWC PCIe RC databook v5.20a, we
@@ -645,13 +653,34 @@ static int rcar_gen4_pcie_host_init(struct dw_pcie_rp *pp)
 
 	ret = rcar_gen4_pcie_host_msi_init(pp);
 	if (ret)
-		goto err;
+		return ret;
 
 	msleep(PCIE_T_PVPERL_MS);	/* pe_rst requires 100msec delay */
-
 	rcar_gen4_pcie_host_perst_assert(pp, false);
 
 	return 0;
+}
+
+static int rcar_gen4_pcie_host_init(struct dw_pcie_rp *pp)
+{
+	struct dw_pcie *dw = to_dw_pcie_from_pp(pp);
+	struct rcar_gen4_pcie *rcar = to_rcar_gen4_pcie(dw);
+	int ret;
+
+	if (pp->bridge)
+		pp->bridge->enable_device = rcar_gen4_pcie_enable_device;
+
+	rcar_gen4_pcie_host_perst_assert(pp, true);
+
+	ret = rcar->drvdata->init(rcar);
+	if (ret)
+		return ret;
+
+	ret = rcar_gen4_pcie_host_setup(pp);
+	if (ret)
+		goto err;
+
+	return 0;
 
 err:
 	rcar->drvdata->deinit(rcar);
-- 
2.54.0

