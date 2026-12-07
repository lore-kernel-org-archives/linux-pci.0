Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673409;
	b=3MHqnA++TDr+9LiPZUeuFKa+Fl4p8uOyL4Falj/XPKO43tXFVbJLTZDlqelLGq2T/wNa
	 31veMkL5WxaKnNI8/BUINIw9C+A6kS1N+uZ2z2ruUU0eIgoHHJZVpLkW3SW3RruOEpYB+
	 mGYuY7nSzWlcOHxYef54ZYpFLowSKNfxfgCKO0azA9K4+5DQ2CdY5f2C+rxyIcqsaQeat
	 IOIydm+wqRHwiVPIhV6R6cFU05dYmxc6yaAX5m7tCsyBPtFlP0jG/dU/tzJjSv8MbGSH5
	 kFoAkJBMhyGAQtLnhiZG/push9Mz+LEOJPomUolalk9z4bXgcs5vkBWUvohl/wj/Iaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673409;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zrtgXr1KswAdshzQMSSToYbQNsecbzNbZkV8O3c7DuM=;
	b=01l+fQpm7hkmbpiateVa/JWVryJE2mHHllxUHv96iUFucdVxu6JVTVD6A1r/BteBqrXD
	 ffYKim1/35RUiAuF4ItPrULPpds2XzK5NYwSz/w/a4CtU4hiXnp1lPbjMiXJ8jHkamEun
	 DPSAptKjcmlpKQNsp+kxrQiaA8wN2DXKU+hGzunqrKQP5iGelb9k/J3dD3YNo98lPcQ+D
	 362puNqyltJdynOdk0ZDYIlzNohoNit3ZI3N6pGLZqaVyMo3tfH8ZYcRuMZ9bTLW2Zn8L
	 MUKVNNlVXSxKc4pcFsVQ7/pBEYeMaA6wj0JXqfKIFnyGFQE8WDaZFZ4lY+ei8Av3pYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="MR/czGpm";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H3t5Kpk8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E6B606A31C
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 19:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93E6B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MR/czGpm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H3t5Kpk8
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVo512059807
	for <linux-pci@vger.kernel.org>; Mon, 7 Dec 2026 19:56:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zrtgXr1KswAdshzQMSSToYbQNsecbzNbZkV8O3c7DuM=; b=MR/czGpmnbIodBhE
	1MzphznTDLcASlnsA74/9CuEa4eKACdCIYyMpYz79EMU6tIL/ciysmvWCtoVG60p
	gdRBUz87gYyS0sZL/eMijAfwxVMUkHzxWm1nYEJ6XCJ1+j//35gB5D5E8lqbTPAk
	8tlSACRmiS7C3fTc9/XDdvQ5hBX/M9FdV3gmH9Sozbho9R551Uhezrx20CmrDJ3u
	wGf7gQnI26yGm7U6HcuLQjKHSgdiNKNI4yC6KENJaQ855MhxLmoXOqtjuvt3HuqX
	KZKy4m1ExaWxmIHK2Aa1uZR7jWzuBnlZkJe6dQi77HbiUNoIyf7jEDZtxfE4EPt8
	lukiuw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j387bk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 19:56:47 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38355b03cb8so2700305eec.0
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 11:56:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796673405; x=1797278205; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zrtgXr1KswAdshzQMSSToYbQNsecbzNbZkV8O3c7DuM=;
        b=H3t5Kpk8wRCvcXusZzPTPhwUd77ZX4dGmI3JyiYG5P9rRIEuF1hslEsojalQZW6QNm
         coaT9+ogVNzYd3F7EoZKbDKb7EY0IG+8jWQvNjXnmTsJQljoZVGuQGXmgwcm2YrdSGVe
         8Bob1LXAL3hF/v72hUU8/r4kNaaGcpOCNj+tI2M3d0faPBCb7lxUFIyzSN6NRD7G00rq
         POl8W2nSopAdQsh5VEf63zBpBLmrhqxkJs4z7sRb2r6Uisr8puDquYvetfB4lgxt9ejO
         Y3axbAkZ4kHMnlpmcGZdoo69L1JyePNfvlDPHEkTudK1AA9ulyLvJ/RIhJOTemVU2DMf
         mERg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673405; x=1797278205;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zrtgXr1KswAdshzQMSSToYbQNsecbzNbZkV8O3c7DuM=;
        b=lk6RMDAW0mnENUeCkIDGqBIFotOOyksOVLwaL2hDEypNrWR64xi/ecUOOgvZMHhrHU
         CmgILGTzXymSLnuxf7jAgejJnejxQKokcNzxzSueeVgkocCsvPKD+gNlun8FLI84+W9v
         S7eYTbd6eeQ8crP6oIh/CP5pq/0cgYA8w2CSjIRMJcFLqyaCX+GxMqqd3xH8Y6twkJ/K
         VLZnlWuyyS7Dc1bo77h7wUOs69oj+0/sUwtbQB6V3WeBTVxgsVTzHtrMZbzWk000WciC
         qSKFDikGH471szerzBmdpTUuu+9vMj9Ju2t2CtoP8vWJPcgfJVb9JuoweQfEn0FCyJSU
         l+dw==
X-Forwarded-Encrypted: i=1; AL+hErHHIjqOtxGXyx//xF+8FM0eJhg0hqyLmrfrH/OKDKYXJw/pNfKz4zwqbYAwNHzAwibzOcx/VzmP0HI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9Ou+Efx0EBTt0rMHZYLt6ddxb7EbAuXL29xm5c99g2YewzSFp
	lyQijkg01RTT6I4u9WrkH2YfXhJNrkVYbN3FcTU45NHLjxj6A9mQVaWwng3G7jmoGCqhuu8vxZG
	u63o1xNtBWKgK9j96jjc9a7en2ListcqElI9C1uSZkhhraiTm5jZFju8N4DUr4IU=
X-Gm-Gg: AZFdTZdein0IPISaj32mj3bVTd3H4qlFtRFJ1OCorFpbDGUi/H4w4GMGFOgYqr26BsZ
	gtPLQRXw33KnyYJaUI0W3230jYlUjvf9/xxqEPbk1v38oZjAtUaSLNEXauZStGNZOY09IqttVG6
	HYTOKi7SQLTrAM41cBVG8HDZpdbVDxZ4gz9gqL2r6TfW/PsBZj54QCzreZE4z5ZuOYg9wRFMVWn
	ojjqi5LFEiiXPKT5fyQKNwOqeVAC/51YS+OK57LIu53UUj852N7YsUjGy2nocjjqGsB6bqvUTvz
	Ct12NaAv4LhLHNZhbZPovaHRh6v8Uz5RF5HlB1T3pSkUkKAjz79jXxcosDiGlcVDFyI9kImIq76
	awPGGJ17SUdUJVy4ET8GYWFsBzDe4+H7bBUrRBsPbEtKn8ihclPNGDhNCBhTgFI0DS9JYZeB5
X-Received: by 2002:a05:693c:88c5:10b0:389:aca9:1cb8 with SMTP id 5a478bee46e88-389aca92073mr371396eec.28.1796673405255;
        Mon, 07 Dec 2026 11:56:45 -0800 (PST)
X-Received: by 2002:a05:693c:88c5:10b0:389:aca9:1cb8 with SMTP id 5a478bee46e88-389aca92073mr371365eec.28.1796673404745;
        Mon, 07 Dec 2026 11:56:44 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm67679636eec.7.2026.12.07.11.56.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:56:44 -0800 (PST)
Date: Mon, 7 Dec 2026 11:56:36 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: "David Matlack" <dmatlack@google.com>
Cc: "Bjorn Helgaas" <helgaas@kernel.org>,
        "Michal Clapinski"
 <mclapinski@google.com>,
        "Bjorn Helgaas" <bhelgaas@google.com>, <linux-pci@vger.kernel.org>,
        "Lukas Wunner" <lukas@wunner.de>, <linux-kernel@vger.kernel.org>,
        "Alistair Francis"
 <alistair@alistair23.me>,
        "Gregory Price" <gourry@gourry.net>,
        "Alexey
 Kardashevskiy" <aik@amd.com>,
        "Thomas Gleixner" <tglx@kernel.org>
Subject: Re: [PATCH v2 0/2] PCI/DOE: Speed up mailbox polling
Message-ID: <20261207115636.00001b5c@oss.qualcomm.com>
In-Reply-To: <DNCCHV7OAU7T.2K5XVKDV74MFN@google.com>
References: <20261103163101.1696520-1-mclapinski@google.com>
	<20261103212714.GA1139635@bhelgaas>
	<DNCCHV7OAU7T.2K5XVKDV74MFN@google.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2OSBTYWx0ZWRfX/KrsSK3FQtQU
 lAhctS6khReqidtZtHjF9zmfRXfJh/skaM9BOdekVSeR7mEpxd3frOOg2/HOUYGZOV6VZdlL9MW
 4Kr50iN0gZQ2TUbFbvaW5meQhoWf9Hg0RdEhxqpcajALQtOAU/sKlOFx8IDjNpPXJ3+afGeOW2J
 8D/LDB60O5Pg5ZbzlS2XsoOU/nT1lGrDInWrzGW3zwmSZ8rXncHWC3FNhI9yB9EKs0e6re6lw5m
 5cVVXpc4pqei2d/D45o1pFRItmdqJguAPHt+rS4xmDHGE7egd6r8U952pV+pCiG6NFBoYn+cNuq
 INh2WoeSPa10dwKBoPDIZIXVrPKvcOyO4dNGeADNr9kqTMTQPgoqz/2Kx+zG3BxxbcejWrBISuR
 GifcT39mTw1V+nH8EbVJSJCTM0JLbMSH4mzLuMfbV85X30QyUd8KHc9O7D+hGC+uE5vtKWf9oNc
 6Hitbfl8Owb3o1jTlyg==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b170f7f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=1XWaLZrsAAAA:8 a=3AqtOZqQ5dQJ1qxO5gMA:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: gF8ajX9whKjsHX7bVXHe-wxuQah3viEK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2OSBTYWx0ZWRfX/b5o0kgYA0lO
 Y9cFpO/YaXSFK8QGDVH+bo4OCPufEDuI5RfubSv6csweOnQ6ZvbXCGJ4j34tPXwzcQnmKjCct8u
 VFUQ/JxFBUxVQd9sSWI0tBlzKqaW1Zo=
X-Proofpoint-GUID: gF8ajX9whKjsHX7bVXHe-wxuQah3viEK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070069

On Fri, 04 Dec 2026 15:42:47 -0800
"David Matlack" <dmatlack@google.com> wrote:

> On Tue Nov 3, 2026 at 1:27 PM PST, Bjorn Helgaas wrote:
> > I wish we had a way to use interrupts instead of polling, but it
> > doesn't seem like we have a way to share MSI/MSI-X vectors between
> > PCI core code like this and the eventual driver.  Added Thomas in case
> > he has any brilliant ideas about that.  
> 
> I thought about this a bit, and I don't know if interrupts would buy
> much for the enumeration case:
> 
>  - The DOE interrupt is signaled for Data Object Ready and DOE Error,
>    but not when DOE Busy clears (PCIe r6.2, sec 6.30.3, per
>    pci_doe_send_req()). So pci_doe_abort() would still have to poll.
> 
>  - During enumeration there's no driver yet, so the PCI core would have
>    to allocate and enable MSI/MSI-X vectors itself just for the DOE
>    exchanges, and then tear them down before the driver probes. That
>    setup and teardown may cost about as much as the ~110 us discovery
>    exchanges it would replace (pure speculation on my part).
> 
>  - Polling with a short busy-poll before sleeping already notices a
>    response within a few microseconds of it being ready, which is about
>    the same as the latency of taking an interrupt and waking up the
>    waiting task.
> 
> Interrupts would help with exchanges that take much longer, where
> polling burns more CPU. But I think that's a separate problem from this
> series.

Agreed that gain is limited and I don't see a way to avoid polling :(

I vaguely recall looking at whether we could do the approach you describe
with temporary MSI setup then tear down a long time back and it was indeed
nasty to do.

Jonathan


