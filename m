Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.53.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489172;
	b=MyBxpqVFWw8Y06RRiCVyK+ZTzBVMOZ/dWPioL1hAKihOXRFBWlK2kNJz5okt6bQWZOTg
	 5PADCjJ6BF7d/HUFd7cEX0S7dgg44tRxXs/Q3TXdJIXnvpy2+zu5sKwgD+fpbtfMMYQ1R
	 PFxg0HgWykCEI2qXK4ZDCfATIpPM3TW6W1w3jXh94qf5HXZltumT18PXWqXVIWXmuurSO
	 PLa2lwC3LD9Y59I+N42wrIo0cEtgIZA72jITwMM8gYX5PmGYTygb5utvAWDknsZCtSjqm
	 1Fm77t7I7qysjiFXPi6sw8NsB04NuQNr/G2fwP+asumixX+QrUq688kjmc3Z2Xy7QXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489172;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=/NiYOqX/g87yJz5xZ+dL/R+574p640SHieyO2aVYpvQ=;
	b=zjJascTtGmiJgh3vBFyXbCsiu9gpPfn89IiJEh3jL1BsBZeuhBhjIXpESpKWNsfof1o7
	 ynHIu/p3a0aQbtfSZThHPKhjk9Q0bhXCEBBdla8gXrfZxx3HYqMY3Y3JIAenCbw4qT9UX
	 ukkdTbECNfxZGsa/b1TyB7Lqe78sJOOTmJUWYsMYFlzAGLrUfdQUFGkc9ihap/ciWKjYn
	 OMu1nyvLucrgtl0EgEFaXXCcCPTyL3NhUvGu614aIYETp0rf4eeXXNibOaUqAIFUbJXlw
	 wUYZcfwP9CjF2RJqM033Ize/uQ1cUtwvpW28FcsZr6e4XRQHjae5RHp0s/2AdHgJHxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b="ZBPunm0/";
	arc=none smtp.remote-ip=160.236.53.162
Received: from mail-m16023653162.xmail.ntesmail.com (mail-m16023653162.xmail.ntesmail.com [160.236.53.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB87606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 06:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CB87606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=ZBPunm0/
Received: from [172.16.12.48] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 714267c5b;
	Thu, 17 Dec 2026 14:32:37 +0800 (GMT+08:00)
Message-ID: <dde20ed0-4851-4a79-ac8b-3e845b1363e0@rock-chips.com>
Date: Thu, 17 Dec 2026 14:32:36 +0800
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
Cc: shawn.lin@rock-chips.com, linux-pci@vger.kernel.org,
 linux-rockchip@lists.infradead.org, Niklas Cassel <cassel@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>, Ja Mozart <zhangtao.ma@rock-chips.com>,
 Bjorn Helgaas <bhelgaas@google.com>, Manivannan Sadhasivam <mani@kernel.org>
Subject: Re: [PATCH] PCI: dw-rockchip: Configure RC port BDF from root bus
 number
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
References: <20261217040639.1249723-1-shawn.lin@rock-chips.com>
 <b12e8475-026c-46ec-a26b-9f36d75ead07@oss.qualcomm.com>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <b12e8475-026c-46ec-a26b-9f36d75ead07@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa282b3e64103a4kunma11d72cd88425
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZGU9OTVZIGRhCT0lISE
	hMTR5WFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUJCSU5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=ZBPunm0/c/ignJl8yGEgstYlZEml620PWqYnKeM0Tyoo8UYU0JEvOhx9Ur3nVuOQXiMLNmGVQwWOYRk+wt1IbSxqo+/KxfT36AYoZXvJUqQaxaB7ANgpMvVn+/XEkFT7ZLQXxUxT/A4nC6OoG2wpW7wBEhmfCJwS8uvq08SjRtA=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=/NiYOqX/g87yJz5xZ+dL/R+574p640SHieyO2aVYpvQ=;
	h=date:mime-version:subject:message-id:from;

在 2026/12/17 星期四 12:57, Krishna Chaitanya Chundru 写道:
> 
> 
> On 12/17/2026 9:36 AM, Shawn Lin wrote:
>> According to the Synopsys DWC PCIe databook, section 3.1.1 "Bus and
>> Device Number":
>>
>>    For Downstream Ports, you must configure the bus and device number
>>    using the app_bus_num and app_dev_num input signals to set the bus
>>    and device number respectively, in the Requester ID.  The
>>    PL_APP_BUS_DEV_NUM_STATUS register reflects the value of the bus and
>>    device number configured by your application.
>>
>> The RC port's Requester ID comes from PCIE_CLIENT_PORT_BDF (app_bus_dev
>> and app_dev_num), which resets to bus 0 and device 0.  If the root bus
>> is assigned a non-zero bus number, the port's Requester ID no longer
>> matches the BDF of the root bus.
>>
>> Program PCIE_CLIENT_PORT_BDF with the root bus number taken from the
>> DT bus-range resource and device number 0 before starting the link.
>> The register's upper 16 bits are per-bit write enables, handled by
>> FIELD_PREP_WM16().
>>
>> Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
>> ---
>>
>>   drivers/pci/controller/dwc/pcie-dw-rockchip.c | 26 +++++++++++++++++++
>>   1 file changed, 26 insertions(+)
>>
>> diff --git a/drivers/pci/controller/dwc/pcie-dw-rockchip.c b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
>> index a5364c51a526..03501a70750a 100644
>> --- a/drivers/pci/controller/dwc/pcie-dw-rockchip.c
>> +++ b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
>> @@ -81,6 +81,11 @@
>>   #define PCIE_CLIENT_MSG_GEN		0x34
>>   #define  PME_TURN_OFF			FIELD_PREP_WM16(BIT(4), 1)
>>   
>> +/* Port Requester ID (BDF) Register */
>> +#define PCIE_CLIENT_PORT_BDF		0x0280
>> +#define  PCIE_CLIENT_BDF_BUS_MASK	GENMASK(15, 8)
>> +#define  PCIE_CLIENT_BDF_DEV_MASK	GENMASK(7, 3)
>> +
>>   /* RASDES TBA information */
>>   #define PCIE_CLIENT_CDM_RASDES_TBA_INFO_CMN	0x154
>>   #define  PCIE_CLIENT_CDM_RASDES_TBA_L1_1	BIT(4)
>> @@ -149,6 +154,17 @@ static void rockchip_pcie_writel_apb(struct rockchip_pcie *rockchip, u32 val,
>>   	writel_relaxed(val, rockchip->apb_base + reg);
>>   }
>>   
>> +static void rockchip_pcie_set_port_bdf(struct rockchip_pcie *rockchip,
>> +				       u8 bus, u8 dev)
>> +{
>> +	u32 val;
>> +
>> +	val = FIELD_PREP_WM16(PCIE_CLIENT_BDF_BUS_MASK, bus) |
>> +	      FIELD_PREP_WM16(PCIE_CLIENT_BDF_DEV_MASK, dev);
> As you are hard cording dev to 0x0 always no need to have FIELD_PREP here.
> 

It makes sense, will remove dev argument together.

Thanks.

> - Krishna Chaitanya.
>> +
>> +	rockchip_pcie_writel_apb(rockchip, val, PCIE_CLIENT_PORT_BDF);
>> +}
>> +
>>   static void rockchip_pcie_intx_handler(struct irq_desc *desc)
>>   {
>>   	struct irq_chip *chip = irq_desc_get_chip(desc);
>> @@ -445,9 +461,19 @@ static void rockchip_pcie_stop_link(struct dw_pcie *pci)
>>   static int rockchip_pcie_host_init(struct dw_pcie_rp *pp)
>>   {
>>   	struct dw_pcie *pci = to_dw_pcie_from_pp(pp);
>> +	struct rockchip_pcie *rockchip = to_rockchip_pcie(pci);
>> +	struct resource_entry *bus;
>> +	u8 bus_num = 0;
>>   
>>   	pci->dbi_base2 = pci->dbi_base + PCIE_TYPE0_HDR_DBI2_OFFSET;
>>   
>> +	/* Configure the RC port Requester ID from the root bus number */
>> +	bus = resource_list_first_type(&pp->bridge->windows, IORESOURCE_BUS);
>> +	if (bus)
>> +		bus_num = (u8)bus->res->start;
>> +
>> +	rockchip_pcie_set_port_bdf(rockchip, bus_num, 0);
>> +
>>   	rockchip_pcie_configure_l1ss(pci);
>>   	rockchip_pcie_enable_l0s(pci);
>>   	pp->bridge->reset_root_port = rockchip_pcie_rc_reset_root_port;
> 
> 

