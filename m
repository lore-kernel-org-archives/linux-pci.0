Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797569727;
	b=IJWUvRNttQlskixCf23XaRO7yQi5Z1Xl22Ncre4c5m7GbjuLwMc889yEy/v8PwJFJ+bx
	 /c/muZoupp4isGbfoTXeohF9aVRVYyEPhKFW3sht0HQT3kUJ/pM2JWigkfnE6ZBKU79zv
	 DlbVvNbZ2dOW4UCV3hXNJsGvO8HlAdxOKjUvGE/KtJ3Rq8w0jOFYX5/7BtW/lTfnyhndo
	 oyPpCv1ndj3VIR5mHhuHw2x2oSFGzJjoUwb4J6dLshHn+6GP9vpQwqdnO75DpvtkUBb6f
	 qU941GYrrG3LGDasYofmnCq94/2LyeLTYHUJqyVL9ayXLpQfYt/qsnzqSuJeMghhPYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797569727;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4lYkTJouk1JSn1ZUFpcsmIpAvxks2l78xoLjEhC724Y=;
	b=OIwZpt4SMivA1rI6IbQY1ajVVJvCnpA5UCwNnahbMvAxJezP2IkN5asw0CQcL10C+BlL
	 6F02Vpi4rbhoAqoG+WjykB3uQ6flQawl7N/JABVE+6GjQd2f+w/QWPOhtmfZ4k5afg/mV
	 ES8oYv74IMC6A2CK1zJ28cusSNzlGAvuUbfjXzSXibrb77Uj2mC8E5Taow0Feb1FNHUr7
	 gOK/QjFHoDV58l81gkB7cdK3wqvwLsu3HpRGB9O6842zL1oc7ryAZy72vIt6BzTOIIyGf
	 UHc6xjrUnv6VPDXnW2RqLaGUWFuspLrWyS6enAeRlcSVVMScIiZ/6Rlca2zqYoNdhYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g4hF8X+O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B5+LS44V;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2FEB606A31D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 04:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2FEB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g4hF8X+O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B5+LS44V
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3drMQ2327869
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 04:55:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4lYkTJouk1JSn1ZUFpcsmIpAvxks2l78xoLjEhC724Y=; b=g4hF8X+OnQPi9P1Z
	27mrk4CN2TEz9R6AtaYZOnCiAPf1Pz28eHgiNTB0ncRR6j1zsQgL61E8MunNTjaM
	Bj0sr4G2tZNWuky99G/O2k29e/f7EbNDYTJYhwKHSfRmANiA+1ldwxxYzIGfQ+Fq
	F4K8MXu+mOohCKh7r6Dze8oJ7UUxbrkL1sn08G7VgKDv7Fc0vbZzisirEXUp7Vgl
	uzNhQiWK/XKH5IgsjGR5jO1GNYpzSAVVq0KALRXHC1jbfHeM5fiCKXLqtzGK+xcW
	rKUGcsj19GesXW8agVgEvwmfg0kliOfl5WfiwrTdvAHXJh1Ep4vGOafXUTOlkMXG
	zvraBw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s438c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 04:55:25 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8df6e0c8d9bso980452b3a.2
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 20:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797569725; x=1798174525; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4lYkTJouk1JSn1ZUFpcsmIpAvxks2l78xoLjEhC724Y=;
        b=B5+LS44VwPb8CXynIYVJjlgWqVZD8c+6l6BcmOvgwDYjHC1duW84370UQQVmmBg71Q
         tITT7mkJ3bKBAIloG/fQT5hDChXqb92rGj8NR5ftXmatRH6WOqdpEVXIaidxBChEedtQ
         gSSCxPFWbjOzfLt/W3osfWM1HwzXWiOg6psAL1mxSjz9D6wrT/Jp7HarjDwDF897DoKK
         9g0nUNKeHO/9+Qrg5jyk7xMxe668ooaRwfsjbCFw5uGuqprukszrXWEQRYN+pERAMy+g
         nw6SkAiwA3YF7tQ6dr3PRZUVuo71CUW6S4PlnUkKeRmx7TXiiqafYG9ajHrzDDBOnyDP
         fLRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797569725; x=1798174525;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4lYkTJouk1JSn1ZUFpcsmIpAvxks2l78xoLjEhC724Y=;
        b=k10Dt3XJM6KNMJkB5SFkpTsQ6V24OvrciMvhqekyj/YdWbTJpg9VZDjQZe8F35A8xe
         kCDoN1fipVY2NXU5TLEAQdJ6xtbpCSaKReeODcTXmALKPYmeXTv47esZY81vc2n4XfJG
         wm2QeO3pGttRFjzv6QWGhFVAN4Hhnxhsk6iyrUL4o1uoG0Fl9mB2ukINw0Stj4lRqG/W
         RPLlRZf9tnmstnz9X1ENJ82PJmwUvebBWVRPpAOKCKzs2S4ABeCxxIndoIk+8HWzu04s
         B1lcahhuXdZRrCVIPNxyzbW0bXeG98L7tMotAJpj+3CE4L25dNet/XuV51D8aBOuhDSF
         Nf3w==
X-Forwarded-Encrypted: i=1; AL+hErHQTNkJayDBAvSQPQ8KneaTKIHxGgYgddLMV+hzp+k4WKuVjZhcdX1I+WaEhdT/FUXCjRhbnemAq38=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfTjlLfpttpa7bTUkfdl0HFHZCL9cZQUVkjzIK5RjA5eIhNP4X
	Vys70YlAbH4iJOv0SlrujwkbgkCjq7gmigVbCKnr24chqgSGJh65KQFEiQY4WYczorAk9J3sd9P
	0UdNqzQ+PcliuPeMfWypiTu2eLW1OqEBRmsLEt3AlRkcsBQyoAZawsCDPkBn+cqs=
X-Gm-Gg: AZFdTZfT/9ruNrO947hL68FDZ6iEV5aq5uv5/d/eoZDfEoi8CzbORrbgCcllAqYzgy0
	M7RWaA+IRPN+SmtnMz9rxc3I6G/NekD8HV4/YasH7XjJvzb/8pZpOU++RI1iUesPdhzeAmS3DvN
	3BDp9CguF9xTMR8hV3S4o6gKTUeRt1/la4cG/+gIZmwcbwfIs1ImG9oRx9e5d/NZzpwaWz5409I
	JadH0cbUnMq2K/8Lauj5TL5QhN0Nq81QkxoLlBtzccQBkDe9hIz+9R8llEt7+N/+a3prcJXaxYR
	p7MfAmfTrlqrm8ZjNg8HeeKjhQPo5VC5D+qBVvCkBNtjjm92NUL0ZyqzSKaLJFjQy1GfNMGgHYu
	Dt1AYBdBpsqDXXNIcqEhZVrO6oRj8UbBoShE8ib1nD8I0BSLUKrtOap3CN7hqzDuotfeJJMiMEP
	d15fSZ3qcDSQefnjOVpQ==
X-Received: by 2002:a05:6a00:3c8e:b0:8e0:467b:9b2d with SMTP id d2e1a72fcca58-8f21091b63bmr2981069b3a.21.1797569724681;
        Thu, 17 Dec 2026 20:55:24 -0800 (PST)
X-Received: by 2002:a05:6a00:3c8e:b0:8e0:467b:9b2d with SMTP id d2e1a72fcca58-8f21091b63bmr2981049b3a.21.1797569724188;
        Thu, 17 Dec 2026 20:55:24 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5ad101sm9826626b3a.53.2026.12.17.20.55.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 20:55:23 -0800 (PST)
Message-ID: <d320764c-0f57-4e58-93a1-21ba7a2c9bd8@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:25:19 +0530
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
Subject: Re: [PATCH] PCI: dwc: do not treat all-ones read as enabled outbound
 iATU
To: Jiang Tianyou <jiangtianyou189@gmail.com>, jingoohan1@gmail.com,
        mani@kernel.org, lpieralisi@kernel.org, kwilczynski@kernel.org,
        bhelgaas@google.com
Cc: robh@kernel.org, linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
References: <CANiBRxftkXbQUJaWbf2FA17rcFCAGX46ckiPqp_HKoNh+=wKBg@mail.gmail.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <CANiBRxftkXbQUJaWbf2FA17rcFCAGX46ckiPqp_HKoNh+=wKBg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: _44SUqV9yiymDwejiuFnJqVb1pX6rTKG
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b24bcbd cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=BIgm5opEafBoIT-bbdgA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: _44SUqV9yiymDwejiuFnJqVb1pX6rTKG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxOSBTYWx0ZWRfX7xP2g/sOeoDY
 DLpJeezCWbznQMqt06qZJH4NDthO609PveNJymrqM9r9/yb6nKpsuNz8vHyz5GVj4SfPXciyvKN
 p5BA0MO5zFsvJPxtqPQXBgw+n0FojFehe0zjKscM1pI4zjs2k78eEP+irbMH0fTax9kSeuMAVjN
 c4kRSVcphuylz5qYyRFnUXlcPOxKMh/Q0WbPY1psjmOzgaCmxsefDDgEiZ+10X12dIS3MdFCRsu
 bG37q8DcdOF13NPYtL05yKVRtsOGOwCePhQhGiWjNebDVKVpyqXFMBanzrM4p+4jx6VRz+NfYoT
 rZV1arVH7CIm6Dsgn0FIBrcGaxSlhOXB4P+QRQTkcw24e6oJy40k2/Tx46f2yc91UUPCJS8YoV1
 ++F8XRuFOj3tLeM0uZ5iKEfthUjOkatsp9EaQPrf/7X69m9F1MgIN0kGXBL3X2ZboLgGCp72dmm
 uBodwu5846ipGwMDSxQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxOSBTYWx0ZWRfX8tpXDQ/EZunY
 DpaZobZtbwLDfMIQU8fcXU1q7s1bQblc2UFts9iaSc4a0AXji7OUFC7+xndxssV+zjabfVjbj29
 IMFWzGNWhIw6ldlMWzgv7ivob4P4J/Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180019



On 12/17/2026 9:54 PM, Jiang Tianyou wrote:
> dw_pcie_prog_outbound_atu() polls ATU_REGION_CTRL2 and returns success as
> soon as (val & ATU_ENABLE) is non-zero.
>
> If the DBI or iATU register space is inaccessible (for example when the
> controller clock/power is gated or an aborted read returns 0xffffffff),
> U32_MAX has BIT(31) set, so (val & ATU_ENABLE) evaluates to true.
> dw_pcie_prog_outbound_atu() then returns 0 immediately, and callers
> proceed with downstream accesses through an unconfigured ATU.
Can you add info like config access might not give functional issue with out
this change but the access will wait till completion timeout occurs which can
be some us to ms based up on the controller.

- Krishna Chaitanya.
> Detect an all-ones readback and fail with -EIO instead of reporting
> success.
>
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
>  drivers/pci/controller/dwc/pcie-designware.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/pci/controller/dwc/pcie-designware.c
> b/drivers/pci/controller/dwc/pcie-designware.c
> index 12f102f..fb2ded6 100644
> --- a/drivers/pci/controller/dwc/pcie-designware.c
> +++ b/drivers/pci/controller/dwc/pcie-designware.c
> @@ -587,6 +587,10 @@ int dw_pcie_prog_outbound_atu(struct dw_pcie *pci,
>  	 */
>  	for (retries = 0; retries < LINK_WAIT_MAX_IATU_RETRIES; retries++) {
>  		val = dw_pcie_readl_atu_ob(pci, atu->index, ATU_REGION_CTRL2);
> +		if (val == U32_MAX) {
> +			dev_err(pci->dev, "Failed to read outbound iATU control\n");
> +			return -EIO;
> +		}
>  		if (val & ATU_ENABLE)
>  			return 0;
>

