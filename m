Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798257531;
	b=ui3PUIcxMO9hEsGYSwI5pt0mexbvYnWS6bFeLAV19baeedAVIoGag6ICtyDu3qBOkDEb
	 si5hGxr5N5nEhpAw7iy7YDMZBlbygZrfn7fPIxPvZ2d8zGyzwY7/BZ53K/IFMMzUqf3R6
	 SKDAE+RSYZzYn3tYW9s4NK4Xzjpty2NXmnt+/kX3g15Hzi7FHFe5xQWMG6l7mPQQXfbMV
	 0cJ8Th4UQqpddNRWY70Gly1Bxj6DwbrKn7H19Cm5tslKddpm12/bW1ptt1FjASgrtfqC7
	 KjbyYmz4OK2SZRPMo3ICZ2w6fhEHduDXUl6Y2dbMi+tOF62EWGy/EkMT1VqYvoQNUwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798257531;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=foijLQHEkSIy8nDc1UZatcr0/xTgavCcHy99sxZsT0A=;
	b=ZRg9zy4JGFCzKrJ1M2pts6iIzkcbCdv21U95P6wlycmfbb/Vngke+vUr7FgU6vwhfGIt
	 6lc2Lz0rrz/6pcQ2wr+awlwcY/wfZcifPUOlalhVwqENGH8Qie8O99Phaf1K5q58fLxcN
	 UbqitQIPQfb0xLURxgXt0vz8wRl8sVe8StpYa3BXZ8FvWGlMYwnx1Mk11tYkkxxIzdf2V
	 aaGA6dAUswqpZaBEbWpSdnT/N9e+kN0xYcVqK91qCTG5W1InIJTydfnvF7KCrrvlzkzGL
	 0gpYGbTsLfW7LvfzBcPoY3TBqci30pGe2XlEslpg9r2fl1zNMDA2JHTGfYBIBdprX0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LR+WSzhN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TcGQvZqg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19942606A31A
	for <linux-pci@vger.kernel.org>; Sat, 26 Dec 2026 03:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19942606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LR+WSzhN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TcGQvZqg
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ3aPu0877845
	for <linux-pci@vger.kernel.org>; Sat, 26 Dec 2026 03:58:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	foijLQHEkSIy8nDc1UZatcr0/xTgavCcHy99sxZsT0A=; b=LR+WSzhNzaozk3c8
	pCuNUsG46OQH5Zus6n2NZMsvvrAT19ApWXS5fHEAWCqqVElGdJTQg/wMF41lj+Sw
	enSkpNG1iJ8Y5gzUT9dUnNQOzJ/y21N8mav3uQKv01L5LLyMUUnaToFRe8wdXLfl
	uT518jVEqikQctlrIaiVD1NP8fp45U7ooRLqkdvXs5YdIyDp8GvNOVP+NDoR5m/s
	Uhj8EmGWlbfT5glMJRkg2NjtMHOlibYlOs8FRz62sv2ksuLvcLOSeVYg0r8I9FJr
	jbxx4tvXiYaj+lpg3j5W+C4seWGt4vE2WAljfFddjp0oB+tuc5pm0Pbp5YNSQZFB
	Udbh9Q==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrg409-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Sat, 26 Dec 2026 03:58:43 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso5159407eec.1
        for <linux-pci@vger.kernel.org>; Fri, 25 Dec 2026 19:58:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798257523; cv=none;
        d=google.com; s=arc-20260327;
        b=FXI3ZYY58XCBxHfRB5xDKsLu+CrkVkecuKSdcD82u4E4m2Mfhsyxnnf5aj02MAwRDP
         ikEnpIzHltCZ0vwZo4pADMSKjXMymbGOkhYRnNewM7bR+7K219NffwextDa0jtHuZiJ9
         UMBmSwc52DL8WuqVJmLhWVFNPF0YdhPdeFjjOxIA9HnDwYR2HbuhMJNC2EAYT95vvJ7s
         85gFaznKcoLkZQ29uIIv8VrhqJH7LHqiuSf207XejuGW3FhROZrIOmKABqzbhmthM9R2
         7Aygg6mbEHYiy9LTmwBFK0hgzukrDweCU5r+L8SIFWIRV2Bc542teMaB+4mQEhOqz7FS
         69wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=foijLQHEkSIy8nDc1UZatcr0/xTgavCcHy99sxZsT0A=;
        fh=orV/bsOdGA1InWTGbB338W8J8Eo0uxWy7arBJgHJqj4=;
        b=kGqQPyTaJotBlu/v7GkI6zg8qe1kSuTq08Fph9bjmscN5CL5AQDze2FSMzXO5a/IWX
         Q5M8a4WuBFzHUSY4bJ7ozot+M6qQiJDkdh13Wok5sddW05+KMXrnNiCWx2PIAtXttDzp
         Al6we2eGUeudVK7cAbgOnFYh8LDkfMyCS6gIMvxejkcjQ63vDs00Tli5Rir7G+F/omW7
         QyZ0NX8urdeuGsZgYj/tQQmz+lN3lU4T1p6YosxGCXas8uCMPWAwS/2sy31TLwXhtsQf
         qEXxx9IhyIRuYsyre5+DdxJu5YpyzEpAi7pgerO7O31BMNtBkpxz79qK9gWZHu64bplO
         IoGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798257523; x=1798862323; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=foijLQHEkSIy8nDc1UZatcr0/xTgavCcHy99sxZsT0A=;
        b=TcGQvZqgrsxoMMzo44pjCaJd/Dip7mvi7t4yiJNa8Pc4srdk4HSWlU2jvBweVNnEzu
         kpFDq7zA7Y38rAwwU778tIwW7qjv9LA7zKqc2JINBIUz2LmLk4ZLtcr/Z2VUW7VyiarM
         m3PlrtR1OJNG5B9zs/nOIm6MCbOcqkZDxHHE5/Amn0h4GTrZC795g21o1gFcMVhdJ71r
         5bYsQQmjZcP18k6DUM17v4lOA/XPcGT5A++tAwiRfhcBF9+0PaL5h9QvdYh/GwyShH+T
         UQyLlUuM77ItUhZ5I2ruVwwBctlcAL4D9RqCWPzUd332yjyD2w0mu0XHT6U+Cz1hrISY
         d/eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798257523; x=1798862323;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=foijLQHEkSIy8nDc1UZatcr0/xTgavCcHy99sxZsT0A=;
        b=b7MAa8q6RXUDfMaAUhZjkmxk2q5+om2jjRqB0U9RcpfQ9+VKYo73Kd6CU8cQG/GsIY
         K2Cb0dmgzSdkmPObeEAZPG9gdrnhBE9X3TV57upUVtTTAeVZ7KKMj58+/CKA/NNbv2dB
         3mwQ6cYQEHowQ+tl+JhI+cu0FKqw+SehzoLWmKYMF1xDAfITQlxlt/A+OKz3wgkh//DS
         2HaRfoKO4D2rtI6vWgNWGHv2zZP7QsuDKOUfKbXyIw4qUjFtPA40nUYy4bHgy3GYmJUu
         6xEWkX0XmyQEkOgUelcI8stE2Gpi6OQl9wAp1mUDj58WRnLPt/yQ98ibFto5Ewv9EcXE
         fBBA==
X-Gm-Message-State: AB4q+uHpgvPHl5fj+SCx5x7mGq375aH1uV50XCKkfSxSUaUPxTynK0HM
	BdsSMhdOXWK03vbq/R+KmsnG6suK0Ykqvbh8rB53bPtaT7/nJ/GPwblQiL2hzW4jPZg2Ec9RW8B
	2cJz1DswkzserxnOoynXTOg3WMfWES+x+YRJFy4ELOghwff2Au38rv97XUXb1tYlyNJ871MSXlM
	+pAGf06B9k8IQLP+YaSm3ufJH0q5hX0b4RKy7EuQ==
X-Gm-Gg: AZFdTZft4qVBGLGz0CmFiDbSjVvyqMc1nmaQWmT//9CAr4itq6kOwBj3hrxF04MuZJZ
	8V39M4Z7eQEKmCk6ohRWKB+IeamtoVGz5esX2G78JA4Jm0XJI9aApynERv77jwNwClKoARXrnZ6
	pwNt+l6oDXPjugX7EAsfkjkqc69VXGdlm7BMAZNdnt8IFjUlAbl0CLesf7NswncFYA8g==
X-Received: by 2002:a05:7300:6902:b0:38a:4b1b:1b3 with SMTP id 5a478bee46e88-38b278334a5mr20044320eec.20.1798257523000;
        Fri, 25 Dec 2026 19:58:43 -0800 (PST)
X-Received: by 2002:a05:7300:6902:b0:38a:4b1b:1b3 with SMTP id
 5a478bee46e88-38b278334a5mr20044269eec.20.1798257522213; Fri, 25 Dec 2026
 19:58:42 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224-qca6595-pwrseq-v1-1-b22d16c4fe78@oss.qualcomm.com>
 <sashiko-outbox-286952@kernel.org> <CABEgwVPGGnPW6AEaX2XaDZc7uFOA4HuANYg=wF7OxR050hbhJA@mail.gmail.com>
In-Reply-To: <CABEgwVPGGnPW6AEaX2XaDZc7uFOA4HuANYg=wF7OxR050hbhJA@mail.gmail.com>
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Sat, 26 Dec 2026 11:58:30 +0800
X-Gm-Features: Aa3M54orsV8A6sHUVw8aVZ2Jc6BJLLuJDw15ZhVtLEHIKoRP74P6NYISK4bSNr0
Message-ID: <CABEgwVPtw_zP-KPMCnXxo6m7QCxEewnyhaQZMfzk+qk48-QhiA@mail.gmail.com>
Subject: Re: [PATCH] pwrseq: pcie-m2: add QCA6595 support
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b2f3b73 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=c92rfblmAAAA:8
 a=yvfvfArHe2Dfeo_Y_7wA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: DXg7zMWlNBcUvMYbckntuYV_u4yNsPqy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDAxNSBTYWx0ZWRfX09btoFGrKkd8
 M/ke1d+Q9i4u04Vp0TiDvKiajCrD7nnc/xiAr1FHX0GVlF4SvyvAwt8XDmJHUQWFWYlnzdYMrPd
 5sj8Zhg+JF41VcFWTPTNYgWcd4RKPpY=
X-Proofpoint-ORIG-GUID: DXg7zMWlNBcUvMYbckntuYV_u4yNsPqy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDAxNSBTYWx0ZWRfX58dSurGgEcL9
 1/bv2yVfFMU3WgSd9sQqaX6WoaeJoZtY1mF46KKthUL3j9ZE6Pa/DjQZKyvZ6mp/Fu9L4RlYD4k
 aqPHOMuzkPvYF8/XjMGCBzm9H9RYwglllILhWaMXf5ak0p3kS1JNz9FblQDOm6Z7bS4ih+d+fj8
 D1fIl3W3m+dNNVw+AeAkKpBt4C4mMC8o0gRAJSYFvxu6OduZpyL43tgbFT2NJvsykSqUgod/QFz
 0Sl9Mt7nxKNi6DYPHCxh+vf/ZleBALrmZkpM8CnZVqAOY7OJuq0NAlbmEYlXGTJKtEiwXrHL5BU
 gARakB50ZCFJ1RC/N3wzpb0/FaqPSyzzs06lA8Kka3derJl5KpbVSrPillmMyD3yjd27pk7WyWU
 fi8KtJAM0DsorwWn/XKS5R5M3yP5UYLDrNHgZT954NeAVPji6lqoNpytueeBPg5Vf1eKguAgfV5
 hff1DS8s+tr3ZBbENDw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260015

- [High] pwrseq: pcie-m2: qcom,qca6595-bt has no hci_qca match or DT
  binding
=3D> comment:
"qcom,qca6595-bt" is defined in a companion bt-series submitted
separately to bluetooth-next:

    - patch 1/2 Bluetooth: dt-bindings: add qcom,qca6595-bt
    - patch 2/2 Bluetooth: qca: add QCA6595 support

    https://lore.kernel.org/r/20261225-qca6595-bt-support-v6-0-873611105267=
@oss.qualcomm.com

This pwrseq patch targets brgl/linux.git; the bt-series targets
bluetooth-next. Both will be merged via linux-next.


- [Medium] pwrseq: pcie-m2: wildcard PCI_DEVICE() match for Qualcomm
  0x1102
=3D> comment:
A search of in-tree drivers confirms that 17cb:1102 is not used by any
Wi-Fi, MHI, or other driver.
PCI_DEVICE() without subsystem matching follows the same pattern
already used for Marvell 0x2b43 and Philips 0x3003 entries in this
table, where the device ID uniquely identifies the chip.
No change needed.

On Thu, Dec 24, 2026 at 6:19=E2=80=AFPM Junlin Zhang
<junlin.zhang@oss.qualcomm.com> wrote:
>
> - [High] pwrseq: pcie-m2: qcom,qca6595-bt has no hci_qca match or DT
>   binding
> =3D> comment:
> "qcom,qca6595-bt" is defined in a companion bt-series submitted
> separately to bluetooth-next:
>
>     - patch 1/2 adds
> Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
>     - patch 2/2 adds "qcom,qca6595-bt" to qca_bluetooth_of_match[] in hci=
_qca.c
>
>     https://lore.kernel.org/r/20261224-qca6595-bt-support-v4-0-a83e866203=
7d@oss.qualcomm.com
>
>   This pwrseq patch targets brgl/linux.git; the bt-series targets
> bluetooth-next. Both will be merged via linux-next.
>
>
> - [Medium] pwrseq: pcie-m2: wildcard PCI_DEVICE() match for Qualcomm
>   0x1102
> =3D> comment:
> A search of in-tree drivers confirms that 17cb:1102 is not used by any
> Wi-Fi, MHI, or other driver.
> PCI_DEVICE() without subsystem matching follows the same pattern
> already used for Marvell 0x2b43 and Philips 0x3003 entries in this
> table, where the device ID uniquely identifies the chip.
> No change needed.
>
> On Thu, Dec 24, 2026 at 2:53=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> >
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [High] pwrseq: pcie-m2: qcom,qca6595-bt has no hci_qca match or DT
> >   binding
> > - [Medium] pwrseq: pcie-m2: wildcard PCI_DEVICE() match for Qualcomm
> >   0x1102
> > --
> >
> > commit 454a8f80e6cc244501e9bdafa25fb3b3854e65fa
> > Author: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
> >
> > pwrseq: pcie-m2: add QCA6595 support
> >
> > This commit adds PCI device ID 0x17cb:0x1102 to pwrseq_m2_pci_ids[] so
> > pwrseq-pcie-m2 creates a dynamic bluetooth serdev node with compatible
> > "qcom,qca6595-bt" when the device enumerates.
> >
> > > diff --git a/drivers/power/sequencing/pwrseq-pcie-m2.c b/drivers/powe=
r/sequencing/pwrseq-pcie-m2.c
> > > index 56c5d51293c10..48f437c867950 100644
> > > --- a/drivers/power/sequencing/pwrseq-pcie-m2.c
> > > +++ b/drivers/power/sequencing/pwrseq-pcie-m2.c
> > > @@ -215,6 +215,8 @@ static const struct pci_device_id pwrseq_m2_pci_i=
ds[] =3D {
> > >         .driver_data =3D (kernel_ulong_t)"nxp,88w8987-bt" },
> > >       { PCI_DEVICE(PCI_VENDOR_ID_PHILIPS, 0x3003),
> > >         .driver_data =3D (kernel_ulong_t)"nxp,88w8987-bt" },
> > > +     { PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x1102),
> > > +       .driver_data =3D (kernel_ulong_t)"qcom,qca6595-bt" },
> >
> > [Severity: High]
> > Can hci_qca bind to "qcom,qca6595-bt"?
> >
> > qca_bluetooth_of_match[] in drivers/bluetooth/hci_qca.c has no entry fo=
r
> > "qcom,qca6595-bt", and no binding under
> > Documentation/devicetree/bindings/net/bluetooth/ documents it.
> >
> > Because pwrseq_pcie_m2_create_bt_node() uses id->driver_data as the OF
> > compatible string, hci_qca never probes when 0x17cb:0x1102 enumerates.
> > serdev_device_add() still succeeds and leaves an unbound serdev device
> > occupying the UART controller.
> >
> > [Severity: Medium]
> > Should this entry use PCI_DEVICE_SUB() instead of PCI_DEVICE()?
> >
> > Commit a39ac4651e3b ("power: sequencing: pcie-m2: Match WCN6855 and
> > WCN7851 UART BT variants by subdevice ID") switched the other Qualcomm
> > entries in pwrseq_m2_pci_ids[] to PCI_DEVICE_SUB() because Qualcomm M.2
> > combo cards share PCI device IDs across UART-BT and USB-BT variants.
> >
> > With wildcard PCI_ANY_ID matching, any 0x17cb:0x1102 card with USB
> > Bluetooth or a different SKU will still get a UART serdev node and hit
> > a failing or mismatched probe.  PCI ID 0x17cb:0x1102 is also absent
> > from in-tree Wi-Fi and MHI drivers.
> >
> > --
> > Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-qca659=
5-pwrseq-v1-1-b22d16c4fe78@oss.qualcomm.com?part=3D1
