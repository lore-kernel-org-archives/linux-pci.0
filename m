Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796886464;
	b=sfvDr0qBfi/gm7KTWmPKUa00YPKAcblSFMB9jsawsxSRWfCKVsmPvyouhFT/n0WZ3Sfs
	 5bSpDN0Ge6BXANoQtLVjkC9LKzfLLkYhWmpE1bvSfqDukAQSlSozN/CCZZ5+llAa9WH/3
	 CWEec6tpK15kOKfOIbzi0ZxCe5Ustsvku6nS+jtslyyP6wPu48OHUukeoUIqIaOgVQSbo
	 rOrD5zd6N6/c+5NkdXqKPIk5lK/1o0EMwJBFWO0xt0J83aHsbsRoSiYUZqghfne/Oe64L
	 63qj5N44ohRgGUsWMMhF4PgOY2RO36swk2pontq39APYxUE/pGimM1l9UlW7CqRGxtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886464;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KiOiuvefPN0bSpk2CC9oGXuA6ZcC5K25mrm93ptzp/Y=;
	b=w6L2hwY7RuJU1EgDv5MvMxM+2N2p26+nYJ1Rc2j5k5G6pgzyvmNx9SgEjmflaz6TbtPa
	 EtDC7wfUuqGHMrFkxAtLHANbAfAwyK6v3uaW2/OrrtssfFZv3NgqsZQ5ZfXCXYUJNZXKG
	 aHtSsTV+HuTHh6hAyvKXMj9DFWOrhvXckWYfe2Rzjyj8Mb+ICqDhYTJ4AbHa7CVzDrt1W
	 bNL01zwHvy++2vToVnihBlgLmg+9Guxr9/VvvjMK5wYEaB+lHHJj01YdfR+Eb1tZOuBXl
	 x2nL9SePB6Ztft62vsPqhizN/r9Zq6BXQRgZldPRyMkWN4Pb5rC3Pxe0lKlZCteTOYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bypXSflU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E2eUKMIV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E49606A323
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 07:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56E49606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bypXSflU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E2eUKMIV
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA4uSfZ218857
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 07:07:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KiOiuvefPN0bSpk2CC9oGXuA6ZcC5K25mrm93ptzp/Y=; b=bypXSflUcPzG8674
	/sWCc9+FwJv/rJcd6e9ibeAYyDq5VwssmdBNV/IFfJ1+3nhYOFPfieWxyAocqzJD
	OC4crfyGREiDchLyj6+xLXh8RAqv3ZQZb8uYXVih+csr9IDijc24Q1Duy316S+Y7
	oyqzV4S+dT5QcD6Y+8tMOuyQjYSn/EAjjTMgwiOCAbB5cT0LKwE43P9YOnsmBYPc
	Lbz8A/H4tjHoXGYN8t0wsvBIPVuR2pgZRckRjhT9cSt/JotfFeCoAwTXzriKFKfk
	lyWSCsESYlRdK54wgEdXxUEmg3tAmxLDIfpTXt8dMBjSLbOQILaHqjrtQ/BhEj1Y
	3S4DoA==
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqkh1x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 07:07:42 +0000 (GMT)
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8643c5315b3so2977451a34.1
        for <linux-pci@vger.kernel.org>; Wed, 09 Dec 2026 23:07:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796886462; cv=none;
        d=google.com; s=arc-20260327;
        b=aqYVH9WWTjZUq59dZxAn9odAa0WXyh3EkfmeZ/VF7w1txpzpFlTbUVLltn2KYwIsx+
         8CyS1XPG/7ZvikMPIFOeWPXPKLnRreMyEviF2CJcxBhIiM3wCe1DMesjVAtv6ZUyxphP
         2nqR/Yy1Z1vkhzRXxc8V0RIHmWlbwEP6XZyjofsAbghxYlrvgIQig/TvuDblFn14kNys
         N8bxGxBxK/J1MVJZuzpW0+RDs7rdJCg8ZDCGiviuCa+Gh+jv/CVuaocqQ2awX4CMye7S
         ZmFxcvlVs824si9xIr2TEXaQFnAjzBnhMPHFNOvy7P4h3L9I7QKIkZ48YWBP+Z4cdgjw
         rHmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KiOiuvefPN0bSpk2CC9oGXuA6ZcC5K25mrm93ptzp/Y=;
        fh=JYWGXuAWybnEN27uD9VnBm4avBej53/710VZ7W/S1e4=;
        b=OHKdmJS/RJPkN+pN2/01y9ai3CH21QcgHH+gUieJ1PIxI99QdQFuDshBi2slIlwgs/
         1Zy1YNtLk1pn1FBLBN3M20tXuemlzZ3HU4+BfXnbTRL3mlAPhGqKqZ6U6Yra+Z7pIfoy
         umy+1T53iRNWXaEX2gDx3FQu359+5f/6B16q6PDXP4dwNEVYcwHjdPjy1ZEu7XQJCCbp
         SERBpJkRON3k9KWCSaKXB7KW9HX396CwdoKESNbt/S9wmy7W7wagw9/TiogNdKEbDLtS
         Lt8esWu6h87VvjTG8Etx0b0GQLtRRgW10Vokc/jzMb6fLHuZtmz6y+BFxaZnOMtrWjjk
         1vKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796886462; x=1797491262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KiOiuvefPN0bSpk2CC9oGXuA6ZcC5K25mrm93ptzp/Y=;
        b=E2eUKMIVZU/3JjqVDY69Kyx7+1Nw3xxhSmZ+hyB4k6pDzI6uIq12b5wadGkiyEDrjr
         g3Z4ZUlhlF4jXrUytVdkPw/xcmJ9ekSk+lXZ7KvLshiQVDAOiISvOvipcsO/KgzlCurg
         L39iLZaZKCO6/LpHiOGZk6o1J3/EYpWyKMCy3nJMPGld8Cprm6jOntzVq582ReamjS7P
         vRJ5jMkb0NtpAUlaUW57kjttZEu82HsJzO8P031l3GS2CvqOXEn99I1bhOFSk3KzA+Kt
         GLE3ORGiCxuEz8EEtF31hoPfQXfUjPzYCKRBzp9Td3/RmZ12GStCA87aJu0a/BeDZVdl
         5OjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796886462; x=1797491262;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KiOiuvefPN0bSpk2CC9oGXuA6ZcC5K25mrm93ptzp/Y=;
        b=UdGExwpIEzSJ3fe5KCplF2ha5PRbcXvHomAeKUSYSo5J6xAvqzifrcrVjZzUAW7/rj
         q5/Gv8eChqlCXOyiEdjt3dYXPf7Hpn4yK4HsravWuSBKTe0nSp+/4C0yYNLT6CHBpZWV
         7/WBHh/IBSoMImTmlYV6/OBbPvapWI3bs9z2e0bk5WD3aMhaEVTgeApKKiFho0SSYxgx
         qgBWvwtFbR49XoByVoAW2gJuu/obC6d8i5uDjs3wTDqGMOVOi6m9ERpyScX/YS+BQx/H
         Csv7Nw2Z8poHsb3xjIhVOLvcjvmJpxzkj0QG23FPCEkRLyPAtgl0Iuz1gYcgbvAQnbNA
         UHAA==
X-Forwarded-Encrypted: i=1; AL+hErGvdkssQkorhlLLh1DU15hAbmq18o5oQwmj5BpdZwOPRJ9atzFL3omE9sceTG7wjNMD3u7FfIN7f+o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlMgb6IftMhU8wuFPWm1NxeAED1fv3Jf7l3sgXBRgNx8I3Xoh5
	Qvc0YDwH+TATP6a+HTx+xsDK/hwk3U/PCIL7e6LFX4shWjU1kq0saWXPNjxIGQ/F1KW0gwfmfXq
	nlpjhKXGZtoU7yLgMHBl3IK646tGeqa5JITKwCYNApnEZ7ieoajSN0/1kKzWiZjWFOWCVHVvS7a
	NYK04h1K/c9LoQPgzfLAlbOFr1VQzQ0uvFqLGiSg==
X-Gm-Gg: AZFdTZdUn2Ggqb/HN8oUFZhN25+dcmJRdDdipAhqNIVGQGFeVD2pBWAnul0gnmIZvfw
	xUT5C2tpSb36lELfI6PQXQDrOqXcPCwWE9JsDsVfLjULvXBPnZagjI4XYTJOY3BVOv+kUSRXQ+R
	zm+5yHzfEijErkDqoQpLrLnELFeUREOb6MSjPPuDNxzckKnwgxWYkzlHYgUw==
X-Received: by 2002:a05:6808:e85:b0:57f:870e:fb06 with SMTP id 5614622812f47-57f93eeb326mr4282728b6e.68.1796886461638;
        Wed, 09 Dec 2026 23:07:41 -0800 (PST)
X-Received: by 2002:a05:6808:e85:b0:57f:870e:fb06 with SMTP id
 5614622812f47-57f93eeb326mr4282708b6e.68.1796886461102; Wed, 09 Dec 2026
 23:07:41 -0800 (PST)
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
 <30e849fc-ddc2-42b6-9566-59d31cf2ce30@kernel.org> <CAMyL0qN5B5wq1JRAjUj4xxUiUphM8Wsw+Z480J0n7Qf46VDdSw@mail.gmail.com>
 <caa2b47f-3425-4f34-85a8-b6ed436ddede@kernel.org>
In-Reply-To: <caa2b47f-3425-4f34-85a8-b6ed436ddede@kernel.org>
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:37:29 +0530
X-Gm-Features: Aa3M54rN_tvd9ffss1s0gClyyTJCsbsTX31ZIku9ItEPbm3tAznPXg73x-romEs
Message-ID: <CAMyL0qNErN=gX3O3r6zsz-v56ZKyLnVAkhTCZBcpw=X0eeyugQ@mail.gmail.com>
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
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b1a4fbe cx=c_pps
 a=+3WqYijBVYhDct2f5Fivkw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=MAacyYRLYmf30GDTfg4A:9
 a=QEXdDO2ut3YA:10 a=eYe2g0i6gJ5uXG_o6N4q:22
X-Proofpoint-GUID: M6u3HCgAqiA0ZYtRTBg22rcGNV63FsYY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyOCBTYWx0ZWRfX3Ph7Lc/SYA5X
 KSIIg7Y30JZygsQhLksTwwqqSKiOcsaZeRTJqcwQn6Z4ry3q+eS7/QYPzQ1RdIDSSiu5+EauhNr
 PWPm6O8ALKDoxhBfRJU/Qej56BNS5DY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyOCBTYWx0ZWRfX5XF2xzTd+dZD
 dICJgT8J6Yv9oNRF5yJPuA8Lqz5Qk+pMR9V7+KwygIACH0CndkVK8p0hynl6SbXZX4EELI9WaAm
 81IlKvSfz4eteU7MPAihotZQW15b+a//hdPShFd1ZAbEwoYyGRz1Jk0iIPYddpLp9NP9BV2mxuK
 A7XbJMU4oI1BJDKkFf7s9+PVLwp/Q3lE3/sZfpHrhsxMe4PqRc4ixCVRITvLeJ4LBTcsCR0Hwu9
 DcOHIYzgSPdJeZkFJRfx5n0fxkZyZrtYrEX2aTrL6O2jqvQRoCViAIfSSjYQY7qsOLR+oNf9JWk
 0Qkd16+mOtlxsZdhBSZLqpbWD4OxWIem+BAVMYVxT6+1rhCz63Eo+u3J90J58H9X4V0XLvgWZ/p
 SrKynAZhn4qZWYWzTP3TCObvGP580j4xYfoXYd0t+NVjPM3TLTRgkbDp3q0JB8B1ZWN9nf6qLkM
 mwtd+mOMlEpyyKsYE9Q==
X-Proofpoint-ORIG-GUID: M6u3HCgAqiA0ZYtRTBg22rcGNV63FsYY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100028

On Thu, Dec 10, 2026 at 12:03=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.o=
rg> wrote:
>
> On 10/12/2026 06:41, Mrinmay Sarkar wrote:
> > On Wed, Dec 9, 2026 at 7:24=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel=
.org> wrote:
> >>
> >> On 09/12/2026 12:09, Mrinmay Sarkar wrote:
> >>> On Wed, Dec 9, 2026 at 1:58=E2=80=AFPM Krzysztof Kozlowski <krzk@kern=
el.org> wrote:
> >>>>> diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255=
p.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> >>>>> index 1f2d098b8638..349099e300da 100644
> >>>>> --- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> >>>>> +++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> >>>>> @@ -16,7 +16,12 @@ description:
> >>>>>
> >>>>>  properties:
> >>>>>    compatible:
> >>>>> -    const: qcom,pcie-sa8255p
> >>>>> +    oneOf:
> >>>>> +      - const: qcom,pcie-sa8255p
> >>>>> +      - items:
> >>>>> +          - enum:
> >>>>> +              - qcom,nord-pcie-fw
> >>>>> +          - const: qcom,pcie-sa8255p
> >>>>
> >>>> So how is PCIe called on Nord withut firmware managed?
> >>>>
> >>>> Best regards,
> >>>> Krzysztof
> >>>
> >>> Thanks Krzysztof for the review.
> >>>
> >>> Nord has separate non firmware-managed and firmware-managed PCIe
> >>> implementations. The non firmware-managed controller is identified
> >>> by qcom,nord-pcie, whereas the firmware-managed controller is
> >>> identified by qcom,nord-pcie-fw.
> >>
> >> Hm, are you sure you did not invent a new naming now?
> >>
> >> Best regards,
> >> Krzysztof
> >
> > Thanks Krzysztof.
> > qcom,nord-pcie is the existing compatible for the non firmware-managed
> > PCIe controller.
> > This patch introduces qcom,nord-pcie-fw for the firmware-managed implem=
entation.
>
> You are not solving any comments by repeating what you already said.
>
> Best regards,
> Krzysztof

The intention of adding qcom,nord-pcie-fw is to distinguish the
firmware-managed Nord PCIe implementation from the existing
qcom,nord-pcie implementation. Although it is compatible with
the SA8255P PCIe controller, it represents a distinct variant
and therefore has its own compatible string, with qcom,pcie-sa8255p
retained as the fallback compatible.

Please let me know if this addresses your concern, or if I have
misunderstood your comment.

Thanks,
Mrinmay
