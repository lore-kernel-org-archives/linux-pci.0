Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796982861;
	b=HarpHu3DXXfoI3l8XKkk8GJejrGfT97xepYE948Gh4m2+8yCuUovLZEoIwBv0rjO6WMq
	 U1qJ9TwByzhIVI03m0Z4XvCYYFCumGQnhxsTRgahwg60TSSjXYMg+Slj0tefm6WeHwho4
	 XBykVUScs91S8ZCHlSl49hJj6Peg7d59tNfQIrdUL90JM8FN4j+6h8J7JYHhX73UdWQ4C
	 wI3Q3r1cvm8CacnfUoBfgVEWc/POGqXDqdVuNOTO1QyGFOAuMs+cDgJK68101JBp9EkLC
	 M2TARxEIKEcRhjYhU4ulP5gjRHD4PliznF5qp0gQtcHXzH4hy/V26noUV5xmQKKo6mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982861;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2FSaMUYWN7eL5VilEsBqI4QHP60EXEGDUBrEvzmiuEc=;
	b=hqg8FRQJq9zdoC6bhTeF8A+B1aK8FSQqJbzinGEF6Zp/tOAdF8tz9MpZVNmF+Ki4z5Bc
	 lXorZ7JztmjzNuMpW9RgBzdvUY7YIVJR3NNvWtOiK3O0gMLMvv8l5Vn2F+rJRPWLDoLf/
	 wJhndOXEa4PQO9pbpoEjagk96TaifTyFnScNoBRvvm8/gqcg1xd7y0gdn6MmXOubJpI25
	 befd4l/r9QVdpH4zWPzL6djsYMMSa3moKHrovmMSwsw2WEUOsGMG6s1wuRc79pCMFctsQ
	 MgAY2DLvjxt8GAGWe00JvVAoYm5TnU5VPsRofzL6EPZ5hM2QOqAzdEr0GZq3YpG9EzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m25F3sCT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gjSScJ5q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A3CC606A698
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 09:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A3CC606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m25F3sCT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gjSScJ5q
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pgMV3513410
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 09:54:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2FSaMUYWN7eL5VilEsBqI4QHP60EXEGDUBrEvzmiuEc=; b=m25F3sCTkeYkdAMg
	TREpClQ3EjPCswwY0sr1K4/Rskc3h98iUf5jY7NYTOOjWsNolrefpEDLTsfGhpDg
	vVnQ8ViGQwnDKn6P9NCChG0svWXvL1TCfUoGXimRStwes1Chow6lr6ptJV5cjvAY
	0wOxOp4vvjENfxOvgPJNJ/fLcMw8hVaa/X5Kvh8bqzQBa4n5Yduh0HjkJXHIkgIE
	5aye46jgmolhtUD7tIF+fJ1rogNi8aW52i5a/0xVu6eiP6HZfmx1mCi+NvZwxrWR
	NWo4CS1l4T2ZjNJ0el3SlAEVYOxoiiCmBy35RLtf+bNZ6X+WI6jRQs1T/OauT/Ke
	fA9ZJA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdarg1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 09:54:19 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94961511b61so134925385a.3
        for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 01:54:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796982858; cv=none;
        d=google.com; s=arc-20260327;
        b=pnw7IasVmzCfBFpHntcjXSKbWqCYPKz0m3mrhGaYD39rAz2lNGDg+CmnByLJgHHCgb
         jcl+uluudQsv4NAp3VtDOhxrlVTzkLnCnhwHWg9mp1UTr+6LKWpdQMQKALhtJuIohcl9
         nk24Bdmf29njGJsMYnnB05AbwQNIAPcyTcKgPtTD2oXzauLSEKsO+uUper7s4XBxLRmN
         3o+GjML32/ZIdc5q1Wt6GFV6hyiorfOUWAHguE7AHyZ7krw7B/Pdsav2cemfY6L4nrvr
         w031JiDF1dOHhIpEgBgdqoe3qqW0AWtoJ3oh4tWo3dmUZO1yITVcgOVu4Og4vCYQT567
         sHvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2FSaMUYWN7eL5VilEsBqI4QHP60EXEGDUBrEvzmiuEc=;
        fh=tzQZrLzqLZee/JBcUEJygiLiQ9LKCrR3GlrVAgdZUDY=;
        b=sBOOOWer1sXYN6sFdVSHuqfbM/IJdfC4DqaVNC93GR0ijB9NgadncdYnOvFGHocC86
         KWlRwJXZhEfg/hMQhgIB++6FFFPraJ5nqqiW2P+v25wiXLU4WuR8Gs+xunoIK4ibhpCa
         78dz/EumuYWW7t1/VX8PW6cDtRJT/BGvRIDLpVSH5AdAWXho+yC7YDLf5p7tlsqaTzv3
         c/wIwyCogKky94SeW1YGNdOavJnHC49zyfVr6iCA6265mO5GBgZYrgOWuheBfBiVDd1Z
         KO/3rhJIaNyGzdpx/QcdbXGLhep2EMe4e2YdQFyxopxle/cyZY572o3DSERzpqxk/mWV
         f+DQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796982858; x=1797587658; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2FSaMUYWN7eL5VilEsBqI4QHP60EXEGDUBrEvzmiuEc=;
        b=gjSScJ5qDkqrN+61PpssHmRIDgaHV79S+on9ofORTg+TcqYuDaIL1PHb54vv6AhDWv
         FjJMXaWB9u0wkhdTM056TrqkMoIQHFKnuPDl0iEQN0RfOsrimIbopzNfaq48lfNXO9Cg
         G4BzAtScLSsk8W+nxiybh40GAXRlMgPHwsyEVuSBRgpMAuCygqJBmfCgzonOW8ToNh6I
         8QSk8VOWMuseQLulb0STdYYELHrR1q/e+m//zDyTA6hDTB8BR8nqSc9LbnDXhgrup29G
         1BI9/32Ewux8J3xkek4f+ieWtI+SROE7taDPNSmI1xldwM6Rq6wLtlY84BuOR5osJAHi
         PpIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982858; x=1797587658;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2FSaMUYWN7eL5VilEsBqI4QHP60EXEGDUBrEvzmiuEc=;
        b=f5HR3b99PXiv017v8pPDbRHfSYKcnJG8153gykNnOf8HUV2VQ5YphdCWOEcGflXS4v
         vsI1qY8IKAKUPUied9+N5r+C6UOyjLQH1uRgB3U2AWBr7xtwnrkVQ2TpKiysWKUpR2W4
         WjR0g1A5LvS0tbZQTPhVI0oZfZLbBVeep1FDUtBF/LWgnCugE+DaN8zcz7aWA70b7rOA
         W1FEjab0Qmnufsv+PlqDJnfIjHvZZt4Z77Hbd3JD8u4LgUrYl7umy2gnDEJUGrclFLdF
         hIDqDg7SqXoIn3ztFDKVGXMMFHwGaBcyWBM+hx7kPq9BZf+u8vGHjwEm1sllfQ1U2/hU
         qqJQ==
X-Forwarded-Encrypted: i=1; AL+hErFg7GnGGm3O2mJgWDlNWza2PhdMJjlPDHxxgNi0JfFstvJu/ZlOlHsTOnAojDMKgwlOufLzzCLz1JE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DwFoF3Gmnu+wHQrEZ19HA3CsGo8APBvtj57NeIAQIXEeOz66V
	mDfrsNtqYgk87p73AztivY5InQk3FtvLCv3BdoPM+kljPj6pb2uU3M6eqlfIgclGZdCtQPw8nER
	eb1P5JnPbVo6GgNssbZdJajXsbF+m97Ce9IsJSc+1QMVk1e0bMU/BJxGePOG8rpeKUodmwC5BOW
	xpYw61y3N8OcM0Gc5A8+LJNwExU2NlThiMkowoWg==
X-Gm-Gg: AZFdTZdbnhUUIgqzeLko7QE3KFTxsP4Im5IxJt5Guo0iEPq7Id5XeBWXb0q4ftJqkO7
	/n8Tg4oTujyq1Aj10sk83UM9SXg7EBepUOV3b63MyWJp3LiuUYgJKfEp1OLjuPuffGtwPtaogGo
	Lni4xCWIWVKWmmPBkWg8bvUZbzo8F1d9twvvEbqeCYNvQi7d4VONfRL3GF+yRTbbS8hgPuX0ldo
	Smr/Ca2rvAVR564/Gf05jh+oCXSEpiLwVlRXuUMR04bj7AKTWz+YfgK1JBa6OOXNjhuSjgAxK+t
	Colhj0BDbg==
X-Received: by 2002:a05:620a:44d4:b0:93f:2bca:2cd8 with SMTP id af79cd13be357-94ae6dc1ce6mr261815285a.57.1796982857811;
        Fri, 11 Dec 2026 01:54:17 -0800 (PST)
X-Received: by 2002:a05:620a:44d4:b0:93f:2bca:2cd8 with SMTP id
 af79cd13be357-94ae6dc1ce6mr261810285a.57.1796982857238; Fri, 11 Dec 2026
 01:54:17 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-work-sdx55m-rfc-b4-v1-0-760486466777@dawidwrobel.com> <20261211-work-sdx55m-rfc-b4-v1-2-760486466777@dawidwrobel.com>
In-Reply-To: <20261211-work-sdx55m-rfc-b4-v1-2-760486466777@dawidwrobel.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:54:06 +0100
X-Gm-Features: Aa3M54qIQw_TNUGgBvxW0vdW0-PquazdhFx-LXmXPLRNWkBJWgr63dXMS79dyls
Message-ID: <CAFEp6-3=FSjHb8fVWC=d6_AuvMN=c65ov6dnP5AVrtX5TjXB9Q@mail.gmail.com>
Subject: Re: [PATCH RFC 2/7] bus: mhi: host: pci_generic: add a DT-selected
 flashless SDX55M profile
To: me@dawidwrobel.com, Manivannan Sadhasivam <mani@kernel.org>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Abel Vesa <abelvesa@kernel.org>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Kishore Batta <kishore.batta@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Johan Hovold <johan@kernel.org>,
        Chris Lew <christopher.lew@oss.qualcomm.com>,
        Daniel J Blueman <daniel@quora.org>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: nv5c2gYpyZWW5l_OBUUsGfXY9n3qdMi-
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bc84b cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=br21HGidAAAA:8
 a=bmK9QPJivaian7kMEF8A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
 a=rq5_1Q1BYlbxkLLkNd_B:22
X-Proofpoint-ORIG-GUID: nv5c2gYpyZWW5l_OBUUsGfXY9n3qdMi-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzOSBTYWx0ZWRfX3BsekkbV/yuo
 mI+Xj63FBh7jz1p7kuhQU0K728W2DC9PcMglpTHnGMAgLnp9eTL6ELqmrwBnE/BQihCTX8J/6Z7
 6Ffu20OyP2ahasuqH45og+M8KtDMd8baYzqXGOwMlR8fxPwuPwMplZ0yIhQ8nydSjqqiZAsp/W5
 LewulO0qxQlpJt4+1pUF9S898Dp+AqXpepkQmQmW49rp5jMoDOSyTA6ngtPPiYTDby7DjxaGFOr
 DFgcse44EG23TRRwiTZJpDRD7vkJey+XazZ7IDXs/tjkUX7MI+mVKpwLVCruz3liv9S1TXyxshG
 M+qpkLJ5d1VOr5eciMIEojSwkkHV5e7RnthfBbdcUUJq+LyyXXc5uwEJOhPQF5KXism/3m2uhKM
 3ub5a2JIHGdWwxYKPjZmCann/YnSAq7mW4jSooBAC3OgNvmiFmV4NioiaTuVNOGWH/AllGW8M76
 X3xYKyBri6LI+kAGPew==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzOSBTYWx0ZWRfX/9n8ToqIVn6M
 PQNfyC2DDJFwjNFaa5P/nyAo4uT0hsPk5XT9/MZuRkduC2K3cTriOIdUY6K7/VVIWbeTBnz6SEA
 pJB9OVXk+1TDU/vOYNPOPsaht5YS44k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110039

On Fri, Dec 11, 2026 at 2:51=E2=80=AFAM Dawid Wr=C3=B3bel via B4 Relay
<devnull+me.dawidwrobel.com@kernel.org> wrote:
>
> From: Dawid Wr=C3=B3bel <me@dawidwrobel.com>
>
> Embedded SDX55M modems without flash of their own boot from the host:
> MHI pushes sbl1 over BHI, and SBL then requests the rest of the boot
> chain from the host over Sahara on channels 2/3. These modems report
> the same PCI IDs, including the subsystem pair 17cb:0306/17cb:010c, as
> the on-board SDX55 of the SC8280XP CRD, which boots from its own flash,
> so the PCI ID table alone cannot tell them apart.
>
> - Add a flashless SDX55M profile with the SAHARA channel pair and the
>   image table the downstream mdm_helper uses.
> - Route its channels to event rings as downstream does, because the
>   modem does not complete QMI control transfers on the shared control
>   ring 0.
> - Select the profile when the endpoint's DT node has "qcom,flashless",
>   while other devices keep their PCI ID match.
>
> Signed-off-by: Dawid Wr=C3=B3bel <me@dawidwrobel.com>
> ---
>  drivers/bus/mhi/host/pci_generic.c | 119 +++++++++++++++++++++++++++++++=
+++++-
>  1 file changed, 118 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pc=
i_generic.c
> index dcd49cd15074..55af4ea0a252 100644
> --- a/drivers/bus/mhi/host/pci_generic.c
> +++ b/drivers/bus/mhi/host/pci_generic.c
> @@ -11,6 +11,7 @@
>  #include <linux/delay.h>
>  #include <linux/device.h>
>  #include <linux/mhi.h>
> +#include <linux/of.h>
>  #include <linux/module.h>
>  #include <linux/pci.h>
>  #include <linux/pm_runtime.h>
> @@ -340,6 +341,40 @@ static const struct mhi_pci_dev_info mhi_qcom_qdu100=
_info =3D {
>         .reset_on_remove =3D true,
>  };
>
> +/*
> + * Flashless SDX55M modems pull their whole boot chain from the host ove=
r
> + * Sahara after MHI has pushed sbl1 via BHI. The image IDs match those t=
he
> + * downstream mdm_helper passes to its Sahara server; images 16, 17, 20 =
and 34
> + * live in dedicated partitions on such devices (the modem EFS and the D=
DR
> + * training data), so userspace has to stage those as firmware files.
> + */
> +static const char * const sdx55m_image_table[] =3D {
> +       [6]  =3D "qcom/sdx55m/apps.mbn",
> +       [8]  =3D "qcom/sdx55m/qdsp6sw.mbn",
> +       [16] =3D "qcom/sdx55m/efs1.bin",
> +       [17] =3D "qcom/sdx55m/efs2.bin",
> +       [20] =3D "qcom/sdx55m/efs3.bin",
> +       [21] =3D "qcom/sdx55m/sbl1.mbn",
> +       [23] =3D "qcom/sdx55m/aop.mbn",
> +       [25] =3D "qcom/sdx55m/tz.mbn",
> +       [29] =3D "qcom/sdx55m/acdb.mbn",
> +       [33] =3D "qcom/sdx55m/hyp.mbn",
> +       [34] =3D "qcom/sdx55m/mdmddr.mbn",
> +       [36] =3D "qcom/sdx55m/multi_image_qti.mbn",
> +       [37] =3D "qcom/sdx55m/multi_image.mbn",
> +       [38] =3D "qcom/sdx55m/xbl_config.elf",
> +       [40] =3D "qcom/sdx55m/apdp.mbn",
> +       [41] =3D "qcom/sdx55m/devcfg.mbn",
> +       [42] =3D "qcom/sdx55m/sec.elf",
> +};
> +
> +static const struct mhi_sahara_fw_table sdx55m_sahara_fw =3D {
> +       .image_table =3D sdx55m_image_table,
> +       .table_size =3D ARRAY_SIZE(sdx55m_image_table),
> +       .fw_folder =3D "sdx55m",
> +       .non_streaming =3D false,
> +};
> +
>  static const struct mhi_channel_config mhi_qcom_sa8775p_channels[] =3D {
>         MHI_CHANNEL_CONFIG_UL(46, "IP_SW0", 2048, 1),
>         MHI_CHANNEL_CONFIG_DL(47, "IP_SW0", 2048, 2),
> @@ -413,6 +448,58 @@ static const struct mhi_controller_config modem_qcom=
_v1_mhiv_config =3D {
>         .event_cfg =3D modem_qcom_v1_mhi_events,
>  };
>
> +/*
> + * The channels of modem_qcom_v1 without DUN, plus the SBL-mode SAHARA
> + * channels a flashless SDX55M requests its firmware images on, with the
> + * ring sizes and event ring routing of the downstream SDX55M
> + * configuration.
> + */
> +static const struct mhi_channel_config mhi_qcom_sdx55m_channels[] =3D {
> +       MHI_CHANNEL_CONFIG_UL_SBL(2, "SAHARA", 128, 1),
> +       MHI_CHANNEL_CONFIG_DL_SBL(3, "SAHARA", 128, 1),
> +       MHI_CHANNEL_CONFIG_UL(4, "DIAG", 64, 1),
> +       MHI_CHANNEL_CONFIG_DL(5, "DIAG", 64, 3),
> +       MHI_CHANNEL_CONFIG_UL(12, "MBIM", 4, 0),
> +       MHI_CHANNEL_CONFIG_DL(13, "MBIM", 4, 0),
> +       MHI_CHANNEL_CONFIG_UL(14, "QMI", 64, 1),
> +       MHI_CHANNEL_CONFIG_DL(15, "QMI", 64, 2),
> +       MHI_CHANNEL_CONFIG_UL(20, "IPCR", 64, 2),
> +       MHI_CHANNEL_CONFIG_DL(21, "IPCR", 64, 2),
> +       MHI_CHANNEL_CONFIG_UL_FP(34, "FIREHOSE", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL_FP(35, "FIREHOSE", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(46, "IP_SW0", 64, 2),
> +       MHI_CHANNEL_CONFIG_DL(47, "IP_SW0", 64, 3),
> +       MHI_CHANNEL_CONFIG_HW_UL(100, "IP_HW0", 512, 4),
> +       MHI_CHANNEL_CONFIG_HW_DL(101, "IP_HW0", 512, 5),
> +};
> +
> +static struct mhi_event_config mhi_qcom_sdx55m_events[] =3D {
> +       /* first ring is control+data ring */
> +       MHI_EVENT_CONFIG_CTRL(0, 64),
> +       /*
> +        * As downstream routes them: SAHARA and the DIAG and QMI UL chan=
nels
> +        * use ring 1, QMI DL and IPCR ring 2, and DIAG DL ring 3. The mo=
dem
> +        * does not complete QMI control transfers on the shared control
> +        * ring 0, and ring 1 must hold the Sahara driver's 64K firmware
> +        * buffers.
> +        */
> +       MHI_EVENT_CONFIG_SW_DATA(1, 256),
> +       MHI_EVENT_CONFIG_SW_DATA(2, 256),
> +       MHI_EVENT_CONFIG_SW_DATA(3, 256),
> +       /* Hardware channels request dedicated hardware event rings */
> +       MHI_EVENT_CONFIG_HW_DATA(4, 1024, 100),
> +       MHI_EVENT_CONFIG_HW_DATA(5, 2048, 101),
> +};
> +
> +static const struct mhi_controller_config mhi_qcom_sdx55m_config =3D {
> +       .max_channels =3D 128,
> +       .timeout_ms =3D 120000,
> +       .num_channels =3D ARRAY_SIZE(mhi_qcom_sdx55m_channels),
> +       .ch_cfg =3D mhi_qcom_sdx55m_channels,
> +       .num_events =3D ARRAY_SIZE(mhi_qcom_sdx55m_events),
> +       .event_cfg =3D mhi_qcom_sdx55m_events,
> +};
> +
>  static const struct mhi_pci_dev_info mhi_qcom_sa8775p_info =3D {
>         .name =3D "qcom-sa8775p",
>         .edl_trigger =3D false,
> @@ -457,6 +544,20 @@ static const struct mhi_pci_dev_info mhi_qcom_sdx55_=
info =3D {
>         .sideband_wake =3D false,
>  };
>
> +/* Flashless SDX55M, selected from DT by mhi_pci_get_dev_info() */
> +static const struct mhi_pci_dev_info mhi_qcom_sdx55m_info =3D {
> +       .name =3D "qcom-sdx55m",
> +       .fw =3D "qcom/sdx55m/sbl1.mbn",
> +       .edl =3D "qcom/sdx55m/edl.mbn",
> +       .edl_trigger =3D true,
> +       .config =3D &mhi_qcom_sdx55m_config,
> +       .sahara_fw =3D &sdx55m_sahara_fw,
> +       .bar_num =3D MHI_PCI_DEFAULT_BAR_NUM,
> +       .dma_data_width =3D 32,
> +       .mru_default =3D 32768,
> +       .sideband_wake =3D false,
> +};
> +
>  static const struct mhi_pci_dev_info mhi_qcom_sdx35_info =3D {
>         .name =3D "qcom-sdx35m",
>         .config =3D &modem_qcom_v2_mhiv_config,
> @@ -1420,9 +1521,25 @@ static int mhi_pci_generic_edl_trigger(struct mhi_=
controller *mhi_cntrl)
>         return ret;
>  }
>
> +/*
> + * Modules and embedded modems built around the same Qualcomm chip can
> + * share the exact same PCI IDs (including the subsystem IDs) while

I'm surprised by this. Mani, do you know if there's any way to
distinguish between them, perhaps through the PCI configuration space?

> + * needing different firmware. On DT platforms the endpoint node tells
> + * whether an SDX55M has no flash of its own.
> + */
> +static const struct mhi_pci_dev_info *mhi_pci_get_dev_info(struct pci_de=
v *pdev,
> +                                       const struct pci_device_id *id)
> +{
> +       if (pdev->vendor =3D=3D PCI_VENDOR_ID_QCOM && pdev->device =3D=3D=
 0x0306 &&
> +           of_property_read_bool(pdev->dev.of_node, "qcom,flashless"))
> +               return &mhi_qcom_sdx55m_info;
> +
> +       return (const struct mhi_pci_dev_info *)id->driver_data;
> +}
> +
>  static int mhi_pci_probe(struct pci_dev *pdev, const struct pci_device_i=
d *id)
>  {
> -       const struct mhi_pci_dev_info *info =3D (struct mhi_pci_dev_info =
*) id->driver_data;
> +       const struct mhi_pci_dev_info *info =3D mhi_pci_get_dev_info(pdev=
, id);
>         const struct mhi_controller_config *mhi_cntrl_config;
>         struct mhi_pci_device *mhi_pdev;
>         struct mhi_controller *mhi_cntrl;
>
> --
> 2.56.1
>
>
