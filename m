Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798107594;
	b=1vLA6RpfRT7/9Ii1vwhkkHntvECXau46vHHaeE+hn99jBGjsiagW8zNSg//zHx1PsY1e
	 fzyDF9zwh4a+0adipcsDm4Xy8FujxzMb+9BWIC2ihGeQcUpSTY7zeKg0RQ4WP8DTGZPd/
	 opxV71Fx9McB0s8IfeEjPrM1teF0hJwuQSnAQXwIwL5E1tPD6znRBlIoJTp2d+tGyKa9G
	 P32c0chMovaoMMTYZ9zrgk2JabU17lYA2Vvbqj+BHXvKLbPtkbMNpg4bgikM758Q80zxe
	 Kncbe+bFYi1RfWbs1gKkYhyV3onuj14jZ/TGo42xfp3lBYvdZIE1LWZYbIlP/HBuIRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107594;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cijIUa1BA0KIwJw0dw4ajj3CAX45HgkRpu3let6M1jE=;
	b=CAe34NGpL866SJjbnCpSekg8ZsO/VLA7echibq4HOhP5LZZdV8VYm/medHN0XN2M6VUE
	 cKyRSNkZGKLTZzD55Y/Y2BewK8R4FVcmtK01k3250SlAP9oXXv8znNoHQiznMfTwKF6lX
	 R9rtxVJQQGU9buF+cfIKYII8LlLpgeLYbxX5MIbFQnKUUxAMneAVl1y65imDSIZDuj8oo
	 16vFZpKTiikjV505YWDd8rhFwkqq5MYadPd1O5WuECk6KaPpi8vhjk6MuwyFrKYUDNxYX
	 WcgI/VIQR0jRFgjcP0Zdz1w4qNioLi0sNKDKTZResQHSNYYP551JXF0L59QOKtqNggQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xg7lFiKG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DS03IfzD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A0E606A31A
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 10:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31A0E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xg7lFiKG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DS03IfzD
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93YLK007757
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 10:19:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cijIUa1BA0KIwJw0dw4ajj3CAX45HgkRpu3let6M1jE=; b=Xg7lFiKGeHDH74SO
	Ym2RthDIJ04jbfSXP3szE4fbMVY7vLgdzTY5dWW5L4Yk7kqBo0SG9u+Www2BkTVJ
	7Lie8ijZQtaQKk39h/6vkWoRh4lOhuLWPg4hyeHhZe7Ql+/e6aPnuHusqZVExKsA
	UVLulQVuF/PfgcrztB+fh9fACMUFF+o86C2w4NWJirkfIlVwwcoqITxwOrDghz/m
	N91xaMdwAZ230LYtwYCym7x3tTjgulyTJfTBwTOHJTDg2vwdiI2ElUoy9wzliGO+
	5VSb5CeMTwnli++zIvTQ1tYkzgGL7a9y1Eq+o05ttH4k9Vtf4sfyKhLczkfjYpWH
	5iJI9A==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbcudvw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 10:19:53 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aad61c18cso8966419eec.0
        for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 02:19:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798107592; cv=none;
        d=google.com; s=arc-20260327;
        b=lvaqHjtUXJt6YAYaJY/8TkN2GkCRLDsMugzMU6r5rVtmilG8wCeSCvAFN7YJP3qbbL
         nchMCuPyK+w/p5j+fkus8t/TzrwHt2suZzLEkSr1onKm75WwowaXlu6U4/ydrMd2cYV2
         bLT/D2TNMaqyV8fR4hHscBveX4VLJWrSIacguEMN0h93TEy0Xw9SdKuhNrve/Upk304S
         aJDmjfG8obKumye6cudCm6lFj9+m4yAF6+4WHz3CIZ0i5rSB/iXP7rRvR4KvIli/xtuf
         9Luay4A0+E9dmx/Jh/0LmBSVYJGdOuuruyUq4bXu09kuNQmS9qlxKUPFIg6NtwV3w3QZ
         wRBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cijIUa1BA0KIwJw0dw4ajj3CAX45HgkRpu3let6M1jE=;
        fh=2E8G5L5HRIhYv0SLHRh0bmuG4bK/RxhrEd6+zC1U6gY=;
        b=sVErieQhx/DDU6UJrabZN9FvmPniRJfKDg0MTN3jBftTJ0jFO3tQUiR7y2b/wD1ihe
         G9vJSFmIhF9fM9f7iNluiBExhslQKuoKdVXRhhwktcDOwMSwGmRlhBbB8+/15ejLZRSP
         qOet3s1m0WDJdwggz8BWGweaA0OwhRQNEiMtUSJMF6KhHs0hhI/wEFwnX4QsQWWVQ7Nn
         YR3+L2+wCs+siK82rRsy9Hg0ebwddCquZTuQCbHegcWNEqVbHPzfDem1Zkzjk7WgHREV
         3qrCMzRfOG3bTSRrAf8Rh/vwpEArIJKM5Zop+Hrl7ox5wnpeCqRRV8ICSOvVYKEGEIsX
         I7zw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798107592; x=1798712392; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cijIUa1BA0KIwJw0dw4ajj3CAX45HgkRpu3let6M1jE=;
        b=DS03IfzDcLAEVIpSwX07YvH0k9ahQpSqPBAY91Zdd+EShCAwcV4ayrMEtjCloiJyGH
         FqGkjYVMmvneJnGxbcFiq2S4s1YkBG1/ivmQQ/5cNfErQ5Y5iIW+eIM9tqjh5+hZBCyG
         m4pjAEdoIIi+SRAsNPPi7jIP9Jo5sa8nR8WPD/amEtJ6srxbArSNsdAzQTxoqTwpX1FJ
         +9x3oURIjyaOCH3mSdWMp1e84GCD1WZo1fs7Fkkkxyk8XOamvocZFiVdkO02C+otMrE0
         1NCEoBj6nx8KpkxyhLIyeht7sO3zdCmDrTtZewlxsxqM/fOP81SpXJwk9f2fb5yZGIgI
         dq2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107592; x=1798712392;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cijIUa1BA0KIwJw0dw4ajj3CAX45HgkRpu3let6M1jE=;
        b=ewLdq7WTX44X9dhSea2NCy+z+Lhzu8PrwePBPExkEBR6sWf0YJKrn01F8GzIJuQKqQ
         1ih5dpHPFcEqdb3g+RFqx9N7Na/WHrwdWCu/vMi2D4K/KGp2lJyb4OmmfBr4BMUqtIsF
         JKbVgXkyNAPAiMRyoZZIig/F0juOrN1jdF3QwZJ8CeR37rDrsvmu9yn9l9Dn0ycJPCkz
         1rb/bOLYJjWST+/RBCfSI0ElxjdDNt+xtc+0Bh1efJyJo/Ew7RmiyKtip8b91K0JDghQ
         POHiIGKvqorXy3mWnAeOZCDnADMQFWCCmoNr+9Rs1UMpyY8Q0VUVNgOGlOCi1zrjccPC
         el0Q==
X-Gm-Message-State: AB4q+uEvoYzV8HWH+pYYvsDcByrug20p7+N7jD/xpyyroCyaSJTTNGf1
	CZO6OyJ1RoyYppW0kYdAMhdSaGh7nxML6cwQIeWlTOmUrfzzeIVeHbkrV5WVazFRsk51puEeWgv
	2z+cjrBcFFi7bP5DZ2a/4ImkU1FEbHySfWmiYehKP8jpg2ubXa3lonFrERDt5F2o/6rNRX0tiof
	aZLa+wC0d8FYQOM1LK3CRp6xRabiwTkd9q+zR8tD8oULWEprKk
X-Gm-Gg: AZFdTZecBi77k/3JuFaVBnLVvD1pWZYLMV4GUA6Pz8Dj+7weqfidb6P7zfyV7iTRdCw
	4Tt9X3zEz/fzS1EJ+GL8lgPSeBFC5BzVe2fxnLgg53noUM6fzScP0ZI/LuuZ5DQnHLp08Xl0zZ5
	GSouOi3URLsLCJP6CcQFZ+dyh08fcSthaCceGm1eLjFsevmOkwU1lSDDJfCaFeD4hNTw==
X-Received: by 2002:a05:7300:df02:b0:387:48ee:d9e with SMTP id 5a478bee46e88-38b278cfc00mr11401416eec.6.1798107592084;
        Thu, 24 Dec 2026 02:19:52 -0800 (PST)
X-Received: by 2002:a05:7300:df02:b0:387:48ee:d9e with SMTP id
 5a478bee46e88-38b278cfc00mr11401394eec.6.1798107591581; Thu, 24 Dec 2026
 02:19:51 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224-qca6595-pwrseq-v1-1-b22d16c4fe78@oss.qualcomm.com> <sashiko-outbox-286952@kernel.org>
In-Reply-To: <sashiko-outbox-286952@kernel.org>
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 18:19:40 +0800
X-Gm-Features: Aa3M54pItztvLsbQmDv_tsG0rh0NxWIiALwwAT253HE8mhyW17Uzugq_W8URWMY
Message-ID: <CABEgwVPGGnPW6AEaX2XaDZc7uFOA4HuANYg=wF7OxR050hbhJA@mail.gmail.com>
Subject: Re: [PATCH] pwrseq: pcie-m2: add QCA6595 support
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfX/waF+kEQ8XYg
 zfgc+mVgpm8b2LaMGo59ir7d3NXBfmwXNtPEjU6yAv89fmeCCQ8k784cdQOf/3/xsGu9hVHQ+py
 p6cfJCcscwNiNuSq7LB/d4n0LJOoKD4=
X-Proofpoint-ORIG-GUID: UvZlo6PSSf39-nR8-Lf1-e52NBJjdiiB
X-Proofpoint-GUID: UvZlo6PSSf39-nR8-Lf1-e52NBJjdiiB
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2cf1c9 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=c92rfblmAAAA:8
 a=JYCcb4I7w2o1SAtVNaAA:9 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfX0JLwnsLotNcs
 oNeiN1VLCLVhR8V4Ih6vLWNE1ad6guYiLgB7ZRg/z9XDMQUEHN0qIhWwmGJVrIRHVKRU91v6Yj0
 p3n+ll250HSd7IXhZW02ZWW7TMNoSXO5fL7qF4eZ67f1ncNbcp68WTuS4iMFk6N+IHp/v5+I/dt
 R722a6t7Sxarc3PpHgnR0H8ruq7TqPVgS6jXRSoD09/M4OOWDYCx0oTtn9kOMl8/0NTDboVPY9L
 3usrzaLs9qpjn0CSaf7N04Oj280yAMrzECD1CzF0WflFi5GSJPhgdw5srEraRhXYMBDUe3eCwr0
 e3o7O1C7ZwCvO1RnBoVjHlQNQzuj+V5WmSixu4R9/BqqzAdJWImyh/HLOJjfnleGJZF33g1kkOv
 42f+AiJYgANvZ9AHA/ZySiw02vcB7afdGQfeYHeGuNcAtUS7xN9BvqMiTOu3VlnBJsjkg/YR6Sj
 7rirnzWxPrnH12bAvMg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240040

- [High] pwrseq: pcie-m2: qcom,qca6595-bt has no hci_qca match or DT
  binding
=3D> comment:
"qcom,qca6595-bt" is defined in a companion bt-series submitted
separately to bluetooth-next:

    - patch 1/2 adds
Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
    - patch 2/2 adds "qcom,qca6595-bt" to qca_bluetooth_of_match[] in hci_q=
ca.c

    https://lore.kernel.org/r/20261224-qca6595-bt-support-v4-0-a83e8662037d=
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

On Thu, Dec 24, 2026 at 2:53=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] pwrseq: pcie-m2: qcom,qca6595-bt has no hci_qca match or DT
>   binding
> - [Medium] pwrseq: pcie-m2: wildcard PCI_DEVICE() match for Qualcomm
>   0x1102
> --
>
> commit 454a8f80e6cc244501e9bdafa25fb3b3854e65fa
> Author: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
>
> pwrseq: pcie-m2: add QCA6595 support
>
> This commit adds PCI device ID 0x17cb:0x1102 to pwrseq_m2_pci_ids[] so
> pwrseq-pcie-m2 creates a dynamic bluetooth serdev node with compatible
> "qcom,qca6595-bt" when the device enumerates.
>
> > diff --git a/drivers/power/sequencing/pwrseq-pcie-m2.c b/drivers/power/=
sequencing/pwrseq-pcie-m2.c
> > index 56c5d51293c10..48f437c867950 100644
> > --- a/drivers/power/sequencing/pwrseq-pcie-m2.c
> > +++ b/drivers/power/sequencing/pwrseq-pcie-m2.c
> > @@ -215,6 +215,8 @@ static const struct pci_device_id pwrseq_m2_pci_ids=
[] =3D {
> >         .driver_data =3D (kernel_ulong_t)"nxp,88w8987-bt" },
> >       { PCI_DEVICE(PCI_VENDOR_ID_PHILIPS, 0x3003),
> >         .driver_data =3D (kernel_ulong_t)"nxp,88w8987-bt" },
> > +     { PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x1102),
> > +       .driver_data =3D (kernel_ulong_t)"qcom,qca6595-bt" },
>
> [Severity: High]
> Can hci_qca bind to "qcom,qca6595-bt"?
>
> qca_bluetooth_of_match[] in drivers/bluetooth/hci_qca.c has no entry for
> "qcom,qca6595-bt", and no binding under
> Documentation/devicetree/bindings/net/bluetooth/ documents it.
>
> Because pwrseq_pcie_m2_create_bt_node() uses id->driver_data as the OF
> compatible string, hci_qca never probes when 0x17cb:0x1102 enumerates.
> serdev_device_add() still succeeds and leaves an unbound serdev device
> occupying the UART controller.
>
> [Severity: Medium]
> Should this entry use PCI_DEVICE_SUB() instead of PCI_DEVICE()?
>
> Commit a39ac4651e3b ("power: sequencing: pcie-m2: Match WCN6855 and
> WCN7851 UART BT variants by subdevice ID") switched the other Qualcomm
> entries in pwrseq_m2_pci_ids[] to PCI_DEVICE_SUB() because Qualcomm M.2
> combo cards share PCI device IDs across UART-BT and USB-BT variants.
>
> With wildcard PCI_ANY_ID matching, any 0x17cb:0x1102 card with USB
> Bluetooth or a different SKU will still get a UART serdev node and hit
> a failing or mismatched probe.  PCI ID 0x17cb:0x1102 is also absent
> from in-tree Wi-Fi and MHI drivers.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-qca6595-=
pwrseq-v1-1-b22d16c4fe78@oss.qualcomm.com?part=3D1
