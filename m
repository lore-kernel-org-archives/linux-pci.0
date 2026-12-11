Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994016;
	b=3W+5XDEoCLs42bA8OYeFm4hEVR37kYOqEx+A1g//4eDA63wdnsW9mDsH6L8be80K5949
	 sa70P7okOuxj4sFSVITt7NEB/l67vyqsL7zvZo3ICZlULyWvSzi69QGvi3Qt3SI98Rh9g
	 6TSk17bn5827QJmnBZvkbgDbwBFyZdq+9ziSc/r+pwRNUvxI4qL/2hCCXcG0LKatlOv8l
	 Ddh/NpxyRqxF/szoLFuc0KRIz3761EaeDVL3kGD7N4YAxMuHBIpjbthoJCSygrKiBCicl
	 xsKK8wt4tMuiAKug/Tb0Mqq5xFdOV76y3EIyksM8ooVuvo9lAF5j1s+qReFgXt5/t9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994016;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yU1RuYheJ+2iWw4kvpHS/llsWvbpYQuUGQNLHSlqTDQ=;
	b=zgKpi1U1tuJ8qZETdTqKbTL/g1tlXnqh3dKfjnkE/3SOffmrIiMvKGhFMQth9WkcOwwQ
	 7T+JSQmKDjGYnneTcnnX1BduhLWW3j6IXzfn+tEKvU1CeYsTePnNxYYYDTx9Fr5MbmyUe
	 Q7mVEhXWxOuBpZ5mTSzLANUjRM3gPklRxmEEIzvfS59LPUOUBDKFZtYI9x7hwVDi7qi88
	 pQxdzudlFIBzgAv44ltzUzRX+NJAN7EWv4uQj2Nr8ArSUgwsZg/clcJ2Y/Fz4CcQ8hHB8
	 fJT0fPQOffiV1LWeOMIex76kjpW1TuvTMigwkLEzj9N2oSkuVNQJfxvejnhmTNIkNPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TixmDXY8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hxkyGmHB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F8C606A31A
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 13:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37F8C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TixmDXY8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hxkyGmHB
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p5Bf1483865
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 13:00:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=yU1RuYheJ+2iWw4kvpHS/lls
	WvbpYQuUGQNLHSlqTDQ=; b=TixmDXY8a6u/Pm7xL/JMnYHWpztqTAyfl1mpkHXZ
	jCo3iBNYY5DNjY+k9qMPktw7sMxpGnx7sTQfRE7lnncr58fFkpbGP0ICQV1y9ZSN
	cwhRJa0DXmq1k+5e9j9a/fjG0KXzYUdngIKGYrIkIKrmRc+yF+37eIenXsXJw25O
	hXtRoZcsgHv6rMtyqQLaR0KZjSoFJ3yR6vyYlXR1N0HsTJRFSToB2Qw2bZGeB5ut
	E+11CCCvr3eehiuKPVM4PbPyAgx9vMOKOaKBNc/jaiLgz6Ex8pfGW00FeYv4+Zlj
	D5cVP2B/skZBOFf9pmHxHkrFWbgws963zKSrr5Ba6jqKPA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukhbhr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 13:00:14 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d32f54d21so14628051cf.2
        for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 05:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994013; x=1797598813; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yU1RuYheJ+2iWw4kvpHS/llsWvbpYQuUGQNLHSlqTDQ=;
        b=hxkyGmHBUqDLL4a2mbAyvLt/KgcnHVK1Xz1HnzYIyf7b2ZbJBb8pTqZqCpo2rhPtpf
         WryLW2KYpJqYVc5frrnbKh42Q5Jfg2oJ1GyBElRrJCj0aLcESFyhaIn8EN9F5yyGLDGp
         7cvgZKYUHW9gSsxDpBKktIvxJkJyrp5ZLzglze6XKBWUPji0lFWmkHyxHB0lwniSh4iX
         RBwtsuQau7fYOuLbX3tGMQPV4WcGvxyuRir3TKBnhGupTmwdA8vmYrxsIiTGfQWooebn
         QrF72SvRyMbOffbRnfI38ZwfU5qu9z3jEWZsDYd/D/GVF8TEAky0FhZgpzmV/zf8RC57
         2Xxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994013; x=1797598813;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yU1RuYheJ+2iWw4kvpHS/llsWvbpYQuUGQNLHSlqTDQ=;
        b=v3saBYKw0i3/bLQZ9aDN/S3P24UQn/K13e0TGXxRZsmuY79XnZz0Q66yaqRyuGs11b
         eO8sYTEP/FDc1EBu61ulMd3PiWU+AohmASZo1ksFiP4IOkA0dWeP3x/kjNBO/bCa7V1n
         /wrsjPrt7a9vkYjbe/R/0yZzDJHvU98J/KSabN+Csdv7pUZxyyZOM0/gIQyMWTAnPGrx
         upDLdYaxleLLiR04jOCQTaQ1fGGzxZRk02cw+eUKo6zRcQKSvtHFVO+01j6kCXj7Qo+O
         YDsr/mgP4v/nt3x5ghwZ/HVCEMy4beFdILJpVnEuKkNcuJav9nVbhOgz9hoEjPkyeW2T
         KWLA==
X-Forwarded-Encrypted: i=1; AL+hErEn10J2/zglvYO8lA1DJU9yt0nbyDnsVZq8pDthwxlfkA55q0nKDdE9rGCw5ZuTjWx0oxIrWEBzwRE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8A4b/LQ2u97yb9L1G5SEC4vk3lihNa9CGa3A8oPZFTmjhM+3u/
	4j1YOwwPyRv3o1UN6LQ4zUVMPybuoChvIV4VPQRQR3R9aXYkmHjXvv8xOmCxK10yY5XLdUaR/1r
	khEptKJkgEHOnNiJawUgBZ9lkfd+7Szsd8RFDDNCRLbYLVXlMHjUM1pq1X8W9/BM=
X-Gm-Gg: AZFdTZcZM2B0+AVFR0LHQWFNmvoSBGHe0A+G4h/kX0U671XwtJalcNpNfynzFeGq/eo
	CMkd5fYRWGYvDJOGn7Tw9AU+z1sMND5T/skb8bLlZXVnfPxwPhaqcZ5T4NppWWnTqP4sbMPMuT2
	PmMYAZBxCd/IZ87FRDe/rZJFZA1Rzyw4OQLPRNM/ZPsl2ZIflqso0l0BUGquAQLL8UWnMqCTTn0
	dfGyfz5ecyqZRziW/ZVi2QWRZEnxMHAOR1EYzOP5IbYJexKOEwRZNOcYbkt3A3EeshP8FPl0m2p
	bu/5xC0/2IRvIsnx8cfDpSld5E/rlEToABtKkS7KBdN7kLo8Qb3FrAnfuDoGbKtXud+vyL61uoq
	jdGH5Sdo20dt3izEeq3RMoKklCUDsTtV+QTtdWb/TuBxnaklqLxA3LZ+HQRm2XuAZgNYEBQAqGw
	==
X-Received: by 2002:ac8:59c4:0:b0:55c:2c73:ba86 with SMTP id d75a77b69052e-55e990b281cmr41363171cf.28.1796994012985;
        Fri, 11 Dec 2026 05:00:12 -0800 (PST)
X-Received: by 2002:ac8:59c4:0:b0:55c:2c73:ba86 with SMTP id d75a77b69052e-55e990b281cmr41362131cf.28.1796994012165;
        Fri, 11 Dec 2026 05:00:12 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a3f92aasm50479195e9.2.2026.12.11.05.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:00:11 -0800 (PST)
Date: Fri, 11 Dec 2026 15:00:09 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Subject: Re: [PATCH v2 5/9] clk: qcom: negcc-nord: Register set_hwmode_dev
 callback for USB GDSCs
Message-ID: <tqi2xv2udhnlmbxzi47ioruaj4rxb47ztdo5a27qnoghxr2yij@2j5vomokcz7z>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-GUID: HvunSfpGi20eRU5MBIyydMf_Yws_OcIu
X-Proofpoint-ORIG-GUID: HvunSfpGi20eRU5MBIyydMf_Yws_OcIu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfXwzqAKrRUMHqF
 8hjFePd7LW1KgvGjCQiy3j0Q/Ee2M0+ZPD0e5ez9r1KpCz6jpo3nkfxFnEva4ubVv2zMfVU2LLl
 XoUgfvprHKntzIPkSVrply+V2EOEJFqr2V8gbG0iFN45ZUFqwdvokBheVohHKBgvYZEY6NJzszB
 EGPkW+VQ2ZEGPHUGjjxD5TDGLUlXXWPkVaK0Yjp8EudWTIO/2jknMHOHrkKW8LIr9NURulH1inu
 EtDW1pgnMQzuTpK9drRE6NmAUlZQKQ9N9xw1BUFEA5DrstENTThiE4rKiM/VXhW1c/kYdIdDwvX
 arWpPOVoq4F8BUM1jSTowYB9MkLUrFAle+pC7FeqQkm4/OoMFf/ILgyPzXtb3D3ir30fYYmAM8t
 gkk4oPejO7Lzsak17363SAdRijdlanHl4PIx25LL8ij/6iv4hteQwWVNhmVo0133I1I13FQ6gIn
 yQACaTeZyBXr5HRBDDw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfXzyx7SczrjX33
 Xluq+RkAENYL+u0VEet7rbpsWWaK+Zfe9uPlgjNglK2+CLhjpRU9Y6pVdVihBe9ozlO55mLBB9q
 54AXQiOkX2NiUQ+4ZYvgJ8iwUWTKCbk=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bf3de cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=dEph2ci-mBKv4lsaEXkA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 26-12-08 09:15:56, Jagadeesh Kona wrote:
> From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> 
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB GDSCs to
> allow the USB consumer drivers to keep the GDSC ON based on the
> requirement in USB host mode.
> 
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
