Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.148.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969379;
	b=Y72A+QuWv94FrF7w/DgGaBIzaqHQGODDR5yitEJ0W7PfDSGe6dJS6l6NcKCOZLCQB39l
	 yHUuNkI3MjXStpYjIOaBQpwz5TLmoR++Da656NYc2/eivtM9aovnDBflHGATFkbDIs5hl
	 jUP4R1YfFeiAEZqtQlFbmCLM/jFPCe6xkkUok39ScT0fehwwP8L2gqskEJoQBXWlEravC
	 jBvRgBdNLVzIh0vm7lwOlR0//aLFEyEQyDnT0Yg7wMR8VAuLAcRBvfVChw9+aMmPxDdyr
	 oTvWT29ToS6qApmRVS4AS9axJoNfmN8YBI879cZ8vXH8O6L1dUB3CrzpCBZ/anin0wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969379;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version;
	bh=EMhdiNXrNlIvuD3PfKZoCyK6+Zw6SVwLO+8sf14lJ68=;
	b=bYpPeLwpGvAhCHHYoSCkj1+LY7mhzRD8Gzm5ly2Gmw/yWDkvxNcwmQSLQck93r1/AI+0
	 OLVBpj2zy45ZUeddWobQWWFRO4z04zcNgCwDR6GSOkqE3UwhhjlKa2ApZKROAZtwmXuzT
	 B9NCgiKu/IeCxxTAM1bTx5J5d2dgsSJQPAKSp7Q56nXkVgVbkiw8afYmK6YG8saKpF02j
	 zqw/CEX8gWTH7jJbJSGfE+yHbop6Bi+ml9zxATZMnGbOEiG1h7dBzwTTTXcfF3kph+wgl
	 qXZjBcyHvrrAEAJF/5MfD1YxUr8l0CQxK6eU9suBO4gAiWfNCbLv/CA8WjMRdrCZX9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=VQbphmT0;
	arc=none smtp.remote-ip=67.231.148.174
Received: from mx0b-0016f401.pphosted.com (mx0a-0016f401.pphosted.com [67.231.148.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B89606A31A;
	Fri, 11 Dec 2026 06:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12B89606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=VQbphmT0
Received: from pps.filterd (m0045849.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4v8Zp1814903;
	Thu, 10 Dec 2026 22:09:31 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=E
	MhdiNXrNlIvuD3PfKZoCyK6+Zw6SVwLO+8sf14lJ68=; b=VQbphmT0tzrF6oLQj
	8WUbE1hlgDBB8tIZa5w+UoiMYzrXlkSamfEumOPjoymykgBwPhCmTlUOVb+Cz60f
	ZfO2nyz2Mh962KdU+ohP6UjsBBNgMcG0mzALO6jLYnwFScU682ICWbsNoF73+t4C
	3Ak4ilvINzaJsaG3aRkTrPvYgr41VTpxU98wwxggs4EeyPhgRwQ1HEj34pCe3qSN
	O357y2pUxATWa3Fok1TivHY3YjjSaMSrXPro174N/em9D5qWVulmkthgGZRgqZTE
	hplhSH7YZi1oZLm4eiRXvlznnWt60+K5dm2Pgyh2SQFDxBN2spsYC1V/nfElvcaB
	uJwew==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jfrujnsgu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 22:09:30 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 22:09:30 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 22:09:30 -0800
Received: from sjc4ccscust-vm06.sclab.marvell.com (unknown [10.110.24.76])
	by maili.marvell.com (Postfix) with ESMTP id 0759A3F7091;
	Thu, 10 Dec 2026 22:09:30 -0800 (PST)
From: Shailesh Rokade <srokade@marvell.com>
To: <linux-pci@vger.kernel.org>
CC: <dingwei@marvell.com>, <salee@marvell.com>, <srokade@marvell.com>,
        "Thomas
 Petazzoni" <thomas.petazzoni@bootlin.com>,
        Lorenzo Pieralisi
	<lpieralisi@kernel.org>,
        =?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=
	<kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "Rob
 Herring" <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        <linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>
Subject: [PATCH 1/6] dt-bindings: PCI: marvell,armada8k-pcie: Add marvell,system-controller
Date: Fri, 11 Dec 2026 06:09:18 +0000
Message-ID: <20261211060925.1324058-2-srokade@marvell.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261211060925.1324058-1-srokade@marvell.com>
References: <20261211060925.1324058-1-srokade@marvell.com>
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
Content-Type: text/plain
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfXzhI9Xzq/NnOT
 Lnp3DGK0RAH6CquYK8N+kkrZqLonVdXULNcebvll3Uw0fkpOvwejXldpmFvcMIfyWo567k6o+vy
 c4r/8EibBSPSTNknxBAvq+UCnf83eWih/IfffzR+VFRMzXvIBplYMT3jNkD4sld8DTt/PmjCj7x
 pejZIKNQU0CDSCJOz3u+vwHnBhPU49Y0SEw5qCmEL6TSgsRAsQhh05UXUEzO8+Z8xI+eFuIlI1X
 kzw06Pf7uYk64PTMZgjEZY57T2x+gVcusmnoGYHoMy4UJ0HihecI9NH0sqzGMBZCZeBro0Ytv7k
 Pykj8l2Faj/jVGiEhMLUil/6C40VJ8mV542cn6MGUe4qVnY46zBJCEhewWVJlzNT5wZIO2IRgYL
 4UbNyw//X8keRl77XMK9WL0ihTAKHRZh+CPsOa7jmcIwyBLsu27uX2e6ydwgpe6SJLHHw5EdDsY
 4ziLzmhuj6QjuvUxhMg==
X-Proofpoint-ORIG-GUID: PAGwsPqoSa_eujAtEL8HkJ6hfDDOoqwQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX0ITHhdtq2Q83
 rjC4tGoyV7dM1/fAXwHXqTjhp1zPfYME/LOEOCKKBoTgdOBZxretLXVQikJYypKUlRBu/Idww5K
 dQZ3U9XOhoVNVRKZJqHZ8mhjYzNfM8k=
X-Authority-Analysis: v=2.4 cv=Y+RtIReN c=1 sm=1 tr=0 ts=6b1b939a cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=EAYMVhzMl8SCOHhVQcBL:22 a=M5GUcnROAAAA:8 a=nCGG1HoudC_hL8ZTEhgA:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-GUID: PAGwsPqoSa_eujAtEL8HkJ6hfDDOoqwQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01

Document the optional "marvell,system-controller" phandle. The
pcie-armada8k driver uses it to reset the PCIe MAC through the system
controller's soft reset register.

Signed-off-by: Shailesh Rokade <srokade@marvell.com>
---
 .../devicetree/bindings/pci/marvell,armada8k-pcie.yaml       | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/pci/marvell,armada8k-pcie.yaml b/Documentation/devicetree/bindings/pci/marvell,armada8k-pcie.yaml
index f3ba9230ce2a..e76e6854101f 100644
--- a/Documentation/devicetree/bindings/pci/marvell,armada8k-pcie.yaml
+++ b/Documentation/devicetree/bindings/pci/marvell,armada8k-pcie.yaml
@@ -66,6 +66,11 @@ properties:
     maxItems: 1
     deprecated: true
 
+  marvell,system-controller:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the system controller node, used to reset the PCIe MAC.
+
 required:
   - interrupt-map
   - clocks
-- 
2.25.1

