Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608602;
	b=Xi4CRKeLd8dktTkKs/+z3yO/zxIvc/7s5+ShBdhRGf0yh2ouM8fL3CNgoWr8xHoHVi4A
	 w9RuSmcneCSr6eGvc2JuVSrwb0+qQFRTgLzOSV5+bNJtSUyhCXSC9Pye55o8A+bu5Q9JO
	 rk6Nw3RGgO9HD6oYVlmcMtjKUroykYhF6RTLgKAjkhFNFJ3aQMhL3FtNAGF4ujwzlQTUz
	 UVfNS8MjjaX64I1JztGtHPTNC5ZoDS+WHJU21+oSNK6/GbLh0SMh7+gznu1AmR4jJgdnv
	 27rfUPE8AAcg9WGQcIF6jzvr1gNnCiD8h967bqfz7jtHaxfrnpbWdjj5kiHH6HyNBNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608602;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Dp7ObHWFcHL+ErvIpdjR1aDPlbalR6IyTBww4V+Sbhk=;
	b=kR+xQlGtDuXQDYEGwG4IyVoPWiAEFdwvFi3s5Ij5u1d2JSg/M9tRK/I3JN6BycUN3XXj
	 Qbt3SInO31D7oPdkCc5CJyAFmP2+WG5e6mOeAcMoCnhjUYPAvlh7L7R6UeVrzmAsIKK1X
	 HiQuUGcy5uLgVnbZWk+66S0eoGR8wxdyI3zMbLLJyczHqmGiCw3pQhBvkTKA5NQLvA177
	 FM0mxdQ7rcbU/GjN99YkGgX1GZVjzBQSde/GNT6rD/TMKtoBx7XEvbh7v75hNJJz6BVDl
	 f34FutU74vPgAlBuOGBak0x87+Eyh0607D17huHcF+UT6qXLdTxOqxG1LynnSNOTArA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WSLLDZ4r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ds6fT+wS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE34D606A32F
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 15:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE34D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WSLLDZ4r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ds6fT+wS
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEbfqi1925453
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 15:43:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Dp7ObHWFcHL+ErvIpdjR1aDPlbalR6IyTBww4V+Sbhk=; b=WSLLDZ4rXJV74ZUc
	H/6W9RhyJBNLRnju8RX348bTcdqBY8uMFW6rQPPZKkdVjg2yruconlPVSeOgHdNM
	0NaStavIbxImot+v69y4LJS0VjiIsDOtQhczGbaD81x/IKn6i8CJU7SnVC//IjTP
	xk9zUOhBySgMJvGztRuD5fq9FjUfjiAvwi1O8ZqmIUV1UrmMARbsV3So386v40q6
	qRY78l6c8qXUIAmyIdLXlcQAcRsV+nOT7fnbfbTcsHf89XM1RAfBYWjSLAP+yMc8
	hTTUeydy9AfoSiG2nHkrkPOV5YvWrthwrF05jgm6zwvojjN4jHST3Uzbq05Hyo0a
	W4sJOw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3rquv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 15:43:20 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2baaf7599so2459138b3a.2
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 07:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797608600; x=1798213400; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dp7ObHWFcHL+ErvIpdjR1aDPlbalR6IyTBww4V+Sbhk=;
        b=ds6fT+wSuLhIRQ1OqhF5seQpkBGvHJ7a9tG79HKwit1OH2LUN2DbATI8omF2B10Zh2
         U3/EwkHQoRC08yD0HtIECkEbwMFWze47pQY1WTIUgHUeZAjCqSphF5GHRL4mQfgBjGFf
         +PsSduXqi1nRtBN7AN65QutxSKb9zRTMUTYhFuKtlpwguaN3jUVGwgRUGc+yL/bPhcLQ
         L4XwEzRLEhPeXhpORCsDEBOlzAz9Ol7DOIxLEVcEl69vBm9hFwydbpMtKSVWHOmGgMHG
         EuUBB84QbPYoMk+rluNOipzEAHvvye8AkVOp0JR96zB1SyHh7VlgWTo+GyKnIX9YHndO
         1MDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608600; x=1798213400;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dp7ObHWFcHL+ErvIpdjR1aDPlbalR6IyTBww4V+Sbhk=;
        b=TxMxlNiV7DpUK+fWs46UrZDKDS3Exm/yK5/KuO1ngGk0HJHjf5GYtWRRsPjgwp0+xe
         ibLkS6hb6j/17QG61NHvARBNoflq7jrjMVp4uuuQiV40rHRW/TsMdb+/iJkqudT+FJjg
         kDN+4cDGtjRd40QCJ8GbqZ0CPNP3cydi0raPpPWwYEk0Wf/EhBpUiZO9k20kA3hB4yfX
         3kL+FpfspZTP9DVtS5A4ooYmrAw0GvsoBFdrJri65juMyTo9yOpw1HtX0bE5Mm90jbSC
         9HgNXccZQh4abz0Zml0d1Khwh9pNrT35R806E4bt4t7dQMxvxkjsNSZvps4yvhzE6uTN
         wVNA==
X-Gm-Message-State: AB4q+uFdpzp5/5f3sTSX4Bo7D0dZsQjiGn4MDZ1kLB+H5cSfnTPfslRA
	DlSfeXncHAwORNVhvzQy4bGhcbc/hdNlBWTWbB7G4QqZjwmPYVMq19qRGgfY+iSc9ZueVUT3MBV
	8pJE/wYqVkKpju54hgBJZO0GyHb0rwT6sN3opdLuFsb5uBGJfk35kffYheynfZDw=
X-Gm-Gg: AZFdTZe5upKyXRrexb8UXgyGLWjkImhwZzfeBNpstLaaRVAiUgXvQgncgKs0H0B045f
	FWsmNA0p/a/MCflRRcabfmEH91yxFEKozHKBz374z+uoAEFfxUKxpcdmFUtGbTPiAyX14efTLrR
	wrj23aqxMjB0/RRjPVckPm00Gx7wnEWrvgTnkNVKnMz7R5ubGqNUiafnDn+MsDII52oh08Vm9Hj
	kw9qvefB+gvtxr1zCGXWNP25Jhbas6pcy+zzwSBNeZ6lx/tc+iGVIGPv/JArDHmwzRb+FcHV9ds
	rX2q1aJp1MM6rbfKgSkF/G07owaOEHy1hEnXltz3BnpDYRQOBiJDlX4L8CbUrnkTy+sVKywTkF3
	l1GCygx2T6BwW8h5AHoVIxLJ3HBnNjS1AFpSbwuhVCm/y4IJXlkjApyZCxV4I2Texqj8V3PvH8S
	SpSsM+qHJD4mCqQ8dE8Q==
X-Received: by 2002:a05:6a00:6c9f:b0:8f2:280c:6b6e with SMTP id d2e1a72fcca58-8f22c5f24c4mr2541270b3a.57.1797608600082;
        Fri, 18 Dec 2026 07:43:20 -0800 (PST)
X-Received: by 2002:a05:6a00:6c9f:b0:8f2:280c:6b6e with SMTP id d2e1a72fcca58-8f22c5f24c4mr2541246b3a.57.1797608599576;
        Fri, 18 Dec 2026 07:43:19 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c0b2sm11012414b3a.4.2026.12.18.07.43.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:43:19 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 21:13:01 +0530
Subject: [PATCH v5 2/3] dt-bindings: PCI: qcom,pcie-sa8255p: Add compatible
 for SA8797P PCIe
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-nord-pcie-fw-dt-v5-2-972d331ef5c5@oss.qualcomm.com>
References: <20261218-nord-pcie-fw-dt-v5-0-972d331ef5c5@oss.qualcomm.com>
In-Reply-To: <20261218-nord-pcie-fw-dt-v5-0-972d331ef5c5@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797608583; l=1589;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=ojbo+iW4XyJp1oKU3lwonANWtWccVSnelPtNy7DTLm8=;
 b=/fO+NZvtjoUX/2QGVovBbaJbqB7mwdTosxecGgArNuzomQYznqjmsqJGeJkIOGmtOgH++02FL
 mBBWh39zQSZAbNKY1t1YiKHgFQISuzlVomK6+gOnHd0erbtza/l6z6u
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-ORIG-GUID: bfZ1AwsoIzyrH8iRTnGCcIn2sAaXr6mu
X-Proofpoint-GUID: bfZ1AwsoIzyrH8iRTnGCcIn2sAaXr6mu
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b255498 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=Zj0FbP3PS4Sgrxg8IU8A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MiBTYWx0ZWRfX0ZJZd85Zsi99
 W5Axmr+A8imAMZmIsAa6BlBBGJSI40N2ld9dY4auxq6mXvmZZrSXpdM6dVMpoit3aejH5T4bfT/
 YXrNM0eEeAh3DZv51og1C6tmG1TqKLfect4Kd7M8Z+UloifvutYvDStaTHePIryy2xjuTo6abGm
 RRuN/OSkLFSlndXQB5mtnBkYD1jElXjpRP/r/6AopNyrMVvbyEeZUJsO0OJd/b8XCBoQidkL8mt
 g211/EBAiEwy5eDzLRShTtRn6UfkOROaZxRxXMq1P7goOZRS44lwPhHyBpUuT9ogoeBlXR10G7C
 8HQgo663SlXfhedFjtLXPFO3ntl/RduehO6zThdtdScDmjB+EdIgtUlUwSDRUooYwwFYA5TPaw2
 tsoSXqXAztgS08C2zwAYs5EUS+S7i6VB5qpySGUsTp9BFcE5eMZiqAJsoMKGm+RmLP3ucmAdclp
 yHq0B1dqhZvkFaFQRkg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MiBTYWx0ZWRfXx1BHwEVv9bLI
 E8jfVgzZj++4ELMM5ccgy2BFfmfd7C49xVPHLwS9PXiGJmdGfogoxp10u619SVEIfFPmQq9dqjD
 OtZG2XY26k0i9jxrd52BKDKDRW891LY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180062

SA8797P is the automotive variant of the Nord SoC. Its PCIe root
complex is compatible with the SA8255P PCIe controller, so add
"qcom,pcie-sa8797p" with "qcom,pcie-sa8255p" as a fallback compatible
and reuse the existing binding.

Allow up to three "ranges" entries to accommodate configurations that
expose an I/O window in addition to the non-prefetchable and
prefetchable memory windows.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
index fb99741a1e88..36209aaedd31 100644
--- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
+++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
@@ -16,7 +16,12 @@ description:
 
 properties:
   compatible:
-    const: qcom,pcie-sa8255p
+    oneOf:
+      - const: qcom,pcie-sa8255p
+      - items:
+          - enum:
+              - qcom,pcie-sa8797p
+          - const: qcom,pcie-sa8255p
 
   reg:
     description:
@@ -30,9 +35,9 @@ properties:
     description:
       As described in IEEE Std 1275-1994, but must provide at least a
       definition of non-prefetchable memory. One or both of prefetchable Memory
-      may also be provided.
+      and IO Space may also be provided.
     minItems: 1
-    maxItems: 2
+    maxItems: 3
 
   interrupts:
     minItems: 8

-- 
2.43.0

