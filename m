Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608597;
	b=AQ9OmnmjKLhso3hKRMEUbwNs9nAPxXccv2SA1mbltQ77Ls3wNIFLkavPLeqFhQz/1rvz
	 81vWIOJONi+cee+1f7UVwbfqfinDNpN7xHAtyXmtrmQ5nyc0MR92JVCzZ9lsTVfBKKQnD
	 p0foLFBz3gXP+jYg7LZzo53zDJzd72LvjDkASQP9FUMo6KmG9TkDNrOTXZb9h/jdlBFOE
	 LXWC76TACS59MvrOqgDRN7e39Ef/kG96Fes0WnDFicTgx5efVo70v5gpmtZcNtjiTccUp
	 s1WP7jIpPZgCnJoJf1ML1/E0tqSC0vt1VjhUo8vHW3EbGxVO62KSjlfmgJi/djdi4sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608597;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RNtmgOmCll7+3LCSa8Q83MEABBo9iCoIrSHhkNfACqQ=;
	b=rkuqw+dM03gjCk3yKUXs0WSg6BVADRElpSpzrbTUhXSphLmjVbKAfTrMeuqs5eUG9jZW
	 y9iSg58ECXZ4ueCkhyd+DIIlEk19Xfbk1tZ4wlHhAQd4ciaDladasmtvpnweFGKe6cbNq
	 QhMS6RCnmxkK0TYcz6GhY0t5KChQ8Wi3W8rkgZvS6Yy2nYAIwFYFk6pFY3Vi8skll2CVe
	 wra0v5J3TN+xDsGIs6DgTrvVF0w2SDrfN8p8stzcA2H4K3uZE6gt94vtmNHu2rbLvVCWC
	 4jBceRqV8ID9WDZqZ2ln66ZitNc9HbkfavpuioS7GXfvLfJXHj25FwKLxiXqnDmrJGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a3gXR6cz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="C4KuXWO/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47492606A32F
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 15:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47492606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a3gXR6cz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C4KuXWO/
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEbnxu4129512
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 15:43:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RNtmgOmCll7+3LCSa8Q83MEABBo9iCoIrSHhkNfACqQ=; b=a3gXR6cz6lZL2dFa
	pFz3c32ATQT10AjnKJ+cG+ul1PEBQqgC2bxBaPyQLbxqXM5oUQ5yIcWk35VcO6ga
	9g0XmR+xnU5OFC4UxbjEqCnkd1XDbLo2d9nq5yS2YeH8wnH08Ivx9xmWTZR6N2Ne
	akeOf4EQX0ufxzEqazWARXOjo6Y8T6S2sHkVFAqOZOCZHwfStuqvmyXay+y3iEcM
	Aeaccx29kAjrTeYlZ2sT4vCXo2TyIH7m+ClYgk+3FzAGrObcsl3htaq0g0/x7uIC
	DgNJeZkdZNAtr+zdeYFbFzEYdxxYegiFkvMdBlryiOzDDkOX768NVgyhxvYqoWO5
	0vr42w==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyeaa5hs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 15:43:15 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8eeeab248d0so1226205b3a.1
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 07:43:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797608595; x=1798213395; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RNtmgOmCll7+3LCSa8Q83MEABBo9iCoIrSHhkNfACqQ=;
        b=C4KuXWO/OxYO+EziW6eVoYzkrA/Q7SKLxGx1Drcu1jYXVLDI1l1shvZuSY0HfCxNu8
         OAEzEsWoPdZkvX7jFrUeXrswiq/F4uF83bppdXE91DIWT8GtpAHxitOlKBf/MwBQ5RaA
         In/gOtqVy1TrcR4e7KqWEpkAOdH0yr/czVFJ2E1hHXeB9irTZufUzmEwgzC31fYhnBZz
         UHN9euc7sGN3nkJp0isqOdqMepmStXYrjc1bCASR0GpCqaEoHpiK9PlEGH/tmRDLsnJA
         r21ua8GiNN14reca6ByOq6tQOssKaWOJ63ArFTDlANejq2FFkjgeLLTN727KEX/Kxe60
         ZbQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608595; x=1798213395;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RNtmgOmCll7+3LCSa8Q83MEABBo9iCoIrSHhkNfACqQ=;
        b=mSnhau8zh1eNrWgpyv5210dcBfr6wKeAq27ZGu+llIuepH/Ws6qXrXg6YYWBlBjvNA
         lXVwo199+RjrbZOkTNwHX3zEu70C+pOC1fcKfzsdwPYU4MuiwoVnO7NVISrMLErupyJ0
         odau7boj7DUQ9um/5Mc3RK7oIZ5ZvUMpICtL/DgB5MgNNEWKERku+Y1i+HBBc7+RX2LT
         peZ7xAjKDsrO43g+l86O54m5rpgLX3P0Nbdjs0+b1jWFWPteAjHfjU14GHJ3u40KGxdC
         KxRbVgDS7E2qHhLhmv+zHwPdH6Ehtk9rc6Aa/nUUG9aqhWd1+V7gNyQD4JMx9vRJAFN9
         kVMg==
X-Gm-Message-State: AB4q+uH1YuJdtxe8/jChXcy/JtxOW65a+1oy3J3iBAsoPQJ7SsI7t7RF
	d2wYLDVm4iZfb3k/lryfq9YvVoUuUgRha+vUUp46POIVJsqnmzfRwxThPV5S6UA1BEO7iDIRYqs
	3I5fDzk8qZCFyhD0yro0sFLjYDEC9beJJad4AyzAxSCGwH6hIXl25QnoI/FQbHSI=
X-Gm-Gg: AZFdTZeMyX4OJPcdwY1Xz1AD9eJi1RT86JvIWeoRy7y+HjkjtL12m/jvS0AfVi3Etfk
	P9cT+2N4xSf6Bo/u738FfABw1QfmbDa8xFZuqK1bW/g9U+DJ5Bz+TuyWLA/azLLRx27loytKCr3
	8V5Z8Qy2yur9aiL2q33ncnspwdLCBNWWxXRY+UbMKXTkBuXeeuAQ+NJrxE7RIIK0Y8hzv5fJYN1
	h7juut6Lg2mFV+oiRE1o2SoEZf9KshBjsyKW1iWr4rdB+yUgle3hBx+phCFzq2PoV9PpYQeavh/
	wImLD5zuqwZUJSwaDEFl9+2U0UZmFUKMlE47KHO9qt41Dt+Qg9eZu/4UtmKsMfqpb6O0t3w8q9+
	rbScU8h80FeGUvPxtN6AjSYv2rUtAaq7qizCxS5JrLXqX8lPIcGpf5zQzwSeoUehii/OhQiDiJc
	JWoOBb9eP5g3FM39JWOg==
X-Received: by 2002:a05:6a00:4510:b0:8e3:fef9:e18d with SMTP id d2e1a72fcca58-8f22c56733emr2263579b3a.39.1797608594824;
        Fri, 18 Dec 2026 07:43:14 -0800 (PST)
X-Received: by 2002:a05:6a00:4510:b0:8e3:fef9:e18d with SMTP id d2e1a72fcca58-8f22c56733emr2263544b3a.39.1797608594331;
        Fri, 18 Dec 2026 07:43:14 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c0b2sm11012414b3a.4.2026.12.18.07.43.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:43:14 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 21:13:00 +0530
Subject: [PATCH v5 1/3] dt-bindings: PCI: qcom,pcie-sa8255p: Document
 optional global interrupt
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
Message-Id: <20261218-nord-pcie-fw-dt-v5-1-972d331ef5c5@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797608583; l=1137;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=oHVmThEyEtYpwVuUKFQSIyS8bTgP0H8nRjqeWT7I1dI=;
 b=Qivnho3KGpdVY2AHLaVt8JNihw/uocL/lOTpWfTgWQbBEaZAdsdkiWEE/CTqITfzpFWkuf/8v
 1A24DVhdhaZCpERJZUGTF0kQQrd1xKDVvGfnZCMrhrumegkmNK2AjdG
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MiBTYWx0ZWRfX6refdbnEQnRi
 vNQgew4WIMUne+pfNZpqchgpV9334ElNZBnyMoHKtoOkyp5rR40l0/N8CyDnolF5P2SYH1UcgHF
 hQzLs0XzbalOJWXequpHM9UFTeCwjN1bA2AWX7mwUzfnpjXLTbolbCSzLJfuq2+ODKak96ObrzW
 SS02KdiBFOJ3+G9qaz81Wp7g0oe/vrCWytsUm3Z7rMNAdJbBW6KxMMy1K/i9/DMFu2iPGVxt9mx
 /j4JPenlQH8GPhYWpLGXNmkwnDfICBNhNM3aBtHNpCKa1TU7+mjtQ8uyopdvr0pnCTGeKnh91dU
 WkvpVqXvaSk5IYwNzkjusnzwNydQxiNvlIYt7FgTiYJAHdCVNHfPgEfE8DRpptl/jnkl5rC5twd
 kP4VIryhJJ2fU0usvalr5gp7D59+5Dtn9WuauoMDaT5868ttgjzyGqn13HnOxstFBlDLhfwpmNl
 z0eesnxzzwGe1dB1d5A==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b255493 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=0iyuolUq905S1cVOOIUA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: UFRiEfv-O0PYsnWQm8OUVzgnUvXF7wa8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MiBTYWx0ZWRfX2zVDctUrmV+Z
 BnFnINxoiGRZ0T6bDvJ9WHC15d0qWN9Mj1a8YAO70k8W/xPXOSnGRyP1XOFeHrq2vaPZYJigqnx
 H+oQneAgS+c5RxdhELpyh7gNMV5b+zk=
X-Proofpoint-GUID: UFRiEfv-O0PYsnWQm8OUVzgnUvXF7wa8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180062

The SA8255P PCIe controller provides a global interrupt for reporting
PCIe safety errors, in addition to the eight MSI interrupts.

Allow an optional ninth interrupt to describe the global interrupt
while keeping existing device trees valid.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
index 1f2d098b8638..fb99741a1e88 100644
--- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
+++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
@@ -36,9 +36,10 @@ properties:
 
   interrupts:
     minItems: 8
-    maxItems: 8
+    maxItems: 9
 
   interrupt-names:
+    minItems: 8
     items:
       - const: msi0
       - const: msi1
@@ -48,6 +49,7 @@ properties:
       - const: msi5
       - const: msi6
       - const: msi7
+      - const: global
 
   power-domains:
     maxItems: 1

-- 
2.43.0

