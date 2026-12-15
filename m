Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323425;
	b=A/3cgC7iWcFf0lxioCumnk5UgRSpAe9+w2UnTm6Il2Erge1H9a6IyDxseIImHu/weN3K
	 Y9Vt0zSiq3Wzxbwkus5uQIabcAJt29UGZalTxOUru/1dSVmhyty20qXucuYUyscMnmaum
	 MDKlpCjqHUm2TowsodMWc2ln8aFBmR/Y1Jy+Pundr8dek1hGolcZJhB2GDbyxW2Lcbc78
	 DXnbWzT6ydLSNCGNaVkt+mid99yC9Czx6xrIB0FYK1MwLZ+34B+/bB1ThdTnVN/9a2o0e
	 JVjoQnXQ1TU/k3N+/MsqAVTD4dwgeVKE11Y26Vwjgje4khwIOBWqN9F7oq7VvP6y5lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323425;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lG3BlEPgZSmbWh+L3oM9ZzmIPeSYGFuyWMSdk5ZVoGw=;
	b=ndHBVcoxiIp3xuUlWm0h15ASoYhB/HUYLx2Ajd/scAQ+o4G0pNvp94L6rH/h8oF7Zfn6
	 BiswhqU9R25gZa/4vVyL5vHLbn7QG5sktB5vBVBoTL0ZRq5zZsKxsr8VV8QmC4HLtMg06
	 seBz0twCtsB8c3adTTMifufcBmz/L9FdcwefRBwll/U6Si+8h+h3cpNF8l9F4w7mkpqaa
	 Xf5da29Lxdr6QYlVFHhWgwZ3KDMbAj7LRFezCtKYpStR8M2VnHbNyIziqJ+yJLiHatXdh
	 bY0I/T5vjhsIFOBYTcYlSiMiEE7RJHtpEsJSxgSeuP+levoj49AFgZ6IKMh6N25t1DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JMcV+CjV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hIX7FOxI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A60CD606A31D
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 08:30:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A60CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JMcV+CjV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hIX7FOxI
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U2Qr2433795
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 08:30:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lG3BlEPgZSmbWh+L3oM9ZzmIPeSYGFuyWMSdk5ZVoGw=; b=JMcV+CjV0PpikAlA
	9K49+QaVEE7mF0hTeq8x6EIIWQIEN2aRXhj4nmO5cEuW34tiNzNBgc784k3jD5e/
	3kCg7mqAklXueCu77ZeqNkeuzaRO2vshcZUTHxg0tTPL6Km4lELQ/JBSySF57QM3
	tYhI9G8f2Ydv+gpiiAS48lschYIU9DIpy0TQRbcmFvepp9cSE09VJHnFl5iPFBPc
	AK22TBHatMSb1/lNqvYdp5ZDw8MeiUJgdMazPajbohbvXdEX2c54Er72q7A4U2Bs
	y2z0XotWmjWxHWPRz8frlgV8BTjz8bzbtWDaWYNHTpswsw8XSTo3M9vU6l3QpixO
	EW2PBQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e07x6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 08:30:24 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55f5dd405cbso1247941cf.0
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 00:30:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797323423; x=1797928223; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lG3BlEPgZSmbWh+L3oM9ZzmIPeSYGFuyWMSdk5ZVoGw=;
        b=hIX7FOxIJPQZQ4W2Fd5S1KbP4cZwjBTU82YHNE7VE+FNAvwJU+eFOPh8K6xXvrnSQs
         wQU2d80Dd301ye8KoHwGkz/RT6AjxJcwDYuXnaH0EDhzv0j/d+GCSX0/Lr2nWutll0My
         7b5MDYWNnrc0sLZcO9U9yXzoJZtj53+WXy2YV0zfBoWxegsrpLOlvQGlJY1SLKzRHBRD
         myZ44cvEFzR6NHm42dmqepym0X+Utf4OuTJwlL/IdiZVp8NXwZLs/5/rIQPM8h6f5HCk
         +LaIm9ZFUwx27EKN+w/dle9KGvt8bIKxhBBHWr5LFjm/Yt+7Kiu0wxeoqO7lZ6GwE589
         QZ1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323423; x=1797928223;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lG3BlEPgZSmbWh+L3oM9ZzmIPeSYGFuyWMSdk5ZVoGw=;
        b=upQX/5wZpWTMpKzncaqs+qzbmdhOTuOAn7TZbOISJtfbVF+W/IH7ztRhCF5SHuY2t/
         36u4PsDa0N4hlg5A9Ep0JeP9ZVa/dTbdXhMbjmMcFvdAqYx4cfnvELAa3kkmnK7tqxO+
         g+HYtCvfqFXBORmJa0OHAttsZ3M6QMwGOfizu0IekE9ts+haFeaXdwPdjcSa+e5Eoibz
         cqVXrkJKN+L6oaXvrJyvEVh6nB4Ui1s/9CHGn14c8xf+b7LbbK7HkVfaGMvq5Osdsll+
         aVkAAeRvI51McCbfNcdYY1OljOQxyKRYwDu6kiHlY9dDsCjsQjLpxVT6X4L0PbRyvtkK
         rVZA==
X-Forwarded-Encrypted: i=1; AL+hErE/pPC8j8Y7T2zeCeRPZFnbKmLGdlfYfzMjcMUCQrcOMla1wE4JRltlmHz9WaF6/NgLdRRPaB7fOAY=@vger.kernel.org
X-Gm-Message-State: APuU4Z84SB7VQDcwnTZmIzle3tpwlSFInYQ21Q44Kfflsn8FN4MM9S8h
	nI8LTln7tJo0lG33wyjjBuKB6d+ocxppZBnHAgjUZuqun7zHGo1HrSfeUa9o3QeGvs9RxBIxqcz
	WGL46oUwSaeuG3/pKnIxiXVvGc3OYXkmpAYYdXqSGatc8cLjeZwpnnk6rCbMIkUY=
X-Gm-Gg: AZFdTZdgu4AtnDbdJJt+92Es4Xazw7OW/379QdHqkFXRoQF48W9f0uWLVWwJBl4gyFc
	NUZD2zAA6a6tkTY4Pxtx25GX9sM8r/2t2Lcg4e5bOaAg1egmSKA77U8xweqFA2KyMCwCNdCV9Iq
	tznsxHr6n2Pg6NmnFf6GsVq9yIwkdmKU/3w4Cr7wVdTlnFXWHPnM0t4uUCnPJNh47fyrP2/iaUS
	sTNxhMoDGKtT11yb+WFJjtdYtvgbmNhbC1mFd6XVri8O+MPL/YmpazD2mHtoSBYw8US0fmDR68a
	/m0cB0O3t2L79EdmKm2U3+PxaOxAO/jv92IqZvA0agYn6e7XLxTKW7WbrDJ/l0jLwWLLXPzok7x
	QsDO1dJRB/kqQRCWLOs8DMdzA7xPtIdsNRqGY0LjcBRcd1mjKItrs+OjA93v3/IFKA2LtBFY=
X-Received: by 2002:a05:622a:a7ce:b0:55e:d23e:834f with SMTP id d75a77b69052e-56030290345mr29958251cf.4.1797323422797;
        Tue, 15 Dec 2026 00:30:22 -0800 (PST)
X-Received: by 2002:a05:622a:a7ce:b0:55e:d23e:834f with SMTP id d75a77b69052e-56030290345mr29957571cf.4.1797323422097;
        Tue, 15 Dec 2026 00:30:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ee96sm31249266b.33.2026.12.15.00.30.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:30:21 -0800 (PST)
Message-ID: <a5b84b4e-7d75-48a9-806e-b58a101f84f0@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:30:18 +0100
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
Subject: Re: [PATCH v5 3/4] arm64: dts: qcom: shikra: add PCIe PHY and
 controller nodes
To: Linghui Wu <linghui.wu@oss.qualcomm.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Manivannan Sadhasivam
 <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
        Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
        Shuai Zhang <shuai.zhang@oss.qualcomm.com>,
        Cheng Jiang <cheng.jiang@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>, linux-pci@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112083355.3884737-1-linghui.wu@oss.qualcomm.com>
 <20261112083355.3884737-4-linghui.wu@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112083355.3884737-4-linghui.wu@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX8+QroZq10k+O
 pXCu5abYfvvpi73mVPlc6ZhQSKaWKR9Lj8SlGcx0ydU5gqvoK/daDp+wxjRDE6PhAy+cs9BnkIR
 cuMkXOsaI3vgZwmPG9TlJ5oEzqqGIZw=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b20faa0 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=ZF63a5qkG-hTuJ-ig8cA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: jZe9O0rPHXmPhQejRfO5dIYF7pISxlW_
X-Proofpoint-GUID: jZe9O0rPHXmPhQejRfO5dIYF7pISxlW_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX6Dsql4jBK1g5
 pmsIggQeg70V1DAuh5TnV1dQpSNVd11NHMjTq47iLjDFyW/OZwbV2wqWUOFuFWZ0EyuJ0xSj1Zu
 3K9XjTK7ULhll2xjJ/Tte3b3cdpIF8XcFcJPa+z9XMmpvbp7a0XzB3oMR5DGy2gdlrZads+9o/S
 YBeEbkaMTEOANYfPxB6+lBkdlnMQ2o5QI/b7X9vnjdi0bcWa/pnBT6h/90ydYzroxiHV2sAnQFt
 OOXxDjQ5mDpeNNJsWSuwgQPM0YQ+mbAnab9YmihGMlntEb2mYSogOHDA0dFV6z2F8xf0s/lohkw
 3f8Gs3Py9fcbVKrsukdCIiXKqJ+43tKdF4bj7dlgV+vGVHMRKmOAw8rxNxAoyhj19VNVKPuF1rs
 QrlYFuZJPfAGeAWOWmY6gK2Jbr8gJmkEUta1aN3G9aNAj0MZGnJHXfzsU+rtqTXNWJunx2VLhqr
 h0/uvZTcVH+eLKQdk+A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150033

On 11/12/26 9:33 AM, Linghui Wu wrote:
> From: Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>
> 
> Shikra supports a single PCIe instance with a 5 GT/s x1 lane. Add the
> PCIe controller and PHY nodes for this instance.
> 
> Signed-off-by: Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>
> ---

[...]

> +			ranges = <0x01000000 0x0 0x00000000 0x0 0x60200000 0x0 0x100000>,
> +				 <0x02000000 0x0 0x60300000 0x0 0x60300000 0x0 0x3d00000>;

There's another qword space in the high address space

[...]

> +		};
> +		pcie_phy: phy@45ee000 {

Please keep an \n between nodes, as the file currently does
everywhere else

Konrad
