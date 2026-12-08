Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701582;
	b=PdE9rQPsh59hLU/+5ze3ybfe2R92PYs5jxYS3lsQBiPGGbi0nCV7GsuwRTfTfOUpcJvE
	 VkekP/e25EV5qgLtuOynw1iIFNi9OkbORi8VvW0C3M/EssaYN8Y/4RZTZRAIlqaDj5jJI
	 hOmJabZpZRLmaRc0leOQB7qiiv9/mfNwVwlji9HojWP6nzkJ/hwGLssu8Vvnv5ljqW0AR
	 Fxdobdy6srD/xYpFOIVanGlL7408ZOptfuEEQeClJEyqStlGygwzFm9/WM/xfPm/GJ+fi
	 c7ddZd8YtakoJYS6KO4XLEX5ghHKVjwyrc6VZ/etiyinE5KpzXEYlBzsyUI7bIiOwGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701582;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+tAQ4E4sSN/itxKw6l5Nz2BvQzBQTz+d7KDjsH5duUk=;
	b=DPUHRzm02Ib+xWDZVvcbzVmJXdP67zHqzqH1cvGilJrW44IZITbMp0K5m4yioUyZVHu2
	 YChCr9RE2SIrTpd2/SaU1mxGSksG0gwSdBEcr4BuhwpSWut+zPM1a4xdjKBgwoJHr7FeC
	 C2OFsk5vQUTgAqe+jo1Ipr3G4i3QqT5dLBeyuv6GQcNyyPnLENmTKhscVn2gDVazyOSsL
	 MajRa1TuppCR9NUQ7DJX5bbSmln6UHZN+XUKvAd/+PX0jsmhvKWi1lQjoCKE6dWOnHDDy
	 GGpZji21LMd1CuXLCYI3D3ADl6ZMYCOFWSw2CoF21KKz1wwAb94O1beaxcGaQeqS2YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gqWxUjqP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=by0b3mFs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A793606A31D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 03:46:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A793606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gqWxUjqP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=by0b3mFs
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDLTX956176
	for <linux-pci@vger.kernel.org>; Tue, 8 Dec 2026 03:46:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+tAQ4E4sSN/itxKw6l5Nz2BvQzBQTz+d7KDjsH5duUk=; b=gqWxUjqPLIuL5ZoP
	Pfvu55rKRVndnwITmeTL6LkOXaIBLXEw8/I+JjgmuN9uo/Qa3sGLuR7PA5Z2mvc8
	rKpUBOEXR71rDH7dXD9ZSuTwamPY+SUWyXKReTrLdqjxfDIPZuSBYQ1elrgthRRo
	ctBKZZ+NWl14n93WPrD6lgkinhq+X+4sJ+7I1ah2u2YkMQUFXt9mci+fuW7IYPFT
	AxrFRRF7afFxnJmGgVfOghTI51mJ+ZPqbpzdJFEUaKxcq23t/pEo93byTGZM0QRc
	bFEoW8jTI46Ou9IetaBguv+rJN5ZC/dXotGcSSxYWD7w6U3uEbaqGhbzN98J00BP
	2zX+nw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcs6b3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 03:46:19 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f022026e60so5729715ad.0
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 19:46:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701579; x=1797306379; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+tAQ4E4sSN/itxKw6l5Nz2BvQzBQTz+d7KDjsH5duUk=;
        b=by0b3mFsYwiXfyCkg7ygkaqG7Fl4zGgsN9SrHcnaeHV+XBjLHVj62kzohtggb/Rzns
         zbo3f6htrqMPSDyURw00/W5+JeVQbAp8v7PXk+kO2IF4Dwo2usgStJ0DyKmGSMetr3Ki
         GF78DynEa2PVxBgmkgakEZb1zCw9vISNYqqpb+21Ex2Nf6lBwJjosL+WiMXJKEBKpkfs
         MY3CyDcu5NeMIOA7wO0wHt9zo0OE1gEc+itwyJ81ACZ1aDx2wl/SMpa1tCakA0BljzgS
         YmHnxNqJhdJ03pvhuAUYKfl1Ruh5OGgJvah+k9TPZRX5t+DrBBZ01sRACUzd0alKEM2g
         Yi4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701579; x=1797306379;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+tAQ4E4sSN/itxKw6l5Nz2BvQzBQTz+d7KDjsH5duUk=;
        b=UlM7GsQopIVb1FBBSYuN9ctVUOjzf24NKEbcczf3DgWhMvqCRFCeIvHk6Dn3bYMCQQ
         q7Q02DDCJVNRh5X6ikYJ+1DGStrUiLJzFegw0ewrLIt9ru64Yo+AB8AkxZ+hyx/Vzdv7
         hHcdSIldqoXe0Wc4Ho5yut6oI24uWm3fXz5HCsOg0y1svFbXDRyAB2DiCmmTa31pL700
         2FTOmuszz5dI8KeB5mq1xkzB02fVgGgjOVVA1nUcP1RLfMnSOeVL0Xn1Y3lsvA1Glrb6
         SlXA6Fsi8QtGt34cKgNuHGNx4K3KgT91/oxEe+167aLfSoOKQvNfhlD/6sNdTLXQYcWd
         OnVA==
X-Forwarded-Encrypted: i=1; AL+hErHuaUNVPUKH8xJjl1iFvEtscnFpsMMUQ8yFbvoeL/lctUM1NGAaRk1imFeLUyRWSP5SOqHJ2bpNnbo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvBv/BRudL36uurU2/eykH6lSSSaQ0w/zXMNP/+MPsMBDdsR/S
	cqgna/Fhi6X7e/15lQfUZODBdUFdUIMmmoirTQp02e9OpnZxHfWBTYupvGIAAT93H1rAPW4P4KC
	Ip7kQ+xIHlCkeV6NPabUt0jEv+gEnes0gMvI2Yc9mNoI1Llh/oqGvyb+m1Qh0kWg=
X-Gm-Gg: AZFdTZfdSszH6BdVzPwt9RJRxuSavc0w+iBrWvsam7MR5jsZsqN1ryWvQA+6r/ACOZG
	Eoq98cmiQKHnCDh48DidAajDer81O7EsUGxWrow2evnFoFlAJCMT/vzsLCk992teorZk8jVoVk+
	jWSymA8XvFR+vRKxKFdb2+m2yDONBizgUeEzx1Bo5Vlpnhydc2eN8+//o9FOLn3TBm2jVuEBJE9
	hBtrn3wVasBqygHZYGyI9EpFb4L9ng8eETHH6s4hbg8hhHyHfK2jKw/hZ01JpbOYXmmzlGcjaRn
	oRhaG/GYKH1G3P0Axi9t9pF0lip0O1aE31BlK4UGKAtCUYAl8vCQk4eIyzPeA6aJHJe7OjJfZ2H
	/MdAeaqm7GHW1NVmzsYr90l2DeN6Y9lHV++vzxgWIB/sBnS3XGPKBuFHyYOsEP5oKEH26B6mkEL
	zPLqjV
X-Received: by 2002:a17:903:350c:b0:2ed:238b:7db1 with SMTP id d9443c01a7336-2f3fe160bf3mr10577525ad.13.1796701578876;
        Mon, 07 Dec 2026 19:46:18 -0800 (PST)
X-Received: by 2002:a17:903:350c:b0:2ed:238b:7db1 with SMTP id d9443c01a7336-2f3fe160bf3mr10577285ad.13.1796701578391;
        Mon, 07 Dec 2026 19:46:18 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:18 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:52 +0530
Subject: [PATCH v2 1/9] clk: qcom: gdsc: Use GenPD hwmode to keep GDSC
 enabled across suspend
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
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-1-9d9ef2e48434@oss.qualcomm.com>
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
        Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b177d8b cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=NuUCN_VPl_z90dSYpTgA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: N6oH_0X2EsYngOSSGZ_1TtSj6JHeVRPx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX6ivc1MhH9aS0
 4PnFFIkFEUVwh12F6V/xr71RcQHYxGwLpKcDGt/lJMtotYhS6ZuCvoEcU0C/pRn2T8eJx3FF32e
 iQBMo3W969p6aaDHsfaR15kvV5S5i2nso8c88s+eHt0+bPm9Oy2t5n3W8iGdhXIgOaHQtY0wt0B
 2v2cJdCzO5pTIJa7JPfra+LkgN7TTihVw7pSs7qqV3rZqLImp0dkfM6RS8E3MyICj/9beZ7huaU
 wo6DJdPvyzM+FQb5ZjwR3EMP/uRwsEMG7U9lbGMAJydJIah5x+XvvOuiKxK5cE5/j0WvVZU4xB0
 As/jtOkFkytO114VGhFDanPLlLHy/92yHouJWwFx/yu5lpxZ+hfnIpBZytfjif4GX4ZsVHNXqXb
 in/35xoDgbB5/tYGdERboIgiAbaN3gMPytDhHfYCylfE0tQUmihkrR34sJDnyEq5f9RdIhxAKW2
 Jq0Jqd+hUQdl7mFeu6w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfXwBbRR9baUzAY
 ePdoq426wn+77wXB+uvy+F670cwbVAohpY2pkEgeWPMEv4rza0S2kd9DcjOHVOYlqAmOay3Zg4c
 Yw0kkPQG9m6nq1jZ7its57MsO4zaXpY=
X-Proofpoint-GUID: N6oH_0X2EsYngOSSGZ_1TtSj6JHeVRPx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080014

USB and PCIe GDSCs need to remain enabled across system suspend for
certain use cases, such as USB host mode and PCIe non-D3cold. These
GDSCs currently use PWRSTS_RET_ON, which keeps them enabled after
their first enable even when consumers no longer require them.

These GDSCs have a HW mechanism to stay enabled during suspend while
allowing the parent voltage rails to turn off, with HW handling the
parent transition to active voltage rails. Use the existing GenPD
hwmode interface to let consumers dynamically request this behavior
only when required, and clear it once no longer needed, allowing the
GDSC to be powered off when unused.

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/gdsc.c | 21 +++++++++++++++++++++
 drivers/clk/qcom/gdsc.h |  2 ++
 2 files changed, 23 insertions(+)

diff --git a/drivers/clk/qcom/gdsc.c b/drivers/clk/qcom/gdsc.c
index be9c14eb7b064f988bb4b330c8784cab82e43b2d..7b2b9ad0485e6035af6c72d035ceb2bb8f4155e5 100644
--- a/drivers/clk/qcom/gdsc.c
+++ b/drivers/clk/qcom/gdsc.c
@@ -345,6 +345,13 @@ static int gdsc_disable(struct generic_pm_domain *domain)
 	struct gdsc *sc = domain_to_gdsc(domain);
 	int ret;
 
+	/*
+	 * Skip GDSC disable if consumer drivers requested
+	 * to keep the GDSC ON in HW even after suspend.
+	 */
+	if (sc->hw_stay_on)
+		return 0;
+
 	if (sc->pwrsts == PWRSTS_ON)
 		return gdsc_assert_reset(sc);
 
@@ -746,3 +753,17 @@ int gdsc_gx_disable(struct generic_pm_domain *domain)
 	return 0;
 }
 EXPORT_SYMBOL_GPL(gdsc_gx_disable);
+
+/*
+ * set_hwmode_dev callback for GDSCs that let a consumer request that the
+ * GDSC stay powered in HW across suspend, instead of being torn down.
+ */
+int gdsc_set_hw_stay_on(struct generic_pm_domain *domain, struct device *dev, bool enable)
+{
+	struct gdsc *sc = domain_to_gdsc(domain);
+
+	sc->hw_stay_on = enable;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(gdsc_set_hw_stay_on);
diff --git a/drivers/clk/qcom/gdsc.h b/drivers/clk/qcom/gdsc.h
index 2f9665b664e606234fcc632c3f6b302a448d06a7..12bf74a1b2a431cefdab955de15ae6b01db7a10a 100644
--- a/drivers/clk/qcom/gdsc.h
+++ b/drivers/clk/qcom/gdsc.h
@@ -79,6 +79,7 @@ struct gdsc {
 	bool				needs_icc;
 	unsigned int			icc_path_index;
 	struct icc_path			*icc_path;
+	bool				hw_stay_on;
 };
 
 struct gdsc_desc {
@@ -94,6 +95,7 @@ int gdsc_register(struct gdsc_desc *desc, struct reset_controller_dev *,
 void gdsc_unregister(struct gdsc_desc *desc);
 int gdsc_gx_do_nothing_enable(struct generic_pm_domain *domain);
 int gdsc_gx_disable(struct generic_pm_domain *domain);
+int gdsc_set_hw_stay_on(struct generic_pm_domain *domain, struct device *dev, bool enable);
 #else
 static inline int gdsc_register(struct gdsc_desc *desc,
 				struct reset_controller_dev *rcdev,

-- 
2.56.1

