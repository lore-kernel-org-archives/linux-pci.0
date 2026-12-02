Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196639;
	b=ars/zOocAKEEIdWHoj5qm6bIF0AX+d5SdZyLDBT61Txx+FgtKMS6aB92O1kqYVl6vrkJ
	 W2GHW6c90AIqPzzuO+WLLIZTRuIrmciJqiz7CKJSnPXUSJzAQutmSxzHB+TBboBFVUjHt
	 0DuRKNfbvp+7XldX3WO8YjvGjEypnIOeVP1jr+/Z6fzDabQ6lA2VrkApxUwT+pMl4h4zW
	 VhQOA0Cj9QC6k81lq6E83UcRDdqn4zs3Tw5Oo5c5AG1fki+YWl3d5lCGCpVL6AN6rZtxc
	 I7+vEWDM7e42XU6cG4cU/T9KndetdC3jzmxo7F3fepYk/2wfAAfVccTS/6qztiOpwYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196639;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=smhvkvrsGJxBkfhxJVqWDlaNFQ8b6WeGls/qAhDIFOQ=;
	b=YZ7bxKsYr2jzLK3Ud3Z/ufn/3dJsudCPVwtdE+Gdwve3UAx1OtFPWdqJTRopP5pe2MZh
	 BIHNVjpiHGKYcOXX9ve+gTFi7Pn1VV9rNblOW8RXNt2CevL0VNnz2pppb4zp1A9HcGBKX
	 RWw2rO166BbrHJTDb4aOU/C8GtqV5pQ/edZfdHSAYMsIq/Ty2tqmjyxPLLMSG5LdRY5g3
	 z7W+F2obJ8g2cRXAdnnpJr61mo97BXq7qSJQwebhsOQ9HeYIiC7o+kYL11Iqe+Tbk/0Xm
	 Ef94vFlfuTMDxICW+Q/c4ncnE6pYg98+YsoR2hHAdvk/NJdP7iJGWNbBLVRzShFDAuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="DH7SqDT/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fPwL4kLH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3297606A322
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 07:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3297606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DH7SqDT/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fPwL4kLH
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p6rL2382936
	for <linux-pci@vger.kernel.org>; Wed, 2 Dec 2026 07:30:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	smhvkvrsGJxBkfhxJVqWDlaNFQ8b6WeGls/qAhDIFOQ=; b=DH7SqDT/6dC2mG6V
	gK8l5HsX31xk8vSvRKRpRqUWVHcKqzYbGpt/fM3mrfsWIv3OIDvb+GCzOkacrJ7E
	fq7K6W2/dvws/vJDIH2szPBpPOgw9Od2iGKi+M+NcWarlntlKJ/76rvTMlKZPy3z
	T25mzA9cS1dyw5qNB2IsonfCwGfREXCyHshLzSl3CFmf6XlmGd6WR9qmBqAjkT+d
	HKjm/9RUaYRmHsk50NLcMU12v/nIFjTBCwYZrVFa8b9U1BA5nsz8hsZlAMVkY5cq
	r83d6ZfzRgXWDAG8ts2xSopTTGSFJI8g44C3sBgR7vBeDO5m26qNBQkTuJsOrVlp
	LjSt3Q==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9j37g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Wed, 02 Dec 2026 07:30:37 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8a06750c74fso9605894b3a.0
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 23:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796196637; x=1796801437; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=smhvkvrsGJxBkfhxJVqWDlaNFQ8b6WeGls/qAhDIFOQ=;
        b=fPwL4kLHNmakNI6Fc7/Y3jrtn0aIDCRJExZQKbrQUMPOAuB6DWLLM42HdRCtV0TiEY
         uHz5pReTmaZNg2yqYc4hThXTRTlwMfZMPS8y1cg30xcCTsNRyzCnsITlXhw9qdfuVyqr
         YeflgKDsOEwuuz+uZP96s+7mvcva4nF46abV0ViwPUdosYBgK4GUbyBk33womlhLRfVW
         zJAbUF6zwWaMKyZFTMvlXXpfLfeUTke0sOiP1Vd6Y8qYXayt5YC8TNBkL37MIIZ7eQHd
         4ZrZD69CizC8K4V/ay9p5bQi5bkuQoKBitv4rQ8GS8dpfpZZezVzAQfLmCdADQoof906
         ZJJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196637; x=1796801437;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=smhvkvrsGJxBkfhxJVqWDlaNFQ8b6WeGls/qAhDIFOQ=;
        b=Kcuij+Pjj/NcivJ2g0+z8f2RHaYy+2qcI2d1r4oBONxBkrBMwfX4dxXCpz3agxy4hP
         kCE0XBq9iQLCNDivTwXBz9es25kZ+7+ZINWW8sQt4CECos/O//L7wJ73mlyq1fx5VPf+
         ZrTiEi/C5roGOyoSm4qv3J1EfEBxOujlIqHsU6NJq3W/YlTpf9yRKuHRRt9OvXSmd6Pc
         iddFJQKJmIhzLrBipX9mYWJq4octbfguB+bcl7Cj7+LMkp7H4CNuKLXZTWfHFFYCLZmC
         28LrGfTewZlyHPstrtJS8rGZB9Z89Y7kLJvvVS1zcL4d9j+l2ktdn1UPjdTiQ+qReVPa
         5JqQ==
X-Forwarded-Encrypted: i=1; AL+hErGZ6/GTHGUOYfuvpTbmsn+GYWchIJkCP9a9Tt3zRcmpPwEZ1pcWHyV7kVQNj2a3eNXbx2QKP2/mBpg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8T30g/Fq5t/oSr2X4rLLh0t3w4yQ4Sj54m7PD4Eyo8dZf+g4rq
	gByfiZgb538Fd3nDR7U//AyqK3CGt/s9WottwD0iietn27IepAaoJvIM9Cokw3pP96hhNFpY1pH
	PlIthRTL8d6TEUurtNbkqlTEXDRh4vhpK95RfL9uexfzxk7yD3B1q2fUNak0AjDI=
X-Gm-Gg: AZFdTZeI1xyMeD8pyJW4AVyfqbpCb0IARoyf8rPgrbWHxw0CTChv1HihSmu107zTZoH
	SnP1nmD/DxfgjWY/Qrz+j+PtRBVadnZXoAv2lPcuIjHEry5CxmVYprpXqlcjIigxoP2kd2cspAy
	5nbXzWmflKEopntLfwASr3cqfAUEHLwpGxQwr0NFfjlhj2DCv6YFtLIhwkdppuZp3AD3qshr6Ar
	IyA1JW39kkjhdWY1niEe4iKNQ8yBTAhhq7tRq68rUQ4qQTb3Z3L0D2tjt1RHYbQkMn13Mj1Mb25
	9TDNBAf3rFBr9V6YKHXg4AiHTTz3Ciqxo9uTiLO1HAmaBiPAzCwvE8NtFnsT+omGGZPpDgID6gZ
	TRAlIAT2G/Q7HI7RDVJPLMXgY2SHorMpRvzDy7XOBb2Fx7Dd1k04Sj8gUqzDbLkeAMxnKFTUfeA
	==
X-Received: by 2002:a05:6a00:1d93:b0:89a:5:92c1 with SMTP id d2e1a72fcca58-8c87d51b324mr35037043b3a.56.1796196637222;
        Tue, 01 Dec 2026 23:30:37 -0800 (PST)
X-Received: by 2002:a05:6a00:1d93:b0:89a:5:92c1 with SMTP id d2e1a72fcca58-8c87d51b324mr35037020b3a.56.1796196636791;
        Tue, 01 Dec 2026 23:30:36 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cc4eb26293sm17740206b3a.16.2026.12.01.23.30.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 23:30:36 -0800 (PST)
Message-ID: <cb1aef10-41fc-4d5c-96b8-6c4738bce194@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:00:27 +0530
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
Subject: Re: [PATCH 1/8] clk: qcom: gdsc: Use GenPD hwmode to keep GDSC
 enabled across suspend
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
 <20261127-usb-pcie-gdsc-suspend-v1-1-485a08ffdc6f@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261127-usb-pcie-gdsc-suspend-v1-1-485a08ffdc6f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fc91d cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=MjB6iF4OtMoVdDMQ9_EA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfXyK7CcsK4Z0wv
 H1NxobuEllL02ldh9acrKT3Z+UAL0I6qCZMnUFFFdUQu+hKG0MIrwtTGxJaf/ILw469kTZ0kVAF
 CxhrKnMRJtUr5fVcS5Y5N3OJhkDznwg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX5AlItSeKZypu
 jW0MjojCVL1k5c7iQldbCjr6MV2dp34hkLLYubH1APJ0Kg1ggELQsgNybvQsyqs9VaLpXTqVyEZ
 fivcTtabhXsfMN4M/Lid2L0tFgT/OWwq6Rl0T8dUmfxAq5WZzvBDwzhhgH+pwfl48YgAT0anCRR
 wZev0LmR6mEXiDaVPnGQeVqX4h7jX1m4Cu655d95C+QFd0ZI8tv4Wi4JuY7cv07GN6ICq7iQEUD
 TaGuJFdPY/TMMMJTY36YMF/8LWMsU2c4A5GLGw5enI/W3RGQl5MNzZ7CjqTg3P2oMlDQAusPsre
 jCiljJ5uCTLANt+B947oGkY9/yfsulPnoI+FO/xxw/tc/Kbd3YowURIsfA1IxcTLlWCrRq1wlYo
 6Pi6DIJDtgPZS2r/NxEUgXYTiBoAKxcgoAj7DbSNGF6tFqOobSgrXFHiuqJpWcn/VHKnhhX3s45
 g91sH5ra+U75WMVQquQ==
X-Proofpoint-ORIG-GUID: vRlhoPHA0PLDZXZy3s6t2t4v-ubI8e5Z
X-Proofpoint-GUID: vRlhoPHA0PLDZXZy3s6t2t4v-ubI8e5Z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1011
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020029



On 11/27/2026 12:27 AM, Jagadeesh Kona wrote:
> USB and PCIe GDSCs need to remain enabled across system suspend for
> certain use cases, such as USB host mode and PCIe non-D3cold. These
> GDSCs currently use PWRSTS_RET_ON, which keeps them enabled after
> their first enable even when consumers no longer require them.
> 
> These GDSCs have a HW mechanism to stay enabled during suspend while
> allowing the parent voltage rails to turn off, with HW handling the
> parent transition to active voltage rails. Use the existing GenPD
> hwmode interface to let consumers dynamically request this behavior
> only when required, and clear it once no longer needed, allowing the
> GDSC to be powered off when unused.
> 
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/gdsc.c | 21 +++++++++++++++++++++
>  drivers/clk/qcom/gdsc.h |  2 ++
>  2 files changed, 23 insertions(+)

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>

-- 
Thanks,
Taniya Das

