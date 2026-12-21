Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797876628;
	b=fgipKtYVXQ6SbvnDRaZLXKhJpgUQhUr5ChUglQpphEEA5wOfOuvgvzc6yFRoB8P/s/Fk
	 bH3yCEIDLJFv0T/4braqurjDG7hNI+LI72yGHYoFUqCTJc+olOHRMeHtIJpjORBLAuoRL
	 UABJzY1WPBF10Yb1GVkduzqtjYdj+poiv/V9LpYI6e19To4EyMzQTF0ir+5DroqEIMZSR
	 gLy9DDo4rmqRPnYWt0ogW6uBWn5KDxO5fJBNf3rGVWuP+9+n9++G+fqCbGOtQv9syCiC9
	 5wjGU0DsYG1nnB87zKHNeZYKIh5A7kcI7R/1Y9tCJAB+qZL4xMdAfQrJPAWKEX0gWxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876628;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6UV6JaNCQAIApx+5sVMJsIwsqcFb+fH7zbr+uj7fYf4=;
	b=Pce+d2ueKFW5BxxKbclRv0C6J5Vo4kMw8foZA9BYUBG58AS62w3y5qxLcQCxBwEcjEXA
	 rfcgvzOHghFUYK35hGMXhpnfElK9zJ8hEpnm+smG4d73ZxGQFhA8Bf+/EfMjIn0qtvS6f
	 0Jz3vmRrdaBpMhQnOg3huidqpakpGvvyFwXBAsg7KPsjSndiVlK655PH0nfbPh4m60hOr
	 j6su0+kIRvTbbeJ9yomZPErXS3ncyQ1W4nm38cn6RNzeBBbmgfOI2R5MZJNpC95xK7qbh
	 Vu7QW2Kck73vq/LKTvy+tu8sKrDa5K8/CjVqkElCFZTjet6gZ+V1xKUJfW08wkHapKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K+Ou1gm8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FIGg1wfM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6779B606E11A
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 18:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6779B606E11A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K+Ou1gm8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FIGg1wfM
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQQkf3825247
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 18:10:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6UV6JaNCQAIApx+5sVMJsIwsqcFb+fH7zbr+uj7fYf4=; b=K+Ou1gm84MoDG87s
	k3OxhpteGTzPeKx+SqqJkSdGAzXNcuZkpu2vpKg4xQfe66t6tNaJu37vmXq42aEF
	NsBcmxsa0lAy3rx2Bhln4Ym6un0qKXj1CuD5L51Uow+0DGp3bZRCsGDyqhKZ7mpj
	w8QwEEsKkcp9Mp71fo/aoGKSagS9AC1YS3czgR2VwD8n7mRSofFlEtIbyEJoFCnK
	gCLJgrD0kwCi/V9sm9SpdV0Ft+LA33cRFt4pBvarUIT3TQ9aU19p/zjnVipVlwWv
	U+JbcpFRfR+kFkRA82iZE7elSQM1kwwnYmPeHs/37WTsO9Aa5cbXwpNxuDYlzJ4C
	i7EBXg==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq62pru1y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 18:10:27 +0000 (GMT)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4cc89e86e9eso7060067b6e.3
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 10:10:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797876626; cv=none;
        d=google.com; s=arc-20260327;
        b=mlkDYC6gQpT+ekDvwNjBe5sKoRZ9MVvhZoszY6KwZV/fUD8aZ1M233tq3warPaO89Z
         +Ih/VmjPB0FvJ8nC7Gjz6k079WjNoy+bm29sJ0CRg65Ug8RFSc1AF3AyhvWWi6MAkL+U
         BNJE5WtYQZLORE0MH/LI5+rCHFaxDeBXKxlH7+zHTKE8tsUTi8+Te4+us1kGBD/qtRmR
         a94A78Rkf7ueXK67DgTDqV6xJ24u05btuQuHlL0AT5pFgtIYkSfdw4W6Wo4iPBH89vnq
         XEqMjcmDFnZCRqO0Fop3RlcGGARN8sII3wmrvmHT6+ku0LauPHoJtn8Eg3ePPqwG6epe
         6i3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6UV6JaNCQAIApx+5sVMJsIwsqcFb+fH7zbr+uj7fYf4=;
        fh=kN3DSR9XEPkbZ48CE4zt2andyVY9vxH+gqDzgUsxeWw=;
        b=GEhyHogesqDxNbSe9gYNIfJneYbivtycdJPTJJ+5AiMM/L0UxnvKqTicokzhRoH1w/
         llFt6FbroHMAOb40U6qw5jUCWPz00DBBSWQrOWv93gXGDscJ3uT8BUNqT2lp0DDFMeRV
         kjeTj24wPf7UETjC8hhks1X/86tu+D+2GJqzM9/rGFnSUyJ/nu2FWxmZCR9/NLl1Fa/j
         3cNqeS6m15broOgrYrFydv4J0iVjdhs6sYlJhCIU49wr2XK/2qd4/nKNyxtg4l83crtp
         KsUpft9j9TaaGtXntUc+AmHyrHthaXznyfeViUEW9bDiEP58WBGQmccRt2lPN8EoZGuB
         Ip1A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797876626; x=1798481426; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6UV6JaNCQAIApx+5sVMJsIwsqcFb+fH7zbr+uj7fYf4=;
        b=FIGg1wfMhrGfkVlTY0JBzsdFwVFB8P2Vi1cz2JvKO78DIf7aLBtlZKg+ZFY2znTwvX
         gQ4fWOk7vQ/mUy7IedjDvQ7DAGToTNeqyDwIl1q9RLJ+sxvv/jzNEQZiGKRJaQuqdTAH
         VDafHlb74BD/pxhIlMIpOSALXdsMTRRd0qa2pIl1ERk/8eeAwql37lcAIXLQBp4KYKgu
         KEXo7UAuLVocSgKgOQEmolwdrtvIe1lJhGPf5PtBDt0IAQf7P/eivDH14BK7SbALsWid
         oHbjDtB0aVrDs6P2KKbg6C4WJNWXjKpWi/E3Q6G3+EACv329n53ySJqW8AYTPz4PTjVT
         lEFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876626; x=1798481426;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6UV6JaNCQAIApx+5sVMJsIwsqcFb+fH7zbr+uj7fYf4=;
        b=yOtpv6mzeaK4NNNzegEsVWkYVJgPLsIJl0lwr7aHdecyXtuf5+5PfGS6k70BC0hErx
         4uWNkRYSwahIFDQcLd1mC+gL9DOec39b9DocwqD9YajXduMRn+nQ1yDciDCRjBNKvmLU
         VKRcykK4iPaXIjgJNRFjZSw0jBZ4aPMGkkHvO716ka+YVLYn22Xwfa4jQJq+O5eGG8i+
         Pc3+qC///XN4aGTmhFDKtRF+o7gEHgJyDdpvgyC084rM7s+eujI5eYfVQ0gAyRyNoKGb
         upwhpxSy0Tk4zWDYy7q6ecwnnb/bzUViWTaDHe30XMQhDS885FNcuYYJnShYU6nkFrL+
         r7gQ==
X-Gm-Message-State: AB4q+uG+rS34Z9n6DKLSGcY4+zF6l90WBGSttL0L7pLlpQzXnXkd+l12
	enw7jQB2yOsxMhSBEpQJy9eJ+JgY5reIuE0az8UFeDzpBfCmjOJhoSA3q/OlqaVGdzcAVOAqglf
	kqEv5Tyhjvg2eLko5H8e0VY0Pv6t4qEQpunjo3oprksVlA2S9q0lQCRYC9LTpJ89YzEZHLc5hrD
	VEXIfSVqd/ZZtAqPnCGvXCq5hIrUFa6Dco1gj3KQ==
X-Gm-Gg: AZFdTZdSzEOcWXf8m5iA7OOMVPHb9Bu16ORMcqsKXxSoSGTPs9gNZqhxVic+rjI0g1p
	1L412TVz4NRl3pJBSRiK5OPgMH/WWKVmrSP3MxCDfxXsozHbd61BODGBHL6ONwKq095UlQkeeGJ
	zIWnmmM7hmHvhR4Er/HKJW3Tn1wL2KzsGDZYC4fhm2vhb+VB+SdI9ZVgnzHx34QhiSdBUWoQ==
X-Received: by 2002:a05:6808:238a:b0:4bb:ac05:9ebf with SMTP id 5614622812f47-58541960570mr7245612b6e.14.1797876626181;
        Mon, 21 Dec 2026 10:10:26 -0800 (PST)
X-Received: by 2002:a05:6808:238a:b0:4bb:ac05:9ebf with SMTP id
 5614622812f47-58541960570mr7245574b6e.14.1797876625556; Mon, 21 Dec 2026
 10:10:25 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-nord-pcie-fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com>
 <20261221-nord-pcie-fw-dt-v6-1-373b2dc73f48@oss.qualcomm.com> <sashiko-outbox-281986@kernel.org>
In-Reply-To: <sashiko-outbox-281986@kernel.org>
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 23:40:14 +0530
X-Gm-Features: Aa3M54pxvjBY93pAvNccTm8pS50Kp0ItPnPgdK2Tne3XLw8vu07n1LPy1m3wtlo
Message-ID: <CAMyL0qMQUx6XP=oxW3bsH2nf8S6gLdES10TgYMqvsCB2VRiYUw@mail.gmail.com>
Subject: Re: [PATCH v6 1/3] dt-bindings: PCI: qcom,pcie-sa8255p: Add optional
 global interrupt
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: ikubxOm-Lqqe-meyeUOOTwBQGsoM23AE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MiBTYWx0ZWRfXyqE6FRRz/Ez9
 CKHr/FFyV0BTD86QYkpdSfNIpywUUT/tefAIAx67EhgX2898retFeJnHdnsqjCkiNmbNq9sEIhD
 cunMsmnQOmwNy7/NZjbhSW2JuYvmFmQ=
X-Proofpoint-ORIG-GUID: ikubxOm-Lqqe-meyeUOOTwBQGsoM23AE
X-Authority-Analysis: v=2.4 cv=efqo7LEH c=1 sm=1 tr=0 ts=6b296b93 cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=Ex6YUc9Nz5_iNZTpMxUA:9 a=QEXdDO2ut3YA:10 a=TPnrazJqx2CeVZ-ItzZ-:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MiBTYWx0ZWRfX4OZgFxhxLZSJ
 tqts8vsieAaDSSEJ0EI6Cz7psd0yWGAsHbZOb7XC44u891w9iSFzy+dRLFzdTkw5VkAaRJlCSCQ
 5mscFFQBAX+91k7spBdV4g33Ct7hohUQhwvBmQYLhlRqTdOYtIrfKembGWjczgIAKKIdr9EoHvi
 ommpQyWlOJHrYrROa7JKBWcdVr4ruTI2LpY7Ktf7bdX12IFBhO56pWpb2EydLjWlulsjaIdBKI0
 JJmh7cH4/dY+2svYHLy48zH/QZUufPN6QrTnQE6XIzq/oP0pazCJUT785mlM0j9TtocQ6cgADpB
 CY9hJhQ+wC601AzAwrKT43BZoJQcL/tgkLu6DjQXyz1IVs9MHQOOyRrB/wUN5G5P+IXXY8kfwuv
 pAlG527H0ZdZfzqBnpITsri3RdQos/AkIUvC2SSbLaB5UH6dJtia50LXBxu9lZl88fi+jAy/SLE
 SSWZvKE3xTaaZX1d61w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015 spamscore=0
 priorityscore=1501 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210042

On Mon, Dec 21, 2026 at 10:29=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dt-bindings: PCI: global IRQ added to qcom,pcie-sa8255p
>   without PARF reg
> --
>
> commit 4807df782f86125ef8ab1a296474fa81fbc1dfdc
> Author: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
>
> dt-bindings: PCI: qcom,pcie-sa8255p: Add optional global interrupt
>
> This commit extends the qcom,pcie-sa8255p PCIe root complex binding to
> allow an optional ninth interrupt named "global" in addition to the
> eight MSI interrupts.
>
> > diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.ya=
ml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> > index 1f2d098b86384..fb99741a1e88c 100644
> > --- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> > +++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> > @@ -36,9 +36,10 @@ properties:
> >
> >    interrupts:
> >      minItems: 8
> > -    maxItems: 8
> > +    maxItems: 9
> >
> >    interrupt-names:
> > +    minItems: 8
> >      items:
> >        - const: msi0
> >        - const: msi1
> > @@ -48,6 +49,7 @@ properties:
> >        - const: msi5
> >        - const: msi6
> >        - const: msi7
> > +      - const: global
>
> [Severity: Medium]
> Can a driver service the global interrupt without access to the parf
> register space?

The global interrupt can be serviced without the PARF region.
Its source status, acknowledge (W1C) and mask controls are
available in the DWC DBI space  (PCIE_SAFETY_INT_STATUS
and the associated mask register).
On this firmware-managed controller the DBI is the root port's
configuration space, inside the ECAM region already described by reg.
So the interrupt can be inspected, acknowledged and masked through
reg as it is today.

Thanks,
Mrinmay
>
> This schema restricts reg to a single PCI ECAM configuration space entry
> with no parf region (unlike qcom,sa8255p-pcie-ep.yaml).  In
> pcie-qcom.c, qcom_pcie_global_irq_thread() needs parf MMIO registers
> (PARF_INT_ALL_STATUS and PARF_INT_ALL_CLEAR) to inspect and clear it.
>
> Without parf or another status/ack interface, a driver implementing this
> binding cannot mask, inspect, or acknowledge the level-triggered global
> interrupt, risking an interrupt storm if it asserts.  Today
> qcom_pcie_probe() returns early in firmware_managed mode and ignores it.
>
> If the OS is meant to handle controller events via this interrupt, reg
> would also need to expose parf; if firmware exclusively owns parf and
> link state in firmware-managed ECAM mode, should the global interrupt be
> omitted from this binding instead?
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-nord-pci=
e-fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com?part=3D1
