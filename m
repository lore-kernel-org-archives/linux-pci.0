Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796881289;
	b=s1wT6q6sVCQN5QdmVQXXwNDLo2RxHINlYK+mx1PSW1Q1YrTZ8MabsavUaTUbqnTijCDg
	 Qm3oPee8tkcHlbJ+l4clvo3acXe1FQEvtp4ttPLBlGAk/oNDPpNAiAn/5pMwceiIwsgZK
	 J7aQYh/5P6m/vPKyY7W7QB8juseRU+w3YFIT2FJ26DQuef2I44yUgOmaDW4weFWWLsMOz
	 PkA7T/SRg5nodDJwrhZvz8YSoQ4ZcfdeKXhw66ICjduOIBbrvYKAXB4vaKr/vgrxMwBOw
	 ZYH6IEU0B3ZfUPz/Z95mVqe6YhMigLaK0kV5KUpWz+Erdi+V51YUTHnd6NIJyJz94PQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881289;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kAm/FjE2m/WPB3fhA1s/HjW47QDX74oJEH2xGAyobds=;
	b=IZFuOreHJvGF1TD+C7KOWMLPcsLTqUKbIqPByLNvlrz4tGdUkJnOJ5KlUS/pI670e+Br
	 gK9FIq1WOEiOKqsa6N7wEXy2Ya2vAuSEItqwrZBQ6MhFFnDJszGgvEKWXHgaCglXA7BuS
	 m4T4EMQca1n8758RV3i8iz2Hzb6UvCjLWvZD+qPzFJ5478dbSkhbTbJB3Kbm3KI3yoKEv
	 RUSeyGhzicr7kVF1DjPOtpriVlFIxzT3udo3HOaSz1wy3Bgs7gZbnewiOrIb0SBZTx+89
	 lPAa69Ucb29rDr3AjqrlqLyrt/w9Zh4juY9km0md+9Uhp/Y1w0ncj4AG19SBx227NbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="V+/Fj92r";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KFnjw7RW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A57AD606A31A
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 05:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A57AD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V+/Fj92r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KFnjw7RW
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9MXm1G2749118
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 05:41:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kAm/FjE2m/WPB3fhA1s/HjW47QDX74oJEH2xGAyobds=; b=V+/Fj92rTXXgn6Kr
	JBtTCcsevPPF1Wcb31FNSsssDUtRB5G2rYGpfsl82dCUlaeNXBWPGxgSgeCj6iP8
	yX5VrSJLTR7drMiRJgImMekqvQH75fVBlbba27KZ7xO/A3iiAGkYRZDNkrbUAZ9h
	zmZi3VA0YR0RfYrKldGWfan+5owpG/ZVHn1Q+IGQnlw5bqKp60VMyXB1lkITNP50
	UWlS9mQF97dmxtDrmgRFXbonj8HcYkt+hPWxeJu3vxSt7uhLYFGbYlYCsSa0ogri
	LIRF+l4Kgklsqz5NPgvG9TyOodgfl4ZlkdgRKfKfggw9eQE70OnFscLmIA0Gte7G
	a11iow==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3bap67-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 05:41:27 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-863a494dddaso792206a34.1
        for <linux-pci@vger.kernel.org>; Wed, 09 Dec 2026 21:41:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796881287; cv=none;
        d=google.com; s=arc-20260327;
        b=eKesc12TPB+ro2QW+OTTRnhZe0B3whlkSpwyGhpiG1CljlFVVLfxnOLHU1KZCdBIOr
         ZWcY8WXPhQyfhsr+WBOcNxvfO+4tN84Vy+cYGSLwyAfHaxhwTAlrKrC1oICR52JR3ANc
         A+Tz0NdKiRXEjM7w2bWabi3aRVM+8PcGr4ACgF0IemZarw+qHv5JTMrCWRlG0IFh9/DR
         DYQlJ0OkqxtC6A+BbTALbd3Fdam94OdOK5+hRnJFpPK4cUulCC54hPWgA5ncIXwd6wD8
         X11AtforUWDeAAWvVXX5pwdg24zfAYgRDWPkBpryLPh4RFCVIlG3HN/2rHd7sV/tNka/
         5dfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kAm/FjE2m/WPB3fhA1s/HjW47QDX74oJEH2xGAyobds=;
        fh=+pSiSFD9n2gHnrV+TcvNlzRqAE0dbgsvHEtEZtkBF6w=;
        b=SnKThDs68bu36zaqEyNJ4rMa1C3RiK1Da9JjXnVcPpzjleLEOGGJ07GUiUTHvtiavl
         6arWySWP5NZM4y2b6OrMFusI2CtvnCaHh/O7/7V+iQoJb1Xzv5teWiZCELq931SIDC+P
         LErNXIh/+buG7Jc+Sg6PjYEXhrgPHRKyqz9GM5U7uhOERJAi9vyAKlJc+7WoTVjQ5AA6
         KeQebj0JdDMob5hHj3LGmCgSWoPq9joRwaICxezb+ydz6BjeuCr8Lhq7RcTNp7sGac6T
         NIhGBN9+xeQDRqUxDnwqkvn1paIV16rJN8GE+7fa7HxylfNYdbJDkOT9QUMNPwOH+nWx
         wLPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796881287; x=1797486087; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kAm/FjE2m/WPB3fhA1s/HjW47QDX74oJEH2xGAyobds=;
        b=KFnjw7RWsh50h7lQyClBLZAPpbz98K9rVjmTY2qEfL70jCvsyW3ojy6yqh8jAFVmzH
         FRb8/5SIqb6C3e8yUjMvFvzHk9rUFv0wjnRZhHost6wWouSlWF9K6j8cMbeOLY753cfK
         4Q84q/XdlO43fhCLA9HnuV3D+QZuc5s0ga+sVKgZMoZYaX5BVsXGXsy0OGgvXKFwCNEn
         1Ngn1PjZaFpriBu0G/8H3ctx/vsXONxLHyyYvKTEyJfXGO/RZkYJqvYz8w2XyAwvrF5q
         xwuX8B5PUdW2dUY5cjfHUSwsCQ9AyLjYeu7S+/QwEpY0QjX3f4kyMO1Q5zU1ckpIR4FP
         Jvzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881287; x=1797486087;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kAm/FjE2m/WPB3fhA1s/HjW47QDX74oJEH2xGAyobds=;
        b=NT0XMsy5w1IMCwxHBCEKu8JZ953uowKvN5bEvzIWozsU0v7j+PlIRY5JeXACMxpMoB
         nHodp20+RSD1/0seIQ+rLu+8fLqHnleGI/Yv09n9UO73G2i5tBgRfnMTcZwAHWL63xHF
         BplnxeQ/FN1HP/N0HUTYQBvq3U2GSWUyDxvY5KpRbqEIycanw5CbxdHH/lhtLPVUtKeS
         NZtBL7q7Xc4ZnhXkPvxwokcN+zqXUllnIfk7NUBuphXr7g2t8Tm8LhT7vStRmQfiDnFV
         VGPDEFQqp6N6nD3C2CDA0B0crFs0aZKRSdJssmx9Ual/eA1+/lB/GK2pbRRXwW6J2sob
         uEJw==
X-Forwarded-Encrypted: i=1; AL+hErGarRLgza7okinFnEmHuPJQTeJ/0e/iB4eAIZ3I62kjLUg1JzIrP9gvoFADV/tqhdyiISKsli9cMOA=@vger.kernel.org
X-Gm-Message-State: APuU4Z837/R3hAx7MUmKEIyFpM3eZYM7dXVCixdNRmUJan5UG0mD3GIj
	5ZRGLQ7OfFE1hNwmfvoSEEpS9KbhwbXl4yBAunqa1tKYFj+nP0NCXzWsrJ3MYFWFYb0nWVV+3JU
	C7twznjm/WF4sFPc5zgEPqX78aOggIGNEr/umEVLLtyTQMGhq/eXpq1ZhP6O/mdTJneXXaVkgRo
	mQB1IUNRLjcZ62orVPETD4wxQolT6f/43wjC75AA==
X-Gm-Gg: AZFdTZfKX1Qd24rIbvP72Gp7RSU1ab6MlEIhFh3NkU+yXQyBHfuYZf6RWk7DHt8r7DJ
	w+XpXUWHhkw+k30LiP5I3T5NzOPr3RamjaspnqeRrz3gY3O+OUAHfiQflBIyrddHthxqLMzT/MA
	0ZP9S1k8xwpn0wW8rWT+nkfmvdPZm3vhIxKL5bctbjqGQ2k+KYKMRH/faOyA==
X-Received: by 2002:a05:6808:3023:b0:4c2:e32c:1ee2 with SMTP id 5614622812f47-57faaf59361mr1430618b6e.22.1796881287089;
        Wed, 09 Dec 2026 21:41:27 -0800 (PST)
X-Received: by 2002:a05:6808:3023:b0:4c2:e32c:1ee2 with SMTP id
 5614622812f47-57faaf59361mr1430604b6e.22.1796881286670; Wed, 09 Dec 2026
 21:41:26 -0800 (PST)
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
 <20261208-nord-pcie-fw-dt-v3-1-b77d42b85550@oss.qualcomm.com>
 <20261209-didactic-eager-coot-ae6f5f@quoll> <CAMyL0qMRJX1-QOakf_4rO_=jo90hwZd0gOkgKuQLtEoPwacOvg@mail.gmail.com>
 <30e849fc-ddc2-42b6-9566-59d31cf2ce30@kernel.org>
In-Reply-To: <30e849fc-ddc2-42b6-9566-59d31cf2ce30@kernel.org>
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 11:11:15 +0530
X-Gm-Features: Aa3M54r5qnkE568pDAqiHxELobIW2akTVh8_wN6F-Zl9X3SmNoES1-DNwrrtrX0
Message-ID: <CAMyL0qN5B5wq1JRAjUj4xxUiUphM8Wsw+Z480J0n7Qf46VDdSw@mail.gmail.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMiBTYWx0ZWRfX81ywAx+XYOcA
 /mnON2lo43cykMCoPAbNSCxROLsMdPGqsciDtKeiHmMoBXN8BU6aZWt+b+n9VoziouDAL2qdKaH
 467RNbQu5K2426viQ4/d7aO1RrV8ygI=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a3b87 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=2OaMoXhupKPQfH4EiNMA:9
 a=QEXdDO2ut3YA:10 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-GUID: Tg57bnfrCz20bPqZcQp4Uusd90bEDgk0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMiBTYWx0ZWRfX/4iqWP+ZodxC
 XR1FNj4O8/iUK89VqiAotj8UT/UaKGeOehZ0D2fHxbIdWNNunNQPfJNXZIE8Y9Ni8Meij0IaEEu
 AP6SKp0YTU+fiOWPL3VeV5/liAcBxDrn6oIIpoyGjmlKHbfyIIXK7QbFicK0JBk34MFbaNnBxFC
 7Q5jEdbAS8LSxZKMqy/57+F6zOXlPZ/clu2KKEbQyc8cptI8LoZijEe9sxssOnMTJUWdebDyzNT
 k1XhmHJr4Ew+Smrdk8jnwthLsy6xjLTKbtqJWPBzNriWg2FApSdv3dp1s1WfD/5XUSHUtk+8g7w
 u1zYx8rDAc2A5HYLPnBCzDMSZ++9N9E6JEhChIYPPPPCv3JHOflMXIWY0frvlb99FaaEJYdrYOr
 ORLdDyvVetqh0xM36S2raGNJX9jmV34nhAj0J7Zg+2ZW639XXNbjBRJrBPHA5350NoWwKorfdkD
 4S3cu2sFqFV8asGG8nQ==
X-Proofpoint-ORIG-GUID: Tg57bnfrCz20bPqZcQp4Uusd90bEDgk0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100022

On Wed, Dec 9, 2026 at 7:24=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.org=
> wrote:
>
> On 09/12/2026 12:09, Mrinmay Sarkar wrote:
> > On Wed, Dec 9, 2026 at 1:58=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel=
.org> wrote:
> >>> diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.=
yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> >>> index 1f2d098b8638..349099e300da 100644
> >>> --- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> >>> +++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> >>> @@ -16,7 +16,12 @@ description:
> >>>
> >>>  properties:
> >>>    compatible:
> >>> -    const: qcom,pcie-sa8255p
> >>> +    oneOf:
> >>> +      - const: qcom,pcie-sa8255p
> >>> +      - items:
> >>> +          - enum:
> >>> +              - qcom,nord-pcie-fw
> >>> +          - const: qcom,pcie-sa8255p
> >>
> >> So how is PCIe called on Nord withut firmware managed?
> >>
> >> Best regards,
> >> Krzysztof
> >
> > Thanks Krzysztof for the review.
> >
> > Nord has separate non firmware-managed and firmware-managed PCIe
> > implementations. The non firmware-managed controller is identified
> > by qcom,nord-pcie, whereas the firmware-managed controller is
> > identified by qcom,nord-pcie-fw.
>
> Hm, are you sure you did not invent a new naming now?
>
> Best regards,
> Krzysztof

Thanks Krzysztof.
qcom,nord-pcie is the existing compatible for the non firmware-managed
PCIe controller.
This patch introduces qcom,nord-pcie-fw for the firmware-managed implementa=
tion.

-Mrinmay
