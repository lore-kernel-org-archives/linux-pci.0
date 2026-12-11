Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993992;
	b=2hSViTzSAMBpc+TijOIU6zDDDhzUgngvI638I6ajQOjGM4kvup/HZE1RGcQPB4x0C6CW
	 EDMakdDG2XbX5Apbiv979PNe2I2XV7gTKoqE0p4g3MrM0L/PiTK304V83/oyiEOkpNLu5
	 GbzOg+XmwLdnvFqDO64r1El+Smzb5yRAhyueZZ3PlKVv/uwHSIVxSGP8bjUgwrBm9gDlM
	 6zer6weP2XaNM5nDpCdcpn0N62594nAPSnZ1yz9/c3JmhHeEYm/UU5lF4zokbvNMJGkdb
	 2LnyhshLkU8k8XIy//GdY/04NCssP8k6FTQvB7Y7t9I44sQpL2f3PbFwY2HKp+raj0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993992;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=swxVH44UfYIr5I869WXU7zpNVdZ1GToKwBQazlq4Cts=;
	b=Pb4MkxbNiXXJskoeZIxefCHPQcrnv17zxFlFNiGHWk+89CCOsB6fhc2yqsQxO7s7NKw6
	 CDpqNZnL5BrQgKCZaa2pN7igOD0XGdM2ZNJBcwrEWKfQX0R2bhtediNVe+1GPNt8CAv1B
	 FikejCGuLfFkKy5zAY0NkN5ghl7XezWweE+ewGmoCLQ4hWMtHtEO6Z5t+NUTTt3RqPWZB
	 4u1rVNbuqI3u9K0WRsMZPp8TNzvTaaFzUV6UFXcSIZ/k/b9ZESGPEg9MlIxi4qeQSyhJO
	 fp0slpq9QoTM0mbHI/Fz2ufO5faJLaHD9CfFB8ZbTdTnydkX0yU6wAwgIOjr+gVtO5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oXNyslaK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AN2lhdiS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B33606A31A
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 12:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13B33606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oXNyslaK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AN2lhdiS
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pYpR2956638
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 12:59:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=swxVH44UfYIr5I869WXU7zpN
	VdZ1GToKwBQazlq4Cts=; b=oXNyslaK7fhMxPnIlGF9Zm8cL37plxoF6kccEXcy
	x+rBXcPiuvCin6rQGH5Z5xFZOg5UI2QzhrKNgBChoXpch0qZd9ZqxjnXEel/yWiV
	7/PsS2uK/e8pR+QkPmO+S4KoEzGd4hWAkkxo3tpnl5m16UJEwZcgNuGeFNbP9yap
	uz83xkODkLsk7J4I1AxXcPKFAdePQV+NO8L4AAomBVWjoOhbjzGQiPWbbgfxXguX
	0jkvIdrYTS77C/sydd4zAMrISHCVfTnIY+bhfCsBgUfczCVL7hzYSSvqedVM3oMY
	pxJHtPYT3sf3thQ9WjFcJi2ar8o0RvF2W4qxslpASl0Pzw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw31gp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 12:59:49 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e411381aeso12824721cf.0
        for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 04:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796993989; x=1797598789; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=swxVH44UfYIr5I869WXU7zpNVdZ1GToKwBQazlq4Cts=;
        b=AN2lhdiSpoWY4hoEwTvYqeqkkh7PsAMeY6XCIH7h6p5XKFdXFa7iN5WnEoJKDtBDnO
         Lk84YrTxUaFPZ/zWdSu8GUnB9TyQdYfomk0NRH/lINf7h1iuHQ0sKqvFmO8UR1+nyE+d
         WOXnLjJhwrSV1lYveYvRbhPUDHrpf9pF/o581ih0/PkpK0A67Rn+QeUQ+G60yCGe7zFB
         5cOKWFw5gg3ilcm7LLiS13NMmz8fDAbDnphqvVlse/hMwaXU7UgUdjnJh+CexwpFH7yh
         AkHbYSBW9WgvUtGc3m9gumMJ/OJ6bJ6QkjnPiVGedH63YIDLYOC8cNhCSKnlTlu674UF
         PDAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993989; x=1797598789;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=swxVH44UfYIr5I869WXU7zpNVdZ1GToKwBQazlq4Cts=;
        b=mkS4hGxn8lN7zl1NfjzVLaozCVdjCjv9fTnIYFa4aeLnbT3+Ql1fJTYW++AbFQTkkC
         s7kNmtIsbnx8cLODb2OmF/nKpA/AdQWmx/kgsIwESIp/sWNgUFlg232kXlIbywqnCfYg
         bmMmI3hZrvuCauiPzkKtKaPagpQt+d0vDhcQVS0WfMXvKs04fOAI58ULGI2VGblTApge
         MPKZ7iM+o5ZRtBK98huAV6tLQuyurT6u6JFT7+z3APaAaHsOgjfT+6ABNc4rVUtmYaLF
         6OCgmNR9v790vt76AYI0lAYKUVlJj0sWzvqv61w+3xv+QMKUTHE2n/t+7uAV80Q8iHmY
         yEyg==
X-Forwarded-Encrypted: i=1; AL+hErFhusJxElrUIF6KQX7kfRL30heTqAcgssFgpjvtq+PQlQ8olpMuIf6y7T/E8ukrbtfXFkvm7S5TL4U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9B9chjfkY0Sou5UP7QWdl7/u+LLsb2dnwb3mklPpmQBMID6sBs
	Gmk0ILvHqdEuDtf7XxSZt6+TridQPXyhVmbRE47HVIE5BWRQ+EluAYy9Xe4N6L84LG2Fiu4FM3U
	xAZyzcAY1dovivLHhyV8anyRjSrRBJyyr5bWe+g8WFSS3YFal46tDrVm4ryxPFWE=
X-Gm-Gg: AZFdTZcgl21a+zTyxPtdTZpfMzYyB4o9l04/9gUlfGvrZWAT65Xb3wsdsHfnpp03T/Q
	xAvnWPXCUKQrw/N1n4V+Lg2owOT2D9jnwDTMW0+J/3w1OryEIiGAj3CcY+Auo4ZBMsGgXdzNtAb
	i9JvghaRp7Oab0FN2FQB8w0jgcTtT1ZdyHrLuUmbzP5UiGWm0ClmU7jV4C9jymPQ3M1SlIi0THr
	86J6OfuHIdCo5KCPy5B0t2D3tCVKNxd2FcQXP48FahEYrGmgUIIFjGo+WjzjWNvrU0nu8MmtCmk
	XDZZiL/kscOvsLchB8oC94QZnsfJZP0gWJ6J+oGtHD2or+lUntsTrzJgMxC6aEz+l2rpIdK4CL7
	9MPkLOkSJiJSgg/BEF2uUS+X/eCMyca6UJBhKbuenpxTo/X62bjGcgju655uVjNG7erzmpqYz6Q
	==
X-Received: by 2002:ac8:5e51:0:b0:55d:74e6:294d with SMTP id d75a77b69052e-55e990ee942mr44827861cf.22.1796993989083;
        Fri, 11 Dec 2026 04:59:49 -0800 (PST)
X-Received: by 2002:ac8:5e51:0:b0:55d:74e6:294d with SMTP id d75a77b69052e-55e990ee942mr44827511cf.22.1796993988483;
        Fri, 11 Dec 2026 04:59:48 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d559sm44327525e9.9.2026.12.11.04.59.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:59:47 -0800 (PST)
Date: Fri, 11 Dec 2026 14:59:45 +0200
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
Subject: Re: [PATCH v2 1/9] clk: qcom: gdsc: Use GenPD hwmode to keep GDSC
 enabled across suspend
Message-ID: <2cglcopo72dbih7dagkowkdzkoanwoqtt5xe3tsr5iqbaqdhbj@uvy7qtqxwgw5>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-1-9d9ef2e48434@oss.qualcomm.com>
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
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-1-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX6lx5KCwz4Uub
 NaJIorYHqy1KpzmDn77FZssLaG+GXm+RLjagTqncDJVS7xGUoKcZVrwnmtPBTfkt0lv+/E6C3pq
 zyNYzhfjh2yIRevrzRfCnMPpT6xzhv6/JbG8iEwUny1sP90P5RviBJZUi9LgsXHeS6ReCZMu+Tb
 /Z2sF2FdCMVioE2pWD7p32BgA38ldfHVfNv76RM0bS/9WxlZd6ou+JBTmpadQkfTYuNFpKfI5Ji
 inf4sQ9QAyjURtLoOJww/wIwjunVbVSuHwl0QYo1/x+BhrL5PdQNQy4tpROmvJIW9E5eXq0JYIA
 5gz+hBitv8uF0aUKKbOIbYrpWruYVJfg2pM/RBVLCqNO4omySgjmIwnWN75pD2eOoiWoFx75yGW
 TsJkUibkiGTVCb6G3+Kk2R1sf6OowV4ePsCvFMeKR4o4BYtESX6hATTwTpsX8r8Bcs1En0VgdWA
 Cx5Co6GaXoYayu0dGIw==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bf3c5 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=MjB6iF4OtMoVdDMQ9_EA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: kop6qVgxGkr8v1uPsDYtfKgwnHwUIbah
X-Proofpoint-GUID: kop6qVgxGkr8v1uPsDYtfKgwnHwUIbah
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX6nKNq0XWl88L
 KKxraCtbRospzX4wipoLqWDsB32q6Q/WvjVvbyQZbHmZJ+TnGtCnSV2BQ6P7gtqUjLPX1/bkmt4
 Oof6MRyaEI2t9CqvUuRYU/wUSoSvpd8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 26-12-08 09:15:52, Jagadeesh Kona wrote:
> USB and PCIe GDSCs need to remain enabled across system suspend for
> certain use cases, such as USB host mode and PCIe non-D3cold. These
> GDSCs currently use PWRSTS_RET_ON, which keeps them enabled after
> their first enable even when consumers no longer require them.
> 
> These GDSCs have a HW mechanism to stay enabled during suspend while
> allowing the parent voltage rails to turn off, with HW handling the
> parent transition to active voltage rails. Use the existing GenPD
> hwmode interface to let consumers dynamically request this behavior
> only when required, and clear it once no longer needed, allowing the
> GDSC to be powered off when unused.
> 
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
