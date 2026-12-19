Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644100;
	b=qSAhBUSxjpDT1a56KYzHukPE15SPjNYrxz0gLRKyBuwsUAGxRoL7DI4RSqGeltetH/0Z
	 JRf1F/Bip0gxQmbPSgoj93UH0ZBJ0yroakqgqIg+cyVHZn3MWQVqEEJosya3MXKx7AVBr
	 bW0x/B5khCgzGXr823XrgHFouiCagtwqS7cbU9C1amzufttuafZN9qVYk6loD6vShTmQ7
	 wHm09WH7zyyVfUQb6DpJlmmIyf8FQV7j7V2AVVsvHyv+k6FWiKvudoIWj+5jCcUfuu+24
	 hbqabYqr9XaBkTUSRlyf85DYUHJ2z5/tnmOweOvMfTVT612Rwy3VAdbmAn9yU2n6/cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644100;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4DR84Hjdl/aJ8Rj/Pjy9koW1en2S4MlcY5OUdRkahNY=;
	b=JZ+cE75bqwPfLpc5hj9fS1OyTpzDd5vdquteC6CbCY1cUHXa9urttLMZcSDmsLYWcE1U
	 kdZoCWFAkz6gFlGyWV71O/QVgVg+HR6ZAi8FoTn6gXZJq/Ng5FvJLMo6OOIfulVLGVdYw
	 vR20zkbD5BQm5rcp4shVeO4m+EAxUFqmCiI4OeRURMV/e0WplmljIGjv0xjr4RmzshmhD
	 UDwbzwJopbX3VYjC8tpmZpNeDt/H9WTCafGwlnDpokMvXEOHKovAjJbQh1K/yigqPUsSp
	 6srkNe7LzGmYOKD3szfNTDHStbq8UQ/WTSZMgGvpRhGVFM6hV+Vci10yv2vXLf4sKlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="V/toplMB";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cQi3n15Z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 958F9606A332
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 958F9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V/toplMB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cQi3n15Z
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ0Jc8v1308990
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:34:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4DR84Hjdl/aJ8Rj/Pjy9koW1en2S4MlcY5OUdRkahNY=; b=V/toplMBMsjiwxtY
	JaoO+Ll0ndHCS4MFkQsBjcRMOq9jHMO58MXXHonOH2yWqnaKUB3p9n2W1l54NV5s
	7KK/BVQqld27dcRqtvSBW7bRrYbryCSAHQRB7O16mN9tOvyo77D/CKvHWoJurF3V
	e12nlz6JSNrjrkptMeKEmKz3WG+jt7p2qg2u5AdcuKP4mHVAJBIHpmLR4swLXfSt
	Xc2CWGM6epoEGFetBXBMr+macUWmG74y8s602If6T9o0aK+ohlvaj8so2c6CmUnS
	ATJOeq14cxUZxJDp38a++Oqy0zMg9uYxKH326BV1WpBb2u3eNTmue5Z6XZYzu2yp
	iYLfOA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nr56s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:34:57 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdd97f89731so578655a12.1
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 17:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644096; x=1798248896; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4DR84Hjdl/aJ8Rj/Pjy9koW1en2S4MlcY5OUdRkahNY=;
        b=cQi3n15Z2I8l0+8IB4IHvM3BvtMUlWdmupJs/GwkMFtSHXQt+Iu09bC/n/LrzToBZ0
         QX5d6/GG41Ycoozh82CajN/oKZ+MpyNsfqEwOEk35QNT7h951PZgyzc2bGoeyHDrE/FI
         U5j9hE76/TQlBAUNdRKv5R8Oq/Vau71zht7Rw7IWDurjlXPA4/Iz4UWIhttID5x15uLC
         3PS5ULeNvYM4weEvr4V5B1GDWCKNmMZ2WGbTNXI329el/Cea3sgg4BOZWJnVP6NhTyUr
         5YqXSh4/q3URRUJhYIl9qpcREt7QHAMgpGasfl9LkURLfaqgYuV514KvUsc/PqIyIOt5
         16aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644096; x=1798248896;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4DR84Hjdl/aJ8Rj/Pjy9koW1en2S4MlcY5OUdRkahNY=;
        b=E7UmpURDZMQ9J5qaO9M4+2myGvQQ8Y0P1Njca+Fd4vuZy2t9AwkLvnlb2Bq788+WM2
         nPGtHTBWHTJqEj9ymJAlQpNqa1aiuRLXdwpuxe8uxZEHcc37qupP2sP9GEwjNM/dFzcD
         8WrLdP+yzqxaRddOSKmE3rGN7YXs+1tayiifz8oPv322qHuL1ICpN6/PvRkwWYu/Ie2H
         fwtV7BN1k7fcJ0cC1tvWyvhCUx3jA6Gqs+494IEXgz/FeOeKzb+WFOGbhRIddPUCj6eM
         mtYxERD71QHWUCbJ0aGj1KUrQ3lKbnhjNJ3jPXVIclHhMUZJE+4gbAK3Rs0T+zuIMkwT
         4iRQ==
X-Forwarded-Encrypted: i=1; AL+hErHnwSonc+crlwTyTKlM3M6UB++W485C/BfCb6dvebjm/bslxkCT1c04C1QqkzDfcG/Igc3eFn/h+EU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeQpfUhSb3sVw3d0UNeFL1puLsfvxsN81fyHuvet3frHZMFSLX
	wkt9BRfngUtR70lDXzlO9fYn0J2ON9WOOr9xqqVkQbyigTLT5InTv7e4nCdDlcnCN6G6SnG4rtk
	+Uw2vnjIvuTsMP1wxP0m5lbyGbpkfeskHsZpZYi7PBkLjRSetHjcmjpdEhYyETf8=
X-Gm-Gg: AZFdTZd1aAWI3bYCjsM79I+q0H+UUcPVQzE/Dy1ed4TfrhevopOV0UR9kJ4sbqD6nBP
	68E35MUOtksrCCH+uduuy/LpZnufdNUyrwGlKVdTECfX/qTg6YFMhMw+7KOo1TFVLoVCLQqheQE
	OILvSrCaVuD2Uw62Hd8eRBJrJmQOhAqi2VxBXSL2Pp8XftUU/cwgKyaQWD+gkfCGgKIV9gb8/BJ
	hDlUZV+9JFTnlzxy5m4ZXWhI78Ys4W0ww6qrb1J11RGW7h51sSt5vYFhBGbJ5+0d9NfSl62o7eI
	38ipw5fAfISbsNvvKaFH8xDfuYVW8GqcnePsIWItuzVbwUziCmMGPpBiu01nQYt7o7BhP8dvkbv
	msu8SIT+y++DyIeIabOk5wZeGcLlMneZU5D7lPVfFpG8NAKVB3kTyfSLqJWEAZxoAbOUs2A6uT/
	9PjvpA/+VuKibifBUIR6c=
X-Received: by 2002:a05:6a20:c893:b0:425:c61d:ba65 with SMTP id adf61e73a8af0-42cb38a101bmr355574637.6.1797644096177;
        Fri, 18 Dec 2026 17:34:56 -0800 (PST)
X-Received: by 2002:a05:6a20:c893:b0:425:c61d:ba65 with SMTP id adf61e73a8af0-42cb38a101bmr355561637.6.1797644095713;
        Fri, 18 Dec 2026 17:34:55 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.34.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:34:55 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:37 +0530
Subject: [PATCH v2 01/13] PCI: epf-mhi: Pass the actual number of MSI
 vectors to pci_epc_set_msi()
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
Message-Id: <20261219-nord_ep-v2-1-1e2287dffd23@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=1197;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=oqDwSMQgr6AK+bPqccG67m4h0phy0oFpUoXOdOLOI6s=;
 b=H8ryA54Xl6yScK0eQMj+XpXnlDd5LfEPj6y2feT6SCSiLVz20GM/RkvJXpbbKwpVBpuGh+MuC
 tSDSDZinQzhB5oYm0GvlwdkY8z1wzSyMUldr7oB8qqnBPP6xc2+lWfe
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b25df41 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=-BGyM8POLA_osPWRVsoA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: nwhwVAeDYfJjpt11AG-sydG1-ta3Twq-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfXy4T5D1jhuNaP
 xjXoelVH6KnogA8KHwL1uH1TYpSxBHQhzU507AoZBFiHhOuzc5l4JENzpH0/LUFAWrtODR/dFeq
 Gg5V1mTCiqw2YNzX/RL3yDJjbiivgbenR5IIXs74VbdAdZxHUZWdIQc3vyu57sa1Drko7W+Hr5d
 Igl6H+nfCTKNZhTd2nvOYhD+PMbk6yAF5L6I3r4FK4bR8oW/5c9xggrzEy8nmV4J8rqUA5vAetY
 /WcMYZ4w/v3LcVe51lVG1Usd6+Sp6QgHTC3cpJ8FGsLLtu2PdgiBZxQ6mRRI6k5tth18gAqsgr0
 j9Kn1TNZvNwHzxHNpO31L4gjNhj2rbxCpfLfrKzhBU0ByK7TrRNbzh3bojZQ9LT5u83Qbkv+3dM
 rNEVL4O7mDz+iOS9jor0+Z3A6+zb88HCebweXdRKqoLlu8LyKvYO7RMp/sfNspT+rqBuxukYTDa
 vlvDaG69HkfLBhcq6jw==
X-Proofpoint-ORIG-GUID: nwhwVAeDYfJjpt11AG-sydG1-ta3Twq-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX8Z2x2ps9QCpA
 1DdpwaHWBx0iu+pTsDq3bMl8tavRTmSJN1YMQ+ydGSEVIfVPAnZwEQ/KpHlVCG1Sf6DFGL75jd4
 l9WQW51EstEy5KRbxqEBHlb/+F+ZUC8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190005

pci_epc_set_msi() takes the number of MSI interrupts to allocate, which
the controller driver encodes into the Multiple Message Capable field.
The MHI function driver instead passes order_base_2(info->msi_count),
i.e. an already-encoded value, so for msi_count = 32 the controller
advertises only 8 MSI vectors.

Pass info->msi_count directly.

Fixes: 1bf5f25324f7 ("PCI: endpoint: Add PCI Endpoint function driver for MHI bus")
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/endpoint/functions/pci-epf-mhi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pci/endpoint/functions/pci-epf-mhi.c b/drivers/pci/endpoint/functions/pci-epf-mhi.c
index a633e47edf2f..52cfffcfd5ca 100644
--- a/drivers/pci/endpoint/functions/pci-epf-mhi.c
+++ b/drivers/pci/endpoint/functions/pci-epf-mhi.c
@@ -730,7 +730,7 @@ static int pci_epf_mhi_epc_init(struct pci_epf *epf)
 	}
 
 	ret = pci_epc_set_msi(epc, epf->func_no, epf->vfunc_no,
-			      order_base_2(info->msi_count));
+			      info->msi_count);
 	if (ret) {
 		dev_err(dev, "Failed to set MSI configuration: %d\n", ret);
 		return ret;

-- 
2.34.1

