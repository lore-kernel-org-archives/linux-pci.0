Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192070;
	b=qwLS1A5bPLPi2tIdubdbQQkB5zW0ZJeyYaOLAPGxtWqT9DJglF3UfbJGCJ+mT0QHds3I
	 Y2270jNX+XA0RP9/7MyWamukygJ3xlJ0JP3G0l7RZXlPhX93H7VI0jmKx1y0DN+ayUuuI
	 P6lFeGVlFtFFWJsCtzDXkTMX+ws7Io2EW6hK7lKV0eSsFqiOAt67eKoDO0JaAU8dSb3zT
	 ApPqyueA8rhBHpugBQHVnRdJxf/k6GEgVG2hPW9o790nYPYAPJ7okTxlaBg71W6aaRLrd
	 FuUxGFxyzrHOuB2aFK00aiJ97R2+ZC+OQzsLAv1mvtTvMVfFp4N0ML65Jl1iqmkojgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192070;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c+1yvymF0OvijY0TxbExfzc+xTAXbvt1olBma/zSutA=;
	b=sR3JNnK0PhYUsImacOemt1Cuc6T01yV+l6QOklQEheUv3gMw5iheAoCnHpo1qAWl25AZ
	 KMlL5XFo9ulL8mtncgajeNv5RWRh57KWs16qzaUgX5vLCy6KQ8jVEoLa5DdLqGRDikjS/
	 I7UgkOzxZjBEcTstf+DAXuPeul19V2xBYZSylnSfgRoAVL8Fnjw64BgYawyfBcMPWK9pz
	 at9Q+eG4cqVft284waboxxophhXqjpRYYJfKZg0lLBxOSPDhLhKiMBdurPwHeWDEt25aS
	 EcNqvJ5v75wczJlCnOcReO7SG0EuOR6Wdt7vxwN1/M8a7ReX/nTJrUz1AmMfoIw9lVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GFBiCl58;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O9I4G7Db;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B65C7606A32D
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 06:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B65C7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GFBiCl58;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O9I4G7Db
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22u5DI327190
	for <linux-pci@vger.kernel.org>; Wed, 2 Dec 2026 06:14:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	c+1yvymF0OvijY0TxbExfzc+xTAXbvt1olBma/zSutA=; b=GFBiCl58PgLgihQn
	7msRuGfRNV1E6qFtRabPqhUl6M6DYIJpmls3cfsUoaARRMDkfclldtOuHXaX1riL
	eSx6FKXpB1kdVVuSfudAUNEyhPBKPnSoiWaniT+r0RSzcpnAf2BVhZ4FUVluVvDS
	S9+KLW7PqgjCRfax6jjyvUndJGzH1cNxrV+256U5tTetD6Hyjrrn3By01+Lb61Qp
	nXEOEJ3xY1GcFfHjSXMCd80rswHgYEmxT0pSF9qXR6ToYBp2JrX1Opd/RMsJXV08
	wIvqe2EozMUO0fETGGuWW/A4R+6bzTSQasIFqZ/JZOhchscvFWB2lGsVkHeNpW20
	8QceqA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kya3cr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Wed, 02 Dec 2026 06:14:27 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1433ca9c2bfso406382c88.1
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 22:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796192067; x=1796796867; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c+1yvymF0OvijY0TxbExfzc+xTAXbvt1olBma/zSutA=;
        b=O9I4G7Db9z+y/r1iKcgE3UJWYb+cmwl/njvb2JnSUiETV1hQ9lNZtCc4QrOy4u1pAZ
         9sDC/ulE1EMW7FjKSy9TQt6tnKYcl3AIup2d5dlUYkkeHxk8+i2LHeYX/fu9i93N8m99
         /eekXmMo+/h58g4ciE/h5Ym2MOGItssIv2+X5ylm30cSt5O8FmtWCU6dCF1oA8KTNEHE
         ZFoZ6njaOw0zadyConZ57a1or2RockzqbaRAwsygIHfzLg5Y6GzP3nypNV50KdkaJarq
         cRuEZOyuS3ROuh5yrBX0NePW7hv70kh6JLPGJ1V9mPceIkMFPm2gMIPMBoBuYS1nzo7p
         x6Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192067; x=1796796867;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c+1yvymF0OvijY0TxbExfzc+xTAXbvt1olBma/zSutA=;
        b=pLXEjdYHLY7Qz2tc+qnP2/We4Y6RVY2UPHdOEBF1WEQhliHcSLDwieYJk0o8TT/ySq
         0UowA417zj1OYKbzPcyzs7F48EKcvJeN3sWd7/wM/bL/Ofm3iANXAb+LGH2cXpmxM4tB
         VTvv5w0+Daw6x8tHrrLVnl+mj+2gypZBy5XwR9CW7TGCzNk4Ic+r/yhKiqu5I/AVbWcV
         WeDdTFwbAHgppTlMBDFmA/dgTEpJf3omenFvrUnuWsXIzWF3NzSUeNoTmTvf9VSl/OJI
         k4D6m8NnPMRp3IjOUvo3nFX28eWbWsdqW2w85btzzI8vCER19DnDsSI0VuPn2LJYtGJY
         oGfw==
X-Forwarded-Encrypted: i=1; AL+hErHmVDnBKS3U8l0KxjIPR0bvCw0n7c/B13x3+xXVW2akfPLotQM5XZYMyRP7ykrcmUDR50xGZsHOV3E=@vger.kernel.org
X-Gm-Message-State: APuU4Z8esYdV0ARHeFcSf/VAsKxZ6LUpNjscSP7MRZGs1wZHnCtQxfkh
	fHG8CDiz7p8WwGbPtQFARI8jYV6klWb88gGEuwQacZUvicmpLklV65FSlZcve3amToOvF3VGqoF
	HUawhfs3VngSc2FLKqHUwaQCN9yPUL9DmpowbezpR2nXbgi4eHMx5QJstCN9xpqg=
X-Gm-Gg: AZFdTZdR8MsmvcN1QzFW0YXz2D/cJSMyDfYgid4CVX2RWlvkMudszBPpmzg3Gvtb/Y6
	czt2NS4UTJI3NX7C82J2rsejrIb+pEIniSjZJE4VM0ZdigHFspu5n4OA3djRtSZFIW5noT98Fno
	r4MoI2npXhNaNfPUD+TfHR6tmPDH8fh7PwH+B3YjtQ/5bgQqGnMepYQe7X03wbDFd4v6HRpzILj
	tEgs1vrvI7lyst8ZE52fgn1nxITnifn7h99eMmnubw/adk51Z1rccUn1Sxh5XvyxqMRK6NTOzMc
	2n0+jOWPzaIlRRfB0x9+curdBgjREFwnSjvUg1YL83AWAfoYOdi/pZtmOPLwyFkzcbV6mfQoBZ1
	h3wnG5JJWCnoPTTnNGUBc4FC93jRsGLLa9cQCCaQyGAgMGKIh6/fNdSHRHV1ntCOJuHaMqiUv
X-Received: by 2002:a05:693c:20cf:20b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-3872e1b7fb2mr3294341eec.2.1796192067147;
        Tue, 01 Dec 2026 22:14:27 -0800 (PST)
X-Received: by 2002:a05:693c:20cf:20b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-3872e1b7fb2mr3294311eec.2.1796192066623;
        Tue, 01 Dec 2026 22:14:26 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm127308756eec.26.2026.12.01.22.14.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:14:26 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 11:44:05 +0530
Subject: [PATCH 3/3] Bluetooth: hci_qca: Add QCC2072 to the PCIe M.2
 auxiliary driver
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
Message-Id: <20261202-b4-qcc2072-aux-v1-3-9e43386e5417@oss.qualcomm.com>
References: <20261202-b4-qcc2072-aux-v1-0-9e43386e5417@oss.qualcomm.com>
In-Reply-To: <20261202-b4-qcc2072-aux-v1-0-9e43386e5417@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-pm@vger.kernel.org, quic_chezhou@quicinc.com,
        cheng.jiang@oss.qualcomm.com, shuai.zhang@oss.qualcomm.com,
        jinwang.li@oss.qualcomm.com, xiuzhuo.shang@oss.qualcomm.com,
        mengshi.wu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Rahul Samana <rahul.samana@oss.qualcomm.com>,
        Yepuri Siddu <yepuri.siddu@oss.qualcomm.com>,
        Vivek Sahu <vivek.sahu@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fb743 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=URzXOxsbkQoo8dNX-AYA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX2wK9kz9nUmyQ
 xXPkIjVV6iqhW7RmKqO+UlVSitkm8MtFXBpK1QNFhEFua8Pku+LwsUfDbUJ+AW7O/urAMB1xaWI
 GpAzDJP83CPzqDen0/jtuaSpjRLqzJE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX3+fqY3nF0vIk
 82J8zd90zseD3MVbELXNtYukhsM9LUA45ufPqbtHlk1ularyzfSGviuXBgR6ui0PzPZ/Hv8TQsi
 oB0oaga2TZBDU2IzS/5ZGcsSnX4dWg7QwU3RTkqHb133pw67tZk36aLPZjeFuCWGEaIfzq8wL5J
 Gc9U8xEWJ1jZkK33i1mnKDxYXu1MWALGTKbdul2cHL9u3J3g+hrPzcrUOwJ0SycemAvWA3SXQLf
 Uyv7YmUfaNxGBjxSh4Pg8nKT+mL3RvrJOysRTdG5CGbSrYrqlZBDcQcYhqpZu0yuiyzzsn+1oZ1
 VEISRvxE2AFvu9Gupx20F/kKfqanh+78O1iYHDJeqTdqY4gzaGhPx/aKPe/gHF39MD6lb8pE4s+
 OekLva7V8MueGBiCQYuBn3GhrrjbBNzzYuAEjpL7Kg6/NMFKDX4sMfJhqubX/rdqIUKL1dEHV4y
 QHz6ZGetYdLeC52ofhA==
X-Proofpoint-ORIG-GUID: MEKB6LuQnJMzINAo0UsPVCoepMBl2xqC
X-Proofpoint-GUID: MEKB6LuQnJMzINAo0UsPVCoepMBl2xqC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

Add the QCC2072 Bluetooth device exposed by the pwrseq-pcie-m2 driver as
"qcc2072-bt" to the auxiliary device ID table, so that the auxiliary
driver binds to it with the existing QCC2072 device data.

Signed-off-by: Wei Deng <wei.deng@oss.qualcomm.com>
---
 drivers/bluetooth/hci_qca.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index a39015290890..6e64a1b86e84 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -2964,6 +2964,10 @@ static const struct auxiliary_device_id qca_bt_aux_id_table[] = {
 		.name = "pwrseq_pcie_m2.qca2066-bt",
 		.driver_data = (kernel_ulong_t)&qca_soc_data_qca2066,
 	},
+	{
+		.name = "pwrseq_pcie_m2.qcc2072-bt",
+		.driver_data = (kernel_ulong_t)&qca_soc_data_qcc2072,
+	},
 	{
 		.name = "pwrseq_pcie_m2.wcn6855-bt",
 		.driver_data = (kernel_ulong_t)&qca_soc_data_wcn6855,

-- 
2.34.1

