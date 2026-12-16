Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797444501;
	b=Ii+XCE7Dh9pFqYnyZbj0wKW74/7VzB3JTwP1nM2fpG+CSFfq3ND15tNzGorkZAFsafr5
	 PWwfPdFQWOx+7Vm+tA2NXJ2Y7hYT4mE3zbzMT/oCpMVb+6Vw2ZL2yfgZUImqb3oQHhYWG
	 xvjpmTqN4prwmnWLvm1tf/Zu27WufY+90QAicF0kBYaROamwS+aQT+y9V0F1DlA6OaH9h
	 X3NRusHh6CbDv8avapAyHjvP8bTtX+/BbMoTQfJuGPcWna7n7gM9nPb8S1+alO797NyJF
	 KXkNIbh4mUzwcDdEy8bVyC3dYZWkBq6knsw8SoC7GAjaaEdwfL5THbvsjxvv8hx/v7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444501;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tO4Hl3Qmy1ezCk+DAx8GyKI+E6efFfuQwnN47TgVB4w=;
	b=x7D8EgmqY0uoaxvvxZxTHvYWfEZeU0XdbeHLo/666mKzPemp3wwwhBwaDkOrbYvaVHnR
	 3wLVo+Qb7QDjTAw+giosMXuXeMYWRVEufMqAq3aVmNqL10dhQ0CQiI+I/zxTILWJAGQBx
	 j292WtAc/MS/yZQMovZiEcq8Y9Ff3b1McnmM5a4SGPbCu/xm8pvll9CyexBg1pKUVpNpX
	 GlEQL7ka+MAec6nK+2XEQGyl0UEv1iLoHeKNdnNAhcY7PmvNz1hnTtI5lCen6G6LX7cDL
	 TzrMBxJbgmeQVmrRTC+9Yqws5HcQNIv77jYoh5aJZyoAoXbXPsWErJUWdj2UkY2KCug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lhrI+WQh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A7Ay0FX+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920CF606A326
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 18:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 920CF606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lhrI+WQh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A7Ay0FX+
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFp62E1970417
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 18:08:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tO4Hl3Qmy1ezCk+DAx8GyKI+E6efFfuQwnN47TgVB4w=; b=lhrI+WQhMsE7fUxq
	XedTVj/2YN3d+WfO6Nd2RaEXlmrLtogUB2RPuKYozy0ampXt0pih0RGk5XrfZaBO
	wFEkX5Tez7CEEyqIe5JskjqnQvgUmSImoZvbybCIxwGRMxz+vBJy7UyaZksctv27
	3wF75thXgCpD+CTa+o8hCukgoxrOhprTG/5sUyest+f64rjjFuE9SLDO5Vc5whph
	WTAalJ8hQ10auUWmxuOYcfOZy3F0t5TlyLGWTIstTZT6aY90ti7M0rUKzIgvHg4Z
	L5CJp9bErBSuxOF7ie41pjtn4TlS42shKeG9XnC9KutzBVxo2fNMaBY3NE9aCz+k
	QIlW3A==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h10t5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 18:08:10 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-86619d9dc76so1359851a34.2
        for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 10:08:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797444490; cv=none;
        d=google.com; s=arc-20260327;
        b=QZZeTs4HNbPPp035geU6sdIQRoIDzQFi7QVx+VsdpbmnJEbhpyV1JLkiUoKpZ6FodE
         YeKPCZw4ypNLh0JZ7dMf9a3oxPtf2hx+AwKiyl0M3k6UEankZkEEqD9Gj8r9BvIjpdzP
         PlO00ufmVYm5xow9ncwcYQ9VRQ9nd6z+26wuV72fPYJFgWMh5vjtRuXy2YTZu88xgH13
         JBQQBv2d9Oi4O5cMwCgVGamhqbv+kGGgECLVk58U/37U4TMHqT4Jx8/oXmQvBIdV1IYO
         fJDz4HNDROwZ/txWHIeaNz70rqzlWHnN2R80EP8cS7vnSTm8QVlQYIgw9dTbDb0EgKdM
         Jd9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tO4Hl3Qmy1ezCk+DAx8GyKI+E6efFfuQwnN47TgVB4w=;
        fh=rEtEgjOQw7WCsjt9aP1PliQSfSb5t3Pq3zhGyfXmTLQ=;
        b=jKvi91hDXoxgE4Ru/P4CmE8IQsi8jvpDT3hm57H+mbQxpA/kj6v8xdbwz8nywT7lvb
         XKNCH9RxtjeXweLwXpBqM5wop0T/nHhBiXStg/Nvk9TSAdI0dN7Uiw8R4GbZRJ4ifD3N
         riCKihLWPdiJX25BtCw/NBwUVz0CYKHzNpnQe3+KsPjMLcV2uO+RMA6IH14jICK7+R87
         WKxQtYxw6OZZTro7uAZ5nlyCPsmMR7j9/qrsZwa8wlc/4Rrna5PQLJA1sjkRax72sBmW
         K1gdgbV6Lgr0rqpXu/rkUjP1UxXDqWHg4aInh/4mHPth1KmAdKd5GazB4jzZE+VYU0ow
         GSXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797444490; x=1798049290; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tO4Hl3Qmy1ezCk+DAx8GyKI+E6efFfuQwnN47TgVB4w=;
        b=A7Ay0FX+sndIP+3vkaeOpHBiZT25BsudsTXjxYzIluEPUOcRRl3oVOxRUuQCwTzrKG
         C+wOc9RdKuVucX0L5B4j1x/Q7UXvbhk3b4xFlzQ1avRPA4FKC5CTTFGGWzozj05/ThPG
         nhzgwToxvOAnsLwBSRWjmUHpzNrUWOdr1VDuPW0kcaj7BN8DlvOaaJKO1K+LawVc5AeI
         l5qJ616hT73p1hpuzVg80qBAX8+mV4G7xagBkmSnCcRBr5xXJk5zuChsbLklGPefjtl2
         fM9p1FBa/xVDemsmIxm2zoKacic3HJo1/i39BYdHLzqkFU+AISmj9KrqUpNEgGHLqSU7
         6dVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444490; x=1798049290;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tO4Hl3Qmy1ezCk+DAx8GyKI+E6efFfuQwnN47TgVB4w=;
        b=xk1i6mpNNwCH9HY6p/RAiKwAXJLH03W/4DcZkduZirOXkrunnYJ6HUrOQWTX44irNt
         qfD9AlQv7Jl2omkTz5iVvIrc+16L6uCiPyBZWUZHkdCKhUBnDZPxQgKe63I2C785xqoH
         tF2wdysStXuC6vzAqC5G5pJNVW3XhNlNds0ifVT0bIjs0lWdjw7TTTfXNCltOnMTkeKy
         Oyy19n3oDDqCUJX92Skn1uExU6oe1uCp+bWaERlb8KD0M67vlLWn7HkMI3vDyVFN8YYW
         QxRL1aPGz/HGMKs/lui6dB710WirBN7TTzXOyuH2blqkkwPRYzhUsfX2daP2b+KTNa3H
         x0/Q==
X-Forwarded-Encrypted: i=1; AL+hErFhaYCgq2E508GVNxJkiVG8/ZQvXUZREBHeA8/4tVGh/FVB7z5GU7s550TZ7ZwSq74nDCzMgSZAROw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6PV19ZZOJeiyAzooW2E5yg7Uco2KYsA5oTUUZhD9Mpgv1ZnLx
	rxEsCf9UAQiB+7BZtBv/1QcWRyS6bICTbhoHXsgSlbKva9Yo3oEqeULm3d9kunf6S6RjDQELVvf
	4+ByI+bf4kMLgVdKFV09z66jrvBhwIP9+g0HFftgawFH2hp4wmCEXjfWaiBUb1ByftLdONngk2A
	BPy93usljc8O6htnSx+LzeTgbh029ItS9udXKXDg==
X-Gm-Gg: AZFdTZeE2T0Uj/HBrOxlR17ficEskJY6RmM30I0XoCPENTIE3VmtJ4rjz9HW2+Xmf64
	KAAK59SvlJDME0NDfmhTcxZCpp3MpOG9yWFXTMBBnZ47RcVYg2WGRbF5uPKCHKkKTutcR7O//Ei
	UUaN3XBeWsTn+7RywSak5ZwbB2IUzPAfiS9m2KSOfBCIVDJsu5GLHA1KUOTJJUZBudSf7X
X-Received: by 2002:a05:6820:814:b0:71d:804:2aa9 with SMTP id 006d021491bc7-71f6df213c3mr3159976eaf.65.1797444489924;
        Wed, 16 Dec 2026 10:08:09 -0800 (PST)
X-Received: by 2002:a05:6820:814:b0:71d:804:2aa9 with SMTP id
 006d021491bc7-71f6df213c3mr3159943eaf.65.1797444489351; Wed, 16 Dec 2026
 10:08:09 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-nord-pcie-fw-dt-v4-0-f32bd46fb9dd@oss.qualcomm.com>
 <20261211-nord-pcie-fw-dt-v4-1-f32bd46fb9dd@oss.qualcomm.com> <20261214-daffy-bouncy-carp-36aad6@quoll>
In-Reply-To: <20261214-daffy-bouncy-carp-36aad6@quoll>
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 23:37:58 +0530
X-Gm-Features: Aa3M54ru8MTl3hZfFpwsn3ZwNRnDWM0akdlX9MxGWM_kqhX8NC7c_BT1VIqTy1g
Message-ID: <CAMyL0qOb3NuWdkUHsJ8b62BpusGAGPiEdT=Uab-Mg6y9ECFJzQ@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] dt-bindings: PCI: qcom,pcie-sa8255p: Add
 compatible for SA8797P PCIe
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3MiBTYWx0ZWRfX9ZY9bn58q/5+
 oESBnjUkvpDItIraa9M/ZFQBkNgOR3wxISyrqK8v7wskX4977FMDxNSUzmY9/D70fxzLA6Y/51I
 wPM0vpEqWRyWhjZPzgJC/lLQCI0kYjgdR02xqFXcXF+gzNMAJw4+m7Y4yaIrlGoovUDiIU6KXgw
 /TI8aMbMpAZY1FM+E+BRw22EAQTsXWUoi00ifzNTcfcsD71rWIi8g6JbgZjxsWSS9Bmky5sJFTN
 3JjBI+Z8yJtNq3nBYXN3WFjUG6whmWUHGcytaLVs4yHhuCwUxsr/xqPzrf5k0vDk/vDcZPiyn11
 kkS6ZclsdmZweSUX2EAHi3ZBXe6OyE67zqofUAVYPfbfkXID+y18j7shD60nXQlnSNmsDXDa7v/
 sbxjotJpMoMjhFWIArcV/EZZyx2r0WdhZg3d3zkBGIBCsYvlre2pg9stIVionr50QE9FcTdzafv
 E3GGtz1H+wzekZ+XWNA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3MiBTYWx0ZWRfX3p94NKueQd60
 0t6Kedsz/IB10WE1nAUzH5ic75KP/ep2Kgf2rvoic5VpXUpkIW7qh6yXixIBLb0kzHPQdqLAnlc
 DWU/935svWKpbnjAbkznEUkJQsfOojU=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b22d38a cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=7hYbX8fvEY51C-m_iAUA:9 a=QEXdDO2ut3YA:10 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-ORIG-GUID: yPCwOy_0Eln4IQ570KI4kvHsebjq77sj
X-Proofpoint-GUID: yPCwOy_0Eln4IQ570KI4kvHsebjq77sj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160072

On Mon, Dec 14, 2026 at 4:04=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On Fri, Dec 11, 2026 at 04:13:14PM +0530, Mrinmay Sarkar wrote:
> > SA8797P is the automotive variant of the Nord SoC. Its PCIe root
> > complex is compatible with the SA8255P PCIe controller, so add
> > "qcom,pcie-sa8797p" with "qcom,pcie-sa8255p" as a fallback compatible
> > and reuse the existing binding.
> >
> > Allow up to three "ranges" entries to accommodate configurations that
> > expose an I/O window in addition to the non-prefetchable and
> > prefetchable memory windows.
> >
> > Allow an optional ninth "global" interrupt in addition to the existing
> > MSI interrupts.
> >
> > Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
> > ---
> >  .../devicetree/bindings/pci/qcom,pcie-sa8255p.yaml        | 15 +++++++=
++++----
> >  1 file changed, 11 insertions(+), 4 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.ya=
ml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> > index 1f2d098b8638..36209aaedd31 100644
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
> > +              - qcom,pcie-sa8797p
> > +          - const: qcom,pcie-sa8255p
> >
> >    reg:
> >      description:
> > @@ -30,15 +35,16 @@ properties:
> >      description:
> >        As described in IEEE Std 1275-1994, but must provide at least a
> >        definition of non-prefetchable memory. One or both of prefetchab=
le Memory
> > -      may also be provided.
> > +      and IO Space may also be provided.
> >      minItems: 1
> > -    maxItems: 2
> > +    maxItems: 3
> >
> >    interrupts:
> >      minItems: 8
> > -    maxItems: 8
> > +    maxItems: 9
>
> I don't get why existing device gets its interrupt, but it needs then
> its own commit with own explanation WHY.
>
> Best regards,
> Krzysztof

The additional global interrupt is used for PCIe safety error reporting,
which is supported on both SA8255P and SA8797P. I'll move this
change to a separate commit.

Thanks,
Mrinmay
>
