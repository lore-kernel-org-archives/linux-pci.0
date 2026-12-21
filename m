Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847348;
	b=dqwQUQWY5J2Few+TK41PZ77wpFQtmUEoGV+BTb9KwNJUfIYihN4j6O4uvYlAreNPe9gI
	 PixD2frmXKBEQSd+yK7dlw+kWZ1vo4eqWQNML2bcXCE9nU8iAr21iO3YkNDC/8LOnSs5M
	 8W25aynqDiEZ7XfzRQW7pexdRl3xZh1xDD5J361FYe3a5z/joOh73oYxah0Wl5KFkH+kC
	 eQD6lYJkRLrSfvThoK5lQSSyM0p2w0IbFW8D8HMnklwHIbySClqRNWE7PcA8juAIEe1bw
	 NQWFN3d01+hX82o7eRj2Hr4SkHXCUxnG5U/NkIJG6FbcynXolyx7SirhNQAaKI/m93w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0CNGDPWbCF8fUKbK8gSRvC62bIHyujAld1Z6r8qbHHY=;
	b=U/tTfo9DGG3y5rZusMpvzWuJUCJx/l8fjfKEFV5pqQuWrsDAVXcNGZjpqkM+8RQkNJqt
	 qHAE1X9xmBvDuQKhWvxXuLg6wZ1WsuY1FJL3Q86CnVY4liGuo4t4JiVIEox/QpqhdSTUK
	 2cIxtWQRNJTNIlxmpsI5mtOhseukvsfp/Y8jijEOkuoN2nXbVrodtulaShoshT82zYCCf
	 T1GMguxGpYwzECpdENFI+ROHEGH/oHkZfo4FdCVW4jNWLoTre77OIuN4PfRslUOzf6CqG
	 hEnkjTFTc87MT+gzqANByS5YOlXe3wX3Edhrs5zzacg7cMe4V1QnHPQop3l+dVxTNsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZDUVgZn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dy84vHeH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D5D1606A31A
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 10:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D5D1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZDUVgZn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dy84vHeH
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nfZ21058921
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 10:02:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=0CNGDPWbCF8
	fUKbK8gSRvC62bIHyujAld1Z6r8qbHHY=; b=aZDUVgZnHLi6xdZtyzoROpyxJRh
	aeHeGt6zo0rXWPrYUEbJCtAc6+QhNisxLTmrpS7onfzgyQF1W1gbs/NQs7rsmNY3
	IAqbud/SjjUZI0yDLIwBUyQFqRf3jVOInVoKGvuCpX7tLwBORGXxdu94ECcCzlGD
	iwP5KlpJ4UDf4aNX7N0ghsJtDcKmCX5xpc2F5mclZE3mmpfgvBqIlTx50wq7iFNS
	fcBmuuKPUaGp2kdJgF3/8txrMd4+VPLDsAV13Gij4AlINoPbax9+3r3ujfPKmi/m
	FPdpKpO0ZmCyphJPzA/L6uBcQPoF3aiRW0+jkmNBzKzeHZyYoe77mK55yKg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx89b6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 10:02:26 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-389adbf78b6so325207eec.3
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 02:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797847346; x=1798452146; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0CNGDPWbCF8fUKbK8gSRvC62bIHyujAld1Z6r8qbHHY=;
        b=Dy84vHeHUFrmkqBAPIK3loulcUBaO1e42cg9EO3T8ILRQaLhiR95VXIYL58BXjbnSV
         Vojlx/ax5QmW7Y3C18B5PFt28Iad5cVWYotFLnXjMoNRS33+bvyLTmEzN87woGO65NpD
         nbJYk16BiDk8FJKJZG7oUZPInoB1CToka9jp8Q+cH7bSa8EyHXtq64xDDQTN7DJL/cGN
         UB2y4Xa+8O40M0e4YMQxu3aUtzz8GB8jjZOBF1uUmpyeoB9zJpfuUCnpdNkdHJpKXAKo
         v2xGgeEIbvgWPftyjPywYzLUU0bRV2gAeQzGSAXbUeWTHSeJk01o8juESEbBAVjEBo4V
         SHsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847346; x=1798452146;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0CNGDPWbCF8fUKbK8gSRvC62bIHyujAld1Z6r8qbHHY=;
        b=2zzoXzdr+hUWHOU1oq43GAGggy3YhTXLbHCW404iPTfZ3+JGnVLsh4OOlQGaAyLROa
         03keVnsD4AiuzL+S8GmxdoGT4v4/OTxk8EseM9jFdsd6cOa9/y+6pwQ4hclFHDMyY6Xk
         p25gyd6+xqy4V/V3CRVq4vwDk8jnwdzBXc+GJ1MivpYwYXYi3noCLMjCsy6xHq6NM4c0
         KjrkllDtCPesg4XbwDdp5ZdscBLqbz0Z2lhyIaYS/S0+cpSUVjpCxr//DQqT1J8L5zo7
         tcENoqxyuD/YyFNIOJbUf+gbvALYw9tAVNm0P+1K2PofryYstE5wY1dccy5PKbyxl3x0
         q9RQ==
X-Forwarded-Encrypted: i=1; AL+hErGMvMu6WkW1Tgq0djSz0tnWIhPck8W0o4nDm8hw+1d+zM3C7aURF2mgNo8e0nmXLJguWBrVuhf7zig=@vger.kernel.org
X-Gm-Message-State: AB4q+uF50VRut0kW7Fb8GSjJoIBRzYa+1RlWww3v0AZQZi9IjTVYCWFC
	Zu3uT9Krik4l2oxApibuXtKFSWTNcYqkumT133R+LJgEwr4LNxyX8TE/0rVGlDGSuIaFfxepzIY
	W9KlIFQpg0NqW6cCOxEh0r5mUNNaWP6qntsqdRHA/WfmkgAvuyONg04y66+Pcfuc=
X-Gm-Gg: AZFdTZebm5Zapm8OTAPo8zY0IuEy8KaHUsaKNUHH1vLiCnSlx995KM7b9cHcwKOEIOu
	fhJFKxmpy3Uj6VJv9M4ANNP9Gnmf4XtSataz4giJKVZiUP92S1LElnuzBI7OWgELA25VyMFy197
	MWjNcp6HQtGqUD+yvU4ajGd6eC6WbcD3mNUJ4o5ZrOW0sLstkhlryXmjJIdBNmpRGtoXoMmuTjm
	5S3ZlL8p22SmYDnG+0nB3oU4euZGnLOAZ1Z12SLfpsF0AkCvH5jd1s4woGr1tPBRtggg72BGmsT
	ZLhpeHAR6JH0RfNFtjSgxipclaaDjyshxmgdCMxFsvJbJBCrMLfCirXpyL0hEUSeN4yzEWjB9oA
	X4uS1K+xmd/Dn5oZOrr1CVxY+IJQTwMGkDRT26PMQSa+/uDQPbJdVUBqjN9HK+QZEv63Ah/qzt0
	XI3ComLDI=
X-Received: by 2002:a05:701a:cb8a:10b0:1bb:9de0:25b5 with SMTP id a92af1059eb24-1c14e9cc84bmr8089948c88.2.1797847346168;
        Mon, 21 Dec 2026 02:02:26 -0800 (PST)
X-Received: by 2002:a05:701a:cb8a:10b0:1bb:9de0:25b5 with SMTP id a92af1059eb24-1c14e9cc84bmr8089866c88.2.1797847345333;
        Mon, 21 Dec 2026 02:02:25 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm22411882c88.13.2026.12.21.02.02.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:02:24 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pci@vger.kernel.org, linux-pm@vger.kernel.org,
        krishna.chundru@oss.qualcomm.com, rahul.samana@oss.qualcomm.com,
        yepuri.siddu@oss.qualcomm.com, vivek.sahu@oss.qualcomm.com,
        quic_chezhou@quicinc.com, cheng.jiang@oss.qualcomm.com,
        shuai.zhang@oss.qualcomm.com, jinwang.li@oss.qualcomm.com,
        xiuzhuo.shang@oss.qualcomm.com, mengshi.wu@oss.qualcomm.com
Subject: Re: [PATCH 0/3] Bluetooth: qca: Add QCC2072 support over the M.2 auxiliary driver
Date: Mon, 21 Dec 2026 15:32:18 +0530
Message-Id: <20261221100218.2834257-1-wei.deng@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <trkehvcb3j6cjtkevr3b5ofscft5473i5m4mjavdot2kgln5pv@levjlu3ywxwy>
References: <trkehvcb3j6cjtkevr3b5ofscft5473i5m4mjavdot2kgln5pv@levjlu3ywxwy>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXzyxW1QRosPFx
 hR56mOgvYKBlG0DQUi3s9dlceZvjl5fIfN+x2jE901W9nTPLJPObM7S0ovC5DJNR7sR/CjkaU0q
 8Vkvm73DeRbAdl32PtbGsrKIZY8dt80=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b28f932 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=9S7KtYqORQ4VMwPDD0IA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: vRj7nit579NVJLRk4E2u-PLTBEUQBwK1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX30pxEEIKsxit
 5naSmKKvpbITnhcdsPKofoUlhwDWwXN5/oWVApUf8KQCo+NKlomrWtvbGQzbZZj4Q8NV9pKv3sq
 0iAOuhc97WjcmNVCnLkgWtYuV7y4Nh5hWyjSmNZ2STMu9PrjSaHvs1pS0UN6b2r/cZ+wSr75vhl
 8y3hakGnTMq5NX4x1z/KkmtlULV1P7BORGYJxOfTVgxDy/r4UFFLhFrxk2uRgRR6sJ//SpMqM3G
 q6HmcqMzto4vZHDsI3O1exjF93vJtCKN9rzWJZogBR+tZIrLwND2HxJDNHoA4zkUsQsKaCNOOZu
 GmNBxu38EijJ16LT1hGzfindJU059+jmdUlLD/3QSry+rQUUGlK2WcpbglqV/immVNYTYYhDmLH
 ho78QkM3pCWzdMos7ordifEjL5UBIBw89CMlsG1Tnomc6/aOAOHEpH3ngXmNINKYQArcqlI+8UG
 XFmHXAlpSs4UD0Q2bew==
X-Proofpoint-ORIG-GUID: vRj7nit579NVJLRk4E2u-PLTBEUQBwK1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

Hi Bartosz,

On Wed, Dec 09, 2026 at 05:31:02PM +0100, Bartosz Golaszewski wrote:
> On Wed, Dec 02, 2026 at 11:44:02AM +0530, Wei Deng wrote:
> > The QCC2072 combo module is attached over PCIe and exposes Bluetooth over
> > UART. Like the other M.2 modules handled by the power sequencing driver, it
> > is not described in firmware and is discovered at runtime over PCIe.
> > 
> > This series adds QCC2072 on top of Manivannan's rework that instantiates
> > the M.2 Bluetooth interface as an auxiliary device, instead of creating a
> > devicetree node at runtime [1]. Since no devicetree node is involved any
> > more, there is no qcom,qcc2072-bt binding or compatible. Patch 2 uses a
> > plain auxiliary device name as the PCI ID driver data, and patch 3 matches
> > it in the hci_qca auxiliary driver.
> > 
> 
> Sashiko failed to apply this. Does the series have any dependencies?
> 
> Bart

Yes, it depends on Manivannan's auxiliary bus rework, which is not
merged yet. Patch 2 modifies the PCI ID table in pwrseq-pcie-m2.c and
patch 3 modifies the auxiliary ID table in hci_qca.c, both of which are
introduced by that series, so the series does not apply on top of
bluetooth-next/master by itself.

Also, the cover letter references v2 of Manivannan's series, which has
since been superseded by v3:

https://lore.kernel.org/r/20261215-pci-m2-bt-rework-v3-0-f4b4640f886c@oss.qualcomm.com

I will rebase on top of v3 and resend, and make the dependency explicit
in the cover letter this time.

-- 
Best Regards,
Wei Deng
