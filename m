Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411547;
	b=297rdIyX09PkawNRqNxZ/EzrqYNrQfCne0RUA9MqimFHt4T+c0fDo68RR9ehnorNR6Wu
	 o80MdK/UvCN2Vo0FSwN/nw+6KIiPHFV82TmZj8uzX0X4P8v2IpcFVDV78YPsBKPN8Bw62
	 pSazq/iKbZBzm96lKXoUCBqKA5ag3wJja3nq5e7IqZn/z3rt/CRFWhunx4sGvfiSTeNPw
	 pjy6ySCRBa7kZN2Ee627uEqo3paUaKH0vr0YsCPmlFMTp2Nlcn1QBBAjXbV1ov3G5pxCE
	 WFoxgxI6AAqQcOT9afihIG3AD07k5+LmBohbx4W1Bo9qe7lIuE67LCV4kR/O0+ccl3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411547;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=A/MWqnUwmHPT5t9yde1CNmbZgufnkLHRfkLEV63oVNM=;
	b=2mCAD1uVgJqCEk3khtgo3VGRnlt+rx3hN2XucQSF72+y8RoLFYG2p7N3pkfj0gzPAJko
	 lxDunJ7y1jlWmjXJiWlKWKjnhJdIFq0cWvoDuiCVOP8KJMYWzPG7w7sYi26x8i1AJVWX4
	 TSBnTWJBtJlFvyDMqz/sFoH5nV1uUDucqIGQHt+uuXdcc1N9igIxjUycSUGrzPar2KbQ1
	 VC1JQjCwGkg5O+0LdhefhAB9zowseYtqcLhLi9zOGPrxtnSPlylcHDQNmkyWggtcAbhzQ
	 B8IwYeYwP7vG+3g2u26cdtLFI8EJs1SpCPBmhGouSMIxyMczqVa9Z6R+yP3GYpRrHnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="a4INce/5";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lspg2cWb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 918DF606A31F
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 08:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 918DF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a4INce/5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lspg2cWb
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BIiM1559537
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 08:59:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A/MWqnUwmHPT5t9yde1CNmbZgufnkLHRfkLEV63oVNM=; b=a4INce/5U/gmFP2A
	fG/iMwFooxZ6co6m12tMKR156W7sbTE4aPjH8LeTVeyphMkkMUzNWgDQuhytWf8Z
	DZlEzDBo/uDucPEdW8XDWIPiYQ8XadXGu8t1NknVc+NYE8BUTasqO1HzU2ag+uwY
	0ayw1gZEA40LyG/iN/7efWleEVIOihJUJAVcCg849ooq+ZsetZA6PB1hApAS/1kc
	Rs0OUrvYQaQls0V2gpOUJLawNhiTzWKAw96WxzzF3LitS2dOHSTRaeYSrbU0OG/P
	D1JAE8XU3OmkW9kD3HaNKF0h3gC4fU/VkpdJA0laLjlMoLV4I9yB5/leDENGmdRX
	dQIOXA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjhfy4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 08:59:05 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso1802368a91.2
        for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 00:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797411545; x=1798016345; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A/MWqnUwmHPT5t9yde1CNmbZgufnkLHRfkLEV63oVNM=;
        b=Lspg2cWb/KJ2T35CrEYGiSNnVK9rQfnNmlrHrJDIoU3pAkN//MBMe3caVK+wmXWnea
         zmFppq10GqyV12gXrSSFbbxy1YY67P4NLLuFEdxGvK/1Hm4DW0wc3nGuS2W/veLEsBP0
         ZoSG6Ga76/KKCXdWuPu00qwtCg795r1TruR6vDII30/sc3iNdB5coiHBWuYxxJRap3PV
         HT5p6QCWqS32dGBkjm6waApZ3D8LHvIpCE8oCV+GMMjVoqgLjjRHovSKVdNTqJpv4adq
         nI67lJzvsUwlZeRkVkKK3EBhgH4CBoD8ecDQZxMRdT9EDNCkwkooQNKrPSpVLMSMYU18
         t62Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411545; x=1798016345;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A/MWqnUwmHPT5t9yde1CNmbZgufnkLHRfkLEV63oVNM=;
        b=0Dbzeoff04KR/YHhqEoRY7K1gu765pWayeSgQ8F7pJ1Rxh2Vth/hvfzGkdI9NqkKW3
         KpKIxEc9XuMTIPKUZACDnq59HoSq2/fmRwBPsQ5400lpetu4rx9uL2Vlnl7eqlHIjNqH
         kxQ6zCj85QJ5lQ6jE9apmwpL/DBnpzwLQw9ZOYrQRD1/43kNh1vKRRjghD/+b3bNJWXR
         9/CEkYwI2yOA2kl1zSVWiCS0eVE/b1K1alzDH5dhODfZpWlPQvMiH8c3JPf9Wyc9Th3e
         dh+ptI9VmfNBk7QIspaZTFo8ejhhnNeCqXUKD+CKEQ5d3hCt3XoUnMlmtw/wqavjqI8i
         y5tg==
X-Gm-Message-State: AB4q+uGHDgUoPzUFWrzxSA4Dn6pSeKZMhqsYwS38G7BUryeBOB66q6CR
	5QoJJ9/1VvYqAYF+XHa67X2OoPHk+GzY9tZHsujiT0CkrkMpupc8iUYt6MRey929M7e9ezvkd/4
	xhdXNKPHc3Pmo/Q6knRAHbvl26y20QFqgpTr7xZNJ9zQOlZUwhsMB7VId+wLyR2c=
X-Gm-Gg: AZFdTZcReKjgIYxa5NrdDgZThyXp1EdWj0fM0hjK+A+BcqpAG/bumGA7CQgbNdRGqwq
	l/2tBdQis0FLOPD4XkX5LCF3B31SHnkRmUtBL/AmE8RrF0e2RZHoZRXBgnoKVEbROQDp9I2lvRo
	++h90Z4A5VHWGpgOh7VX8C5aUU1PGdSQ/NdBMwI7QzbBLn1B+UgTm4/aV2jFpLGttNcdV9NpHw5
	4iy4RJe0inEHdWxJtTSdyB8YoAmetd+r5jVLH7+ID/Bq/8pSJIiPEv5fw0siLx9tElNsJr2NKzq
	gut/6GRnpwBmBqHn03D3Y8Dj5Udid+tjGUQmrXBKx7aeemlMls/pNOAjlamgKBLHT4vclM3WQgM
	9eR2NyOw4I+KH4O8DEygRGuVIVCxsa/Viv5EBWIgoEOGem7F0RMq9mglCwNLA/03D0GP1Bmj3kP
	Xycl7Pd+4U3UxL5/C3vQ==
X-Received: by 2002:a17:90b:2810:b0:3b9:a25:a2f7 with SMTP id 98e67ed59e1d1-3b946194975mr1581041a91.38.1797411544764;
        Wed, 16 Dec 2026 00:59:04 -0800 (PST)
X-Received: by 2002:a17:90b:2810:b0:3b9:a25:a2f7 with SMTP id 98e67ed59e1d1-3b946194975mr1581014a91.38.1797411544166;
        Wed, 16 Dec 2026 00:59:04 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2b51sm4580800b3a.28.2026.12.16.00.58.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 00:59:03 -0800 (PST)
Message-ID: <32a9f47d-137e-4054-a849-daef1397014e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:28:57 +0530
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
Subject: Re: [PATCH v2 2/2] PCI: meson: Add system suspend/resume support
To: iav@iav.lv, Yue Wang <yue.wang@Amlogic.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Andrew Murray <amurray@thegoodpenguin.co.uk>
Cc: linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv>
 <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: I_MYn7M6Wylhv5HutTgnO95WQrbgr722
X-Proofpoint-ORIG-GUID: I_MYn7M6Wylhv5HutTgnO95WQrbgr722
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNSBTYWx0ZWRfX7CCIiPR+K+jm
 kjv0XZzhnfoeDniU8eR2sSmJKTNMwXTEcdG1NWDvAWwrxpNgBc1D9Z5bMNk5UOxc4AcqcAd84AQ
 dyLljqsiv1lGUOXq18PGMo8rDhxqjbM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNSBTYWx0ZWRfX7ssxmhyRD54g
 LOS3swPmUhCY3dpww9X6ADfgMdHFyqnJM1FOIfm8YQN68KkX5uKFbctWufGcrwyEUUYhAvvBX/+
 v/42jtrZpzA3dztfQzymEGisIKyT3dNoA2BUPyOZppXMZ40GflcHAMzMb6OySfwzHHGTnJApQLw
 umq4OLGBKBOhuQXqXTSAmm47HWUHytzOrxvOxxhYXfiSo78a7abUlI1omcW++GTRyfDZBuV+hfh
 voGkapYaxCGrGQ6oSFq28HL3DqDt9LDANhtM3lKnZ9++BLlsrcGNtp4XxcN0LUTkEq/fo4J/RkL
 6JWgZO/xE5/2EvEs03BLiiSpFG74pS+gFV1zRUI9VWSuoI6tHSSitb6MqyFVJr3t1ZZf4WFn0pb
 6CIOj+EXqeZ7n3MJHrEUpvD1nIr2cF4g+V6owDDxVBlHyQbENlDHRYFpNB5MYyipR9zqw0mLose
 SuTQBPsTa42fSJmkF8A==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b2252d9 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=wkeGY2_SnpJRKNgFY54A:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160035



On 12/12/2026 1:07 AM, Igor Velkov via B4 Relay wrote:
> From: Igor Velkov <iav@iav.lv>
>
> On SM1 the controller sits in the PCIE power domain, which genpd
> switches off in the noirq suspend phase.  The driver has no PM
> callbacks, so the controller comes back unprogrammed and the first
> config access to the Root Port after resume hangs the CPU.  On
> ODROID-HC4 (ASM1061 SATA behind the port) s2idle never returns
If genpd is powering off then you can use GENPD_FLAG_ALWAYS_ON on that power
domain.

- Krishna Chaitanya.
> .
>
> Add noirq PM callbacks that call dw_pcie_suspend_noirq() and
> dw_pcie_resume_noirq(): suspend broadcasts PME_Turn_Off and waits for
> L2 if the link is up, then calls .deinit; resume calls .init, programs
> the Root Complex, MSI and iATU registers and restarts the link.
>
> Set suspend_poweroff when the controller has a power domain, as on SM1,
> so that suspend enters L2 even when D3cold is not possible.  Without one
> (G12A, G12B, AXG) the generic code keeps the link up unless D3cold is
> possible, and otherwise runs the same sequence; neither case is tested
> there.
>
> Send PME_Turn_Off through the apps_pm_xmt_turnoff bit of PCIE_CFG0
> in a .pme_turn_off callback, so that no outbound iATU window is needed
> for the Msg TLP.  Bit 12 is apps_pm_xmt_turnoff in the description of
> this wrapper in the Amlogic A311D (G12B) datasheet, where bit 7 is the
> app_ltssm_enable the driver already uses.  I have not checked AXG.
>
> Fixes: 1f8607d59763 ("arm64: dts: meson-g12a: Add PCIe node")
> Signed-off-by: Igor Velkov <iav@iav.lv>
> ---
>  drivers/pci/controller/dwc/pci-meson.c | 37 ++++++++++++++++++++++++++++++++++
>  1 file changed, 37 insertions(+)
>
> diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/controller/dwc/pci-meson.c
> index 627470c83bb5..5de3833ab553 100644
> --- a/drivers/pci/controller/dwc/pci-meson.c
> +++ b/drivers/pci/controller/dwc/pci-meson.c
> @@ -9,6 +9,7 @@
>  #include <linux/clk.h>
>  #include <linux/delay.h>
>  #include <linux/gpio/consumer.h>
> +#include <linux/of.h>
>  #include <linux/pci.h>
>  #include <linux/platform_device.h>
>  #include <linux/reset.h>
> @@ -27,6 +28,7 @@
>  /* PCIe specific config registers */
>  #define PCIE_CFG0			0x0
>  #define APP_LTSSM_ENABLE		BIT(7)
> +#define APPS_PM_XMT_TURNOFF		BIT(12)
>  
>  #define PCIE_CFG_STATUS12		0x30
>  #define IS_SMLH_LINK_UP(x)		((x) & (1 << 6))
> @@ -401,9 +403,22 @@ static void meson_pcie_host_deinit(struct dw_pcie_rp *pp)
>  	meson_pcie_power_off(mp);
>  }
>  
> +static int meson_pcie_pme_turn_off(struct dw_pcie_rp *pp)
> +{
> +	struct meson_pcie *mp = to_meson_pcie(to_dw_pcie_from_pp(pp));
> +	u32 val;
> +
> +	val = meson_cfg_readl(mp, PCIE_CFG0);
> +	meson_cfg_writel(mp, val | APPS_PM_XMT_TURNOFF, PCIE_CFG0);
> +	meson_cfg_writel(mp, val, PCIE_CFG0);
> +
> +	return 0;
> +}
> +
>  static const struct dw_pcie_host_ops meson_pcie_host_ops = {
>  	.init = meson_pcie_host_init,
>  	.deinit = meson_pcie_host_deinit,
> +	.pme_turn_off = meson_pcie_pme_turn_off,
>  };
>  
>  static const struct dw_pcie_ops dw_pcie_ops = {
> @@ -429,6 +444,10 @@ static int meson_pcie_probe(struct platform_device *pdev)
>  	pci->pp.ops = &meson_pcie_host_ops;
>  	pci->num_lanes = 1;
>  
> +	/* Genpd switches the controller's power domain off in suspend */
> +	pci->pp.suspend_poweroff = of_property_present(dev->of_node,
> +						       "power-domains");
> +
>  	mp->phy = devm_phy_get(dev, "pcie");
>  	if (IS_ERR(mp->phy)) {
>  		dev_err(dev, "get phy failed, %pe\n", mp->phy);
> @@ -477,6 +496,23 @@ static void meson_pcie_remove(struct platform_device *pdev)
>  	dw_pcie_host_deinit(&mp->pci.pp);
>  }
>  
> +static int meson_pcie_suspend_noirq(struct device *dev)
> +{
> +	struct meson_pcie *mp = dev_get_drvdata(dev);
> +
> +	return dw_pcie_suspend_noirq(&mp->pci, false);
> +}
> +
> +static int meson_pcie_resume_noirq(struct device *dev)
> +{
> +	struct meson_pcie *mp = dev_get_drvdata(dev);
> +
> +	return dw_pcie_resume_noirq(&mp->pci);
> +}
> +
> +static DEFINE_NOIRQ_DEV_PM_OPS(meson_pcie_pm_ops, meson_pcie_suspend_noirq,
> +			       meson_pcie_resume_noirq);
> +
>  static const struct of_device_id meson_pcie_of_match[] = {
>  	{
>  		.compatible = "amlogic,axg-pcie",
> @@ -494,6 +530,7 @@ static struct platform_driver meson_pcie_driver = {
>  	.driver = {
>  		.name = "meson-pcie",
>  		.of_match_table = meson_pcie_of_match,
> +		.pm = pm_sleep_ptr(&meson_pcie_pm_ops),
>  	},
>  };
>  
>

