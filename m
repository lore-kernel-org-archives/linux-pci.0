Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196702;
	b=ojGVnaK43dBe2xOOWfalSDe8/56XxGSgabZ3XTtgyQF+4htosc2wNQTy+PQKK9uOGHBK
	 YdRggZp0pnkEYaWDvuaGFU+kGIBIUI1Jc8EpkyjvsZ6Sf/1oWq18ebgSnjDUrqgebTYhp
	 xmtMIyFUnz2L0matmt97y6xUFNR5jMgpQOkSgigTJF5xSldsv+02mWI66MCGEp3DBoO2G
	 U1oryoUhFcDIk9PnQSExLiLMMXbAiimyisoteDMdR3/tFPzqiS5m9vWX9wN+EwcSnVGO+
	 QmjdY/lADBKlPvVWH8gGBm96AeDV/nSmx0/vcl8rxqVAjrq7jh7ZvTIjo9r2FYw7cbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196702;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=48ehkpVtrBMI1jvzBL8a7QP6Knj9V/SLOwPaDKxdj4k=;
	b=dPEBl6LRopvozkUzDqNE7cR9AU2b339CsDdMc8KN7QxLSoMltkF0GhXFSE4sKwSpRP6K
	 2PVRXe1r7xFzkS/mx2bOO6h6Hy1Xtn9Qk7vgYb1edGLHrrPS8Ei3jKJ+UyGU6WxyCKRgY
	 B11F6iXnbIa00DucNRK2Jg2UZaGjXezsb6ppIqKgbsrUROak4zFyOSqBc94umKA/jgicg
	 biYhGahvZ/qjuYN4vPkE/cQ4saadLA4PEtesR1qBaWyT/lPfd9nOkAlLF9nejCQXtdcEu
	 H+srjK271YYWcGuOSGBxYz4LnbJrR0vxIjjNhRVyGpBzo4EzleYHyKhBBTO8Umd4Ykw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MfWbIhUf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bCUnNHuu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98401606A322
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 07:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98401606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MfWbIhUf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bCUnNHuu
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pB9i018973
	for <linux-pci@vger.kernel.org>; Wed, 2 Dec 2026 07:31:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	48ehkpVtrBMI1jvzBL8a7QP6Knj9V/SLOwPaDKxdj4k=; b=MfWbIhUfFm31MO4d
	/wiKjRJOHaxElCckqiweg64gLgpVmWiRRz2dX5geUvRrZHGg9NAXe1editLl6wen
	ts73iVRQMgw3nWAabz7opuAOqmKUO5fYRNaD+rUVkg7+CPydSEIBaW13T9uUtv4x
	aIlOMmg69jv0P86Fv1l6OXn1BK90EF4AU0re0n9sqwZyCFXVaLWfHZonIWRo01uK
	VnnAm2QXYcI5IfVxPwF+65TI7DoQRTWw3i6Am3d3+4GTj6tDcQyjEmSCZnbHWhyO
	KQgF00dvq+uMT5XXl9ztwEBmLOT0rDVeL+XhUFFjJ6Ykuq9MzkqfsKsYFDF6OePn
	tBujKA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0a9wd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Wed, 02 Dec 2026 07:31:40 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso4736114a91.0
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 23:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796196699; x=1796801499; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=48ehkpVtrBMI1jvzBL8a7QP6Knj9V/SLOwPaDKxdj4k=;
        b=bCUnNHuuw4cgWBQOG3hqErgtDU0U0zWhqOEfvaXGJn9ic3BFd44fHJfCXn4bLv6wX8
         y+F333bkWlkX3i6mndD0LU8xN/psrxKkV6IF7EhaN1HaKsAioKmAUWJYBLzjk35WUi2u
         kWflyDz1g9aHpMAzciiCS2ndjwnGW+MZdNSxOCpmsSqUDQcDW6Tb5TzNYLSCGbSxx2vR
         Ng+WqVdEZb5gah+A+dveXmkcxhTFL9MT1vRcUm/pNyc1pqrFyUwjzuoWlB9kwuWjGlMy
         CeVnfASh4miIdSMBmtRfseNukhXpmLqXZsCl0fFDVabqrAY7YE7YpGCOcyQnfn2A76HZ
         4WtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196699; x=1796801499;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=48ehkpVtrBMI1jvzBL8a7QP6Knj9V/SLOwPaDKxdj4k=;
        b=czAw/alBhyDM/JnM1sVM26jJ9NGfxuJQ2phzZvtmfn+8t1EN/FAs/OMZ7/pwq0RxxQ
         r1lgen9ikGoY9DY+m7an9GyOP31Pd7vUIjrNT5almj16cozMqsFDgkBeSvcid/QV5Owy
         B0LGbnNbGjn5T2Fu91rJpy1JbDymfPd9cpH8rLV0R1T6zslC/gbReSDmkTYCfU2OfAMH
         npOIv0QcE2By05Lj3raAvUEeeaG4CV5zR4WS4+zVKdOVOfxTOAmbKEtOC6UjrCJeti6p
         CmCMU0Nr3wX8olCIBvId2CdvAvTcZpkXoTFjAQnrbWFQIzjAmSJa8FVvwp1sXh3DG4FO
         hmvw==
X-Forwarded-Encrypted: i=1; AL+hErGFgc2T4OkaHXphf5FMC1LMC6+p6R2l/jfSkHXaIE2wopkNRT1R3M1j5bnVWQk7LIyD88gjLpTiw+M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bb4ifKPZb6+5d6ZSaSwg6ivWn+E6Wj+O/sZG2pncY0kZdrAQ9
	Kwzh2YcBcu/3dCHQqlws/7mGoODUwlziHugkitX1ZQEaEkNorhFtcEmG1ABV7q3bTHvNplp/DaD
	AXjxG+9W8GPZnKatRz7zDr5ilTUe6OkMulhjnFF09NPEGnzP+KVajwSMhvrXzkzY=
X-Gm-Gg: AZFdTZeL0znpzrDTfHu+q0fQV5X0cD3qIeVE5yob1a5OI7yxfrw9mafLoLmSWheu1yq
	nGPZo1ueQtfh54qu21BsO4k216y1SshDxhbm9qXr9Ku4kMjWIaDz2gz1WhKNxaVbK/g3Z8WAZfK
	4/YTz1RoWYBtHKw+UvPmYbWVDrekwuNFnjtqbcpf4M6BN8GQ+W8xpjXkYFIr1H9yDXS9GifY+Nu
	qIh5LfC4Nt6vDW+JUUZ73HN8DrNqVAKRVF47pElqsG2OhM9yutVF+z/npE8iwxZNa4O+nia9Zbr
	EJEXmNgHcTiAwZEFY45X5iUJl1utYAaZqa58U0qfwOOrUANQ3h2hq1Lp/ojLFw3qTExmUA75rE9
	cCsxZd7QznoO6ze2z5mu9mYupkLCwzAE+2nvzGAl6Ju7mAXMKaMPc17QQ3QOHLZJAZST+irqhPQ
	4=
X-Received: by 2002:a17:90b:3d92:b0:3b3:b621:4026 with SMTP id 98e67ed59e1d1-3b41c55a4aemr39948061a91.0.1796196699541;
        Tue, 01 Dec 2026 23:31:39 -0800 (PST)
X-Received: by 2002:a17:90b:3d92:b0:3b3:b621:4026 with SMTP id 98e67ed59e1d1-3b41c55a4aemr39948037a91.0.1796196699085;
        Tue, 01 Dec 2026 23:31:39 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d639fdsm64401898a91.10.2026.12.01.23.31.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 23:31:38 -0800 (PST)
Message-ID: <2b4e34ea-96f3-432e-8296-21410d5cbee2@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:01:29 +0530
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
Subject: Re: [PATCH 3/8] clk: qcom: gcc-qcs615: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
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
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org
References: <20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com>
 <20261127-usb-pcie-gdsc-suspend-v1-3-485a08ffdc6f@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261127-usb-pcie-gdsc-suspend-v1-3-485a08ffdc6f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX9XNHmkmIhBw0
 0npEQTQfyvA9LMssV77MpzbO7uGjs8gP8/Mo9t6dd7T5GiCGM3TvyQU/ci9A5t2qdg/nxRot6Im
 7XviSStsx8nvAqhX/a5xBB7jKHXx0QZdaQ/CgYC2kXFDOvhFcS0R66AYKTTCMgdMnjDJh9viquV
 1sxpRJQb6ZN539x2lNE/8Udw9c0yO4MtJP7qQbmo4ZRo/hdUz3lSp8zAWMRDpqCgvzOw+9otSsb
 Zs/mHeTAIXb56GhIooPMS2/H5Ufh544FRWwOfyeViIeyBBGeONBuS0/czIRM5pSy+K9dDRfwYlH
 3nExfQhHB3SRdSYMLiuVcE7579ZSBAfOeZhIHn4I2svvtTdoLLGU/qADWHhAeWoT64CXgvBrLEv
 Civ42/pJe8L7oID8l2fgihSjI6HBX2kCGjcDY7CnRvf96c3MIMl3L3MngHr+Y27vmTVo9bK9Xyb
 Y5aoZB+KG1um8wCc6bA==
X-Proofpoint-GUID: Tx9PoSRM9IRIV44SR9J4-6FfoUvmGWoc
X-Proofpoint-ORIG-GUID: Tx9PoSRM9IRIV44SR9J4-6FfoUvmGWoc
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0fc95c cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX0190rH1mMnFG
 x06Fe7fW9k62KL2oNT1SGAufK8mvGM+vuXAalbkCBGTGrvPN8RSSbgg09cgP77sWWiqFDVUA9/y
 0Xi7GWHuGagqb+Vork/m4gJqklNI9KI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1011 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020029



On 11/27/2026 12:27 AM, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases.
> 
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/gcc-qcs615.c | 3 +++
>  1 file changed, 3 insertions(+)

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>

-- 
Thanks,
Taniya Das

