Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985118;
	b=naFo9ARHJ61utemScr1mHqFZNxy4CAutII2bWBrCYRCpT3Ame+J1ngVRbT4e+Ze+Dvew
	 pJ7wnkfNlDTMTb+Zjbayus7I1+GR8A4el80jn/4W020bzviHQlP0SFBWtv4awFLicu9zl
	 wGZcMVpClygNzU7EMtsqYgti2vmai1OEyy1SXfLimTXPf7m6kqCJi4iCiChMIPmqDOJth
	 E4BF4YBe0i8mbRoOmNir8KOcmKHttAbpUbqhsSdXpGjLecCnsO3Bc3l6EeJ745m4sZQyi
	 LwCMZ3nqb9LvdZCExm969jBxzeLprvvkNWKk4JWvPpXDZPpyP7yayfYJRmLgMXRcpOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985118;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k/qZ6w2f331snKy0HVBM5bL/l6mId00Vu1bEE9aGYvM=;
	b=zkgmQdi6y14DccccTwyPYo/G5CzuvUII6ccpv3f8EpuIRrnbc3yLAvSk8+tCmyNwFxon
	 h3HnCJzEgSQdBzFBeL8I58J1DuQQHL1Qh/7WFrQzhCCXLvG9U3NYqjB6gqiaRO9vYh018
	 gOIRAbYMCni71viGGjmTcbdABRGiHkLpheaMYeWD3opDaKyQ3yxS9vBhN7eAZqTkQpQT5
	 LAJHiFFDUABJqtJEkruh4yFZxcvYcvzaslO1vdKXlYWbsQEL91GqNiGI7+DnoNPFFiQT9
	 VM29FxpcWfRpcjM2iXIOYI8B+fmOhl/s6v7jNeUBXbOCE1meKFnHCF8SHMjf6kPm7ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BE7r+ZSg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DZpIkTqZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C56606A329
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 10:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82C56606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BE7r+ZSg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DZpIkTqZ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p55V1483862
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 10:31:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k/qZ6w2f331snKy0HVBM5bL/l6mId00Vu1bEE9aGYvM=; b=BE7r+ZSgfGQF/6gf
	nQ3XH0DdopR3KEDeG1BJQlh/OBuSE/ZIvhub/hCDU51+amBjsz5lSNwBBv8b/fCp
	vqlKAMYU0i/T20Ke3Q7OxHTpUVchJtv39oHr03N/Rsx/rF4QMq+lbDPWmbzE2esE
	7LRoNbdSAgfCrtmQlbXDkWLe6Qaf1xxtb27cSJIkZbAbNZknAVzKndOW+KijFok3
	NpjhwaanLjHiIv8nOp5stjLDubf8bzIT6B0bftrz8uV9OkZS6SRgL14LpV/NcNGs
	T44qC3kMnmENSET9l2i88jUEydBrUXjuxo7sP/ldbubA89VZrq+f5NlkwdJ7rhGL
	/QaS+w==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukgvc7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 10:31:56 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e7c8ba388so2397171cf.0
        for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 02:31:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985116; x=1797589916; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k/qZ6w2f331snKy0HVBM5bL/l6mId00Vu1bEE9aGYvM=;
        b=DZpIkTqZ1fZx19Js07W7Vrt8bWxMDS5pOAzX/0xz+f1gZKheZ/+QV6Gz1SBooSe2LA
         9DjiZ3TX4JURY2aDmF7Beg70vfOQzwoxCsUvJ32nwLYazP4xsov+MQrLc9ZY3jT+uDkJ
         HloEANXdJ4ua7I4SYLPyFDRD41J9J/GshKPHCh7O4hevMNuhrXMi9/1lJdW1bUECC2pA
         TwWNGFCC9KLRLEX7k1HoSc7XAmFbz2QhGra8cGCqoPHXDki7KKj9INpqndOIvMqj9/35
         LbKLCDaWb0CXtXgSrk+nYVsiNoCbGpCIyfIgLBIkEg2j4pvxR0C+5+J7CWNIzwSYq7aF
         onSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985116; x=1797589916;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k/qZ6w2f331snKy0HVBM5bL/l6mId00Vu1bEE9aGYvM=;
        b=Lwdz+2MhU6x+oRwRPwRbCnldA/VmuI9Vo8U9iwDUKEE+vWFAP86ARMxmE6zwYXuun7
         OEeUK10smQhYptmi4lJTzXLdRNzxL4umpXsTuVthqkn7bPk7kScBDaQ1IeaGmPqHS1ae
         KUuh/O8QUwm1w89ZbiuSc0ZGfc/WQtvAXEoK1gaPCUM0fgJmKSSUltUcDZkSYiGK6x1p
         k3DVtuK3exSIpBRDy5odgx6kG5lirQT5KZQyerlRhU2yBxF2Dkt9vseegg2MtFL7h6ER
         F6x/3iTPrWLWbajM+ozB3F/AcNYFJrkvx66csO39PPCWHksTKWTVVJsp5aRe4FbSvBBK
         vq5g==
X-Forwarded-Encrypted: i=1; AL+hErFHiRlrj7J6OlXs+ikNa5tm3ofuIHXLGW20TLzLBZAYHIFUbNRZJi4puIVRgfa7NZCKEtIm7NIsOio=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Nkfdzl29BheI/ulo+UvQOCAtrM+PQmcVqbTVxKFrnvVMonNaW
	NpkAVRugBvYSkq+nN4+BuT5xtd1bUmHhlbJeV2j/ky5klR55yvOXAUk0DqiuLQmsBJsyzmkkgS0
	r0rBfcMLVi2iC1/BD0Z5tYsBhRUiOmNqgOMFfohxVzlK2FcKOpelyGHDeHpMZztjsNskYHLE=
X-Gm-Gg: AZFdTZePVrkuTPXL0NWTw40BTr7X8zllyqsX1TwEaDq58GQQiGjxSmzKOoAOgKTdnKI
	ka50i56CbTffoHZ+GjeDq2iCyO9f7GjLX9HgbDwu0AnpKJq9bWgGAkRp/iFxS5fGtqUWQGX8t0P
	YJ4AoTyLXheABTnX3Vfnxxk6oWkfw7+yRtYxVMr0nsnIDM//0cQn3QR+wZKc1lBRYo5Cc6qalvZ
	x6JcYySgu/MQ7cGUIxXDEK9gofeIq9oDN4la88j2vBN5iyrATGJo5QcpZm8Hw3WOxz3MK524e6g
	u1TrIWXh9G5JDZaz3ir1Fu3KHyZ7DrQNKtLd4YjW5+Wtzq5dh/9CARcKzNx+JhTujLfgAG/1oF3
	nbIFXXO6SPpykjxCQB65U1F0DlclJ/STWXdvXN/Q7whPvoySX2dFQbHmapOrkG8WuYIAlDs4=
X-Received: by 2002:a05:622a:1f91:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e9fcee4admr11950401cf.3.1796985115638;
        Fri, 11 Dec 2026 02:31:55 -0800 (PST)
X-Received: by 2002:a05:622a:1f91:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e9fcee4admr11950101cf.3.1796985115204;
        Fri, 11 Dec 2026 02:31:55 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15fda1d28sm624404a12.13.2026.12.11.02.31.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:31:54 -0800 (PST)
Message-ID: <47579ba0-0048-4549-822d-688b9a8da106@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:31:48 +0100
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
Subject: Re: [PATCH RFC 2/7] bus: mhi: host: pci_generic: add a DT-selected
 flashless SDX55M profile
To: me@dawidwrobel.com, Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Abel Vesa <abelvesa@kernel.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Kishore Batta <kishore.batta@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Johan Hovold <johan@kernel.org>,
        Chris Lew <christopher.lew@oss.qualcomm.com>,
        Daniel J Blueman <daniel@quora.org>,
        Sergey Ryazanov
 <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211-work-sdx55m-rfc-b4-v1-0-760486466777@dawidwrobel.com>
 <20261211-work-sdx55m-rfc-b4-v1-2-760486466777@dawidwrobel.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-work-sdx55m-rfc-b4-v1-2-760486466777@dawidwrobel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: dcSENh7GHrbCmgttkBR-y1RF0CoAvf4T
X-Proofpoint-ORIG-GUID: dcSENh7GHrbCmgttkBR-y1RF0CoAvf4T
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX2j6ITEIhW6Ye
 WTGtusm9EA0z3uEf2X6G8j0MYO90P71KmLm9uZ3Q2iaPMB2frNj5rMhuss3ceUdeAuQzIDfe7hA
 UL4yo+Xtu1WewJtImYQHSi1Faq55g5dH5jNsGkP9Oe2Juo7tWbvME7SC4s8CMDYKHU/2uU8GW1t
 SIx+w8wWDluEWOAn2ZUEfR2oMhNdyNe++GNnvqiQEI78lhpM/FFUV5oJ7KOccThBdI0nkiQLJnt
 ob1WzB5WC7cEyRvn57YnzSuPksSPY3Hx3xVsLJNFQ5OisYCQvMvtNkbfcLuOKWlJh/uQ30cihpN
 8A01yo23gDJtg98EYhZj3sLPQ/VuRVGlVhMZO3SLZk1hTm2/rMJFc2XSEGDvDbrYancvazcM27g
 1m7b6wlMb0H1312BqU8DPCbCkvwBEd/CkJZkCH5adnv0mdtlkfW9vrwnrlU8X+U8odWXAB/Re9g
 TKRVqnOQdxW5KaO1xDg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfXzG7Tbr/EJus/
 DxfUx9Km36cfhlsuQI0Bsufn40tdGvnSpZD/oXkjaRA/9OPG23R3Xxl00WBb3L7bgDALpoS+JgU
 df5rsn+fa9gxwJ9JoQJwV6StbMlQilk=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bd11c cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=br21HGidAAAA:8 a=ALsuQThUxScZ7_nNM8IA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=rq5_1Q1BYlbxkLLkNd_B:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110041

On 12/11/26 2:51 AM, Dawid Wróbel via B4 Relay wrote:
> From: Dawid Wróbel <me@dawidwrobel.com>
> 
> Embedded SDX55M modems without flash of their own boot from the host:
> MHI pushes sbl1 over BHI, and SBL then requests the rest of the boot
> chain from the host over Sahara on channels 2/3. These modems report
> the same PCI IDs, including the subsystem pair 17cb:0306/17cb:010c, as
> the on-board SDX55 of the SC8280XP CRD, which boots from its own flash,
> so the PCI ID table alone cannot tell them apart.

Can we not discern them by the fact that the flashless one requests
more images then? (i.e. runtime detection, no dt flag)

Konrad
