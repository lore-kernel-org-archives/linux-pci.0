Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797570378;
	b=bMgr/caRA9I2ULxONz+/cyxxPdVWlAdHq4FiBYDBxZvWwhxr4LGb983yXXHI9yuIVbMR
	 MT5E8f4kIj+z5d2I9qYccueuGMEUeD9SiafmLTz8MHBo5tZdjgbeCVK3aw+qzkg56j8Tu
	 iO082cjhOMTHW3uXImqCzwimovWqKJ4WNzq9q9F02wZg/Hf9+pcAoOV5O8eD0ARQT2mAq
	 tnXUFe3oWVl9OgL5QlwMtTmS7EW/trXXVm979Q79h4vhGSRwOC0XbkZH/XLg30UfgoS7p
	 DocaLt41A8cRX+Cht6y1LOcFz8/KyD7pwmmyPXp/86xQ/GR56FsFyKwXTbCJGAF2E5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570378;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EpFqZeSBG3xmUQ3DzFRVsUKBxKKa8xTGJt2K0/x0tKo=;
	b=HQaw3yRHsvqzFIIfYUBdJzYwRcdAAj1stVUPcVQ/Ly+FX2MG+KPTmXOjPMjlKwjDCxRo
	 GW2ZwZl9Iw0v9CQly7I91XTG2ewk9M/a40/kD8bBYjMVf4DGwxSnFQnilhZsyzuZWaaXM
	 m6BJLvOTj8SXmLERFAQAcso2eAGL2YILpxmiYJIOgFQbcQbWUzI4XszVfWVpa0YL6z0mI
	 36+xHqqnnjFKMkQFGJ35GypYWcr26eBlHdk/NU0AooS2ai5RTJOtvnWY0+T/sGTpRNiH/
	 zsLgXU3rmPYgJ7ZRmKzHrKSql/aQNT781mLYMzjSSR/3TbDK6JFAqYMKHDD9ztmInXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dp7cdQUR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T708Lim1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F59D606A31D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 05:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F59D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dp7cdQUR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T708Lim1
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3b4TP1305218
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 05:06:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EpFqZeSBG3xmUQ3DzFRVsUKBxKKa8xTGJt2K0/x0tKo=; b=Dp7cdQURQcGd5EqV
	D4qlDDY54qJiF2m8KUTI4BAKovBSnC1+7QVKPGe2Wj5NKvTvG1q8GJ7QusHgBwnN
	4uEQxZ4k1lGLy2W5Z9f0P4O6aCU/mpxsCbb1A80ElHOCI3Iv/pfadw4Y9irvHfZK
	YuHjNxKR1Gv1sbl9vau0b3pGc2oDcFdCC9JSTNzln5cGv1taOG6GYMFrnA0VQ6fj
	Hp8N0G316ebIaKXtG6os8VTPG4rc+ZDbXzDz1dL0f9VUCht7RqrCCeKWoz9UvSCA
	++Ilbo3q7FCZrKLmyDfSBfxc0Ahwqu2DW8v/1pWU+2utJlpk63qgplHDQvXpSNMD
	CCZOKw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a0t7k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 05:06:16 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so1512534a91.3
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 21:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797570376; x=1798175176; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EpFqZeSBG3xmUQ3DzFRVsUKBxKKa8xTGJt2K0/x0tKo=;
        b=T708Lim15WAnATIvYlTg/SIvf7FdKnbBkKZ8Z334yN+a0PQ+LQ/fNR2JOrlVrb/jyC
         BztpvUBOOeSfJvQZo7SqYd8DiK1JHsn4DyO0uhWeDECTBMLgjvgHW5EHzFcObGubOjH9
         jLPiLOiKkWrjyl2+OI8ZKOE0ecUPpkdqB6d5T38Ywm9+5y4ICwpERnGPo8AUNsnQdynR
         1VBP3ORiROLVP9vct94ZloQISuuqcPaJ0+IDJAzq295zCuFIICerHXCT77qXrbT0+f50
         GgWS9M/YfvOyoGzIDDASgx1Aj21QBlXPGLpj0LJq3qPH0ml5I7tyCpqp3xwJARb+dzK/
         C53g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797570376; x=1798175176;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EpFqZeSBG3xmUQ3DzFRVsUKBxKKa8xTGJt2K0/x0tKo=;
        b=G8H6JVkDy5sLhXI0WQk8KHXq9WmUCQTQ1rRm7Vq/OCzLdEfHRbl3pNnaBVkOWeCXZk
         IObgNZSWjjfei3Lg3tBr1NKh5pJsQatbGoYEIeND/rPVtZzoEf35Tsw8tfWk0tuM9rwk
         /uLcUI/jlV3if3aRhQPq/9VrTT3TOtdSM/zEB8Rs4gBwl9zjDzXHOahQ8QdGTVAIXN8Y
         xHoAT4kFC5DyoLXPs+8CmdaDtFRudA3c1UeKKWuQl8F90821JL0EzcNvbX7M/XB557Hk
         AKi4azesq6T0z1M1ckEycTTYH5vMvvWvaIKeEVVJ4uDyNdZXXDzXS4VPJxgi6hxqzhRn
         7i0g==
X-Forwarded-Encrypted: i=1; AL+hErG2i5CFjpMBkhC4EfRc2mZNC28qQqGfWYoLysgACipKAH5zCFkow91OOs0vPzYZ1Vl934Zg22vI1KM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHP0/IuoTM7sZSHrHsvZJxcxJar2JsbG7JBGUyXbgum+UDbUGzt
	+7MZpTQmMy6SNl13UWmKIzd3yuFzXatIlwU3l+K3vYYqeKmKYJawBJduxJyr9X2frY6vK6gej5M
	ZLde8ZMs22L++aJZLcJBP2uSTgN6nGr92n9XABDSjEQrZtHao3/fqo9mZgepx1Nk=
X-Gm-Gg: AZFdTZfwWqY4L6MpMnUBpT880Ylb6hUzQepBZu7XhvRdpx2NuXHfFxs4J/gOuqDV+L8
	012BGttRKySnFb+QY8KZNtB+Ti8+P2faLiB63efrz9QHtkadht6Yn95O7GwidLmOPTp1BJ3k8zk
	M4Cc1hsZqSVQ8fiE0hsoCFYnWH1VlS4+Ub28LFb3yVybeni2FFyqvND6hL5eQONcwELWWjm4S0t
	Nav+aPJEBXmfSLeYyvi7AW8CtqeRpPdlwVdJV+cpjixxpLYkS0YtNzlBz1E4P8cQVyUixqYwanP
	W6hCHDLj/YDABHb/i9HE1wSXM2X7/Ahs+EaZeu3K7w4As/4I6TKiAwmgH7Mw3od8dFr1yueZr+i
	RjaU70DDf8rBW2yfGPmXAX2FnyF4WCNMte+0Br/9J2PoR1vfAT+5FUwER8vi/5W4j++jk8OMeS3
	jYpw1cZ1rlmpbxCoee
X-Received: by 2002:a17:90b:3b44:b0:3b5:a3:442f with SMTP id 98e67ed59e1d1-3b97029e933mr3546241a91.41.1797570375587;
        Thu, 17 Dec 2026 21:06:15 -0800 (PST)
X-Received: by 2002:a17:90b:3b44:b0:3b5:a3:442f with SMTP id 98e67ed59e1d1-3b97029e933mr3546226a91.41.1797570375036;
        Thu, 17 Dec 2026 21:06:15 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4acesm19351056a91.7.2026.12.17.21.06.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:06:14 -0800 (PST)
Message-ID: <31d4580a-5781-4491-b783-b494a460ca49@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:36:10 +0530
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
Subject: Re: [PATCH v2] PCI: dwc: Do not treat all-ones read as enabled iATU
To: jiangtianyou189@gmail.com, mani@kernel.org, kwilczynski@kernel.org,
        jingoohan1@gmail.com, lpieralisi@kernel.org, bhelgaas@google.com
Cc: linux-kernel@vger.kernel.org, robh@kernel.org, linux-pci@vger.kernel.org,
        rathodpriyank@google.com
References: <20261217-pci-dwc-iatu-all-ones-v2-1-ad1fc5db1d0d@gmail.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261217-pci-dwc-iatu-all-ones-v2-1-ad1fc5db1d0d@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24bf48 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=MVj0VoIfd-JF7p6WK38A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyMCBTYWx0ZWRfX2KoQL83hi+55
 O5tKXKHRvhLgm/MFjU2PcKFEVXWDfACOdjl2kI5+WJ4m8oEvG+L8xp6zVAikdDsIp2WHmkD5+j/
 SnKGYPYnlz9Vd5EFxt9FxetO4nHy3QSNW8j+ckYOE1GHf+WLvBXLatNCvKkX3CFsfNumKsVCpIe
 k539ByOW9RjCjkxA4Gg55DDovtd0oMSpR8jU7St1TR5rNcl64Ue9eR0hpjEYLUHyQF2aRUuAUPA
 +H2zWPlq2TpDK+I0PEZQmRvnSR+vbRO/QxsaTIGKbO5tYfnQ/XfxsOwFcN0SB1PpY7AMCVEOAgd
 zC6u+tLhJMczjpUB4wOraBNO+PBcRYbCkkLTA8ip+poJEGc2OGBvY8pH2tdE8O7vnNpRcbEeq1A
 lR+e93XP5RAOeXQvyj75VhvtyVA7yVaHO2XYLMSuGaq651ufMcI1PyLhpbJKFXvuU/74LJgo8ri
 W2+9c1cAQ1dKg11zg3Q==
X-Proofpoint-ORIG-GUID: 1GbLht3ajha666ioCU6JP-ghCERg-3hv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyMCBTYWx0ZWRfXxGM0f4iJfwy9
 7HI2GFaS2T3Mv6v/G9IVakdTXto+l9pK3Qkt6DoqqPZhA7tLPmxTXD+jNZ1Swi5Xg3sxH0DjHFq
 Q/JxK2/7edHW/TvNV3pAsaBe3OPGZpc=
X-Proofpoint-GUID: 1GbLht3ajha666ioCU6JP-ghCERg-3hv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180020



On 12/18/2026 12:26 AM, Jiang Tianyou via B4 Relay wrote:
> From: Jiang Tianyou <jiangtianyou189@gmail.com>
>
> dw_pcie_prog_outbound_atu(), dw_pcie_prog_inbound_atu(), and
> dw_pcie_prog_ep_inbound_atu() all poll ATU_REGION_CTRL2 and return success
> as soon as (val & ATU_ENABLE) is non-zero.
>
> If the DBI or iATU register space is inaccessible (for example when the
> controller clock/power is gated or an aborted read returns 0xffffffff),
> U32_MAX has BIT(31) set, so (val & ATU_ENABLE) evaluates to true and
> callers proceed with accesses through an unconfigured ATU.
I didn't see the v2, please try to incorporate my comments from V1. 
> Factor out a shared dw_pcie_wait_atu_enable() helper for the outbound and
> inbound polling loops, detect an all-ones readback, and fail with -EIO
> using ratelimited error logging so callers such as
> dw_pcie_other_conf_map_bus() do not flood the log on repeated config
> cycles.
why do we need ratelimiter here, we already had a check to see if the link is
up or not before calling atu API's, if the atu itself is giving all F's PCIe
link also will go down so we will not see continuous logs.

- Krishna Chaitanya.
> Fixes: e9be4d78618a ("PCI: dwc: designware: Test PCIE_ATU_ENABLE bit specifically")
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
> Changes in v2:
> - Factor out a shared dw_pcie_wait_atu_enable() helper to cover
>   dw_pcie_prog_inbound_atu() and dw_pcie_prog_ep_inbound_atu() as well.
> - Use dev_err_ratelimited() for the all-ones readback error.
> - Add Fixes: tag.
> - Link to v1: https://lore.kernel.org/r/CANiBRxftkXbQUJaWbf2FA17rcFCAGX46ckiPqp_HKoNh+=wKBg@mail.gmail.com
> ---
>  drivers/pci/controller/dwc/pcie-designware.c | 84 ++++++++++++----------------
>  1 file changed, 35 insertions(+), 49 deletions(-)
>
> diff --git a/drivers/pci/controller/dwc/pcie-designware.c b/drivers/pci/controller/dwc/pcie-designware.c
> index 12f102f..5735723 100644
> --- a/drivers/pci/controller/dwc/pcie-designware.c
> +++ b/drivers/pci/controller/dwc/pcie-designware.c
> @@ -15,6 +15,7 @@
>  #include <linux/dma/edma.h>
>  #include <linux/gpio/consumer.h>
>  #include <linux/ioport.h>
> +#include <linux/limits.h>
>  #include <linux/of.h>
>  #include <linux/of_address.h>
>  #include <linux/pcie-dwc.h>
> @@ -530,12 +531,41 @@ static inline u32 dw_pcie_enable_ecrc(u32 val)
>  	return val | ATU_TD;
>  }
>  
> +static int dw_pcie_wait_atu_enable(struct dw_pcie *pci, u32 dir, int index)
> +{
> +	bool is_ob = dir == ATU_REGION_DIR_OB;
> +	u32 retries, val;
> +
> +	/*
> +	 * Make sure ATU enable takes effect before any subsequent config
> +	 * and I/O accesses.
> +	 */
> +	for (retries = 0; retries < LINK_WAIT_MAX_IATU_RETRIES; retries++) {
> +		val = dw_pcie_readl_atu(pci, dir, index, ATU_REGION_CTRL2);
> +		if (val == U32_MAX) {
> +			dev_err_ratelimited(pci->dev,
> +					    "Failed to read %s iATU control\n",
> +					    is_ob ? "outbound" : "inbound");
> +			return -EIO;
> +		}
> +		if (val & ATU_ENABLE)
> +			return 0;
> +
> +		mdelay(LINK_WAIT_IATU);
> +	}
> +
> +	dev_err(pci->dev, "%s iATU is not being enabled\n",
> +		is_ob ? "Outbound" : "Inbound");
> +
> +	return -ETIMEDOUT;
> +}
> +
>  int dw_pcie_prog_outbound_atu(struct dw_pcie *pci,
>  			      const struct dw_pcie_ob_atu_cfg *atu)
>  {
>  	u64 parent_bus_addr = atu->parent_bus_addr;
> -	u32 retries, val;
>  	u64 limit_addr;
> +	u32 val;
>  
>  	if (atu->index >= pci->num_ob_windows)
>  		return -ENOSPC;
> @@ -581,21 +611,7 @@ int dw_pcie_prog_outbound_atu(struct dw_pcie *pci,
>  		val |= ATU_DMA_BYPASS;
>  	dw_pcie_writel_atu_ob(pci, atu->index, ATU_REGION_CTRL2, val);
>  
> -	/*
> -	 * Make sure ATU enable takes effect before any subsequent config
> -	 * and I/O accesses.
> -	 */
> -	for (retries = 0; retries < LINK_WAIT_MAX_IATU_RETRIES; retries++) {
> -		val = dw_pcie_readl_atu_ob(pci, atu->index, ATU_REGION_CTRL2);
> -		if (val & ATU_ENABLE)
> -			return 0;
> -
> -		mdelay(LINK_WAIT_IATU);
> -	}
> -
> -	dev_err(pci->dev, "Outbound iATU is not being enabled\n");
> -
> -	return -ETIMEDOUT;
> +	return dw_pcie_wait_atu_enable(pci, ATU_REGION_DIR_OB, atu->index);
>  }
>  
>  static inline u32 dw_pcie_readl_atu_ib(struct dw_pcie *pci, u32 index, u32 reg)
> @@ -613,7 +629,7 @@ int dw_pcie_prog_inbound_atu(struct dw_pcie *pci, int index, int type,
>  			     u64 parent_bus_addr, u64 pci_addr, u64 size)
>  {
>  	u64 limit_addr = pci_addr + size - 1;
> -	u32 retries, val;
> +	u32 val;
>  
>  	if (index >= pci->num_ib_windows)
>  		return -ENOSPC;
> @@ -647,28 +663,12 @@ int dw_pcie_prog_inbound_atu(struct dw_pcie *pci, int index, int type,
>  	dw_pcie_writel_atu_ib(pci, index, ATU_REGION_CTRL1, val);
>  	dw_pcie_writel_atu_ib(pci, index, ATU_REGION_CTRL2, ATU_ENABLE);
>  
> -	/*
> -	 * Make sure ATU enable takes effect before any subsequent config
> -	 * and I/O accesses.
> -	 */
> -	for (retries = 0; retries < LINK_WAIT_MAX_IATU_RETRIES; retries++) {
> -		val = dw_pcie_readl_atu_ib(pci, index, ATU_REGION_CTRL2);
> -		if (val & ATU_ENABLE)
> -			return 0;
> -
> -		mdelay(LINK_WAIT_IATU);
> -	}
> -
> -	dev_err(pci->dev, "Inbound iATU is not being enabled\n");
> -
> -	return -ETIMEDOUT;
> +	return dw_pcie_wait_atu_enable(pci, ATU_REGION_DIR_IB, index);
>  }
>  
>  int dw_pcie_prog_ep_inbound_atu(struct dw_pcie *pci, u8 func_no, int index,
>  				int type, u64 parent_bus_addr, u8 bar, size_t size)
>  {
> -	u32 retries, val;
> -
>  	if (!IS_ALIGNED(parent_bus_addr, pci->region_align) ||
>  	    !IS_ALIGNED(parent_bus_addr, size))
>  		return -EINVAL;
> @@ -684,21 +684,7 @@ int dw_pcie_prog_ep_inbound_atu(struct dw_pcie *pci, u8 func_no, int index,
>  			      ATU_ENABLE | ATU_FUNC_NUM_MATCH_EN |
>  			      ATU_BAR_MODE_ENABLE | (bar << 8));
>  
> -	/*
> -	 * Make sure ATU enable takes effect before any subsequent config
> -	 * and I/O accesses.
> -	 */
> -	for (retries = 0; retries < LINK_WAIT_MAX_IATU_RETRIES; retries++) {
> -		val = dw_pcie_readl_atu_ib(pci, index, ATU_REGION_CTRL2);
> -		if (val & ATU_ENABLE)
> -			return 0;
> -
> -		mdelay(LINK_WAIT_IATU);
> -	}
> -
> -	dev_err(pci->dev, "Inbound iATU is not being enabled\n");
> -
> -	return -ETIMEDOUT;
> +	return dw_pcie_wait_atu_enable(pci, ATU_REGION_DIR_IB, index);
>  }
>  
>  void dw_pcie_disable_atu(struct dw_pcie *pci, u32 dir, int index)
>
> ---
> base-commit: 63d15e87560da6705417879843fda784582891ab
> change-id: 20261217-pci-dwc-iatu-all-ones-9aca76bd12f2
>
> Best regards,
> --  
> Jiang Tianyou <jiangtianyou189@gmail.com>
>
>
>

