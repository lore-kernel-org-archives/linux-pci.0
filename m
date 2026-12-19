Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644138;
	b=mk8KXVhv4JgodW4hjybVmKdXgjCHUaYRe6830E3agqqS6mvK1/2UgVVN6L3y0aCCA1Dr
	 shobRS/3akE+LMNES9VO8FxMR5+8wu8DxLk758UkGgrYoepcg+xlqAtu6IcVyIooFOJxq
	 gJzSZpNISC3Jm3HNRNmld7CGCjaBxXA6o/Dyz7KkTWQ84OXXxjDmqoDQbkEKyKELgqjmx
	 6bPfayO0tA10hEPmZ4HqCI7S5HLnD5R/NIlavzDG4+a2AhB5wcMj2FO5vVt1234crL4Bi
	 zO0eHblIByDfOhhDxplwqEdZ1Ir5Y2zyO37OC4tuOJAtPMqyZuNjUZnvEbJRIzUYJZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644138;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O8EsesalrV9cXuLK9u7g90yCjkVxo627eRCsyrBfsSc=;
	b=PG39sRdleAl7ojYIXe5xVIcIwbOZb9yqpHH+NHv8VmOacUhPoABiH37Ev2QtOzMShiTi
	 yaXq1D/14uDJ5Y0nh+Bt8sHwXU+kGthsnNUlHKUuNf3hcMwp+UGyCg0wNDjZpJCJdCrni
	 PiRrqoc9roaa3nPz65r3N3+l9/pvcP9ChCLeWo07x1NzJBFNuGDX2eSqVNSCw2wqZ/R9F
	 LGKHdU/nM8xe8F6HBbJ5skEWiNdbuL2zDkKNiJr1bISSnvdlgoVp4y8c1aPxNsssF6fpv
	 h34apUVgzP5AdMKJhYFzJoQ0qOwcdjo9QSWhkfaRpPzxCNKk2x1uB3bP1Yi618geEbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyuMMIBU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FlH0bLwY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C207C606A32D
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:35:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C207C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyuMMIBU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FlH0bLwY
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQvNt3118752
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:35:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O8EsesalrV9cXuLK9u7g90yCjkVxo627eRCsyrBfsSc=; b=FyuMMIBUv08AsHoK
	rc0PjiMwQiINb2lzdly6g4dx/o0Y9siOm96qElBVoR1U3mM0W1aVhR2x1l+8XJYv
	/8lInkOReXt2doQMePqRY7Ee418Dmu/N9Zh3RPfL/uTIPwc8uZ8cLAK10x7EX7y6
	w015fGb7InnwGlYhEnIH6dM0zg7w8iNIOqyDtqed+JlTCRDA+P0ihCG/PqANg/sy
	j/A3GPy0rsNPC4EFkiucALGvLEvqinbpRaReLQ1rwJMUYxsYBjvPiUXVy+4v9maH
	4GJeyGzQJlKgKoq9mpB3YBFMqkpN4z+UoItoPpAGL5KwHwwfGT+x8GivA4CLRo4j
	UNKUQQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3tmjn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:35:37 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb8e8bccdeso1539755a12.0
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 17:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644136; x=1798248936; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8EsesalrV9cXuLK9u7g90yCjkVxo627eRCsyrBfsSc=;
        b=FlH0bLwY6e05Ivd5kGKfjNQOCYtR+sGVXoSVMfsDGvNpKdPoEpg2t/5H3FKVYheTOR
         DYKvYPlisTZ1B7XsMw3F1NZMV8b57CdRpxaMakIzR0qUE5GAYfTE3cjfRv2tzj81PoZn
         yOQZZ/lQZxU2DVlEYF7I6VWJAQGChvdg6DDPtHhGNYFhJyhnJgZ3f8fshkGbSr7rtdkD
         CUqXWdECQd1PlQYcDqNGF1CZia/c35fsBv4oijjm4ZOB5DREFsdJsFxqb5aup6y0UI5i
         tDh2wM72XLhcyfx6xRsk8jWvxB6UQPJ5GnzE0uYvgUcI5eUKo7mkJJ56En5rKjLSnaqX
         kzJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644136; x=1798248936;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O8EsesalrV9cXuLK9u7g90yCjkVxo627eRCsyrBfsSc=;
        b=WepJExXLpD+JkqlbyvpXK+ZuoqMsdOlGp5//cLYXxZ0tGX5PzckmR7yx894rcwsO0H
         mqy9D4463JgniI+isssn7Fho1N7yraaaIQzxxbJMG3QpYB/xHOYFjVx2GXh9fqjqKZSb
         SZsLuksCimCrSTbTQRCVP9IFl+btYzP9K4ryrASsSHSCIeX52j9GcKMeXHJLDFwY+gha
         VvBrlUNoL4eJoAWZtGjX9Mm4K/iN/6tFx+LCmE0hmZqEz0043Y3h4ZtC2f/R379WIsTc
         S7AgRFsXTQJlxPLEE456ijJJ9NVqBEideU8uD3CyU2LFwtzdUIJQN4QFOoW6YCGNt/yI
         Du2g==
X-Forwarded-Encrypted: i=1; AL+hErGvp1/ULE0lO08aE27vZTvxBKY4SVg1wylTp0oA/LKbrD3Ne7IQTD0for3+FmQBnTgf24WS9OypMmU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZxaRYVnLEVpL+izu0yBUVD2LwhxrYQxiHeDx3W5rGEe3zLRxB
	PVVWSlL2ooCOs6RhQZNL3o4NWnyaHpP/Dd+2s9RCaGkvMEq2aSDAIpvMOcRSZ1UN8HRVZYdeDy1
	436tY4KEftdgQn6zojE7LFfu4EMoM3EO5MCkOD+7acolHbETZbq76HfG0tXztlkY=
X-Gm-Gg: AZFdTZdmL7FmKkg0mmJMOvow40JAVF10LW9ZmDE37gRYbFg7dJKWgHt3i4PKIXeJ9G9
	DZssebRZhKY9CsKxBJ4QK/iHBYVnvqqNk8z0RySJenDZWntPdtCKdetNlp5e8iRvWeOeroRHHIt
	BDsBT7/MGHWw2SDWSY8mlSkfubak3Cypr+tfUc/Zct8SpLGdwb/MKSVuyN3onhmUr01VvrvW/a3
	d8flb4uK50ZrmNuwGdMbAzSobAi5rSNm1gGQxEos/tNZ+L0hKDavHkdZOb+lomqyJ0icbOLeTW7
	9Ft/j2Ndba1kDfkK/Bp/GwPhWgXRGsl74K/0K8ecAffHmNfDD8VweHcgF4nFTk48LR+9GPZub3+
	aJQqnwmMev5rpurmH1aZydP6pHMs29/x5oyJtdRyIBveXrAEmGrHTVXpGCEYNsQU8Jj1stO3yCl
	3uiOGajUikkzmC+8UnkMg=
X-Received: by 2002:a05:6a21:3b8e:b0:3f6:11f0:9508 with SMTP id adf61e73a8af0-42ccfd8ad66mr212624637.22.1797644136339;
        Fri, 18 Dec 2026 17:35:36 -0800 (PST)
X-Received: by 2002:a05:6a21:3b8e:b0:3f6:11f0:9508 with SMTP id adf61e73a8af0-42ccfd8ad66mr212593637.22.1797644135843;
        Fri, 18 Dec 2026 17:35:35 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:35 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:43 +0530
Subject: [PATCH v2 07/13] phy: qcom: qmp-pcie: Add PCIe endpoint mode
 support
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
Message-Id: <20261219-nord_ep-v2-7-1e2287dffd23@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=3292;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=52DEYufilcetmGPQg9Wd6e+ZAnJ+pWP+5tEDcbdtlHI=;
 b=c2p1MvRXcBLoC1T8rndBWQmr3qnxUH+aRfBnacrVlbt2YqcGWlRa4/TnEvILJoG3OOl0uc7Ud
 JLMAsC2hTWgByG0At/VazSM7B5z1rcxcBzS8ewKvwif4VyXAwRj8RsM
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-ORIG-GUID: _v73VQPFT69U7tURNNTcjWhLiLDPMHgH
X-Proofpoint-GUID: _v73VQPFT69U7tURNNTcjWhLiLDPMHgH
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b25df69 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=6UplpfP5sh12OrJsvicA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfXxD0J02jt+mvx
 nqfkmodBzExZGAAJQCHldTqxehXRvo91X20MebQ3n+Hw18YdAjjvllVFaSk5FlJmqnXfmXrjGUR
 4e0oyRdx3QA9A2tFBssGAwYxS+wkDzkmf14orJD0veP2uJkndZrnMd1aEqbLPb1rdiLJiN15ZLJ
 5aB8Fh1v/13R81i2RhLAofRsfou6kEdvD1pPlZf0HVT+U2j9qQ50U1O+/BDYvUT04SFrpoEVcsX
 P1AoZ15oWTb5P7xI97xONDCghVw3vs29ok39LbXY6OCVw0LXQjO5l0R5k9jsbS4Xu/o1k3V+8Ev
 w+Yxovz+dhNE4BMpaz26wLW+OVsKWnrJZ36LH+vXRPC2vbjxVnqZTMY717RejV0A+oShLlpOIIT
 5c2a1mWWKVCh5s0TbralDbdbNxN7+sMIeo2Hnx2uO+r0aP8lozetPB6zgQfIsf7JSa9tUHt9Yln
 5EBNjv5+iKGvJjrczcQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfXwO0YhsIbyvbK
 ZtYo5v4dHzbUp0LpQQ1GmXIQAZrfHg6/oV6PvIvyhUYSPhNSNAEdvA2DE26LC4MD7uJ1uwwHnTM
 niZCSG0t2Xdhg3vL/QeC7DfgqnzFHT4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190006

The register initialization sequence differs slightly between root complex
and endpoint mode. Add a .set_mode() op that records the endpoint-mode
init tables to apply, and an optional per-config tbls_ep delta that is
applied as a second qmp_configure() pass over the pll_common/txrxz/pcs
blocks when the PHY was put into endpoint mode before power-on.

Configs that do not provide tbls_ep are unaffected and continue to program
only the root-complex tables.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c | 26 +++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c b/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c
index ccdb7748a9e1..72a4f1e5f10e 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c
@@ -13,6 +13,7 @@
 #include <linux/mfd/syscon.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/phy/pcie.h>
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
@@ -89,6 +90,7 @@ struct qmp_phy_cfg_tbls {
 struct qmp_phy_cfg {
 	const struct qmp_pcie_offsets *offsets;
 	const struct qmp_phy_cfg_tbls tbls;
+	const struct qmp_phy_cfg_tbls *tbls_ep;
 	const struct qmp_phy_init_tbl * const *pll_tbls;
 	const int *pll_nums;
 	bool port_split;
@@ -121,6 +123,7 @@ struct qmp_pcie {
 	struct reset_control_bulk_data *nocsr_resets;
 	struct regulator_bulk_data *vregs;
 	struct device **pd_devs;
+	const struct qmp_phy_cfg_tbls *tbls_ep;
 };
 
 struct qmp_pcie_multiphy {
@@ -930,6 +933,7 @@ static void qmp_pcie_init_port_registers(struct qmp_pcie *qmp)
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
 	const struct qmp_pcie_offsets *offs = cfg->offsets;
 	const struct qmp_phy_cfg_tbls *tbls = &cfg->tbls;
+	const struct qmp_phy_cfg_tbls *ep_tbls = qmp->tbls_ep;
 	int i;
 
 	for (i = 0; i < cfg->num_regs; i++) {
@@ -957,6 +961,15 @@ static void qmp_pcie_init_port_registers(struct qmp_pcie *qmp)
 		qmp_configure(qmp->dev, port + offs->pcs_lanez,
 			      tbls->pcs_lanez, tbls->pcs_lanez_num);
 
+		if (ep_tbls) {
+			qmp_configure(qmp->dev, port + offs->pll,
+				      ep_tbls->pll_common, ep_tbls->pll_common_num);
+			qmp_configure(qmp->dev, port + offs->txrxz,
+				      ep_tbls->txrxz, ep_tbls->txrxz_num);
+			qmp_configure(qmp->dev, port + offs->pcs,
+				      ep_tbls->pcs, ep_tbls->pcs_num);
+		}
+
 		if (cfg->port_split)
 			qmp_configure(qmp->dev, port + offs->txrxz,
 				      tbls->port_split_post_cfg, tbls->port_split_post_cfg_num);
@@ -1179,9 +1192,22 @@ static int qmp_pcie_disable(struct phy *phy)
 	return qmp_pcie_exit(phy);
 }
 
+static int qmp_pcie_set_mode(struct phy *phy, enum phy_mode mode, int submode)
+{
+	struct qmp_pcie *qmp = phy_get_drvdata(phy);
+
+	if (mode != PHY_MODE_PCIE)
+		return -EINVAL;
+
+	qmp->tbls_ep = submode == PHY_MODE_PCIE_EP ? qmp->cfg->tbls_ep : NULL;
+
+	return 0;
+}
+
 static const struct phy_ops qmp_pcie_phy_ops = {
 	.power_on	= qmp_pcie_enable,
 	.power_off	= qmp_pcie_disable,
+	.set_mode	= qmp_pcie_set_mode,
 	.owner		= THIS_MODULE,
 };
 

-- 
2.34.1

