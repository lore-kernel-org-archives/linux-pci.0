Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483443;
	b=JujJE3cWWFIWa5Kef/egxWi0yTBk/Yq3RYZ2FoIk2Q1AvA4/2agudj1Nl0nO0G37FL27
	 HLX/Xj8orIbDmoB7T/Hcx+AUCRmaOYT0yv6F1GXH2vav6PXvWAcA5wql+BkBT0eEKlxZo
	 VFHW+CuXpBbn3ghRFE68/aIwzFry/wShobq+wfx2c9zRxirPBBbxT99lMSoev1nrvAEtg
	 imTtbV85lZ2varq+ZW2yt1EetWqiX3bdS6AJ4gsFjb5jG+h7C9HQhOv0wduXONA8OJYCA
	 qJSxo1ucRgOv/3Ed9Zdk1oJHyu3xn183EiEzcxq2v/DStDTRqeJETjptxHejtCz1toQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483443;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WgXT93svF5OPoA7czI1HgJtKfaIRc+lm9m0Be9pLRk4=;
	b=WR3yHQGq4ZSHrfO7HlcD8rLzpbK/UYaC7Dy7FTwsZA9Z9Z3sw6z0TFxNzNq76caBHyHB
	 2xwu47SbHoczgp/jDqo23zwBOO4V9hiKKpMcsQ1b4mADoe+/DAyzsjBJUyVcn7dMLkVZU
	 PEN2SPoE1FeM/jMKbNU7wjwuje6LgrNxtA2hxCdfch0nbfCGUw7YOy3R+4Q2CTjjl7DSe
	 /WZfEaSsGwhAVY0n5HJ3q6KM9XEZrymtUZdQ4uEeSZDZiYhXG8SZ1JjIwJ2rze0PyFy/o
	 UioQ2jL6+3Sxmf+F2pSJv74ZY7EnRZLr9zyEk+HkWBvQ1gc4mpkqNvtlPMygoryM0pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gJRCOD0r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aHKA38Cb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DEC8606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 04:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DEC8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gJRCOD0r;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aHKA38Cb
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bN5q1452030
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 04:57:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WgXT93svF5OPoA7czI1HgJtKfaIRc+lm9m0Be9pLRk4=; b=gJRCOD0rbWivvPOO
	k9UQ70BTXhw9opCzKO7C5aqjP/DFGWZUqtrBynzHxrysMZvo/jxDGMnrFGUqcsqS
	ACUh1HHn96be+lL4VhkvG/XXTNKFzMrZ5mrENb8Rie3iBrs1UdMX/VfLtdRVokPk
	6eCyD60Ic8Cm+zDzfR5zxA4ELdWsk1d1kr8dLNwJ1zxWRPOA79tR92PgwzVuibqG
	zL3nsL5hZIG5dQc6vGN9u8p/jMUj0qFeawk7hMew+ujufUkHjOiRjs2xeytp6kfX
	o9O5w2hXu/uGLBBQpC4b8+jmwyu0mvZExHecWXmpaVWFGnsDPEuTzaai0zyWKCn3
	2OAi5Q==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbjh05-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 04:57:21 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b60de2726bso440372a91.3
        for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 20:57:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797483441; x=1798088241; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WgXT93svF5OPoA7czI1HgJtKfaIRc+lm9m0Be9pLRk4=;
        b=aHKA38CbpMWqCDMrq4rP+U5fLw4i0Nrw1Op0oeAYV8/NRT12vNhdYCzKBfh0v9WvIj
         YrQYrKTr7bvYhVGGedaRDcUsYe4dTpggFxsfHJnFl0W8pS+ceLFRxK6ux9VKbFWgG+Zj
         DfdYVqenMgse4H0EOKV9XBH6n74X2jT8tNILYmHEAGiEPpUnZD/u2fE3to+WZT3W+Cal
         ea9S2+nW6s4DpjDkIHZpjJyLmZBUI4QN0OyfF8fr0Yv4Q6k+57n1uEzWhmArPQZRYnOK
         CGSn6rTMFuNrijJPPerr9EmEw3VfR8nM5GAK1zq2OEYqMAE6zenhIb2djw882W6y7ecv
         agdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483441; x=1798088241;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WgXT93svF5OPoA7czI1HgJtKfaIRc+lm9m0Be9pLRk4=;
        b=IZpQMFsnbFu04mMRVoCvGFVHfxxiGSNr7A5jmP49UzMFaWVL5/HldGaLS6jmWN9LJq
         GtFJ6valoyEOx/UrvTXQr/O8ielO8UzosLgTZ2OtZybtYG8bML7OQNQ96xVv5aQIWw+9
         qrkV3y4oa3grR16ugZOuSfpXxTbRceMUZF+0KNVphZrAQ4vqKxoQ1DmIKUW2gbF3UWjo
         o8dA41dDdp9kRu2Ore4KROgap+JkNJgSCq5h035tOKs7kiuA2hws0sQ9XU9FvaX9+A2y
         jlEonhJYmqrwmDBF4bcnMd1GqTaf6xwJdlITfykvIfluC4j2PuN8A4t7o/v7qVEDcJeh
         gvAw==
X-Gm-Message-State: AB4q+uFp6UMEepGRt8BKRlBtwCf59epwyCeFHzanJZglHmmQfholmBtX
	jn0EutKvGloiDc2qQkn4SjccHeCPeLs5RYM8bIOJ+NWWhSjPmQUjyeohNPVXyOg7yUH6YB+VI9a
	mV7d3GQgiiQFKmPLLHwY5ZscScEupGH1p04yzU8FqOehTC2+dhT2jJTeJnNMcK4HyIS++7XQ=
X-Gm-Gg: AZFdTZeyWXQGRGCEqVgbnM7D+1xqi9oyTw8UMxnkrNrlzyMum8ya8PhPJGb79OLrNH5
	y2Zu812N+JvKQSh2zMxb+6/XAZiJuI+txzQJ3xEE9mL9UI9yjoKxRw+nqWykdUsCAbaCee8gnRM
	D2uVDb/gFx1quBqcNMEFZFV8pEARGwjd9BhFLMODrK2EXbMWjnx5ireZvqPna1oLzy4bOB/8SLd
	CIuSv5rcoET+TX03d+5BrqblgwxQBX7D0UVp65mneQr/WqwJJvTVgr09tTZMLptF1S8YkMomIrY
	bd/mxkRO3AYFQMNL43zOWhAiXTUydKk1pZPuCrLz7xjOrnHO9vAv6V3q6PX0rJVZhKxURemfywq
	cgGVrJdOTeQXatgzLeEIoJq8kurtRo4p7oT6c0jyLFP/0/cbQFrXL9MpqNUuFh4xmarTVWLrGyG
	gZIsh43GV0+om9Hv7Rrw==
X-Received: by 2002:a17:90b:530b:b0:3ac:97bc:4c7b with SMTP id 98e67ed59e1d1-3b9701cd59fmr524803a91.14.1797483440863;
        Wed, 16 Dec 2026 20:57:20 -0800 (PST)
X-Received: by 2002:a17:90b:530b:b0:3ac:97bc:4c7b with SMTP id 98e67ed59e1d1-3b9701cd59fmr524780a91.14.1797483440243;
        Wed, 16 Dec 2026 20:57:20 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm7222540b3a.13.2026.12.16.20.57.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 20:57:19 -0800 (PST)
Message-ID: <b12e8475-026c-46ec-a26b-9f36d75ead07@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:27:16 +0530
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
Subject: Re: [PATCH] PCI: dw-rockchip: Configure RC port BDF from root bus
 number
To: Shawn Lin <shawn.lin@rock-chips.com>, Bjorn Helgaas
 <bhelgaas@google.com>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-rockchip@lists.infradead.org,
        Niklas Cassel <cassel@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Ja Mozart <zhangtao.ma@rock-chips.com>
References: <20261217040639.1249723-1-shawn.lin@rock-chips.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261217040639.1249723-1-shawn.lin@rock-chips.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: hrLukAyam5iEnrYKs_ADH77hSIqwsr7t
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxOSBTYWx0ZWRfX6C8Oi4caILS2
 L6nSa5qMLGGge0pjMgjZxuM8APSREpWtcUOoq+BpvNkS+4kYaKikRRW1CE8TRtFzAENpQVnMQPE
 S/EsfEOx1ojD0/yItNllCXRIs+FI+uM=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b236bb1 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=s8YR1HE3AAAA:8 a=KvFZ-hQxJ7E35-X7OrcA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=jGH_LyMDp9YhSvY-UuyI:22
X-Proofpoint-ORIG-GUID: hrLukAyam5iEnrYKs_ADH77hSIqwsr7t
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxOSBTYWx0ZWRfX6YDuXE4TqhXB
 kBJKmuDKBS3turQWtzSMtCJdG/QTnpOIT4AizicreZaeLWg/8Og0KexqJtBWjZpFd6twmGNLiwl
 rg5spBnfiLf2FLV4nIDPKZT2smgppf59ntPWfo3vUVDLBMRzg35S1zUCrYDMxs2uzHfB/1FPyIr
 SYpWCRpMjypGkuelc1giSqTmpujy2YepCf1vPCgKUC3/lU2K531kmtSuEb2443BA+GslaT75k73
 g8k3PGRcWE8ysdOtGXikr8wrk/ypOsTLj/BF45NAR40UwY35xJ/ZFUjXDCdHMcWskSpu9u2cVam
 nFeb39fzOSAC3EQT9dDBCJb1Cmf41eEj5TMW4u9kFcwCYNyvtMRUzluQmQfjx9bd1v2Odf81EGF
 Alh0RwhCCzR/vwgCRIS32l2hQXj9pOIcnpBFUqEYDWWo8B8GAwNDKJa0D8C8oYctvB8Yj9H+zqO
 LRwKVmRiA8JTZp0LRAQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170019



On 12/17/2026 9:36 AM, Shawn Lin wrote:
> According to the Synopsys DWC PCIe databook, section 3.1.1 "Bus and
> Device Number":
>
>   For Downstream Ports, you must configure the bus and device number
>   using the app_bus_num and app_dev_num input signals to set the bus
>   and device number respectively, in the Requester ID.  The
>   PL_APP_BUS_DEV_NUM_STATUS register reflects the value of the bus and
>   device number configured by your application.
>
> The RC port's Requester ID comes from PCIE_CLIENT_PORT_BDF (app_bus_dev
> and app_dev_num), which resets to bus 0 and device 0.  If the root bus
> is assigned a non-zero bus number, the port's Requester ID no longer
> matches the BDF of the root bus.
>
> Program PCIE_CLIENT_PORT_BDF with the root bus number taken from the
> DT bus-range resource and device number 0 before starting the link.
> The register's upper 16 bits are per-bit write enables, handled by
> FIELD_PREP_WM16().
>
> Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
> ---
>
>  drivers/pci/controller/dwc/pcie-dw-rockchip.c | 26 +++++++++++++++++++
>  1 file changed, 26 insertions(+)
>
> diff --git a/drivers/pci/controller/dwc/pcie-dw-rockchip.c b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> index a5364c51a526..03501a70750a 100644
> --- a/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> +++ b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> @@ -81,6 +81,11 @@
>  #define PCIE_CLIENT_MSG_GEN		0x34
>  #define  PME_TURN_OFF			FIELD_PREP_WM16(BIT(4), 1)
>  
> +/* Port Requester ID (BDF) Register */
> +#define PCIE_CLIENT_PORT_BDF		0x0280
> +#define  PCIE_CLIENT_BDF_BUS_MASK	GENMASK(15, 8)
> +#define  PCIE_CLIENT_BDF_DEV_MASK	GENMASK(7, 3)
> +
>  /* RASDES TBA information */
>  #define PCIE_CLIENT_CDM_RASDES_TBA_INFO_CMN	0x154
>  #define  PCIE_CLIENT_CDM_RASDES_TBA_L1_1	BIT(4)
> @@ -149,6 +154,17 @@ static void rockchip_pcie_writel_apb(struct rockchip_pcie *rockchip, u32 val,
>  	writel_relaxed(val, rockchip->apb_base + reg);
>  }
>  
> +static void rockchip_pcie_set_port_bdf(struct rockchip_pcie *rockchip,
> +				       u8 bus, u8 dev)
> +{
> +	u32 val;
> +
> +	val = FIELD_PREP_WM16(PCIE_CLIENT_BDF_BUS_MASK, bus) |
> +	      FIELD_PREP_WM16(PCIE_CLIENT_BDF_DEV_MASK, dev);
As you are hard cording dev to 0x0 always no need to have FIELD_PREP here.

- Krishna Chaitanya.
> +
> +	rockchip_pcie_writel_apb(rockchip, val, PCIE_CLIENT_PORT_BDF);
> +}
> +
>  static void rockchip_pcie_intx_handler(struct irq_desc *desc)
>  {
>  	struct irq_chip *chip = irq_desc_get_chip(desc);
> @@ -445,9 +461,19 @@ static void rockchip_pcie_stop_link(struct dw_pcie *pci)
>  static int rockchip_pcie_host_init(struct dw_pcie_rp *pp)
>  {
>  	struct dw_pcie *pci = to_dw_pcie_from_pp(pp);
> +	struct rockchip_pcie *rockchip = to_rockchip_pcie(pci);
> +	struct resource_entry *bus;
> +	u8 bus_num = 0;
>  
>  	pci->dbi_base2 = pci->dbi_base + PCIE_TYPE0_HDR_DBI2_OFFSET;
>  
> +	/* Configure the RC port Requester ID from the root bus number */
> +	bus = resource_list_first_type(&pp->bridge->windows, IORESOURCE_BUS);
> +	if (bus)
> +		bus_num = (u8)bus->res->start;
> +
> +	rockchip_pcie_set_port_bdf(rockchip, bus_num, 0);
> +
>  	rockchip_pcie_configure_l1ss(pci);
>  	rockchip_pcie_enable_l0s(pci);
>  	pp->bridge->reset_root_port = rockchip_pcie_rc_reset_root_port;

