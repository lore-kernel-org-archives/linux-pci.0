Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920460;
	b=Zhxjep26t5ONx+B+HdOT//L3PDCtz1texhvWZ/VPOWdBGCrl2ERIr+xmsiVl4JzKqmsq
	 eIlcc2CPNKM2rKn5SZIr0LWayYVxg5SEb/t77Tm0nJq/FQpE+3wlHObaF2msChyifG74e
	 0KqNXLI/aNvyzoJoBGDhluCYeqZtQM87o9p1VRIQrHwIWVptA/hODwrFPDjLs2jfiGSby
	 g07OvYzqJndd3aON1dO4cU/hCDs6quiVixOBjnsR2Us19xLuP6EEYSZRi4ubuAApjQ7wX
	 UHvgEowAzLgeYVc7SxSqYM7OGYfFiwMKRAvlC91+u91Yaw6pUm41CZTtVDnIlWkUziQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920460;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0kmCBMTimjMIxKry+WXIxkZ0a/7cGCOAA3nNXns91uQ=;
	b=QM4IqSEHVa0DVc5oObt7EknPJPbVznbP/xseCv/crK2YcvYwlblFpIdIWCd8Pvu0Hphh
	 Fv4wwKmdg4tQLGCqhp3/KwtW0CdM1/HlOoluSQWaTT4TWS1E58Qqpoiw9x9ql99cYFmUL
	 9CmN0nbbQ/dnbPiQFCubup/i3dBN01GUPKrxhvzuxesUG5wWUQbiKS3IIBQFsY/7VoX2w
	 5CWCh1E90x0YSL6ezjIdJohNxDUOtSyOcBPPA/M4W4XWJjJFv+EJg0M5Slx9t443d7mRT
	 4YgdscUi4OUW4Pt1i2ui+yhA/AKg6yTTwF3KPjJhUgLqrWeq5fyNANJeZad+YgIF+RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fjEA42aG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fAq9e4py;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E68BA606A31A
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 06:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E68BA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fjEA42aG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fAq9e4py
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VBMM3700069
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 06:20:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=0kmCBMTimjMIxKry+WXIxk
	Z0a/7cGCOAA3nNXns91uQ=; b=fjEA42aGPw3CpaisQb2v6/SgR22VSLXpdJxsq2
	/H/0PQKBXZm4DB30wpZB9Dt5Sadu2IN2+uKkEU0Qj85kATxxsejr1AxfP/w5UZRz
	Fm2yZVWKH85iZcKBGo1CWajkuRojf39yhl2dTP88Muwi8Hp+bB5Du6I2Y4C4dMJM
	h0OiBdvkt+0xdT8TxFhR/dOUx3E9abbxRDEm3GNk5PPiiNa6MM6rnxlOnEgTFILf
	bVN6UwQckv0GVzQVuhMlbNJ5PJv0txBqtbrgj4bf3k1PwgMN3oS8pK90bPNUl0FR
	cVG9krGT0UKzyeMpKlz0RXwrkl1mcaOcMwhhrdFK3mvf0wLw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq63pk0ka-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 06:20:59 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-375bac6bd21so530947eec.0
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 22:20:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797920458; x=1798525258; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0kmCBMTimjMIxKry+WXIxkZ0a/7cGCOAA3nNXns91uQ=;
        b=fAq9e4py3EGEC3PpZFq/JGoWltBnBXC5GfJIaNuLr5hyCNgjIMcdEMU8himYvr1Xmv
         QOKbNIuRdfaRQIwSB4g/N3PbZ4Ej3NvLvyExlQh3VyOUCQL1VudpjbgMd76SLqyLBUY+
         dhIrdnRTP/3xT+qcJn4ku8oL2B1tIeYIJmcZu7lGy888FJ0J8xU0kabQQJ0O8PUci7h5
         xX+vlq5SjdxdABe65Jyjj1d0D3OjtUKrFE9qiZp5dox6cyN+/XEFh34KyD8yL/QMN9Je
         niL1uPUmOGnVn6CajrxeipzeMtLeMquxT1cQaICjLrxWVrOj+wPpO9FcIrzjjGp2q9zW
         NXTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797920458; x=1798525258;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0kmCBMTimjMIxKry+WXIxkZ0a/7cGCOAA3nNXns91uQ=;
        b=BsZFnAmwltVHtC+jvzXeuyfZ9+MYuLibjv0clSRNDRPSgArTj5c6YiLgy1gTOxsrSt
         uhOzY7XiwdzqcfEYvYRa5drLbkK0/vXlIM7yVsf8iPiVSPYVElvVZN2kQ1mVtPlebWpm
         jv5ZPqeBa7oyC9Dpf9CvjAK9ioN5kZowwLmD2EplYqBfhhFMbDKFbf5u07D24bcvEJtc
         OaBm7rCpisGdAXiZJ7m35qd57PzZ4/S5f4l1gPoMesokKcpAtawzQyZOu7f8BZlMDaI0
         TAmieMtc3Jl8QxyPWjjv4qefWohTleFKyuhFyXyP/pW9IQbVfBU80feV7YQhawq68tX3
         RNuQ==
X-Forwarded-Encrypted: i=1; AL+hErEce8sp3+MxFXFiws5lJYeeaU2Y7jOG/lvdoyijCmUkdGc+BJLjaQHBRpjIiJgu5Js2zWokvjPufL8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5nm3shRbIbO+6d5wKA3di+whZhWcqYV94xTDkyeWHIcn8tdSN
	nLJf1/5VyZKbokPf+07NKDllPCt9Ap7YfpHukNRzGzanPLCi+IsGfLKmSrlNMgSxB9OJFTpm/Mn
	AiqtZo/n3UFEcLg4OprGeZv7egF6L7ZKzz291l4CchZTsqctpnULjfSFnMRBsrr8=
X-Gm-Gg: AZFdTZd3rUWQecX1Nq1s1Z2IgqIoFRYorfEgWXuDVHr9mdUnMqZGAKhdhZmpoezRSRS
	gOQi0cvRo6R8RinQDml5iK+jTrf8LgtxAka0+4PHAFCYg+Gz2nQjnPJrm+sRJNVnMV1QcWIlssA
	WGqXHMBLT2LS32fSVd3iG1VVWmLfqbzMtF8OaqYy4eLYw/Vvz/8+T61FywhtyUMMQIsiY+FUZHk
	07HrOCJVRnoxevt3Zy5OQs99JAjrmRyNbVQKht00ZafmwQJTbojjkh3BQA1I/MpGW/OqlUlm2CD
	3DvrJo8PloP2NsLuqaSyqKNrOPOPR7tkV1b652XP6G4/W3GtNcKBBMVFdsd4Vi/cQL7K7LGUvoc
	EO+dYt5dAF0sfNhmmaxgAuMyeJ3fjwIC95Sa3vds83Cm84oEVQjFxd6qjh3/VMjZms1dqIIVYpM
	Mlh6SlRbaw52W/95odiQ==
X-Received: by 2002:a05:7300:115f:20b0:36c:a3ae:936e with SMTP id 5a478bee46e88-38ad4a4aeedmr2344034eec.5.1797920458209;
        Mon, 21 Dec 2026 22:20:58 -0800 (PST)
X-Received: by 2002:a05:7300:115f:20b0:36c:a3ae:936e with SMTP id 5a478bee46e88-38ad4a4aeedmr2344012eec.5.1797920457598;
        Mon, 21 Dec 2026 22:20:57 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394418sm30239304eec.27.2026.12.21.22.20.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:20:57 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 11:50:51 +0530
Subject: [PATCH] PCI/pwrctrl: tc9563: Add device link between PCIe host and
 I2C adapter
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
Message-Id: <20261222-tc9563_i2c_fix-v1-1-0db4dfd8bd1f@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAMIWKmsC/yXM0QpAQBCF4VfRXNuyI8KrSBtjlnGBdpGSd7e4/
 E6d/wLPTthDFV3g+BAvyxyg4whobOeBlfTBgAnmGhHVRmWWp0aQjJVTtT1qtJQUqe0gnFbHYf6
 CdfPb793EtL0VuO8HT2ImCnIAAAA=
X-Change-ID: 20261222-tc9563_i2c_fix-ad212fc083fb
To: Bartosz Golaszewski <brgl@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-pci@vger.kernel.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797920454; l=3443;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=Yqdr+uGLu0+IUTtFQHRNGNOWo94G+kioLKX08701LiE=;
 b=0D1kleFkTJGnMiv+Z6lryLemvtS3GAXtdfLZWnwdn34OmUOP+m7l32Lw4V22ExhUO5x6AxvVt
 4nmMiQTn6y0DG4pDQ1c4R0nC2DNxS6zGDQNtTThuaavXzS9sr2nVFVP
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=Su0Fe/O0 c=1 sm=1 tr=0 ts=6b2a16cb cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Y5mp-xeeSgw-OJR_OhAA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNiBTYWx0ZWRfX3CM8aBmO0fks
 dXRCr1ak6wAKfHo2N5j2RLwYuJovMiz/T8U4TKe8TWjioSUfxC8JRBHZMO+Zj/UMMBRW5CLOFTj
 HAu7r/itv+vdStwLm/QNKFLD+8PQv1E=
X-Proofpoint-GUID: DH_LUlB-39mZSBknkiCVSVnweo2Z3LMh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNiBTYWx0ZWRfX7MMGyO5QLR7T
 q80yoraeIAZUMNZNScFyv8gKqeds2sCYU9lUQ+PAtHKsP1Fr2epddT4kNVfaq9hQhZhS2J6rQlc
 u4gInlwODdjUN2INbAI2WdDNzfdMC4u8Y0ZHgwI7R9mCqjx9uWw/AfP4CHm1kbrB21uefRpCLkz
 gfuOiP1xmnE5u9IPNgCXnBNcVPxmHM/U/moPCqWJxaOSKr1Ett70Ohpk3RFTymRl47SSwBh3sA2
 P5M2Xtfuf2C1UA1UewxtwOb1RognBdbQ6mMZt2P8rfvojUFupo7H66UNduFamZa63B3aaLy5pQV
 RULWwDLjVmypJP7AQzXVEXgFkKWHBPcteysCSNDM4LZuwmJ4e+rTOffKAbl+e+A/kfU7hfoPm3Q
 QajBOdD6eRl8q9kJDZFuWTCU106rYymvR+2waQkoWHPljFVg2EUSaAkHisvJDClWOt1l4n4AYXn
 8Ft0+9Fkj3ayGEgN58A==
X-Proofpoint-ORIG-GUID: DH_LUlB-39mZSBknkiCVSVnweo2Z3LMh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 impostorscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220016

Since commit b921aa3f8dec ("PCI/pwrctrl: Switch to pwrctrl create, power
on/off, destroy APIs"), the pwrctrl devices are powered on from
qcom_pcie_host_init(). That path is also taken from
qcom_pcie_resume_noirq() via dw_pcie_resume_noirq(), and for TC9563
power on configures the switch over I2C.

The PM core has no knowledge of this dependency: "i2c-parent" is not
tracked by fw_devlink, and the PCI core device links to pwrctrl devices
were removed by the same commit. The I2C adapter may therefore still be
suspended when the PCIe host resumes, in which case the I2C core rejects
the transfers and the switch is left unconfigured.

Add a stateless device link with the PCIe host controller as consumer
and the I2C adapter as supplier, so that the adapter resumes before and
suspends after the host. DL_FLAG_PM_RUNTIME is also set so that the
same ordering applies to runtime PM once the host controller supports
runtime suspend. The link is added once all other resources have been
acquired, and is released with device_link_remove() before the adapter
reference is dropped. The returned link pointer is not kept, since the
driver core frees the link if the adapter is unregistered first.

Fixes: b921aa3f8dec ("PCI/pwrctrl: Switch to pwrctrl create, power on/off, destroy APIs")
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/pwrctrl/pci-pwrctrl-tc9563.c | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/pwrctrl/pci-pwrctrl-tc9563.c b/drivers/pci/pwrctrl/pci-pwrctrl-tc9563.c
index 4091a2f30aa7..9f43ca0bb4ac 100644
--- a/drivers/pci/pwrctrl/pci-pwrctrl-tc9563.c
+++ b/drivers/pci/pwrctrl/pci-pwrctrl-tc9563.c
@@ -731,13 +731,31 @@ static int tc9563_pwrctrl_probe(struct platform_device *pdev)
 	if (ret)
 		goto remove_i2c;
 
+	/*
+	 * The PCIe host powers on TC9563 from its resume_noirq callback and
+	 * the switch is configured over I2C, so the I2C adapter must resume
+	 * before and suspend after the PCIe host. DL_FLAG_PM_RUNTIME extends
+	 * this to runtime PM, for when the host supports runtime suspend.
+	 *
+	 * The link is released with device_link_remove() rather than through
+	 * the returned pointer, as the driver core frees it if the adapter is
+	 * unregistered first.
+	 */
+	if (!device_link_add(dev->parent, &tc9563->adapter->dev,
+			     DL_FLAG_STATELESS | DL_FLAG_PM_RUNTIME)) {
+		ret = dev_err_probe(dev, -EINVAL,
+				    "Failed to link PCIe host to I2C adapter\n");
+		goto remove_i2c;
+	}
+
 	ret = devm_pci_pwrctrl_device_set_ready(dev, &tc9563->pwrctrl);
 	if (ret)
-		goto power_off;
+		goto remove_link;
 
 	return 0;
 
-power_off:
+remove_link:
+	device_link_remove(dev->parent, &tc9563->adapter->dev);
 	tc9563_pwrctrl_power_off(&tc9563->pwrctrl);
 remove_i2c:
 	i2c_put_adapter(tc9563->adapter);
@@ -750,6 +768,7 @@ static void tc9563_pwrctrl_remove(struct platform_device *pdev)
 	struct tc9563_pwrctrl *tc9563 = container_of(pwrctrl,
 					struct tc9563_pwrctrl, pwrctrl);
 
+	device_link_remove(pdev->dev.parent, &tc9563->adapter->dev);
 	tc9563_pwrctrl_power_off(&tc9563->pwrctrl);
 	i2c_put_adapter(tc9563->adapter);
 }

---
base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
change-id: 20261222-tc9563_i2c_fix-ad212fc083fb

Best regards,
--  
Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

