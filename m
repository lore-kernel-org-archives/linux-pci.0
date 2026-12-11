Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.156.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969380;
	b=386gss5aTJssYQQlJiv+uFDURpLc5su1cYJruyVqsCv09NZtGc2dKlpaZLGU1S8DL/j6
	 S89TNCW8/jlfMcZlI01i2MpB9sv6mtpqSAdXm6QbwCIIwswwuJnPQdskC2JxLyd5+TGY2
	 tA03vlXGNodbnz8R992olcSjZJrEixK7O/uikOh59oqHVp1FReDz4MskAcQDlM6Pf0xZ8
	 1JkdZzgdmFtMZXT30Pp9S3wEOzYfx/LywsuYj9F5VhFrOpNJC+R4jaxVqaGOgQEwopMT+
	 qFlkp5/V+ORiKJuf/rvzRW/Gp1R6vlCBMz16r+upz5U2MYS3Jr5L41T2yxX3WvmPVbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969380;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=xWrIqzBL8kd8HU+xXX4FLxBQnAciTwSqClFxpjzhd/k=;
	b=xGuN1j1d6sQ3EXwamta8MpgYDODWp3NhEIFf2niU7zbxJ1s96AJx25BDLkxJ6kdYcJd7
	 vpoR2f7nG9cdl7qd4KUUNyIXKnniJTcI6BScqghnM7Jjn8nFooIs2gI9ROX6En+0Do4Ar
	 DSXYkkKbbF3x1i5ftML3gtE77xr/+xtmQHPq7XU3JI2n6033KTcEak4X4VC3CDX4mPDwT
	 08k+Ub+6Pv4FQKLNYVDqYjtoDWfSGYSTLRYhh+7Pjp/15luqJ+SmId3CZ/3FQnNGrmoYK
	 OSK5gcIi5rtuw0Cdw7KblajfS+py19eb4nNsUanQlstk+DDmNO041/im80VDPGvAtIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=hbVxzOlI;
	arc=none smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58071606A31A;
	Fri, 11 Dec 2026 06:09:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58071606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=hbVxzOlI
Received: from pps.filterd (m0431383.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uikF2193067;
	Thu, 10 Dec 2026 22:09:28 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pfpt0220; bh=xWrIqzBL8kd8HU+xXX4FLxB
	QnAciTwSqClFxpjzhd/k=; b=hbVxzOlIaLdZvrBHTYaXE6CYcp10kpqc4thvlfw
	czz9tOx12si8AK6XUKJM6fIe8Sap0hm2ek07dSwqq1nvJrjJPN6TBhahQ+rFudro
	W/o3SIrCa6FgfqtnUSbk7GBpqYzvCBl6IO1WxYgz2ffSp+cwG0luGZUjxlwearEW
	plT0Jtkw5TjgQ5hGpEfVMrQV10iUSPJ/8A5cu9f0OY5hM+/iIn38I7iTDTxkwDOR
	k3PsdK72txkAZ3wYAFPv0E9YXSLyQJdk2pwZ4ds7gof+S+nOzwm1YVn1ew77IgDs
	arl9B9C9wEEMibTp9nddWSKEk60eiMMvzbgPonXxLc9goUQ==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jg65q1c39-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 22:09:28 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 22:09:28 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 22:09:27 -0800
Received: from sjc4ccscust-vm06.sclab.marvell.com (unknown [10.110.24.76])
	by maili.marvell.com (Postfix) with ESMTP id 9E3AB3F7091;
	Thu, 10 Dec 2026 22:09:27 -0800 (PST)
From: Shailesh Rokade <srokade@marvell.com>
To: <linux-pci@vger.kernel.org>
CC: <dingwei@marvell.com>, <salee@marvell.com>, <srokade@marvell.com>,
        "Andrew
 Lunn" <andrew@lunn.ch>, Bjorn Helgaas <bhelgaas@google.com>,
        Conor Dooley
	<conor+dt@kernel.org>, <devicetree@vger.kernel.org>,
        Gregory Clement
	<gregory.clement@bootlin.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        =?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        <linux-arm-kernel@lists.infradead.org>,
        Lorenzo Pieralisi
	<lpieralisi@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Rob Herring
	<robh@kernel.org>,
        Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
        Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: [PATCH 0/6] PCI: armada8k: Add device/MAC reset and Root Port reset on link down
Date: Fri, 11 Dec 2026 06:09:17 +0000
Message-ID: <20261211060925.1324058-1-srokade@marvell.com>
X-Mailer: git-send-email 2.25.1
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
X-Proofpoint-GUID: IGplaRoKmYNeZyGgzHvXVL4IeLx6T4M2
X-Proofpoint-ORIG-GUID: IGplaRoKmYNeZyGgzHvXVL4IeLx6T4M2
X-Authority-Analysis: v=2.4 cv=ce9HPXDM c=1 sm=1 tr=0 ts=6b1b9398 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=qit2iCtTFQkLgVSMPQTB:22 a=zj27bP4nqbqatonuOe0A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX+D1DVFAheymL
 Q0s7JzXQyDh/CDyvlOcqj8Zy5fz4LzhaV6CRljUWvlOU+6p5fPS/ZMPizFHH12LhbTinpegntsx
 XLswLzu/4x+2JTgWV7nt1Skarp0jlsrcQ/3ui0VpK/FZ166lgPAvKnWuQY2V3fDllK/sEd2OFdD
 npRCSftzYD6fyJn/CNvRj8FQPEoLbRbMcbNH6GbuqEum8QjiSKICH9nKN0eRn2W/dsT5HGHE8Zy
 Y6d3Zm3SlFBJIqCTXYK4Asb3RKWokSfdJOdlz9ESB3e48XZtSOMs67aP0ouoFm/h0UmwC8rT1vK
 d9sBlInPYP623zIq+40hYPJb3kxEckjYkMhyn6AmHTLGjYIz1dBErIcCj49h0ZPhGyFVM/mOp88
 p3NL1pYvxypa2/RRGOMNYS5j1pD0/LRsgY09+mQeqUS2KTCXNFOBwIoYsC6tEuLEjKPXSO/KiH5
 kJFDP9qHQ9JytVbDNyA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfXznwzIJ848+LZ
 8RHnmfEbhX9vJiAc2BLcWlDfArOh8evyS7SvGuWEmvgpMT1BVUHXx8eYCKBmynlzXit6bpxT0cO
 rKXStw8eU02HxK8i5pJocPRsFfQCPZg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01


This series adds reset support to the Armada 8K PCIe controller driver:
device and MAC reset through a syscon, and a Root Port reset when the
link goes down. It builds on pci_host_handle_link_down(), merged in v7.3.

Patches:
 1: dt-bindings: add marvell,system-controller
 2: cn9131-db: fix PCI reset-gpios
 3-4: device reset and MAC reset
 5: cp11x: add the syscon property to the PCIe nodes
 6: Root Port reset on link down

Testing: SONiC-adapted versions of these patches were tested on
Linux 6.12.41 on target hardware. These exact patches build on
v7.4-rc6 (the driver object and cn9131-db.dtb) but have not been tested
on mainline hardware. dtbs_check has not been run.


Shailesh Rokade (6):
  dt-bindings: PCI: marvell,armada8k-pcie: Add marvell,system-controller
  arm64: dts: marvell: cn9131-db: Fix PCI reset-gpios property
  PCI: armada8k: Add support for device reset
  PCI: armada8k: Add support for MAC reset
  arm64: dts: marvell: cp11x: Add syscon property to PCIe nodes
  PCI: armada8k: Add support to reset Root Port upon link down event

 .../bindings/pci/marvell,armada8k-pcie.yaml   |   5 +
 arch/arm64/boot/dts/marvell/armada-cp11x.dtsi |   3 +
 arch/arm64/boot/dts/marvell/cn9131-db.dtsi    |   2 +-
 drivers/pci/controller/dwc/Kconfig            |   1 +
 drivers/pci/controller/dwc/pcie-armada8k.c    | 200 +++++++++++++++++-
 5 files changed, 207 insertions(+), 4 deletions(-)

-- 
2.25.1

