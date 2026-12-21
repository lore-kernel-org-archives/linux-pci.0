Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833741;
	b=Va6F8JAYZTVvkKwcjBvs9yETWhBtnBgu3nn5zG8ZyzwPM06r2tGD1bQ8CYWo3dy0YkXy
	 Wnmb5tcmcIKkHe6Nk6LJXXPeKNl45yLWs+FwotxJ/xtYbSUAEABImWTzh9qzrpghwW9+1
	 glSnI78Pz81forcB2vstJ1yUry3jEPB4rRXxwXjfCIbtLKjRMy1XDPvVNUwHNffEHnN9z
	 Ot2sCxOYp0Xj+y4E/gogJPQ/dlxf4Jx0t+GO4LAc07vbUhSoFxu6OQOtVuaPY118qV93P
	 hSRVAc3U9Ck1yRj52FKNKo+dgKXwgna2Ed/RWQgHTHAbEap6zh3ZBD3+74DcgYEHyOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833741;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UA7GDHnRif/cIppz+PMaJBh885gIGI9kasas81hzQ70=;
	b=rM/jA3ZAhZCmi4RVSkVrwcfugWqRvf2SCsHmLIEACunlvN5t7IOmxrpF4JGIQC9ew/YK
	 aYeRl5bqW+C0BjAI9yHrWIrtQVkCbTAV17+Y25i56CONrkLnaz29dEf6WnH0JgsBAvB73
	 yTR/jTObtQNltS1WUmKPwH/cqhZmj4R6JBcb75+4jtWG8zTGnTrXLAcZkM1OBKVSRdmcC
	 DCaxdSnaj6TpB7szlv+G+6Gj9hPuBcTS8WW14zax3dvNKUuurgQwt+HkDjmhyJ6LEEdgz
	 7ZfpXo96qCXSFR576AdHQCz/HtgjQ5XVWmiET88ivN2nbyqHV5rTG/4gGqjho8QW1BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fk6NW1iO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KMH59GhV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57516606A681
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 06:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57516606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fk6NW1iO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KMH59GhV
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4amci095896
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 06:15:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UA7GDHnRif/cIppz+PMaJBh885gIGI9kasas81hzQ70=; b=Fk6NW1iOjo3Xti5p
	5NRhFyMnfhzhDvQEYkedjCSVQzK4Xbp5Kkp9/iEcTx5cTHG+EEIfJ4lXpF7VVott
	ByxS2w8gWsK5xo7XNPuOjsbpFtPeb8t/dpmkuVSaBJu2RZW4pn+WvjLq8GlWHiAG
	4rIKrMj6FGlEdrRsCT2zzFriZDVpsgVA1rXC4q+ujO9sdUSJSlvMAxFUVqaTrJ0y
	VIfUw1PZBa1uLEojlR1um/MlMlI8JQ4JQe/g678+Tkthy4IJroJjqe+St+hRI0UB
	xm2Z8BQK/iRIWxai75LQiMCm5Bc2GbkZRjxqdIR5uPLmT3y0aefNjcFAjPVorMrc
	WVMFzA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpfctdd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 06:15:40 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f24b1c3349so552756b3a.2
        for <linux-pci@vger.kernel.org>; Sun, 20 Dec 2026 22:15:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833740; x=1798438540; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UA7GDHnRif/cIppz+PMaJBh885gIGI9kasas81hzQ70=;
        b=KMH59GhVTihpfvJ+skYUMbpfhZZBhrq4pc/qwNKVr+sGSB237akg3j8YvC6ehVABe6
         7bBRMDn4ciuoACWb+wpasSHKIzK3WcZ734gOU+isOr86McwiUKBBHv6+4W5AcD4Ly8oq
         c+maguByqawzPXbICd16z/3RNbGOmTqdYbxEX+5ZJfDUfmLjugPZ16wlFfhPIeAWBSiL
         Jx7UYg7AGRkIa2MKXQ7J1lNSn3oX8/uBdio8g5e5AJ/vV+Rb7fKmFBOzLru7rFbs6sQc
         9lqkheIhMxPSkdg9ni6U+7HHsE2Rs/4sJwUOdjmtXlUuMKJrBXIkbM4+z11RirMRwkCm
         p0iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833740; x=1798438540;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UA7GDHnRif/cIppz+PMaJBh885gIGI9kasas81hzQ70=;
        b=FmH/mpF78yWMG09Xg+Hp6HjTLaE13f36yfsJ62vw+2zAGkzJFFuT3W4dsk4DYp8Nmk
         77e3blXT8xo+8avN0r3S99QcrxnlOSWzeqA9kTGDqX+gneFKlYFR/y4uvGuR5gAsdW2g
         MwJeBBtdKrNa81qa5hAk8BiUhr0q9vLIGhdsM87ffqWUs+BpZ2D+kpUMXdn35+ZtD5FE
         uvq0bsvID/6JxSApNVb4JtvA0gtGWh4Yd3dgmlOgMHm3LyabD3iyH6/W6UW8KnmnyyRD
         x0M36yUgJfwQPW3gzYIUKAtoT3iZn1iNYXnlZp/ENOhwinyONlAhEdnsliN6Zy+FfOv6
         Ihmw==
X-Forwarded-Encrypted: i=1; AL+hErGhLfk9YlZIJZZ96ZMx61+HScGFxry5Rnuv7tsbpT21+LSJ55iXa+x690GNCm/Dgf5yw4GsfhGeW/8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEnzMmh3wtiskOx44BCQb7A4z9UWc/XqfrwMdi0gA/p8/PjZxc
	gkOGird9Dh+a3mHjqPuct4sgSrToDcdvctL438Wgqw5bHV+e4gzGiggGTfHvZRKAA/3hwqMdQos
	6/s3pJRS1bW4Dk0Lk/EqWD68nN3Utqzpz52sdCWwDMloRFWzjGGOUfn2U2XxCzbk=
X-Gm-Gg: AZFdTZcbG2NYpF/tDpDIjlRZXbklMrPBD84kAghYEz43von/dy5C2EfPKDOJdaHNHbx
	BQCRCNKHoxCDaUtJ43gwBzl/6OmjyyczF5YY9El2QiNXOUrrYFnr+v0fxzUzuN/sMNmzDYjSQUa
	m9eTsXnv1F0FQ3AWqtdqgXT5Wnog9ZYiWfoW/VF8yo3hZPHtq5mow/8Oh8ZD4YDqUTsdw/7RHxV
	bLp0XHrqxzdOrb5idNdwLzs9sWgr+CsEOClvP4ApAxA1GMjUuv/Jmf+dAD/NErdoSsMF0Kl8xy4
	u9753fYvrltPXYv44RcGvNXEyQyspCAZRYl7wA3loFdWUdtHqbTq2Pl44MLO7IdjJNo+sXplD8r
	hSNWHo9iFEMc16c9oZzqAc+3Guu7zW082PJSzQ+sWOwmzUent3dLIdsMogQxk3TVVd+Z5nQNbup
	NXM5+hElHP+bKzyTttXA==
X-Received: by 2002:a05:6a00:ae0b:b0:8f2:49f8:84df with SMTP id d2e1a72fcca58-8f249f8857emr3871853b3a.53.1797833739830;
        Sun, 20 Dec 2026 22:15:39 -0800 (PST)
X-Received: by 2002:a05:6a00:ae0b:b0:8f2:49f8:84df with SMTP id d2e1a72fcca58-8f249f8857emr3871826b3a.53.1797833739335;
        Sun, 20 Dec 2026 22:15:39 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f245d9c3a2sm4468304b3a.0.2026.12.20.22.15.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 22:15:39 -0800 (PST)
Message-ID: <ec6f398d-db18-4271-9a73-078bead3e9a7@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:32 +0530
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
Subject: Re: [PATCH] PCI: meson: Raise N_FTS and advertise the matching L0s
 exit latency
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
        linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Lucas Tanure <tanure@linux.com>, stable@vger.kernel.org
References: <20261219-b4-pci-meson-n-fts-v1-1-65985ef811c3@iav.lv>
 <c040920d-d656-419e-a137-0eea306057bd@oss.qualcomm.com>
 <20261221-072422-re-30f4aad6@iav.lv>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261221-072422-re-30f4aad6@iav.lv>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: PiVNX0S_VSzNlqTZ3GBDnFmNCsSjYzAc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX9Yxg7LcE62lN
 GKRlxT45JMcVGpRHAiQJduTnH7uarWnfyVsUFc+dX26Nr917it9Z05jzoBeU3bYeMpYiFxVgBYc
 6cgfSF3Rnw4pXfu4+i1EchuvvkkQpdg=
X-Proofpoint-GUID: PiVNX0S_VSzNlqTZ3GBDnFmNCsSjYzAc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX75070BhnpGP8
 BDRx1vJ2IzOnpP0Dt620aH0XOb2cW9ZXJVqXBCyL+v7fkK2ByLRcBKhX0f9shWCEmYkZWM9fyYq
 txprhLpSsBbLfJuPKo2XJcvEDFCUJdrxtiVMPUc2qxHkQB6B+X3xJHrcmQOfoROy+YuXzLEult1
 JFiSc7HgC7i4jADWcXfyfLejv3L3fpAbO8azH2pdqZyaCL0cHwE9YC6OeY6rdeK7zwcl4xJAK25
 rScbZXCFryBEOunnglwSzdo+nEfP/hdaV0LgHVtivxnrsyzg+R0+om9iPZgumNvZqKR8KommLWT
 mzkSwAXV9FxyN0hotG4H0FmHV3aGLiGYQLoFeTvcFwY2dy0gwz2ifiDY4M0KyOxFCrsv0N3y5PK
 DHAdkX2bmmiaJ2+MWpogO+4lClAesOZCZPWaIvuI/Rx7r8QEQfPDg6BVHdViIHusVqnEetZA8Ts
 Pl8KtkTt+MaTJguAFmA==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b28c40c cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=qiMJ5OqIuosrAXHajjwA:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017



On 12/21/2026 10:59 AM, Igor Velkov wrote:
> On Mon, Dec 21, 2026 at 09:15 +0530, Krishna Chaitanya Chundru wrote:
>>> Set 255, the maximum, as pcie-dw-rockchip does.
>> I would suggest to use devicetree[1] to pass this information for the platform
>> you are using seeing the issue instead of hard cording in the driver.
> A devicetree property suits a value that differs between boards. This
> one does not need to: the only cost of 255 is a longer L0s exit, the
> patch reports it, and the ASPM core keeps L0s off where it is too long.
> Do you know of a board that needs a different N_FTS?
I don't work on rockchip boards, my point is we should not hardcode the value
in the driver in this case, if you think device tree is a overkill, use driver
data to set this value, in a new controller in future, or a older controller
if you want to set a different value it should be doable.

- Krishna Chaitanya.

