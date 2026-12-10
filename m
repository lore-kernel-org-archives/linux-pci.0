Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887806;
	b=vW/d3z0FtVVC/IUxZKPD9sgpeCJW8MwuS3mmR7SlrEVZ2/8zWHGh/Rv/CUGjCBBP1qZ0
	 bFlFHXntTSejx9SXvHNzdrPrpTDNM1KgK9bOLro+fv6tu9nGcMYvm6iaIVkVsc3Kb1nMW
	 oPssEwraPhLnojSBGKH+gzm7R4aoc8sNsxmSQvPHDe5VNvkRxuiWW3zbVZCeaozHqmqbR
	 lI2woS1iD867Sx7x0jaRbsZI9xn1KiYH0hISXoIy01paEVpkIsPcsIg05XELXk20Hl7Vv
	 ggKdMP1hNm1JtNVeUd7/mktVMnoiqW04pY0DNOqjHG41YBy7FJcTe3N+b9K7iLEhdow==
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
	bh=AMzjoHGe7PrnBNQ8tqV41nR/ehgBckxJ6DEHZj9n30A=;
	b=GgvkW7Ti9XhDAvJOdR6poEzu9CLsLKUiEajn/g02fBrOSEFfiChf6GCGJPiD4sPLGon5
	 frRsl3IGvnrA+s7rQrY1L5YSnMR+Ii+XlWAwxBEtHo8FTjYQv/E4wjhhQGEtP8HCO9NB0
	 xo5uM5xhkkyVgyw6Odsn8aIsKhGGCJ6DEGpNBhlXc9sbn2YWdWsZRan3z4cvLzyOEqtch
	 RZnzXJZOqHbZ/8lHP575TNE+6CsIKKGz56xjWgTEyKblNcEecmuTdOFhPEHhSKlh4eRno
	 FLFeruefemidSWsHlsJ0zmb0yEsLTNOtP/boD0oqzbQU+8NbMehj8pOWDHXwLtn/btQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=LbuVYIrr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.135
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11021135.outbound.protection.outlook.com [40.107.74.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6110B606A69A;
	Thu, 10 Dec 2026 07:30:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6110B606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=LbuVYIrr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z36V3uX8iNZCD2mx5cu3I5b+iOvrEkK/ZFbCndq7MEtJsjupuEH5u88HruZe9R8gMb0aLX6CpZntOAYkJbSqew3Ek8W+Ox1iwuzAO/3cZraqn28jirNxB91pagSh2qw1z7PBnKAtNBxfp2LLc4oy6ZethYHsvaiWBa3RvQWbs8i/ZrfC9TNka7UpCSpLxFLIbDQKlBUsciKEkDM8z4PpRAo/xlG7u2FVaVV5rS9RGmruRnGpLq7OzdcUBG67Rf9l84AO2lT6g49n0tGTDLCiKXIoKIUtvF8aKbGZU5i2VJQmxqJ7RSpKi2BIgVqYrr0qBgS7KjqFwFLIVE4gkutxrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AMzjoHGe7PrnBNQ8tqV41nR/ehgBckxJ6DEHZj9n30A=;
 b=JKJqjD3MerNHZchqSn9ttANGG/Cr91zWIoF0zMVsA3dYNaWl565aIkJbs/9bd9AvlZbszpXHMk7kIgQ2K0GfoCn5TcQhW6Ld/Ug9AIYnS81wOuyA/lgWSKUohjYuInrLVWLamIaOHxLMFGt6Uz8Q8zcn4WXfHtt2NhSAidxcoK+2YArwGL9OC2BrRjrL9Q5Bedp3uDLJNWwHiHQlh4Vw60/CeKyXygCmjkIGz8/KIR+yHX/mhTvBSmJjQEsh3yQgOQmMKSd0ATGrwRxLS2dqapzVYFJ4FoUslwwfV4dH7o18i+XsIBABTZcE+iYGLUwuzFMIMeexWZR4wOdm8qDAfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AMzjoHGe7PrnBNQ8tqV41nR/ehgBckxJ6DEHZj9n30A=;
 b=LbuVYIrrTSseE8qm1pPfmSLUdP1/k2Ca2g96tzeDiv832Wwss1G3egpKguJ+F2TNSRbc1KfInyb54pzzUK7DxTraq7VBLVt1LU2S9STAdneZ8tVGIrGrqXdVNnvMTPbFTcHtEQwchP7llc4dIywNkJF33J5sONkSlFy5w93U5GA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TYCP286MB2146.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:158::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 07:30:03 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 07:30:03 +0000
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
Subject: [PATCH v7 05/17] PCI: dwc: Export dw_handle_msi_irq()
Date: Thu, 10 Dec 2026 16:29:39 +0900
Message-ID: <20261210072951.3662349-6-den@valinux.co.jp>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210072951.3662349-1-den@valinux.co.jp>
References: <20261210072951.3662349-1-den@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0114.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:29c::12) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: 498170e9-c153-4924-44da-08df568f67c7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|10070799003|1800799024|7416014|376014|23010399003|22082099003|18002099003|921020|261022075727099003|10067099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261102130727099003|261009223027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	sN7Hhp6zbHGRNLQDXUFO70IQW99mCyqi8/NJA6fJuIWwVC+50uZJYhX1SwqU5YYI0RQzl1BNTcHYIp/u0VrTZWGg3ieq62mXsIMp/uTFLRUcvv0FsbMYrsYcdoxeeOzTyoF/AjmYJPuyPnZHwfaFxhbMU/+adnCcOLC4gUCjjRgnjtsmWVOIuKNlqQVjVOS604U8MfA3D16lF3uB50GHoWX3/ZxqKKWFKXAzeX0qUCSdrymaOikCO3pcjpsKJxi8CNFPYMHVEG770BF7T6ikHFE6rIP/0wmlRpOQYZlMWaKghXh1KF9sogosJNduLaWVPgbhyFxe6vU+H5ngx13thwyGlE3531S85u6J2iIjaqx3OWemZREQYyIzjbYwtjsocIA2InqW0eq04AQMqd1Gq9ZHz0XuB+Cuep41OYKbEt2Nybd0oKAOKDZqSt4jhpyECiXy8jdZrBqn3ctXKdpqh8WHbw3b96iI/5pu+LlID/Bh7cJ6pk5kJuTOchGc8mDZVrCYvilK0KHMWYZ1OwZrazfluimCv12eeXrYthGQH0DmP0KctmqqncbR3V8w0AfYrHSR9cNnov/vVLQFC6OPBbDB6OBpR3ZmpWLEyOQurOiKfVBwEpEn5IMY1LBoNfep1oMz1ta7v+GOVZquPgG8siqn1v3KmK2W2HkvwQ8y+SCP1EOxcRld7mERjiEzwlkn2mATObFL56ujVY9YlsN5rA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(10070799003)(1800799024)(7416014)(376014)(23010399003)(22082099003)(18002099003)(921020)(261022075727099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102130727099003)(261009223027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?MBmybDIMHoGJbbnkjCyuKPk+YdeM+oPcnQl53HNPuUeY+XB8J3+T0Sc3wQBH?=
 =?us-ascii?Q?QjwBJKExTlbdi3uR+KGIFZAV3+SYC6KCnJ8di6EmaNQOouyVA65UMRK4ouQs?=
 =?us-ascii?Q?2Nc3eXH8PCa+TWUuEcxUtAU/VABBb1G2dO06tsxRNajjRZ0nJN+oFxYRtAvy?=
 =?us-ascii?Q?2qX6jRV9Q4t3ygUNbEAeuPwKGGVCXnSsMmPa284kAdejvUGdzjXACB0K6y89?=
 =?us-ascii?Q?fnWrKsFvdQAYraJQyO+Xi/36ahNVITiMCKYOoaK8euTKCeVn2IIlDcAOzXfk?=
 =?us-ascii?Q?cEYtC0CatR6HaxVVzsKtJDXxbxYsv7euZhmTlbaOfUP+YSBXFh18DFDZxVT6?=
 =?us-ascii?Q?WCSLyRKXTte2YUAHu+on+YnFYUqc1TlRtwHYVu9lxrwrR+6bJTmdxteVqgaK?=
 =?us-ascii?Q?mJkYASe9GYufdcuE1hJ7yu1oXShiikqyf3kFRgB5Q0OdvxDggxtvChkLWEhg?=
 =?us-ascii?Q?3MMEOF/hCG6NdwR5DtyBjJwmd4sS6eDooca+wKwE4Xx1T7xrELnZ87O7Td1U?=
 =?us-ascii?Q?fL6YGp5/kwKgy43+UOypwwLdIhVNDYyvenI7a9nMUzRUmclz3+LQ+niJTG5H?=
 =?us-ascii?Q?kJ4yG4wDtV2RTgd6fwkzlaMV3swabHR0yZDXjMonGX3LK+peHv6L2egJXTu7?=
 =?us-ascii?Q?AiB4pyXavfKNy4Ho0cSiLT8tebfhaKI6xkHt1WJmOZDLvGT0JkCNeNBdNRk2?=
 =?us-ascii?Q?PXavHLU35XDdS/1YVqim97PibUBuJ1VqBsUc+D7ajPIrFV7Vvkf00bwceyy5?=
 =?us-ascii?Q?T71JldTOJD5wVgV6p3Br/G/H8dpgB9hxNQdkzUoXFwypgZ5FXF5/oFQZ3TrG?=
 =?us-ascii?Q?CyeakMMJG4mDWHk64hlL4JdVncVPMKlu4D6sgn4AhYJjWigoeMjouVlTYf45?=
 =?us-ascii?Q?WrL/jtFqCGJz+27JZ+wJkzM75vpRsnbutv8cgUxhm0UO9Dc1lhTZZgv8VL19?=
 =?us-ascii?Q?pdYe5RSGIZEooPjqmBvezOahNg0KOKIl9ea/PWKJNk6/6xypmd9AnFHETxCH?=
 =?us-ascii?Q?e5FENtpbTRUhrbSQs79bheRB3xBRg2OmX+EbcnCVTP7U+E7SSd4hzDkDWC7E?=
 =?us-ascii?Q?40igtePt0GkVhtawKWEY8l15414djzorvYTKPkF954/c9fng8+Oatj9mlRKm?=
 =?us-ascii?Q?r9nmx3mqAE/cKFijXxc+WoPvG3aB4fpMKoolIJNlC9LaAXase7V4xDpT+PLK?=
 =?us-ascii?Q?YxZxhuURKBe74jcDMrWBZu2iFB2d+E2MEGvDK7z7TFclVwsZnim+Jp93wjQK?=
 =?us-ascii?Q?ioOYVOtSIbhJFpUEHxmQeYWFgArJ1M24Gvf7hlkh43YbN+R1ftaysfA5xOqB?=
 =?us-ascii?Q?lc8vmLssD5jDNfWFnHO5ODxXkh6kR7Rq/wODdcJ0c84gfznLQZyENwR4U/8r?=
 =?us-ascii?Q?DYCV99HSChyJgLN8AjAz1ft5EDZGM4+qhf0e2RE4eTthB1/SIISKLcTsml+Y?=
 =?us-ascii?Q?lNGI+ANTaGdyywCkeBh2Ew2nd9eaVWz6vqKAYShDFNmZkvqdTPPkhrGor33o?=
 =?us-ascii?Q?RA0RUHZCZAkmFeBRKr+nVMCH5cmCb1O3Jcj55u/x1iqbLlpvJ0UmOhrxlmrI?=
 =?us-ascii?Q?ziyS7Wd0CyBFD7EeV3jGQluX2aNOUOf1XwJKGb5xmfqOu/i/QIqcS9LGGMlf?=
 =?us-ascii?Q?MYk9o1LSCk12GvVRkUTXSV+J/DXTIZs1dO3CLor9tvD/m+05jI1CQUB79s6B?=
 =?us-ascii?Q?9U7TelHsIg5xBH+D16Fd5HwBhCrdoTiCOrd0IelUv5xGrV6WRb1yizfSAnlm?=
 =?us-ascii?Q?9naC2IraXJvr9J4UxYndha4CYEcdf+JBT9WFZctLGoh5ZttEPblA?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 498170e9-c153-4924-44da-08df568f67c7
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:30:03.2976
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MNKvzyAIhIqG5Os32/AVEScaTOt7DtnCUvhyHez0wq5QKb6FbflUJJ6FYEXhTOPEOuitXow1iq5gNrgD3lU0NQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB2146

Not every platform brings the iMSI-RX interrupt out as a dedicated
line. On spear13xx and keembay it is a status bit in the SoC wrapper's
interrupt register that the glue driver has to check and clear, and on
dra7xx it shares the line with other sources the glue driver has to
demultiplex. These drivers set msi_irq[0] to -ENODEV so the core does
not install its chained handler, and service the MSIs from a handler of
their own. spear13xx and keembay call dw_handle_msi_irq() for that.
Both are built-in, so the function was never exported. dra7xx can be a
module and has an MSI loop of its own.

Export the function so that modular glue drivers can use it as well.
The pcie-rcar-gen4 driver, where both situations apply, is the first user.

Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Reviewed-by: Shawn Lin <Shawn.lin@rock-chips.com>
Signed-off-by: Koichiro Den <den@valinux.co.jp>
---
Changes in v7:
  - None.

 drivers/pci/controller/dwc/pcie-designware-host.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/pci/controller/dwc/pcie-designware-host.c
index c81424e2f95c..c86d34c79473 100644
--- a/drivers/pci/controller/dwc/pcie-designware-host.c
+++ b/drivers/pci/controller/dwc/pcie-designware-host.c
@@ -85,6 +85,7 @@ void dw_handle_msi_irq(struct dw_pcie_rp *pp)
 			generic_handle_demux_domain_irq(pp->msi_irq_domain, irq_off + pos);
 	}
 }
+EXPORT_SYMBOL_GPL(dw_handle_msi_irq);
 
 /* Chained MSI interrupt service routine */
 static void dw_chained_msi_isr(struct irq_desc *desc)
-- 
2.54.0

