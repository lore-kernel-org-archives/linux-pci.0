Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701573;
	b=W81VWUjL6u41/NpeQtRuTimLvsY1nno4vxuX3UJzB6I7KUzMWuhZwqaV4y6LeKYuAK8v
	 H8n8xkC5tj87GaOdHuij/8xaptWyOIV9arhWqaivzeTeQxnk19LD7FkVSICzM5zH9qXUy
	 Ejzok9wAoVGM218fTTpjTbIe0Gps+BbIynpxHuL9Aheh0bzbZZO5cMzXBH7yXy22YsKVe
	 W23QXJOwxPf6MwGOHWWvDsOE/PalIajCIOyb5UYnT/xLOaPeZcB93xSxhlNipyQr99rKB
	 VRXB0QK0I6GBK8cA2ys84Rdt2yeBP0sW2lF4m/Z9/rsfYRsa728gpxPbhgCa4bDkJVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701573;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5uj86q7F7LkX6mzwDRRRglcmI3knE4IgAb41eRt0U5c=;
	b=ew7wiw+ML8EGeJqme3ve5l6rwzWimmk8TrMqfmMq94iHoBCgCs5ZpqucG4iShJlD7AOK
	 gjDklrIjFPqR3QbTOXuhgMJERbPMfFCgDNgnHy/SUXQ+MwKUiVCzh8NhpaiOG0lHoGhdk
	 Ao1TjAsFblA9ai4C+ON0/dJnqGDkqBFsPEKkwtutIxyQuVwVQU3118MFMMGTsKTJLjTQC
	 0GeswTkGjsEVtamd8p0s1dhoRgFwnLKn1LBWk33hV640stXbz8MYrZ+y0sGkicZjPpkdg
	 5IBzdXkqErDqobLeeY99F8n1wXkPKl8Jypkwdhn3hVh2riCJqc3p0GNZ1uHQT8OEWeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MbSMQTg7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="jjBd/qcb";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23E3606A32F
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 03:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C23E3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MbSMQTg7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jjBd/qcb
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDT3H3223326
	for <linux-pci@vger.kernel.org>; Tue, 8 Dec 2026 03:46:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=5uj86q7F7LkX6mzwDRRRgl
	cmI3knE4IgAb41eRt0U5c=; b=MbSMQTg7JM0WAt8B6S7azij0gEe9oRhPHVysMp
	QWnVDb7sgpY+2TLrsBvdxux84YzwghiDwB0U3ESEM/9+FhLP6hGUmRio2ll08ChT
	FVPMoYZz60wa/t1JZY1GDuaC+3gRUm46nW5iwB/gT2gb5reeG8yl8J4s1kLw1J+q
	ZwYw4vf4I1HVHxOa8XCQoofBIeZtNpfkoj23dNHJvn7i3JkiAmmaf/mrMIr5fYVj
	CJuulBKPqTGJY+VfQ7s9BnM137hiGOqVC6DbnHqUEgfh4BYnCTOQLo2t5+GLiBbG
	0am2vGZ1yL7SvNaPE1ODEbo3V7CbZWNJ8hfaf8cNEbQ9yGeg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqskyhp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 03:46:11 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0329e57eeso3731375ad.3
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 19:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701571; x=1797306371; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5uj86q7F7LkX6mzwDRRRglcmI3knE4IgAb41eRt0U5c=;
        b=jjBd/qcbmuB9UmtPEH94EbgniruJ6BHjkU256yPiVy2s8/EdD+viSvn7SfTqrGJv+R
         Q58lYIvhFB+RfQer6tXbpO67PKAeEL2RDvpUBPJZh12YYWN3bYu8HnGXiaH/XtJzC5N0
         6lJk8RjFaxgrzu6daxVk9vGjGqBgPfr5kb+PguwmNlTX58w7fB3+tSYcekDCx07EVNkr
         CI7SH+lKMHQI13EHH0i3yE8Wf98KVzKNFFC6YdUL0kDNWZmaYbjReMyON4u2Etl1a0Fa
         0t21tyjVaGgaU5WFdks3soG4C/TDzdFGeDGNQdef9qL4YQAtPNtJe7tgcBfAeDyN8nsI
         Bnxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701571; x=1797306371;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5uj86q7F7LkX6mzwDRRRglcmI3knE4IgAb41eRt0U5c=;
        b=xzhgwFI6Ur8BPgXzrHMI8oDlvcm+hT70klSZ8WGfDZcUgj3PmXP7Smqt4E0iCYwGvY
         vf5Xn6knRHzkSyMZ+gEQ9u4UQtEl6UXRj8fIw5C7a8vsV26psVOuDMa3YR3uOk2X7Jxw
         MeDuYzrTUqWyNxjf5LduxJSt51nDxeM6VjB0d5swcljtjslO7MbVGLWSN//s9fE3X7SM
         E6aglGvc4pImHHuJHv4SHf35oXuk5+3KPN26kyVHLCO5z2Zx/306sR069DDwdbQUu58K
         mprZ/JrvklCtVUl4RGVsYhb0LJYs5C3jo3sSG5C2r2vQVqG08YfsAlDmRMDnNBkkv/Hf
         G9cw==
X-Forwarded-Encrypted: i=1; AL+hErEI73v9meUP1uABJeS0bNWk8VetT1DIqISUsgCr0FttdkPhqfC0hSFMbgefRwbiglH6eyZrvDFwwGQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3MB3FHxLfk1xyZfTwbDp7FwFqwyWfhEOSLYbkJhRT2XaRB/rZ
	j4MJYOyGeUhPFv0PymaZJYUmKdJRlyzwrUBVWfg9fmiElQBzGbEieClXkHMLWXDeRELGcBnXSy9
	hr4+8YRVWuil4kYReVm3qraLmyoYmbD2s6A31HSMBQoEwqEh9uT38LNwIao4gvko=
X-Gm-Gg: AZFdTZc5M3tbIy/8xSAB77ig+SfHGBmNAsUdT0b74ipAbPZxc4FZbziimXaaoKbDM0Q
	2aRpFxu9hkvLHyZuRorYNpdtdByZdmcvuLsdvoVspeW0hxZZbMNkAIGrdesZkKtnU4iEEzedPtz
	RXuvNA5UcH7OWzq7fWO8Zv4xOfhADleWXdXUou7B3e92PHH1Dg3G7yVecybIQwqPLmnI7wj9z+a
	TcVLKMUsSoNkRPYdEI/g/sMdUvJP8YSbI/UnsXYnEqtDEQ5kV3Glg4JFzxOpzDbdG4UmMLWqoAX
	vF7CK2arHdPtXijs2cyQ48owwqxnVsBiKZgEv2WAoaGQ7sb6Z54xuP0L7EpzmWMtaxVLW242sfF
	edMy92SOlN/+eXc/GFD4WALL3hMWQuvgKtH4QD0G6exVSgnD7P9hkkyAvlapVLik9qn0OCP76J9
	e1VdVl
X-Received: by 2002:a17:902:dacb:b0:2ed:b7bc:d2a4 with SMTP id d9443c01a7336-2f1ba24f971mr131373615ad.62.1796701571187;
        Mon, 07 Dec 2026 19:46:11 -0800 (PST)
X-Received: by 2002:a17:902:dacb:b0:2ed:b7bc:d2a4 with SMTP id d9443c01a7336-2f1ba24f971mr131373335ad.62.1796701570728;
        Mon, 07 Dec 2026 19:46:10 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:10 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Subject: [PATCH v2 0/9] clk: qcom: gdsc: Allow USB and PCIe GDSCs to stay
 enabled across suspend
Date: Tue, 08 Dec 2026 09:15:51 +0530
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAHB9F2sC/3WPyw6CMBBFf4V07ZBOxYKu/A/jopRBGuVhpxCN4
 d8t6M64meROMufMfQkm74jFIXkJT5Nj13cxqE0ibGO6C4GrYhZKKo2oNIxcwmAdwaViCzzyQF0
 FudnvrS61yqQW8XbwVLvHyj2dP9nTfYz48FmKlpjNio+2BR4HSlngLt1ilknMAWHwhuMXoUmvx
 545vY/mZvu2TeNYNKVhgmXhwiHp6BHgi8rFYm0ch94/13ITrtpvj/xPjwlBQlbsjCzqurK6/tW
 e53l+AwtWxe03AQAA
X-Change-ID: 20261126-usb-pcie-gdsc-suspend-7a99c6b62406
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Prashanth K <prashanth.k@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX2PUBqBUneLc7
 q2yUAd6DhduhkAy61io+gL2Uyd88fpikmceSTrwBo15VPW6V17mFSH0M+ju0ZfczPOgqxDr3NzK
 9N5Fgg/C9PgBntxQs4t/UUdExjULvoU=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b177d83 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=0qTSn6B3-eQCO6aYgLkA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: K1QIix_fhrPjMVUmm4GPvFf9FJbm-_T0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX409gY5lEcZ/o
 +3cAd400udYu1Y6F95sze06bd3MjmSGcBHrafqWu1PWdZ/m1mvdLvkuBCzXy8EwgjI6yIBerORw
 4P+0F0bAA8FIZVvHR7pdkr1ES4FDx1fp6l8EeTY/zR/pny9FvGryCUXj+B5lc3BJFXnSU6OuvaT
 tHstbdmxDY43+pw3fSwgiu4vHblNChyKge0Zg+wSlFa+/zpMI4RNs0O0vwBeqbCumg9KXRDHGq5
 zieDZIxHRaVRd3Ly3hjHORkkVA2TGQUg2q0uvDBTcAmfKj9Q0CRszXjUr/Dmn7xN2kohHb5PG9W
 2EmuJaLRWj56mZY92/8ZcF4/7/twe5rj1/LkqEjhj2Rtl1Ln3mkBCftPxaPtXMPx6mgVKwz4txk
 B8PCoMl2d6j/tGy6xIPpaXtmsNJZjs2FKD9uYKHtTQX942nzT74zeBK+EhlzRlPGGeX59EmHZqm
 TgKsjqdoL8apeaKgvGw==
X-Proofpoint-GUID: K1QIix_fhrPjMVUmm4GPvFf9FJbm-_T0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080014

USB and PCIe GDSCs on some Qualcomm platforms need to remain enabled
across system suspend for certain use cases, such as USB host mode and
PCIe non-D3cold. These GDSCs currently use PWRSTS_RET_ON, which keeps
them enabled after their first enable even when consumers no longer
require them.

These GDSCs have a HW mechanism to stay enabled during suspend while
allowing the parent voltage rails to turn off, with HW handling the
parent transition to active voltage rails. Use the existing GenPD
hwmode interface to let consumers request this behavior only when
required, and clear it once no longer needed, allowing the GDSC to be
powered off when unused.

This series adds the set_hwmode_dev callback for USB and PCIe GDSCs on
Qualcomm Glymur, QCS615, Shikra platforms and for USB GDSCs on Nord. This
also updates the corresponding USB and PCIe consumer drivers to use
dev_pm_genpd_set_hwmode() to control the GDSC dynamically.

The clock and USB driver patches need to be picked together on Glymur
to avoid functional issues, since the existing RET_ON flag is removed
in this series. This approach can be extended to more targets in the
future.

This series is based on top of below qmp phy suspend/resume series and
depends on it:
https://lore.kernel.org/all/20261203054827.511437-1-prashanth.k@oss.qualcomm.com/

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
Changes in v2:
- Included set_hwmode_dev callback change for USB GDSCs on Nord from [1] in
  this series[PATCH 5/9], since that change is dependent on this series.
- Addressed Sashiko's comments[2] on imbalance in hwmode during unbind and
  rebind in usb dwc3 controller patch [PATCH 6/9].
- Added R-By tags received on v1 and dropped R-By tag for above USB DWC3
  controller patch since it has changes.
- [1]: https://lore.kernel.org/all/20261205-nord-usb-gdscs-v2-1-a7902fa88247@oss.qualcomm.com/
  [2]: https://lore.kernel.org/all/sashiko-outbox-236076@kernel.org/
- Link to v1: https://lore.kernel.org/r/20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com

---
Jagadeesh Kona (4):
      clk: qcom: gdsc: Use GenPD hwmode to keep GDSC enabled across suspend
      clk: qcom: gcc-glymur: Register set_hwmode_dev callback for USB, PCIe GDSCs
      clk: qcom: gcc-qcs615: Register set_hwmode_dev callback for USB, PCIe GDSCs
      clk: qcom: gcc-shikra: Register set_hwmode_dev callback for USB, PCIe GDSCs

Krishna Chaitanya Chundru (1):
      PCI: qcom: Keep GDSC enabled during non-D3cold suspend

Krishna Kurapati (2):
      clk: qcom: negcc-nord: Register set_hwmode_dev callback for USB GDSCs
      usb: dwc3: qcom: Add support to keep GDSC On during host mode bus suspend

Prashanth K (2):
      phy: qcom: combo: Keep the PHY GDSC ON during host bus suspend
      phy: qcom: usb: Keep the PHY GDSC ON during host bus suspend

 drivers/clk/qcom/gcc-glymur.c             | 46 ++++++++++++++++++++++++-------
 drivers/clk/qcom/gcc-qcs615.c             |  3 ++
 drivers/clk/qcom/gcc-shikra.c             |  3 ++
 drivers/clk/qcom/gdsc.c                   | 21 ++++++++++++++
 drivers/clk/qcom/gdsc.h                   |  2 ++
 drivers/clk/qcom/negcc-nord.c             |  5 ++++
 drivers/pci/controller/dwc/pcie-qcom.c    |  6 ++++
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 14 ++++++++++
 drivers/phy/qualcomm/phy-qcom-qmp-usb.c   | 15 ++++++++++
 drivers/usb/dwc3/dwc3-qcom.c              |  4 +++
 10 files changed, 109 insertions(+), 10 deletions(-)
---
base-commit: eb481524da4687429ede41ac4609b0c1877345ff
change-id: 20261126-usb-pcie-gdsc-suspend-7a99c6b62406
prerequisite-message-id: 20261202100815.3144017-1-prashanth.k@oss.qualcomm.com
prerequisite-patch-id: f5c948bc3aac2330508bf37163b76ca4f81a0643
prerequisite-patch-id: 72edffafbf4a4622bddd0f4c28ecc3864601bc26

Best regards,
-- 
Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

