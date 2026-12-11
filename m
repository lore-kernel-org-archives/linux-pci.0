Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.148.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969390;
	b=wuU60vwh213DlrIdGmZll+kKTU6yyKZ0Q3+9e9R9azJczYjsCvKlvOuWXXjJ0KaYqkzk
	 W/Po6e3J9JTB0wpPofgR+aW1tEyIlXxc/vWm4Te8u5FUtV55tcWWkGEUp/2UE+fOzTNoy
	 0GOH3sd84H7FxV8KdlJInaaSOu66hvyE/MWs/0L6tlCfwhd8W2OI6iMJygMFYEoCFk+/i
	 4OTqFJmHQL5k22c7LqyDpnVUjDQtpcxC5RZF8QHsqVPitOwMwMFsv45djvl571MZpbD2N
	 XFMvD8fMNhqEJGk8TQZZXZ6juCoBxtm+PSSMLN6V1i1N0uQ8Z3C2kiJq2XWkmEbUYGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969390;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=9HOkzDf6EdO62KcYl0VPl3pRIitrAKCpaIbAJeFnCDw=;
	b=oOWQvQvTK1hpV801lKe+nB+zNOOAbao8jPNnww3OtFoOgW7IbGS/uN9kPYwu+I60uScZ
	 Bsu1D6zSINFBQ2vTAuEXjQ1dyiiYeCxPXXLwIw5KPK1QbBom1s5sWc/za1u4Zowg4Jd/Y
	 nwo65e0iuEkFAIs4ArBY36dRs/kFCtaJp3GmIheVqfKK943zwbq0d5AuEz8ublxhmCzSW
	 NzH96Gw2nDFyiivoGjQ28V4NJj731syKNj6UDTM0yOm59zcvi3jiCgMmcprVnh9G8ftER
	 54gxWJiyy9AF0cm0vmbTOFO+sj/aW4b8VyAJyL1CkyWuPUZCb0ixXe5yM46M8xnrMVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=bwx4Goi6;
	arc=none smtp.remote-ip=67.231.148.174
Received: from mx0a-0016f401.pphosted.com (mx0a-0016f401.pphosted.com [67.231.148.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B747606A335;
	Fri, 11 Dec 2026 06:09:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B747606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=bwx4Goi6
Received: from pps.filterd (m0431384.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4ubA2909111;
	Thu, 10 Dec 2026 22:09:39 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=9
	HOkzDf6EdO62KcYl0VPl3pRIitrAKCpaIbAJeFnCDw=; b=bwx4Goi6rumzcPiK5
	DGOIQma1Ft9npXx9drHUiK3HBSnwFo/plUoflXCol+J6cta65asvR932FPqokouU
	5tMP2DuOMH5c7XHtcheBVxAT9NdDAhC44/jAyBDFihW6qYQv+pm10oKocS332Ux7
	wEPHVfDNJskro9y7cnxtrz78mFHaweZlA7tIIjs1WoHHXGJa2hdfmg+YRro1b6Qn
	JJd/KAcNDFzCerVxwGirsPmiX1vH5xAY7C35GoocqU+s8S1q3EzXIt/P5HnD33A4
	6kOh3cRWUJrka+5rbxDpV2ManTZNs9Q+bQGxDaEY43A/Uad7cnTZS/ALQSUQx0HT
	I3EXg==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jfrsc5rcn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 22:09:39 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 22:09:38 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 22:09:38 -0800
Received: from sjc4ccscust-vm06.sclab.marvell.com (unknown [10.110.24.76])
	by maili.marvell.com (Postfix) with ESMTP id 119BC3F7091;
	Thu, 10 Dec 2026 22:09:38 -0800 (PST)
From: Shailesh Rokade <srokade@marvell.com>
To: <linux-pci@vger.kernel.org>
CC: <dingwei@marvell.com>, <salee@marvell.com>, <srokade@marvell.com>,
        "Andrew
 Lunn" <andrew@lunn.ch>,
        Gregory Clement <gregory.clement@bootlin.com>,
        Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
        Rob Herring
	<robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
	<conor+dt@kernel.org>,
        <linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>
Subject: [PATCH 5/6] arm64: dts: marvell: cp11x: Add syscon property to PCIe nodes
Date: Fri, 11 Dec 2026 06:09:22 +0000
Message-ID: <20261211060925.1324058-6-srokade@marvell.com>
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
X-Proofpoint-ORIG-GUID: Rh1uri_RWFZiO9JZjMxRSYu6_BKVwTwW
X-Authority-Analysis: v=2.4 cv=LK7z05W9 c=1 sm=1 tr=0 ts=6b1b93a3 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=TtqV-g6YmW1Jfm2GSLaY:22 a=M5GUcnROAAAA:8 a=Gx_HRtfH-uUaL27el2AA:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-GUID: Rh1uri_RWFZiO9JZjMxRSYu6_BKVwTwW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX5ZMcixSlRNJb
 ot3ERKjgQ0UbecZCQJIBTR5ZYr+4O0yHhHR2ZTLFOsd8UUIZeuVgZxaq9zdQI/hdXvOWSH/HQWX
 0Y3Zj9iq8bKDsz0JUruo/9xrhoWr+vcdvRpEDMM6pKZKjo5GUI0FP/plYyUHAZnvZvoR/U84HYa
 NqTiQgxkdRqCfc0/+Ch3yz4kNJ90H9uiK4XeSM6+f9fz2pBtHLe0DFOV21NgJw8qs966mqVWdTA
 HJgjPOJktGZu4DexMnw1Ef+lHGNUcjHHzZE31jOH33F6sJcnvvemlSkRetpc4N7MTPiund/l0bL
 xv2C2MMzgIbPJhApT6jQyYOa9GpVCs4vpr+2UrhDtCN3abh/seKc+s9TPl99oFno8Sgig1sc0wM
 DAU8N/EuTBEWoYH4oPij0h9SKdnYQsfRhqeDGx7RMYvSzWn4iravG0X/voqWjMpUf9zphPEviiM
 n+ji5VjOZECy/YK4xaw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX7HYUrTnOzz/z
 6EJKG89C9qH9/NSD2dPwaEwnQBsgm2jsJaET0lbnvSPJyRCifPZKQRgTLVhbd4GO3xpm/KNwiRT
 rOx9iIaydxShpq7jmxYSSDNxsgLJK7o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01

Add the "marvell,system-controller" property to
the CP11x PCIe nodes, pointing at the syscon node,
so the armada8k driver can reset the PCIe MAC.

Co-developed-by: Wilson Ding <dingwei@marvell.com>
Signed-off-by: Wilson Ding <dingwei@marvell.com>
Signed-off-by: Shailesh Rokade <srokade@marvell.com>
---
 arch/arm64/boot/dts/marvell/armada-cp11x.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/marvell/armada-cp11x.dtsi b/arch/arm64/boot/dts/marvell/armada-cp11x.dtsi
index 39599171d51b..b20dab0f0a9d 100644
--- a/arch/arm64/boot/dts/marvell/armada-cp11x.dtsi
+++ b/arch/arm64/boot/dts/marvell/armada-cp11x.dtsi
@@ -551,6 +551,7 @@ CP11X_LABEL(pcie0): pcie@CP11X_PCIE0_BASE {
 		num-lanes = <1>;
 		clock-names = "core", "reg";
 		clocks = <&CP11X_LABEL(clk) 1 13>, <&CP11X_LABEL(clk) 1 14>;
+		marvell,system-controller = <&CP11X_LABEL(syscon0)>;
 		status = "disabled";
 	};
 
@@ -576,6 +577,7 @@ CP11X_LABEL(pcie1): pcie@CP11X_PCIE1_BASE {
 		num-lanes = <1>;
 		clock-names = "core", "reg";
 		clocks = <&CP11X_LABEL(clk) 1 11>, <&CP11X_LABEL(clk) 1 14>;
+		marvell,system-controller = <&CP11X_LABEL(syscon0)>;
 		status = "disabled";
 	};
 
@@ -601,6 +603,7 @@ CP11X_LABEL(pcie2): pcie@CP11X_PCIE2_BASE {
 		num-lanes = <1>;
 		clock-names = "core", "reg";
 		clocks = <&CP11X_LABEL(clk) 1 12>, <&CP11X_LABEL(clk) 1 14>;
+		marvell,system-controller = <&CP11X_LABEL(syscon0)>;
 		status = "disabled";
 	};
 };
-- 
2.25.1

