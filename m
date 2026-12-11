Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994061;
	b=jxPFktplkjXeUlUFRgAVTGZSyDlL1e/ENqPx6lg8BIE/cWVpEzjsV7a2wHF9Aebs7HHF
	 LJMJWX5m4pI/YkHt3tev6dqL3Wf8BQXmSkNe1Lawr63p8ErwOKnzSmYg2MUm/fVuu1i3g
	 RSLw3N0vlVdCQluLwtvXRx/eJ0ZOoCD+WHJrLGr5v7UvoRuoTEtreu79833vpckTV6H4S
	 vK/fiDxtMh+uBYfYXpVfaTF/J4fwp5DjJcZ+I3DoF1MzU3F3vNcghTRZgVy25fVkdwvNP
	 +g72pX0WmQmVdJRqtx6ZPFX8+54pt0ZvK3wlgZQU4MsDwIfuaNSlIaTSkrDSFUMIWKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994061;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7GIy998lxn1YwEZjlOV2KG1iU/g6cgfbZdwJso6sJZ0=;
	b=XRt53rby4/qanPcHFmDUO9LDPZCDJ/BcndbYvZWGe+pIQ48wc1y5Bxqo3hqe4FJQ1UfC
	 pp6nkpGjpxi9BN4+rDCnRd8l3aNbr9iQ4XcItrLMMI/SOJFKUF7gA6NBXrcDbXkqJ0i60
	 e9NbAIBoPOWtdJPSHuTcNrM53dr+BsurZgltFkWKK9eZyqj/mCin/qPnSyi9hjXJEAf4P
	 aXUVgg/TZ6VuSwqfNIbYk7v+1ReFZfuy37sn3FjpBNal2PdlwyV5lOtpWCLZS0OGFjf2h
	 WqiOlVAIj/YLns3GgwXhvqBe2U1n7YsZ1006A/6x8sVHMWMsZpBrBv00h+YsAKdb6bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vx0ouXpN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S43mX5I6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D219A606A327
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 13:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D219A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vx0ouXpN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S43mX5I6
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pVnr3513026
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 13:00:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=7GIy998lxn1YwEZjlOV2KG1i
	U/g6cgfbZdwJso6sJZ0=; b=Vx0ouXpNa01l4Pi01+P/LiqgE3JHKrZC0Dcf3XC7
	zAs6X1cwgHZu+7PGJo2IqspikpXQtaAwC9ZYJWAA4VZlEhIhk0DvOgp5rONT0MPO
	wq0h8vI+7VvUbwlZdB/bvQt2ga+fKfEqjUbcE9oxUxS3zzp38FbyeJBV/i/26IKo
	cluU3RmebG8YXIdMXjbfuMUSCLxhf7LtBBX9HOgO7YdiVSzt3tlE4lrWtTq/4tDG
	yMC+jGN/eqa6sMNcgq1nbAOglV77oOd+/1P+4h0FnN7noY7Mgf6Hynm/ROZs+Z1a
	vY5M+M+xHCccckPogR9ssTzabdVRiez7nSrw15jpLH9MPg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdbb6b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 13:00:53 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92135a58c91so20802726d6.1
        for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 05:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994053; x=1797598853; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7GIy998lxn1YwEZjlOV2KG1iU/g6cgfbZdwJso6sJZ0=;
        b=S43mX5I6YJcccfdebOVWJkYlGUggLIt0IiBrbTvkumpP4bjVFzAtKC2xO6VXEz0sdN
         re+K+NG8qHO2PD4S+ipDw9AhUx9ft2T6XxDGksWInaH6CwICxOL/G/cUvTt3dwNd79bQ
         qOzEKOtBXby1wJ5iYW1Z8cOXy+qTG6E5+IaQ8TTJy0wXGrPydlOanmd8VM/ejJh8uZ2m
         jhD+d+pSZ57dEWxa90K7eFs/6iFQTsJ2zIQtR7ZtzmYcdbu89T/8Hh4lBzl8MhF17eQv
         5FUl79/bV33+yvbzdqkt3oPsauwlBZ+tCHA57AepFUJWEBYPN1l1wOWsCQ1BRTy2J32s
         9fqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994053; x=1797598853;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7GIy998lxn1YwEZjlOV2KG1iU/g6cgfbZdwJso6sJZ0=;
        b=MDbrnqk+B2Tu5oTN+wsnwvuYv2//nTL7lk8XyevEfy+FUXvjUfZUwHAE5T0Zp6YVBP
         YuMmolupzAEvgisgXAGVaLjDqwVMmTlqpk4ZAS35CL4ReWkWEwX1C8cDABvhUj18MCos
         dVYu3ugzSwr/WTSgMxXOygTsgryU7ANKxpvEGWHckNoj0xQqAW/H5kC1i0qINlDpUI3T
         TNouK/THH04z+FSeTaXlzBroEW7rF3yTZAEFa+In+M5jDAk+eaiUR6YIL+7kOH1ecOpW
         qzJQ1qywM/c2eHBcCA63W7H62g9eFcHxC1Tm2Np41oZ5VJdmSk71OLAmQF9ijES6m0OI
         ftEA==
X-Forwarded-Encrypted: i=1; AL+hErE+JwBA7CR3gsx1mXM6ui+f7v8UuMeAf7bfj5SuXDgV5SUdfRpI2V30M679D4dNzh/5Wwe0kmkgMdo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zAoPkxqWUKr2wcRpOBBrOYSdlFs7mHuZHhzRF9Uechi+djQ1Z
	R6rqQzG7L5Z0ixwfjNnURInHM3quymNLaXgSSoQqdISaiXLRWZFGoClkAPxYTI+i83NVtG8NUoX
	39LFK2HN2l2glN6MCnGk9oP4tPCzTBJu8ucnOFw9ULi9+xw8W/h10B9NzbRzr9cw=
X-Gm-Gg: AZFdTZdW9VMG23YJzBuVRrpoyvObJ/CsPtg21Tjaq6QINO99ey9uFvHnlIRCwoQ7jQq
	BCEmUfPJC5yS0ImvE6Ke6FqknHW1A8UOv8O5RapZJiBfYfBPO2Iw+clBufIHkwdMDViCmW1cG5V
	ZQpYjbQdWvj8ibNuhSoWxCXKMbvn8W6Hqi5gqYe5vm9TBvkfe26RfWAb6dCNP5vysBHlahdYYDC
	AIJxIuViNRPRBuR2aYHo0CjM9Vf/ia9UoovD9V/TFjZwNHXhHAZ5PV0CWr7sFm+BCfYHRzDesEz
	xlfH8mz9dmGLNDDgZUOmaYiV0GkTgZcIkpVFZbdaeaFo5/CwVbinNJFEJ3CggkGDGQRhYbUhR8J
	Dfv8f+ryPE23uS6veo3/lW6yFtMlSC8a07CjL452BBV+CggTv8PHnPSeQICFF70AfD/ywa9cfvw
	==
X-Received: by 2002:ac8:5d02:0:b0:55d:33e2:a351 with SMTP id d75a77b69052e-55e990a641dmr50167941cf.15.1796994053123;
        Fri, 11 Dec 2026 05:00:53 -0800 (PST)
X-Received: by 2002:ac8:5d02:0:b0:55d:33e2:a351 with SMTP id d75a77b69052e-55e990a641dmr50166161cf.15.1796994051929;
        Fri, 11 Dec 2026 05:00:51 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm51702805e9.15.2026.12.11.05.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:00:50 -0800 (PST)
Date: Fri, 11 Dec 2026 15:00:48 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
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
        Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH v2 4/9] clk: qcom: gcc-shikra: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
Message-ID: <6ruqossyt2klynswkai7k6abfx32pwnw35sxud455ltmtpar3l@abr3vzrycpxt>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-4-9d9ef2e48434@oss.qualcomm.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-4-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-GUID: XUmGa5c8BPcQPviKPcRKL553qZZwuQMe
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bf405 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=CjuIK1q_8ugA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: XUmGa5c8BPcQPviKPcRKL553qZZwuQMe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX/Coga7oj5suo
 kJtGa70aTsftIY1TdzXuSJle4GxveIv9fz+c/9wqacWZCmRFj8+0TmkyfkexHmKrnJOjxU62Ese
 0lQK4u/9UIpje6M3zpgCGToxeTacba7eKkc0nsbWvAXUnxHeRNw60ye8Bv09IfXoksNVzu5qaPC
 gMLYm2kChrp4ejTuYJzrwxgOx7To0xD35geEngmg/RYqyGo4oSyq6pZZ1MrI52y1qhAcOfpTSXU
 IWI6eogImRntwG78qtESoHxUdg/LXWO9f0YUVsY/mJbAoA/vKjiKzAAiAG9njkgAIjaGUbhVAK6
 ZABgNkxfKPEON4YOeEyRZY94N/zm6cMc6mUMO5lR9Yjk6eGUePFHRHEwBevPlU5Gago2JKcBiAi
 hhYgAwl8tvpCoFGXbE0PJynTI49j7MV263jNJThNVUzSFqXwBdEjnsW+LLdxm5zZo52NRuRfk0t
 ppke1xj+tiWzZHOo9yA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfXw4DSIdH8GYD6
 Q4QsIUkV+2IMoeBgNpa2QYVSINlOM+V2tIG9IoWg2KRzLEFO5p0Mh3NkLXrbBwRBI8H0dViKpdh
 IRQXm436N427leZPd7CsE3EYDrlnjEI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 26-12-08 09:15:55, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases.
> 
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
