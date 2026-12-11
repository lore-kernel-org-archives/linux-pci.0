Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994037;
	b=vSewbIPs8i+h4XSFxbhapS0F07FE5gVM/Sy6hdgB69I2DPgnicU32CJ8/66gVapM4i5H
	 BZ5v5dk833MLmyMM9WUYaQGArVrzqEUlbg5YzbHeWtdE5VMiIscWn7mo7V/U0QCheWY9u
	 Dig1p0XKmfeAs29i02zOInf1G0tjrhDpMd/z8ar1fpOLzO7DrgLskRDVDVkFGmod3gGVN
	 p1o2Uuykzt8I5nnVPD3EO5sWXI/kVWaBk2xgczFUwyv9fqMtXJA5GwogGtFSQFAWbl/x0
	 lXtKagLaGAmvJX4ej6cjzw9h+93R8VlSy5asL0Rbi4vXFdDt0ezmz7RTU6J6G5NnKeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994037;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3cKX3qgX2wdbQ4cDdxnSuVYDVpiChItdKyzlo2t77So=;
	b=IQG8WmxrihVJmBz9n2udVtRk2QQFYNI/f8Cap/84l6gGm5uy9qfVepic9uOr4VyLwFdE
	 M7XAt7QeLGYYv1wpTrHxWnQFzw+vqzXzG2As36vrt+asv9nOd6hWFcqHeoIbYXWj6Cfbk
	 8vMA8NtAtxA/slVuzblngZHqr1LLrtWCFaF+iiLklY95rAheAcmYabeEpuNDOjdtmk+q0
	 Txt5bh/I9jE2wVrigot3nxV+mwe2RVXV6UMthfb63FsMjYW5n8TjBSOcWpCHJ0AJ5ifhb
	 1p81Ivf6zbSnxoLHEh4wZAS6dRQ7mWkQgUF3bEk9BUORSX8lWhy2GvlUS83VyakIN6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pKKjv3Oe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j3WL0HG8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4908606A32D
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 13:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4908606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pKKjv3Oe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j3WL0HG8
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qDM63115250
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 13:00:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=3cKX3qgX2wdbQ4cDdxnSuVYD
	VpiChItdKyzlo2t77So=; b=pKKjv3OeyAULB3v2J2d5TAWhbexnhpgAzwI9/qE3
	06aWWt0Jwr7eUsax0Er+ftXexlkYxt+gW9ollu+G1l4C3TtbYOrsiidmflcGCuWf
	Zxmdmvf3WuzZbQ3c98vdPBQErVUUVgxlskR5x0LvoNBaixwfqiyWes3+3nhWlG3d
	9KgMJAw8zC5IPLoJgZdwSt0BLXSH6UaCB26uC4NC23PxwCfS6a+c3w7a1uZLWjcg
	Vps3uhTsZI/xS4SJAoergx2pNX6GsCi4xZGeGD1qVD0zdBDubTfh4QDQfx+jYCAa
	3onqOa/W7BFsbIBFJKbV3jRIYYQtR00qsmTckfs8JuwCnQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htk2cf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 13:00:35 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-537548d4bc0so22853051cf.2
        for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 05:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994035; x=1797598835; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3cKX3qgX2wdbQ4cDdxnSuVYDVpiChItdKyzlo2t77So=;
        b=j3WL0HG81xYXR1VdYvNDM028lmspUbqHAwhC5jkx0z6vB9zPrC4+WpzJNa72omA3v+
         xy5hjBEQ3zm5QuaNRfTz0fxr8mX31khAFFJsu3UFAnGQpJ4f3Efqe/xhhtanXPmxJzgY
         ZBeMZcjWJ1rBRsm1mkAUPzBXUvrPXSFpTLiCv4iSGfbjzdNeUjyDuNvIPFPRLl2PN+Gp
         QIOrOoqSwrz6vDIVAlQXBmVtZ197vVH+8Ky7FuXwy5ZPFCfriMLqF43Urza8UAM8GiFT
         fqab1rCWRLVQirhHQuDtqycOXKFIbiA6M/QJV0SmP1mnqTlHSiUZCtOFB9p9ggz0kZpE
         wKog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994035; x=1797598835;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3cKX3qgX2wdbQ4cDdxnSuVYDVpiChItdKyzlo2t77So=;
        b=2AC/f1Dw6AqJwQpc722ZL+VFx5I7wsDjfQseFj6WWvgN24m+w+2ftbu16dWly9ye7l
         GpEcyngLlyZzj1RTX8NLDSa39kuoQ6uxxpVwNmLs2+Z2fzTb0wLirvnJe0Gc8uQHJPEE
         wksaDLPUMBZgg3RJ70t17t718tuJ22jweoESnQ/p5xPE0IqjWqZXAC6rdfXrp/b+IsnR
         E32or+VgxYknqoiDDZ/PIp/mafZK6dvnGYcEtUJhky9NdXoRtaUklCmERz3f7bB3SXMS
         wTHYareHeIPXJDJ/d3Y4OXWyywZrMb3xefWB3PdoR6mgAyxbXcAwNiAWokL8D9nBUKmR
         VdUQ==
X-Forwarded-Encrypted: i=1; AL+hErE4mw3xzRBKgQnUNR2TQ9cAy6vkQ3JjJP80bD8GbtejAP6h/vF0756kSQTalSQqKPuccQ17dxXv5YA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Fp3M4xsq0upU36v3p4fxkPCF6opsSOdYc2EzN+vEhz5m61E/m
	I4gE25g0Bza2d0bpHI0wID9a8yhcG08b3G1owxr5VXtkd+EepRuQ7UEAX7OXtP7BO0eUNdW3FhE
	90fkInY5bbwwQORhhz45Ko61StgfEeo1/Bwos7pLmG9HDibx/bV47CYiCNOa8e+A=
X-Gm-Gg: AZFdTZdly4RR+O1FK7AYYLOFP3FADt5BJtmt37M/LNjmYmqzjQSdTKqDpFapOY7vDuQ
	opij6wliyQrXOvMLP9W61MD4XG06NEaL99l2TUERFkrCM/LWOR8Du0xRjM81Us6CAFoJvQDqoOw
	XtchtBlJUgM5avciffJMdih7y3ncM/lbnwOjoWySlIOdSVJQCiI9i4U9yh9ULRGDRPERrsHJwR3
	srtzCcwF+lf2/gYVJU5fCO2TWRU/Xcl6kgxFLCxLD8YW7whQ5C58FoFoE9pof71qXUxkwcvneij
	iXUN+fAN79CmpqKH+9xatVmckiOJL8t0nmMYUuethMvvEcwPBGNj1YO818GMVRFXjG9OlEZKFXY
	qiq3OlQ+B8nZecSpV3HQL0Fmlrq8ySUSAVZ3dmifaJb+mTYMlu9ieTorSISTwQxoDBGKL4a8VSg
	==
X-Received: by 2002:a05:622a:a586:b0:55d:bcec:fd23 with SMTP id d75a77b69052e-55e98fa9878mr42751371cf.10.1796994034465;
        Fri, 11 Dec 2026 05:00:34 -0800 (PST)
X-Received: by 2002:a05:622a:a586:b0:55d:bcec:fd23 with SMTP id d75a77b69052e-55e98fa9878mr42749801cf.10.1796994033540;
        Fri, 11 Dec 2026 05:00:33 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f6ee118sm4815690f8f.8.2026.12.11.05.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:00:32 -0800 (PST)
Date: Fri, 11 Dec 2026 15:00:30 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH v2 3/9] clk: qcom: gcc-qcs615: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
Message-ID: <xbkrnl532p7nv6gjzfberxf24ckbhtad47nwglq6f4yhku7ci5@tff6e3aydin2>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-3-9d9ef2e48434@oss.qualcomm.com>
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
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-3-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX8ICoxEumQo3Y
 2RMUtmdSWvPYB3MVqe6lLdKid/90u/fRJnfS59YeNRcPsijHmBTJisDkXkpdpI90HMbZzPrYWrF
 eC07vc3tzRGYs/5HObLVSDXxB+RBvesJMOYNYXQepUwBUo4UMsema4mGF83tBHNmcKgkfl8wQeu
 Z0L/yuaIVBLh69l489jQ8ZOh/UzBwTA1dsC81xgbLGUay7rkek6oD3+4KSleIC3pp1Zy4gjgwJ2
 FY2//ZQi8Col1QIs7iHz5J0lH50KVzfUdWK8v1UeE95x7ej9db6+mYoLP3Dib/jpYT4SSHhhWC3
 Frt5O1PWnKBzb5nC2K1OBIEE1t04yzd+2aUcpIdVua+mfB3BMI0mgTjfdruq8Woca7Cias5cOLZ
 gIrUjPWoCRDldhaccE+im1O3QrazXqP6DiEK38j/GpEwGQL2bwSv2np+PAOA1K9VqVpm5ce7ysy
 aFwuN9LBN6aUn0A0NoA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX/71hfc5e4v3q
 grqzExM+ntfUMb4ULaZCD1pAVaMA3dfQoKrEvMNFSpQrC37Q3TojQIEPUONQqCBfgBs86nuFoon
 GMy8k1ykMrXrq3H4Uhs5mAfMrXTjnXA=
X-Proofpoint-ORIG-GUID: dVfMk55UrFrJ0IntbTEFL0Gf1FDIgyDy
X-Proofpoint-GUID: dVfMk55UrFrJ0IntbTEFL0Gf1FDIgyDy
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bf3f3 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 26-12-08 09:15:54, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases.
> 
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
