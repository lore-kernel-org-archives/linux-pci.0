Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.104
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887813;
	b=N2tYCoE19dBGUSnEISfBuY+AZmcJ3R8ZW1OzhEjjJkgmlzcEjdtPSLdDiqIbOVU2ItWs
	 NwkEsbqOObr9DvZmGiwkFsHAaHtZM15Ch7SPFQcdKz6KkQ/CiS6vj5BGJVkdysBx5lStW
	 838BEAj9Qp7+FwLUtLBTVnMYiJpCYa9WtZ2mHPtrm38d8TFp+GfwVvEhbNXbDP9njBDcm
	 TbaExZxJcntVBf3UzswGsOkJLewUiiyROpOl29uwZnlC3XwH+OwJyTV/FFY/+E71EEiIm
	 IDAW/0AYERqH1D0eJEcx5TCTaTBbmz3qxVSgi4zDvHEbiyt5PNpuc0h0p1PY5UCu3FQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887813;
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
	bh=WdL7hvaKKXbZ8CqAQ6HWpVjR3UMsJqtD1INST4FNdLk=;
	b=ENXUXlh28+azK9Lsa6E/cYDyBXBuMwrSJAPBUNLCUlCysC39DJjSdWt0Cdye3SAVgPjb
	 LQWA1wCLBe2i5+eutucU8jblLUfFrN+YxZUesm3Tn271xIStjUsj9k0XZ/vXWnV1EYn1C
	 vveqsEWi0uz1JC4dKVOwUmSjlhJAkZO3tjznT6jIB9dJ7sqQXXyvoPzpFiLvjaOHEzQGN
	 eVcig+A9BFjaE0XVYwcRnK0Q/IwwJCSBpEzQBJfgwFXzQAiYKGguSk0TfaLo0hC0wLR+O
	 K0SkhVkcr/8KxOrFWtAvKMJa4IF9rtrqb1uFNrHc5bjqvORlebp54YrCgkbZ6IgnUUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b="EK/bkPkB";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.104
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11021104.outbound.protection.outlook.com [52.101.125.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E08606A691;
	Thu, 10 Dec 2026 07:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4E08606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=EK/bkPkB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ul7GYPPAQmZ2C4limBptYeLxOrHcgjZ1h/UkKi1F+4+tZqXESAX9d6PvDeGT8B//dOj5MvLT8qqVyvvs63vTH1LGc46zUKM63WFo/36CE4wrWFGp8nN1g7+kNGfpnGwhnaS1ehydCXNhTBo/mKCbVz3poolCubejLYuaUhgNhZVA/dEDJrsKmgigvY4Er31p7nhE5jcT5UwJm75T68ZzVk2rwZWei8LPjH7nKovB0gFbm05gpaNBhSq4hM4g67HznwMWN6XQ3PVtme6DSKyltdK3br4vKB6Uuu8+cSOz77OoMG6jO9kmx/Zmo4oP7/BQPOP+zTLGfPOZRYQKwp5e0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WdL7hvaKKXbZ8CqAQ6HWpVjR3UMsJqtD1INST4FNdLk=;
 b=nF7+1/soGGgyisYVYvBOV893Xlunvkh4KiMadk1Puxl6Inu7H0dkx3t5IppX0N6mj9T5bu+yf0J7+lrsvnamyb+7zRv87AQ2HGStUqeRt59tcRjTHqjKoWcwUPdIN9uDkl1Q+JKiWsPvHNzOeLVqQjJ0jEGVjSQMUNWP3FsWXVp5fGYVGnw0WQFd0QFeYLcrej+Y/UEr9gqorCmCJP8ynjscWfDhdIcA0BbDNT+OOgzdZU933QOapJeQZpEPEQPA+R2NVKKTfsy2bBek+XzNW9JrwJEl0GvkyqCitgiESGa4LjF1/9/DWc28E1h05I3ANtokV82u3QkvlZtrbAIpzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WdL7hvaKKXbZ8CqAQ6HWpVjR3UMsJqtD1INST4FNdLk=;
 b=EK/bkPkBgvgd3NZOyGcz5JqH1XkgbfsLZ9rxZOU2XasRQenf+s8ryzwK7g1GGv1MvyFuQETpR/cV9zWrH/Lptmie8fqUTicDkYHMY1xhX1pfkxeG4OSBs7llBM68QL9mxkDjDHsG3E48tSPsFAw2QENLsGUp3PA5XvAxB8qrbCI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TYCP286MB2146.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:158::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 07:30:09 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 07:30:09 +0000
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
Subject: [PATCH v7 11/17] PCI: rcar-gen4: Take over the iMSI-RX interrupt
Date: Thu, 10 Dec 2026 16:29:45 +0900
Message-ID: <20261210072951.3662349-12-den@valinux.co.jp>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210072951.3662349-1-den@valinux.co.jp>
References: <20261210072951.3662349-1-den@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY6PR01CA0031.jpnprd01.prod.outlook.com
 (2603:1096:405:3bd::13) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: b725b644-ad71-4282-70a0-08df568f6b7a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|10070799003|1800799024|7416014|376014|23010399003|5023799004|6133799003|22082099003|18002099003|921020|261022075727099003|10067099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261021123027099003|261028144727099003|261009223027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	TnLnINQkmwlGk9TG5baHyc1uNC/z+UeFnBDG0zBGwLS56tabPp5OBicd+q2EQGc8rJ27khf8kwJSf42vtkAKtHS25h1xDzEvXRaEqm3qRDr3t/V3Xm9eLuYh9c7dix/7IH6sfzHnMbmIfSv3TrMKeUM/gq8oovRtaVYAIupVwp4V5tR3h+nH+kGZ9dtBdzaXiAYRf7EZKTjKoYGzO5c3Jvghu1j7H8LlF4oJQkmdSjB/3+Y2CQr1wUJOYWL20I1/FGpupKnZkHG6bGXAR2NLBT4+Dy95psHwBitzBumly/DAYEbFyKP73Kzi7uvHu//B9Kmd1UaMQA0CgVgBwqZFAe5DttBplE36ioa7g/CNzI4O69MRiCWcAWxg41aJEoA/ILeBRXvmTW751dtu7rToJVWgnS3pQOEZdqKuThTLQn2V4VUDvZ4UcLMLjbWTJxZU6RCY6eTurg6KdRU5CU5PcCYA73k3MhybqwEI0Sy9wU8oNXT6o6g8BfS2XNR8Ev4bvrXNL6fbwSuEf2wQuOHfpsubGecEEl/15wQIE5TA99Wq7xN4yVSmw5HT32XEHpV/aAPr81J801YAtxDg5QGC8Q7zkqEdQAZyuGtZp72XNC3fwQTRfBJ8PQixwYUXnBz+pQQFhGYkBqto3UnK5jtHLX6aUtw7NJO0gdmU3Bf3lqFVNle/vCUf6o4miIiSUYqITgs/WgOk8zXhLpPfrD3Dsg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(10070799003)(1800799024)(7416014)(376014)(23010399003)(5023799004)(6133799003)(22082099003)(18002099003)(921020)(261022075727099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261021123027099003)(261028144727099003)(261009223027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?eued1ZNuH1v13tE5uFIiXO7HcDh+fOZb4vaku4QuSEvgdXvIZ8NI0KjswK21?=
 =?us-ascii?Q?H7Qnskijt8ZRwn+jocIKGnb+Szxe99jx1ilhhdB3cSSfpUhA/4LSEQ3uggBz?=
 =?us-ascii?Q?cRbgif66vXAfGxWPywxipKvono4KtwPpBlHxZ0IbtFQi13AL+U3DktmlluIX?=
 =?us-ascii?Q?wGvJ3rJz1MOQFmNYeCJvxRxC/sUjjdoPCgAprLyX1XLEBKrpETVth8RnSxH4?=
 =?us-ascii?Q?wSquWRBX7vpZcb1TCh+OB3rogg3Lg7pt6VtGIi2PQu7E7j48hmyJEMXPmzN/?=
 =?us-ascii?Q?tKbfVV2MeDokMPpbMGfBUglojGXMgx5ypdnN94Dm+idoyYiyWZK+/9RBJwGW?=
 =?us-ascii?Q?nYB7WDmBDM9RdBW8el9Bt78ReO6DqZni82ogE9N60qzgHVT8YJWs4wZSgwBp?=
 =?us-ascii?Q?buqjuvhtKeWxl+gGksA8dUokEWgPVZ76a/ipaI2U/p/RuUodsuf2pXb8tvRk?=
 =?us-ascii?Q?ItJPvTgT4SzjOcwJqX1G4NnNxoLT2blRfoawLKut/prNIvwa0KKmXrjt02iA?=
 =?us-ascii?Q?26sPcfGnHo8PPJo1PnRrojWWcGeoPz72iTQtPCzPjff1WPbUdk33r/319cMr?=
 =?us-ascii?Q?PbqZj4IuTXl73I1hGZxARbYrqslvpYW23Xqn+MRh3YoOLiXQD4nmUZCkYBKC?=
 =?us-ascii?Q?kVZThOYkUIMlhMS3KoYE5+pqsLUJdVvA/30jCqNOkcytw+9/9fGuhOdKyhta?=
 =?us-ascii?Q?VNEz4gFC3VPrGCH6I8xaLvAGxikmItVVD+LzhMWR4Pbnvd5KPadwGVTSmrla?=
 =?us-ascii?Q?jJWZvusf2Y0PzBWxIiukcEllYXfUUt8XWNwPaAGvBkUoCAEyOh6npkAhCWas?=
 =?us-ascii?Q?vKX5/mQG/vXzrPKJT1bYXnkpVU4EUR2A+jzAf0FBO2i4CM99mtH9r3BT+OEL?=
 =?us-ascii?Q?NiLUD7RvnCnPZCL/LOf5r6Zbfl9PdZ4v9oxdKoqjBNLcHhJ6QNmzwT7VlHTP?=
 =?us-ascii?Q?4crRFkiDcVfageNb2ggLuxQxxrGQXoxQfr5/Uicf6VxiUQJss8YspWH0jKpU?=
 =?us-ascii?Q?kPytU2SYqk9nOsfnB9x/lvKRxLzmC8RBOu6c5+pevTF+Gab+X096+CDe1Wvc?=
 =?us-ascii?Q?RVQ2V14AmNBB18PEcktTZNsoEvE2E7bvdAGZHS+3+M/ZLyb3B8CBojy6TNi5?=
 =?us-ascii?Q?p4i+mhefeSNayGVesna5fKiZyDIp8BTAUgnz34RrvBluNHHCM6x+QBBKYCZc?=
 =?us-ascii?Q?dyWbePa5nFMRGm+N4bBIJl2n0xG7IysOJ8WPohcvKi64dpUowhiFvogDVh5h?=
 =?us-ascii?Q?aqUaFFUL9RwwXNsg1bNqGM89unRmHq8bUrJU5XuA0jGJ+UOAG5Zsd1xYSGGz?=
 =?us-ascii?Q?DwCbXlkUipyLLEeTsw17Ki0Tnq8/hvWQ+SsBcoTRU+2MH5ZB93ZSXtwfmC2w?=
 =?us-ascii?Q?15Vyn/5/rU0lsE9VY/E34xC+uPDadzAJNXD7iSoLkM4t51teBdh8P1VoPbVh?=
 =?us-ascii?Q?WgZ4uEsZRadorBPnwnl0HDzL+KvKIPyN85mt068AFEN+0RFgg5em9sIKOvzr?=
 =?us-ascii?Q?XFxvMelQOtNjcfnmY9CAIFyd3KOdjL5shWEdhusZsLspo+EoL/SwRwW00lUF?=
 =?us-ascii?Q?hIcj4mzYcQsMgYjbtiAh6We6BM3kjuqYguMgFtIvXDhLi68d2vQD78ESBIIg?=
 =?us-ascii?Q?j1BYWlW89mjcP9pczQKJVHJqgjAPpB15hMsfNFJ99FmbjUa1Gf3axIhOdaV6?=
 =?us-ascii?Q?AxZgXVfX9y09sQqxZur1rh2jbdTAJaPmufaFzit7nI2ucFcg10ykcyPUk9DK?=
 =?us-ascii?Q?hFgKkfoTWUPnX6r75fJH+bS4N2LESDE7da6E+5XKuMQAOnRs9lTw?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: b725b644-ad71-4282-70a0-08df568f6b7a
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:30:09.5956
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /zRAIKS4mYcR1aLV4wtB0mJrkSYVPle8vghKmXhZo3hucZeSjaVmEnhGVFeUPYiSQC9qGZMV+qia+lER9R72mg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB2146

On R-Car Gen4 SoCs, intreq_pcim_sub ("msi") carries more than the
integrated MSI receiver: the controller's reset requests and the Root
Port's PME and bandwidth notifications are signalled on the same line,
and the following patches need to handle them. With the DesignWare core
owning the line through its chained handler, the driver would have to
hook into that handler when iMSI-RX is used and request the line itself
otherwise.

Instead, request the interrupt in the driver in all configurations and
set pp->msi_irq[0] to -ENODEV so the core does not install its chained
handler, as spear13xx, keembay and dra7xx do. The handler demultiplexes
the MSIs through dw_handle_msi_irq() when the APP block reports
msi_ctrl_int, in hard IRQ context like the chained handler did. With an
external MSI controller or pci=nomsi the iMSI-RX is not set up, so keep
msi_ctrl_int masked, and the handler has nothing to do there yet.

Request the interrupt in probe with IRQF_NO_AUTOEN and enable it at the
end of .init(), before endpoint drivers can use MSIs from their probe.
Disable it in .deinit(), before the controller is powered down, and
around a Root Port reset, as the handler reads the controller registers.
Suspend and resume go through the same two callbacks.

The DT routes downstream INTx to the same line, but the driver has never
supported INTx (no INTx domain, INTx enables never set), so requesting
the line exclusively takes nothing away.

Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Signed-off-by: Koichiro Den <den@valinux.co.jp>
---
Changes in v7:
  - None.

 drivers/pci/controller/dwc/pcie-rcar-gen4.c | 79 ++++++++++++++++++++-
 1 file changed, 78 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pcie-rcar-gen4.c b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
index 4d204cc74a02..78ad454083d0 100644
--- a/drivers/pci/controller/dwc/pcie-rcar-gen4.c
+++ b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
@@ -115,6 +115,8 @@ struct rcar_gen4_pcie {
 	struct platform_device *pdev;
 	struct reset_control *perst;
 	const struct rcar_gen4_pcie_drvdata *drvdata;
+	/* intreq_pcim_sub ("msi"): iMSI-RX and other controller notifications */
+	int msi_irq;
 	/*
 	 * The controller needs reinitializing; the APP interrupt sources
 	 * stay masked until a reset succeeds.
@@ -540,13 +542,14 @@ static int rcar_gen4_pcie_host_msi_addr(struct dw_pcie_rp *pp, u32 *msi_addr)
 
 static void rcar_gen4_pcie_app_irq_sync_locked(struct rcar_gen4_pcie *rcar)
 {
+	struct dw_pcie_rp *pp = &rcar->dw.pp;
 	u32 val;
 
 	lockdep_assert_held(&rcar->app_lock);
 
 	val = readl(rcar->base + PCIEINTSTS0EN);
 	val &= ~MSI_CTRL_INT;
-	if (!rcar->reinit_pending && pci_msi_enabled())
+	if (!rcar->reinit_pending && pp->use_imsi_rx && pci_msi_enabled())
 		val |= MSI_CTRL_INT;
 	writel(val, rcar->base + PCIEINTSTS0EN);
 }
@@ -612,6 +615,54 @@ static int rcar_gen4_pcie_host_msi_init(struct dw_pcie_rp *pp)
 	return ret;
 }
 
+/*
+ * intreq_pcim_sub carries the iMSI-RX interrupt along with other controller
+ * notifications, so the driver owns it instead of the DesignWare core (see
+ * pp->msi_irq[0]) and demultiplexes the MSIs itself.
+ */
+static irqreturn_t rcar_gen4_pcie_msi_irq_handler(int irq, void *data)
+{
+	struct rcar_gen4_pcie *rcar = data;
+	u32 status;
+
+	status = readl(rcar->base + PCIEINTSTS0) &
+		 readl(rcar->base + PCIEINTSTS0EN);
+	if (!(status & MSI_CTRL_INT))
+		return IRQ_NONE;
+
+	dw_handle_msi_irq(&rcar->dw.pp);
+
+	return IRQ_HANDLED;
+}
+
+static int rcar_gen4_pcie_msi_irq_init(struct rcar_gen4_pcie *rcar)
+{
+	struct device *dev = rcar->dw.dev;
+	int irq, ret;
+
+	irq = platform_get_irq_byname(rcar->pdev, "msi");
+	if (irq < 0)
+		return irq;
+
+	/*
+	 * Child IRQ flow handlers require local IRQs to be disabled. Keep this
+	 * handler in hard IRQ context on PREEMPT_RT.
+	 *
+	 * Keep the IRQ registered for the lifetime of the driver. .init()
+	 * enables it once the controller is set up, and .deinit() disables it
+	 * before the controller is powered down.
+	 */
+	ret = devm_request_irq(dev, irq, rcar_gen4_pcie_msi_irq_handler,
+			       IRQF_NO_THREAD | IRQF_NO_AUTOEN, dev_name(dev),
+			       rcar);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to request \"msi\" IRQ\n");
+
+	rcar->msi_irq = irq;
+
+	return 0;
+}
+
 static int rcar_gen4_pcie_enable_device(struct pci_host_bridge *bridge,
 					struct pci_dev *dev)
 {
@@ -709,6 +760,9 @@ static void rcar_gen4_pcie_quiesce_irqs(struct rcar_gen4_pcie *rcar)
 		rcar->reinit_pending = true;
 		rcar_gen4_pcie_app_irq_sync_locked(rcar);
 	}
+
+	/* The MSI status lives in DBI; keep the handler away during the reset. */
+	disable_irq(rcar->msi_irq);
 }
 
 static void rcar_gen4_pcie_resume_irqs(struct rcar_gen4_pcie *rcar,
@@ -718,6 +772,8 @@ static void rcar_gen4_pcie_resume_irqs(struct rcar_gen4_pcie *rcar,
 		rcar->reinit_pending = !recovered;
 		rcar_gen4_pcie_app_irq_sync_locked(rcar);
 	}
+
+	enable_irq(rcar->msi_irq);
 }
 
 /*
@@ -795,6 +851,13 @@ static int rcar_gen4_pcie_host_init(struct dw_pcie_rp *pp)
 	if (ret)
 		goto err;
 
+	/*
+	 * Undo IRQF_NO_AUTOEN at probe, or the disable in .deinit() on resume.
+	 * The iMSI-RX interrupts stay disabled until dw_pcie_setup_rc(), so the
+	 * handler cannot run before the MSI domain exists.
+	 */
+	rcar_gen4_pcie_resume_irqs(rcar, true);
+
 	return 0;
 
 err:
@@ -807,6 +870,9 @@ static void rcar_gen4_pcie_host_deinit(struct dw_pcie_rp *pp)
 	struct dw_pcie *dw = to_dw_pcie_from_pp(pp);
 	struct rcar_gen4_pcie *rcar = to_rcar_gen4_pcie(dw);
 
+	/* Stop the handler before asserting reset and disabling the clocks. */
+	rcar_gen4_pcie_quiesce_irqs(rcar);
+
 	rcar_gen4_pcie_host_perst_assert(pp, true);
 	rcar->drvdata->deinit(rcar);
 }
@@ -819,15 +885,26 @@ static const struct dw_pcie_host_ops rcar_gen4_pcie_host_ops = {
 static int rcar_gen4_add_dw_pcie_rp(struct rcar_gen4_pcie *rcar)
 {
 	struct dw_pcie_rp *pp = &rcar->dw.pp;
+	int ret;
 
 	if (!IS_ENABLED(CONFIG_PCIE_RCAR_GEN4_HOST))
 		return -ENODEV;
 
 	raw_spin_lock_init(&rcar->app_lock);
 
+	ret = rcar_gen4_pcie_msi_irq_init(rcar);
+	if (ret)
+		return ret;
+
 	pp->num_vectors = MAX_MSI_IRQS;
 	/* Reserve an iATU window for the generic PME_Turn_Off implementation. */
 	pp->use_atu_msg = true;
+	/*
+	 * intreq_pcim_sub ("msi") is shared with other controller
+	 * notifications: the driver requests it itself and demultiplexes the
+	 * iMSI-RX MSIs from its own handler.
+	 */
+	pp->msi_irq[0] = -ENODEV;
 	pp->ops = &rcar_gen4_pcie_host_ops;
 
 	return dw_pcie_host_init(pp);
-- 
2.54.0

