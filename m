Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797834421;
	b=UNIcccJQ4vZbCg02EYovPkRoAtk5JwsN+jgGo4FMzMwwOjI/y/KrYNemDg7avje67wJL
	 97pAROOIfAEwiI+mVoC9tIFG/6ZlUBIzQa/hY6uQoJX1FsDn8e1mUVeMiFLXog70zBqxG
	 92C141DNNxmb3FyDgOh1tMKsi55KugfstR/XuiavUSjIpzUqIo7Qd1wYfh7EvsdJCdYGj
	 pSTGIff11k1cbpmisF58O9FEurY0lq4PeLKfmdBqvBWax/jWiULyv3ef8hTW/flO8NjrP
	 4eE+NZbbsav5rYftYC0SuoucI/WaWCXgacypnAGVLxcMN79+otTn+uemU67H/mU5f6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834421;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=F6XoWNRJquiEov5YJHqX6Fp5HOWoglH5+hJY6OQwxqw=;
	b=gALULRhD1TF3/+uB55wMaCCYLHPjqbF39JrUPbmpPRRIVqkdqJCg9KqlEvJKUOEQtU27
	 CurZ3HLE2xXNWJ0isJ5XbbrOvZOsy7cQNhKuSi4OC2cHh1DYU7v+Z5KtLR3UcgUSwZXv4
	 Px4lyF9Lb2SXXoMZwhAvEAANj7/sEYG/ofCy2+q/LTQr635xaH8N8tDkdy5jtasuiISo8
	 Hc7Z+Om9gyfPgrp7FjJAY2D+BKwaur+ZjdrLsClMtzi1tB5CT/kaYlihjVpnZBOaBfY/T
	 Gemx+sYFzxaEhP6aYYLVfdvHBRx5Gs+YXPZUiYOYX9G05hz9fXUnkMrSnBZGbNs3ECg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FUoTp5Uy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DjO3q1vT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF07606A31A
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 06:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DF07606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FUoTp5Uy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DjO3q1vT
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aoOj2355589
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 06:27:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F6XoWNRJquiEov5YJHqX6Fp5HOWoglH5+hJY6OQwxqw=; b=FUoTp5Uyb0EGGyPc
	kMD7qN/FqkELaDORzJNFNfGI4pwDsy84YFT5TC6Nk08R5xxu7aNLgAO3Rob8fLtK
	c47nhBADOAaxzeKbcQU9MPNVZhfiRgwVsMdiNxst26Su/eB37BVaYX1sxkJMPANH
	W9MiDsWbF1Cuu+5TK7sjWfKhvfMPgoDGvsDPTTh2eNVyxyEiLI9tsOvmKjtGsBu1
	ID/kv5439xbIEo1vmb42K9T11OkW+vk4ybMyDRxUkW4S64CFVU+afLeopatspH81
	P9URvmJrIajrfkt7/biOtsqOxAFJJoWfMNFRbKzKsZZ0cT5Ph8UgkAljGfQkdhD4
	Cyoyvw==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6n20t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 06:26:59 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4c55ba309c2so5846898b6e.1
        for <linux-pci@vger.kernel.org>; Sun, 20 Dec 2026 22:26:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797834419; cv=none;
        d=google.com; s=arc-20260327;
        b=j8WpLaBYQGUOgMq/rpgOtnJmU68lfPjCiHH3uPsQ2RwAl04Xzpu0X5LkVbnR58n1ww
         x0tyxl+wR7ihhrQZMawqWzKaDTchHs0JC11YxGlooNz8lp+GIPrni5/w3L2PgdXlXK9N
         TrY+sRd2wkttBI7vafVURGi809FF3XrFQ/fTyiE+WbLjS3eKP6h5rVXLjRYwwJeYP/c+
         yVWPlratGdZpTzG5yJUB6vBdcEKFnfExG22nuuydAtsleQgoGKoxmJ4ZE22Oj5pzKk7x
         G6/cYBORjwz75TS3tkrgszJ2bJnUX495+h1k91MJtBDIjqGaFk4fFNnf19CtuplDkZat
         tZ+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=F6XoWNRJquiEov5YJHqX6Fp5HOWoglH5+hJY6OQwxqw=;
        fh=D6PDb0UfOwJ7EASGITBQ2I7QcU+rpB17ozwt23IpOTQ=;
        b=szHA6IOJGXXup+sFpVkQtDNNBvlTBRVSsIUA9yvvR97iTFEPqGH7j8jMds8lbksAqa
         tchlkF11+ORbtUlwgonVAHJDwlOU2cin/1wIhE4bpg5ZC5YLi6khYJzXXpPKuvM6+RGl
         nGP17Y2aonOAnubmKnCfQYINYaGtsSbemE2eD4jXIsMPOR2yGosgexH0AreZeiuIA5rX
         OU4omJcSiPedRqvg39l+0BrxlZSEowGRjwFc5CuaeTuztHEoLssXZqhekD9oPOQHnixG
         G/mMtQVgCWqzE3DhH9qcjbPftNwHey5RI+qaAc7eqE/zNEaUNfHTiK7qNRG6TFPzGNyI
         y7QA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797834419; x=1798439219; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F6XoWNRJquiEov5YJHqX6Fp5HOWoglH5+hJY6OQwxqw=;
        b=DjO3q1vTXENy/vmpgZDBm51T1AiraIUF2YIqWs0wTK7Pv8+BbbKnDjmg7Daa0RtP0B
         KVkM1yPvoCa3qS8MqJq/t5HuIAkO3/kvaXhLBiEPsJ1F0EG0WANAHG6M7W5c/J05ogRo
         Iyt61KRiP1wtXeU7SSO7hPJcBf68tg5kdV08xkqOfJhz8mMiqvXSi0xGVIW6m5sx7gH5
         Gc4hg2KeSLtVrzvHvyLi3Q8ZFFrZzdNkw09Wgs2A3ieBOosqEJWcOrZ8zzMjmvXyMHzE
         rbQP8UUBgz0jE97DcJQNuFHBkMuorp7ZpHcNmlc3HRJQhGtZY+PBJCN6+x32z/P1EkuQ
         jhFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834419; x=1798439219;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F6XoWNRJquiEov5YJHqX6Fp5HOWoglH5+hJY6OQwxqw=;
        b=F6K5gDFp6V38b9zUu/ui4VdoLY5SucPM37GZKYsWZtqkqPYTLyGPih3vW8ylXXblBT
         baivWn3TKxP2fOCjvdZBkseBMbrj3FRoN1kp+v5kuikaMQ6HcGgqPMBUweYUcnR+wetg
         XYp/TFgyJYQRjw/y/ZTivGPWTU0vrv9hWT5WiMFncxPpVfxspADuF3L3R+MPxql+IcHH
         uOHuSDT3v+LthJnd4h3IZsho6dU7lr2yntBsme3jV4McNNEXhwkBkQD9bh1GUNUbwTeW
         pZH4nkkc6QoIVHleKwaSBsrfX/MCa2rbzBweFrdsZFhJfe2mtu0lsR95N/bMbZT9cwL3
         ylCg==
X-Forwarded-Encrypted: i=1; AL+hErG4zRU7oXjSeTWr3LAvgyK3jBEL6kPJa0CwHILRAf3F+4x9rXeao0rqYVGNgu1O4AbU64QS4ey+FxA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKojUDxqA6pqrdLEOuSDQ8uZVgVosQ5BeNaUbhehTm9yWVFom0
	IVzCKYf7mNQg0moLrAzi87yRGYh3sjBUdyPcYowJRP7EE2GLBorwVNSeInmDkbVguWGOccM4Bqp
	IogjI95WhVttSUVkLwkdVWQTKWQK0kyJcrHae9ztw1I8r1B3fhMvLguChRtmYoNyHoD81W/T5Uh
	M2Crg82UVrsX+K+gui7qz3k15nEUg/1qy/tvx2UaJSFWTcAcgk06w=
X-Gm-Gg: AZFdTZcyIe9eLeENp844s8TzvVWs7PaQZKXJi/mt4qUYaFuIrY4B6jkgDaDI4QKxcgG
	1SYcUnUKdu4YrCd+ec89U1pzKoX6z70rqwkf2Vbf9I4GZKBnhY6fwHGcnfJPbMQquF+CguBtQTh
	RMCUZS/9dr5JU7HavmbsilVuK5RvdYbu1jU7iqxFU3QgMBrgbpBrczBF9js+iJisJWdJsl
X-Received: by 2002:a05:6809:4a:10b0:586:85aa:f250 with SMTP id 5614622812f47-58685aafa3bmr2207247b6e.30.1797834419276;
        Sun, 20 Dec 2026 22:26:59 -0800 (PST)
X-Received: by 2002:a05:6809:4a:10b0:586:85aa:f250 with SMTP id
 5614622812f47-58685aafa3bmr2207237b6e.30.1797834418829; Sun, 20 Dec 2026
 22:26:58 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-pcie-controller-reset-v3-0-1c9217745e70@oss.qualcomm.com>
 <20261207-pcie-controller-reset-v3-1-1c9217745e70@oss.qualcomm.com>
 <sashiko-outbox-254409@kernel.org> <ayE54tcqIJMg1PUC@debian>
In-Reply-To: <ayE54tcqIJMg1PUC@debian>
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:56:47 +0530
X-Gm-Features: Aa3M54oQKZ4jPrZ1Eh4AH2uic5t6dCrQZpc5YsZDST34x5gGdemFvU58oPHw2Po
Message-ID: <CAMyL0qOSoC_L3QHLQf4v4-qM1cVAM+cWvmP9PFO3yJmkoGxDvA@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] PCI: qcom: Implement .reset_root_port() for
 firmware-managed controllers
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, linux-pci@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX8AXYylU6TCVi
 egaXkTfy0j7rnr7LWqOfs9+atJDHrYVaVBip9VfxlU0vu4C2IlSHPf6S61srKthXdz/RA+09TM3
 H0Jd4vqvFrl36+hMsyNfT7aR1MRqBQyUZqT18o5rIA5wxqWsjFVV0OX7VNu5KqdHBG9mIsfKMwP
 4Zt0JKuZIE7P+BqKn55j+whxaPzUcPHukAXd6BYVQlIO3xpvtoguoBoSr8m8Spue1dFUN66vf+U
 cuEm5wTW/JAtAiG47fVkhpeUUrjbfSFVkaAs3Hwv6YbysWj8b9YutZb1Pn6syy04+Uknn+3D1VI
 tRZY0rcowxLC1alF80NNQ2vPJZmFysgvahgElvd0+H5R0CrqeOkAx4Ra4scKYS5AUeTfl42RTPA
 6HH/9XV183LwId9ARQ89+7wHSxwFTijn8YEoSRysKOPnwFuUUrrzM4fpnbj3mXC4flG1zGtIddG
 BhFAa3ZFwK7wBQDgBow==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b28c6b3 cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=Ms22TNfDtZ08OKXQjRwA:9
 a=QEXdDO2ut3YA:10 a=efpaJB4zofY2dbm2aIRb:22
X-Proofpoint-GUID: wJASty0dxGlSQyg8XfKYX7SJkuybANfE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX59RH25zJcX5w
 E7C3ZlSqw1LLDJlJXcQC924vT8PlJjRq4AaaYlsjObf8vHXn9jUz28oQy5reFqQ7AF8kKNkJ+xa
 R6CVodWyWyWnAX57/ejGh5X6JoZ+65k=
X-Proofpoint-ORIG-GUID: wJASty0dxGlSQyg8XfKYX7SJkuybANfE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

On Tue, Dec 15, 2026 at 6:33=E2=80=AFPM Manivannan Sadhasivam <mani@kernel.=
org> wrote:
>
> On Mon, Dec 07, 2026 at 03:56:30PM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 6 potential
> > issues to consider:
> > - [High] PCI: qcom: pm_runtime_force_suspend/resume misuse skips resume
> >   in reset
>
> I guess this can be fixed with pm_runtime_put_sync_suspend() and
> pm_runtime_resume_and_get(). But when there are active children during su=
spend,
> then these APIs will return -EBUSY.

Thanks Mani.
Since pm_runtime_put_sync_suspend() may return -EBUSY with active
downstream devices, it may not guarantee the controller reset required
for PCIe error recovery.

>
> > - [High] PCI: qcom: concurrent unpowered ECAM access during firmware
> >   reset
>
> THis one is a known issue and can be ignored as this has to be fixed sepa=
rately.
>
> > - [High] PCI: qcom: unmasked MSI IRQs can access powered-off DBI during
> >   reset
>
> You need to mask MSIs in this path as like qcom_pcie_shutdown().

dw_pcie_mask_msi() only detaches the chained handler without restoring it,
leaving MSIs nonfunctional after reset and there is no counterpart to attac=
h
it back. I'll add a dw_pcie_unmask_msi() helper in a separate DWC core patc=
h
and use it in qcom_pcie_fw_reset_root_port().

Thanks,
Mrinmay
>
> - Mani
>
> --
> =E0=AE=AE=E0=AE=A3=E0=AE=BF=E0=AE=B5=E0=AE=A3=E0=AF=8D=E0=AE=A3=E0=AE=A9=
=E0=AF=8D =E0=AE=9A=E0=AE=A4=E0=AE=BE=E0=AE=9A=E0=AE=BF=E0=AE=B5=E0=AE=AE=
=E0=AF=8D
