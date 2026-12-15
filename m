Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323504;
	b=j6gTdRElpGINfV2nsqu5GtDMUCUnFOEu6x6UH7/UebKrQxwIXYWND6wYCL9eWbnlyCqr
	 Lg6AIwGvNGgAO5rClCoAZYqNdllIh3ArXRp1COP1wjuA9VIV3+/OtxI/0+Qqc7E0KS90l
	 kbvBFNec+UNOmwFgbay2U4+GHRefaODxok4/fWGNTxIRxitMQVCYxV5AqEnJDcXkh3i6e
	 UAOhQSO63pkdlsuCR0oRGC59rOKeCJseVFEaXF9ZGrn+DlbzANKwUil6UBIizGVKOcoyc
	 VoAdB6jzYW7tJx5pOPPWkavhy99dx7eSnlqZOE2t6uY3FTbNZwfQw2uDQigo7lLCpHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323504;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/Mp1draI+RQDwcL65oyrE/eLSGoqX0XsUInAs51c4po=;
	b=N2jkpURUKIIZvLk3GR7ZDncHpEWzwH1+31QTRz6J/ndvx4FLmbRo+9H2bnFB3Nx5RWUn
	 015U/HfBoeB6yg8abfYE6y7h6A+73wBOl44HIpwX5AIm1mWj6JMAJmUIxczLdx2Azj7vl
	 T098YOvzgeX4mlWhgEkfue21D7TzzP/IMoa1MHgGmSfYL5qOBnN+miJ3HL+ewS8fWFYzl
	 qhZR8gVK7noFW6WvhvA0Dnf0UWbl2+SLqawys1zH49XDPaaFwlJTed4rLN342rhWyAzJe
	 XHn2b2iJ+KPjKVhD1myMetzMAPPN537/xcbPANAfWGqpnVbkpCoFEaTrbwTaI1JOtHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jo6qhziu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dTY8yDEs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 790F4606A322
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 08:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 790F4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jo6qhziu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dTY8yDEs
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5XtUq4029505
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 08:31:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/Mp1draI+RQDwcL65oyrE/eLSGoqX0XsUInAs51c4po=; b=Jo6qhziu79O50YqS
	ZE9vfqt5Gaf5zvcrZIez31cnXoeA3mCwOWEwjSsBNcNMQ4NdbmethzcySyHkW1EG
	P6U3qDnCatTNQuKhFUzVD0DJFHHv2OoMmsjRAEpko/mfvW3XF95UQGK1WD0zLnXB
	uLL4i9A+U0ao0vpYfDsewKSsTY+xlhjF3UR9mmjAiLq7SY/OZtQ4h0Y9K55boBkn
	dUBF6nFCcbYa4qUkGHwNgMrZB9Rl8LcC8bLsxlYlOXFnzhDQtRihlxF7MS9v0Ill
	n8K4cSvTbr13fiuQa/eE9fAASWjOZ3fQm//AmTK8RkqJ2NLVqxMHWwl34j9gKZlF
	er7vnQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh08nqc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 08:31:43 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2ca26a454so6948137.3
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 00:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797323503; x=1797928303; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Mp1draI+RQDwcL65oyrE/eLSGoqX0XsUInAs51c4po=;
        b=dTY8yDEsgdC6J6l3mlB8PKGNNhPXNE1LHDeiIDB4nm9Q4FzitFl8q3to2Fe36rIkQ7
         6GrC6WuVi2XYRuGp0cpLMNMTRzfHwf2DfWD1rs86ziR28Xku1kwfxyC2cMPlW93vVAff
         1kGdSZNm98jSKkl8jxjVwc4d2TJMp00dQnaEoYjVOalTSAxm96qiuC+KVydO4f2lRsHD
         98xdAyQxO4HhZPKHGSBFSyVJFvEvrlOftLVhKBxU1BFiclFrAhaSSm7Tc961G8yDg8g7
         5OBwKdxSvuNctBxDUpBR3wQNbLfVbI+6Zxq6pXEehRchAY8wPj446CTxBoqfz0Eg/OJG
         FIsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323503; x=1797928303;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Mp1draI+RQDwcL65oyrE/eLSGoqX0XsUInAs51c4po=;
        b=vFchM7MbkEukgHR+9WsEzK/Dbzl4HjsOWpwNcrKXc3BRlWRgibbz707kx1bxA4jKa9
         cj3LbRNtToMWrJ5NH3xLvdM750xPw3S0HIKjwKb0Flf3oC1SHOZ8KT9WsKP1ZFxsUBJ1
         m16drH6gOC/NiKJXuQqvwHqudKEcsZbsuEKBPMCaPGLkpdeoECUQkOVuxoCGzNgvrA74
         K1JUBMrWXYssu925/6cwg6Dq8yszPSfnjSYPVnTKPQHnKHPAPuQ2pDuMyEDLwMSxsFzd
         LFeX3hJXCAoXhOTW65PRQEl8cnqQOx9AjcDE2xMkMk/G+397UR/8bHUZGBXeNgP6CRGg
         RDnQ==
X-Forwarded-Encrypted: i=1; AL+hErFPs5QjCGAl8mpz0UZncaRJf0s6Uq1m4Wg9DPoeXeiX2ofL6A395bxSjpy51BGnxyEhcFWVnQVCTWw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE86sLeJTePq4cMQ+92I7aRtu6Wj48rssEAGxX5i7bvrejnM+CV
	GIy/eVVAEFcL68G7MFe5vS0EUMidFsFzpSmo8PwWolog3IPj82GF9ItO7WPgzF+my4bw+AHzc82
	7Oknb8Wljl1q/Oeh0lL/0OBE32eNSEdwMJzcpeRLTqdCRga8jQATxvzVdukETYkc=
X-Gm-Gg: AZFdTZcV9T8IlGV1ZcZUNCKjp6ZLzmcLXWxde8297hKHBtSUa8OgAvWoZy4gtMg81eQ
	/MxmDy2d8Qpbhwz+QqhUzhgfeaeB73WRk0uDw/V4X8eZJjllEZgF0cxOAboivJVl98fWXgvq+nz
	ltWPxaPc+P+fzvi8cIRnJmVkmGVbjEesIqKt6F5p+40iQ4XR0FhcfO4bWlFmg6QYHz/EZR9XC0c
	0xB+SSF9CVV2Fl3yyFEbBnNgWKMz2lmT3BERLWtPaJnrMBhBftCUZjCU5U9Um/Zl0MX+/F0s6k8
	1Vd5tnX+9m6wBGhZK6sof3l/H6FawZ5Xx63Sb8Cy9XCOgvJKGvxtBZcNzd+d0ipO7Hmehs7S929
	e5x23OB2MrZ1QVE5zi9ulIzXVQExQrXCyntTCOcJ3ReW7DZrqHAejrvnrtP57mNNz26vKM9I=
X-Received: by 2002:a05:6102:6389:20b0:7db:228f:226b with SMTP id ada2fe7eead31-7dbbf0dbc2cmr355802137.1.1797323502701;
        Tue, 15 Dec 2026 00:31:42 -0800 (PST)
X-Received: by 2002:a05:6102:6389:20b0:7db:228f:226b with SMTP id ada2fe7eead31-7dbbf0dbc2cmr355777137.1.1797323502220;
        Tue, 15 Dec 2026 00:31:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805f0f282sm457590a12.23.2026.12.15.00.31.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:31:40 -0800 (PST)
Message-ID: <35060222-90ce-4c7b-bf48-5b939bd61ad7@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:31:35 +0100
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
Subject: Re: [PATCH v5 4/4] arm64: dts: qcom: shikra-iqs: add M.2 Wi-Fi and
 Bluetooth overlay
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
 <20261112083355.3884737-5-linghui.wu@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112083355.3884737-5-linghui.wu@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX4f5oQuPCy+7p
 80MSNRh2HTiC2w+epGks2zZc7n56WAvLpQGahx5yTX8FZnNAiFmd7ZYbuHmIqRFjWaC2RePt+Ah
 heU8PakqBvKSdnetgckJVoxS07XlbkhFi8AMRisW9lv5axfzgBdhAti3EoQMB+ST6BY8xsnyMXt
 B5wP0U/7mPsmhzb35oNYP5RilKGYkxXn1M3l+jIVKCsHc7B5C7RxNj/oQK1vDNfj3ZtIy4myZ2q
 4rc4DZCqN/RcWh2J+V545OHMgMl3yhlVL8PEw92DOV6QVt0ckEu9TlU55Ar4Eg1LTbq6WWb3mg6
 b6f7/y1QAPsolvVi27X08BZjV9H7JjsSQDMpgja+B+BpLVBXBtNMgZw1+qJzh1dH1bra0PC9bJG
 YI1I4X0G75rYHL3O25M8CkyODx0ARAUoCXuQxsUv49imfTYNw4PpYm/ia9rJS6+8P55Br6OxgcC
 q897xpfDeuY3qQXi0Jw==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b20faef cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=m0GooqhY6AUxzO5ot4wA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfXwEEm8GmECOHl
 E0r8HXxj5GXa5BkPOUg5/cwtSWiKOdQEahzIfHLx113Weevhp1cNKyp2OlGspWOKdbF8JBqQMTw
 3wmo8pLmPUJ8E3mG91JgCrRyGzbJKbk=
X-Proofpoint-ORIG-GUID: BoS55Avfh1dviU6bujMuar68LdI9wg-U
X-Proofpoint-GUID: BoS55Avfh1dviU6bujMuar68LdI9wg-U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150033

On 11/12/26 9:33 AM, Linghui Wu wrote:
> Add an overlay for M.2 Key-E Wi-Fi and Bluetooth modules on the
> Qualcomm Shikra IQS EVK.
> 
> The Shikra product design supports either the onboard Apache WCN3988
> path or the M.2 HSP Cologne path at a time. The overlay describes the
> board after hardware rework selects the M.2 path. Disable the inherited
> onboard Wi-Fi and Bluetooth nodes when this overlay is selected.

You can keep resending patches all you want, but if you keep
ignoring comments, they simply won't be merged.

https://lore.kernel.org/linux-arm-msm/3v7ya2xot7tjklzw2docgzt3vq2d2lwqxnaiux3ehjqg424rne@ealrgump25o6/

Konrad
