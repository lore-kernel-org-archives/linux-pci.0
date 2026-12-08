Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796726495;
	b=Yp2L5xjzePM6thk7EXqTT38otNFpzTCeEoW/QS9ker6JbON+0zk6VR77VebejTbGokCA
	 +3YZy7xIDz4HHEyYh4yRdDrm4cvJy3hAvh0iVUDciw0f+tGonOoQbkmYaF+PXfG17jFpI
	 11k7vFB3ycOsCL9DuFGGZvYE9VkH/XcHs1zPIZ5/ugnzFEFf+QqkwXC24+FmRZ6F7uV97
	 hO2QP5Jv+eD0MYeQtVfmpyXQG0XLYL4l9iEL0ZMKqZ0odxl4fatem3Ybj7iq6lcsoS3jt
	 MSALzhkdxyJ6zFgRut66b6oWCNLCC68uIkXp+gKUwoL5zC7Dxl1d7IVHUGjQHluuvfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726495;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9Q7JOrOlv3Ep7so/0gdhWJIFst0lJwlkj8n4pfX9QYA=;
	b=d57hxszxsM5w7q83Un9KLrGtucoz9qb2fuZdl+xBsSPY/JWg88Nw2+gqjgbw6/7GLo7m
	 A69LtZNuR5maMAOOyXZRjVKfzNyV/lOZ4dfNXJSRko5HL+DjWJE2LoR6Yy7G3vt4q4j+s
	 /OcY/BEgS2T75GvKcHmjg6GYzPcf527pMfmymD6LUJ+48viUadoaqC5A6bNksipTgoEVR
	 x7cOVgWttcB8K8RZVuU8b6y/1j3gIJN2JJqdqM8ztMTGGHYL0M6TGSC2Tl5OI/yNgAIN+
	 ppDu3K4KZDjhnAGOBRgkuUpTxzuuAVKQtuKOhCkNoprPLuVY2jECQDxXRNjkaPt2A5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y6CoHIf0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kgHjOJvD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1AEB606A334
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 10:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1AEB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y6CoHIf0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kgHjOJvD
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87OChG1432253
	for <linux-pci@vger.kernel.org>; Tue, 8 Dec 2026 10:41:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9Q7JOrOlv3Ep7so/0gdhWJIFst0lJwlkj8n4pfX9QYA=; b=Y6CoHIf0Ed+XZx8h
	5a+kvYQ/e7Ntvr4g18P5pLCx7a+oF8/elxvisrBmaalX0npa2Ecb0HYum7vfUda7
	1uX6aTOcfBz8GDh+4I3+q663Sl78jS0OKM9FNcGtNqIpuIAi2UtA5GYmhTil4Ssw
	30rWIYu9FGvLr/HQ4aX5mHcVdeQ6bNS+tz81zJ60il/SoJEc0PEBQ89/tBW0luZG
	p5fWSiAwU55X1mgTmdd9sss+f9m87GWG8qrShsYEY3YNdH10UEcHfJmKwk8xMTob
	1E8doYvgirJxYtxNPs3JlwJsOyA9Iz/1Lsmtkrwphe7wY52VEpSmVcWtc1tdaXNZ
	gPkB+Q==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp8pwk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 10:41:34 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2273d58baso1494785b3a.1
        for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 02:41:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796726493; cv=none;
        d=google.com; s=arc-20260327;
        b=mLjQGyhiBrY4HLj3jYhrv0gt5OwgYOd97ZFNU4KTNB3pWsBd51e7tN85jK2FRV7Aqm
         n+z0wChvjbHPhVxW0SwYkbXwDu1jzrMJUyXWUfDBQSUoJxz8qxhiVgykkqwMOeqW1saq
         o58fWdGdeVIerAQWwRRLz5UlqPwzjrsHauRtP0hxY4w5mewuhLzBEiFmsEcOCtIqGiqN
         HM//6C0mdw77pmPKDiGvtsFFtWK7m7/qeCz4J09kHWJWTw1xQZJxZZGUwiUoY6sHFU4X
         77gZIxH8GwjZlWUYS60kTEYLTOrnI5HYl2LvYDMUu8H6BMSkSIKJH81LcIei0bcssIXU
         qfzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9Q7JOrOlv3Ep7so/0gdhWJIFst0lJwlkj8n4pfX9QYA=;
        fh=c5XfPQzKS/pKvuL01XXlg6HpX1eUmEhulEoaS4h+7XA=;
        b=egK1VKf/d/F+pyN18FpHQktLQOqvl75sHytQMeYloKG/Blxv6Ap7fVRG9IDBJrCwC4
         ZC8wGnOctddP4cxISNNMRuEnniNl6WCHQe3DbQ7o1LZSNChwKcGi0jL1sMZ3Ovk4k+ez
         GrVqQDMiCgYY7rC1aEiaHnnVtzxQJcC+Z5uXHkfscPi6GGq/pgt+aIkrnKmuN1be4vmG
         rQ967H3AceoiCMEM+AQsVplRhtw8lzicJPd9d0eya5Y62SJnXzTkDQ/ImEy4uT6+OFFw
         uQ8WCcGapH/xbxtYQpTeCQE/OVZhYYENNSKyeG1xF+3afcE6azMpTeom+B4GiDvIYgWR
         gB6Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796726493; x=1797331293; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9Q7JOrOlv3Ep7so/0gdhWJIFst0lJwlkj8n4pfX9QYA=;
        b=kgHjOJvDwJ0ncK3xWi18ranVJpmZ+fj5KxpL2tGoYoWT8nD6ZWhIARuU5AvlRK4rtk
         NowrF3F7PWum+Mb/zB5eNfUFg8Wc9dlp2LchaJCBnCKJknNI/q/MFcrOV1VWIFj0CN5k
         hO5VNhf1ekbpyWjT0L2Z8NMiiZbiy+HbaQpwDhZ2IEuocInq9Id2hNYHq84e3eYYYmIX
         UR9ptSSPPAXdjlYVUdAHZQJh278MsD23ZCGAHE3vJcZ80BOFygfgJBIdr8tVxgSor/5B
         JDvSk+O6/SOAzHs1twu1fSX8mrNzhiOsFJnc9q44fC+o8qUPXJonKzhwJbKCaHQ+hHft
         c1mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726493; x=1797331293;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Q7JOrOlv3Ep7so/0gdhWJIFst0lJwlkj8n4pfX9QYA=;
        b=hgMzYQpPSYJDOQAEQYhWbd4loykpq7fCiUywBqT9JEmjGPpnX5kPYQJMWwyK1NhAZ7
         ftT92FfXxFcr9YjGAOAMG+XNyOkYTJrVAUBUEVW/JQ4AX9oHCz6CaVEJa1mVCZWNZ1X1
         CnNJC5BRJuzssSoCN0/5YX6mwqgvGCV9MMdLU85o667t2791pamXS1UEW+uyXk96MvHe
         Sq03GCSm48njpsUqZ3rr2ngCDzLWpilHgeb2KXm9eCY6EnFvO76CutSoEVL2T24eoKnn
         IWp3DytVHpb1L4yocco1ltXBkuExYDAQ9x20QXVHou/Lmi0QLSEoq/Lob2qo5WCqrld2
         PHhA==
X-Forwarded-Encrypted: i=1; AL+hErGtOIi71md7JU36N5VjbLD1cIa1u2j/sKTibCMKePEzHaul2UdnncfEW3URlL4cl4wwYYEvTv9dHJA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/iOeMSw2j2niIPEU5Rmqpb6gx0GpCQGbC9AQ65QumiOlFCGZYt
	LH0YD4jCZrCDKx93DqS5iHD3PFSciflRzO0Y1NqXHQgIVZtBlLtzo6BJ5t7z+7VDNyvWgxs20c+
	wpoZcJuevyTgIBU+3Tsz6C7wWENqQEcY2zH0ZusgDJhKU0Zpuuu6X+DySnoQ+DMn879Q4XVRuFA
	fnHCaLEg5SZOOnTCF2G2o6xo6cgt+fvn15VARdXg==
X-Gm-Gg: AZFdTZcbkBJgVmaiAUTcSLghT/aTTzxCQ/nCHZ9RJVS0G7JQfrUQcmVWE99uv9DWHUu
	o06mb1tMFfSoRyq6ABaIdRtKMVCHmxURCIPfL5cYfs+5UAF9ZczWtB3/nSUbOvNkBg0D/IY5CeI
	pprdq7A50LtVpxks+MDMg+KKj4NShlFJh6wtieOa3qEVCuFvRygo2MdPvjnA==
X-Received: by 2002:a05:6a00:391d:b0:874:705d:f640 with SMTP id d2e1a72fcca58-8de2e0efe06mr10937232b3a.34.1796726493091;
        Tue, 08 Dec 2026 02:41:33 -0800 (PST)
X-Received: by 2002:a05:6a00:391d:b0:874:705d:f640 with SMTP id
 d2e1a72fcca58-8de2e0efe06mr10937195b3a.34.1796726492611; Tue, 08 Dec 2026
 02:41:32 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-6-9d9ef2e48434@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-6-9d9ef2e48434@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 11:41:20 +0100
X-Gm-Features: Aa3M54pQAt_n3YY7P1P0gBdxHXv-L32CJ73Y6aoQ8hsrD-VY7earZpXagLAQBmc
Message-ID: <CAPx+jO9FfkW=2nVh-gAyAQ-PrVZWGg3vhU8eGFGomLoWgMS8pA@mail.gmail.com>
Subject: Re: [PATCH v2 6/9] usb: dwc3: qcom: Add support to keep GDSC On
 during host mode bus suspend
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Prashanth K <prashanth.k@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfXxyiuRQv6mUdX
 At6Dj9zyUqhNMqnZiS1dkbfFVMtZVf5DuES3Bn361mZ+nXl+b73wq14PFEv+mkr0B1qJjsDQPJV
 PuOAPJHTuTyXyQOLANtgTnS1FJ8ROuE=
X-Proofpoint-GUID: yvzGPkfxiEFtP-lOAhkW3kTpqdTKnGqf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfX3jg+wAQoz76g
 HVd1g7pnLERaKaeCsZnEKuubSG/n/FTvflfcLnA6TyaWoPRQA42g+fYysV766CDyepkfCayWnVv
 FKq2Vhl8QEwHCrzFJENVrIbCLiIVLOgBqAQkG9aCF62y2o5y09qWoC03bbwvbK+YTtFrTms+4zx
 i4Hn9TT6f7miGpIrbFxNQArwbkQtBKxRCbCm8BFuy5NxpIOyq0r3Cb3Ryv36O6S+BP6EUisqJpN
 /CZkdFxLAtJAUKDpLed15un0bS2Syw2hsHSr05F1bPWnD5ztZYvyRb4+Qk0tK7iQiwF1NL9edjj
 6pM5PRnzhJ3CkTljlCzxkKv+WjjllZR9OuDegvtlf1aMsWDfF3R/tUAXaRjAqgJFAC3uYZtZoIf
 gtoYxmDo+DNPvC+v3pIR79R1v2Ewvn8BRGXMsX81bvB004QCvt0+H5tdkKBG58iJe8aDIEnDuI3
 UK956JAu7WyN5Y0bjFg==
X-Proofpoint-ORIG-GUID: yvzGPkfxiEFtP-lOAhkW3kTpqdTKnGqf
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17dede cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=rPNMpdDBTCUBxUi8fCkA:9 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080035

On Tue, Dec 8, 2026 at 4:46=E2=80=AFAM Jagadeesh Kona
<jagadeesh.kona@oss.qualcomm.com> wrote:
>
> From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
>
> When we perform suspend in host mode, there is a xHCI crash seen on
> resume. During bus suspend use case if the device is wakeup capable,
> the GDSC needs to be kept ON to retain memory and avoid SMMU faults.
> Set GDSCs hwmode to true to keep the GDSC ON during suspend. And set
> it to false to ensure GDSC is turned OFF during cable disconnect or
> non-wakeup scenarios.
>
> Co-developed-by: Prashanth K <prashanth.k@oss.qualcomm.com>
> Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe


> ---
>  drivers/usb/dwc3/dwc3-qcom.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
> index 850e377aaab6bca8f411f0bbb6f8dda5de8baffc..0b514a6b2869150807ffad28e=
f4c04da42bb4067 100644
> --- a/drivers/usb/dwc3/dwc3-qcom.c
> +++ b/drivers/usb/dwc3/dwc3-qcom.c
> @@ -13,6 +13,7 @@
>  #include <linux/kernel.h>
>  #include <linux/interconnect.h>
>  #include <linux/platform_device.h>
> +#include <linux/pm_domain.h>
>  #include <linux/phy/phy.h>
>  #include <linux/usb/of.h>
>  #include <linux/reset.h>
> @@ -410,6 +411,7 @@ static int dwc3_qcom_suspend(struct dwc3_qcom *qcom, =
pm_message_t msg)
>                 for (i =3D 0; i < qcom->num_ports; i++)
>                         qcom->ports[i].usb2_speed =3D dwc3_qcom_read_usb2=
_speed(qcom, i);
>                 dwc3_qcom_enable_interrupts(qcom);
> +               dev_pm_genpd_set_hwmode(qcom->dev, true);
>         }
>
>         qcom->is_suspended =3D true;
> @@ -426,6 +428,8 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, p=
m_message_t msg)
>         if (!qcom->is_suspended)
>                 return 0;
>
> +       dev_pm_genpd_set_hwmode(qcom->dev, false);
> +
>         if (dwc3_qcom_is_host(qcom) && wakeup)
>                 dwc3_qcom_disable_interrupts(qcom);
>
>
> --
> 2.56.1
>
