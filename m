Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798229269;
	b=XVZv0TERNEvp+rr6AxHid+RMyPt9e2675hfjHQmtdmmv89BmbhlEb/GNvTHUscLrmTVP
	 s/ViBPHGTrWmxFMbqqr+cuulyTx1Ktmy9NkR8JW5d2jmx34PGrIcXByJxevjvrK2/L/F0
	 xRfeKhn2zMzajTdYcjYdkNOxPn4V6Z96oicyTfcRBNNmRlRJqeWYHH3JqrV71zhFD0fjk
	 l6+BQ0tj7o+sAOAeLJjAdxdaFST/lzzPboRmQbu+I6Mwcn6NNYy8+gsfT3lBcJwHh/IhF
	 WCKESQbF2zpSgTERNBZXPEqG9hqZbfzipdQ97dWPzJG7wyLidxwnAkh35GXmTbT6enw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798229269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=D25DQ5v4sWMC/ZbjQrrsW84tS+XoEeJ+J6hzAk5h1/k=;
	b=yPqqKyUtVXdUtGinclKPG+f8N8JNR6ho1YvZ7oWHtWBurMC4WM2Q/yrFuWYjM4h3PtJg
	 PdvGbzfeWPJFyAICtdI0oXPoDNrPSciBXZZYWle2+PV4YpEd9gYQfTxFR3q6y5aF2TVmq
	 2fUGpD07cZcv/0YS8gC8GpOYGlQ4iAi0GhLWMlAp3ejK0xwGUHZokILmNFORy6VCbg8eo
	 laEMH/8cksG2GgCfV3WcuY6H11QaLkbu+xxFVXGLEH0P/d0UEEcDYQsERYxKgIABl1mm4
	 nkF3ZlPk1ibXIjhBteVKkBGliCU3oXDg8UxVq4xc3IqEvKmhwXL6UuxArXUuttzTZoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KBq1p88q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=glDLZOWh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A98B606A321
	for <linux-pci@vger.kernel.org>; Fri, 25 Dec 2026 20:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A98B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KBq1p88q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=glDLZOWh
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPK1Na4425437
	for <linux-pci@vger.kernel.org>; Fri, 25 Dec 2026 20:07:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D25DQ5v4sWMC/ZbjQrrsW84tS+XoEeJ+J6hzAk5h1/k=; b=KBq1p88qy5Ai2kfw
	2XTN6/OmwmyD+BIeC2NL8r5QvpLAlFwp1/a2GSM9HuQf68xzwYLPL+zfLah5Vd/R
	uDb2dPffGkp+M4YOpm8S4naSeSDThK1M/b0V15XpLBWejQeGix6xwnfbK+dAfaVJ
	Vn3aKcwHZjFRekNLjhOd+QYyFyT/rImUuph6MbYYwG4Z4dqjwaCvdCXT1T8VWZi5
	1FhOmQYtXTTXvb9X60fk7Z5cCjMzdgDEVgebaVcbhg6Mt2Q6ZZszAw89XWu44gY9
	H73wXa0gTblZPszaDEM+/4s++jBJdpuf8PDVA6sLCFcD7z3PT3ubJPgaLrvEY+qd
	V0FXyg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsbuga7pp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Fri, 25 Dec 2026 20:07:48 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2c860dbd2so2559051b3a.1
        for <linux-pci@vger.kernel.org>; Fri, 25 Dec 2026 12:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798229267; x=1798834067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D25DQ5v4sWMC/ZbjQrrsW84tS+XoEeJ+J6hzAk5h1/k=;
        b=glDLZOWhTtKfbc/m0OZ0Z/+RFafDNYcHhPvCvHImGN9cfBN4lD4rsKiEINhkccMNLj
         F+nfOuz84eibsjExOunrViDCGCK6tCmU4y3Nt0z/gpYbA2KiplXoi7xApCyKfvrZ4uUt
         61ohEVuLiQzfhkGpwMkrb7CvWX/JFDVOyyoJcWpewcbVAR9kDKCn9Ew/ANsr8GnymRcg
         gLmJAYpM2lGU9g8G9989767D/pHr1L6aZauW5jRHWw8EVqlgluybcEmCe0RQyVkhyzOh
         bP3PMmUa+LqTCCNYk8795FQ4+PEZwIC1rqApRt4iBGApYiIOD613VMGRjCwJaASi/yp1
         Z9WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798229267; x=1798834067;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D25DQ5v4sWMC/ZbjQrrsW84tS+XoEeJ+J6hzAk5h1/k=;
        b=S7Ez9WudSi12qJ93InpEw8j+ZCym2V0FfOngwWU3FXPpnGSKUqfRD1W+/mznv3Aj6p
         ScyaGEYfoaMV0axRqpDD8Jz1KyteVeszHlr50Zc/JqiCgV6ciPh8KNFP0BIcxqySDNbe
         PtZqsN00D90DvFEdfUugL4KRhsQJ8WsgDf0YThzyYieOMcuwxTlUZ9ifSJRBQsRD148O
         0PKH2FbUXtfdbbqrciB5UKRSTtnxtBM9SrM+vmw48MrruLpN3VyEkKMRN37kTz8FKm/F
         iQHuRO/IzBmTpAGj8c0I56Vt4/j/9ISCyOzD9yxollOJC6uKa4pPV/KSuzvvtxQa8Htg
         v3fQ==
X-Forwarded-Encrypted: i=1; AL+hErHqm6zh0/eiJPb4LmBdIyCh/OOdeuDZN42lla7YljpeLJMd37YFB6E+wLQvOHZumdvhMVXTgHyzK9A=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/oJ5/EbN5JoqJlOS/gk4iFvmO84MYaVRLEwveJ7Vm5dwKZfqo
	GZ89RSIAJ0ar7+YYl02fJ9atW8J9edmrD2PtEX4GBnzOs/+AyMHXQ0fDtuZIPVYgBRRPirEkLHJ
	dUz8BPQMIhKiJNNVPpY1BAIILuc9cMMCkBG89twsIkLDaN/2cLQg7scv1vvRmhw8=
X-Gm-Gg: AZFdTZem9VfHzXAWHr5n1l/dIP+Xc4wbu2Hid3mEo3nW9+BcvdjuIZA/eTWqhZ5Iy+l
	f02NscOQf+ZJQyfUPCs0hDuDYFnNa98mEZBfYvSKLldQ+RC7UUVv18IJymGwkUIVdHWP60fBJwn
	tiCNYhJEmA7kKaumNVOaMvU/GqZjYH8vPKHDxrXFxg+JDkfLnseF/wr/rwODOhnqKXpJz6m5vXD
	xmKCG/8QKfK81OjfeB0qQ2AAovgI7+j+u9676ev3VWiW1VFJ0iR4FKUBWcyyBnXV4R5T4Fek352
	hcmixZAqOPWDIPn7bz1mWdjSSkKod4t0Z0h5/O8vxE3AcEHzvOtdzHqUGSEBzYVQ85qsGC6S78k
	OflrmJ/yjFO6FCYNomZbkpGqcWNlxdws0wEiIXgka873hXBdiycId0dJsXwpZmpsN8cBh4vqpni
	NdBvvt+9G+ME+U8I8/TCbRfPQkNAqyW2OS4Asd/3/r6afL9z78nvU=
X-Received: by 2002:a17:90b:1b02:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3bbbb443274mr7460876a91.10.1798229267000;
        Fri, 25 Dec 2026 12:07:47 -0800 (PST)
X-Received: by 2002:a17:90b:1b02:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3bbbb443274mr7460866a91.10.1798229266549;
        Fri, 25 Dec 2026 12:07:46 -0800 (PST)
Received: from ?IPV6:2401:4900:88f6:17a8:9108:4bbd:966:445a? ([2401:4900:88f6:17a8:9108:4bbd:966:445a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm17206508a91.1.2026.12.25.12.07.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 12:07:46 -0800 (PST)
Message-ID: <69ada3d3-ef3d-4633-a417-30bbd7314a73@oss.qualcomm.com>
Date: Sat, 26 Dec 2026 01:37:38 +0530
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
Subject: Re: [PATCH v2 2/9] clk: qcom: gcc-glymur: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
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
        linux-pci@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-2-9d9ef2e48434@oss.qualcomm.com>
 <29a3f090-14e5-4018-bb3e-2256d3e8fb5c@oss.qualcomm.com>
Content-Language: en-US
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
In-Reply-To: <29a3f090-14e5-4018-bb3e-2256d3e8fb5c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: JgOeKGHbOGPPoTgAig5yv4W0zZc3gsAT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA4MCBTYWx0ZWRfXyCFhh2PjdpGe
 B1w7hOuPPeCUe76rps/7E2+RS1NBnRo5tVoM0aoZzPLBZSC0Et5Cbj0HIIiQrz9Jh6ATRG3vKpJ
 Z+wwVcgIunDYltUsJWJofj1TnLhjX4lu3XbENHPaJQSDWGr+YKET6PDIm+Q6cWuPRlHNno4oj1M
 G8Z1lNkHxnhTudnSjp8mkfUVbzvQqknEz1l3goxYyzQvy/gXchvdX/LkoWDCxfac/8a6DG2sLb/
 +742Bj2V8oPcPbDGHvvbtt1c35HzRh7DIIkh4IeaFTzjY2lCHZyxRo2aFk4yheAwNAw4iH2JUc8
 iQb8Z/mqme7ZU8BnJXfeTEbrJzA/2Zk6PToC7OGMQegDn9cG3wdGd1JimdKflr/fsTYpCBC5Awy
 bPQh8pTfQPO/ToPb131/Rvb5q6FJK/IaH+qs5RX3yHDymBO/Pgtbg1rYHIT0Q7VlHO2E/XLGtQN
 SoG1Hv8HW5tTuMz4qMQ==
X-Authority-Analysis: v=2.4 cv=Yq+a1IYX c=1 sm=1 tr=0 ts=6b2ecd14 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=CuXeBNVtSJWaSE-dq1kA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA4MCBTYWx0ZWRfX/y8LGGXM2ut+
 Pj4JKKzlHwQH9LNfjR+t/EAshEKnBaISnImbWnjVqiw0wnePQGq98FABBM7QF6nTf7zfe/43zwv
 3fF7jiKKEfPDgGQZ8nrTxASNmXp0c6I=
X-Proofpoint-ORIG-GUID: JgOeKGHbOGPPoTgAig5yv4W0zZc3gsAT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 clxscore=1015 priorityscore=1501 impostorscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250080



On 12/11/2026 6:28 PM, Konrad Dybcio wrote:
> On 12/8/26 4:45 AM, Jagadeesh Kona wrote:
>> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
>> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
>> the requirement in USB host mode and PCIe non-D3 cold usecases. Also drop
>> the PWRSTS_RET_ON flag for USB GDSC's.
>>
>> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
>> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
>> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
>> ---
> 
> Please fix this for all affected SoCs, perhaps at once
> 
> I believe this concerns the GDSCs that are in front of any
> autonomous-mode-capable QMP PHYs (which is not necessarily
> separate from the associated controller GDSC on all,
> particularly older platforms) - so perhaps MSM8994 and
> anything newer (or 20nm and lower), it seems
> 
> It also seems like the UFS PHY has a similar low-power mode
> ("hibernate", perhaps the same hibern8 that the UFS driver
> refers to?), although 14nm docs claim that anything that's
> not msm8996 should be able to retain state just fine as they
> hang off of MX..
> 
> I think the story rhymes for all PCIe PHYs that can do L1ss
> 
> I'm not sure about the tunneled ports and I think USB4 GDSCs
> aren't covered by this usecase


Thanks Konrad for your review.

I agree that we should cover the other affected SoCs as well. I will
evaluate the GDSCs requiring this support across other SoCs and address
them in a separate follow-up series once the current changes are merged.

Thanks,
Jagadeesh
