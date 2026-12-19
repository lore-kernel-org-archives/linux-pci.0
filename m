Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644125;
	b=3X/fIhvq+Jarm5UFAEJlqaYi6WD/12XfZyFMQuvSRY/iz4EFqdYhZ089Lz6cMd/5fMK7
	 GSnzYKi13oDjvd8ElCwAw1/B1MEo1SGITBvzr479Fwggm76MVND20IX8vgfgxmotL6HVW
	 2XakTksTZaKiYAcWrXeWYlB7zIkn5WrtL6EoANj8YXswjgbeFeB3eqUM1d3496SawToVM
	 sUojGKX1PG85GL6ldDexa1K2IZ/E1j6tnMgl4IkxrFGuAbBcC4oTiJymYnstVsSJGZNvw
	 YcD0C52EPVqMA+bWqcbgOXYJ7nWUw6nxq7uwOiNoLRoS16DZX9hoin14wet2dwbCHGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644125;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AMuygw6hCOXaQvL8X6yWaRdmsxBO7tkY+G+piV6Owy0=;
	b=yBIaLUzQtJEhPj2fxJ8bdhd6rn7OC2Zhvgw2L+y1zTA0ZoDZINSSBN4pivgYxy2pGKnN
	 zeJ7U0zJBGfhTuUUhY9ErSSDAHIV8aZ+V0M8qfY4jprg9/emMq0hLQiiVLDxawotMfeod
	 2x2bvC90Z1wjdUmN5wYop4s9VNMTEADSA02YFBq6esuigepSRwPbQwByEVcJWaxatFLM1
	 c3dTk5cnQ9fEf3biQtR0j6npbt2R1Rzx1TbomkreqaQNYgagR+H10GJhUTvvKd2HhBNwh
	 7ekK+R98C3k1PwzMIH9OOgje+el7Ky6tdW783BmR4AG14G4YmpSqY/rNU/u8x91ogQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e2TlyQsU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aEc55AXg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B49E606A32E
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B49E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e2TlyQsU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aEc55AXg
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ0h5WG001684
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:35:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AMuygw6hCOXaQvL8X6yWaRdmsxBO7tkY+G+piV6Owy0=; b=e2TlyQsUbzpOZsc3
	HfdILuL4wmQkqhL+7/2nATrwncQFjl8OGpx8ifeA4si5QhlTBd2eTZpszrIXKahl
	t/TTWLxHAyzQUtX0ji/V+iDGsZiOA/ZK2pGSmYoITgHRcbt/fY54FPOXwihrA+vR
	x7EZzv+YoNC2YPAMBOSO9DCTY73lJv8QGL1P9jghVcw94nU2SPn+0c3O6LFY2ddH
	eUhS+UhHqggQ4WuXWKv/znLaPN//ynFvnZTcJ3Srme7LuptKNzY/ijlgy9G7GB62
	UO3PCH6+p17IR019SqhAQ8AeVDXpoKMLuW32V8G03bHPmoh/zKw+PSBB+wkah2eC
	EGqDUw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmer3vy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:35:23 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1dd962a3eso2644669a12.1
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 17:35:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644123; x=1798248923; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AMuygw6hCOXaQvL8X6yWaRdmsxBO7tkY+G+piV6Owy0=;
        b=aEc55AXgaE3vr5QKwqWtnUXq+EGXjWU0HyHj3fxwIuQlbAR/DgyrelSuUfFLeKYO+d
         OW5Fn2SnNhNGnXdzvOFRRwuTgahf1Z8Y430AlXFPtSgFOSd1RnNNbyKURk4z06DhAhQX
         cZwTNddg7+qV3lunlbtkAm4cGuXYNJ4hwnQ5UJohLtLIGYvGLhnC2SdoOT2dYePvVuu/
         7/RwObERR6w7QhXtOL05EemMctzCEorIRRKh1O8E9hlXdSmmai1+HlLa4UWXd22JDEv4
         uWcBvshVEmKz63CIadspTQTg8GcOg00m006D8hoHzu2aR25jnnQCmkIRlpq4SsMLSJ9r
         odwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644123; x=1798248923;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AMuygw6hCOXaQvL8X6yWaRdmsxBO7tkY+G+piV6Owy0=;
        b=BXtEbpv4C8onNfD73dY/B1jIq5t4x+KqkUtrgiCQALwRgZ62WXYoV+vrPQ58GsUtuH
         q+pfCsIuEHCXn07ue7R7F43ixhMV8AIJ/6ZKVEjFELoIecaKW4ncn0hXfyp8UIXoEqm4
         z73HTD9LRwlY9+WH11jjkWjoJE5zCVNwr/P/ZZ+ybj0UvCrrJg9BJxdxFpmS1VUOgTEa
         ShIekcvPySwNCwmYd9VRkmoa2jHKAo1IFPOxT/PhUqcnbpPlbrMFEa0JRh08lBo7MXh7
         +RsnczDcMeqCg0ystJmbY7Ffcy/pj1S3wsc8eejneK/MuXf42UafQWMwNnRAi7vtTpIc
         tfbg==
X-Forwarded-Encrypted: i=1; AL+hErGrD063tknInJqk61y6OtYlGvitwxwzagEREkkePmqJr9aHYSsiE8E/8+wOwAteECSD4JdI3WW48wM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpuuqXRI5gyAXqVXUgYVphtSUZNCPut6LfFV7CbsRyD9xE0U11
	lSgSxk+Xjl5al35VkNZyZTxgBtNisZsRzyimqdCANG7hTC3McV6zlLRG46xmAx8GWnnBQqRuZ83
	pLbcSuuikN/T6tw90SLg0fbdqetolA2I4Ju/7u++T0QFeS4o9AWzMAgB8mwiBRkc=
X-Gm-Gg: AZFdTZdy5eaW/k034ksKZE4ObheewQvVVgy90TorHWLw7KTRhKMMxHGepQ/w3g4lJ8w
	jlRW2evvy+S5wVx+i3hVn57PE+eV45JudIThDuTahRPnPwg9HuQzTJn1CW10eIQJk4ClN16WZ81
	6O04YqeOUo0eaRH0jT+bts7C1E/xIT4Y7ler85NBcXtppHdmVktd1UsuI/O8oWp3RtM2ZVcIHUz
	pLhpPvuaDYspoifVgWw6TJ0706LwQFfoaKm95fpZL2EmTmSHO5JPEZHluHdXnkVmeWIlq95+ytz
	9npEdgRi8o+mmJJdjeQTqRjZQYOemFgh/G6niGVh5ra7WnR6fOs2LG55CRNTkjtJf/OBgxkwpt/
	u5WmN6ggEnZlH51zpzkLn1UbiGHTGBj8eYj4XyZ1dkLEKG819u2V4Zu6ieQKPW33ymM0O2pvybi
	u6fU0qTIrdFoK+cracXl0=
X-Received: by 2002:a05:6a20:3d05:b0:424:4526:f0a7 with SMTP id adf61e73a8af0-42cd1d9711cmr162412637.37.1797644122998;
        Fri, 18 Dec 2026 17:35:22 -0800 (PST)
X-Received: by 2002:a05:6a20:3d05:b0:424:4526:f0a7 with SMTP id adf61e73a8af0-42cd1d9711cmr162381637.37.1797644122484;
        Fri, 18 Dec 2026 17:35:22 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:22 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:41 +0530
Subject: [PATCH v2 05/13] PCI: epf-mhi: Add MSI-X support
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
Message-Id: <20261219-nord_ep-v2-5-1e2287dffd23@oss.qualcomm.com>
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
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Anvita T <anvita.t@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=5831;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=6EANcJ3VZ+1O22MzceNHwL1IgzNwTZFTf/2LqZv7q9M=;
 b=+ciHekBAGjqdrZovZ9GHALh3BvHwZOI6VhlmG04juZNIh1kUA8xnjfgSLRhBNFmAcPj2uvB8P
 Wof/Rybd0AXCpBE4zJDxYFHU1Q5dTnyM7L8bMzfFEBzC5hnRkO4BWq8
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: 0P40YuGqB5WCD5UpDKw_LwnUVu-WMgKo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfXzodfskAKs1KB
 pw3d3wknTJWT9mrmMFkNBib6SC2cww84C4VOpQfu0n0bgvhmYGJUT3BRoLB6qJy4VHkS/DYuJQW
 gdr3XbS9SA5rEcwEgb7MEQFup+dfiBcnLoTH+yTQRlUuXWDrSchM0pbM2zASViMov/sf+H+epsn
 BTXEe7RoGx/mOEF07bmqvrLTAzCQZR9rlPeP5epEn3kQYdGs5Z2oBZZolm0kw7DPDsrVBaSI9vu
 MebGxRgVUR8PUxLuYRHJUHBX1qhopV1Yhkfm8PZ5gxKm1OsUMYmypkKnDfMJEhV37GbZgVFWb7y
 Ki9Qz9O+pq71pCMWlXju63Ut6t+IwpRI8/0txDg3C3JJ7DALcW6sYWPBOH2jj7jPlm8T3jb651l
 g6ZT3IAmttiHjS9AiEtleccHFQsI83PXZp0V9B6+qK2bkW9hHL1Q93fqclzJOhKCtMnSyRXBFhy
 KFO8dDRXjW4bBeIkMxw==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b25df5b cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=HmmMj9HcjZtNFE-1y1IA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: 0P40YuGqB5WCD5UpDKw_LwnUVu-WMgKo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfXysEh+8ueY1Wy
 XXWIfc9SEiztWUnjIJ2j4gqQ1/zE5AcYJfdxL0asuu11cQlKWL5TcJwePHfifVEweziphyQa4NV
 SqX5GS6eXmfTx+TJzHMKJjrWTILFeXA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190005

From: Anvita T <anvita.t@oss.qualcomm.com>

Allow the MHI endpoint function to signal interrupts using MSI-X when the
endpoint controller supports it. On controllers whose epc_features
advertise msix_capable, obtain the MSI-X table region from the controller
via pci_epc_get_aux_resources() and program it into a dedicated BAR,
selectable per personality via info->msix_bar.

Fetch epc_features earlier in epc_init() so the MSI-X capability can be
checked before setting up the BARs. At interrupt time, select
PCI_IRQ_MSIX over PCI_IRQ_MSI based on whether MSI-X has been enabled by
the host.

Signed-off-by: Anvita T <anvita.t@oss.qualcomm.com>
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/endpoint/functions/pci-epf-mhi.c | 70 ++++++++++++++++++++++++++--
 1 file changed, 65 insertions(+), 5 deletions(-)

diff --git a/drivers/pci/endpoint/functions/pci-epf-mhi.c b/drivers/pci/endpoint/functions/pci-epf-mhi.c
index 52cfffcfd5ca..351b7b5315fe 100644
--- a/drivers/pci/endpoint/functions/pci-epf-mhi.c
+++ b/drivers/pci/endpoint/functions/pci-epf-mhi.c
@@ -34,6 +34,7 @@ struct pci_epf_mhi_ep_info {
 	const struct mhi_ep_cntrl_config *config;
 	struct pci_epf_header *epf_header;
 	enum pci_barno bar_num;
+	enum pci_barno msix_bar;
 	u32 epf_flags;
 	u32 msi_count;
 	u32 mru;
@@ -230,12 +231,17 @@ static void pci_epf_mhi_raise_irq(struct mhi_ep_cntrl *mhi_cntrl, u32 vector)
 	struct pci_epf_mhi *epf_mhi = to_epf_mhi(mhi_cntrl);
 	struct pci_epf *epf = epf_mhi->epf;
 	struct pci_epc *epc = epf->epc;
+	unsigned int type = PCI_IRQ_MSI;
+
+	if (epf_mhi->epc_features->msix_capable &&
+	    pci_epc_get_msix(epc, epf->func_no, epf->vfunc_no) > 0)
+		type = PCI_IRQ_MSIX;
 
 	/*
 	 * MHI supplies 0 based MSI vectors but the API expects the vector
 	 * number to start from 1, so we need to increment the vector by 1.
 	 */
-	pci_epc_raise_irq(epc, epf->func_no, epf->vfunc_no, PCI_IRQ_MSI,
+	pci_epc_raise_irq(epc, epf->func_no, epf->vfunc_no, type,
 			  vector + 1);
 }
 
@@ -714,11 +720,63 @@ static int pci_epf_mhi_epc_init(struct pci_epf *epf)
 {
 	struct pci_epf_mhi *epf_mhi = epf_get_drvdata(epf);
 	const struct pci_epf_mhi_ep_info *info = epf_mhi->info;
+	struct pci_epf_bar *msix_bar = &epf->bar[info->msix_bar];
 	struct pci_epf_bar *epf_bar = &epf->bar[info->bar_num];
 	struct pci_epc *epc = epf->epc;
 	struct device *dev = &epf->dev;
 	int ret;
 
+	epf_mhi->epc_features = pci_epc_get_features(epc, epf->func_no, epf->vfunc_no);
+	if (!epf_mhi->epc_features)
+		return -ENODATA;
+
+	if (epf_mhi->epc_features->msix_capable) {
+		struct pci_epc_aux_resource *aux;
+		phys_addr_t msix_phys = 0;
+		resource_size_t msix_size = 0;
+		int naux, i;
+
+		naux = pci_epc_get_aux_resources_count(epc, epf->func_no,
+						       epf->vfunc_no);
+		if (naux > 0) {
+			aux = kcalloc(naux, sizeof(*aux), GFP_KERNEL);
+			if (!aux)
+				return -ENOMEM;
+
+			ret = pci_epc_get_aux_resources(epc, epf->func_no,
+							epf->vfunc_no, aux, naux);
+			for (i = 0; !ret && i < naux; i++) {
+				if (aux[i].type == PCI_EPC_AUX_MSIX_TABLE) {
+					msix_phys = aux[i].phys_addr;
+					msix_size = aux[i].size;
+				}
+			}
+			kfree(aux);
+		}
+
+		if (!msix_phys) {
+			dev_err(dev, "No MSI-X table region provided by the controller\n");
+			return -EINVAL;
+		}
+
+		msix_bar->phys_addr = msix_phys;
+		msix_bar->size = msix_size;
+		msix_bar->barno = info->msix_bar;
+		msix_bar->flags = info->epf_flags;
+		ret = pci_epc_set_bar(epc, epf->func_no, epf->vfunc_no, msix_bar);
+		if (ret) {
+			dev_err(dev, "Failed to set MSI-X BAR: %d\n", ret);
+			return ret;
+		}
+
+		ret = pci_epc_set_msix(epc, epf->func_no, epf->vfunc_no,
+				       info->msi_count, info->msix_bar, 0);
+		if (ret) {
+			dev_err(dev, "Failed to set MSI-X configuration: %d\n", ret);
+			return ret;
+		}
+	}
+
 	epf_bar->phys_addr = epf_mhi->mmio_phys;
 	epf_bar->size = epf_mhi->mmio_size;
 	epf_bar->barno = info->bar_num;
@@ -743,10 +801,6 @@ static int pci_epf_mhi_epc_init(struct pci_epf *epf)
 		return ret;
 	}
 
-	epf_mhi->epc_features = pci_epc_get_features(epc, epf->func_no, epf->vfunc_no);
-	if (!epf_mhi->epc_features)
-		return -ENODATA;
-
 	if (info->flags & MHI_EPF_USE_DMA) {
 		ret = pci_epf_mhi_dma_init(epf_mhi);
 		if (ret) {
@@ -763,6 +817,7 @@ static void pci_epf_mhi_epc_deinit(struct pci_epf *epf)
 	struct pci_epf_mhi *epf_mhi = epf_get_drvdata(epf);
 	const struct pci_epf_mhi_ep_info *info = epf_mhi->info;
 	struct pci_epf_bar *epf_bar = &epf->bar[info->bar_num];
+	struct pci_epf_bar *msix_bar = &epf->bar[info->msix_bar];
 	struct mhi_ep_cntrl *mhi_cntrl = &epf_mhi->mhi_cntrl;
 	struct pci_epc *epc = epf->epc;
 
@@ -773,6 +828,8 @@ static void pci_epf_mhi_epc_deinit(struct pci_epf *epf)
 		mhi_ep_unregister_controller(mhi_cntrl);
 	}
 
+	if (epf_mhi->epc_features && epf_mhi->epc_features->msix_capable)
+		pci_epc_clear_bar(epc, epf->func_no, epf->vfunc_no, msix_bar);
 	pci_epc_clear_bar(epc, epf->func_no, epf->vfunc_no, epf_bar);
 }
 
@@ -896,6 +953,7 @@ static void pci_epf_mhi_unbind(struct pci_epf *epf)
 	struct pci_epf_mhi *epf_mhi = epf_get_drvdata(epf);
 	const struct pci_epf_mhi_ep_info *info = epf_mhi->info;
 	struct pci_epf_bar *epf_bar = &epf->bar[info->bar_num];
+	struct pci_epf_bar *msix_bar = &epf->bar[info->msix_bar];
 	struct mhi_ep_cntrl *mhi_cntrl = &epf_mhi->mhi_cntrl;
 	struct pci_epc *epc = epf->epc;
 
@@ -912,6 +970,8 @@ static void pci_epf_mhi_unbind(struct pci_epf *epf)
 	}
 
 	iounmap(epf_mhi->mmio);
+	if (epf_mhi->epc_features && epf_mhi->epc_features->msix_capable)
+		pci_epc_clear_bar(epc, epf->func_no, epf->vfunc_no, msix_bar);
 	pci_epc_clear_bar(epc, epf->func_no, epf->vfunc_no, epf_bar);
 }
 

-- 
2.34.1

