Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644151;
	b=q3KMxSCEqG5J3QNPRfirUdF3WLbs5damxjEfR7O2LWU5VhOIOZ8Lb2djiJJ5gaHwwlZP
	 mO1mxaqSqQLHnm99TYlps2Hv1MvUOtfq3Enb0haGykBwHIOeHMdFx1EgEaLKk0MqkUWS7
	 Mogad0UAhkcJytEo33l6QdWkLDR+jP01GKoZvJUQbEjFKeTNXxxMkTREqnprGNZ5RtpYj
	 mvG94cn26mGgDkmDF/lFy/juiiG/OVNcL6kfJBpoEA/DnXm1AFPn/JlpbB0SpIF1DEQvy
	 TqDi6B0w3O3avsUQYxZYOZ7ZpidbA0agQe+VvT88KqLNFfjIQ6hRCq3rKj4nJOEuINQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644151;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=88uzHf6dWoX3j0807rYS5PX/FxTZriDzZUvEhoYVRQw=;
	b=GMGbuIDSIl3yplyqjTaxwUskzBSEBZzWC7xqj4BQb9LV1kIfWvfTOVUykC40kwfkVZZM
	 pDc7tANKLQISv8t2oc5Gj+fs5AawoSnYjgROLVFjrjuPrXkzmlMC/+YHuVHIEZ/ttU3gQ
	 v4QhMyTXrerPd888FZXspxLxFHebOSNsjcUWiMxVmvsbtR01vbfUcK4JhFCHW9KYmWhqn
	 vhFApo64N79z99CxIoYgoKal3H9pmr4qupUieOScA+BERNaWDZ877arN6/aGVC9nl3HTq
	 yUY986pYBe5JvvP8x6+csoDto0RLhrgep64ReSpcvzyV6k/K/NyEP+7NTX/Cn+6bmTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VlqPCHgJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SVvBWRu6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E13F606A331
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E13F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VlqPCHgJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SVvBWRu6
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINR5Xe1770581
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:35:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	88uzHf6dWoX3j0807rYS5PX/FxTZriDzZUvEhoYVRQw=; b=VlqPCHgJbmoxFzwo
	xNKM72gn5HhuxMjMZgIJd3QIn2ZNT0S9bgZ6gn8DIzj8iIx+/nNi3eDTaBdkRn27
	LdVJDJmeklJq8HVLfAktkJsBOBDuHRgFTSN86MjSBDDTrg3bfe0xhRWiZUWuQmNZ
	QhnDvOJiUwFHuf4rA3EC2xLmQIobKmlOh5DLtFrAwWSwN5nGSZ6uPX8rhXgm8QIQ
	2iAlWMhvVEReoQO2YK3R7KayUISX96KiX17BEH41MjPErvj3c4jmFoFf0ihQK1GP
	3Drw+gVInE4uDqFCoqPzQR6fHq7yIizx+iIoNN9V60SoFFyFbDxHweKOjxIb61Cr
	3hSXhA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e2h98-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:35:50 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1655b89d2so1752851a12.0
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 17:35:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644150; x=1798248950; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=88uzHf6dWoX3j0807rYS5PX/FxTZriDzZUvEhoYVRQw=;
        b=SVvBWRu65FgaOxzOStFwEYDE5tb4NjF4QrieVuJ2X1+uyyz9S8L6dmhP4U9R5V65ne
         jrjBY2d4G5323R9V3Ej/nxYfolPRXuLeYTT1yzLXPl/uUh3exv6gIpc8jcNB6fNgVwz1
         x2Pz2pYYIHcBMPZkeJi8VEIVOkAuc/Ma4P1D5N6pAFFKxY+VjFuEypuutlYG5W8YDFe+
         94m+z3PhOfozxNDGoShOuDJVCJpL3sM2D1w8LvIu3IvdMcblLX/LgM/fnNWci10DGEyI
         43gLMnxhWQwUlYvewhlNu+k+F4NUGQNrgX/E6KtHalToqkbidqXFhRQIdUtv7P2sg4H+
         DC/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644150; x=1798248950;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=88uzHf6dWoX3j0807rYS5PX/FxTZriDzZUvEhoYVRQw=;
        b=buPMJSBQEM1sugsK8CDtLuqrj0ZqkKATzoNBAiNHpdLJBvRygUuiZieN2IS8CKANip
         JfzARMu1aABuojx0WCafWwZC6CrGpnKrDxGlXxRhmEAxd+MTkHzGI5Gj0+36KWhcU+tP
         WH5opnbK8GAms7v9veSWYqgZ8u7OuoM93Tlqhtlkfq/dK4hGCcdhZUWHOFHaBtkBLp5M
         kTzUP3lSNY6XcP3NYxoA1xtoEAuH3OB86O+GRife3ddW1q249EYe2996ISOqEGxj9hzx
         5B1NTQDEl8d1PmbiQMsJZruhphYrR3B4aTuSvCS/9/sbsZvYalF+j2LKOjfYt+o4SWzF
         6lpw==
X-Forwarded-Encrypted: i=1; AL+hErE5LSGMKlchzl4prO0txxN4Rm7JFanieuIWX/Qa3v6vs3uwZywJ6ZJP1Uwjqgj51rBtw/GQjE6J66k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEf3heNGAQceSucl+BQusUobOp4uCZGOEhz9mdXF7xDKB2YpOED
	kUTBCZ51wsw+D1NXxAppZDi2ldpQEJ/D04kezwP1OipJSgzS9LdPnfZ3nQ4ZRT6icwvpM/wO+cb
	XsE7d3qKJraNGuigo/aYBXD2bMc6K3P/QDiBnLiisgftzIIETC3fSWxF+hWiioec=
X-Gm-Gg: AZFdTZdH2ffGxcE26Oli9KoF5mwQbrZ6XuJnIHUzOOBQlRm1MjTzXNpuPK+trZAbxV4
	xztqx6E9mKoJoL/kGEcoMhFHMJLgQgn2+cfrttvI/mb/EXDRhXC9kyDXHEskz2byX00fbclnKok
	RzIee0V/JFxCItfU34HOMjvegrVLqbL2b2QIfDlF99tAfyOeIFYowQKcyan96sUl5cXkShmU5Ie
	oeBvwRE1YbVlQBcH4rEUFGVqUw+tO/YAVTQ4etRq0WE0TSJJGB100GE5/XEV6ZeDwFYh7ytGMOO
	IFjBGlUA99lkvvp6+lqitHIvE2HESvwurbqzM5ACwJBa8cP7qXnZW9wxRo6N76I40tu69Y9zBsl
	5CPjpClKJWC/HfUS1iIQ+dCrSnWgWADDHLW0aUk0c7fqaR69XRxVs96AY7pNBAi6r3zvkSTIqkS
	Q+FkMzSUJkajrdhDGLiKs=
X-Received: by 2002:a05:6372:4591:b0:425:fb91:cc00 with SMTP id adf61e73a8af0-42cb6a9f6eamr327237637.17.1797644149909;
        Fri, 18 Dec 2026 17:35:49 -0800 (PST)
X-Received: by 2002:a05:6372:4591:b0:425:fb91:cc00 with SMTP id adf61e73a8af0-42cb6a9f6eamr327226637.17.1797644149443;
        Fri, 18 Dec 2026 17:35:49 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:49 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:45 +0530
Subject: [PATCH v2 09/13] dt-bindings: PCI: qcom-ep: Add Nord PCIe Endpoint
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
Message-Id: <20261219-nord_ep-v2-9-1e2287dffd23@oss.qualcomm.com>
References: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
In-Reply-To: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Kishon Vijay Abraham I <kishon@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Niklas Cassel <cassel@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=2688;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=4/FRjVdFxPPmWyB6hDlAiOERHV0+EVw5S6f+7IvxUPo=;
 b=pkbm9g79rd/9KBS5J4IyH+d+yOcU30VWhmplq+aDIezDU+aojVmVshFE80JyX9jOgtmyiPe5U
 ui9vD5NV9dXCz+r1uARgLX6mXupgLubeRsRPKbl/x3YDtm8EQX12iZB
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b25df76 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=BnhYePjR7n-mAfQZQesA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: 1XcVMVQ3zVComxbFGaRx4YFPckOtg8IP
X-Proofpoint-ORIG-GUID: 1XcVMVQ3zVComxbFGaRx4YFPckOtg8IP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX+a9rzYbQrIbW
 LJBvTNuYheTfKIdB5z8HWEzPtyXZLAP8dv3SLycos5Se3FRLIV7P+iu6He1BYZTffrfCSg5MBYm
 Dd+jXddgSjvNgxkgEozDx7uZ2Ap9BevFe4mkp4ef13yAMlCYK11eIRNF1D/6EZEHVik1mjHwuTH
 vzMBTyk/Q9qxDbPgMp21hpfP7EdWItKlUWDB/A7FyvtYe+VPoNg3vwr5jLmXywD0eKFbYh0SSvG
 vb5E/Rt7LQOtWER6VfC66fpFbr6Cz30bqdlOCHVqoWJQQUu1LxUfZQQf5mxHQozZTQi6FNtCM5K
 7w6W0ZrfoQcdqdAgenZ2RQaCiRQPDyGt5vgdbPxTi2I7uH2GB8eCCVCcVKTB0P03GOz0uMz2Da/
 C04mne274ev+Cm0BE+jvL/1W4cE8lirPjK2DDvf4M8FdnZxqmipUK7Y8NJwZ2wCe4JF3IjQ0mng
 P9Umnl/4w5qhA0F/JeA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfXxCZexCxCaclE
 MaesIHPYTdJ7GIfvDVGmGIuSZ1W7mbNdeGissgoQRoXg1Pe6HueOy9o7p3MrISIL/XFbILMTHFA
 ttEggxAAnu/MIZ/KlUZ/OAdQOmVGd1o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190006

Add the qcom,nord-pcie-ep compatible for the PCIe Endpoint controller on
the Qualcomm Nord platform.

Like the other DMA-capable controllers, it has three interrupts, requires
an IOMMU and uses the same five clocks as sa8775p. Nord additionally
exposes a dedicated MSI-X BAR as an eighth "msix" register region, so
permit it to carry seven or eight reg entries while leaving the other
controllers at seven.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
 .../devicetree/bindings/pci/qcom,pcie-ep.yaml      | 38 +++++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-ep.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-ep.yaml
index bed9a40b186b..9a6a7f6f7f62 100644
--- a/Documentation/devicetree/bindings/pci/qcom,pcie-ep.yaml
+++ b/Documentation/devicetree/bindings/pci/qcom,pcie-ep.yaml
@@ -13,6 +13,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - qcom,nord-pcie-ep
           - qcom,sa8775p-pcie-ep
           - qcom,sar2130p-pcie-ep
           - qcom,sdx55-pcie-ep
@@ -31,6 +32,7 @@ properties:
       - description: Memory region used to map remote RC address space
       - description: BAR memory region
       - description: DMA register space
+      - description: MSI-X BAR memory region
 
   reg-names:
     minItems: 6
@@ -42,6 +44,7 @@ properties:
       - const: addr_space
       - const: mmio
       - const: dma
+      - const: msix
 
   clocks:
     minItems: 5
@@ -185,7 +188,39 @@ allOf:
           minItems: 2
           maxItems: 2
         iommus: false
-    else:
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,nord-pcie-ep
+    then:
+      properties:
+        reg:
+          minItems: 7
+          maxItems: 8
+        reg-names:
+          minItems: 7
+          maxItems: 8
+        interrupts:
+          minItems: 3
+          maxItems: 3
+        interrupt-names:
+          minItems: 3
+          maxItems: 3
+      required:
+        - iommus
+
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              enum:
+                - qcom,nord-pcie-ep
+                - qcom,sdx55-pcie-ep
+    then:
       properties:
         reg:
           minItems: 7
@@ -263,6 +298,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,nord-pcie-ep
               - qcom,sa8775p-pcie-ep
     then:
       properties:

-- 
2.34.1

