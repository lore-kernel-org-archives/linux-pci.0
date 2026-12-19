Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646131;
	b=fEo1fXIyq0XI5vd+Gt7QqFjlig0zvvCzFpEoaZgusEZRaE/VsNjSG9I3cg54WPPJdEmP
	 Ktk1qV7mUWfclF7p8nH+lFHu90RS8rSl5Z1KPv2j3JDjRDtIXwK4IpuqssYcwNtxEyRpF
	 oUg8JDOBbtzCGHLuQoJccOqOk3Cuju5YxxjlyAe+S05ziNRj4VmCrJLvAZOiRrzNvgv4U
	 hRHf72XMqy76+2TqfWpEqPvatfJhH3jXckWfBi/ALcu8sR7nzjIrZMNTgBTLouf+yoxjY
	 D/WFFmtVHJprErRrlP0AFYCY9HUKJT7eDrgHf9xnYgwZRK5WphhYb2x/iSMEuDoadWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646131;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+2FGKPi2Y3+3tELGLyKguoRKK54knUyg7XCQz04nlPc=;
	b=uYNwiIeMRUREFyTGnOtuVdnnGWrdtH4mJHt7QZqLfLbrT7C5QnM/XqWs5pnjs2ilezaP
	 3XQa94nLmdWhAlBmrpAajKbsnJWw8DbhYi4qaRzOELTRRp/cdBnyfjfeQJtakRATu4Ht8
	 PeYJPUSxb02t2SlqIveiEJ48OeYh4CGn5h8Gw9VmxUM2svRt/snOfz6kBXo52axknI/5P
	 fdM+Rw4mYKyI527A3EWV/yV85SDh66XEScFZDphxNXaNfNfnGigGM/xuto8Nokll+Br8r
	 YPEfP9Yx+Y7mAAV8XzgEmUiTYFsMkkm57QORfyrVKMbkUNydpAt8iiyUY1xcRMVxvGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QreJOpeb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N17KUNJ0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B71B3606A331
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 02:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B71B3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QreJOpeb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N17KUNJ0
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQxYk4053282
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 02:08:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+2FGKPi2Y3+3tELGLyKguoRKK54knUyg7XCQz04nlPc=; b=QreJOpebm3SwmHMC
	p1twLO0ofZdn7QiFg1ur63WaTq78wDczOg/fCUEC8UnfC0QqJA20GfMaxY1wecZ1
	3LIeIsezRKo6CdcO4b030eUp2KmsIZdr3qWVTMLsfjAEyQbAxxle0Xs/rXq/BgYX
	8lwbgAHTqMzHfao8ORevYhohiWi6DzeQwQrsU8ny6ieMowhnB8XAOwfVKrDihcYs
	a1Z/d9BI3oVleps9bv12dDwM0DX+CmwZq1pM22QjpGkISa1tWHcc/omhweViJ5TM
	iOHk7OCeXr43w59QWDfaFSezMazp5gBW7sOUNKFaQXkXUgZD360v6OWxVIrz2nyj
	4XjMgw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4rs1f5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 02:08:49 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-383ec96a7deso3449163eec.1
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 18:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646129; x=1798250929; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+2FGKPi2Y3+3tELGLyKguoRKK54knUyg7XCQz04nlPc=;
        b=N17KUNJ0YccKGSwCpJTnnE54KeIBfVXm3LH8i+EFjgFD4ycRNG8kPt9P7cHU23mkEM
         0J584IOVrWYby5wRAg/x6LHT1UfQj4gOhlYvJ41YizkEPP7xX0lBczpZar76wfkkr9Oy
         IcSvvf59IU1E+EpQB41ymnFdI7ZmUv6dGeI09sCZHCPt99YA1NAakAGLcSWKs9myCauU
         mtomKDkT21SpICh9MXvcMRlo5L/nrifn0OJ8BM99aPRmC2G5faI7bNRlEe7CzrzIUsIj
         5Xrgmq8Rj48HUD3WVdOGHHA2kGyq0783hfmfFQvcoVUp4D0jWyAaYRj8A7KmRduQxbPp
         u0ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646129; x=1798250929;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+2FGKPi2Y3+3tELGLyKguoRKK54knUyg7XCQz04nlPc=;
        b=VuDUQFmBOuGRGhRFPW2mnc8Mpz2fFakZvnnFNYSPbiLhe3ixM7lZVQQxNX2x1K2ffe
         W45WpP2K8k8d4M6xZOzCJgA2K7yg4w9oAM3RtFtFdrQW+d/6hdl3DF0EMRQZLCpZOWKd
         hiemWEMkJXnxxnBikvRA/Prjl/JJum58RvG3z+ZDsoLWS7+XtA1hVuP5zGWLqiKSHH5F
         tsjW9tQjgwr/R1l3qF5ehs6Plgh5MnacfmZQo3BrHdYG2TDCgsDIzQ7VdagZ5nwNBIzh
         dKtVAh/EUdSGhD3D1uPfYgFyFSwVkcSnFa+M95t1k5iDg+nm3dy0wbPskymAKDIAcZ2G
         gofg==
X-Gm-Message-State: AB4q+uEf2eHVZI1/dFuowq8K9Uz/zNZIk8fm23a7SoSX7GVd1bkKq2EH
	Ltb5l4zDlVGpcLHcVBkvi76t20tqJzsZ2+m+otlX0xuzx1/BcX0vmfnq90rz50IHDSGNDeRO+Ct
	iwx+sp+8pc4EAoxHgG5xZJ81gRHN9DYn99/V4/yXFQo0gabFS2PEOdU5Zp/GiLIs=
X-Gm-Gg: AZFdTZcHi4Qk/w/e+uEXROfpCS0u5GzBXr5xWj8juCbwVZCkR5hU3Ug0tosZ5iwsFRR
	ayC4s14Q4vB3oiWtdU4srErB4BF94c+JOFiFP2QPckJ1jNG/OuqxE/GVtkFwqz6WE1lTRfgpbeN
	j7xRd2si+aCKJ9QrITUOv/ZoOxlYDDgLmtoAz3hNndWOZEZkqTxT9ntFTY3vJu/edXb2+PGlgXp
	bJID3Bfv4Utn5UemgYhNowEM61kCTRmKsiqSWINUmfyrgXr7xfYcDlHA6FLhno6hA5AnpY7FO/F
	uw6+cbJ+RadDoDUJguyyHpVa5z+5It6PfHhCHtsVFOFfuBREbym7umTiH9mDpCqKGzCBDZUjqLT
	I41qxHTP44f1xqTMTlvTmjfix4O8xFZu8o1M3vGlGp1P51Ts7dZTweNubg8M/VTESwOdkpA+Klb
	+3km4CKgJJS8ZI3uKVnQ==
X-Received: by 2002:a05:7301:5791:b0:38a:5ac0:89d3 with SMTP id 5a478bee46e88-38a9cf5b131mr200293eec.9.1797646128690;
        Fri, 18 Dec 2026 18:08:48 -0800 (PST)
X-Received: by 2002:a05:7301:5791:b0:38a:5ac0:89d3 with SMTP id 5a478bee46e88-38a9cf5b131mr200246eec.9.1797646128074;
        Fri, 18 Dec 2026 18:08:48 -0800 (PST)
Received: from [192.168.29.63] ([49.43.224.130])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea2bcsm1156287eec.3.2026.12.18.18.08.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 18:08:47 -0800 (PST)
Message-ID: <f5673cc3-dd96-4bc4-a0ba-99a63e84fdb0@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:38:39 +0530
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
Subject: Re: [PATCH v6 6/7] wifi: ath12k: Add support for MHI bandwidth
 scaling
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Jingoo Han <jingoohan1@gmail.com>,
        Lorenzo Pieralisi
 <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@bgdev.pl>,
        Manivannan Sadhasivam <mani@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        qiang.yu@oss.qualcomm.com
References: <20261119-bwscale-v6-0-9a9a715fcb46@oss.qualcomm.com>
 <20261119-bwscale-v6-6-9a9a715fcb46@oss.qualcomm.com>
 <b777e26d-98a1-4cef-96f6-cdab7918a1cc@oss.qualcomm.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <b777e26d-98a1-4cef-96f6-cdab7918a1cc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: jqGmlAgoP09M1WYyqGGUIrbFkUm1gSSd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX7B9LY1zpNjoe
 ASj6ez7AIKIRJINjvtexSOazZUipZIbk77HFkJn0pvHZxdXjj/L8ZtFzl9OJyXBdxkWm2EO0RGR
 AI/03Ul8WK4qO862OlMZ5SPKKRwS5PybGxgIXcnoPZ2bV3o9mPZMEnN2HmC6GR8UfgkjzHaGj/i
 gmXRBHUyES1bSdJ6GslAm4Msa3rxV0QsKcWIEUxQ11Jx6rAq4VFqb7qO6s6mdRdyOqjvECKDdrb
 /vHlUoBJ6/8nzZJhB4cqGz+iEE0oyW2i1w2VzjsonXGHBKsVwv5KLkYqNDvzwp7FMqc0MUQtiGH
 2zn9XHBxNaNvVilgIW3MZJCdzIg65wddx/YJXN+gG4jBDfz7Z/jJKwNbFDIQkWUSOusfa/t5LNO
 ur6I+i69NAwO1zkPt88htmSHofKdYTcUzT1bpeO/ALau3s+ZSqUXX9wuLSVcG4fGtU4rIfhxBp6
 O8i4SuZz5zJcxMzOltQ==
X-Authority-Analysis: v=2.4 cv=H9ZOUOYi c=1 sm=1 tr=0 ts=6b25e731 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=W8FUdM7S2ihg1w7pWsVfVA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=592zgw9_dL0iBQcN60QA:9 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: jqGmlAgoP09M1WYyqGGUIrbFkUm1gSSd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfXxSz2hhlO2KIw
 ZqtRSzvIml6WQQnUfJpu5q+LV2Ug3qH+TTXquJJKL5lCl8ECowqeq4H/0d6ICR9wLDIAgCo3Z3l
 s/ST66YLEWHY6pbIbj65y1YxGD8MnZc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008



On 11/23/2026 9:02 PM, Konrad Dybcio wrote:
> On 11/19/26 1:56 PM, Krishna Chaitanya Chundru wrote:
>> Add support for MHI bandwidth scaling, which reduces power consumption
>> if WLAN operates with lower bandwidth. This is only enabled for WCN7850.
> Curiosity, not necessarily a blocker - do other ath12k chips also support
> it?
It supports, we didn't enable it because we didn't test them.

- Krishna Chaitanya.
> Konrad

