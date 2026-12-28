Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798489923;
	b=C664y9vAVBl1pnz6jE8ELy8sKd6jsxtbIEryU09B0KgGCXPyZ33WzIHwJ9wSAvcm5BSZ
	 0iM0cseE4OnIPSZ3TOkwfpwf5j9igfj2lCkIHcRFjWYcUVFSY2Q2GmtfgyY0KBx70ZrN5
	 /1KCW1uH5KgAXwAP8JUAWbinvz7YpYviMOm2x51kGeUlEjhelkfNoW+gL5CPV5igWn1Ee
	 MaVbJV+PZNBxXCHRIHSDRQqiO5sF2cJ3tiudRIqj3F6hFhoOWoRu7+zV752j1Hd+b5rK/
	 bCSht4vHuLcaciMcfZLglpnAXiW7OkxIiKMNNDVJj60KxwzSuhBI4cQYxQogEVAf5Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798489923;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=p8e1lZ2FA3l+2QoPVV14F26OqLTpNfoAZrSZ+7AFkDQ=;
	b=HQehoQ4Io4cPHDxtdYJsnUoDlZe1cnl4ztpHEraHoPV8IdXT8/8MUrQ6sDe5cHhlSY/Y
	 fvlXHz6gbKUKj7REfKnLr9lVQrGkVw4G2L67uTUE5eWxTy7Gxa8ZYJbiOKlvjbN9Iw/Ro
	 4ONTSj55bSjM7XWYsdfXy7nW3CX2PZFcIEVW6hImDO22x4XHpdlGtqn6vKo2MdCDCSbi+
	 exKmyLIklfBElF8SAl3QTQuNgvFp3EddP/phFoy7AoEFQuMCw01vDibQjSWf3ACox30rc
	 65B4EYZ/rpWcUciHxf+2+rUpHy5NhWpzIVP5tNdvWLMTjZ73uJfKI4Afquv9TlLE3DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LJtH7OaM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QkJcz0QZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B79606A683
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 20:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2B79606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LJtH7OaM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QkJcz0QZ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSJpw6m1131415
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 20:32:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p8e1lZ2FA3l+2QoPVV14F26OqLTpNfoAZrSZ+7AFkDQ=; b=LJtH7OaMHSVcvwWK
	sN9Dyj5lc00c9sLgGcR4tC0mQfT2D/ewaN1ymanijUiOcK6BRkYicMCNQgQzy3H3
	gIrYnu06PSOiRDUA2jaYFlRqTTWsFyt/Z438ovjLBKye35H2ztUK/bvv073/vXRL
	REGzSjLVm+Rd8Fz/JFoC1WR4DIr1HWMcRFGYiFB/E+FA0mOnlV5q9JbWoFTS5J7C
	PoGL9l98+4e1GbX17r+NQuEeZ9Ro81XEl+imWe14FTV1rpak4aw4KBaLqQAw61mw
	Jtx+ALqskIWc2iYAOxLx33ajNHrIR9adgWWlNgdh80pEsTSYMua7Quzlxo/rrHPJ
	elGBPg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuu7gfxu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 20:32:01 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92677dd0cdfso31851086d6.3
        for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 12:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798489921; x=1799094721; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p8e1lZ2FA3l+2QoPVV14F26OqLTpNfoAZrSZ+7AFkDQ=;
        b=QkJcz0QZ91Bpe/+FvgGeLDpO0xCgn6IVBDk2YJZYXPnYOF+5nL5vWP9dclFfrZ39+2
         SRpIlR/xecwtNrS3/yQb3tsfXZ9u5p7BeFzs7DM0CKooBx7aMouT1Ew3wOWhN243rh4D
         8/iFsK1CdGR96UOT2BNLzG7PMtMtdwCHtrtd1a9gti13ZjSKV+7GqND8YfRYsqh1hN3U
         4DITv0xiXBH/NBKxbqVY326+lesOnsZLg9sBRNMwq5NPRgFV8cL0m9/eoWkQvSOraqWC
         9T+kF4IdQo8piQ5xG8RV2E/Nm4Jo71tRnu6BGj0HGbXeiUEp+c+m/xX6w1nhIGIoOHPL
         uHdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798489921; x=1799094721;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=p8e1lZ2FA3l+2QoPVV14F26OqLTpNfoAZrSZ+7AFkDQ=;
        b=AD2EImpMzO1AM8yj/u03VHJq5TZ5UOIFdAnPYaLXAgzisHk05nF+CZq6e3iwyOkg7C
         WUkEIqd2Zw3qF8g7E2UHX+s7MFN9++V8hv5H5iCMUm13ffnoFPRvw7AEwYL9k4s/Fi5x
         MVoMWSCkmi1Kb65XSVewFaa+9xtAfoDGnS5tqXMFOGpP6MQu0bd7j8Pt2kRItQ6Dv68M
         q3IPIFYRFkRlwP9rxsWETBvg4cs4syxRNAeYmQAaUGPL1uiQeb1VhfnxbhAGVdlv9saw
         QVfYiqXppEc0BVPm9U1o/MQAYDmY3F0vTTbLDvgH6lNXWsGW4b4TuOO28Ptry2bEaNxg
         lGPw==
X-Forwarded-Encrypted: i=1; AL+hErEWSRivEw6GstDkjHjAVMNajTYzWRDn5G81JDZmFQLy6uqwiHUQkTLxv8UbxKOVCSgU15SNk/8UDsA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2RTpsUijHaG7HqFnHIKywxyh5RYHOBPqN13uYdSOS3Rpb+vL1
	3KXF/2MwGJ6dvjk2RwvEgjsfaUXe8zfNeC3sknHqDFKcp1PUIXQbVi1pdPJiuUTITjQxFjQcs3Z
	BKsZWuGNEuGKfjQMEjxjXRZ9lmchJYbylV2l8x1BbpFp4dW0YMSDYfMhwCKOq++Q=
X-Gm-Gg: AZFdTZf+0+PBfmTA1Xjhg7HNz+DGuWB9kN6vaVS30VIMOBY9cD47LVwX9dXW6Y1Jsby
	0L6MCHJ3nlp53L1/esXcKhbL8ReSAwMY+OunQgT6CBGciQIuQCxiHFM23dFKqvLrTc8wDMb/aVT
	P9F/BJSsVXQcyMO6S3Ob4ZhzBhRop/zxRFHEZ5fEzGmFKInAb3q+nR8hO9vQIIoxPBbgWj0/Ram
	OZ9ZvvgdrMS+WvdGRlAEm5JrKmVvUUgjv8ZNFJWkm+uCsnhp+mSA720/GQX29ft4uY0x+QUYDVI
	oxPO9EgAkjuXxU0gf4yZU2upE2k+oGIUujntR/PuGV/kf5Q2QRR6YaGHd7Nq7iDAAsIibShJKhM
	InADKLHWUd1x23yhUIv+y6dmsKhe6REklVfEhrUwAY45IMlk6HiRnFQULXJhoCfzpJPBPp7RF48
	jXyaddQLyWqi6yZjdHOgRQGIKjvxTndQ0ifzFW6KfRkJdhFH3b1monEcKXTxKbP4kYgSK79/uXE
	dK6Lew=
X-Received: by 2002:a05:620a:7114:b0:957:249d:5ea7 with SMTP id af79cd13be357-957249d5fefmr3472651085a.42.1798489920741;
        Mon, 28 Dec 2026 12:32:00 -0800 (PST)
X-Received: by 2002:a05:620a:7114:b0:957:249d:5ea7 with SMTP id af79cd13be357-957249d5fefmr3472647185a.42.1798489920246;
        Mon, 28 Dec 2026 12:32:00 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm64748637f8f.56.2026.12.28.12.31.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 12:31:59 -0800 (PST)
Date: Mon, 28 Dec 2026 21:31:57 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Wei Deng <wei.deng@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pci@vger.kernel.org, linux-pm@vger.kernel.org,
        quic_chezhou@quicinc.com, cheng.jiang@oss.qualcomm.com,
        shuai.zhang@oss.qualcomm.com, jinwang.li@oss.qualcomm.com,
        xiuzhuo.shang@oss.qualcomm.com, mengshi.wu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Rahul Samana <rahul.samana@oss.qualcomm.com>,
        Yepuri Siddu <yepuri.siddu@oss.qualcomm.com>,
        Vivek Sahu <vivek.sahu@oss.qualcomm.com>
Subject: Re: [PATCH v2 2/3] power: sequencing: pcie-m2: Add QCC2072 BT PCI
 device ID
Message-ID: <azLHPUTReJ4E0tVj@tern>
References: <20261223-b4-qcc2072-aux-v2-0-477c63dbf9fc@oss.qualcomm.com>
 <20261223-b4-qcc2072-aux-v2-2-477c63dbf9fc@oss.qualcomm.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261223-b4-qcc2072-aux-v2-2-477c63dbf9fc@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA4MCBTYWx0ZWRfX4YekO7upaJUR
 R5n8DwynwWf2hbI4oVNIdDZDZK5vq3fCe7hJEhobInoInWM58I16BpzLW1YiT7cLC/7coR1q29a
 B9s9OVJXZe1YgmhhvCWnW9FiTJpdg64=
X-Authority-Analysis: v=2.4 cv=QqfLTlyd c=1 sm=1 tr=0 ts=6b32c741 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=oUbFLKuASIDPmWaIcZQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: uyC-7VfbxYhF8oeQR9Jt6oD7czJFNe50
X-Proofpoint-GUID: uyC-7VfbxYhF8oeQR9Jt6oD7czJFNe50
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA4MCBTYWx0ZWRfX8yXD4GN1jb7w
 ctwUyTG0OAJ3MeH5SyGuyvTDqt4U+MpjRHvcb2V3SehRQIl07uR/zKswwLEoqwDKDywDv07xSsi
 VGG7PBN+8hm7yjflSJ3QiuYqgB3DqEo3uL5yfil6UVl6ldzjGsQEBL2QMyoWLI/Cgaep76qgDYr
 nPbdGN0GDmCgynhYX3LEtBmZAdOmONOc+iGbgpPHLFP3kzdaKe+SaJFZBcPyJBcSvqPPwQn8itM
 7T4fIJB+2QkGCO/iqXsQj6e8Y7br0LQbttKUlvyfLAUaQqR6FSh3jVW2Q0Wjed0Pn54u6OWnh6D
 3UfXaDC5OF5FBvRQ8GuzZywNjvvkuWq1S+x48Y+QFRJEFJcKL+dXQuUbWZEgkzttzli/2cSrTka
 odpzoGZedAH3vPDux64ZcUJgxxMmy0tsQ4zNqhtUdbQixQp/i1L5rSfZylUYMUD6D33wgD5Ldh8
 L67fOUBjO5GKqaxMUAg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1011 phishscore=0
 priorityscore=1501 bulkscore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280080

Hi

On Wed, Dec 23, 2026 at 02:11:57PM +0530, Wei Deng wrote:
> +	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x1112),
> +	  .driver_data = (kernel_ulong_t)"qcc2072-bt" },

Could this match on the subsystem ID, like the other Qualcomm entries?

QCC2072 also exists with Bluetooth over USB (0cf3:ea00 in btusb). With
the bare device ID, such a card in a slot with the UART wired up would
get a serdev and a qcc2072-bt auxiliary device too. That is what
a39ac4651e3b ("power: sequencing: pcie-m2: Match WCN6855 and WCN7851
UART BT variants by subdevice ID") fixed for WCN6855 and WCN7851.
Sashiko raised the same point on this patch.

One ID I can confirm as UART is Foxconn 105b:e14f, from an ASUS Zenbook
A14 (UX3407NA):

        { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x1112, PCI_VENDOR_ID_FOXCONN, 0xe14f),
          .driver_data = (kernel_ulong_t)"qcc2072-bt" },

Bluetooth setup over UART completes there with the earlier serdev-based
patches. I have not tested this series yet, and I don't have a USB card
to test the other case.

Which subsystem ID does your lemans-evk card have? And do you know which
other QCC2072 subsystem IDs are UART variants? The ASUS Ascent QN10 also
describes a UART on its M.2 Key E slot, but I don't know which card it
ships with.

Best
- Loïc
