Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196791;
	b=3H5Ipy6bLssqXCp6YuzVecb65cSyFX6Q/AilQACbbCeJr4sxea+BAQaOPS3MJFb5Nj6K
	 vWHFlu35BUrlzwc0YUJhWCi1Jf2Q/2UGcU6P9XbB77GYEx3RtQSYLxPoUHi8q7RGP5Yj1
	 jnly5JulATxa87MsqtJi0dNt76yP95S9V4Us6AZpbMczn6FnfglJx9dtYd/vLG/o2Nfwj
	 niSRRBJGpHuYBzxUaHQ/md+zsfCmM+ZwJxwVkiiNGyI5hylrwNW/WqcMeTJH6ImUWT2ZX
	 U9jbq0npbGhVlUrYyT7KKPU4nR/3OCCL+JDEVrq2ECJcgyNaetLJ7uIXT/US9saVDdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196791;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1N7og2GqKUhhSLYad5ARdQr94rAhDM1BnmnCiwBxHoU=;
	b=szxGlJuYbGsmc7JTvRgzpgdDS/Or63lSHmKdDeumv7BrubLQUnP3K4rJTTOBEa2QcKCc
	 O68ll8eSlSv/EJi2ZhZsCR4fM5y5Hy2EPNHZoyivPYPfYRsXOU1qndybGW6WJyhZLliOa
	 +qSE4lmickPsEbv8qgnwutzbw8XzhPvOtyTRU9xVjWY2fZgR0+slv3sUVW28MfVLNihc1
	 M95wpUPtiKJta8qL2TTRCmo3YKVPJIjU6jMNaluXqD47vuXZPRFJXhxYNyJ+gWu/NW7eO
	 KCKeyky67C+CCF5mqIM/OlXbEPM3rIYzyFVW9CubsUmabh5wn+KyogedzFOUV79OtDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y1z7F1Uo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JhsCxv1+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88629606A31A
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 07:33:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88629606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y1z7F1Uo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JhsCxv1+
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p4873576196
	for <linux-pci@vger.kernel.org>; Wed, 2 Dec 2026 07:33:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1N7og2GqKUhhSLYad5ARdQr94rAhDM1BnmnCiwBxHoU=; b=Y1z7F1UotElgwUVN
	CyvUyh2V7woK/4OXLokz5p/utYXY9FoqhZEe5cfBaNRb1HnFkwAGyT1OqZ24GKsp
	EqvU5XNRzExLA+qaH89AL5UROjv/VSDtn+I/nBOpM0GyiZota2TdVs2zm+sVDKE3
	g9yw1zpRZ+X84SOaFvVNKEqLHqJtZw/bXvtAme0sheMTzmB+ugdMkTKANyqRDUh5
	soiDSCqGlkP0xr5Cv95XOqm7RED2VTac45yhDGuTdkewHi9JEqL23S8ipoD8kCnh
	zx0L3IZyvgDsmH80ZTLFAx6jy+Bfm21jkV4jph/LbsIyu1UvSveUZf8QptW2ujwt
	gUEc1Q==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj2q6f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Wed, 02 Dec 2026 07:33:09 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f053f9631cso165260715ad.1
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 23:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796196789; x=1796801589; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1N7og2GqKUhhSLYad5ARdQr94rAhDM1BnmnCiwBxHoU=;
        b=JhsCxv1+6+9A8PSXRzx4NfvK6FiHA2XdRYZmw+8HdiTcIoCE/B+eccnZgM8lA6v1JH
         eq1CF4YW5TrwLpTAe9YUjNzQWCgh5DoN1EmvY8+ePYw7189mGjq4IhLKw+H0VIAnG97Z
         geEX5UIt6dUsNIh7Rx0lNzVsXomKZoGjx2TbBlJF7hsQ6V08hTAvzK6VJxIFnjolA4LT
         BU+1WC9HzCDGCxo5k0ij2sEyabXtgi45tsiwZISjMD2MtdFi6Nb9zXEoqFa+P6xodxsC
         uFKSQeqOAEt+l2FhfjogHNY8WRL2PpszODAJqWYv3Pq4ed/z5QHKMWjjrlH2tVOOvlOt
         Xwzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196789; x=1796801589;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1N7og2GqKUhhSLYad5ARdQr94rAhDM1BnmnCiwBxHoU=;
        b=hmeXtOlVyFkY3jN+ZzhHBqqnqGTu0CdmFtvtM0JT1JckQ/GA/BDbxeB3ghuddrK4rt
         Y5cQwR3xLp0yEzlyeLJfCozt7Bsy3qOZi2AU/5p4kbm9B5/YqrYa96uNInzHClODCmfV
         ZCGk6RyOpSfb1PGLVngEjcU04Q2N+ubNObl77eWID7py2Q5QKdbtGEX7SBdRlDW/ImMN
         DwQNIwDsdeEASmEM5mRPzIlhrsrW8GmlvNIvIuM5VRGdZ2UHjNsGivtu8aSL2AM5qC90
         VfxL2MI0CpdkFcawnXKWhhoZQC09Dt9nTsIhrqw+94p2Dzq/3IF4cK/SMm3glh+F9W8C
         S68A==
X-Forwarded-Encrypted: i=1; AL+hErHLtTgaoL7ZNGOg8qwegmv7oVxa2B3G5Dc99CI3cIAwW7SIx+VkrDzh3knBSJoMVQeIPHgM7mG3fMA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wJ6HNlZpXAJ4CNo5ipYhaVuG+qt2FQJf70KSklxNVDle7NFZZ
	Qik2M2RmNi9eFo95c/K8IVXbAUSLljkySKZX6gM4Zc9QyhfJOAGwbDc4oL7KEw9Kr02UHUMiZYY
	duX03+xsFa3uY/GAXYk2q2l8oXfS7exL8tEENRRTi9JW0PuwFPviXZFs7gFMcUv4l4YqIOA4=
X-Gm-Gg: AZFdTZf/spLpna8fdPWPaVMrTDKxwTUZA5xcicve15xBwhdJdlVwFxgCLsHp5pTlhlo
	wKbCsCRMCH58t8yLUfTSBhEk/fovh2OGpdm2bRs69vkAqYqkuEe4Mb/AijrAWtlwFV7x85ZN6pj
	AVyCrD4fZ0usdxWnkZqgoC82XJp9Oz0xwBREuhtP5m3RwK/riGg008cMmGAyN4XoMP9/9ohuFwG
	A4EAnDWgCd/FxqaImn6+neEvCFjptcsBiFa7WXm6YiCidpEXbLFj0qS6g5dsPRkCQvT9NThA/8D
	PvEJZHv/TnTYvfLV4w1rg7CrsfHw/E7NGzZ5SisOeEdFm80wT7dLKcpuI8TP2kW59wi0f3pwPTd
	rb2qwm42vQn0Zw0MzwWrtCmYyjJLH2pzj03J3KbKoX5Cgnvc3NP3Rf8m6WxnwceRZ+QwnDJfhwR
	A=
X-Received: by 2002:a17:902:f54c:b0:2f0:25ea:8fbe with SMTP id d9443c01a7336-2f03efb104cmr433009345ad.7.1796196789381;
        Tue, 01 Dec 2026 23:33:09 -0800 (PST)
X-Received: by 2002:a17:902:f54c:b0:2f0:25ea:8fbe with SMTP id d9443c01a7336-2f03efb104cmr433008965ad.7.1796196788720;
        Tue, 01 Dec 2026 23:33:08 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c42b1sm195064165ad.17.2026.12.01.23.33.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 23:33:08 -0800 (PST)
Message-ID: <2ee344d6-dd3a-4dbf-b0ed-3120e2b54a33@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:02:58 +0530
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
Subject: Re: [PATCH 4/8] clk: qcom: gcc-shikra: Register set_hwmode_dev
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
 <20261127-usb-pcie-gdsc-suspend-v1-4-485a08ffdc6f@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261127-usb-pcie-gdsc-suspend-v1-4-485a08ffdc6f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0fc9b6 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: M1OmeevCopKXZNekcXYrfHkcgThkrcT8
X-Proofpoint-ORIG-GUID: M1OmeevCopKXZNekcXYrfHkcgThkrcT8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX332/SJTaWl9r
 Rz6tna/m+Pvl9I2h4ZtIrmhY9rWRfVP9PEOXWRyrExPTmMlmc14c2vyCpaj+JN9YHfJEpGGJGrV
 9VX/qY0EmI1WNhwaSjcsZYOc+HvDB2c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX6CWaADWJkIxh
 7S7xnLv8Hfi8az/4S3cHY7PrWPpSFgrf3t4ci+Dm2dvk74rY4wKsBCPfC0dl3VHDrOpHNVMluc2
 5l8Qg6hygXN7OGOB6NqAByYYTTJ8FvrbHqK19ktJld4wlNTf8+tql7B/aFPUO5w7yj7h88ZGJm+
 h6Zx4YUHLqidgl4XMAzOI61ASzYJnpKtfOzLaYeUGoHh8kOt1QlvMBQkqYaryLS3iQgGIllXVGm
 Ie5117xZkW1GC8tBVyS7guGcAUXzOtCSy2ULSGR4LU8XSEz7JMh49/7j3wRE/hQ2R998clqS/Yf
 Tv9w+pooudtGh63Nl3vvIAdXYkJBH2IjInUoYgtt6sEVmWEh5tQpTk+0VpyfqvOKl7Mv8NPOaYD
 K6x0jNmDL1sqMW2vjpWpEterNWqomSY7aaMEcc8oY8qx3vJ8bTyJcccyPhZxbHdj6itx1uvuctm
 wAtX6ck0TBVlIwZ9rCA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1011 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020029



On 11/27/2026 12:27 AM, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases.
> 
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/gcc-shikra.c | 3 +++
>  1 file changed, 3 insertions(+)

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>

-- 
Thanks,
Taniya Das

