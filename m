Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796814610;
	b=gT9B7PaVzBM9JbtesEJrnZ+Xi4jl8ZWa6Sv9UmmS+n/3xxtg3qw7p7whG/0PYWNlgQSt
	 BhMafWRWcWg4Y0xFl1No2THPvanIOchnAO+fPySUYJvgopm0NyxOelN/RZLE5mIKPLD40
	 TmpJBWCCJj0YAaZSIhnrO3rSGmxtflwDLkJ35IxlUZSvroQHLlXbpelcQBPU0ue272lym
	 3YY+ybFH4S2NiKdJPRHkzKBQz6wyS0zViNXN4mwhNQDe7i49rvsBB1ruCFhhhuAfbPnLa
	 7QvBGPre2ETEmzP+UDt3tS9fu5GQb0tgZQ8rmVmqfQ6ee2H/7TfrhFAjAivK1QJotHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814610;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=S44upMRARMLp9agS7ZYPa0fqlTMvwwBHwEPgUFZGYZA=;
	b=xF5WxG1YZjk7O6HXKDuKfNkYlh83lhWolLXrvdtfT8IjDRJWGKa3cfQ/PnCUXvIzgxV+
	 HGWn3cUr6+Ovr3XzgGpiMF2zrjyA/1FOhDPMMwxXOoXq9roRoHG7NgI/k5eSbTR7Zla/T
	 FUwvuRwsYxls7+tr/eeBc5mlQyri49RltPBTnjE+cyF4abCq2xIN4izEfMqHE7pnd2Y50
	 5gtvrfCx/GFcFsZC+e544OVIn+y7s1kPOt6faA7zg/3au97uZ010HidX1jUqiWCG3+TyD
	 K44/HWXjUHTNsg0L/pRESa16Egz0vbig9KLKcTJCjCgS3gTolsK+mv+jJMQ5Pw5y8Sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P1sy6ZfR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XR83KYtw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7FB9606A336
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 11:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7FB9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P1sy6ZfR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XR83KYtw
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASM9k1498682
	for <linux-pci@vger.kernel.org>; Wed, 9 Dec 2026 11:10:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S44upMRARMLp9agS7ZYPa0fqlTMvwwBHwEPgUFZGYZA=; b=P1sy6ZfRjpApaMOE
	Uc7Tm+97Xr7aM/Uz3CXkvPhnPw2DwyJYfQJdTILT4OCidtmVvGy7AxgXtWSu5qHB
	xtMls4MZAnVmJO50s3MIRzMxIpKV8+eZNjaIKLvK7fTy3ovwdfi7iaCac34Oz1l8
	RPlO5SUT/5GyVI21Ny5z7DNcNwYocxpzOYiTsU8PxBSCND10Ev53yafB22FNakzE
	P+DkmJ5T3UzkPuXHtlzlFBpjGJhSM4HU1wr6ytipDDlQqeVN++ydcBf0RwMISJ/j
	y3bhIFbpcQfg5oFbeimc0GhuC0NAMuYEOcqh6hPW9GfFmoFDRoCT4SFfOs87u4Nc
	9te7eQ==
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1b8uf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Wed, 09 Dec 2026 11:10:08 +0000 (GMT)
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4b2d1eb484aso720135b6e.2
        for <linux-pci@vger.kernel.org>; Wed, 09 Dec 2026 03:10:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796814608; cv=none;
        d=google.com; s=arc-20260327;
        b=FOydsQPBzpBgJIw2SGz9BONXTotYXyXI+jDiHauMw3+kgms8gH816Bv/iBGFTMNahx
         mAlA68hR3jV6Cl0UcwYzgV3hdk4mkRM6/DouW8SNinWaCfp1w/ZQslo3doCBzACRQAAB
         x3X3TdZYorL3ZVYrgGZFqD3EmW89YMTD4vaQ6eQARsd3Rp+qysLHhg28leTGLZSVqTg5
         NIbqUsJPM2Hn0EmdO2C0YQVNaaDvmm9ygSkVhpLsnlm+R2Ti5jLufw/s2UtI7LBLiMau
         NJ95N4SpcyGSU+LPg4OTMMZAo34MYRn51h5pe2zCuEkgIeI2+X/8lTkWPT5UAw6An+zU
         ZUmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=S44upMRARMLp9agS7ZYPa0fqlTMvwwBHwEPgUFZGYZA=;
        fh=N4XpqKRH+yth2rpIKhIOP/wbgTLo7f3fRPGAbnZL9uU=;
        b=IrsCEA578/z+bWxwqY3nnJ/8tx+waobrh0ZwTjc0/BLlMvnt9TxosejV9d4BntmbMI
         DA/m7N+2/aTaIzIBKb9vQZNN02x5cFufs1Who91R/de7E8jwPwN/jkjtnfEDxUTHOom9
         VDYFKPS23aGU7WE0MgOQlCYxrZCGlkUjLxdsdhqmfj5ZyGLCToiQ6jOlvhAllAGr+3cS
         B+3WwcVYnHTtRHAWIs7d2CMlTF95wV/Wxj0+b83GdJJZTD1OtVA4I2OGA+N6BZps8RaP
         sDVWqr447JiIbconm9yiWTcvHKMeyfQ7S3rmbbXFhVQnQN9ZVLrCiXzB8tt9Uec9jbQr
         kfpQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796814608; x=1797419408; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S44upMRARMLp9agS7ZYPa0fqlTMvwwBHwEPgUFZGYZA=;
        b=XR83KYtwi93ZsWus4bNYPzp3iY40md/2SHh+xitured/z0aKKJP+lSLCQaoFyulWeU
         3u4Oh3QvSjT+Rv9F93ggX5V5C5kr3FUxVY6y6jAl9j6uNrz99OaV3h34+JUzbxlzXhPY
         FBAUSlAIOsfUcb57gAIKMvGiBZ8ZSzRuGdtqgOZ/NMWPWHLMg0BY6ITrtD2JKzOnVzBm
         bYJFBRld5/nHH3ikZ7j8qDNEr0x3DRDcX3qOrn9QeQI4Q8Ml8dAxkVg3imx3TPP7TkJC
         bnRLzwEmfsQxQMgZV8pUcj9xatCJnTQIiIwiG1Ob1Ls5t24ylh4L74zxNQrp2UpDwK7F
         8Anw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814608; x=1797419408;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S44upMRARMLp9agS7ZYPa0fqlTMvwwBHwEPgUFZGYZA=;
        b=fnopag0M++jNZ07CVCtIW317lYVoIBPXHXMM4uNCILRROdMrM2qmXI2rznXgDYQNV5
         iBtQL4B2xF4tkapMegSYGNpXe5+2E8vtjRefDw7gyfiMMamOkjKNrPoBgTNK7fQUVLSB
         1yG3xJlzm2QNc/dOgA+pBfePmcklQ1VUvYX26APtaLZQzvlIES8+kObjfYZAF8JySelG
         u9HS6m5FvxhmDEBK51WKShQmI6fBuLld6BnlHfC1GsG18aOvnAaIO3r9iEQLod62dj95
         FfzPIpdm+Pr9mln3Dtg7sz9fzGKIAUOWiHvjfLD8jZiImNCzgmN84/ucssOXQRtgkvBF
         BQxw==
X-Forwarded-Encrypted: i=1; AL+hErG3/kOEIlNvGh1tlbbXE7uyv1wsMYWb2J0LEdmEl5v3vHF0S+Ubfnh4JNPMbKkQU0HbWueW6TceK9I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcsuaLPjCvNhumfcPoZSRSoFI7sBk50tqb+M4ShRDeS24YITEK
	1B9HVkZFy1XK/SIVjpVYiXLQllNS6M1tds29wDZcZVwI9Ul7EW2qQJuTw3q5XW7Puq93Qbobafd
	Mnj/HPo3jiyrVccmJNA4I3PUIjZH8vgOPwTvgqs/jd9ErxB3JS3JtGz4Mq7wuwRudOmRQnNghVZ
	9plFcvU7eI0qJIZNomGsK1sfubRk1btGGszQ95xg==
X-Gm-Gg: AZFdTZd4aABffRbctmYcb1452FAxAO4bygUjtvFVpCz5I1K0LbsgKTD903Gp01wZ9YF
	BWMe0Awh2FpEggB/Yq2vePNGS//vRzOjU9o4/4RTNHW0SPMx8chmAX8c1YWaRAUrp6YTbvhdk22
	e48z2Rmh3KdQC85w2UDAnq81P8SC8FZ2N+3sO7c4TERJVUA6Lhktr3GqM=
X-Received: by 2002:a05:6808:5094:b0:55b:f88d:919f with SMTP id 5614622812f47-57f93f01019mr1860325b6e.53.1796814607782;
        Wed, 09 Dec 2026 03:10:07 -0800 (PST)
X-Received: by 2002:a05:6808:5094:b0:55b:f88d:919f with SMTP id
 5614622812f47-57f93f01019mr1860288b6e.53.1796814607121; Wed, 09 Dec 2026
 03:10:07 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-nord-pcie-fw-dt-v3-0-b77d42b85550@oss.qualcomm.com>
 <20261208-nord-pcie-fw-dt-v3-1-b77d42b85550@oss.qualcomm.com> <20261209-didactic-eager-coot-ae6f5f@quoll>
In-Reply-To: <20261209-didactic-eager-coot-ae6f5f@quoll>
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 16:39:55 +0530
X-Gm-Features: Aa3M54rNjyBXkmcl_mnU9S50g7r2nJ7PFMsLe5BNp27h7prGw2M9ylB2uUMYxw4
Message-ID: <CAMyL0qMRJX1-QOakf_4rO_=jo90hwZd0gOkgKuQLtEoPwacOvg@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] dt-bindings: PCI: qcom,pcie-sa8255p: Document Nord
 firmware-managed PCIe
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-pci@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: 4Bx7gtfmwC-r4aGNnWOzVsOFUp-sAw3z
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b193710 cx=c_pps
 a=WJcna6AvsNCxL/DJwPP1KA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=pUzeMeRbgrvGF5D9xiMA:9 a=QEXdDO2ut3YA:10 a=_Y9Zt4tPzoBS9L09Snn2:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfX/3XU/hz2sWU6
 TmrluS4AtrZppzzt9Cw0zg3kqDjd3YITzS99l3cyLhIuPOpNOaWIBQPle/guVVrQafQYKaeORng
 BDbEWjpA2j4xvHMSxS8pGgZt7G3BPwhNcRJ3vmDRLtHbU59AXfvnzFIAsw0m0GfYnTf9TuOWYZZ
 5EZtoDlLQR6fMTVO6zf/R5JF8JP0B1wTiO5nU7MTej6WYAuhTjCQIKqpRS3pCULWxNuj1zwxYLH
 m8fXp0YJTz+uLon+CBYxVrvBabosXbr27vKxxqqtxVI3tDaT8ydBsXNcULuZRMDW02pt+Z4tGDX
 Yn2o5J0mPriTZ+NMrd6tfWJyKXLHIraahIUe6UisN/Ustxa0gYMRnQG97CjZ4YV3sd5l8aXOMgS
 elHwdFGh7X6sDu4itzaeE2QF6amfMBa7Z8H1uGrAGDjGyX+YxdUyL9/82XTXdwQuA0cf1ki6B1I
 MuAcqvx5xeeVikUEoYg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfX0YAk0KkyYgKX
 5o1wwWVfF7rSi5zNz+e9lrwYBUF9BvI9id4QnNwWkkgYQcAqMYLw4YyRYEy2BfQl2+9DCqIiNZe
 OBKPxlX3m3nAKjgkFFfFxhqlElXNKtM=
X-Proofpoint-GUID: 4Bx7gtfmwC-r4aGNnWOzVsOFUp-sAw3z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090041

On Wed, Dec 9, 2026 at 1:58=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.org=
> wrote:
>
> On Tue, Dec 08, 2026 at 07:15:55PM +0530, Mrinmay Sarkar wrote:
> > Document the PCIe root complex on the Qualcomm Nord SoC when the
> > controller is managed by firmware and accessed through an ECAM region.
> >
> > Nord's firmware-managed PCIe controller is compatible with the SA8255P
> > controller, so add "qcom,nord-pcie-fw" with "qcom,pcie-sa8255p" as a
> > fallback compatible and reuse the existing binding.
> >
> > Nord exposes an I/O window in addition to the non-prefetchable and
> > prefetchable memory windows, so allow up to three "ranges" entries.
> > The controller also provides a "global" interrupt, so allow it as an
> > optional ninth interrupt after the MSI interrupts.
> >
> > Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
> > ---
> >  .../devicetree/bindings/pci/qcom,pcie-sa8255p.yaml        | 15 +++++++=
++++----
> >  1 file changed, 11 insertions(+), 4 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.ya=
ml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> > index 1f2d098b8638..349099e300da 100644
> > --- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> > +++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> > @@ -16,7 +16,12 @@ description:
> >
> >  properties:
> >    compatible:
> > -    const: qcom,pcie-sa8255p
> > +    oneOf:
> > +      - const: qcom,pcie-sa8255p
> > +      - items:
> > +          - enum:
> > +              - qcom,nord-pcie-fw
> > +          - const: qcom,pcie-sa8255p
>
> So how is PCIe called on Nord withut firmware managed?
>
> Best regards,
> Krzysztof

Thanks Krzysztof for the review.

Nord has separate non firmware-managed and firmware-managed PCIe
implementations. The non firmware-managed controller is identified
by qcom,nord-pcie, whereas the firmware-managed controller is
identified by qcom,nord-pcie-fw.

-Mrinmay
>
