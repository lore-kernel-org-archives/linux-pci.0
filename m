Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823412;
	b=OydKoChUlY21cCEtsz00rNJQhwGeBsDXQgTJlud4gnctO6/f8Y1WS3x2d8nLtchfH5lS
	 0N7GdluWfeQme2oocYWbecd1mM9mCgNnsD05P/KpXqNhAXd9XUS+hNq2cpjHFRlScu69A
	 xdGa0TPY4QT2XUSOGEFzgBp1aG0yJApKWWL3ySIHsF5MgrjMRxwdWpbvAEuEa6p8jMCzw
	 CgfopubL31p+qIDps//gVOtVvpOkuAjOkObcig8ohV7vHvpx0Y4ouKeEwFCabwxpPM4VR
	 r4KxQipRCz6ezHJb+X2n40CSur3tnBraVNFLp1mGnkDb40A9BlQEj4Hqi0VZYYgL6gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823412;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bF78wvkTkzZY1oJPrVpLtGAwq5zjLqlHgRwxWf4NV/M=;
	b=q55pKri8NGbNqccHvBy1bd0dRxLeCkH0eK2n+Je+YKSelff+J4gBq6gKPX3o662vbGPa
	 pkvhL/cfFYzcJeLmqbjj75iF9W+j100HsbxT9qAPm/zTLYJUUNu++haL+adgjapZ1wVF6
	 RjguEO2EBvOUAeNl7FhX24I3b1g6wq08W185gP33o5XOf43+xfv9XckY24aijfu02zGE9
	 fSBrWXYPb8r7cCX8A2k1dcrAEWETbiZ8rQQjja6B7ke6VB5MPndhto66GFsbkFaFk0xBe
	 T0cy2nIx941ATHSZwiVrx0m5cipoOpmS0YnxUQw1rb2rtQp95n2aTxHA7VIprTJfDlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hz1oBeDx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7mOZgSf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81318606A31A
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 03:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81318606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hz1oBeDx;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7mOZgSf
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0v2DD937194
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 03:23:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bF78wvkTkzZY1oJPrVpLtGAwq5zjLqlHgRwxWf4NV/M=; b=hz1oBeDxSKo4Dtj4
	8E9DFTDOcdLs58CaPN1NVOGyq4RPv5+lxykuDpbXPe7v9H3HUEfpn9YJrVE4RlzF
	wy2eNG+di0OiU+L2qUIiYMvnExRgsRb6G9guJLOfPyPB54neApXqXIBtPCTh1Kgp
	AECtj2PaXgHra5zrVAhFy8B/cjXKBmDkOYZMbybPyhXI+xo04yHehPDxXSgqo4Om
	h9N6hgRCpuM9S4VHxK9YBld3xnCBD3mjdF5PE10mXv2GDeBFXss1g9lhoGVPZQAj
	ilE3YKf7MF/6mWcFBWqQo9B1KDur0W0iBB6ejjhGkGyCU/5CtW1yFYiQcoqS5WR3
	K8s9ug==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj544gdd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 03:23:31 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso3598550a91.1
        for <linux-pci@vger.kernel.org>; Sun, 20 Dec 2026 19:23:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797823411; x=1798428211; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bF78wvkTkzZY1oJPrVpLtGAwq5zjLqlHgRwxWf4NV/M=;
        b=X7mOZgSfRmw1TBg3wBA6u1/d59FyoeCrE1kArewwkTREDMka0K5fvpPiwAgbXoudiS
         /f/iswMYyaYw3yoYTPnBDdGpQ73/oL+gkf5VZu9FxSfc4Zyq31Qqm7DYyQ9LtSFmHDcr
         WY1e8qTN9j4H/eoJUNtXCTCi83lfUYQBEpc7H91Qs4Cif2B8xvushfrfODRzVWriE2hA
         epGw7p7i8ScqgOKvDvNMEfYk0gCwodHsQBhrdeXlaX6VSA+hsfFKg/t+z5PEl2YuORjM
         QrDC5GVXeq/xjvRo7ZEDVr5XsX/dx2KfJYLEy+uP6dLbeafwI0RSQA9DcJZRBO6ZrOqq
         kH4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797823411; x=1798428211;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bF78wvkTkzZY1oJPrVpLtGAwq5zjLqlHgRwxWf4NV/M=;
        b=NYFQfnuVZ4oq5rDU5JsX413enXpg6GjMMnNANfYItK+PyPXtKVRHewkmiRFhRPksJO
         XwnZdTE8NUJVPnLBxnDIi8emICsD0xHBpfocEEwWjc/Xox1hw65pDVoEYPaoAd3xlGWG
         r728ccW4JU7fOZJGzocSVFj/ltJgvp5RU4CAeQE/GoGxjk2l7llSb4mPbJhVlrd17yC6
         c70/Vcn6Xt/bPgT9Ka0ULCQih3F9FnAaXr5mw+aO3TSqxqts6/IziDFBzymhSVOqhO2f
         VrufLggioxxDm8S5QiUuhAj1ISI1tPDOTAAgZNQoaRyf2u1hxJ2pYD6NqT1mroY9WrQx
         pf6g==
X-Forwarded-Encrypted: i=1; AL+hErGGANYwKQTgZHth2eVKunM6VIMHCBm9J8k5KBA6BxvEDZbdGmkLc+MA39L2k+4hWBbcamslnum3z6k=@vger.kernel.org
X-Gm-Message-State: AB4q+uED3xXySxZynab+z/aoSaFFLPqfJGk9VG9Mfiti1IBEBG0W0/H+
	JzJgwGq7b01kCS108hpp7GliKTwfanWzba9Of1MmE9y63doKuSNzjOh9S9uJdJroimlIO5VLBRl
	Q0RoRbHbwYtM6zk0Sqj4/OQa9hK7MeY2N7Ht/ntViOEjrmTdrFQFox8hu62qGKWI=
X-Gm-Gg: AZFdTZeLLObgmWuEvsqu6f83/XUe6INnKM73aIL5sqQWWKp0WigB9ChTfMDmUXZOatF
	cXW6WcXQoXnwkZV6i7Zrz3h0EvBPTCjEU+9jf0+oKiO6L+Gw0KIF39VLqCbTg2ENi9IhYv4DqQE
	XvKQAzGksuCCmZWKikYM4TutdEmltBuIbvml3lDT1k4WLXfXoLDuEbHIdaO0gYD3dwXfcDo0WBD
	bi5Cy9j/xGQ7yrNP3eA+BQAV7akbRP9YsPUaXH9uy5ltSVZkED9QeJ/cEM6oh3a8uOxn5oJ35GO
	q7XIJQYCZZzfF37xQExpZ5qkMe5uGYDSQOuJUwRTAj/2Sac2PyFVnI0v3dGvVKKHepRSaO68ZN7
	mu6WLGgQEfz6N703EjfOwO1FFMFRbEDahPIol38NBvXX5c53C5ZYzXPPWDo5yo27/15TMn1LVLW
	AnRUlHXbhRejAe4jFB
X-Received: by 2002:a17:90a:c093:b0:3bb:82b8:4225 with SMTP id 98e67ed59e1d1-3bb82b84613mr1099782a91.50.1797823410641;
        Sun, 20 Dec 2026 19:23:30 -0800 (PST)
X-Received: by 2002:a17:90a:c093:b0:3bb:82b8:4225 with SMTP id 98e67ed59e1d1-3bb82b84613mr1099768a91.50.1797823410143;
        Sun, 20 Dec 2026 19:23:30 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fba4sm4117589b3a.55.2026.12.20.19.23.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 19:23:29 -0800 (PST)
Message-ID: <171d0bbd-eabf-4d37-8549-748cd0fedc3a@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 08:53:24 +0530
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
Subject: Re: [PATCH v3] PCI: dwc: Do not treat all-ones read as enabled iATU
To: Jiang Tianyou <jiangtianyou189@gmail.com>, jingoohan1@gmail.com,
        lpieralisi@kernel.org, kwilczynski@kernel.org, bhelgaas@google.com,
        mani@kernel.org
Cc: robh@kernel.org, rathodpriyank@google.com, linux-pci@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261218-pci-dwc-iatu-all-ones-v3-1-25fb839144da@gmail.com>
 <84a7c06c-843b-4912-9ca7-71d1b47553c2@oss.qualcomm.com>
 <tencent_515DAEB8ADD55DC97B68F39F77D06824E106@qq.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <tencent_515DAEB8ADD55DC97B68F39F77D06824E106@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAwOSBTYWx0ZWRfX392P/RO4FJVL
 AxdP7vL7f42e9LOeCb5JlUn/n3GzGodkCEkfiSVrFnUm4U+TXILOmBocEplWtKcOtvCDqKJga+9
 v+/xPjAVPbjfr+5KWYNRh5Yy5H9DUvPuQTJB+RBDdvJCckUIYIgDkWJEurVh/xadWDdW3GOFW+Z
 z9VAGrNk02FeJLe+L9aW841HJYAcDKQULF2KXmxqcDZK46TOrGFdIewizZlgaOnI9x5LVO+Yhg3
 1HnnqPTponMyYqDktb0xiduHsDc4oBEyM7qr8YTObQuAyZFHriH1iVaFDrAWlnrYGp9xSgK3gLn
 8wFbpeJbUMGAvYqIc4uXmuinDirvgB+xA0IEkSQC2eqvz28GLX/ncNQwAjkcBpge1w5rVTAp0dw
 7Bnh01Q+RC6CWU9vpKcu+vx+u1cRewEVnMyScee98mz/fXZ8uexVYH1KZ8R8ek/LK5/cWAFTlc3
 03zkZAC13YWP7qbYyWA==
X-Proofpoint-ORIG-GUID: t_eHE_4yDtzoZyVbzUE88qjWhq-NYGLj
X-Proofpoint-GUID: t_eHE_4yDtzoZyVbzUE88qjWhq-NYGLj
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b289bb3 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=9SsJS8zlPaK1VH-MyUcA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAwOSBTYWx0ZWRfX32bbo7iDvA5N
 Vgt7eOoDsZYUVClvs2txD9i7fZVPXxygbT4n24b3L1IsVBW+CyuNZTKhGGM4S7H0ooHuF9sH4QR
 j7b5xTOL7iqXKj235AALtXcjsdr2KrY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210009



On 12/18/2026 9:06 PM, Jiang Tianyou wrote:
> On 12/18/2026 7:03 PM, Krishna Chaitanya Chundru wrote:
>> Still there is no explanation why you will log floods, you might see atmost
>> one or two logs only, lets for current config access you will see all F's, but
>> for next transaction you will see link not up and atu setup itself will not be
>> called.
>>
>> dw_pcie_link_up() is indeed racy that is why we are having this patch to
>> address it, but I don't see why we will see flood of logs.
>>
>> Let me know if I miss something here.
> Hi Krishna,
>
> What I observed on Exynos 7420 is not just a one-off race during link
> down: after a sudden link-down/retrain, the ELBI LTSSM register returns
> to L0 so dw_pcie_link_up() continues to return true on all subsequent
> transactions, while the DWC DBI/iATU slave interface remains stuck
> returning 0xffffffff until the controller is hard-reset.
>
> In that state, every subsequent downstream config access (for example
> during driver error handling or config space reads) passes the link-up
> check and hits dw_pcie_prog_outbound_atu() repeatedly, which floods the
> kernel log without ratelimiting.
Then I would suggest to use dev_err_once.
> On platforms where it only happens once or twice, dev_err_ratelimited()
> behaves identically to dev_err().
My concern is that dev_err_ratelimited()is still overkill for this use case,
as the message doesn't provide any additional diagnostic information, such as
AER details.

- Krishna Chaitanya.
>
> Best regards,
> Jiang Tianyou
>

