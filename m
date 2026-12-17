Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482523;
	b=u1yVfUBOL+kOGt9rdWSxGermyoryHzjVi+3Kiw/E9J1LLI9r5Jp9V17UbiMi2DWxiOr+
	 IKHOW8v77dFPStqYdtjYClT3oWmF8cfPv7Jam/3p7hyjkT8Fnji+qa4xHStfza675es9+
	 DhM3VsWieBsavTIlOw9uM2c+zhgfFgQhpStKYVe/d0nQG44jFJ2oelG3xQN2pJ4vJzwBV
	 w0+4HP7Pm7b3u5iCm+gi+4FqrPwxnR7HSx1Tk93M8qHjOnemOQIUSnftD996seg5kR0iw
	 YeMCoDGfPazaK04EhkUO3FZjgSoDSlADQDqt4j65Q1tLx7EhK6QNJrWjqqWgZD4MqJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482523;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NRfeikey8x92KDxR7zL/lKH9uXiAMWvzvBghYnLChWU=;
	b=n+BqGuNqL2wNyIcM4qhU6mjNnMUWPYNdMHTVki4oGWvrl9didN0RlPRvPFpqdkkm3dMe
	 WtMqRl3vtV891RUW8oW3XV6oEjcDkhn6AlDLxSwqKJatnKVEEZsFK2IiGZ9eUJ3Jm8rwB
	 AyjhZNZ0xSJXDSfMbnDp5CgzEIy84R702d5ADptclM9qXSorUOqKIXDOorRqHELLjTllc
	 vgyTt5RNExkaL7ol/RLySM4lQ1UtHFPWajSN/jywU4v6RlvgKTBYJ+ifDDKZLZGdFe4Mn
	 S8UWHvs2HR3xxWrcu0SKJSL/1YoIiCZPGy01UVCV7pbHE2c+nrytq5gxMtNQ2mWiiXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o2LNbTVO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GVcqIctH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA2D606A320
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 04:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CA2D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o2LNbTVO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GVcqIctH
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b2pA263928
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 04:42:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NRfeikey8x92KDxR7zL/lKH9uXiAMWvzvBghYnLChWU=; b=o2LNbTVOHrRXZcgw
	lD2YCfpMS02u5uKcx5yeufCh03d0sCK03rR3buvxNCq7xKkmfZZCPCVM52Ukuqf8
	hn2cznsQpjC+Onx13Okl4jgvS/53s7yRtvZ0I9m9oQ7uHnAZPFxkvr/NturGEUiM
	7E2KmF/UNfxbnTwa9ULbMmeaz71MH+SoXAhZjsgq96BIFHhYp8JogNykkV+uoAhu
	4c5Mab94CSxzh4BjzD4iPxIK6RXY7p311BlqB6rDLYXwC8va0NMhNW0Z42rom7lI
	RGo1y3XVu2z9WQZ8BBEBsWpFE3e5fP3sYFbvnFoXt8VaaM/6fgvBD7wGecBwllHF
	KgPCNg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cu7v2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 04:42:02 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so468557a91.0
        for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 20:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797482522; x=1798087322; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NRfeikey8x92KDxR7zL/lKH9uXiAMWvzvBghYnLChWU=;
        b=GVcqIctHEQZvKIns2UPMf2TeSpSx/agv8ASSzoEfqk5FrMWSTius9xPPqYNBMdUxCa
         rCofz4zJlFcFqLZ12Q4bBClqhp25jbt2JayVhUBRddJ88w8JkK6rVNyQTrrwGkSCkiOG
         NtZSj/wia3uV/925BCOXfqtWFiRDGJvUDbNdmZ4pRtw6Ti8M5sDeC6l/r/ldf2K1B5DP
         Rwol0JaeuECQmBB6Yzfu9V6xv7+Ho8VJ4xaXvh4JU24ti4fTwt1KZP3cxACoBBB7jegZ
         uOrxLVKyMIJcJGrmQMnUoU0UNlTZbqcZ50uEHEliR1mm5UfqcAqtIpFMJtVr0uzFzcD1
         xSNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482522; x=1798087322;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NRfeikey8x92KDxR7zL/lKH9uXiAMWvzvBghYnLChWU=;
        b=tIrQx7KWC89vnnTaHQu3jH/e9yN8lRXQGWFnCpzf5Q8ddn2CUaTCwyEB5h+uVVwdR/
         zAAWb9XoNk/yzAqMxTmfBo3ucz4YwxQlpLBJhIDI8tTBJIGYvGCTpkXreAu23l9t8Pqz
         xIrTxcE3z4aq54306Lmj5j+FgwHtnaONUWpBdz4o/muPNBK0NPfcfCj7NTEpYxWLGYBg
         GYf1lPRpuSN+N8TiMbaHPENgYCEV4x1yBnAvY7AzLBWct8z0tZOph37tAxjKk/0Q7Abv
         U6A2Dj4J9uMkwUbc+6wLDk8XYll1liUuFUQ/bM3lUVOniVbQaPvD451DSA5yGzIBJj5d
         caNw==
X-Forwarded-Encrypted: i=1; AL+hErHBs44pF/OwADWrPC+sXzh9bk7tGig+6bvFuHwcrZeMkBnbGwgx0uYdgC74v1nvdC8f02e5fkhmq8Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0g+zh0CKeQ52r8zKrp2e/9k0cagDH8C6zBFBKyinM0TTgZW/l
	wAZE2vo6AYeHuG+XhBq3WKKDMSWBjD2gCIOnzotBE/RLsGcgPXF3snHfimk8MHJuwQ7eY7GMEAY
	XRcY3ZRPHyvyfyLh38aEEL+0z3T8wt6VPmZ76NkZYUNbzeVc3/Aw60adL8gW6AcU=
X-Gm-Gg: AZFdTZd/xR9K+/3UvQQmJlpuDr549OTx+KtAfPyOJHsx/O/Vc6pKD32l88AgjcE04JQ
	FzPqdZC9BSEQACCqF9hV1shGRvoy7fMZY1cO2j4szz52TFecTGqjqu/6GZRZu5lEYkpKpLedv5k
	gdEYu/8DOVHeDDXYDrveivKKVqWRgGLW5wWzflNk8I642ZarV5GQToecsvKaHtcKYWyUTpgXLhM
	lqomevWrc8cWZhZQX0D1hDefJpvhUqjOVtxofHJ5en2h1x3KbMesfuLstJeahOQscU17YwN0SD9
	WVZWM0/8GGLi2Zx/IRM3uQqjHV5hAMjISE4X25k90rUtLXoS54Tsws1nssdmjFtK9wIAJy5jkRB
	grldIpDtOyzMX9tDAqX0LvMCTZveP2GEWH8qN3XUPjgMVbpgVLpDBqwMcX3Bb6zh7d3Bi/J0ErW
	8BOveYfd89YvcukbNh
X-Received: by 2002:a17:90b:530b:b0:3ac:97bc:4c7b with SMTP id 98e67ed59e1d1-3b9701cd59fmr497290a91.14.1797482521834;
        Wed, 16 Dec 2026 20:42:01 -0800 (PST)
X-Received: by 2002:a17:90b:530b:b0:3ac:97bc:4c7b with SMTP id 98e67ed59e1d1-3b9701cd59fmr497266a91.14.1797482521424;
        Wed, 16 Dec 2026 20:42:01 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd6csm13890008a91.10.2026.12.16.20.41.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 20:42:01 -0800 (PST)
Message-ID: <b6a8297d-dc60-4ff3-ac00-785ba67eeb75@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:11:55 +0530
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
Subject: Re: [PATCH v2 2/2] PCI: meson: Add system suspend/resume support
To: Igor Velkov <iav@iav.lv>
Cc: Yue Wang <yue.wang@Amlogic.com>,
        Lorenzo Pieralisi
 <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?=
 <kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Andrew Murray <amurray@thegoodpenguin.co.uk>,
        linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv>
 <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv>
 <32a9f47d-137e-4054-a849-daef1397014e@oss.qualcomm.com>
 <20261216-205045-re-4fed118c@iav.lv>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261216-205045-re-4fed118c@iav.lv>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b23681a cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=YULWjUI1_4xt_-b-a0UA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxOCBTYWx0ZWRfXzff9kw69bqr6
 5sQd7884H2SnpaiPSfozjQ9Twc6GPX0ue0w3RmX5OoKP1AHt7roR0NkjGgmszZqiJ4rkDGjr0OE
 YSS8su4dq+PsOovpzg6I+fb7PiA4Px0=
X-Proofpoint-ORIG-GUID: 6dPV65_u4rBlnoHfvq5zpbXdDZkt0_HW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxOCBTYWx0ZWRfX5wpiKolIpTD6
 hOoEXVvf9d+PScGHZKits4XP9T1nZjd0Px6xm1l/XPG6pJQ6i0qt7fnv4+jTk9Cne2fES5GNElm
 3LjsMypqpXsVdxIf+ItIJFfm2neBE2ZjDIRpOVHLokKuicSHqDk508xouCZAjN/e/n1PbXAHe6u
 TcwktTZQfipWPjlhWq5LQHA6WXtZMhMEXS9BDaCS2hlRbsguZ14PT9hb4fv/Af5r/WR3cgg2Zfa
 onuDeCMflQtQqH+4eJLsMjrgMjaa/f5Y0ZJ3/YntsEyTvwGs1eIMcT2Wgjl7hKpZrw+o7kv/sXd
 u3eJW9diQ0J2KOE5hNdkNtFH3GbXR8lR8NXnwfPYzs7Nz54HExBtele7mboetkk9olukBiKgHtt
 ZU9rRSU6dticly8xFW8tsz/cDWLIT8F2YZbVmffaCZxBLRluZWjRyjgaf8mMPgb9WvBIO6UNjRH
 7T4LAu4FGZvf1H7wsEQ==
X-Proofpoint-GUID: 6dPV65_u4rBlnoHfvq5zpbXdDZkt0_HW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170018



On 12/17/2026 12:33 AM, Igor Velkov wrote:
> On Wed, Dec 16, 2026 at 14:28 +0530, Krishna Chaitanya Chundru wrote:
>> On 12/12/2026 1:07 AM, Igor Velkov via B4 Relay wrote:
>>> On SM1 the controller sits in the PCIE power domain, which genpd
>>> switches off in the noirq suspend phase.  The driver has no PM
>>> callbacks, so the controller comes back unprogrammed and the first
>>> config access to the Root Port after resume hangs the CPU.
>> If genpd is powering off then you can use GENPD_FLAG_ALWAYS_ON on that power
>> domain.
> The flag is per domain. genpd requires an always-on domain to be on at
> init, so meson-ee-pwrc would have to power the PCIE domain at probe on
> every SM1 board, also where PCIe is disabled, and genpd would never
> switch it off. Setting the flag only when the bootloader left the
> domain on, as the driver does for VPU, makes the fix depend on the
> bootloader.
I would suggest to see this series [1] and incorporate genpd patches, which
allows the controller driver to decide to turn off or turn on the GDSC to your
series.

[1] [PATCH v2 0/9] clk: qcom: gdsc: Allow USB and PCIe GDSCs to stay enabled
across suspend - Jagadeesh Kona
<https://lore.kernel.org/all/20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com/>

- Krishna Chaitanya.
> Hibernation would then rely on the boot kernel: the board is powered
> off or reset after the image is written, and on restore the controller
> is as the boot kernel left it. On SM1 these callbacks handle both.
>
> Igor

