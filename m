Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683440;
	b=2VSvSxIYT2o+DvLcC37w0bibNV6+pr+MYxD6FuanVpferDey7sA6zNqpvCg1ntk9ipzJ
	 KnSZ0sF52CC4LG1yuqcRlkx06po8Ci52QG4/Hhx3Fxgv+fqPicVjLdW/eGVwD3iRN8g74
	 zfzhT4sOPOh6Ouibqpn3r9l5M6fnwpRpvrJYzrrcurk7CwWaZbScwR1rM0d32bdwH8V5f
	 KUoPPJ3bovpV5m5E+fLi9vNG+H0Gy+oO+khm7+K4wmUdd2toFKpXsPMRETXvs6hrjAV/L
	 wlSoGudG0w6+1nm0qZcwuAMXIEEHsJY8p/eHEmNnOdr+r1bAqLeL0tWBFSgqZFQmybQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=6quJkshfgBqBMo8uw262P7qDoIfprpncVJhQUW9/aNY=;
	b=PqRFr7voI8gAWpPVwdmAcseZqSsV11ASFTFvlQy4Zn6jXtxnr99CApc9Hd9lNBxPEqEe
	 bzUWf9sy5ffQA6HaicdeO0d47J05P8vZZw53Ojr7a+MjCasVv6grzU7t6Sv0AKYBENYOR
	 c+8EZITgHieY1gVYaioKZQm1TrKn4mSCAQKvTm6xy/ylnAxW4N43aFtlHSJxpDq19uo4x
	 lCLNiGOK/gNiPlm3XNG5xExlvNHCLooX8tcFYKPqgIITvm9ZH48eVxudrSo4uV2cHe7w5
	 bdiQACK/CPxjyKl0ijVhpkPW25cLNw8D/2oBbHQIyUY3V9Jv6LZp1NvuRyHzK177kjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l4pzwlox;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F429606A31D
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 22:44:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F429606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l4pzwlox
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so1943167a91.2
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 14:44:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796683440; x=1797288240; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6quJkshfgBqBMo8uw262P7qDoIfprpncVJhQUW9/aNY=;
        b=l4pzwloxXKXvGXjZv0+bAxHUfI4psEd+mjMkXuqAXWhpQHk8CD/Gj6rpoy8u/tRp78
         lnRhXo9U4PJAHVMhTw/XdEzKQnrzbmQbmSMlNFupJBV1nzPiBnZ+EJkPRYCFS2rt4Qx8
         8YHJ7BoRxsRmXfiX/cGAmh/7Nv29EJQix3Wu2Xjnra5Ze3gL3VWwFZQ40OPCB1aIvtlY
         PhKmikP/0ipSAN4oaExU5C3LLi3rzZOA0d6ybr5X+hJ+tv9XNVp0cftdgmbHzlJr90lQ
         mcGPMPEdKrmJiggqD9MHqaIsvVZbS3rwSfjXh+Z8a0Kbw5mBZiMXIt+3ICt51/7WdVL8
         lpWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683440; x=1797288240;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6quJkshfgBqBMo8uw262P7qDoIfprpncVJhQUW9/aNY=;
        b=Tg7b1Ab+TLh8k+JeeAuqEJhFyvLFCCsF8puPE66Avp6XRYwJvWWoMbMAZFnt+cLoqM
         bNxnVDdopMf6ZxEpE98H64EhPQUFraMFOruUdNRhkhDbD+AzQXbb6p9DrzBOKQN45K/f
         zoDgiKFhujkmwIxX2Lm19AfjmFrMTbFfIBJaEiNhW8FRUD4hoYnFK1nhLBi9VgrL54AK
         ZWZkCs825uHKLf+lYUkcHHrxfTrjS1VuJZBpKPHZOC7jGr4QSeVIz0Uw8i8bsQ/ySL0d
         vnfvYxtz0mjH2mowGL4MSd9wMhgLQg40QAaScIO7azbYmeDhS8+fKIeY4yTgFIrH+w+t
         IttQ==
X-Gm-Message-State: AB4q+uF+F5kB0cWcfkYPuxLVcL5tQNg1BnNjE9U3Rxjpf0nYzrffzmvd
	Fhkyfqz+vVJ1LqTb9kaEgb1OgjZrt3m0fqxPEi3TREQl1lNpU6CFUiT9
X-Gm-Gg: AZFdTZfJt6QptXwi4a2gteLeiTeDw9hboKmLuzrgYTyY6fCXEz7Afzd7BfuyoMn7mYa
	8i05Qhy17itfUMWGOdEmDYLSpj0a92kY6sGmVzaTQpXsMfKgpAZjceIrp/Fb5NeEfqMD0gXidih
	oNZOXiuECbfpwgvuB1g/YwYyFgA26ROO9Gm6FdE0eokOc6wDRu99HrHsCv/9i8hP5X87qSTarm7
	PmjpezQjJeC3w1oqaSjm29rFSKFItkGQ7/Q9bqAhlqhQah3i8QU93T6d1XlMukqXwFlZFcbepV2
	VNNQoe7Cx3nAkzUyaMypJIFE7ir3HXU0L0hjLTy1G6w+/mvyjLJdaJBq68/3E0uYFiXkmISxPUI
	FRFV/WeLSG0VN1azG2WZknTYY1y++QhpTAp6JL8D9sMt/mXaqsQk3/09y/uVYmr/qQv+2ZU8WrC
	byIaYNwWPKAtfJMHeyxgkLOY2HF8R+H/SxvpqU8VCO7ushwI7Uj0G1XiSwWid4KVstr5Bv2wFKz
	Asx1j+/8nVxcl6ZWmwmvMMEwLmzOxoFe7NTRngtD3Ra1lOPzDniyEfyDX8a2dsU3Evza5ipGisA
	QdFNVWcf/ez9F9CLP/P6ne2LWL8=
X-Received: by 2002:a17:90b:2742:b0:3b4:22d:e066 with SMTP id 98e67ed59e1d1-3b5e0539de3mr10735493a91.5.1796683439663;
        Mon, 07 Dec 2026 14:43:59 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f26daf8sm246457a91.0.2026.12.07.14.43.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:43:59 -0800 (PST)
Date: Tue, 8 Dec 2026 06:43:49 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, 
	Inochi Amaoto <inochiama@gmail.com>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
	Yixun Lan <dlan@gentoo.org>, Longbin Li <looong.bin@gmail.com>, 
	Aurelien Jarno <aurelien@aurel32.net>, Jingoo Han <jingoohan1@gmail.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Frank Li <Frank.Li@nxp.com>, Sherry Sun <sherry.sun@nxp.com>, 
	Niklas Cassel <cassel@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Marek Vasut <marek.vasut+renesas@mailbox.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	LECOINTRE Philippe <philippe.lecointre@thalesgroup.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Xincheng Zhang <zhangxincheng@ultrarisc.com>, Randolph Lin <randolph@andestech.com>, 
	Senchuan Zhang <zhangsenchuan@eswincomputing.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Vladimir Oltean <vladimir.oltean@nxp.com>, Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
	Pengpeng Hou <pengpeng@iscas.ac.cn>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, Gustavo Pimentel <gustavo.pimentel@synopsys.com>, 
	Alex Elder <elder@riscstar.com>, Sarah Emery <sarah.emery@canonical.com>, 
	Emil Renner Berthing <emil.renner.berthing@canonical.com>
Subject: Re: [PATCH v8 6/6] PCI: spacemit-k1: Add Spacemit K3 PCIe host
 controller support
Message-ID: <axcznXjFmOUU4OAr@inochi.infowork>
References: <20261125041523.242588-1-inochiama@gmail.com>
 <20261125041523.242588-7-inochiama@gmail.com>
 <b57c0048-ee09-488e-a918-fdaf9bc4aef3@canonical.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b57c0048-ee09-488e-a918-fdaf9bc4aef3@canonical.com>

On Mon, Dec 07, 2026 at 10:03:34PM +0100, Heinrich Schuchardt wrote:
> On 11/25/26 05:15, Inochi Amaoto wrote:
> > The PCIe controller on Spacemit K3 is almost a standard Synopsys
> > DesignWare PCIe IP with extra link and reset control. Unlike
> > the PCIe controller on K1, this controller supports external MSI
> > interrupt controller and can use multiple PHYs at the same time.
> > 
> > For PCIe controller on Spacemit K3, each controller can have
> > multiple phys for many lanes in one port. Each phy can provide
> > 1/2 lanes, depends on the APMU configuration. This driver does
> > not care about the APMU configuration and only consume the phy
> > phandles in the device tree.
> 
> Hello Inochi,
> 
> You leave the APMU configuration as a fixed value in the device tree
> (spacemit,apmu on the combo PHY). I think the best configuration can
> be inferred by reading a GPIO. SpacemiT's own software does that for
> the K3 generically: the vendor kernel has optional spacemit,bifurcation
> and spacemit,device-detect GPIO properties on the PCIe ports, EDK II
> has a DeviceDetectGpio per port, and U-Boot has spacemit,device-detect.
> A board only has to wire the GPIO.
> 

Hi Heinrich,

Setting APMU to a fixed value is the thing that provides a fixed
PHY topology for PCIe driver. Actually, deciding this topology
is not the responsibility for the PCIe driver but the one for the
PHY.

So this is the question is, since the PHY is designed to handle this,
the design of vendor kernel that uses the GPIO detector in PCIe driver
is a mixed and weird way. So even in a early stage, this function is
dropped for both PCIe driver and PHY driver to keep the implementation
clean.

As a result, I think it should be the function for the U-boot, or
mostly the responsibility of UEFI firmware. I think dlan may have a
right to push the vendor for such an improvement. And this is more
like the modern system like x86 PC. both of them are handled by the
UEFI firmware, not the kernel.

Regards,
Inochi

> The K3 Pico-ITX is an example. It has an M.2 M-key 2280 slot and an M.2
> B-key 2242/2230 slot. Two lane switches (U22, U26) route SoC phy1
> either to M-key lanes 2/3 or to the B-key socket. Their select is the
> net MUX_SEL33. It is pulled up by SR141 and goes to B-key pin 21, CFG0,
> so it changes when a B-key module is inserted. The table on the same
> sheet lists MUX_SEL 1 as M-key x4 and MUX_SEL 0 as M-key x2 plus B-key
> x2. MUX_SEL33 also drives the gate of Q1 (2N7002K), which inverts it.
> Its drain is the net MUX_CPU_M2B2, pulled up to MAIN_VCC1V8 by SR43,
> which goes to the SoC pad GPIO[4]_89 (gpiochip2 line 25). That pad
> reads high when a B-key module is present and low when the socket is
> empty. That single read tells which layout to use: low means
> spacemit,apmu = 0x11 (Port A x4, no Port B), high means 0x19
> (Port A x2 plus Port B x2).
> 
> These are my results with Ubuntu's 7.3.0-10-generic kernel which is
> based on a prior version of this series.
> 
>   M-key   B-key   GPIO   apmu   result
>   ------  ------  -----  -----  ----------------------------------
>   970EVO  -       low    0x11   drive on Port A, link x4
>   970EVO  -       low    0x19   Port A "Device not found", drive
>                                 on Port B
>   -       SN520   high   0x11   drive on Port A, link x2
>   -       SN520   high   0x19   Port A "Device not found", drive
>                                 on Port B, link x2
>   970EVO  SN520   high   0x11   only the SN520 enumerates
>   970EVO  SN520   high   0x19   both enumerate, x2 each
> 
> GPIO is the level of GPIO[4]_89 (net MUX_CPU_M2B2, gpiochip2 line 25).
> 970EVO is a Samsung 970 EVO 2280, SN520 is a WD SN520 2242.
> 
> The firmware does not help to set the value. SpacemiT's EDK II and
> U-Boot both implement EFI_DT_FIXUP_PROTOCOL, but don't update
> PCIe nodes.
> 
> I guess the bifurcation logic should be implemented in a follow up series.
> 
> Best regards
> 
> Heinrich
> 
> > 
> > Add driver to support PCIe controller on Spacemit K3 PCIe.
> > 
> > Link: https://spacemit.com/community/document/info?lang=en&nodepath=hardware/key_stone/k3/k3_docs/k3_usermanual/14_connectivity/pcie.md
> > Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
> > Tested-by: Aurelien Jarno <aurelien@aurel32.net>
> > Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
> > ---
> >   drivers/pci/controller/dwc/Kconfig            |   4 +-
> >   drivers/pci/controller/dwc/pcie-spacemit-k1.c | 137 ++++++++++++++++++
> >   2 files changed, 139 insertions(+), 2 deletions(-)
> > 
> > diff --git a/drivers/pci/controller/dwc/Kconfig b/drivers/pci/controller/dwc/Kconfig
> > index 0a0d56fcf0ac..b936672fa306 100644
> > --- a/drivers/pci/controller/dwc/Kconfig
> > +++ b/drivers/pci/controller/dwc/Kconfig
> > @@ -443,7 +443,7 @@ config PCIE_SOPHGO_DW
> >   	  Sophgo SoCs.
> >   config PCIE_SPACEMIT_K1
> > -	tristate "SpacemiT K1 PCIe controller (host mode)"
> > +	tristate "SpacemiT PCIe controller (host mode)"
> >   	depends on ARCH_SPACEMIT || COMPILE_TEST
> >   	depends on HAS_IOMEM
> >   	select PCIE_DW_HOST
> > @@ -451,7 +451,7 @@ config PCIE_SPACEMIT_K1
> >   	default ARCH_SPACEMIT
> >   	help
> >   	  Enables support for the DesignWare based PCIe controller in
> > -	  the SpacemiT K1 SoC operating in host mode.  Three controllers
> > +	  the SpacemiT SoC operating in host mode. Three controllers
> >   	  are available on the K1 SoC; the first of these shares a PHY
> >   	  with a USB 3.0 host controller (one or the other can be used).
> > diff --git a/drivers/pci/controller/dwc/pcie-spacemit-k1.c b/drivers/pci/controller/dwc/pcie-spacemit-k1.c
> > index f20c74eca73e..9fd0c946bc59 100644
> > --- a/drivers/pci/controller/dwc/pcie-spacemit-k1.c
> > +++ b/drivers/pci/controller/dwc/pcie-spacemit-k1.c
> > @@ -31,8 +31,18 @@
> >   #define SMLH_LINK_UP			BIT(1)
> >   #define RDLH_LINK_UP			BIT(12)
> > +#define INTR_STATUS				0x0010
> > +
> >   #define INTR_ENABLE				0x0014
> >   #define MSI_CTRL_INT			BIT(11)
> > +#define RDLH_LINK_UP_INT		BIT(20)
> > +
> > +#define K3_PHY_AHB_IRQSTATUS_INTX		0x0008
> > +
> > +#define K3_ADDR_INTR_STATUS1			0x0018
> > +
> > +#define K3_CACHE_MSTR_AWCACHE_MODE	GENMASK(14, 11)
> > +#define K3_CACHE_MSTR_AWCACHE_BEHAVIOR	0xf
> >   /* Some controls require APMU regmap access */
> >   #define SYSCON_APMU			"spacemit,apmu"
> > @@ -47,6 +57,9 @@
> >   #define PCIE_CONTROL_LOGIC			0x0004
> >   #define PCIE_SOFT_RESET			BIT(0)
> > +#define PCIE_PERSTN_OE			BIT(24)
> > +#define PCIE_PERSTN_OUT			BIT(25)
> > +#define PCIE_IGNORE_PERSTN		BIT(31)
> >   struct k1_pcie;
> > @@ -318,6 +331,121 @@ static int k1_pcie_parse_port(struct k1_pcie *k1)
> >   	return ret;
> >   }
> > +static int k3_pcie_init(struct dw_pcie_rp *pp)
> > +{
> > +	struct dw_pcie *pci = to_dw_pcie_from_pp(pp);
> > +	struct k1_pcie *k1 = to_k1_pcie(pci);
> > +	u32 reset_ctrl = k1->pmu_off + PCIE_CLK_RESET_CONTROL;
> > +	u32 val;
> > +	int ret;
> > +
> > +	regmap_clear_bits(k1->pmu, reset_ctrl, LTSSM_EN);
> > +
> > +	k1_pcie_toggle_soft_reset(k1);
> > +
> > +	/* K3: Set IGNORE_PERSTN and drive PERSTN_OE high (assert reset) */
> > +	regmap_update_bits(k1->pmu, k1->pmu_off + PCIE_CONTROL_LOGIC,
> > +			   PCIE_IGNORE_PERSTN | PCIE_PERSTN_OE |
> > +			   PCIE_PERSTN_OUT,
> > +			   PCIE_IGNORE_PERSTN | PCIE_PERSTN_OE);
> > +
> > +	ret = k1_pcie_enable_resources(k1);
> > +	if (ret)
> > +		goto failed_resources;
> > +
> > +	regmap_set_bits(k1->pmu, reset_ctrl, PCIE_AUX_PWR_DET);
> > +	regmap_clear_bits(k1->pmu, reset_ctrl, APP_HOLD_PHY_RST);
> > +
> > +	ret = phy_bulk_init(k1->phy_count, k1->phys);
> > +	if (ret)
> > +		goto failed_phy_init;
> > +
> > +	ret = phy_bulk_power_on(k1->phy_count, k1->phys);
> > +	if (ret)
> > +		goto failed_phy_power_on;
> > +
> > +	msleep(PCIE_T_PVPERL_MS);
> > +
> > +	regmap_set_bits(k1->pmu, k1->pmu_off + PCIE_CONTROL_LOGIC,
> > +			PCIE_PERSTN_OUT | PCIE_PERSTN_OE);
> > +
> > +	val = dw_pcie_readl_dbi(pci, GEN3_EQ_CTRL);
> > +	val = u32_replace_bits(val, BIT(7), GEN3_EQ_CTRL_PSET_REQ_VEC);
> > +	dw_pcie_writel_dbi(pci, GEN3_EQ_CTRL, val);
> > +
> > +	k1_pcie_set_device_id(k1);
> > +
> > +	/* Finally, as a workaround, disable ASPM L1 */
> > +	k1_pcie_disable_aspm_l1(k1);
> > +
> > +	return 0;
> > +
> > +failed_phy_power_on:
> > +	phy_bulk_exit(k1->phy_count, k1->phys);
> > +failed_phy_init:
> > +	k1_pcie_disable_resources(k1);
> > +failed_resources:
> > +	regmap_update_bits(k1->pmu, k1->pmu_off + PCIE_CONTROL_LOGIC,
> > +			   PCIE_PERSTN_OUT | PCIE_PERSTN_OE, PCIE_PERSTN_OE);
> > +
> > +	return ret;
> > +}
> > +
> > +static void k3_pcie_deinit(struct dw_pcie_rp *pp)
> > +{
> > +	struct dw_pcie *pci = to_dw_pcie_from_pp(pp);
> > +	struct k1_pcie *k1 = to_k1_pcie(pci);
> > +
> > +	/* Assert fundamental reset (drive PERST# low) */
> > +	regmap_update_bits(k1->pmu, k1->pmu_off + PCIE_CONTROL_LOGIC,
> > +			   PCIE_PERSTN_OUT | PCIE_PERSTN_OE, PCIE_PERSTN_OE);
> > +
> > +	phy_bulk_power_off(k1->phy_count, k1->phys);
> > +	phy_bulk_exit(k1->phy_count, k1->phys);
> > +
> > +	k1_pcie_disable_resources(k1);
> > +}
> > +
> > +static int k3_pcie_msi_host_init(struct dw_pcie_rp *pp)
> > +{
> > +	struct dw_pcie *pci = to_dw_pcie_from_pp(pp);
> > +	u32 val;
> > +
> > +	dw_pcie_dbi_ro_wr_en(pci);
> > +
> > +	/* For IMSIC interrupt */
> > +	val = dw_pcie_readl_dbi(pci, COHERENCY_CTRL3);
> > +	val = u32_replace_bits(val, K3_CACHE_MSTR_AWCACHE_BEHAVIOR,
> > +			       K3_CACHE_MSTR_AWCACHE_MODE);
> > +	dw_pcie_writel_dbi(pci, COHERENCY_CTRL3, val);
> > +
> > +	dw_pcie_dbi_ro_wr_dis(pci);
> > +
> > +	return 0;
> > +}
> > +
> > +static const struct dw_pcie_host_ops k3_pcie_host_ops = {
> > +	.init		= k3_pcie_init,
> > +	.deinit		= k3_pcie_deinit,
> > +	.msi_init	= k3_pcie_msi_host_init,
> > +};
> > +
> > +static int k3_pcie_parse_port(struct k1_pcie *k1)
> > +{
> > +	u32 status0, status1, status2;
> > +
> > +	/* Clear the status registers */
> > +	status0 = readl_relaxed(k1->link + K3_PHY_AHB_IRQSTATUS_INTX);
> > +	status1 = readl_relaxed(k1->link + INTR_STATUS);
> > +	status2 = readl_relaxed(k1->link + K3_ADDR_INTR_STATUS1);
> > +
> > +	writel_relaxed(status0, k1->link + K3_PHY_AHB_IRQSTATUS_INTX);
> > +	writel_relaxed(status1, k1->link + INTR_STATUS);
> > +	writel_relaxed(status2, k1->link + K3_ADDR_INTR_STATUS1);
> > +
> > +	return k1_pcie_parse_port(k1);
> > +}
> > +
> >   static int k1_pcie_probe(struct platform_device *pdev)
> >   {
> >   	const struct k1_pcie_device_data *data;
> > @@ -395,8 +523,17 @@ static const struct k1_pcie_device_data k1_pcie_device_data = {
> >   	.device_id	= PCI_DEVICE_ID_SPACEMIT_K1,
> >   };
> > +static const struct k1_pcie_device_data k3_pcie_device_data = {
> > +	.host_ops	= &k3_pcie_host_ops,
> > +	.ops		= &k1_pcie_ops,
> > +	.parse_port	= k3_pcie_parse_port,
> > +	.max_phy_count	= 6,
> > +	.device_id	= PCI_DEVICE_ID_SPACEMIT_K3,
> > +};
> > +
> >   static const struct of_device_id k1_pcie_of_match_table[] = {
> >   	{ .compatible = "spacemit,k1-pcie", .data = &k1_pcie_device_data },
> > +	{ .compatible = "spacemit,k3-pcie", .data = &k3_pcie_device_data },
> >   	{ }
> >   };
> >   MODULE_DEVICE_TABLE(of, k1_pcie_of_match_table);
> 
