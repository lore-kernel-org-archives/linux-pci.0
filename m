Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600800;
	b=ard4l9vf/v4RubBOw8HSMwIbS2OyrexRhrOZA9o28Jx3gYdR7ZiZ5ia11CUkaDEHdmfZ
	 3xKYuHRNkZjD0RQbwuLTMPqwyhLWBEvzkeRPpGRXZmV9Syw2KMXOCG1AR8IV844vGdnyb
	 td1wbpPMaDa+wqgYzcxO3wH4Clo6+GnouzWcHL2wvEaVufw4lNN6N0xy/veHCa+1Uj6S7
	 APDGJEwUEevn3Os5zAC+EPA25JM3HPUJrOzJhcyMsvEzA1w91dXNdPYTaJTJqobipWQkD
	 kXk0AY4hfW6esCkK4/XEUlCgC4YpmOTspLadxnymBj8aeZxA0oqfaTC9XG1ZMIqWcUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BmJiPd83KrXflIMD7PnKl/0ZIpUuKMl9fIFQA/NBgbk=;
	b=jlTyyVDi3LPEMV/pRhqi0s2iRI9GmyOEGIdtfQzB6T3KKqNbWj5GUIBRUB4IsKlVC+1N
	 WzPL2YHXaPGOicVdpEeRSGzhyu8N/mykdwIMp5iFjeCediHXYS0/ZpKC3ECOkVSo5zWq4
	 zFm1kcO3uFeCc6mUx6BKAp3MNr1WXoouxASmfPLrCnqNV4ixpdHwzWih3hq+Cwx0ELqT5
	 QpbXe47VMYhJ4FaF6LSZyodfvixmE5v9Nb8J/6hMqhXo2czhkTxbf14tw4J5VX6bwxdrY
	 Tg4Ek9EAKQuMNSh9dKjuFYRFg19SrSZwd4g0o7+rLFK9n+6J5ZvmQn+eQZWstNd1jNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eZ9C5v5B;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R7DC737k;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90510606A333
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 13:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90510606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eZ9C5v5B;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R7DC737k
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg1YC1084131
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 13:33:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BmJiPd83KrXflIMD7PnKl/0ZIpUuKMl9fIFQA/NBgbk=; b=eZ9C5v5BXzjdIcC3
	R/cFLhho5wQ2JUGSz8W12R8ilvqVLpdkiG4tUAcUMs+rIliSpbgpC419R6hMIcOb
	1UZLptPUt+LZ8XFv5PrcdnTI/CwBHbxCPJcP7P6cpVS1DWEBW1iavtF8ExJnZxKE
	SEdB2MMvxyIJWxsUvZoZsjzi8WT4D47BknJyUQpZ9e3C4y1TWR3laJrN4tZZo96P
	JQP9osKpwEm0VmtqDKk9ubVc9Slkwgg7UueE3W2CS9SzV6mx6fJpY3XDEFr1vsN0
	1y02fUKXg8U4uh5D09NaHPjdQfb5oeJbjyPTbqo2f/qRSKlPLgnOgXQOjR+eqN+d
	7ryb4Q==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hbx7u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 13:33:18 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e1a621de0aso1510924b3a.1
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 05:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797600797; x=1798205597; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BmJiPd83KrXflIMD7PnKl/0ZIpUuKMl9fIFQA/NBgbk=;
        b=R7DC737kM4YmhpRGZLkK59rgj6FfkPjkBuodq9JbUhKdm6IN27GlTon/t/URk7ll+e
         slBHlSb04nZk+Z5ljghDi3MUYZspTQcKNf8KPKhtbAFbsmG/lpv7ai5Dg/BoqVkaKuVV
         xBLeXVCe8NUPaKkk0ucvPG2rFq75dkTYIbAnjxW78oEETeEaslAXNkAXSHzfmg+/2DHW
         Sd8lN3mqU3en8WFqfcBJYgwuiUTx93yQSsY43wk/oxU6bgiF5pjzjmcxvhyyh8S6Ic97
         TMR8XKOk8c+U66e05f1Is86ul0Gi4sSyOF2xB0ldie3RGMP+RIpLl63AUYumh3nyzA+N
         dd0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600797; x=1798205597;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BmJiPd83KrXflIMD7PnKl/0ZIpUuKMl9fIFQA/NBgbk=;
        b=sr22WEHDWK/ljUa7rvS+JO3AkALQTrvpYxz0fqSg1bzkHjU2X5Ko9dlYdvpjfolh11
         rjbuKjZaWDKbkP7qTkabMv+/3hitqEe4kNDLQl87RDTTVHI1oUQPrW1SeV4bDhdUPIT3
         YnDY5dt/Uh8n4Ccmehfm9ZtidT412md0knypaJqzIbjV8UH5kuHdVbY78K6qHOlc4Vl/
         mjGPuayKCVrDg7fo+bfHc1ZVNNf/pajBy8Bv986yxgW2NCilY/WSYHSR6GjzTiJM/4NL
         o4CxzOliRearK/q8mYwyHO5811UAcgwsVnnMyeawhlwHvdM5WP2bHomXngdTAm2zkoE0
         DxPQ==
X-Forwarded-Encrypted: i=1; AL+hErEz2ZXC+engh2uAlTzkUt8m1bEtSZ5yU71xT7maNYaMGJG9Mx3tly0xE2tNc9RB72aCntwXMcCR4Fs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3Hu2aWrIPcjIOTV44LdrThVzEXnpPwlSP1wlKAeSyQzcjGsgR
	IaCma5yXFwvDSPiwGOgqB+LmLG3RrH+b+9DgEAdtCDcg4YRXKnIIWBN7a6RUbHxTwgGE5qYyXoS
	dx4hpmavvLf9kHCNLcJRbrr4j0aA3fq+Q7YYLRLsuzJ5m67udTvJvhlb/FU8w3bg=
X-Gm-Gg: AZFdTZdj8oC4sopAeMBPSG/mmxGa7L4bTfdL5Lpn5DFy25n4c3xiA6PBeD5owx7NESv
	tKzEE3HkN+nE8AnHHdR4SrtepqYUNF8aqEaglm47kQ7WuTMbulrOy/WyfgNXl7M7QqMcT+Iuq8u
	s0SwwFDWXTQqX1RqUd2dS1vEveFIaQIXT1FDUqeBVcZRnpiuPmwCk8JrdToEIQy4hk3H3l7Rchd
	0a/wOrRwPz150o82WHHTt68AAsHcvB4Eb4W1OiMqG0TDmgb/ug2hKw6MWHwpIruDtbUvJ9xypwG
	VuAqNFRwKg3HThXjXaP73Fwsqh8EoT46JNULBAGBD2smwWHZQ3HPlsrPD97uN6Q64Zh3wUtHwq2
	fz6sqb75s0ITci/mviCnQ8+MF8j741TeiW691VJk+A5nwxFrOcUKUf3fKWJJcU03mJhQkZZvRb2
	dsLCuDeDHlWxQTTIhJ
X-Received: by 2002:a17:903:1b2b:b0:2ed:2475:e413 with SMTP id d9443c01a7336-2f548fe98admr47116255ad.74.1797600797188;
        Fri, 18 Dec 2026 05:33:17 -0800 (PST)
X-Received: by 2002:a17:903:1b2b:b0:2ed:2475:e413 with SMTP id d9443c01a7336-2f548fe98admr47115835ad.74.1797600796640;
        Fri, 18 Dec 2026 05:33:16 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e50sm97587775ad.26.2026.12.18.05.33.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:33:16 -0800 (PST)
Message-ID: <84a7c06c-843b-4912-9ca7-71d1b47553c2@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 19:03:11 +0530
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
To: jiangtianyou189@gmail.com, jingoohan1@gmail.com, lpieralisi@kernel.org,
        kwilczynski@kernel.org, bhelgaas@google.com, mani@kernel.org
Cc: linux-kernel@vger.kernel.org, robh@kernel.org, rathodpriyank@google.com,
        linux-pci@vger.kernel.org
References: <20261218-pci-dwc-iatu-all-ones-v3-1-25fb839144da@gmail.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261218-pci-dwc-iatu-all-ones-v3-1-25fb839144da@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX8XbsmAMiZWoZ
 PtCj+BHEieHJoeJCIoGpPdx/mrJLXqRz6Gz2WIjWIoqJ4YqHJVVOvVmcn3aN15jqwJs2HpMmkEx
 ErG44pyjg0LrcYOR23TQ1gr/XtlFRy0NmnfT3E6lJhJWeIAzg2abjkzKBRI4Ba/zlAOYZ3K320N
 CRvQ3nX0i+c4sYJ4JO0OG1zUjE8NpwviZywUrOtAE9vmmzYBsdkrFeLGulqb2lMI3ZBTt6t9p17
 hQjWKDbtLUA+eZS4lW8TdLbSlOYuBzQSQ6oxviklT6juU2TKuHU3pV8p0h5KjbqLCndSrKwuWeB
 rtWknFpbXpTAy/n8yYFtaF1c/qtMJ0BO/J1EzQZi89agjJ8U3tNgmxCrDF7O+RpbB1+ZNyQP7+P
 59YwGtAVtagbdYSdHQycY516a26ZGWcw/a2BZO82/KuAnvM/xhnu1bkMc4g1PQYDzvfJkMTAY04
 NZedbce3TdQJdS+HdVw==
X-Proofpoint-ORIG-GUID: OWZOuIW4Zdylr540kosiHwPU5SkV1y8e
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b25361e cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=1XWaLZrsAAAA:8 a=u7ov4vX-P6fp6o6VYvgA:9
 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX9cxqcEuqayBE
 KtLtjwPJF416dVrwmtCHNfUWEjU7OGNDI+md/Wpf/N/m99fVpZQmqnfP7aKumAHAjn5n3yr/4V+
 JSetXSvO0eHnLn7h0kY68j3dM/MQWZ8=
X-Proofpoint-GUID: OWZOuIW4Zdylr540kosiHwPU5SkV1y8e
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180053



On 12/18/2026 6:05 PM, Jiang Tianyou via B4 Relay wrote:
> From: Jiang Tianyou <jiangtianyou189@gmail.com>
>
> dw_pcie_prog_outbound_atu(), dw_pcie_prog_inbound_atu(), and
> dw_pcie_prog_ep_inbound_atu() all poll ATU_REGION_CTRL2 and return success
> as soon as (val & ATU_ENABLE) is non-zero.
>
> If the DBI or iATU register space is inaccessible (for example when the
> controller clock/power is gated or an aborted read returns 0xffffffff),
> U32_MAX has BIT(31) set, so (val & ATU_ENABLE) evaluates to true and
> callers proceed with accesses through an unconfigured ATU. Without this
> check, downstream config accesses may not fail immediately and instead
> stall until a controller completion timeout occurs (microseconds to
> milliseconds depending on the controller).
>
> Factor out a shared dw_pcie_wait_atu_enable() helper for the outbound and
> inbound polling loops, detect an all-ones readback, and fail with -EIO
> using ratelimited error logging so callers such as
> dw_pcie_other_conf_map_bus() do not flood the log on repeated config
> cycles.
>
> Fixes: e9be4d78618a ("PCI: dwc: designware: Test PCIE_ATU_ENABLE bit specifically")
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> Reviewed-by: Priyank Rathod <rathodpriyank@google.com>
> ---
> Changes in v3:
> - Clarify in the commit message that unconfigured ATU config accesses
>   stall until the controller completion timeout (us to ms).
> - Keep dev_err_ratelimited(): some DWC glue drivers (e.g. pci-exynos)
>   implement link_up() via vendor ELBI registers rather than DBI, and as
>   dw_pcie_other_conf_map_bus() notes, the dw_pcie_link_up() check is
>   racy by definition. Since an all-ones readback returns -EIO
Still there is no explanation why you will log floods, you might see atmost
one or two logs only, lets for current config access you will see all F's, but
for next transaction you will see link not up and atu setup itself will not be
called.

dw_pcie_link_up() is indeed racy that is why we are having this patch to address it, but I don't see why we will see flood of logs.

Let me know if I miss something here.

- Krishna Chaitanya.

>   immediately without the 45 ms retry delay, ratelimiting avoids log
>   floods on repeated accesses while behaving identically on a single error.
> - Add Reviewed-by from Priyank Rathod (code unchanged from v2).
> - Link to v2: https://lore.kernel.org/r/20261217-pci-dwc-iatu-all-ones-v2-1-ad1fc5db1d0d@gmail.com
>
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

