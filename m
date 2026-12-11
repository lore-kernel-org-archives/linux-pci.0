Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994065;
	b=K+yKzM0JmXNq03aCV6emhpHhw4lEvJEcG7U2xN2qDvkXzOyogs+GyX0BAN+/VwtPwmVs
	 G+Dk4HLGRi7oXstdOiPoOZ8o5W2pZF1nFUN64RDP6NLTlo3ofxGbh3GNl+U1Yo2XjJv2Y
	 VULojaG3Xh7YltcPqSrWZrjdDQPOfAu3AZYHHXNxSnLuO9BWdNT+Gc1jFGeTm4o4MAstx
	 Wc44nFEeJsRH1t3QBH92AJq1hX/n7s0ve8R9p5fN9wRmnqRHxeadXdQzshv7P6VP4AmuO
	 CHhV2NfDNmrphfewsRoeHN2ZEG4mj6Xb2tuwoERdTRXYiJ2kmqyfW6kSoM0wAGtwpLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994065;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=E76nSlUkZYoK3Ur2VqxRaVj7e3ZVa6mmyii7fBajMGM=;
	b=QuIOupoukmrg7hSXhO8deX0xmeFW5jzqX+0tkvoMAO8QbVtE2Y1GsitbSfZH+EWxMtor
	 zQY3zyhAHJFskY3PCF/wNL8wRpPBl9IFzXSH017g9uw9dwDFEpG/K8CH8qmpIwPHlfX2w
	 /pR2NOMTF4dpQ0htXg8iA69yD+s1zfglGJU9fSjKsJ96njA3JsHZHv3i1IeOeKIvGS+sp
	 rSiYhFiC0ZDqCEJ3sPOXYGJmTxO5sZjMJMV3cruDMWZl+cpIZjR4OoPbepYacP5aT9Q05
	 I6D3MLMX8lowZU96Q++4MrPHfUWd39TPjhw7RjGIfu1u4tfda0CFCbRCiHp+r3E88Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JiMVA3ub;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yeh45ORi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E70606A31A
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 13:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25E70606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JiMVA3ub;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yeh45ORi
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p55K1483855
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 13:01:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=E76nSlUkZYoK3Ur2VqxRaVj7
	e3ZVa6mmyii7fBajMGM=; b=JiMVA3ubqTf9TxcOzFcZoFTtDsAtsndfvODYTXoo
	jRHLvUHRTHQEHenEGdKGjnRYeuPWD696ruVv3RKrz/9OMKorbp0N7vgqzFGKuyfB
	7IcvVA0Ib/ZUDPzETt6wFWMHLhjS385nWXHnLVByyjLszSjQhGR8YqFmcyWNBIhC
	0ht+58VwJUM/9riTUdNFoxVdfrAC2/MhKWXrsIaWRMAL87iXD39Oi+YPKqzg/0Ad
	U3q5aa5BslQrgOnfo4FdLxRv0ULYV/wWa5TJ648ka7e3hm33esM3mB9orl3e8r8D
	3VgO13QB1RmDNtKAFszIt45ffOZWR9iFZkfv4n1V3823pw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukhbp1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 13:01:04 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54af6c38092so11837931cf.0
        for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 05:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994063; x=1797598863; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E76nSlUkZYoK3Ur2VqxRaVj7e3ZVa6mmyii7fBajMGM=;
        b=Yeh45ORioS8hcdSf0TL1pKkYOPrN6gspLa3/+yq2Txz/uk72UmvrsB9S/OProf14h7
         ZwH8RMnvjCZqgYP7S8OTq5yrXRiO91v1IX+gXugyhzcQOURMr1fhB1wRxclBS9osW//b
         lwOytJNqtJEGoaJSiAxXyC09rRI3OGCHFqcl70tCmfw5VyRnvoegCAQFcVJvGf+wHe7O
         vQVVyQu8Y2F+IaP6IENN1c4tIohLVxdkg0ba4Q6MWQXhrDhOaRrtFQToTUyjK6iWkT+5
         n6uh4nq5rTgJg/jtUy72USEvra/nlTOyc6nxOMUx3hbHgcKUp+E0Zn5a+UlEAPUwHCRd
         /Ymw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994063; x=1797598863;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E76nSlUkZYoK3Ur2VqxRaVj7e3ZVa6mmyii7fBajMGM=;
        b=v1YO1Ff0NT0R5BiyfDu7qx+/VcKVNULQiSuq4XE7GMSA0cGcx4J0qgHmWsaWfUkmdq
         Os+q2vqH8BwO4BsILvR3Tvyt2/qQMgc2qxtEEXhBrEgxOGHJQprUiYdlfUoxOVQdygQw
         YarnF0xzr5HC80r6hT/FeNlIpOLkcyMwwyOoYD9Kl0ujSRvk/453g57LoAduLr3q7ZD8
         SXmM8qedttNyIvyY8L9qw0iCjciS/DMZBkT0lOC1kVcRJ3MeyPlx/s86Xsm2geHvPSBc
         0nGwTpPG+/5pyygTfviM/2kKMYh6A7r1ziMHvFDokCnW1UgNaYCARpUBJrHs6Ix5bqlL
         t1Dg==
X-Forwarded-Encrypted: i=1; AL+hErGVgCaY+HKmPfJF1F01UHxga1owaXwrAaQzDpsFjD5JKJB9Vm/ntG9Du39rAggRBx/uxH6/j3FVHXY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9UPejWeZOHl8FBANJMDa7pu9eULHabDKclMzyw+YihpuU+9hO
	Cyw+IqiYjcQt1/Hn4n/S7y8vqHxXOXCYHXuNg5IHjtF1egT7KA5OQhsBZY3/oGyhu3/Sgj1NaBF
	ggiX1HZdlJ10KQ8ncGforApC0Cs6EajvdT6KI8/wmp4QqW5FsyPB81igpW86cKRc=
X-Gm-Gg: AZFdTZdDP+XUnTQ80rbNgnOGQU6FxZb8gLTfn/tDrXcx1xYgQtNNC4g0yJswyUpytx1
	N+S3Ui600HV2WYdjbTg7pcFvDIira1BpYbOgez7wLJGINhDPRo+cqs2g5xnJ4N58xf5ldCVICUx
	rdjd4wq7uQ2XllfnM+UGfpwT97FveWm2LTptRNl/SHnh7MguX6VV+l5fj+TuWbWTrnj/JlVY2Yr
	TO222oj1eu5xOkScwPX367QPqOGVWPT6c9dolnUJn3KIcwbWTPmfEqdipNdFz4szIq+hm3rjLAm
	nqweVjFdWzdF3rTtP54H6S7H9VwMxQQBk/UTNMc1AMmyTMnt843Tzh5x4uWbiwxPFlpDlqvm+2B
	Rsh40hew2h/lGPJyL5tmm/+6BaMtqeHrJ1qClYQucfJL6nDjBwyjm3Kw15FlgMhn2Ph7fogbzMQ
	==
X-Received: by 2002:a05:622a:40e:b0:536:990d:79a2 with SMTP id d75a77b69052e-55e990b4007mr45670691cf.17.1796994063195;
        Fri, 11 Dec 2026 05:01:03 -0800 (PST)
X-Received: by 2002:a05:622a:40e:b0:536:990d:79a2 with SMTP id d75a77b69052e-55e990b4007mr45669671cf.17.1796994062486;
        Fri, 11 Dec 2026 05:01:02 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm54001105e9.1.2026.12.11.05.01.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:01:01 -0800 (PST)
Date: Fri, 11 Dec 2026 15:01:00 +0200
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
        linux-pci@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH v2 2/9] clk: qcom: gcc-glymur: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
Message-ID: <wnpdr4ciefgwrf4dgfv6wsvyfes7ebksrdjx37u7fdk4phum7c@hw7ync7c57i3>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-2-9d9ef2e48434@oss.qualcomm.com>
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
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-2-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-GUID: G3n0DKvgK7DHqxiartOaAn_13ja01z_G
X-Proofpoint-ORIG-GUID: G3n0DKvgK7DHqxiartOaAn_13ja01z_G
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfXzJZsyL9Dbcfp
 FyhiUWdgny5bpn9ZBe6o3HfSaA2NOiSLpUrA9YTiQM4gp5Cnc6IcNPTxF4LsdOLxTAjJr/obEpM
 7c7wPE1r2qI0afv8jTxLuEokyc9+cyxbY1u7Csa95cXhqeW091FgHnUl8kJv7Rk/oO39Z/83wcg
 8qA1g51AFckwjlnViEw8IQRuryko/TGnYSkBKncDZyygfMHgS7xdQM+btPsyv13YaeDo62yJTRE
 NS3Gx42HSw56mUUBiTdL/t7dC0HTfvuqG2kntouffTsrGDkI+VnrgIji5711bAQEvIDYvkfxwcY
 yDUok5OxhGvF2f1CywmePj7xs8ve3VFtnylxXqQvNaBsxrz3bhp/o/FpOcFl8vntdyFCgltE7f2
 VfXRGknEdsIY+rqHg8o7CtuPCZRpBgiGRA0Lonfm+s0iJysPcbAEiSA9PLoucHVW787KI+GzWLi
 g01TMD4exepRUYu3o9w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX+T6xm9CTJpPj
 VTtHovlP7qkG61IBmBePS7kpXCM7l8MpPknp+VhiQtGQr/TnX1y1Ca+RB0ccTmuoYxj3XDITVyR
 BvVC2MTjFEXKF88BQZhZCrYkuJAWGqg=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bf410 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=CjuIK1q_8ugA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 26-12-08 09:15:53, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases. Also drop
> the PWRSTS_RET_ON flag for USB GDSC's.
> 
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
