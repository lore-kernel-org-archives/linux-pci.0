Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993940;
	b=XC8V8+W8K4K/dmbrsrReeZpXII9GCLVefVJ6N6D5x95ZybasSUdL5GcQXCLzCurHXU8d
	 ApZD5VoLGCBwiEFB+deb48sM2SeFMfK4e/68lkLf+qdO01BonBOAVOAYe8O79MN/wWrck
	 OLeXYYMJ1bZjVWZLWFBeZfWedRAMbK6gJ3cfNLtyV8JcLd7pVN48NEv6WAHtqdQiM865i
	 J1e2LVZ1F4N+l2k5pRzm039xBSgTFEPaPPZnVcY1fVCTYPdx683fPe27Hp2xUFJWIr71x
	 BtvkTyFH02lrFua4MjVKenFr8nN5q2PgKjUiwgYsT0AxESI/q5D1TT0zx2yuUlp6DCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993940;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RW1d+8Y2G3lohySXRh4CB4lYYCXf51M/4G4/oCCzuAs=;
	b=wwlU6o6IdDYfzejNWVPQbv6kmjok4HO0iC118oScGn5eLB8yKb5JhnLp7JwbPWjM6aHN
	 jKoiNxeF2j9ltrwxghHJ6OQNNc+nSvAHP1SixcjTHE4H2KK1DjpXtUJaaQR/86Jx6Z+G0
	 3VE7B2iFMmKCXVqY/twZ+hcoR46vBjueAMcH8HMgugv+GJI5ohxGo/RAXX4HBGaf1zAmY
	 dVTCyOzITzGFcCPC/k99fHQ4M5Zd7ttNR1IAvOJbLoH7/pUnZdTG/IchZog3Q76siPp1A
	 Sxb5zhlLzKMtBkNB2G7jlY/C15gKi8yIeiwj7Zd/jE5yFjz7MmPFh7qJdS7VuHMyMrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tm7wFTvp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bd3ECXOy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C90606A31A
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 12:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3C90606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tm7wFTvp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bd3ECXOy
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pdxr2019862
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 12:58:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RW1d+8Y2G3lohySXRh4CB4lYYCXf51M/4G4/oCCzuAs=; b=Tm7wFTvpGpBben8q
	bNfzRDQ+4+9K2WCsLWHBUxUj5gT8C4bmTOffBKsAA6EKU5+HAWaPD9WSseS3uCF8
	pOdWVLmVHF5LiZgs8xERUKlCAdQ5WB4t6BMLQt6b699eJ6M7DKr+r4O1INxlRkbp
	Gng03dyUNQiMKDyMd/qg95/hXsvYOQN8RPDqtciNC9f71KUvCZD1x2s5albxfaIt
	ds17HHQd7S8yT3kdIE7eaMGGxDyvAlz08ZiWjalaXqdWh2tH99jjXLQShUNsd8wY
	Jl85rd+mhsuwuXtc4lFJ29HakO2OCv+VTA1KYffJNvEu0ygC2gNCEoyfePATXnOg
	nY9+Gw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1uc5t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 12:58:58 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53630cded29so2959271cf.2
        for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 04:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796993937; x=1797598737; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RW1d+8Y2G3lohySXRh4CB4lYYCXf51M/4G4/oCCzuAs=;
        b=bd3ECXOyXFPl/KFdCaAXRYdp+IghrC/s/4yxnnVCC6/TYC/2FK8sFxklsZQKgslUdh
         baOwlFVUvbTBmPariM1AMotLhm0R5752P09olttPsO3CgqAp8uwSd0zM3sZ3H9MegvcM
         MI+8aAslyz6acIOJNagcVNZ3VJ++9ltPdDjPUEjX3x/FiAOAClExLLr79Org0TUOqPf+
         jHKiPhm6+sZOIR5V3jx7bJwX939+SKUgy9pFY8gpKV17BwhszsgtdOM9kM+cCJcZIAff
         3P0/Xvf3yQxAeMP1pRmOlfnzKek4jsKIyux5D/I4vFuwHCst2bDfwgz1hSYlFeEPLwyX
         nOEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993937; x=1797598737;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RW1d+8Y2G3lohySXRh4CB4lYYCXf51M/4G4/oCCzuAs=;
        b=lnzaTUT40IHImjDDXTdmQzHR7JmjmV8k6Y5I2dWUN5HZgN8vl4N+58cGvJEC7dG2gU
         JMZZHunqEnvN+m9GshW23/3Ja/CBVHY8TSsuW58nSdsIKPHDYYAJmrs8vtxwRuFZqTvo
         1axaxoVuu6eqwsq7/rUqQDZaiQy3HPNheabIx+AZtsntGCyv75Vs6Hqe8g6faF68o0oJ
         sjF+odwsRdFJk6zMZJ1VHoQtwyHIa/ylejWu6xbm9miaCaT1YB3n07JtNhFFm1zNArYY
         nu5VBT4CahPux2yOjkH93lK1dWGolaJUECCXptCXqvwN2g6CQB5SO1PtiWQr0nfFfuKL
         YFzQ==
X-Forwarded-Encrypted: i=1; AL+hErE36DT7pEAuoSHDCguYxDV/aeBNlvo+50+GK/ty6R1m9neQ1+Cvj+rtkYmHqhqztuZE1zS3hJ8LOIo=@vger.kernel.org
X-Gm-Message-State: APuU4Z81rY/qqDenIA7n/k7Mlzy/uJhYdJliC3SBBUfyC1uPnfFzPXeO
	lwVqrERzMpfoYNKasfpZg+bB2B6p5utYM+xxz+7hM/bxq3vbiO/CWQE3uFgQ+1ZvpE+aLHQX0tV
	WNrfN7H++a51jMi0GPBUldjbQdgioePNkpZmJNHym8AHkpgd321LtcYUsTYwtOeE=
X-Gm-Gg: AZFdTZcW1d01/Q0Cf+JSIY43ulBhCDZxomzKTydxQMV+eMUAuDIU0KMIgd37E/7kukp
	vxiMeenCxjw/FVTaf5/SaJfmgoXyFmhBHtyS3+Su0aaBmueN8orJfBbWW+0akicJpz5F8eA6z+w
	YovPytas1ihxwjF5IseJUU2XmzPDocIMV9VALtSCIXZp8nrrZ2h4aSdpj9wr/+RBpf1zkhWwfx8
	E42L73fm5dd5Plbed2NSp/Q7UJXea/YpIoeMCNcblLzo5ak439MkOW92l/tW2wv6Y/rFFrV1ZsD
	PF7IFdJGP9L/8UDRl5QNb+YqWpBQL10qEATwxAJwO1YgvfG08Nyr11PtNyIpBW68dDGaMPOkLn9
	cdva8G4cl/iM/A3NrUINvOT3DubOQgFd28Jo+JuNDYGlfgA2/XZ1pjDMbdv9ZC5J6X1Zl8AY=
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr14878311cf.1.1796993937100;
        Fri, 11 Dec 2026 04:58:57 -0800 (PST)
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr14877791cf.1.1796993936442;
        Fri, 11 Dec 2026 04:58:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bbff8csm77800266b.67.2026.12.11.04.58.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:58:55 -0800 (PST)
Message-ID: <29a3f090-14e5-4018-bb3e-2256d3e8fb5c@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 13:58:51 +0100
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
Subject: Re: [PATCH v2 2/9] clk: qcom: gcc-glymur: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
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
        linux-pci@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-2-9d9ef2e48434@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-2-9d9ef2e48434@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX6FkxzBMCG9lL
 IuLBGVFPKaFSUsshIX/xDmpeiFhJhK113BQsrK3UE7cx1B/gnZexH36kE7+6GZULjeu6t7FQtH/
 WhYkO4s3lqWn7mPQ8dNFrcxP+fNvcz0mnrtc9t9p077KMVq2XVqaa2D2AYhZWHEBd9f6UA54v33
 HpIaMoF1sWlGidwYxBtNhvbG1TioiIBp87i0W03udE5v5WEX/xCyd1rY0/jmdvDJ+fQ5lq1+QMe
 HRiYSW8G7zszAMs48f3Sn7qaFXWY7xfN/mHys3yAvpHShjyt7WFdWZ4frYauRL5AKZpP0rbHBU9
 jE1akLuMMauqeRNPlKvyJAAwIgGwqhFA/ht8Rg+VUtkAoEbg1INFpFFWKdwylUOnzrR1y6Usgo1
 CGZ8WpSkePJVLhyz02VTHBSCh1iI4P7g+8zdg9Q/sGqkDHDYiWb9MKG6LZbJ+zNsQkOK3v0GdB5
 sewHSbRgX4ba0cAt91Q==
X-Proofpoint-GUID: LwcERPS-h9IXuqrPqHGpMVPOoupiC1ww
X-Proofpoint-ORIG-GUID: LwcERPS-h9IXuqrPqHGpMVPOoupiC1ww
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX4tCz/yTYYi+j
 11oqLrqMI+lZmV/Tugpzh1/oE2BCZhd5MfXpvi5D8dYeqI9YHobqsFg+SUgZYU2+jmYwUs/PLmp
 A/7eehHdWjj+GEaR2BLX5MVgA2LHGFs=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1bf392 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=0_xSzOOGBmS0dUOJiU8A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 12/8/26 4:45 AM, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases. Also drop
> the PWRSTS_RET_ON flag for USB GDSC's.
> 
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---

Please fix this for all affected SoCs, perhaps at once

I believe this concerns the GDSCs that are in front of any
autonomous-mode-capable QMP PHYs (which is not necessarily
separate from the associated controller GDSC on all,
particularly older platforms) - so perhaps MSM8994 and
anything newer (or 20nm and lower), it seems

It also seems like the UFS PHY has a similar low-power mode
("hibernate", perhaps the same hibern8 that the UFS driver
refers to?), although 14nm docs claim that anything that's
not msm8996 should be able to retain state just fine as they
hang off of MX..

I think the story rhymes for all PCIe PHYs that can do L1ss

I'm not sure about the tunneled ports and I think USB4 GDSCs
aren't covered by this usecase

Konrad
