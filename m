Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701627;
	b=L6ux6+97uMplRUJXlkSpTFj+zh6bh0KepFVZiD/AT7opAgWV0RotueLDrWCihdbo942n
	 CLojT+PK0oZ3ZUucDNYVpTMy+6m0SsPVuRV8TsX19SMA8E1/tH2Rg+BlImlMHwHUx6uOK
	 jn1mSuZdQs5LHd//zHwv1di4vjtCfyGnIa/qRUgAeTlnu1Tii2loK9Jxum6ruid6zw1cy
	 g7Hznx1Rxs1sKlboAl/VL+WQnnq2FPy1pwRNzWk5N2+BBNt+MrrKBGoI+1qJRdF2+b2XT
	 5YA6cb2wrk4JegO1T7hNgGMa1AoFXejcuf2Ne+HnbYMNkQNcGsq0q/A7xOaZPUzK5fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701627;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FFy/2cZYNKBXnypCYQPq6UiRKF87uk/dgnZY2clzo58=;
	b=2q2dl+nGl36NaBRaMqobOePoeisGoiVF0hUW9iyH604zE2IMaeLs4oEQPRUq438xasi+
	 pTq1NWWdJsUoEdXHxbGl5c+u4U6TZApVzTKD7KCoQKm6UtQgyeXrCkApL/tqoh0mlxVgu
	 6C9bQmt7KLv9MyOol366NqmT2Y7Xo+JGuc0NVHoRl6+CrbKVOJgxxDvgSMvSn+EYNqmv6
	 2VQ1k9lO4xaZec9WCc7br34o6BoG/LBxpb1FccXGi2Smr/bli2SF0espfS+XKsCLuxMXr
	 kP6SNgBjONGCXIKNkR4JmrLsAUvjEoT629hPLcYna0gia9AX1Y8iFZKxEm4AL/919jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U1Q3q7jy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iiNzXSQZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 161B7606A31D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 03:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 161B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U1Q3q7jy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iiNzXSQZ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDUqQ344830
	for <linux-pci@vger.kernel.org>; Tue, 8 Dec 2026 03:47:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FFy/2cZYNKBXnypCYQPq6UiRKF87uk/dgnZY2clzo58=; b=U1Q3q7jyhaPvq4b9
	vwtE5HHyeNvG0oVceMHCQrxvZoUP2mj16VvRYyqLh0/eXleQVICjU5LHsagjurdJ
	WpseOcs5NvNXJAvi9E+J8gEkeS3boklfC10m+W2gv22+H7l2zeWnbILi1bmPVk71
	aiyprpXldyFnPCM5jCmn/9UHbhEIwRYIJiylwu2C+mKKgRAn68OryWc8YhmHuYhc
	IEVWfrczr4NIJ7H8ezOPkdqp5fchczrnmrpcT8jN6YWpBkFIhIwiCCwSSQKC17FP
	XMF0DsW9Gbg3cLuEL7tlFaIeQTPiyEk45EVKpRwx7avRqCzChmEJdWXPwxbAAHr1
	qFHPLg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf43s5m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 03:47:06 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f03aa5ff3bso51373415ad.1
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 19:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701626; x=1797306426; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FFy/2cZYNKBXnypCYQPq6UiRKF87uk/dgnZY2clzo58=;
        b=iiNzXSQZS8AhZgZvtXpO7TasW6sAuNzECdqRwlXf5eoWgbBvHSXp8sv5PdLE2xnv7a
         YksieRk9m6eF3p5vywi3eHX3ePBMni00FsqUfsAwtgjDm7rXhiJwdMCkMMuwiYzA1WvC
         B4kk8DnE6lAaptWrne/VVy2ObOtwSqmyw42YpKvzgWYd72505zgBYlxO+7Enu/TrNo/j
         3IhfU67L+QIjwDDNM85Kp8VSaX0Q0u6Rzz0VUInKVNDUGHfjL7xi1pbfylS1wOEo92+Q
         QIZ9ec/dKXTftcSAp9ThotkqCh4NohailpDsCzba+FHS/iZ1BHBqrLaYjaSM2avBhLeR
         9m7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701626; x=1797306426;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FFy/2cZYNKBXnypCYQPq6UiRKF87uk/dgnZY2clzo58=;
        b=DmsR3huRnPgM/lH1W1nrS+k1xjWROlzyRVniKxwtTAwZrz4CttaeuAspNoZgUkmJnl
         m+dnvz4lPoRse8wpmhGLjfpUR3i7jz0ya6045Byiw9ghkFXiWJLbth0GweEKys6/C71O
         PttylUCdXNV1EHag2Pw/cBR9vzjt5LCQABdoO9S9leLJdGnb0C1M2IFdUdzz7nZgDYQg
         LzIxeujtKDlKVzFXx2M23RJDCAhJiNbFE8DmQC6J1AR56u+5q/H14c2sKDd2rDsm5M9O
         4Z4E1VfpkA8fl/QiC//JxTgR+YZXyxN+KdGk3xN6wQdM0Ed54Ie15WqYKYPP1W/52RkC
         8yHg==
X-Forwarded-Encrypted: i=1; AL+hErF9znqHE9OBu/MB+C0Hw/+u3algznrN28PNnxG4G0mL9Hj9dSLPfynwLINkiCVWP4n1zHMmM0B4cNg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEh2TLxUrn2QW95BxmchaMar7fbiwTsgTRNxav7z2lH8tUEXYva
	ZNeUSykGUtiHC9DaTxDKnSp8h+Tf377yAzqhLthOyvlOZLClJbmSVp3Fo0HKFtp/JJuodESi36E
	MYfSFEYIW8dpG/e3hCt3gVAelCNYYiH3S7KW78bHovH3fhv3jzN8Eb5aOy/Co92w=
X-Gm-Gg: AZFdTZdfwZY6trPDj3S5+S33eQT9gsigEoJoRvDMTv+Mnv6JLIo4fKcuf+4ofgvqW3r
	50cb/Lg3jIB73VwN35hITO4SyhHM41jKkhk1UmbzApmmYpqQkKzV1Q+rcysS0mI81p+pV2z/geC
	zAZx1trN9Lvjrff2CQi89S/LpaUOaTn49J6hmhi1YNLWYALh4+fV6sICO6gCBvXGBNfBwN1jRR7
	Ef13uhguk+lM7DUplgKbYwt6LluJlCndMVol9OstAndhZjsX3NTUdMjt9wwiOz9CC0RrMXmP2jJ
	ur53XH30O/OpniNlm4WKuelJtTiwxI2qyyE/Btt768Lgc+e9qK+CW/00PmS9ZA7D67bXArX5snX
	zSz1MI04sFAREF5IgqACKoJnYBHHUkmRSAc+DkOdAZNteEUELIlyqRI4Cp58NqRoi4ReEAGK/mP
	zgmQCw
X-Received: by 2002:a17:903:468e:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f1ba226089mr113521335ad.55.1796701625568;
        Mon, 07 Dec 2026 19:47:05 -0800 (PST)
X-Received: by 2002:a17:903:468e:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f1ba226089mr113520885ad.55.1796701625062;
        Mon, 07 Dec 2026 19:47:05 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:47:04 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:58 +0530
Subject: [PATCH v2 7/9] phy: qcom: combo: Keep the PHY GDSC ON during host
 bus suspend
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
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-7-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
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
        Prashanth K <prashanth.k@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: xuCuEiQR7BC6cvaxe74QiC4L3VDYsVEJ
X-Proofpoint-GUID: xuCuEiQR7BC6cvaxe74QiC4L3VDYsVEJ
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b177dba cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=-5rFW9DF29b7OOe1maEA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX+pcfPOdf+lN6
 qBQWQzImJ31IFl4vbCgqyQOKp/pVNjbqUd75o7is0xlenqOq2EIMDoD/VyrdYcDoSJ34hZ0L17M
 Ig4r2yjmZ6QUmyFkHmLFKXcjBkIzWZs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfXxM+pR+xvAwRz
 y7XjEnpsERG75CfW1YOPVjuqeHNEXZcU46G8MsTY0OBBGj90v2c++ZpiwT2Q1+mo/3F2QvFPGOF
 mCoy4x4s00bJAjnJtPfJ80gJcX4xEB6/TKoxX0iRASw2cEZzgcOTCSK66hcyciqsHTHMkTPf2Et
 S2PdNC1a0Kz4zJd6Uspw52NlDwOrZt3k49WdW4L3bQSMmzupc0lzL0/OORhXWsxlkk+3Fd3jRHQ
 0net7XMy+dyqN7d/+drjo4nyLN6rpnpIDcQgPeSDKz/lGZhZSk50S243JZMEb6PBBptZUnZrOh6
 o4j23/Wej6KiWk1xG6IptwREyta2n+f48h0aGBSvKs/FVnNi8bpJidxOEUTg19ZdvVWwNv74nvX
 4jUTRniVBXCw+J0lQTPc0ybqecJutf190d8qVl8kBaeGbCcct2Hoz+TYMMZpCUzZeOFGrvWGWOh
 UI5DbDCe21nXmX/W91A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080014

From: Prashanth K <prashanth.k@oss.qualcomm.com>

Keep the PHY GDSC ON while the PHY is runtime suspended in host mode,
so that PHY can resume without losing PHY state.  Allow it to turn off
when init_count is zero, or when set_hwmode_dev() isn't supported.
This allows PHY to consume lesser power when nothing is connected.

Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index c560accce5ed637594c25e82b52b5541bd68a542..cdba749c0649aff7ba19782dd359eb0b646632b6 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -16,6 +16,7 @@
 #include <linux/of_graph.h>
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
+#include <linux/pm_domain.h>
 #include <linux/regulator/consumer.h>
 #include <linux/reset.h>
 #include <linux/slab.h>
@@ -2592,6 +2593,9 @@ struct qmp_phy_cfg {
 	unsigned int pcs_usb_offset;
 
 	bool invert_cc_polarity;
+
+	/* true, if GDSC must stay enabled while this PHY is in use across suspend */
+	bool toggle_gdsc;
 };
 
 struct qmp_combo {
@@ -3432,6 +3436,7 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
 	.vreg_list		= qmp_phy_vreg_refgen,
 	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_refgen),
+	.toggle_gdsc		= true,
 };
 
 static const struct qmp_phy_cfg nord_usb3dpphy_cfg = {
@@ -4723,16 +4728,25 @@ static void qmp_combo_disable_autonomous_mode(struct qmp_combo *qmp)
 static int __maybe_unused qmp_combo_runtime_suspend(struct device *dev)
 {
 	struct qmp_combo *qmp = dev_get_drvdata(dev);
+	const struct qmp_phy_cfg *cfg = qmp->cfg;
 
 	dev_vdbg(dev, "Suspending QMP phy, mode:%d\n", qmp->phy_mode);
 
 	guard(mutex)(&qmp->phy_mutex);
+	dev_pm_genpd_set_hwmode(dev, false);
 
 	if (!qmp->init_count) {
 		dev_vdbg(dev, "PHY not initialized, bailing out\n");
 		return 0;
 	}
 
+	/*
+	 * Keep the PHY GDSC ON during suspend, so that phy can resume
+	 * without losing its state after host mode bus suspend.
+	 */
+	if (cfg->toggle_gdsc)
+		dev_pm_genpd_set_hwmode(dev, true);
+
 	qmp_combo_enable_autonomous_mode(qmp);
 
 	clk_disable_unprepare(qmp->pipe_clk);

-- 
2.56.1

