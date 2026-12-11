Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994213;
	b=yZeiWvDJUGCoU9q+63sf662Y32mwlgEP7bk5q4wsCaEQoklhcSJTADLAuz/jc+z3laO0
	 fLmXD/lxZ7wzrmdN7fmwMSiGBiOjWRoOUI913U9kJF/ymbFCAxb9zP3vHQmrwffyRRbrc
	 G2sDsBQJgwStiX1px0ENxHU560V4TmmF0KgeThbKZHFIZUZ1F45ngHUdcXFSTrRro5k9/
	 C5adlCIwUw2vRhVmqbq/lH7giwhbFBMsUwTj180NbSmmQXc3q0aD0F4LbATdBlN1YAdSl
	 80gyfCrIIovId5gvEzSFJu7wXbUo1klYutzz8mt3Iboij6ajw7V9Dn0XLcOl2Opa41g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994213;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qxWLCDUbo2MMfWuK2SIi+vzl/q32EnqCUK391jiA+84=;
	b=pTwxrqSd22G5zd7JwGmP+sW5TLjvWt5xZ25HMVmBNPC0XbqCdST/9H6bQMHVq4c3+FRx
	 gJx0G+zuxSIjeh42fPipZ8ZX462JFJ6sxTwF/H7HqfSm9J8Oiuyb5ZGRu2xr2ZNNZGJ20
	 fu2IFiQ7LvixTqozRnqCd8tjYYqxOOx8Rg2xJoemmN+yfkgaUKX9FKEaIxCcwgV+sAZwO
	 KP0fVPO/5U1HGb4hz4lbUCgQlMwv4Y+yZCOeeq7+jMCJpzf0OLbRuU0qjS5TQ5P6E2tkH
	 94nGo2wMw9x7qmS1AZXo+C82SSzbfRJ6bLBtXAC6oYAd6sQGcA+A8HCD1NfSnB9XkKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AFaAo0oT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TwiHSZUa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95931606A31A
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 13:03:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95931606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AFaAo0oT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TwiHSZUa
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p8kR1473757
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 13:03:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qxWLCDUbo2MMfWuK2SIi+vzl/q32EnqCUK391jiA+84=; b=AFaAo0oTFDaOgn1e
	dLe+tC1pGyMH1jAkLvHY9yrs0xfoMf1plfZKDpcfz7Ne8jnkarFx7t7q8yEd7be7
	IeTa86NtaIPNHEkujkQrNNQdRABOKN7/IroCezT9DHzxTEgHBv1DRJUSMy+0o9Tk
	KLPQqBTUS0xteCdycos9Yswq7GmubK30+bsVNUL0Dz+PxKBiSu7jimqlV8hMfZHY
	vdy2RYKlVwCh87oRr+Z3KG4+dMmEoUALZzyEqpGUhaUjRub5qEDCTy+JozGRollg
	T20kjODih7xiRqF9ERq7uBcVkcUbRuqCtxCvZm/WwQUedkUlCaudfK50gcsKeK5X
	xDq8QA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf1b64-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 13:03:31 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso20255137.2
        for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 05:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994211; x=1797599011; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qxWLCDUbo2MMfWuK2SIi+vzl/q32EnqCUK391jiA+84=;
        b=TwiHSZUa8wjJCQq1cVQtm3f01dUOn8EEg7g2i+8S/DA11EV1uPDiHHSIGu+yo0ofgo
         qAcT+hpbDcq9eB8TMXwsD6cms+QDpW538MfQ0opMzWfgBFmHZPBXqXAk+fHCQD3c/RCk
         yGCzuNLpjD6BveAk3p2nN/0ggsF8Z/HmiNd9mJ6jzp4kl56g2JmGH7d0bLvfuUJEG1YA
         b/e8fXs3JksX3tfL5Kli18Ko1Qj6pTgjewmQptvscSAE4g3Vz2WNPtZhS0KVaAPtAprw
         1TbtKyuGe1FnHFZtxxXRcHMG5cTlprdh3PxeF9enUO7ImsGWcWYu1ILbM5i25k21UG4t
         rZJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994211; x=1797599011;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qxWLCDUbo2MMfWuK2SIi+vzl/q32EnqCUK391jiA+84=;
        b=Z5kzTeoJ4EVnGI1b6z/VMXNxRbGZlEM6MnPuKAdPQsBSsEvOiBCsgRYR2r3gVl70Ty
         ZR9l6Y0QUTPlXLDopnqxDUFlKKWhXjybLU9DKfWx2deyuju6FFQ+Vv41iN5DwkzQAYdZ
         rBh6P06dFAWDLBehl7JYl9yE4telklfTEIXqkZHaH0KI1ZpToZOAlEtrWFIpp0wOf2+z
         8eHPc3FW5bV5yGrjXoQD55P3f8We4+tvtXCvvFPRM80q/5DuPe6kMJxccAVpEWyyg4B2
         gIGdLpXKhEhQ4XPq/MU8pbtwX77CkIdCtnIv1uYOr13TUri+JcffFFuVd7f0oRpD2PxO
         1yng==
X-Forwarded-Encrypted: i=1; AL+hErE3QOkNtwqe/22ZolgqfngN884h6oJWIDwnJxYh4LZTiDSELTvWIhYehGbqXLjsEQheptdu9RasWik=@vger.kernel.org
X-Gm-Message-State: AB4q+uHry7PZyAkSRN99KQmT0J25KhTX0yRToZENGgdH3SLE7l3ZOxT0
	n41tMgiRgcuTsUn9gbNdlDNVD2IRRFezZP9wmjidvvhS6XM1h46cSe4wzrOMxus9TG7lUpMPwvf
	d6Z2IdUtkhgI2n7gwky+hwQ5IcoPAbMEZjAuMXmD18Z4Pe3fxmpYFDC7+JTNhwuE=
X-Gm-Gg: AZFdTZc6aInwibZFAQhwJOmGziKErPpzuk2gdwAncOCMcPZvs39wH2DOXi9AVxY1AIf
	f/XrNgKrLNeVNL7DWt8Glo7M+T+r2qYiG2BKoxZQX44MZPfZsh2LJoK4ec+EHZBOX5vUY8BX0p2
	E9tXX0q3BHFF4OPxD8UIBKxJp881+xc2Fje4D9dn4UheSp3ItiTY2ouTLV1CXwrLmMMvJUrmfD/
	mLJN7FfpvLCxVIZaPjHHq1qx6YnFtoErQ/gUA58OGubjaxjSLR1WJEF8WK5X5wqvxeSKexRnwTD
	hhXc1epO8fDnfMjAuv4ZL6JW6ojIppWP7WaQ+0v3LH+saR9bUQf33PcH4Ea/TRlPKIBpDMetkow
	YPfbvituKkO789PS9ePd2Ii1VKqnnvgHOBEo0ouGxuUa451hnGb1EpH3W/ickY0cghS3rvWw=
X-Received: by 2002:a05:6102:6417:b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7db7345caa1mr1229695137.3.1796994210687;
        Fri, 11 Dec 2026 05:03:30 -0800 (PST)
X-Received: by 2002:a05:6102:6417:b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7db7345caa1mr1229600137.3.1796994209890;
        Fri, 11 Dec 2026 05:03:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c160a381d9sm677849a12.24.2026.12.11.05.03.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:03:28 -0800 (PST)
Message-ID: <30ade22d-d642-4235-921e-5a83c221f765@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:03:24 +0100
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
Subject: Re: [PATCH v2 7/9] phy: qcom: combo: Keep the PHY GDSC ON during host
 bus suspend
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org, Prashanth K <prashanth.k@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-7-9d9ef2e48434@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-7-9d9ef2e48434@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX5oTo3Bmne6WW
 JhS671MJifZWTankbaXo8bjyEw2bYLifaYTKmDyb8BRQ2Dcyxg/1KQHIziEVnzjJHI2GiKMFntt
 yYj/nvMkMARdgqcuIP8282Npd7U6sLU=
X-Proofpoint-ORIG-GUID: cmYyxA6mTnzc_eTPGZrppr05pe3Jr-0A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfXyVHPL/+OCh34
 D/OkCjLorgmdVb7W6uk9doXooQmihzNkd4f+clpuGCHzh+6YeCcQ1yJZB6frlpSlGZ/bW0FZRAC
 6SVhx8JHQpiahBGY7sxQPRPJFV952G9S6llLUVYe18ZVinmsGCRTq4F2XViddg3O7pPuupGv0H6
 NTKM7t03SXM81b3L4b9HYOfh9JE5Bz4w+JBDrRODA7absD/Nt8yKBlfWRw7OFsL7/hxL6LMMit4
 R2QkH7TAy/5aiBUczmAE0TpyDDCL86Kv4iWzkjEYqZrOwBJPAge5VNBgcU1+KCtGMhgW++W1Loo
 EEMN76oktR9WBGQkg7xU7VWRIVxC70PgdrnOmhEBIubibImZQwkqaKpQrUjfn0lXqb2HmvhV23Q
 UGNZQrI0r9iOYGrfOmgK6H4XOcYDv4PbERdqHY9O4FGGeFsaxMS2Aue7iHy5v+SyYuFPff/yCDW
 eT29/b4xWwGQVOh2+zg==
X-Proofpoint-GUID: cmYyxA6mTnzc_eTPGZrppr05pe3Jr-0A
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1bf4a3 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=9W9U_xOxHLDOchfZAFIA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 12/8/26 4:45 AM, Jagadeesh Kona wrote:
> From: Prashanth K <prashanth.k@oss.qualcomm.com>
> 
> Keep the PHY GDSC ON while the PHY is runtime suspended in host mode,
> so that PHY can resume without losing PHY state.  Allow it to turn off
> when init_count is zero, or when set_hwmode_dev() isn't supported.
> This allows PHY to consume lesser power when nothing is connected.
> 
> Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
> 
> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> index c560accce5ed637594c25e82b52b5541bd68a542..cdba749c0649aff7ba19782dd359eb0b646632b6 100644
> --- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> @@ -16,6 +16,7 @@
>  #include <linux/of_graph.h>
>  #include <linux/phy/phy.h>
>  #include <linux/platform_device.h>
> +#include <linux/pm_domain.h>
>  #include <linux/regulator/consumer.h>
>  #include <linux/reset.h>
>  #include <linux/slab.h>
> @@ -2592,6 +2593,9 @@ struct qmp_phy_cfg {
>  	unsigned int pcs_usb_offset;
>  
>  	bool invert_cc_polarity;
> +
> +	/* true, if GDSC must stay enabled while this PHY is in use across suspend */
> +	bool toggle_gdsc;
>  };
>  
>  struct qmp_combo {
> @@ -3432,6 +3436,7 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
>  	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
>  	.vreg_list		= qmp_phy_vreg_refgen,
>  	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_refgen),
> +	.toggle_gdsc		= true,
>  };

I believe this probably covers all PHYs supported by this driver?

Konrad
