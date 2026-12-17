Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.209.128.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509572;
	b=MYMQ34HRNsKxyT9bhfxirE4+Y1KCaX0HlObyhQUqiADy3BfswYJeP6ZJqsAncgDpiblM
	 t1R2h8EsCvoBex4rsqi/B5hjoK+FwnQ4/jl6qb+hQvrvghfzLaIInVCQzO3YdCigN4Nyg
	 EBXwx7SHRCb03pWaovdnzCoBzel12ffF/6qMOkeq2xkgIeinKW0YGliBtKf6gAfXSgUfX
	 wDzy/THHOB64FU5RUo+TJxousQuR/ug+/uTkcFp9nPlFOvuIgJAnUVl5W6gYEH/QmkCxH
	 EiK1SoOEE/3PiLvpmFOkgDB38p5Y6ym2QWWgFSxp+a4kKRSqwF/AWkon2+RHp8oHzNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509572;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=JQUXkD/K9Zmt3fOx+A7P3eLGE3/o7cQ/K/Ol0qQmXqA=;
	b=LllRMADC9EVRZ8u8kHd/NLTOHajPMMzUjcpW1gauLl/kkfWSURgEJVctq6CJNv+reI48
	 pC3pyJT23+yt1VCf0xO2KJBN58458kXQcH0y4wrmDe5eV/l7AQYWZaPzGh3U55ef0ditH
	 lvNH3iW1/8JTo/1xG0t04+msE59Kc+Qukd2S9hQnDZuIHRV8goFR9fDR6KkfChP0PC/ng
	 /ZNoL2GiwE1VpZvtj+S+oGkUmwzjdDBooT891FEXjRy3J1EePeBNyE1bMX9AbzB+D1Q+M
	 UaXEYyWpmLV+n9C6YJt8CcDPch4+ox3O3PiVjTeHfFg4IYtCoL/MrZNNKjQlxnuW6HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=TedgaaKn;
	arc=none smtp.remote-ip=103.209.128.148
Received: from mail-m128148.netease.com (mail-m128148.netease.com [103.209.128.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC3F606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 12:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DC3F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=TedgaaKn
Received: from [172.16.12.221] (gyproxy-mailtls4-entmail-gy2-virt39.gy.ntes [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 714ea3a3b;
	Thu, 17 Dec 2026 20:12:37 +0800 (GMT+08:00)
Message-ID: <33c983a7-27a8-4384-af1a-7e90a73cf85c@rock-chips.com>
Date: Thu, 17 Dec 2026 20:12:36 +0800
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] PCI: dw-rockchip: Configure RC port BDF from root bus
 number
To: Shawn Lin <shawn.lin@rock-chips.com>, Bjorn Helgaas
 <bhelgaas@google.com>, Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-rockchip@lists.infradead.org,
 Niklas Cassel <cassel@kernel.org>, Heiko Stuebner <heiko@sntech.de>
References: <20261217113402.2759678-1-shawn.lin@rock-chips.com>
From: Ja Mozart <zhangtao.ma@rock-chips.com>
In-Reply-To: <20261217113402.2759678-1-shawn.lin@rock-chips.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa283eb2a9409d9kunm2fb6d2c03f8e09
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGB0ZVhgfGBlLTR1ISkhIQlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=TedgaaKn4VUldDkTHush4QBu8C0pgpdjmkadDNU2/hBJ4y2swMOYTs52Mmr+Pxub5Hl8mw8c30vvHdBGSCty9ZSfXopGNOYObU8fO/6J3Gp4gnFyZytD+RJC02b1MJgKi6X30rslFKeOHrqPS3OMv+uVH8Jg8NnLMMZ+qOvo9r0=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=JQUXkD/K9Zmt3fOx+A7P3eLGE3/o7cQ/K/Ol0qQmXqA=;
	h=date:mime-version:subject:message-id:from;

Hi, Shawn

在 2026/12/17 19:34, Shawn Lin 写道:
> According to the Synopsys DWC PCIe databook, section 3.1.1 "Bus and
> Device Number":
>
>    For Downstream Ports, you must configure the bus and device number
>    using the app_bus_num and app_dev_num input signals to set the bus
>    and device number respectively, in the Requester ID.  The
>    PL_APP_BUS_DEV_NUM_STATUS register reflects the value of the bus and
>    device number configured by your application.
>
> The RC port's Requester ID comes from PCIE_CLIENT_PORT_BDF (app_bus_dev
> and app_dev_num), which resets to bus 0 and device 0.  If the root bus
> is assigned a non-zero bus number, the port's Requester ID no longer
> matches the BDF of the root bus.
>
> Program PCIE_CLIENT_PORT_BDF with the root bus number taken from the
> DT bus-range resource before starting the link; the device number
> stays at its reset value 0.  The register's upper 16 bits are per-bit
> write enables, handled by FIELD_PREP_WM16().
>
> Fixes: 0e898eb8df4e ("PCI: rockchip-dwc: Add Rockchip RK356X host controller driver")
> Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
> ---
>
> Changes in v2:
> - Only pass bus number as we hardcode the dev number.
> - Add fixes tag (Sashiko)


I tested this patch on an RK3588 EVB12 board with the PCIe

root bus number set to 0x20 in the device tree.

After applying this patch, I verified that bits [15:8] of

PCIE_CLIENT_PORT_BDF (0xfe150280) read back as 0x20,

matching the root bus number.


Reviewed-by: Ja Mozart <zhangtao.ma@rock-chips.com>
Tested-by: Ja Mozart <zhangtao.ma@rock-chips.com>


>
>   drivers/pci/controller/dwc/pcie-dw-rockchip.c | 21 +++++++++++++++++++
>   1 file changed, 21 insertions(+)
>
> diff --git a/drivers/pci/controller/dwc/pcie-dw-rockchip.c b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> index a5364c51a526..06530824945c 100644
> --- a/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> +++ b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> @@ -81,6 +81,10 @@
>   #define PCIE_CLIENT_MSG_GEN		0x34
>   #define  PME_TURN_OFF			FIELD_PREP_WM16(BIT(4), 1)
>   
> +/* Port Requester ID (BDF) Register */
> +#define PCIE_CLIENT_PORT_BDF		0x280
> +#define  PCIE_CLIENT_BDF_BUS_MASK	GENMASK(15, 8)
> +
>   /* RASDES TBA information */
>   #define PCIE_CLIENT_CDM_RASDES_TBA_INFO_CMN	0x154
>   #define  PCIE_CLIENT_CDM_RASDES_TBA_L1_1	BIT(4)
> @@ -149,6 +153,13 @@ static void rockchip_pcie_writel_apb(struct rockchip_pcie *rockchip, u32 val,
>   	writel_relaxed(val, rockchip->apb_base + reg);
>   }
>   
> +static void rockchip_pcie_set_port_bdf(struct rockchip_pcie *rockchip, u8 bus)
> +{
> +	rockchip_pcie_writel_apb(rockchip,
> +				 FIELD_PREP_WM16(PCIE_CLIENT_BDF_BUS_MASK, bus),
> +				 PCIE_CLIENT_PORT_BDF);
> +}
> +
>   static void rockchip_pcie_intx_handler(struct irq_desc *desc)
>   {
>   	struct irq_chip *chip = irq_desc_get_chip(desc);
> @@ -445,9 +456,19 @@ static void rockchip_pcie_stop_link(struct dw_pcie *pci)
>   static int rockchip_pcie_host_init(struct dw_pcie_rp *pp)
>   {
>   	struct dw_pcie *pci = to_dw_pcie_from_pp(pp);
> +	struct rockchip_pcie *rockchip = to_rockchip_pcie(pci);
> +	struct resource_entry *bus;
> +	u8 bus_num = 0;
>   
>   	pci->dbi_base2 = pci->dbi_base + PCIE_TYPE0_HDR_DBI2_OFFSET;
>   
> +	/* Configure the RC port Requester ID from the root bus number */
> +	bus = resource_list_first_type(&pp->bridge->windows, IORESOURCE_BUS);
> +	if (bus)
> +		bus_num = (u8)bus->res->start;
> +
> +	rockchip_pcie_set_port_bdf(rockchip, bus_num);
> +
>   	rockchip_pcie_configure_l1ss(pci);
>   	rockchip_pcie_enable_l0s(pci);
>   	pp->bridge->reset_root_port = rockchip_pcie_rc_reset_root_port;
