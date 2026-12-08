Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734713;
	b=YboMgvqrPpTVF4cguwsahW9veiN5X1obeCnR/qm2kk4ELRMdFuhFTWwt9RWhw84GusK0
	 +jeuh8OfPpY3btWUvS9by8aeziamcfM/jjoBhXE9Xt7EtbStLATiD3WthoAOfOFBHFmQn
	 uCyqgie1Gy8b7e+71Wq6PckdaHNJnYVdbnMhg9cB+hpfk2Uw22A8Mmgyk0ypDp8U54vdN
	 K+Y9KdWMz5nGVk0rZ1u4vZS9175+lE0bqZmc8zKDfwtTidkSWgxMVQISNBZDGEZFwEqGC
	 msLOMyeu6DbSr2YJRydosm1aENJeakjywb/IgmgCyZ7iWAuqnncq0a/6C6CSzDHRMNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734713;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zJGGBVrzb97jQcMzJIciQ1JEqJL5hRpix7UPnViIeps=;
	b=AqInob85Reju+JA12bWtQbB9Q1ubvgSLizFrlfeTEU5lNS4XfTYzuv+TNBkrMVkNu1ow
	 HP+Lgdp7eijIPuwGy6c3JYy7mS9HHb/MXMLW9jMf/aAvGt+xjmvuEIesvz2AtvokYuuOt
	 AfdiyPGLQlhaPSLCJI9in0gyXORKNXs8iwjs0Wx2+pchx1vKIUgYKBofxghXMn0+jxjfH
	 qdxt4Kgh4xwxotoCdhnWmwW6k5fG/fmY4P4DIgRnhSeASkzFRteCwpni/Hje67oA86rEn
	 d8R8ds0ta1xqwlR0iJwGd27P6D1nVpktjnEAxBgeSfzs8Lo6QApIOgjPK8QUVYcAYfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b5QcqRjT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jJ4AIN+f;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A80C606A33F
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 12:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A80C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b5QcqRjT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jJ4AIN+f
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CQGwv2635242
	for <linux-pci@vger.kernel.org>; Tue, 8 Dec 2026 12:58:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zJGGBVrzb97jQcMzJIciQ1JE
	qJL5hRpix7UPnViIeps=; b=b5QcqRjTmIhmMWdyRfeYwtHDlKnsME/jsZ9CU39Q
	IBSwmCEawuDzAPgMQfVCK540g6iz22F40kUNCvVRLMa9oTJIIDa925Q0meHPj4fW
	rRw35jnTMipzwyZ+pCdylDYwew+7zIkU/Ez+lpSPVG9cKuA/mHBy8YrDfZWDg4uk
	eEy3PqO4yYM//1jRSpHmUZusE0XIrLtQzCXAjqzryyiOanpdSk1l5p2QxCBFkSWf
	xpZO5fqiliXtVBIOZH3jWiLAcIf5R+JzgVqG1e3SWZC8NcYqI1ToJyueYMI0sNEZ
	OXF3G77SS77cBuAX5Hw4ekpn3Ojas24DdRxhikB0z3uvBg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4gwc3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 12:58:32 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2deae0bbcso925090137.3
        for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 04:58:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796734712; x=1797339512; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zJGGBVrzb97jQcMzJIciQ1JEqJL5hRpix7UPnViIeps=;
        b=jJ4AIN+f6sBeXLIbjrqjkGEoiD6zLBfInWuNhSFcYnIijhaMCelGCTFinsVEMAJHV6
         tzCn0KuFKwC/xhzrqGc4uT6kqjhjGkE2cfaJG2QCTfFK12EAuy5yYvR1+andy7L/mLYR
         mqTzVPYRcmd3oNYX6i4sSosMjB1szqKCpKfP4Z5GmPWxF10ma63qrYgUzaz6aWpgMb3F
         knHqiM/3qSHtZeW5Gvg8xdPPb9/BB2nAB1Q81ytBVD3erL6/HiD2HtVRjNvBF7DhUGrc
         gXPUSrtZ5SB66cFEyy8q04TSePTvTogS/RsJfwV99inUzav3cDSnPjKr8KnELPR8tzFo
         PUdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734712; x=1797339512;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zJGGBVrzb97jQcMzJIciQ1JEqJL5hRpix7UPnViIeps=;
        b=khMaaXiYsJpHW/9nKtDBqrMNq3Ruuye7wolvxJXoC860rhXcCBm3ZcYOtVZf0Zpv4O
         l7lmJhz4k3RzrhM8RThF2eWgba8fW61Qqt4c4HWYc4XpHB0fqoUj7kgOxO6kvyrv67dc
         YLUfO0dxlDl/+f5O6hwYtBENTx6tTKjYCqgTgMEvZ0iBAqSN3jXB27XSJw/rm0e8y1Qv
         4PjSTHZZMEAblK6yucC0bdvXmIW19vjnOrYS1knGFRg5touBodriW6RLUsBOaD1JOf3F
         VEfG9DQxl1HW1VGSH2c+JWUxfbFvKZQcI/3W0mi4ZPgv05EgflchHq+MSZUgLl14ftVT
         2NcQ==
X-Forwarded-Encrypted: i=1; AL+hErHU5hw3Xb8PTal1qs3aa8M8x+c4iYSwCjmxCteVXkfgFuGDVppixG3u4WOirTbIHT9xzmFHvpoFvys=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjSMJYYwWj4MOJigXuY/s5NN0Uhmc9K85LtnS1s8Sm4qi1cfEg
	myJmjTRUFDVZlJ5E++uUhh0l3ekwEMqWydV2Ozk8gPsB0NTg9gj6pGhPVOasu+7a3+qMCeED5Qb
	oh1qSdG1cpxB+K0IWf4GKm0mDKEPHb22RxOSeky9FKKtIqw2WC+EaZfoq3yurRTI=
X-Gm-Gg: AZFdTZe0WM0yugZjMXaruI5f9sMt1ljpBE07c+tlHhKsNPwRHQpiEfJnqqeTmHj98J7
	1Zl7kNp+Veri2mU75Q30q/WLJlflGH8iWmzUETNG2RssKCdDwPx0Cxe94Usmb5xYCpeILVHwAt2
	097kHIOMWl7RbvAnN5W0Adh05Bcdk8pA90KenFxc5hQ8PTdRQrddBnSHVu/P943+GHKy/GRf+dn
	SvRY4JUxCJ9d6UPxMqFcmhGynWD/lcpCy5zUsgQAIUtOF55n+jkwrq3m+Y7zIHu6wxdXW/y5ehB
	JWGxrZJFAlPQ/1AsebBwb8tAPCK/K/VWJA1D1K0NaTCw2iALsonA65jB4123sT/Jy5J+vs0shdl
	+iSUrPlUHm0N6ktjRTi1EJWu/4diRH8kh4KYMqta19hzAsgly/6Qp2tgEr7tJ
X-Received: by 2002:a05:6102:5804:b0:7c3:9daf:f949 with SMTP id ada2fe7eead31-7daec840391mr10998713137.30.1796734711331;
        Tue, 08 Dec 2026 04:58:31 -0800 (PST)
X-Received: by 2002:a05:6102:5804:b0:7c3:9daf:f949 with SMTP id ada2fe7eead31-7daec840391mr10998689137.30.1796734710614;
        Tue, 08 Dec 2026 04:58:30 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm39787731f8f.9.2026.12.08.04.58.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:58:29 -0800 (PST)
Date: Tue, 8 Dec 2026 14:58:27 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: manivannan.sadhasivam@oss.qualcomm.com
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 4/4] arm64: dts: qcom: glymur: Describe the PCIe thermal
 inputs
Message-ID: <ll4whotyxsawsq5fcypcjg5m7sbpg33grl6uglexeiqyqhvg4t@oduphhhtefj5>
References: <20261125-glymur-thermal-fix-v1-0-b93a9feae156@oss.qualcomm.com>
 <20261125-glymur-thermal-fix-v1-4-b93a9feae156@oss.qualcomm.com>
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
In-Reply-To: <20261125-glymur-thermal-fix-v1-4-b93a9feae156@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfX4B2l1VavECTT
 CaMYHbL3QU64MqbayC2lfIrT1TMiEUxwZfHQ5gPniBHyNdNWQFQ6BRPBOZReJvmHGV0cYGMVci/
 US4ju5jTWj1lFJYi/pkBjX0TCx1A43g=
X-Proofpoint-ORIG-GUID: oGUImM4QMuFE3e_c-W9fmL9ICHjPbJA4
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b17fef8 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=TtJGJgRM3qr-9yLlEbAA:9 a=CjuIK1q_8ugA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: oGUImM4QMuFE3e_c-W9fmL9ICHjPbJA4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfX1kGKGVQPpc0e
 s99bmac2AfslbAu+ZNpO+qayHXkfU3sT1ybQRlrS0A+ksHIZ0tTC5tHcD2mguH0mlzuXGQ2ijYD
 8gVxjO3zXVGGGcqB37u10XGI75o5il7pi1bw4pp+NyIvgB01tykSP3HF+APbGqWKG4AFMeDWN4N
 7qAssojNe8Iev2hQ7va1OpOvl5aTBs0d4uliVdlhymeWo3cVAbNPMGZEmUWdmUdg3U996QK5lpz
 NLyMxOPKl6ucFzuMbuNc00fHPkJ3veQBDN3FcdAzrSrnzPXHhJkY94YJ1dtPRWU1LPi3QiQh8s9
 Od707JXqB9nvZA0j4iMUqxtPC39ROo/SBlfbITL1wB5yoW1/Pk2srUoNNCsVpyFlcf+oioRKpw/
 tllMowgpfP5eYz6a4uu3ifAn0zKjwsub7pNKl4C3YNBE9O5i6Ufq29s0+MAAU2JSgnqoYjb3x7V
 JvHWaAitnuLgEnJIpvw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1011 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080044

On 26-11-25 11:17:44, Manivannan Sadhasivam via B4 Relay wrote:
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> Some PCIe PHY instances on Glymur benefit from periodic recalibration to
> compensate for temperature-related drift and maintain stable link
> operation. The controller driver triggers the recalibration with a link
> speed switch once the temperature change on a polled sensor exceeds the
> defined threshold, but for that it needs to know which sensors track the
> PHY temperature and the drift temperature.
> 
> So add a property to identify the relevant temperature sensors,
> 'qcom,pcie-recalibration-thermal-zones', to PCIe domain 5 pointing at the
> aoss-6 zone and to PCIe domain 7 pointing at the nsphmx-0 zone, as those
> are the zones whose sensors track the respective PHY temperature. Both
> zones are allowed a drift temperature of 25 degC.
> 
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur.dtsi | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
> index 65a398c0a992..6fb254abf81a 100644
> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
> @@ -3127,6 +3127,8 @@ pcie5: pcie@1b40000 {
>  
>  			operating-points-v2 = <&pcie5_opp_table>;
>  
> +			qcom,pcie-recalibration-thermal-zones = <&thermal_aoss_6 25000>;

Mahua dtsi removes the thermal_aoss_6. Do we need to use a different
zone on Mahua then?

The rest looks good to me, so:
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
