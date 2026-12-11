Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994184;
	b=eSviazYP0Z9ka8n3v7rmgS5jDpkEj8wLinGIn+G3dADrxxG/mGayXZCpVBVV/LPN2VFF
	 jCQ5pB0sq8sTXTf8wVDeYpj743H9jF6x3fV4xALS+g+iW4pqiZ8I5hfmI7OR1eU7O+dIr
	 y/4NA8eUESghr6XmVh3m4Sjg7e75hdbNMSEkShERX/KTy0AA42FEMKMIjclng7F2tfqHA
	 Wk0c8UFxIoiCCALInQf71v0Vc4k2h+j19hpnlqNCrdw1S6LlDn+/rtKtWDfzSBaJlR7sL
	 3+KczxLdOLBDvUGRZ1Mqr2gkV90jKGsvejsCo/R/1lQjRODi0WCM6SVdTlUeymR2XLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994184;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=f9UHKaQ7ZRG5Nm+ONIxfFGTQyBr7rVEujnLcYd3hXlI=;
	b=qlEqeQ/DIUFrSi5py3TviZJEpiJtm3AD3HzZYcE22HsqzzDzmJ+J4xG51adB+/ulyZZG
	 /axxHYJLbrOo6Sk6YAkDwwGSWOyPELQ4SiFpFG6yZPrMPvMojqp3xPtk1nLVtRXPDEI6S
	 BhH2MvUW6YNKUC7SKfLItEzugr2qDwtnupWNSLyml1saYgusgWiGxWbA2cNxIyDUhti50
	 4+bROVhQNk1od669jakJwVaI8D3rx1C43gHogGeXLw8t/RyeWxbJRMFgD+YwpXVC2lg4K
	 aAg/PQFT6W8A+ZRK+Rk7B0GKtjC3M88Gr3A5SGz8m+reLCRoX37vedEBCLCbtrpEkbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SmVhY2nI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CFY8ES8i;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC5C606A329
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 13:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDC5C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SmVhY2nI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CFY8ES8i
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pRQ43405955
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 13:03:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	f9UHKaQ7ZRG5Nm+ONIxfFGTQyBr7rVEujnLcYd3hXlI=; b=SmVhY2nIvnwcyhCj
	V694WoqkC7wXKW9hqJuIItZYtGl2Kx9GovYiixibrOP8Mb3P6w7jFKAwVdgIBisO
	DCzvnLA/iuCK4MB1V0+Zbf9I81D/s4XuLPOIMEVo7bUrP2jPuCOz2Qt41IevChur
	YeOQPF5lBX3FlE4DsSin7YZdYeC9ALSRuzSfHmiixp3VHuiFFoKvFb7VN8jC1MWQ
	HmNCny4htLSTO/wcnhXYVX+3LdRyus1lWfqdxVu4S7mi2L4a3mivLHYtkOyIgEQ1
	U3Yti2+7YMQk3dAPROGGWEqIiaMDM/6ieEDs5UDGACb78O4feBlSbMoA3BYWxQVu
	AKo6ag==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbak68-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 13:03:01 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f04d6b4736so42111e0c.2
        for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 05:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994181; x=1797598981; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f9UHKaQ7ZRG5Nm+ONIxfFGTQyBr7rVEujnLcYd3hXlI=;
        b=CFY8ES8imQhgcMa88uWHOG6TcQyzZxVasl6sbz5mCZu0d2RL/CN948Ro+iXG+MQhAA
         F9q3aOS4R9JRI5Q15RwmrS7sFmHQ4LYqLZPBiw+C60FOmuT8Z5fMdRJIlNNZu4bPzlcV
         lew0izqx3q9Kcn7I7RHhP9kOjCKueA50L0oKP8MvfKADjwcAAuflHqGj2rOfAka9bKDw
         JxTFSaa7FIjDEnY1I7Jfr+lD2TIB63H96f1zZqzHPhxF4jv7/9nDOsBJqZAcOD2/mSee
         LC9gdjxgfggb+98OYKkJlE6DZuDsOKRsA4gsEWWZGJ0JZqJMi27yTJIoiiyMIycOuyha
         AbGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994181; x=1797598981;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f9UHKaQ7ZRG5Nm+ONIxfFGTQyBr7rVEujnLcYd3hXlI=;
        b=Sl76K2LpCPZA1oZiBJQoY2UO1SvmirBW3aBXcReKz+iumzCMKToPVMqRmizKuOtVxe
         FqjD3BJElptrBRR8kqlgUENBJXpfhJDZW3QFNBOe9v3M4BEFilJtfoH3nc8FYyc5Dd+J
         CEpAI0ZuMcHS4EO66uXNy5BfpxI7vGAxpdr3sVwc1JAKp17D27A7HkZgSs+LzBiIHtBZ
         0Phmo/juFds5Hw/8VWesXcJUxn7dWxg9+Zm+T3NLO5IxRefzgwOFG5FcVKYDRe77Pc1b
         sCgx4vfiYEgad+1d26urczA90Hxi+bV7cAXvMdimNyiiE3mMDoJ1A79IHnzpd5CS+o7Y
         CGSQ==
X-Forwarded-Encrypted: i=1; AL+hErFMNJFAPrOKf3FyNu90Dr5yb8jjV7UvM7+h3U8ByD9j3Qq/jDhNi/ezsoPbVi8gzK+39a/1R5e3/VY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFk75DuAPJXo+E5HZLGUhRX4mebwMef1Ju0qubcv+MAMSFOt8Wt
	MKIooWcaW5t/RWk216zq25zDM4lawSZq2Upe5OD7gY7WtwjBf2OozxEE3ODbpI3F37veQnoQF99
	GgTeuEzXp/+EIIYJFK7lvRFMPDPoncKm2ZANBF27XUxblURrz6SZAU4L5xp8ifGM=
X-Gm-Gg: AZFdTZfo16lwwQ8bnfjbXZ7Lhq2E7LiQamHKcC+Q4rx77zuJchYwr6DFxTwnbUL/MT/
	2CiSpKY4ejH7l0IqLnSpjXlRVyEnfy1oJxhxeSx5CP9UVTOcRN3INui0Cbn07f+6/F5dNWvLxbV
	WpRHvPcP0nIYQHZPVfeU98GzhAZC7oZ2KpoP38aDsDnu9e2g1s/l/FkmkBdJgwhUnRMVQjC4/IG
	RmWaJRDKhxlftGBh2ZwjFv3uK2F6CV/IG+B3uuJFFG+/MK/ccDcv9V//5ZfVrrfJ/NJNqJ/emnl
	bFKlACx2l0I8saYORWZznlv4t9dep8KHWlwexVT3hLQnr31KDZ7Kvn741rzuaU0Houeuo8O0OMD
	hKA5TKwMLQ5JypEc/g4Tqr7zTbeizm/HAVU8jXo6QG8PDX08I7i81ETpz4llQNkGdmBOW5gs=
X-Received: by 2002:a05:6122:e006:20b0:5f0:47a5:5b02 with SMTP id 71dfb90a1353d-5f067685a78mr1760087e0c.4.1796994180572;
        Fri, 11 Dec 2026 05:03:00 -0800 (PST)
X-Received: by 2002:a05:6122:e006:20b0:5f0:47a5:5b02 with SMTP id 71dfb90a1353d-5f067685a78mr1759976e0c.4.1796994179903;
        Fri, 11 Dec 2026 05:02:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0985528sm78063666b.44.2026.12.11.05.02.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:02:59 -0800 (PST)
Message-ID: <c595f067-b3e1-4924-8661-6ce654019df0@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:02:54 +0100
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 6/9] usb: dwc3: qcom: Add support to keep GDSC On
 during host mode bus suspend
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Prashanth K <prashanth.k@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-6-9d9ef2e48434@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-6-9d9ef2e48434@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: -j2lbmTzz5oJ0KpDcaMSNvxtzFYqMabc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX2RDixABX4PCU
 MVmTInNV1p+kvX/8A/nm/6hZvUm5+BAlXjwgzcdfgBAYDMD+FfSqUEl3Gi/kPo0wpAby1eR8Bq+
 HQVHzTVszZL+2zNNfDZkP3PiIPvuqUzGYjOOf+M98KdU1hoT5UsNFuGMajyDVuZ++qQqpGAUATp
 ilDgC8CiV/LTqwkeaJ/Wj+DJxIRCLv/SpCXM1/iJCV3K01tLUW3n4uPDZA9TTm3LPChlfgUW/yW
 tlMeitKskycH+yL/vyL7YeQfkBTzWczaP411bw88TMZP1uNDjNl1rhwyT4VSRA63axSp9mpSlzc
 qmo7zVUHcpV93tvv7wo594cWY17BZvfpPyKEasHWbvoqNPtVXvkzmvbqqtWf/SgzTUKjdLxQliw
 iuo31K7Ec0dKvc9ci5FPwjJshFacUzdmS5A8ZhIYWnqB81zyDPVfRxXEHRrxe1jhmsfgFoT/klx
 BoPZXxN/NlQHeionVYg==
X-Proofpoint-GUID: -j2lbmTzz5oJ0KpDcaMSNvxtzFYqMabc
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1bf486 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=j4lAi5ANk8ZcDuiCTJUA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX/tu5SZ/+bPQ1
 fDk6yuwZxSoy3tvzNi0OTMheTn3mJdqrskGPxZjHRwYN13qiMsVmuu1RX6Z4rddcXdtv8cwg0yw
 IRAM0pbmHGItnZqzSA+dKKRjYBi1m0s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 12/8/26 4:45 AM, Jagadeesh Kona wrote:
> From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> 
> When we perform suspend in host mode, there is a xHCI crash seen on
> resume. During bus suspend use case if the device is wakeup capable,

This goes in the right direction, but we're missing the 'smoking gun'
as Claude would put it.. i.e. what is the difference in the wakeup
case vs the !wakeup case that makes this a problem

Konrad

> the GDSC needs to be kept ON to retain memory and avoid SMMU faults.
> Set GDSCs hwmode to true to keep the GDSC ON during suspend. And set
> it to false to ensure GDSC is turned OFF during cable disconnect or
> non-wakeup scenarios.
> 
> Co-developed-by: Prashanth K <prashanth.k@oss.qualcomm.com>
> Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/usb/dwc3/dwc3-qcom.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
> index 850e377aaab6bca8f411f0bbb6f8dda5de8baffc..0b514a6b2869150807ffad28ef4c04da42bb4067 100644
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
> @@ -410,6 +411,7 @@ static int dwc3_qcom_suspend(struct dwc3_qcom *qcom, pm_message_t msg)
>  		for (i = 0; i < qcom->num_ports; i++)
>  			qcom->ports[i].usb2_speed = dwc3_qcom_read_usb2_speed(qcom, i);
>  		dwc3_qcom_enable_interrupts(qcom);
> +		dev_pm_genpd_set_hwmode(qcom->dev, true);
>  	}
>  
>  	qcom->is_suspended = true;
> @@ -426,6 +428,8 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
>  	if (!qcom->is_suspended)
>  		return 0;
>  
> +	dev_pm_genpd_set_hwmode(qcom->dev, false);
> +
>  	if (dwc3_qcom_is_host(qcom) && wakeup)
>  		dwc3_qcom_disable_interrupts(qcom);
>  
> 
