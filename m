Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992050;
	b=DeERU3idLJ3xjDvKNP7dkQFBHwSywnyxOiQ7+BBEh0jyAdtEzdi+IkV9lRIqxwJYBnVI
	 XcfRx9Es1N7MksCUZmO7K3gzYC35tk9PUfImqQlvG+L/5yl3djkX3FH4FoOMUFTIwHBOD
	 YSDAOCC1ChjkDIV0IxbCHNqM4dLTOu0Z9tJoOdS0ubP/yNMy4I6n7J4/RpT3BCxJReTd6
	 yAsKwiLCgcOimz6dffCTb04eXembWA+NJDK2x/3x5KkWbuzYebLv+bNDHmrf/ywCXybIW
	 m8dySKQqSi1q/FA48T7yovSBWPnrUiRVKwu+eeYTGERdya5Lwy1bgaE0yxmSfEpyuoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992050;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=at9CUe+u8OiCuK9BPejBKJr+9LN/H+WLZI5QEv0W88k=;
	b=zY421eT7hfsH+A7/KuWMGY3ZSyi5sQv+9aG569X59skDBfNt//cauW8XZNlh9kJn5nAU
	 cFf/vx9XEsESgXMeYCvwek8kwIk+FK4lBcBMtn8CTK5ITgbApzTkJEk2re0RxgCg/Tb/U
	 owEJ8AbjGfI6sL1ZwBeqxcqVZnwQC9cjdULNBa2df+eKhBC4C95oSbsCNCkIWwm+RZiWZ
	 cmIm/yhVIzhMBrgt2PmgFOFdcPUn8qLmMyTl4DVFDzxOEamLf0yiXYagqu68+Z7J6s9I/
	 T68JznDXLS6xfHJyffU6HxsULTAkVC2rQJ6SVOira4uMZxmDeXjk1/0+KSYeVtCjxMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyX9BYSi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ATqN7rIl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BECD606A330
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 12:27:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BECD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyX9BYSi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ATqN7rIl
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pqjd904771
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 12:27:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	at9CUe+u8OiCuK9BPejBKJr+9LN/H+WLZI5QEv0W88k=; b=WyX9BYSiTM6WycuR
	tuM7BiaG6FTLmqwCB9Ki/3CJAGO9PccPhl8MgU4AmHZ3nn+qpA3wOXaHS8sa+V6K
	d7CZzIcvoZlsqSbQ/PCDTWNCBVVuU0yvks6MU3RmjC5zE8u3y3GnftuZVaA5TgiZ
	gvzg3y36SiM7nwmtEBxCqwURQHvfUIm647+gzhhK2FpmuOUV5YTylcpLLU4/xeti
	d/87cw8pBgfwCzK/iMGK6zSKpyFl/nxzTsnbP9nDSfs44D+8n62TlXM5InAktGl8
	XZUvesbnGuBoB6EWvrKq4vmLxXKSiom207l17RGnWWg/zeDZy1zzc+7zP3w5fu2G
	8A7s6w==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpace6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 12:27:28 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d2d54356fso2503381cf.1
        for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 04:27:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796992047; x=1797596847; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=at9CUe+u8OiCuK9BPejBKJr+9LN/H+WLZI5QEv0W88k=;
        b=ATqN7rIlBVYhMsVGwzMj24s4+Ws9g8d90XgrsqxDll0etFEI/DvIrohrDQsTUrcM4N
         LIBmW63EL3f7+KPklbBvNM9JnU/iNxtebXrhvejIMc3J2zBuleonkX0yVNlP+6Vfj99/
         zxrn2nBReSTL/iCmXrk+xWN/dNNh6jCe3+pJNRSk3pUZCKhC4sw+BeI6RniaB1BXpZC3
         h7IVNpxGfOPj4qEEQsV1V5wCfn0FRta1QzCPxAz+B3DtqTOr502vhRaVbsLvd7MFAlKh
         6zcOOtLD+CErjRedtDD/9614Bm3kE/C4qRtof5FoP5+lKnCNyB74exlxbzhCtcKKjMfm
         IJcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992047; x=1797596847;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=at9CUe+u8OiCuK9BPejBKJr+9LN/H+WLZI5QEv0W88k=;
        b=aIZvMNCtx/FJtZRBZ388Se//RpdW4cqH7KVI+7AKfBH/VtaFCT32PyT0Wcse9ZXW5B
         CrORIAG+6zo4isasDtRE+ORrrDTe1Xh/5DjCB0+07l8eFxdVFRBNos4WlMk1cUFG9bu6
         ZhNtdWk2CwVupnuCaq+j3ARZFb+P1PPdhW56e1e54d0U/fRGEDmUmmwTUEjXDGwksVy3
         Nkh/5xKOUX9dIT05ywTb/Q/ynQdrDee5Ll6Dkaa4sEZosFji7C7gcXXSLuD9zak2+yqL
         Ujtz74ZrVr/HrBKZwijd2myMQ+XRNAnp6Xt95fyfiMPBXdFVxTfmU7c9ikbROw27LIu+
         UTTg==
X-Forwarded-Encrypted: i=1; AL+hErHceXBkrBlUORMLGOxn27PlrWa+sfQtSBqhUtpjnTxRMj6crYn+I70eK0tVlgc2pfFsZqyPJ5yvb58=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bD/YQ9xTtqMguE5KsUcS2Dm00HAsjlxYObU8u3iGR5l5fZf8n
	q0e27IBYXoHy/rHV9YqOLInXRj/xepU7sqLvEGeZyXi7QRrDqTsYTxRriuqR9CGsg9OE7PpzDXP
	tXBUkOEnwqHylhqmBMYhiZIDZXLDwQEPNukaYEyWP8NkzLFpzhUqtG6O941B1wkQ=
X-Gm-Gg: AZFdTZcm3wlTklQu22/d1GwqAXJRVElHBRH0qT/6RSmhAlU3Oh2PyMFlulq5RN0e0hk
	UbLdSgNdYLxvVPF/mkTnqZBgVqOKlaiYTdGtiqnWJ3ZNfdWoki1fzPMvEyt7XCAODuO7Bv0v50E
	DiGp3tlx8jqzLo2/AB8u6pA0Vq4RJEhtyie6tH42wPM40mVwt8jpHSTn02I0yrL/sxJbzKmnPxr
	NqcjAqji62Dc4H+S81kzi0WU4EsqAm47gQ/LvOJOIMsKBVp9nHPCYnywPepRyL/jEg1TgQix4Ym
	zIrtGBf5pevRS0jc1G7oBiy0MEeusA8lx+YipQUuwOwJ68xGy5QISB7hJba/M2mPmrEygP5vk/R
	a4a/GTEsHnd5Cx3MrebZ5mftY86wS8IbFGOBAZX3y3oTwWNAxQ+Kao8r5i1L+P4nvea/C0wA=
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr13384991cf.1.1796992046826;
        Fri, 11 Dec 2026 04:27:26 -0800 (PST)
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr13384331cf.1.1796992046385;
        Fri, 11 Dec 2026 04:27:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c160a381d9sm655832a12.24.2026.12.11.04.27.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:27:24 -0800 (PST)
Message-ID: <50e5404a-38db-46bb-9ccb-314abe15d3a8@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 13:27:20 +0100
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
Subject: Re: [PATCH v2 1/9] clk: qcom: gdsc: Use GenPD hwmode to keep GDSC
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
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-1-9d9ef2e48434@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-1-9d9ef2e48434@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0OSBTYWx0ZWRfX/rf2oCXn3Lwc
 Oc2E8mPLgep8sQ4aU2hTkVur/CBeWXj1zpbP2yH9Ih/zFul5KoRoM0PfpmgPOtxjYa66GgOf13Y
 31KYD30pbdkCBolrMbjQoziqBtkEQBk=
X-Proofpoint-GUID: 85GN_gE7Swmra26DIQ_Qy_I4n6fSUjqm
X-Proofpoint-ORIG-GUID: 85GN_gE7Swmra26DIQ_Qy_I4n6fSUjqm
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bec30 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=MjB6iF4OtMoVdDMQ9_EA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0OSBTYWx0ZWRfXxJyWodKMC4i7
 jpKepMVjLdcFg3PM+TRgttz56ZeSv4cmjKEqq70A5/lPPJNIuLhVrxirQQC7xlVhBXxu9/BDrHF
 yvtyuFB4fYCheDmRIX4tVzmROvZ+igW573aAtDYVqz71+ACSFUUMsIQDUTzhuOQohtFsAlHrA+9
 fMdaJlysKbqvzi78zsfhE7l44o7ba2ighVkuVQ22DqUDCDxklP8lifTBV6rDNoADC8rmpocGNkA
 rKVxIf51udqvZXTydjltiO7MffELTcFtECudxnsmlQLyRW+bPTZZfIXkRe+pjT9WB5D3DcEQ4M8
 SsVTvbyUVgTVAKEb1gGpO8T0sd3Y5iy9qBHjeQ8fBUI+MwaOrggCJViXK02Ie2O7SVWwGd7xAlh
 EaNFAQMoyRzBz7TFabaXEv2vZz205RmnXKOID8KwRA3mdF5wduSQRG1/waQDyLsjlkPmO0f6njV
 5+DCGz5gn6OFJqF30rA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110049

On 12/8/26 4:45 AM, Jagadeesh Kona wrote:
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
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
