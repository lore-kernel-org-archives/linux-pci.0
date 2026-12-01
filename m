Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130153;
	b=CCafb3EINagd2hM2WE8/+RkX/PfOth01JKZrrYtMYMDQBdixeS4B+hzP2UXbCiqf2fTe
	 eZFZ007Am/DQRMJsaK8ecu2HXKDPJONjFE8Ld3ijE1NiUiBkoSQmZ8EDl2AkyE2SfP3KE
	 3flBaqYRCs9VG0GQlGhSJZHS0V84smemRKaAD9WFyfnDjD6f2AzuThu7WYfgYY4CJ6xtV
	 R6B+rVVTpdDCSyUr+uzTuYYrt/qEl5YnBb+3sgHQQ06snLVGPHTJ8G6czSzDFmeKASWaL
	 /3QA3O3jVB+MGlfq4tIOWMkgr688+Mm8akYP/bxir3Z8r/zmkM3oyuBHurv3suQdOEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130153;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EhRQnB0lUHIYVwlDfRTPrJwHeeMpK2s5cS7Qw/He5/A=;
	b=0pFo6p5kb/cEcKbLTOxzDSgSjmHEJh+2jX8yX9/cjCDxa7P8o0/IVq/jRV8eBZtH2/Ia
	 RmO5laPITufl71JOrZ5ogcShxreqFXt70OSyuJaN6ci7wSUS7MF99wZbY1ENSRY+UlOHt
	 bOHLN9o2cnUDN11K23tiiS+eprda0S2EopN1Da9bL/JlbBL3yPQYehejSEj7nO+F1KyQM
	 MpDvhwx7GCEpPbs0dA0mPkS+xDhv1/yXikevjtk2dzaUt0V6Wx864il0Od1dcOOyCCJgG
	 nqiRtPGP03ee5aAz4vMgAuyG9QcxiGlAHnbyjxQWqQpF8gxmo+jMFXkTfEoAvdkABBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wv2bnSWO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Xl3rkf/e";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 316D8606A31A
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 13:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 316D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wv2bnSWO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xl3rkf/e
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1ajO1722724
	for <linux-pci@vger.kernel.org>; Tue, 1 Dec 2026 13:02:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EhRQnB0lUHIYVwlDfRTPrJwHeeMpK2s5cS7Qw/He5/A=; b=Wv2bnSWOe0BIqBcY
	j3wR/cvKxiTrPVs+yRCHy/zHrpoBPhbubZN/Zvx5rRLtJPjCtjNPVOJIYcfONZvD
	EDVn3af+/jHCiSiqOg+VzziQHGrTa5lsNdr802O3Ln/YeZPEi5+DHq8UC3HSWywz
	QR6HPBkIO5aFgIkkMD5osSSSl+CWANBoam+DL1W3+r6lkKhBfXXeKhi0BF2kh4Py
	uxCpxPn8j8vOmgEPEV1ss8rTOqnhu7Hur7BXHshANv6Z3FBPr6xlH2u9lc1aw+lk
	c54eqOL2ngd5+JCNlX9JMs9pJaSdDb9Q1U2ZlNZ7iGwcmwsVPqZiWfw6kRVeq3gM
	V/LZeg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbkde1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 13:02:32 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5eaab6f56c7so680850e0c.1
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 05:02:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796130151; x=1796734951; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EhRQnB0lUHIYVwlDfRTPrJwHeeMpK2s5cS7Qw/He5/A=;
        b=Xl3rkf/eyUj670FKNUwWnMYi2jdORuObU9g6EgYBnoQzehJ2cfzZmjJ7DxxVOFM/Yz
         YvinPF7QhWoSdfAXBM8P3KTCm5GmpWl8M7E7TJ6FFeafCEZgOHS3HoIvq3jUIISyfK6M
         lGgu1tF28aq72Wfe0LZniPfA100ZBoCi2KOX8qyJG/NWbEgItABotmLFwRbBIVqgExYG
         Ce0jXgGNkNXeCdpfcNzPp1uqPQha3N1PD74J3Cdtf5f7q6zxqcj1uiLhI9aja4Kw8hrx
         sbcr+H/U9oOk9v0PeApsGXbKKtTAcfsuKf7GxL1W1gHdeJVj1s522dJN43eyPRd2obLY
         4mYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130151; x=1796734951;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EhRQnB0lUHIYVwlDfRTPrJwHeeMpK2s5cS7Qw/He5/A=;
        b=ge8NNPBBmyDJH1ghKAuOaiY5dmSaNv8DR4vqCMpQpN2bqm6o9whnswWrxHcd9YSe+4
         LVuuSYAF+faWI6l0SwS1mI3o5JxdKRKrduaIG2V6QGrFgRq96Tbmhvr/2iJFxR9Fz6NA
         59tB5sHPdOBx+EicOKnA4dG+nCDK4IA7jC88H3h2GuykbloeoICMO+oe43DjAwyCbyqa
         LyLw4NWxeg2dXck1Fb+pqTpCZDPs13QCEEfCFB1+XNmFCHVXxF5OqXrq1/Fj4pkrLazf
         YNBAH5H9XaV0394bWd6QLaz5aTuhsGy/UCcbb7s5nCpwlf41XQCIdN4vniXBvlMPfq7o
         iqsw==
X-Forwarded-Encrypted: i=1; AL+hErHcgY4UYgDqB0I7lE2eflNBrSAJz/J9aJiQ5QeK2evuZKuViXQIRfOE3pYyf7aYfXoE5LXJexcQyyM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KsKLrGAd9KrZsUpG+RVY8X9lPXP/835AjP8Ogn7OAb0D73XNf
	cyIIn6x3HaUdGNLx8gcnZ7qIGFDtLLS453PrQeR+g27jlWT9So6zT9NtcDrandC41yvUp9gC9vP
	RlXODHj6EFRn3XR19eN20dwZNJtoWX50oMzPm8ZrS+Zf0eS1iqOK9+Ur+7AoafinmKspORgY=
X-Gm-Gg: AZFdTZef3ul4ks4etl0LEEsqESilmulSY03W2iQBJBC9klor7kYWevlLPfHASC4XYc7
	8x0GiKqwKeedBtRzmsFQMjsDzqilEHW9QQfD1rPOEvo4HOy3PakiduBX7SQZ/ekWDyjDn7Ui0cz
	K3nL9FIBWSPubIrlMk7wEFj9wQr9FpH5P8VWomWHghVH+oyBjw1Rcahn7znfLPFrb9oIWHzj9L/
	1QqxXQZcqz5B4/35duT6Yhn/QiRIjE+eEXdNxp5JqR1yAbil031DARUKTdu51Tk7Ig1dVAFG+Q9
	Oj+x3L+XlvpAY9Js1jMTn41XSEMJrZLFhjFjXFCd9vFy+27ZaBHiBW/r0AHNx32Kfr6k8edJvNO
	nCWgJ2lyUKvkCEwC8NwboffE4vF+fBWPJMrh2rB5TfzljDffty6Nq/azAlQA5wKrBBKDZ2A==
X-Received: by 2002:a05:6122:264d:b0:5e6:589b:eeec with SMTP id 71dfb90a1353d-5ee8af4a6c4mr25032061e0c.5.1796130151337;
        Tue, 01 Dec 2026 05:02:31 -0800 (PST)
X-Received: by 2002:a05:6122:264d:b0:5e6:589b:eeec with SMTP id 71dfb90a1353d-5ee8af4a6c4mr25031965e0c.5.1796130150660;
        Tue, 01 Dec 2026 05:02:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01b0bsm1240263166b.10.2026.12.01.05.02.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:02:29 -0800 (PST)
Message-ID: <b03f2c03-821e-428c-9ea7-8556c62dc9e5@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:02:27 +0100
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
Subject: Re: [PATCH 1/3] dt-bindings: pci: qcom,pcie-sm8550: document
 vdda-supply
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, mani@kernel.org,
        lpieralisi@kernel.org, kwilczynski@kernel.org
Cc: robh@kernel.org, bhelgaas@google.com, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, linux-pci@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261201120357.2465896-1-xiaqinghuan@mail.ustc.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201120357.2465896-1-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ec568 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=-Sp7MDgEXv1GCGuKFJoA:9 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfXwfFdXgZyws3+
 9iYbTjwbG7egk2BiSQfjQnonyp1Ne1j24J2Y5Vz/QhfWHa3xqkbO66EdDOADp7/OWuXsALr6KVT
 u+FV7uOmoRQhNxRcQrdh1gciRvlPVYE=
X-Proofpoint-GUID: K15x4qHq0DUksVWdK99hpaYOJc4ffLTO
X-Proofpoint-ORIG-GUID: K15x4qHq0DUksVWdK99hpaYOJc4ffLTO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX91UlafuUGk0w
 ucUgCnw5soNB0btTEr32HP3D+MER8BVg3b09Pdi3gE3l1CPRH5jEEj44nce5AwahcRqdQn+o7x+
 BkD/971Rwa8kRCOBjCTwkybMAZA8zqBuNAdO3OI7I0sOMWTtC2leL+FKzIzTVaTKXN33K/D+sNN
 l22C8lRuC4xITIc2jPVXodK5JsmocwgSJpUAt4et6QhRc6RZnx9NQGKBkieBiYF7ltbsMXepdcN
 bf302qC1Dr5jGDEOPAWZz1Y0j3EVnYkgV3zLRjQSnF7yTbaJu1za1QKroQKH6D1EVEOyTLIm9BI
 L6xY0RHXA+xFOYM6aQoZSM/gB2mdFDdCDSC3v+pXqXz4CMs7kh4Xay97M49VcPEiWDl5MQKYy0H
 iRDkL9lvbYWZK7ZrQPqPUQv/nHaQts21tLB/nbRZohEK8B0xZZAZvgwcZHK05nr+lNa3DOj7LQx
 S0EoDUBOtUP/N9kGqLQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010051

On 12/1/26 1:03 PM, Qianhui Xu wrote:
> The PCIe driver (drivers/pci/controller/dwc/pcie-qcom.c) requests the
> "vdda" regulator for every platform it probes, and the older Qualcomm
> PCIe bindings (qcom,pcie-apq8064.yaml, qcom,pcie-msm8996.yaml) already
> document vdda-supply.  The SM8550 binding never gained the property, so
> a DT node that legitimately wires vdda-supply fails dtbs_check with
> "Unevaluated properties are not allowed ('vdda-supply' was unexpected)".
> 
> Document the property so the binding matches what the driver consumes.
> No DT or driver change; purely a binding-completeness fix.
> 
> Found while auditing a board that enables qcom,pcie-sm8750 (which
> inherits this binding).
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
> *** AI-assistance disclosure ***
> This patch was prepared with the help of an LLM coding assistant.  The
> author reviewed every line, checked every quoted claim against the tree,
> and ran the gates recorded in the send report; the design decisions and
> any errors are the author's.
> 
> diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sm8550.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sm8550.yaml
> index fb706b139..3e40f1cf9 100644
> --- a/Documentation/devicetree/bindings/pci/qcom,pcie-sm8550.yaml
> +++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sm8550.yaml
> @@ -62,6 +62,9 @@ properties:
>      minItems: 8
>      maxItems: 9
>  
> +  vdda-supply:
> +    description: Core analog power supply

Sorry, this is slop. If you want this to be ultra-correct, you can
restrict the requested regulator lists per platform in the driver,
but that brings no practical benefit

Konrad
