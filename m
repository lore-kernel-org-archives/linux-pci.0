Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797824725;
	b=fe9OwyJGYNEqWdmsKaQTETIs2pP+dns/K3aITTjmXJyGqQfTdr5XFIclqzia66jUiG7A
	 OPfFBvGNFU+ltUYfMgTNs2w3nLL/Re/XwCaqZYJs6AhOMuR6xIbzd5xig92BccVFIxBbL
	 V+y/m0fKeWb82TvxtBLqgDVqxFaD9uxQsdzFFbAK5HQhnWML9klVgsikfVQy95IhMnmIF
	 2Pgd/lcDGSr5zJwjerpBWZrySwFyRPE2+GDdnIQVJjKUO6AT+E3uO6Pr1cSdKJbmvC+Ff
	 UWWhNVYP7VaT3pMH+vfRf/7bT7WBPwazvd8y3BbTvvL0u5OKCq+TFA+xg1Tc7yuZlMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797824725;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=J8vZ9CMLaKi7FNvw+uyntuVCfT9KdrSnj08HBuCZWqE=;
	b=1mUagzsHJyOgkTRvez00dgFxOP+08COy/vwH9SYaaUb2Vghl3HbNMV9ciespJKuJPkC0
	 havFNz3bMkEHnShhXcAkf0Hq+9/f6YhMXLlSu41jemqjkCrOCnWrX/iVFVTzQMPas3cVM
	 H7muSdJykyOy8wHsgw2qm0GB2XmE2+mSp7QxqTp70+YYg/8a+MhiBv/vri0/VTVBxodtT
	 kQewXY5yKjBkq99+rnaTw/fx/gnApvWpvgl0zKLeaJ/sZvypD9gN9N3M3DHAGFnYEv8sD
	 gYsu5BT3we1kswwWChAGWvI80FJEJbd9jSY+gMhQVaddemJmUf4Hv43uKiSg+LcDttQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C11+I7Qt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDopOeKo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 203F1606A335
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 03:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 203F1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C11+I7Qt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDopOeKo
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0w8wk2051231
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 03:45:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	J8vZ9CMLaKi7FNvw+uyntuVCfT9KdrSnj08HBuCZWqE=; b=C11+I7Qt8lrrHpQl
	0E8YC27fGOVfUWS8dK1cXcFdVRJzgETcuX//xvyduAAIUaygwP8nfadml84ERafY
	f0JKy6lrg3tTeHf3EUp1AV4lV8UrjN3ORg2zkJVT/LrBbzUxkFNRl+c4glQI4BNP
	WtN/EIh3Hwkp7TGYIyHechlvYOMg0uouzqLDaH0r/2w4AXmKUKA8/qJtq1SYokNd
	JK95d9f3vNrEnn0SxbhW9ryDYjkLwPGqj9cLaJyoZFqGOYqSs3/6GnPOdoZyjx2Q
	1WdmghplFUtkLrYXN4RucsX07yyVo3TSI/PqS5+JN8Wh4cXNcLY+hKCvIYKLHkUl
	6e3WTg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hvkn1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 03:45:23 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f5319947d3so58468425ad.0
        for <linux-pci@vger.kernel.org>; Sun, 20 Dec 2026 19:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797824723; x=1798429523; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J8vZ9CMLaKi7FNvw+uyntuVCfT9KdrSnj08HBuCZWqE=;
        b=FDopOeKocZkqLjlq619WUlnqKIUiSQy885Jnh9ZOPQntzqztNh3uOHfuh1Z8LWUfpQ
         2UEePHk2JbHACa4Lg5J9QnGwNtyEkUkLKJx/yDlgQnUJPCsQvlsCHJGhl6JgUfALEGAH
         +cMR8Y4p2LUzn9i11AM6w0hewrsjYhwyYEhxLRX1y2Od+q5U66HEp4kZN+QaK6EhcjbT
         rwfcDgsxWiETxfo80Eg8l0P6TIDhR0a0Ye+h99LC8nUlbjo7v1Vd4B6A1ZII2amiamJK
         EEy2SYFR9inR6P31XC6Vt988q+LTYoNGB1tVC5e7N49DyqDAk7DST86kTQyEwDJgvV05
         YtaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797824723; x=1798429523;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8vZ9CMLaKi7FNvw+uyntuVCfT9KdrSnj08HBuCZWqE=;
        b=LtgZK1dI2DJxB20zQanV/rIWdxF7PkG/qZrrL1UF+MzDkLpeVRYROEkR8ZRhpw3u/I
         o6HhfEBAxXvYon1/RiWxfAbyZd9bxWuDMwIPWDEuWDhG8qLlzdrC0iguUQw4XrKtSf59
         4clwXMqlIpUymMJcIK9IHNwIg9LMTFabsjWunAcZF9bZ/L7mYldLzZmWuvod8cDeSGbY
         l7k1EjpiWtOK4JF3FxcwuX2CUXiETgRwYDQHPbbMaMfbvZXNPiRby5AkXBSSOoLtuGUV
         71WLIw//VS3vrD8xv/xYiMbB3g++97mB+D5WmG9Y9C3h8ZEsdirYkfTrk02y/LiLnfev
         CAJg==
X-Gm-Message-State: AB4q+uGcGNukPcVj3RcRivMy/9EhW0m74L2lcf3SdbZrKEXwLVhClz44
	EXveWOFnMye381tcyntYSOtJkhGm+btJd3XRbaK3ptSo0SwJ1i8OaNBs0LOkjopZ7GEymnYrSUT
	IQi6doG/lEBVXnTRwiyrMKU0hlokN9FAYLh/mzo6ZpqETghDxy+Lidrm9lFSqtME=
X-Gm-Gg: AZFdTZdKFBhi+H/7pX3aqxxZqhcwb29uXO1dH/dvdetvFTdgOhoajHPgwWvhjuysiOY
	C95a92I7dbwvzpA+UV1VhOB3GbB5vu0Cb6+lh5J7xsvcq2w0ahcA4ienWnrNRM2Bh5upHMdwOJ6
	MoeixakRa1mEky2zkRlNNdNH/Kn5zW5JGolNLsabloYd3SqD4pQcbzQ5tfRM8CdWsn8/AMWzhVJ
	xUppngmhNQC8lXOl6uX+w91MHOEfQXy0XhIOCSqRKcVP1zXNsOc7ZTKauphN+Ke3gXgUXO0RKZs
	qZgZVcZWXslOL/dQd4s7J9FG72jVzrJnS3EaxsjSiP75DbPTgA7BhywiUhs0YYcqRGYgRTDzrGJ
	5UN0kk1LH2SLxV8v1NZs3Upj7jOmGd/CSdl+tstizvsbuSPkWvzEmMip93wKnobeBDqskV8vSQE
	J0FiT46S1knTybYdanuA==
X-Received: by 2002:a17:90b:4a0f:b0:3b9:47e8:159a with SMTP id 98e67ed59e1d1-3b9b41e8a0amr3802195a91.20.1797824722496;
        Sun, 20 Dec 2026 19:45:22 -0800 (PST)
X-Received: by 2002:a17:90b:4a0f:b0:3b9:47e8:159a with SMTP id 98e67ed59e1d1-3b9b41e8a0amr3802177a91.20.1797824721987;
        Sun, 20 Dec 2026 19:45:21 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b086e607sm8924183a91.7.2026.12.20.19.45.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 19:45:21 -0800 (PST)
Message-ID: <c040920d-d656-419e-a137-0eea306057bd@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:15:15 +0530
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
Subject: Re: [PATCH] PCI: meson: Raise N_FTS and advertise the matching L0s
 exit latency
To: iav@iav.lv, Yue Wang <yue.wang@Amlogic.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Lucas Tanure <tanure@linux.com>, stable@vger.kernel.org
References: <20261219-b4-pci-meson-n-fts-v1-1-65985ef811c3@iav.lv>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261219-b4-pci-meson-n-fts-v1-1-65985ef811c3@iav.lv>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: Z24BDJva_51xGMt8kRwOYAgz9FLzU1ah
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMCBTYWx0ZWRfX9eMP7JVpiFQ0
 xuxiGTSjycTNn/0bjJUCePyg3GwKPcx9nAPCIFZymRmZka2jinmIKfpBaG0T4uWmGN5WYMRuQe1
 4YocStFqd4ZiG0vdzn67LuTMblQ2p7k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMCBTYWx0ZWRfX5klG2yxApnSb
 yuEuONhSFMNfQ/IzDFjNpjWWKmclCe/bvykESlnO7Q3VV7LZqvstq21vUmoD+l6UIWmO2N22tBP
 h/SeArUKfD23ROXTujasVM7BmW5tcShCqZLIjdis6X3IJ3Q6AVlN9KQsoBBg6prlnliLm3O5DlK
 cELzYEHgx/xT1h+cOfmsYq6pM5pGOglLFCYKmfNH4+0zzawhACdnCCPvmdNB7+/pRHnJ2RKrgzx
 EkefdWkGHwZ3PrObo+gUnwXD5Ky3t0MyqkgMuHzgz82fVzHT2SzqbCGbXCqvigwmuFNdRwQVKRd
 JPJoGStduG1ePtaOLHCjdSdFJjdfLepuZIwquKe93uohbKk0IQd8f5Zf7C+HuappgQixCtT3li7
 /dg6cWnOdZhHOXs9DModRzET045NZQdhCePHDto6P50fx2e9HedeiVEW4vGnRK13KCo/4jouPvm
 nXU6LZzPEdqjk1iCMzg==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b28a0d3 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=YG64nluAAAAA:20 a=VwQbUJbxAAAA:8 a=_5xAYZxb5ROwfIj3SJkA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: Z24BDJva_51xGMt8kRwOYAgz9FLzU1ah
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210010



On 12/19/2026 11:59 AM, Igor Velkov via B4 Relay wrote:
> From: Igor Velkov <iav@iav.lv>
>
> The driver leaves N_FTS, the number of Fast Training Sequences the Root
> Port needs to get out of L0s, at the hardware default of 44.  On
> ODROID-HC4 (SM1, ASM1061 SATA behind the port, 5 GT/s x1) the link then
> drops when ASPM L0s and L1 are both on: rebinding ahci, which resets the
> SATA ports, loses the ASM1061 after 2 to 17 rounds, until it gets PERST#.
> Since v6.18 the ASPM core turns both states on by default on devicetree
> platforms if both ends of the link support them.
>
> More FTS make the loss rarer: it came in rounds 6 and 11 with 128, in
> round 101 with 192, and not at all in 1700 rounds with 255.  Set 255, the
> maximum, as pcie-dw-rockchip does.
>
> 255 FTS take about 2 us at 5 GT/s, but the Root Port advertises an L0s
> exit latency of 512 ns to 1 us.  Advertise 2 us to 4 us, which is what
> the RK3568 Root Port reports, so that the ASPM core leaves L0s off for an
> endpoint that accepts less.  The ASM1061 accepts at most 1 us, so
> ODROID-HC4 now runs with L1 only.
>
> Fixes: 9c0ef6d34fdb ("PCI: amlogic: Add the Amlogic Meson PCIe controller driver")
> Cc: stable@vger.kernel.org # 6.18.x
> Signed-off-by: Igor Velkov <iav@iav.lv>
> ---
> This is the N_FTS change that the cover letter of the meson PCIe suspend
> series v3 mentions; it does not depend on that series.
>
> The 1700 rounds with 255 were run with L0s on and the old latency.  With
> this patch L0s stays off on ODROID-HC4: 200 rebinds, then 3 s2idle, 5
> suspend-to-RAM and 3 hibernation cycles (on top of the suspend series),
> no loss and no error in AER.
>
> With L0s on, the Root Port logged a Replay Timer Timeout in every round I
> checked, with N_FTS 44, 128, 192 and 255, and with 255 mostly a replay
> number rollover too; with L1 alone there was none.  I do not know which
> end of the link is at fault.
>
> Tested on one board with one endpoint, at 5 GT/s only.  I have no G12A,
> G12B or AXG board to try it on.  If you have one and see a device drop
> off the link with ASPM on, please try this patch.
>
> Yue, which N_FTS does Amlogic recommend for this controller?
I would suggest to use devicetree[1] to pass this information for the platform
you are using seeing the issue instead of hard cording in the driver.

[1] dt-schema/dtschema/schemas/pci/pci-bus-common.yaml at main ·
devicetree-org/dt-schema
<https://github.com/devicetree-org/dt-schema/blob/main/dtschema/schemas/pci/pci-bus-common.yaml#L131>

- Krishna Chaitanya.
> ---
>  drivers/pci/controller/dwc/pci-meson.c | 20 ++++++++++++++++++++
>  1 file changed, 20 insertions(+)
>
> diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/controller/dwc/pci-meson.c
> index fcfdd032d925..37d3a6780b93 100644
> --- a/drivers/pci/controller/dwc/pci-meson.c
> +++ b/drivers/pci/controller/dwc/pci-meson.c
> @@ -287,6 +287,22 @@ static void meson_set_max_rd_req_size(struct meson_pcie *mp, int size)
>  	dw_pcie_writel_dbi(pci, offset + PCI_EXP_DEVCTL, val);
>  }
>  
> +static void meson_set_l0s_exit_latency(struct meson_pcie *mp)
> +{
> +	struct dw_pcie *pci = &mp->pci;
> +	u8 offset = dw_pcie_get_pcie_cap(pci);
> +	u32 val;
> +
> +	dw_pcie_dbi_ro_wr_en(pci);
> +
> +	/* 2us to 4us: 255 FTS take 2us at 5 GT/s */
> +	val = dw_pcie_readl_dbi(pci, offset + PCI_EXP_LNKCAP);
> +	FIELD_MODIFY(PCI_EXP_LNKCAP_L0SEL, &val, 0x6);
> +	dw_pcie_writel_dbi(pci, offset + PCI_EXP_LNKCAP, val);
> +
> +	dw_pcie_dbi_ro_wr_dis(pci);
> +}
> +
>  static int meson_pcie_start_link(struct dw_pcie *pci)
>  {
>  	struct meson_pcie *mp = to_meson_pcie(pci);
> @@ -346,6 +362,7 @@ static int meson_pcie_host_init(struct dw_pcie_rp *pp)
>  	pp->bridge->ops = &meson_pci_ops;
>  
>  	meson_set_max_rd_req_size(mp, MAX_READ_REQ_SIZE);
> +	meson_set_l0s_exit_latency(mp);
>  
>  	return 0;
>  }
> @@ -373,6 +390,9 @@ static int meson_pcie_probe(struct platform_device *pdev)
>  	pci = &mp->pci;
>  	pci->dev = dev;
>  	pci->ops = &dw_pcie_ops;
> +	/* With the default N_FTS of 44 the link can drop with L0s and L1 on */
> +	pci->n_fts[0] = 255; /* Gen1 */
> +	pci->n_fts[1] = 255; /* Gen2 */
>  	pci->pp.ops = &meson_pcie_host_ops;
>  	pci->num_lanes = 1;
>  
>
> ---
> base-commit: 42afe1f0e3020f9235be74e308c649a25470ac51
> change-id: 20261219-b4-pci-meson-n-fts-b9ea367e8569
>
> Best regards,

