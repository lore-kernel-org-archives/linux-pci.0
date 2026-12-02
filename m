Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196676;
	b=YjUIbSKsKhGPRgas2ECnkOsV/nx3LEwCJy6DRXRZuWa/O8xgcieTFRkVgW0tT+iKnIg4
	 ra3NqJFCj6F2QwuCHgXvV37eYpIvr4+gyvdUpMB7nwO5DHtJiX/iH/pSFBLxEF/wZUJhE
	 zoj+9BOCrqiys/Upw4aoHV5KanWnJVx/nOcYn6VhtJzj/WU4hasM2CZPe0KKqheehut0J
	 cFPwq9/i0JYOSRVLDc0PNjPoDjm1LMr/uQFRaoMvLqcfmkoOYEJYpOM4Q9HA1TSEeexCj
	 ZdENwfOX/NLbVowQ9Y9QaT6NsdC3+ZcCrck2o7ndjQ3y03twHDQAK+GZidg1W5tHzpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196676;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3yfZl+VyC4K0TJmEi3IqsD4l+hjq3Rxg+fvJ9sVp6io=;
	b=KdnbRDJZiPyR7VPAtwVZ0V9sMYJfYxE0iLwhCgyU6XtbhHmvN395v50A9Ox1EEciiMgu
	 hdmPMjHe5/geHx1QnB/12l5o7ALsN+CYcPasaRRjqvSwtzDfOlQmw9aJxcEgD2bPcLrUy
	 RqYQECdoFDuRUjqFojsYHmrDYK33GAqE395anU6AagP/bF/Gt5LWDrFp/ifSwUyRQQUW5
	 7Ed7mHPJmJv8B80RYmcKnc0j2Hp6ItgxlzIYw3niJ1wQksJfbXLfYp9j+2tAqQKtouPP0
	 BEAZJN4yt6uH5d/tT0zj5wWbud5u4200ldWevXNhFnIDU4Dw0rrIGkO/0YOVCiQFlUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzFnsW95;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ls1D5kxD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B1EC606A323
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 07:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B1EC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzFnsW95;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ls1D5kxD
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pGZF3829938
	for <linux-pci@vger.kernel.org>; Wed, 2 Dec 2026 07:31:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3yfZl+VyC4K0TJmEi3IqsD4l+hjq3Rxg+fvJ9sVp6io=; b=RzFnsW95R0Q9yZ42
	T2clCEKOfH/X0o7rDe/wrwn4IX6f5YC0m4kahn5Bf4nUd7S+pvu3yILYCdYgOjh8
	CFhB85gGmsdpxgQ09V6+Nl/Pzo8kxgd3wWmJsCqODd/CUM7vmQqezw+o+zvfHJ5D
	BY0m3/PeML//tASfNGKiHjdBHgwEewsY3U7OTpUhoG3aQ22b3M/YYQqp5t2CbYRJ
	YR27VJa9zxpVpr49Y+K9r33EFBr8BWgfyiTc+TmpMLL4JSpktRN6C1fWdTgzper8
	8aeJ+5ba5cNp3AFm6X7T2zrkmoVCvN/8B3AR4hq09wqecGAguhuWron+oeV8bGhT
	KMcIdQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9j9w0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Wed, 02 Dec 2026 07:31:15 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f022026e60so137883505ad.0
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 23:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796196674; x=1796801474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3yfZl+VyC4K0TJmEi3IqsD4l+hjq3Rxg+fvJ9sVp6io=;
        b=Ls1D5kxDUH6t/A9GQk+IWO28DqkAcVrpnsTN/62eIfsBNocT+CJlpcFMl77G8/sKOV
         bT3urM8zLVz3lu/B1Sh9bzfHxs3PfjBybTEzjg23/icW11+rt6bapAvutA4ESST9SeSv
         83/kwLS5H464KoD8xEtGlb3ef32qgUAFf7lvBQcHOLngoGxeW6VjTg2d23DcHDxpHeZz
         PbVApcXE6S7PAYDaBxZMNAlUUfrEj31ebQ1DG/yQQ9+IYgrwSBj0y/7aqvGuxHp6s2LJ
         1epg39JS7GYn1nMctX3hShbN6fA6/Ljh+lo11jAW34FZCX5FNcMC+WNdEKV1L8o4/ebF
         JesA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196674; x=1796801474;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3yfZl+VyC4K0TJmEi3IqsD4l+hjq3Rxg+fvJ9sVp6io=;
        b=Cjs4ygeQION9bJBprgW4eiD/VowsdvONuIXTCsLgk5HUWex8pmRDM9GLZshwo59Zjj
         KFC5tWpJ5Pn+g6j9rqO+P1M+eTPtmVJh+inheCghste5J+ZBH+/fBI8Am7CeiKa8WLJ+
         KTcODnvRhiNCrhl6cB+/TFU1ZwCdVqreIZytah282sIYmLMeVg0Qfj1lW9DhLC3AT0mn
         iQjw44KkeG8SUQYDxJ74i3U/2Qba6Fo7JStVqS0/ZuvJlybMZD6+3/A+PwVCZlRcYARZ
         QmkKbUiN5aPPx5c6NjvsQLjagaHYC9L4ElrnbAr/EpNF3dlrTdfUPftnVQ4jwymdyjey
         GGtQ==
X-Forwarded-Encrypted: i=1; AL+hErEqXuy4rDwrWE6KFM0Nv3ctuX+2ajFC53vm6bOzTkoERPOYgDqjYPDr7K35ZhApTh3M/8hUg0zBbSI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FsdUXE2O+wE3rGqoBki0vShU0G19lkAw+h+VLf++/Zbt9xiwa
	lkPPQLnXTQvXrs0uN2dVrC4Z21o72LwtSPStLyTKQyc0yEW21OXtn+jIKHxoI3CHeUNaJb+eV29
	ZtARxyR63oN57h/GypFZdiqhkbJVaw12e2Iu5ssgaXitYdw/U7bffGrB7y913Zf8=
X-Gm-Gg: AZFdTZfYDoSUAozAQD1mN+/I1U1VUIb3bh90ZDLQFf50AZTrtEcy4yaG+S5BpqMDmJe
	wbUrzx6FqbQPQv9LwAxAjH5nYI0pq+TMcscTRs3WM09mEcFBPhBMMWt6D557Gtpm3DguKwLIjQ2
	+C7jjEJdXe4WkrJ+S9uZWuBXnHaAdr6GKqiGWubyAs7tt+bADpiRdC3GW1CynA8GZSt8hQVrdIk
	nfSHOi4TplI7XCkh0bMh25SNYK1EcHpTwmHAD2zCcRdlAOnUDcRPNmYrHp+Si5WQSFWZpE38NPk
	rtbQbG32LBy7YRp58NOU63AxPSnGQaQ5GsgV/QrAc2r57zk8FPGcYOC8BnBXG6e/nGA/1PbCZAX
	eEnA6zyWU7nkzD+ouObieIL3wOhgFtBQWMXw2r5n3xW9vVIqLUuZ9z39GNsiKURXoX0i6AnlyqA
	==
X-Received: by 2002:a17:902:d2c7:b0:2f1:6bf0:af1f with SMTP id d9443c01a7336-2f16bf0b11emr34595425ad.12.1796196674327;
        Tue, 01 Dec 2026 23:31:14 -0800 (PST)
X-Received: by 2002:a17:902:d2c7:b0:2f1:6bf0:af1f with SMTP id d9443c01a7336-2f16bf0b11emr34595215ad.12.1796196673889;
        Tue, 01 Dec 2026 23:31:13 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0c1430b9bsm139476345ad.0.2026.12.01.23.31.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 23:31:13 -0800 (PST)
Message-ID: <c5c97731-4ee4-4f54-bb99-8fcf055ed30e@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:01:05 +0530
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
Subject: Re: [PATCH 2/8] clk: qcom: gcc-glymur: Register set_hwmode_dev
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
 <20261127-usb-pcie-gdsc-suspend-v1-2-485a08ffdc6f@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261127-usb-pcie-gdsc-suspend-v1-2-485a08ffdc6f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: BKSloGouvvaXH9BFoBNjJwHSWW2KqZSm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX8aT45x7pP8G4
 2YHnkk4UBJGFz4qGFPf4XOtthjzbP+Ox5mAi1odxDV2MenOkzEz29BlAusy4n5va2NGi4Z4HXWs
 CGrdRMlucVBMQ+P3h5o/oE7kG7b+NoQ=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fc943 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: BKSloGouvvaXH9BFoBNjJwHSWW2KqZSm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX92BkjopEZOIs
 9VNlUUSmiCL/69pyk0MkIn+5OGMIqWTLarlOx0AptL2mEVjrKgGVM1mNGFDRdSEBBHF+3/39x+6
 +/iDWPoEemkdmb78LHXXGxqFeX4dRnm5S+UdyxkPxt/5QJH6aUFV2KZQ1O+RNC9jbrXlQiK2BC1
 4lVjq9IvySND+SCtq10T5g01n/oC13zQuFAknps7FyOhuYZAwGZIpNX6dL4H6rcE4fvraIHwKoZ
 82SvgWuRi7TSJVBqltrpari7KRKNd3+kSAgrah5oDg+Mdhd5pO9OTdY/olLJn9TRNwV/itGhNzT
 RqNi22nekqpZk2duoCBkrGO5hi5crNHD9M4fnLDJGUQMQUs20644+prKT93/a2oUQ34UgY00Wcd
 gsyWWkiOQZZ+C413bccbMIHLkTWhadI6RhCWVounpxv3mwcsERC31zDDiQSrS6kwZsHB5S2V38x
 fH1BNZUKkJVll3T+fHQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1011 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020029



On 11/27/2026 12:27 AM, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases. Also drop
> the PWRSTS_RET_ON flag for USB GDSC's.
> 
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/gcc-glymur.c | 46 +++++++++++++++++++++++++++++++++----------
>  1 file changed, 36 insertions(+), 10 deletions(-)

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>

-- 
Thanks,
Taniya Das

